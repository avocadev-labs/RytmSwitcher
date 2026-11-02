// rytmswitcher.js — Rytm Switcher v0.1 core for the Max for Live device (Max 9 "js" object: ES5 only).
// inlet 0: control messages from the UI; inlet 1: raw MIDI bytes from [midiin].
// outlet 0: MIDI bytes -> [midiout]   outlet 1: UI updates   outlet 2: bang -> [midiinfo] port poll   outlet 3: status text
//
// Purpose: switch patterns and kits of the project currently loaded on an Analog Rytm MKII, with the
// active state read back from the unit. Nothing else (no sound editing, no sample transfer, no audio).
//
// Verified on the connected Rytm MKII on 2026-10-25 (see README "What was verified"):
//   PATTERN  Program Change 0..127 on the Rytm's PRG CH IN channel selects A01..H16. While the sequencer runs the
//            change is QUEUED until the pattern end (CHNG); while stopped it is immediate (observed ~130 ms).
//            The Rytm did NOT echo the Program Change back, so the active pattern is confirmed by reading the
//            work-buffer pattern header (sysex request 0x6A, reply 0x5A): header byte 8 = the loaded pattern index,
//            unpacked byte 0x3325 = the kit linked to it (255 = pattern never used).
//   KIT      There is no MIDI/NRPN/Program Change that loads a kit. The pattern recalls its linked kit. The only
//            independent route is unofficial sysex: request flash kit N (0x62 -> dump 0x52), rewrite byte 5 of the
//            dump from 0x52 to 0x58 and send it back; the work-buffer kit CONTENT is replaced (observed 75 ms).
//            The kit SLOT number shown by the unit does not change, so a later SAVE KIT on the unit writes into
//            the pattern's own kit slot. Unsaved edits of the previous work-buffer kit are discarded.
//   NAMES    Kit dumps carry the kit name at unpacked offset 4 (15 ASCII bytes). Work-buffer kit request 0x68 ->
//            dump 0x58 returns the kit currently loaded (header byte 8 = its slot).
//   CONNECT  The Rytm is USB-MIDI class compliant: its CoreMIDI port ("Elektron Analog Rytm MKII", "#2" when a second
//            instance exists) exists only while it is powered and plugged in. Matched on "rytm", never "elektron",
//            because the Octatrack's port is "Elektron Octatrack DPS-1".
inlets = 2; outlets = 4;

var BANKS = "ABCDEFGH";
var HDR = [0x00, 0x20, 0x3C, 0x07, 0x00];
var REQ_KIT = 0x62, REQ_PAT = 0x64, REQ_KIT_WB = 0x68, REQ_PAT_WB = 0x6A;
var DUMP_KIT = 0x52, DUMPX_KIT = 0x58, DUMP_PAT = 0x54, DUMPX_PAT = 0x5A;
var KIT_FIELD_IN_PATTERN = 0x3325, KIT_NAME_OFF = 4, KIT_NAME_LEN = 15, UNUSED = 255;
var TICK_MS = 100, ARM_MS = 800, SEND_DEBOUNCE_MS = 25, REPLY_TIMEOUT_MS = 1500;
var POLL_IDLE_MS = 2000, POLL_PENDING_MS = 300, PENDING_STALE_MS = 20000;
var PORT_POLL_MS = 2000, REPLY_FRESH_MS = 6000;   // replies arrive every 2 s while armed, so 6 s = three missed polls

var S = {
  chan: 14, armed: false, notesptn: false, autokit: false,
  req: { bank: 0, ptn: 0 },                 // what the UI asks for
  sent: null,                               // last pattern index sent as Program Change
  pending: false, pendingSince: 0,          // sent but not yet seen as the loaded pattern
  active: { ptn: null, kitSlot: null, kitName: null, when: 0 },
  kitSel: 0,                                // kit index chosen in the UI (0..127)
  kits: [], links: [],                      // kits[i] = name or null; links[i] = kit index, 255 = unused, null = unknown
  scan: { total: 0, done: 0 },
  q: [], inflight: null, lastPoll: { kit: 0, pat: 0 },
  io: { inName: "?", outName: "?", ok: false },
  conn: { since: 0, lastReply: 0, lastPoll: 0, polled: false, ins: [], outs: [], shown: null },
  rx: 0, tx: 0, timers: []
};
for (var i = 0; i < 128; i++) { S.kits.push(null); S.links.push(null); }

function now() { return new Date().getTime(); }
function patName(i) { return i === null || i === undefined ? "—" : BANKS[Math.floor(i / 16)] + ("0" + (i % 16 + 1)).slice(-2); }
function reqIndex() { return S.req.bank * 16 + S.req.ptn; }
function ui() { if (typeof outlet === "function") outlet.apply(this, [1].concat(Array.prototype.slice.call(arguments))); }
function status(text) { if (typeof outlet === "function") outlet(3, "set", text); }

// ---------------------------------------------------------------- timers (Task when inside Max, a manual list in tests)
function later(fn, ms) {
  if (typeof Task === "function") { var t = new Task(fn, this); t.schedule(ms); return t; }
  S.timers.push(fn); return null;
}
function flushTimers() { var fns = S.timers; S.timers = []; for (var i = 0; i < fns.length; i++) fns[i](); }

// ---------------------------------------------------------------- MIDI out
function sendBytes(arr) { if (typeof outlet !== "function") return; for (var i = 0; i < arr.length; i++) outlet(0, arr[i]); S.tx++; }
function sendPC(index) {
  sendBytes([0xC0 | ((S.chan - 1) & 0x0F), index & 0x7F]);
  S.sent = index; S.pending = (S.active.ptn !== index); S.pendingSince = now();
  if (S.pending) pollPatternSoon();
  refresh();
}
function request(id, nr, purpose) { S.q.push({ id: id, nr: nr, purpose: purpose }); pump(); }
function pump() {
  if (S.inflight || !S.q.length) return;
  var r = S.q.shift(); S.inflight = r; r.t = now();
  sendBytes([0xF0].concat(HDR, [r.id, 0x01, 0x01, r.nr & 0x7F, 0, 0, 0, 0x05, 0xF7]));
}

// ---------------------------------------------------------------- pattern selection (UI / automation / notes)
var sendTimer = null;
function bank(i) { S.req.bank = Math.max(0, Math.min(7, Math.round(i))); scheduleSend(); }
function pattern(i) { S.req.ptn = Math.max(0, Math.min(15, Math.round(i))); scheduleSend(); }
function selectIndex(idx) { idx = Math.max(0, Math.min(127, Math.round(idx))); S.req.bank = Math.floor(idx / 16); S.req.ptn = idx % 16; ui("bank", S.req.bank); ui("ptn", S.req.ptn); scheduleSend(); }
function scheduleSend() {                 // bank + pattern often change together (automation): one Program Change, not two
  refresh();
  if (!S.armed) return;
  if (sendTimer && typeof sendTimer.cancel === "function") sendTimer.cancel();
  sendTimer = later(function () { sendTimer = null; if (S.armed && reqIndex() !== S.sent) sendPC(reqIndex()); }, SEND_DEBOUNCE_MS);
}
function send() { if (!S.armed) { status("not armed yet"); return; } sendPC(reqIndex()); }
function chan(c) { S.chan = Math.max(1, Math.min(16, Math.round(c))); refresh(); }
function notesptn(f) { S.notesptn = !!f; refresh(); }

// ---------------------------------------------------------------- kit selection
var kitTimer = null;
function kit(n) {                          // automatable "Kit" number 1..128
  S.kitSel = Math.max(0, Math.min(127, Math.round(n) - 1)); ui("kitmenu", S.kitSel); refresh();
  if (S.armed && S.autokit) {
    if (kitTimer && typeof kitTimer.cancel === "function") kitTimer.cancel();
    kitTimer = later(function () { kitTimer = null; loadkit(); }, SEND_DEBOUNCE_MS);
  }
}
function kitmenu(i) { kit(Math.round(i) + 1); ui("kitnum", S.kitSel + 1); }
function autokit(f) { S.autokit = !!f; refresh(); }
function loadkit() {
  if (!S.armed) { status("not armed yet"); return; }
  request(REQ_KIT, S.kitSel, "load");
  status("loading kit " + (S.kitSel + 1) + " into the work buffer…");
}
function kitLabel(i) { var n = S.kits[i]; return ("00" + (i + 1)).slice(-3) + "  " + (n === null ? "(not scanned)" : (n || "(no name)")); }
function scanning() { return S.scan.done < S.scan.total; }
function pushKitMenu() { ui("kitclear"); for (var i = 0; i < 128; i++) ui("kititem", kitLabel(i)); ui("kitmenu", S.kitSel); }

// ---------------------------------------------------------------- scanning the project
function scankits() { for (var i = 0; i < 128; i++) request(REQ_KIT, i, "scan"); S.scan.total += 128; }
function scan() { scankits(); for (var i = 0; i < 128; i++) request(REQ_PAT, i, "scan"); S.scan.total += 128; }

// ---------------------------------------------------------------- MIDI in
var rs = { status: 0, need: 0, buf: [], sysex: null };
function msg_int(v) { if (inlet === 1) midiByte(v); }
function midiByte(b) {
  if (b >= 0xF8) return;                                       // clock etc. may interleave even inside sysex
  if (b === 0xF0) { rs.sysex = []; return; }
  if (b === 0xF7) { if (rs.sysex) onSysex(rs.sysex); rs.sysex = null; return; }
  if (rs.sysex) { rs.sysex.push(b); return; }
  if (b >= 0x80) {
    rs.status = b; rs.buf = [];
    var hi = b & 0xF0;
    rs.need = (hi === 0xC0 || hi === 0xD0) ? 1 : (b >= 0xF0 ? (b === 0xF2 ? 2 : (b === 0xF1 || b === 0xF3 ? 1 : 0)) : 2);
    return;
  }
  if (!rs.status) return;
  rs.buf.push(b);
  if (rs.buf.length >= rs.need) { onMessage(rs.status, rs.buf); rs.buf = []; }
}
function onMessage(st, d) {
  var hi = st & 0xF0, ch = (st & 0x0F) + 1;
  S.rx++;
  if (hi === 0xC0 && ch === S.chan) {                          // the unit reports a pattern change made on its panel
    S.active.ptn = d[0]; S.active.when = now();
    if (S.pending && d[0] === S.sent) S.pending = false;
    if (!S.pending) { S.sent = d[0]; S.req.bank = Math.floor(d[0] / 16); S.req.ptn = d[0] % 16; ui("bank", S.req.bank); ui("ptn", S.req.ptn); }
    request(REQ_KIT_WB, 0, "current");                         // the new pattern brought its kit along
    refresh(); return;
  }
  if (hi === 0x90 && d[1] > 0 && S.notesptn) { selectIndex(d[0]); return; }   // clip notes: note 0..127 = pattern 1..128
}
function unpack(p, count) {                                    // Elektron 7-in-8: group byte holds the MSBs, bit 6 = first data byte
  var out = [];
  for (var g = 0; g < p.length && (count === undefined || out.length < count); g += 8) {
    var msb = p[g];
    for (var i = 1; i < 8 && g + i < p.length; i++) out.push(p[g + i] | ((msb << i) & 0x80));
  }
  return out;
}
function dumpHeader(buf) {
  if (buf.length < 14) return null;
  for (var i = 0; i < 5; i++) if (buf[i] !== HDR[i]) return null;
  var payload = buf.slice(9, buf.length - 4), sum = 0;
  for (var j = 0; j < payload.length; j++) sum += payload[j];
  var chk = (buf[buf.length - 4] << 7) | buf[buf.length - 3];
  return { id: buf[5], nr: buf[8], payload: payload, ok: ((sum & 0x3FFF) === chk) };
}
function kitNameOf(payload) {
  var raw = unpack(payload, KIT_NAME_OFF + KIT_NAME_LEN), s = "";
  for (var i = KIT_NAME_OFF; i < KIT_NAME_OFF + KIT_NAME_LEN && raw[i]; i++) s += String.fromCharCode(raw[i]);
  return s;
}
function onSysex(buf) {
  var h = dumpHeader(buf);
  if (!h) return;
  S.conn.lastReply = now();
  var r = S.inflight, mine = r && (h.id === r.id - 0x10);
  if (!h.ok) { if (mine) { S.inflight = null; pump(); } status("corrupt sysex reply ignored"); return; }
  if (h.id === DUMPX_KIT) {                                    // work-buffer kit: ours, or Overbridge's periodic poll
    S.active.kitSlot = h.nr; S.active.kitName = kitNameOf(h.payload); S.active.when = now();
    if (S.kits[h.nr] === null) { S.kits[h.nr] = S.active.kitName; if (!scanning()) pushKitMenu(); }
  } else if (h.id === DUMP_KIT) {
    S.kits[h.nr] = kitNameOf(h.payload); if (!scanning()) pushKitMenu();
    if (mine && r.purpose === "load") {
      var out = buf.slice(); out[5] = DUMPX_KIT;
      sendBytes([0xF0].concat(out, [0xF7]));
      status("kit " + (h.nr + 1) + " " + (S.kits[h.nr] || "") + " sent to the work buffer");
      later(function () { request(REQ_KIT_WB, 0, "current"); }, 150);
    }
  } else if (h.id === DUMPX_PAT) {                             // the loaded pattern
    var raw = unpack(h.payload, KIT_FIELD_IN_PATTERN + 1);
    S.active.ptn = h.nr; S.active.when = now(); S.links[h.nr] = raw[KIT_FIELD_IN_PATTERN];
    if (S.pending && h.nr === S.sent) S.pending = false;
  } else if (h.id === DUMP_PAT) {
    S.links[h.nr] = unpack(h.payload, KIT_FIELD_IN_PATTERN + 1)[KIT_FIELD_IN_PATTERN];
  } else return;
  if (mine) { S.inflight = null; if (r.purpose === "scan") { S.scan.done++; if (!scanning()) pushKitMenu(); } pump(); }
  refresh();
}

// ---------------------------------------------------------------- polling: one request outstanding at a time
function pollPatternSoon() { S.lastPoll.pat = 0; }
function tick() {
  var t = now();
  pollPorts(t);
  if (S.inflight && t - S.inflight.t > REPLY_TIMEOUT_MS) { S.inflight = null; if (S.q.length) { pump(); } else status("no sysex reply from the Rytm (MIDI To = Rytm? INPUT FROM = USB?)"); }
  if (!S.armed || S.q.length || S.inflight) return;
  var patEvery = S.pending ? POLL_PENDING_MS : POLL_IDLE_MS;
  if (t - S.lastPoll.pat >= patEvery) { S.lastPoll.pat = t; request(REQ_PAT_WB, 0, "current"); return; }
  if (t - S.lastPoll.kit >= POLL_IDLE_MS) { S.lastPoll.kit = t; request(REQ_KIT_WB, 0, "current"); }
}

// ---------------------------------------------------------------- connection: port presence first, sysex replies second
function isRytmPort(name) { return String(name).toLowerCase().indexOf("rytm") >= 0; }
function isMaxVirtualPort(name) { return /^(from|to) Max \d+$/.test(String(name)); }
// "present" / "absent" from the [midiinfo] name lists; "unknown" when they hold no hardware port at all
// (Max inside Live may list only its own virtual ports, or nothing)
function portPresence(ins, outs) {
  var names = ins.concat(outs).filter(function (n) { return !isMaxVirtualPort(n); });
  if (!names.length) return "unknown";
  return names.some(isRytmPort) ? "present" : "absent";
}
// connected when the port exists, or when the unit answered recently (covers a renamed or unlisted port)
function isConnected(presence, replyAgeMs) { return presence === "present" || replyAgeMs < REPLY_FRESH_MS; }
function portMsg(list, args) {                // [midiinfo]: "clear", then one "append <name>" per device
  var a = Array.prototype.slice.call(args);
  if (a[0] === "clear") list.length = 0; else if (a[0] === "append") list.push(a.slice(1).join(" "));
}
function portin() { portMsg(S.conn.ins, arguments); }
function portout() { portMsg(S.conn.outs, arguments); }
function pollPorts(t) {                       // judge the lists of the previous poll, then ask for fresh ones
  if (t - S.conn.lastPoll < PORT_POLL_MS) return;
  S.conn.lastPoll = t;
  if (S.conn.polled) {                        // with no port list to go by, allow the first replies time to arrive
    var presence = portPresence(S.conn.ins, S.conn.outs);
    showConn(isConnected(presence, t - (presence === "unknown" ? Math.max(S.conn.lastReply, S.conn.since) : S.conn.lastReply)));
  }
  S.conn.ins.length = 0; S.conn.outs.length = 0; S.conn.polled = true;
  if (typeof outlet === "function") outlet(2, "bang");
}
function showConn(ok) { if (ok !== S.conn.shown) { S.conn.shown = ok; ui("conn", ok ? 1 : 0); } }

// ---------------------------------------------------------------- lifecycle
var ticker = null;
function init() {                         // from live.thisdevice. Transmits NOTHING until armed.
  S.armed = false; S.conn.since = now(); refresh(); pushKitMenu(); readio();
  later(arm, ARM_MS);
  if (typeof Task === "function" && !ticker) { ticker = new Task(tick, this); ticker.interval = TICK_MS; ticker.repeat(); }
}
function arm() { S.armed = true; ui("armdot", 1); scankits(); refresh(); }
function disarm() { S.armed = false; ui("armdot", 0); refresh(); }
function readio() {
  if (typeof LiveAPI !== "function") return;
  try {
    var tr = new LiveAPI(null, "this_device canonical_parent");
    if (!tr || !tr.id || tr.id === 0) { ui("iolabel", "device is not on a track"); return; }
    S.io.inName = String(tr.get("input_routing_type")[1] || "?"); S.io.outName = String(tr.get("output_routing_type")[1] || "?");
    S.io.ok = S.io.inName.toLowerCase().indexOf("rytm") >= 0 && S.io.outName.toLowerCase().indexOf("rytm") >= 0;
    ui("iolabel", (S.io.ok ? "" : "⚠ set MIDI From/To to the Rytm   ") + "From: " + S.io.inName + "   To: " + S.io.outName);
  } catch (e) { ui("iolabel", "Live API error: " + e.message); }
}

// ---------------------------------------------------------------- UI text
function refresh() {
  var req = reqIndex(), act = S.active.ptn;
  var kitTxt = S.active.kitSlot === null ? "kit —" : "kit " + (S.active.kitSlot + 1) + (S.active.kitName ? "  " + S.active.kitName : "");
  ui("l1", "ACTIVE  " + patName(act) + "    " + kitTxt);
  var l2;
  if (!S.armed) l2 = "arming… nothing is sent on load";
  else if (S.pending) {
    var age = Math.round((now() - S.pendingSince) / 1000);
    l2 = "QUEUED  " + patName(S.sent) + "  — waiting for the Rytm to switch" + (age > 2 ? " (" + age + " s: pattern end / CHNG, or stopped?)" : "");
    if (now() - S.pendingSince > PENDING_STALE_MS) l2 = "NOT CONFIRMED  " + patName(S.sent) + "  — is PRG CH RECEIVE on and the channel " + S.chan + "?";
  } else if (act !== null && req !== act) l2 = "selected " + patName(req) + "  (not sent yet)";
  else l2 = act === null ? "waiting for the first reply from the Rytm" : "in sync";
  ui("l2", l2);
  var link = act !== null ? S.links[act] : null;
  ui("l3", (S.scan.total && S.scan.done < S.scan.total ? "scanning " + S.scan.done + "/" + S.scan.total + "   " : "")
    + "pattern's own kit: " + (link === null || link === undefined ? "—" : (link === UNUSED ? "none (empty pattern)" : (link + 1) + " " + (S.kits[link] || "")))
    + "    PC ch " + S.chan + (S.notesptn ? "   notes→ptn" : "") + (S.autokit ? "   auto-kit" : ""));
  ui("kitsel", "selected kit " + (S.kitSel + 1) + "  " + (S.kits[S.kitSel] || "") + (S.active.kitSlot === S.kitSel && S.active.kitName === S.kits[S.kitSel] ? "  (loaded)" : ""));
  for (var i = 0; i < 16; i++) {
    var idx = S.req.bank * 16 + i, st = 0;
    if (act === idx) st = 1; else if (S.pending && S.sent === idx) st = 2; else if (S.links[idx] === UNUSED) st = 3;
    ui("dot" + i, st);
  }
}

if (typeof module !== "undefined") module.exports = { S: S, midiByte: midiByte, bank: bank, pattern: pattern, selectIndex: selectIndex, send: send,
  chan: chan, notesptn: notesptn, kit: kit, kitmenu: kitmenu, autokit: autokit, loadkit: loadkit, scan: scan, scankits: scankits,
  init: init, arm: arm, disarm: disarm, tick: tick, flushTimers: flushTimers, refresh: refresh, unpack: unpack, dumpHeader: dumpHeader, patName: patName,
  isRytmPort: isRytmPort, portPresence: portPresence, isConnected: isConnected, portin: portin, portout: portout, pollPorts: pollPorts };
