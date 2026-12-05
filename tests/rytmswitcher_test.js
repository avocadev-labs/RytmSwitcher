// node tests/rytmswitcher_test.js — exercises rytmswitcher.js with Max globals shimmed (ES5 core).
var path = require("path");
var log = [];
global.outlet = function () { log.push(Array.prototype.slice.call(arguments)); };
global.inlet = 0; global.Task = undefined; global.LiveAPI = undefined;
var rs = require(path.join(__dirname, "..", "rytmswitcher.js"));
var fails = 0;
function eq(a, b, msg) { var ok = JSON.stringify(a) === JSON.stringify(b); if (!ok) fails++; console.log((ok ? "ok   " : "FAIL ") + msg + (ok ? "" : "  got " + JSON.stringify(a) + " want " + JSON.stringify(b))); }
function midi(bytes) { log.length = 0; global.inlet = 1; bytes.forEach(function (b) { rs.midiByte(b); }); global.inlet = 0; return log.slice(); }
function midiOut() { return log.filter(function (m) { return m[0] === 0; }).map(function (m) { return m[1]; }); }
function uiMsgs(sel) { return log.filter(function (m) { return m[0] === 1 && m[1] === sel; }); }

// Elektron 7-in-8 packing, the inverse of unpack(), to fabricate replies
function pack(raw) { var out = []; for (var g = 0; g < raw.length; g += 7) { var grp = raw.slice(g, g + 7), msb = 0; grp.forEach(function (c, i) { if (c & 0x80) msb |= 0x80 >> (i + 1); }); out.push(msb); grp.forEach(function (c) { out.push(c & 0x7F); }); } return out; }
function dump(id, nr, raw) { var p = pack(raw), sum = 0; p.forEach(function (b) { sum += b; }); sum &= 0x3FFF; var body = [0x00, 0x20, 0x3C, 0x07, 0x00, id, 1, 1, nr].concat(p, [(sum >> 7) & 0x7F, sum & 0x7F, 0, 0]); return [0xF0].concat(body, [0xF7]); }
function kitRaw(name) { var raw = [0, 0, 0, 6]; for (var i = 0; i < 15; i++) raw.push(i < name.length ? name.charCodeAt(i) : 0); while (raw.length < 40) raw.push(0x80 + raw.length); return raw; }
function patRaw(kit) { var raw = []; for (var i = 0; i <= 0x3330; i++) raw.push(i === 0x3325 ? kit : (i % 251)); return raw; }

// 1. pack/unpack round trip, header + checksum validation
var raw = kitRaw("KIT 5"); var d = dump(0x58, 4, raw);
eq(rs.unpack(d.slice(10, d.length - 5), raw.length), raw, "unpack(pack(x)) == x, incl. bytes >= 0x80");
var h = rs.dumpHeader(d.slice(1, d.length - 1)); eq([h.id, h.nr, h.ok], [0x58, 4, true], "dump header: id 0x58, nr 4, checksum ok");
d[d.length - 4] ^= 1; eq(rs.dumpHeader(d.slice(1, d.length - 1)).ok, false, "corrupt checksum detected");
eq([rs.patName(0), rs.patName(5), rs.patName(127)], ["A01", "A06", "H16"], "pattern names");

// 2. nothing transmitted before arming; the first request after arming is the kit-name scan
log.length = 0; rs.init(); eq(midiOut(), [], "init() transmits nothing");
rs.bank(1); rs.pattern(2); eq(midiOut(), [], "pattern selection before arming transmits nothing");
log.length = 0; rs.flushTimers();            // the arm timer
eq(rs.S.armed, true, "armed after the arm timer");
eq(midiOut().slice(0, 7), [0xF0, 0x00, 0x20, 0x3C, 0x07, 0x00, 0x62], "arming starts the kit-name scan: first request is kit 0 (0x62)");
eq(rs.S.q.length, 127, "127 further kit requests queued, one outstanding at a time");

// 3. scan replies: names land in the table, the menu is rebuilt once the scan completes
for (var k = 0; k < 128; k++) { var nm = "KIT " + (k + 1); midi(dump(0x52, k, kitRaw(nm))); }
eq([rs.S.kits[0], rs.S.kits[4], rs.S.kits[127]], ["KIT 1", "KIT 5", "KIT 128"], "128 kit names scanned");
eq(rs.S.inflight, null, "queue drained");
eq(uiMsgs("kititem").length, 128, "menu rebuilt with 128 items after the last reply");

// 4. pattern selection: bank + pattern together = ONE Program Change on the device channel
rs.chan(14); log.length = 0; rs.bank(1); rs.pattern(2); rs.flushTimers();
eq(midiOut(), [0xCD, 18], "bank B + pattern 3 -> one PC 18 on ch 14");
eq(rs.S.pending, true, "change is pending until the unit reports pattern 18 loaded");
log.length = 0; rs.repaint(); eq(uiMsgs("l2")[0][2].indexOf("QUEUED  B03") === 0, true, "line 2 says QUEUED B03");
eq(rs.dotState(2), 2, "dot 3 of bank B = queued (2)");

// 5. the pending poll asks for the work-buffer pattern; a reply with nr 18 confirms, its kit field is recorded
log.length = 0; rs.S.lastPoll.pat = 0; rs.tick();
eq(midiOut().slice(6, 9), [0x6A, 1, 1], "pending -> work-buffer pattern request 0x6A");
midi(dump(0x5A, 18, patRaw(7)));
eq([rs.S.active.ptn, rs.S.pending, rs.S.links[18]], [18, false, 7], "reply nr 18 -> active B03, pending cleared, linked kit 8 recorded");
log.length = 0; rs.repaint();
eq(rs.dotState(2), 1, "dot 3 = loaded (1)");
eq(uiMsgs("l2")[0][2], "in sync", "line 2: in sync");
eq(uiMsgs("l3")[0][2].indexOf("pattern's own kit: 8 KIT 8") >= 0, true, "line 3 names the pattern's own kit");

// 6. a work-buffer kit dump (ours or Overbridge's) sets the active kit
midi(dump(0x58, 7, kitRaw("KIT 8"))); log.length = 0; rs.repaint();
eq(uiMsgs("l1")[0][2], "ACTIVE  B03    kit 8  KIT 8", "line 1 shows the active pattern and kit");

// 7. the unit reports a panel pattern change by Program Change -> followed, not re-sent
log.length = 0; midi([0xCD, 33]);
eq([rs.S.active.ptn, rs.S.req.bank, rs.S.req.ptn], [33, 2, 1], "PC 33 from the unit -> active C02, UI follows");
eq(midiOut().slice(0, 7), [0xF0, 0x00, 0x20, 0x3C, 0x07, 0x00, 0x68], "…and the active kit is re-read (0x68)");
eq(midiOut().indexOf(0xCD), -1, "no Program Change echoed back to the unit");
midi(dump(0x58, 1, kitRaw("KIT 2")));
midi([0xC0, 40]); eq(rs.S.active.ptn, 33, "PC on another channel ignored");

// 8. unused pattern: kit field 255 -> empty dot
midi(dump(0x5A, 33, patRaw(255))); log.length = 0; rs.repaint();
eq(rs.dotState(1), 1, "loaded pattern dot wins over empty");
rs.S.active.ptn = 34; eq(rs.dotState(1), 3, "empty pattern dot = 3 when not loaded");

// 9. kit load: request flash kit, reply comes back, re-sent with byte 5 = 0x58, then the work buffer is re-read
rs.kit(3); log.length = 0; rs.loadkit();
eq(midiOut().slice(6, 10), [0x62, 1, 1, 2], "LOAD KIT -> request flash kit index 2 (kit 3)");
var flash = dump(0x52, 2, kitRaw("KIT 3")); log.length = 0; midi(flash);
var out = midiOut(); eq(out.length, flash.length, "whole dump re-sent");
eq(out[6], 0x58, "…with the dump id rewritten to 0x58 (work buffer)");
eq(out.slice(7), flash.slice(7), "…and every other byte unchanged (checksum covers payload only)");
rs.flushTimers(); eq(midiOut().slice(-15, -8), [0xF0, 0x00, 0x20, 0x3C, 0x07, 0x00, 0x68], "then a work-buffer kit request follows");

// 10. auto-kit: changing the Kit parameter loads after the debounce; off by default
rs.S.q = []; rs.S.inflight = null; log.length = 0; rs.kit(10); rs.flushTimers(); eq(midiOut(), [], "auto-kit off: Kit parameter change sends nothing");
rs.autokit(1); log.length = 0; rs.kit(11); rs.flushTimers(); eq(midiOut().slice(6, 10), [0x62, 1, 1, 10], "auto-kit on: Kit 11 -> request kit index 10");
rs.autokit(0); rs.S.q = []; rs.S.inflight = null;

// 11. notes -> pattern (off by default), any channel
log.length = 0; midi([0x90, 20, 100]); rs.flushTimers(); eq(midiOut(), [], "notes->ptn off: note ignored");
rs.notesptn(1); log.length = 0; midi([0x90, 20, 100]); rs.flushTimers();
eq(midiOut(), [0xCD, 20], "notes->ptn on: note 20 -> PC 20 (B05)");
eq([rs.S.req.bank, rs.S.req.ptn], [1, 4], "UI follows the note");
midi([0x90, 21, 0]); rs.flushTimers(); eq(rs.S.req.ptn, 4, "note-off (vel 0) ignored");

// 12. reply timeout frees the queue
rs.S.inflight = { id: 0x62, nr: 0, purpose: "load", t: 0 }; rs.S.q = []; rs.S.lastPoll.pat = 0; rs.tick();
eq([rs.S.inflight.purpose, rs.S.inflight.id, rs.S.inflight.t > 0], ["current", 0x6A, true], "stale in-flight request dropped after the timeout, fresh poll issued");

// 13. connection: the Rytm's port name, not the vendor, decides; replies are the fallback
eq([rs.isRytmPort("Elektron Analog Rytm MKII"), rs.isRytmPort("elektron analog rytm mkii #2"), rs.isRytmPort("Elektron Octatrack DPS-1"), rs.isRytmPort("from Max 1")],
   [true, true, false, false], "port match: Rytm (any case, #2) yes; Octatrack and Max virtual ports no");
eq(rs.portPresence(["DOREMiDi", "Elektron Octatrack DPS-1"], ["Elektron Analog Rytm MKII"]), "present", "Rytm in the output list only -> present");
eq(rs.portPresence(["DOREMiDi"], ["DOREMiDi", "Elektron Octatrack DPS-1"]), "absent", "no Rytm port -> absent");
eq(rs.portPresence([], []), "unknown", "empty lists -> unknown");
eq(rs.portPresence(["from Max 1", "from Max 2"], ["to Max 1"]), "unknown", "only Max's own virtual ports -> unknown");
eq([rs.isConnected("present", Infinity), rs.isConnected("absent", Infinity), rs.isConnected("absent", 1000), rs.isConnected("unknown", 7000)],
   [true, false, true, false], "connected = port present, or a reply within 6 s");

// 14. polling: lists of one poll are judged at the next; the overlay message is sent only on a change
function connMsgs() { return uiMsgs("conn").map(function (m) { return m[2]; }); }
var c = rs.S.conn; c.lastReply = 0; c.since = 0; c.lastPoll = 0; c.polled = false; c.shown = null;
log.length = 0; rs.pollPorts(10000);
eq([log.filter(function (m) { return m[0] === 2; }).length, connMsgs()], [1, []], "first poll bangs [midiinfo] (outlet 2), judges nothing yet");
rs.portout("clear"); rs.portout("append", "DOREMiDi"); rs.portin("clear"); rs.portin("append", "Elektron", "Octatrack", "DPS-1");
log.length = 0; rs.pollPorts(11000); eq(connMsgs(), [], "polls are 2 s apart");
log.length = 0; rs.pollPorts(12000); eq(connMsgs(), [0], "no Rytm port, no replies -> conn 0 (overlay shown)");
rs.portout("clear"); rs.portout("append", "DOREMiDi"); rs.portin("clear");
log.length = 0; rs.pollPorts(14000); eq(connMsgs(), [], "still disconnected -> no repeated message");
rs.portout("clear"); rs.portout("append", "Elektron Analog Rytm MKII"); rs.portin("clear"); rs.portin("append", "Elektron Analog Rytm MKII");
log.length = 0; rs.pollPorts(16000); eq(connMsgs(), [1], "Rytm port back -> conn 1 (overlay hidden)");
eq([c.ins.length, c.outs.length], [0, 0], "lists reset for the next poll");
log.length = 0; c.lastReply = 17000; rs.pollPorts(18000); eq(connMsgs(), [], "empty lists but a fresh reply -> stays connected");
log.length = 0; rs.pollPorts(24000); eq(connMsgs(), [0], "empty lists and no reply for 7 s -> conn 0");
midi(dump(0x58, 1, kitRaw("KIT 2"))); eq(c.lastReply > 0, true, "a Rytm sysex reply refreshes lastReply");

// 15. change-only display: a second refresh with nothing changed sends nothing; repaint() re-sends everything
log.length = 0; rs.repaint(); var full = log.filter(function (m) { return m[0] === 1; }).length;
log.length = 0; rs.refresh();
eq([full > 40, log.filter(function (m) { return m[0] === 1; }).length], [true, 0], "repaint sends the full state, an unchanged refresh sends nothing");

// 16. colour language on the dots: loaded green solid, queued amber, assumed (disconnected) = hollow green
function lastStyle(sel, name) { var m = log.filter(function (x) { return x[0] === 1 && x[1] === sel && x[2] === name; }); return m.length ? m[m.length - 1].slice(3) : null; }
rs.S.conn.shown = true; rs.S.pending = false; rs.S.req.bank = 2; rs.S.active.ptn = 33; log.length = 0; rs.repaint();
eq([lastStyle("dot1", "set"), lastStyle("dot1", "textcolor")], [[rs.DOT.solid], rs.STYLE.green.concat([1])], "loaded dot = solid green");
rs.S.conn.shown = false; log.length = 0; rs.refresh();
eq([rs.dotState(1), lastStyle("dot1", "set")], [4, [rs.DOT.hollow]], "Rytm disconnected -> the loaded dot turns hollow (assumed)");
eq(lastStyle("dot0", "set"), null, "…and only the dot that changed is re-sent");

// 17. state word for the strip / PERF window
function word() { var w = rs.stateWord(); return [w.word, w.colour, w.hollow]; }
eq(word(), ["NO RYTM", "grey", true], "disconnected -> NO RYTM, hollow grey");
rs.S.conn.shown = true; rs.S.req.ptn = 1; eq(word(), ["IN SYNC", "green", false], "selected = active -> IN SYNC, solid green");
rs.S.req.ptn = 5; eq(word(), ["SELECTED", "amber", true], "selected but not sent -> SELECTED, hollow amber");
rs.S.pending = true; rs.S.pendingSince = Date.now(); eq(word(), ["QUEUED", "amber", false], "pending -> QUEUED, solid amber");
rs.S.pendingSince = Date.now() - 21000; eq(word(), ["NOT CONFIRMED", "amber", true], "pending > 20 s -> NOT CONFIRMED, hollow amber");
log.length = 0; rs.repaint();
eq([lastStyle("wordbg", "bgfillcolor"), lastStyle("wordc", "textcolor")], [rs.STYLE.recess.concat([1]), rs.STYLE.amber.concat([1])], "hollow word = dark fill, coloured text");
rs.S.pending = false; rs.S.req.ptn = 1;

// 18. Live transport: RUN lamp red while playing, BPM and bar.beat sent once per change
log.length = 0; rs.playing(1); eq(lastStyle("run", "textcolor"), rs.STYLE.red.concat([1]), "playing -> RUN lamp red");
log.length = 0; rs.tempo(123.456); eq([uiMsgs("bpm").map(function (m) { return m[2]; }), uiMsgs("perfbpm")[0][2]], [[123.46], "123.5"], "tempo -> BPM box (set) and PERF text");
log.length = 0; rs.barbeat(12, 3); rs.barbeat(12, 3); rs.barbeat(12, 3); eq(uiMsgs("bb").map(function (m) { return m[2]; }), ["12.3"], "bar.beat polled 3x, sent once");
rs.barbeat(12, 4); eq(uiMsgs("bb").length, 2, "next beat -> sent again");
rs.playing(0);

// 19. text budgets: worst-case lines fit their boxes (Arial ~0.6 em per char; widths from the builder)
function fits(text, px, width, msgText) { eq(text.length * px * 0.6 <= width, true, msgText + " (" + text.length + " chars @" + px + " px <= " + width + ")"); }
rs.S.active = { ptn: 127, kitSlot: 127, kitName: "WWWWWWWWWWWWWWW", when: 0 }; rs.S.kits[127] = "WWWWWWWWWWWWWWW"; rs.S.links[127] = 127;
rs.S.scan = { total: 256, done: 120 }; rs.S.notesptn = true; rs.S.autokit = true; rs.S.chan = 16; rs.S.kitSel = 127;
rs.S.pending = true; rs.S.sent = 126; rs.S.pendingSince = Date.now() - 15000; log.length = 0; rs.repaint();
fits(uiMsgs("l1")[0][2], 14, 508, "ACTIVE line");
fits(uiMsgs("l2")[0][2], 12, 508, "QUEUED line");
fits(uiMsgs("l3")[0][2], 9, 508, "third line");
fits(uiMsgs("kitsel")[0][2], 12, 410, "selected-kit line");
rs.S.pendingSince = Date.now() - 25000; log.length = 0; rs.refresh(); fits(uiMsgs("l2")[0][2], 12, 508, "NOT CONFIRMED line");

console.log(fails ? fails + " FAILED" : "all passed");
process.exit(fails ? 1 : 0);
