#!/usr/bin/env python3
"""build_rytm_switcher.py — generates 'Rytm Switcher.maxpat' / '.amxd' (Max MIDI Effect) and installs it with
rytmswitcher.js into Live's User Library.

Two zones:
  PATTERN  bank tab, pattern tab, a 16-dot state row (green = loaded on the unit, orange = queued, dim = empty),
           ACTIVE / QUEUED lines, send + scan buttons, Program Change channel
  KIT      kit name menu (filled by scanning the unit), automatable Kit number, LOAD KIT via the sysex route
  OVERLAY  translucent grey + "NOT CONNECTED" over everything while the Rytm's USB-MIDI port is missing; clicks pass through
Same generator style as build_octatrack_bridge.py; the two devices stay separate.
"""
import json, os, shutil, struct

HERE = os.path.dirname(os.path.abspath(__file__))
NAME = "Rytm Switcher"
JS = "rytmswitcher.js"
W, H = 960, 168

PANEL = [0.16, 0.17, 0.18, 1.0]; RECESS = [0.11, 0.12, 0.13, 1.0]; BORDER = [0.26, 0.27, 0.28, 1.0]
ORANGE = [0.95, 0.42, 0.15, 1.0]; LABEL = [0.88, 0.89, 0.90, 1.0]; DIM = [0.55, 0.57, 0.58, 1.0]
LIVE_ON = [0.35, 0.85, 0.45, 1.0]; OFF = [0.30, 0.31, 0.32, 1.0]; EMPTY = [0.19, 0.20, 0.21, 1.0]
VEIL = [0.12, 0.12, 0.13, 0.45]       # ~45 % dim while the Rytm is not connected

boxes, lines = [], []
_n = [0]
PY_OFF = 700          # patching-rect y offset: keep the logic below the presentation area


def box(maxclass, x, y, w, h, text=None, pres=None, **kw):
    _n[0] += 1
    bid = f"obj-{_n[0]}"
    b = {"id": bid, "maxclass": maxclass, "patching_rect": [x, y, w, h]}
    if text is not None:
        b["text"] = text
    if pres:
        b["presentation"] = 1
        b["presentation_rect"] = list(pres)
    b.update(kw)
    boxes.append({"box": b})
    return bid


def line(src, dst, so=0, di=0):
    lines.append({"patchline": {"source": [src, so], "destination": [dst, di], "hidden": 0, "midpoints": []}})


def panel(x, y, w, h, color, border=BORDER):
    return box("panel", x, y + PY_OFF, w, h, pres=[x, y, w, h], mode=0, bgcolor=color, bgfillcolor_type="color",
               bgfillcolor_color=color, bordercolor=border, border=1, rounded=2)


def comment(text, x, y, w, h, size=7, color=LABEL, **kw):
    return box("comment", x, y + PY_OFF, w, h, text, pres=[x, y, w, h], fontsize=size, fontname="Arial",
               textcolor=color, numinlets=1, numoutlets=0, **kw)


def header(text, x, y, w):
    return comment(text, x, y, w, 12, 8, ORANGE)


def newobj(text, x, y, w, nin, nout, outlettype, **kw):
    return box("newobj", x, y, w, 22, text, numinlets=nin, numoutlets=nout, outlettype=outlettype, **kw)


def msg(text, x, y, w):
    return box("message", x, y, w, 22, text, numinlets=2, numoutlets=1, outlettype=[""])


def param(short, long, ptype, enum=None, initial=None, extra=None, invisible=0):
    v = {"parameter_shortname": short, "parameter_longname": long, "parameter_type": ptype, "parameter_invisible": invisible}
    if enum is not None:
        v["parameter_enum"] = enum
    if initial is not None:
        v["parameter_initial_enable"] = 1
        v["parameter_initial"] = initial
    if extra:
        v.update(extra)
    return {"valueof": v}


def button(label, x, y, w, h, name):
    return box("live.text", x, y + PY_OFF, w, h, pres=[x, y, w, h], mode=0, text=label, texton=label, fontsize=8,
               numinlets=1, numoutlets=2, outlettype=["", ""], parameter_enable=1, activebgoncolor=ORANGE, varname=name,
               saved_attribute_attributes=param(name, name, 2, ["0", "1"], invisible=1))


def toggle(label, x, y, w, h, name, initial=0):
    return box("live.text", x, y + PY_OFF, w, h, pres=[x, y, w, h], mode=1, text=label, texton=label, fontsize=8,
               numinlets=1, numoutlets=2, outlettype=["", ""], parameter_enable=1, activebgoncolor=ORANGE, varname=name,
               saved_attribute_attributes=param(name, name, 2, ["off", "on"], [initial]))


def livetab(items, x, y, w, h, name, long):
    return box("live.tab", x, y + PY_OFF, w, h, pres=[x, y, w, h], fontsize=8, numinlets=1, numoutlets=3,
               outlettype=["", "", "float"], parameter_enable=1, num_lines_patching=1, num_lines_presentation=1,
               mode=0, spacing_x=1, spacing_y=1, activebgoncolor=ORANGE, varname=name,
               saved_attribute_attributes=param(name, long, 2, items, [0]))


def numbox(x, y, w, h, name, long, lo, hi, initial):
    return box("live.numbox", x, y + PY_OFF, w, h, pres=[x, y, w, h], fontsize=8, numinlets=1, numoutlets=2,
               outlettype=["", "float"], parameter_enable=1, varname=name,
               saved_attribute_attributes=param(name, long, 1, None, [initial],
                                                {"parameter_mmin": lo, "parameter_mmax": hi, "parameter_unitstyle": 0}))


def umenu(x, y, w, h, name):
    """Kit names are read from the unit at run time, so this menu is NOT a Live parameter (the Kit numbox is)."""
    return box("umenu", x, y + PY_OFF, w, h, pres=[x, y, w, h], fontsize=8, arrow=1, numinlets=1, numoutlets=3,
               outlettype=["int", "", ""], items=["(scan the unit for kit names)"], varname=name,
               bgcolor=RECESS, textcolor=LABEL, bordercolor=BORDER)


def press(bid, x, y):
    r = newobj("route 1 bang", x, y, 80, 1, 3, ["", "", ""])
    line(bid, r)
    t = newobj("t b", x, y + 28, 30, 1, 1, ["bang"])
    line(r, t, 0, 0)
    line(r, t, 1, 0)
    return t


# ============================== ZONE 1 — PATTERN ===============================
panel(6, 2, 520, 164, PANEL)
header("PATTERN", 12, 5, 70)
armdot = comment("●", 90, 4, 12, 12, 9, OFF)
comment("armed", 102, 6, 40, 10, 7, DIM)
comment("BANK", 12, 23, 30, 11, 7, DIM)
bankt = livetab(list("ABCDEFGH"), 44, 21, 476, 16, "Bank", "Bank")
comment("PTN", 12, 45, 30, 11, 7, DIM)
ptnt = livetab([str(i) for i in range(1, 17)], 44, 43, 476, 16, "Ptn", "Pattern")
CELL = 476 / 16
dots = [comment("●", int(44 + CELL * i + CELL / 2 - 6), 60, 12, 12, 9, OFF) for i in range(16)]
comment("● loaded on the unit    ● queued    ● empty pattern", 300, 61, 220, 10, 6, DIM)
l1 = comment("ACTIVE  —", 12, 76, 508, 16, 11, LABEL)
l2 = comment("arming…", 12, 95, 508, 13, 9, ORANGE)
l3 = comment("", 12, 111, 508, 11, 7, DIM)
b_send = button("SEND NOW", 12, 127, 90, 17, "Send")
b_scan = button("SCAN PROJECT", 108, 127, 100, 17, "Scan")
t_notes = toggle("NOTES → PTN", 214, 127, 90, 17, "NotesToPattern")
comment("PC CH", 312, 130, 34, 11, 7, DIM)
chbox = numbox(346, 127, 40, 17, "Ch", "PC Channel", 1, 16, 14)
comment("= the Rytm's PRG CH IN channel (AUTO → auto channel)", 390, 130, 130, 11, 6, DIM)
iolabel = comment("reading the track's MIDI routing…", 12, 150, 508, 11, 7, DIM)

# ============================== ZONE 2 — KIT ===================================
panel(532, 2, 422, 164, PANEL)
header("KIT", 538, 5, 60)
kmenu = umenu(538, 21, 330, 16, "KitMenu")
comment("Kit #", 874, 24, 26, 11, 7, DIM)
kbox = numbox(902, 21, 46, 16, "Kit", "Kit", 1, 128, 1)
kitsel = comment("selected kit 1", 538, 42, 410, 12, 8, LABEL)
b_load = button("LOAD KIT → WORK BUFFER", 538, 58, 160, 17, "LoadKit")
t_auto = toggle("AUTO-LOAD", 704, 58, 80, 17, "AutoKit")
comment("Sysex route (unofficial, verified 2026-10-25): replaces the unsaved work-buffer kit at once, while the "
        "sequencer runs or not. The kit SLOT shown on the unit stays the pattern's own, so SAVE KIT on the unit "
        "writes into that slot. Unsaved kit edits are lost. Pattern changes recall the pattern's own kit again.",
        538, 80, 410, 44, 7, DIM, linecount=4)
comment("Patterns: Program Change, queued to the pattern end while playing (CHNG). Automate Bank / Pattern / Kit "
        "with clip envelopes, or enable NOTES → PTN: note 0–127 in a clip = pattern A01–H16.",
        538, 128, 410, 32, 7, DIM, linecount=3)

# ============================== OVERLAY — not connected ========================
# hidden until rytmswitcher.js reports conn 0; ignoreclick lets every control underneath stay usable
veil = box("panel", 0, PY_OFF, W, H, pres=[0, 0, W, H], mode=0, bgcolor=VEIL, bgfillcolor_type="color",
           bgfillcolor_color=VEIL, border=0, rounded=0, ignoreclick=1, hidden=1)
nc = comment("NOT CONNECTED", 150, 4, 90, 12, 8, ORANGE, ignoreclick=1, hidden=1)

# ============================== logic ==========================================
js = newobj(f"js {JS}", 400, 300, 140, 2, 4, ["", "", "", ""])
mi = newobj("midiin", 600, 220, 50, 1, 1, ["int"])
line(mi, js, 0, 1)
mo = newobj("midiout", 400, 420, 50, 1, 0, [])
line(js, mo, 0, 0)

for src, sel, x in ((bankt, "bank", 20), (ptnt, "pattern", 120), (chbox, "chan", 220), (t_notes, "notesptn", 320),
                    (kbox, "kit", 420), (kmenu, "kitmenu", 520), (t_auto, "autokit", 620)):
    p = newobj(f"prepend {sel}", x, 250, 110, 1, 1, [""])
    line(src, p, 0, 0)
    line(p, js)

for bid, text, x in ((b_send, "send", 740), (b_scan, "scan", 830), (b_load, "loadkit", 920)):
    t = press(bid, x, 200)
    m = msg(text, x, 262, 60)
    line(t, m)
    line(m, js)

mi_out = newobj("midiinfo", 1140, 330, 60, 2, 1, [""])     # port names: the Rytm's port exists only while connected
mi_in = newobj("midiinfo", 1220, 330, 60, 2, 1, [""])
t_ports = newobj("t b b", 1140, 270, 40, 1, 2, ["bang", "bang"])
line(js, t_ports, 2, 0)
m_in = msg("-1", 1220, 300, 30)                           # -1 in the right inlet = input devices, no "set"
line(t_ports, m_in, 1, 0); line(m_in, mi_in, 0, 1)
line(t_ports, mi_out, 0, 0)
for src, sel, x in ((mi_out, "portout", 1140), (mi_in, "portin", 1220)):
    p = newobj(f"prepend {sel}", x, 360, 75, 1, 1, [""])
    line(src, p); line(p, js)

ltd = newobj("live.thisdevice", 1020, 200, 100, 1, 3, ["bang", "int", "int"])
tb = newobj("t b", 1020, 232, 30, 1, 1, ["bang"])
line(ltd, tb)
m_init = msg("init", 1020, 262, 50)
line(tb, m_init)
line(m_init, js)

sels = ["bank", "ptn", "kitnum", "kitmenu", "kitclear", "kititem", "kitsel", "l1", "l2", "l3", "iolabel", "armdot"] + [f"dot{i}" for i in range(16)] + ["conn"]
rt = newobj("route " + " ".join(sels), 400, 470, 1200, 1, len(sels) + 1, [""] * (len(sels) + 1))
line(js, rt, 1, 0)

for i, dst in enumerate((bankt, ptnt, kbox, kmenu)):
    ps = newobj("prepend set", 60 + 110 * i, 510, 90, 1, 1, [""])
    line(rt, ps, i, 0)
    line(ps, dst)
m_clear = msg("clear", 520, 510, 50); line(rt, m_clear, 4, 0); line(m_clear, kmenu)
p_item = newobj("prepend append", 580, 510, 110, 1, 1, [""]); line(rt, p_item, 5, 0); line(p_item, kmenu)
for i, dst in ((6, kitsel), (7, l1), (8, l2), (9, l3), (10, iolabel)):
    ps = newobj("prepend set", 60 + 100 * (i - 6), 550, 80, 1, 1, [""])
    line(rt, ps, i, 0)
    line(ps, dst)


def colour_states(outlet_idx, target, x, y, colours):
    s = newobj("sel " + " ".join(str(i) for i in range(len(colours))), x, y, 90, 1, len(colours) + 1, ["bang"] * len(colours) + [""])
    line(rt, s, outlet_idx, 0)
    for i, c in enumerate(colours):
        m = msg(f"textcolor {c[0]} {c[1]} {c[2]} 1.", x, y + 30 + 26 * i, 150)
        line(s, m, i, 0)
        line(m, target)


colour_states(11, armdot, 60, 600, [OFF, LIVE_ON])
for i, d in enumerate(dots):
    colour_states(12 + i, d, 60 + 160 * (i % 8), 740 + 140 * (i // 8), [OFF, LIVE_ON, ORANGE, EMPTY])

s_conn = newobj("sel 0 1", 1300, 600, 60, 1, 3, ["bang", "bang", ""])
line(rt, s_conn, len(sels) - 1, 0)
for i, hide in ((0, 0), (1, 1)):
    m = msg(f"hidden {hide}", 1300 + 70 * i, 630, 60)
    line(s_conn, m, i, 0)
    line(m, veil); line(m, nc)

st = newobj("route set", 1300, 470, 60, 1, 2, ["", ""])
line(js, st, 3, 0)
ps = newobj("prepend set", 1300, 510, 80, 1, 1, [""]); line(st, ps, 0, 0); line(ps, l3)

DESC = (f"{NAME} — Analog Rytm MKII pattern and kit switcher. Bank/pattern selection by Program Change with the loaded "
        "pattern read back from the unit (loaded vs queued), kit names scanned from the unit, kit loading through the "
        "unofficial sysex work-buffer route. Bank, Pattern and Kit are automatable; clip notes can select patterns. "
        "Nothing is transmitted on load or preset restore.")
patcher = {"patcher": {
    "fileversion": 1, "appversion": {"major": 9, "minor": 1, "revision": 5, "architecture": "x64", "modernui": 1},
    "classnamespace": "box", "rect": [100.0, 100.0, 1400.0, 1100.0], "openrect": [0.0, 0.0, float(W), float(H)],
    "bglocked": 0, "openinpresentation": 1, "default_fontsize": 10.0, "default_fontface": 0, "default_fontname": "Arial",
    "gridonopen": 1, "gridsize": [15.0, 15.0], "gridsnaponopen": 1, "objectsnaponopen": 1, "statusbarvisible": 2,
    "toolbarvisible": 1, "lefttoolbarpinned": 0, "toptoolbarpinned": 0, "righttoolbarpinned": 0, "bottomtoolbarpinned": 0,
    "toolbars_unpinned_last_save": 0, "tallnewobj": 0, "boxanimatetime": 200, "enablehscroll": 1, "enablevscroll": 1,
    "devicewidth": float(W), "description": DESC, "digest": "Analog Rytm pattern and kit switcher",
    "tags": "Analog Rytm Elektron pattern kit program change", "style": "", "subpatcher_template": "",
    "boxes": boxes, "lines": lines, "dependency_cache": [], "autosave": 0}}

# Max draws the FIRST box in the list on top, so background panels must come last
# (stock Ableton devices do the same) or they hide every control in Live; the overlay goes first, its label above it.
boxes.sort(key=lambda b: {nc: -2, veil: -1}.get(b["box"]["id"], b["box"]["maxclass"] == "panel"))
maxpat = json.dumps(patcher, indent=1)
open(os.path.join(HERE, f"{NAME}.maxpat"), "w").write(maxpat)
body = maxpat.encode()
amxd = (b"ampf" + struct.pack("<I", 4) + b"mmmm" + b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0)
        + b"ptch" + struct.pack("<I", len(body)) + body)
open(os.path.join(HERE, f"{NAME}.amxd"), "wb").write(amxd)

dest = os.path.expanduser(f"~/Music/Music Production/Samples/User Library/Presets/MIDI Effects/Max MIDI Effect/{NAME}")
os.makedirs(dest, exist_ok=True)
for f in (f"{NAME}.amxd", JS):
    shutil.copy2(os.path.join(HERE, f), os.path.join(dest, f))
print(f"wrote {NAME}.maxpat ({len(boxes)} boxes, {len(lines)} lines) and {NAME}.amxd ({len(amxd)} bytes)")
print(f"installed -> {dest}")
