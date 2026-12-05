// node tools/preview_state.js — drives rytmswitcher.js into a busy demo state (connected, B03 loaded, B05 queued,
// Live playing at 124 BPM) and prints the last UI message per selector/message as JSON, for tools/preview.py.
var path = require("path");
var log = [];
global.outlet = function () { log.push(Array.prototype.slice.call(arguments)); };
global.inlet = 0; global.Task = undefined; global.LiveAPI = undefined;
var rs = require(path.join(__dirname, "..", "rytmswitcher.js"));
rs.init(); rs.flushTimers();
rs.S.q = []; rs.S.inflight = null;
for (var k = 0; k < 128; k++) rs.S.kits[k] = "KIT " + (k + 1);
rs.S.kits[7] = "DORCULA BRK 08"; rs.S.links[22] = 255; rs.S.links[27] = 255; rs.S.links[18] = 7;
rs.S.conn.shown = true;
rs.S.active = { ptn: 18, kitSlot: 7, kitName: "DORCULA BRK 08", when: 0 };
rs.S.req = { bank: 1, ptn: 4 }; rs.S.sent = 20; rs.S.pending = true; rs.S.pendingSince = Date.now() - 4000;
rs.S.kitSel = 7; rs.S.notesptn = true;
rs.playing(1); rs.tempo(124); rs.barbeat(17, 3);
log.length = 0; rs.repaint();
var out = {};
log.filter(function (m) { return m[0] === 1; }).forEach(function (m) {
  var styleMsg = typeof m[2] === "string" && /^(set|textcolor|bgfillcolor|bordercolor)$/.test(m[2]) && m.length > 3;
  out[m[1] + (styleMsg ? " " + m[2] : "")] = styleMsg ? m.slice(3) : m.slice(2);
});
out["l3"] = ["pattern's own kit: 8 DORCULA BRK 08    PC ch 14   notes→ptn"];
out["iolabel"] = ["From: Elektron Analog Rytm MKII   To: Elektron Analog Rytm MKII"];
console.log(JSON.stringify(out));
