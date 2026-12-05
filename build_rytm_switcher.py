#!/usr/bin/env python3
"""build_rytm_switcher.py — generates 'Rytm Switcher.maxpat' / '.amxd' (Max MIDI Effect) and installs it with
rytmswitcher.js into Live's User Library.  `python3 build_rytm_switcher.py [--no-install]`

Three zones plus an overlay and a pop-out window:
  PATTERN    bank tab, pattern tab, a 16-dot state row (colour language below), ACTIVE / QUEUED lines,
             send + scan buttons, notes -> pattern, Program Change channel
  KIT        kit name menu (filled by scanning the unit), automatable Kit number, LOAD KIT via the sysex route
  TRANSPORT  the strip shared by the Avocado devices: RUN lamp, BPM (two-way with Live's tempo), bar.beat, unit-state
             word, PERF VIEW button. No SYNC BPM / SYNC RUN / RESYNC: this device sends no clock (Live's MIDI sync does).
  OVERLAY    translucent grey + "NOT CONNECTED" while the Rytm's USB-MIDI port is missing; clicks pass through
  PERF VIEW  floating window ([pcontrol] -> [p perf]) with the active / queued pattern, BPM and bar.beat at 32-48 px

Colour language (rytmswitcher.js STYLE): red = playing, green = confirmed by the unit, amber = pending,
grey = off, hollow = assumed. Importing this module builds nothing; build() returns the patcher dict.
"""
import json, os, shutil, struct, sys

HERE = os.path.dirname(os.path.abspath(__file__))
NAME = "Rytm Switcher"
JS = "rytmswitcher.js"
W, H = 1110, 168            # 960 + the 150 px TRANSPORT strip at the right edge (report §3.2)
PERF_W, PERF_H = 620, 184   # PERF VIEW window
INSTALL_DIR = os.path.expanduser(f"~/Music/Music Production/Samples/User Library/Presets/MIDI Effects/Max MIDI Effect/{NAME}")

PANEL = [0.16, 0.17, 0.18, 1.0]; RECESS = [0.11, 0.12, 0.13, 1.0]; BORDER = [0.26, 0.27, 0.28, 1.0]
ORANGE = [0.95, 0.42, 0.15, 1.0]; LABEL = [0.88, 0.89, 0.90, 1.0]; DIM = [0.62, 0.64, 0.65, 1.0]
GREEN = [0.35, 0.85, 0.45, 1.0]; AMBER = [1.0, 0.70, 0.18, 1.0]; OFF = [0.30, 0.31, 0.32, 1.0]; EMPTY = [0.19, 0.20, 0.21, 1.0]
VEIL = [0.12, 0.12, 0.13, 0.45]       # ~45 % dim while the Rytm is not connected

# readability floor (report §3.5): nothing under 9 px, controls 10 px and >= 16 px tall, state words >= 12 px
SMALL, CTRL, STATE, ACTIVE_PX, BIG = 9, 10, 12, 14, 18
CTRL_H = 18
DOT_PX = 15                 # the "●" glyph is ~0.6 em wide: 15 px -> r ~ 4.5 (LED floor r >= 3.5)
SOLID, HOLLOW = "●", "○"

# Push / Move bank: GUI order (Ableton MPG). Names are long names; banked parameters use short == long.
BANK = ["Bank", "Pattern", "NotesToPattern", "PC Channel", "Kit", "AutoKit", "-", "-"]

PY_OFF = 700                # patching-rect y offset: keep the logic below the presentation area


class Patch:
    """One Max patcher's boxes and lines, with the presentation helpers used by both windows."""

    def __init__(self):
        self.boxes, self.lines, self.n = [], [], 0

    def box(self, maxclass, x, y, w, h, text=None, pres=None, **kw):
        self.n += 1
        bid = f"obj-{self.n}"
        b = {"id": bid, "maxclass": maxclass, "patching_rect": [x, y, w, h]}
        if text is not None:
            b["text"] = text
        if pres:
            b["presentation"] = 1
            b["presentation_rect"] = list(pres)
        b.update(kw)
        self.boxes.append({"box": b})
        return bid

    def line(self, src, dst, so=0, di=0):
        self.lines.append({"patchline": {"source": [src, so], "destination": [dst, di], "hidden": 0, "midpoints": []}})

    def panel(self, x, y, w, h, color, border=BORDER, **kw):
        return self.box("panel", x, y + PY_OFF, w, h, pres=[x, y, w, h], mode=0, bgcolor=color, bgfillcolor_type="color",
                        bgfillcolor_color=color, bordercolor=border, border=1, rounded=2, **kw)

    def comment(self, text, x, y, w, h, size=SMALL, color=LABEL, bold=False, **kw):
        return self.box("comment", x, y + PY_OFF, w, h, text, pres=[x, y, w, h], fontsize=size, fontname="Arial",
                        fontface=1 if bold else 0, textcolor=color, numinlets=1, numoutlets=0, **kw)

    def header(self, text, x, y, w):
        return self.comment(text, x, y, w, 15, CTRL, ORANGE, bold=True)

    def newobj(self, text, x, y, w, nin, nout, outlettype, **kw):
        return self.box("newobj", x, y, w, 22, text, numinlets=nin, numoutlets=nout, outlettype=outlettype, **kw)

    def msg(self, text, x, y, w):
        return self.box("message", x, y, w, 22, text, numinlets=2, numoutlets=1, outlettype=[""])

    def press(self, bid, x, y):
        """live.text button -> one bang per press."""
        r = self.newobj("route 1 bang", x, y, 80, 1, 3, ["", "", ""])
        self.line(bid, r)
        t = self.newobj("t b", x, y + 28, 30, 1, 1, ["bang"])
        self.line(r, t, 0, 0)
        self.line(r, t, 1, 0)
        return t

    def routed(self, src, outlet, selectors, x, y, text_targets, direct_targets):
        """[route] js UI messages: text selectors get 'set <text>', style selectors (full messages) go straight in."""
        rt = self.newobj("route " + " ".join(selectors), x, y, 900, 1, len(selectors) + 1, [""] * (len(selectors) + 1))
        self.line(src, rt, outlet, 0)
        for i, sel in enumerate(selectors):
            if sel in text_targets:
                ps = self.newobj("prepend set", x + 95 * (i % 12), y + 40 + 30 * (i // 12), 80, 1, 1, [""])
                self.line(rt, ps, i, 0)
                for dst in text_targets[sel]:
                    self.line(ps, dst)
            for dst in direct_targets.get(sel, []):
                self.line(rt, dst, i, 0)
        return rt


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


def button(p, label, x, y, w, name, note):
    return p.box("live.text", x, y + PY_OFF, w, CTRL_H, pres=[x, y, w, CTRL_H], mode=0, text=label, texton=label,
                 fontsize=CTRL, numinlets=1, numoutlets=2, outlettype=["", ""], parameter_enable=1, activebgoncolor=ORANGE,
                 varname=name, annotation=note, saved_attribute_attributes=param(name, name, 2, ["0", "1"], invisible=1))


def toggle(p, label, x, y, w, name, note, initial=0):
    return p.box("live.text", x, y + PY_OFF, w, CTRL_H, pres=[x, y, w, CTRL_H], mode=1, text=label, texton=label,
                 fontsize=CTRL, numinlets=1, numoutlets=2, outlettype=["", ""], parameter_enable=1, activebgoncolor=ORANGE,
                 varname=name, annotation=note, saved_attribute_attributes=param(name, name, 2, ["off", "on"], [initial]))


def livetab(p, items, x, y, w, name, long, note):
    return p.box("live.tab", x, y + PY_OFF, w, CTRL_H, pres=[x, y, w, CTRL_H], fontsize=CTRL, numinlets=1, numoutlets=3,
                 outlettype=["", "", "float"], parameter_enable=1, num_lines_patching=1, num_lines_presentation=1,
                 mode=0, spacing_x=1, spacing_y=1, activebgoncolor=ORANGE, varname=name, annotation=note,
                 saved_attribute_attributes=param(long, long, 2, items, [0]))


def numbox(p, x, y, w, h, name, long, lo, hi, initial, note, size=CTRL, unitstyle=0, invisible=0):
    return p.box("live.numbox", x, y + PY_OFF, w, h, pres=[x, y, w, h], fontsize=size, numinlets=1, numoutlets=2,
                 outlettype=["", "float"], parameter_enable=1, varname=name, annotation=note,
                 saved_attribute_attributes=param(long, long, 1 if unitstyle == 0 else 0, None,
                                                  None if invisible == 2 else [initial],
                                                  {"parameter_mmin": lo, "parameter_mmax": hi, "parameter_unitstyle": unitstyle},
                                                  invisible=invisible))


def umenu(p, x, y, w, name):
    """Kit names are read from the unit at run time, so this menu is NOT a Live parameter (the Kit numbox is)."""
    return p.box("umenu", x, y + PY_OFF, w, CTRL_H, pres=[x, y, w, CTRL_H], fontsize=CTRL, arrow=1, numinlets=1,
                 numoutlets=3, outlettype=["int", "", ""], items=["(scan the unit for kit names)"], varname=name,
                 bgcolor=RECESS, textcolor=LABEL, bordercolor=BORDER)


def legend(p, x, y, entries):
    """Coloured key for the dot row: one glyph + label per state."""
    for glyph, colour, label in entries:
        p.comment(glyph, x, y - 2, 14, 17, STATE, colour)
        w = int(len(label) * SMALL * 0.6) + 6
        p.comment(label, x + 14, y, w, 14, SMALL, DIM)
        x += 14 + w + 6


# ================================================================ device
def build_device():
    p = Patch()
    ui = {}                                       # route selector -> presentation boxes fed with "set <text>"
    style = {}                                    # route selector -> boxes fed full messages (textcolor, set glyph, …)

    # ---------------------------------------------------------- zone 1: PATTERN
    p.panel(6, 2, 520, 164, PANEL)
    p.header("PATTERN", 12, 3, 62)
    style["armdot"] = [p.comment(SOLID, 74, 2, 16, 17, DOT_PX, OFF)]
    p.comment("armed", 90, 4, 36, 14, SMALL, DIM)
    nc = p.comment("NOT CONNECTED", 128, 2, 108, 17, STATE, AMBER, bold=True, ignoreclick=1, hidden=1)
    legend(p, 242, 4, [(SOLID, GREEN, "loaded"), (SOLID, AMBER, "queued"), (HOLLOW, GREEN, "assumed"), (SOLID, OFF, "empty")])
    p.comment("BANK", 12, 21, 30, 14, SMALL, DIM)
    bankt = livetab(p, list("ABCDEFGH"), 44, 19, 476, "Bank", "Bank", "Pattern bank A–H. Automatable.")
    p.comment("PTN", 12, 41, 30, 14, SMALL, DIM)
    ptnt = livetab(p, [str(i) for i in range(1, 17)], 44, 39, 476, "Ptn", "Pattern",
                   "Pattern 1–16. Bank + pattern changes within 25 ms send one Program Change. Automatable.")
    cell = 476 / 16
    for i in range(16):
        style[f"dot{i}"] = [p.comment(SOLID, int(44 + cell * i + cell / 2 - 8), 57, 16, 18, DOT_PX, OFF)]
    ui["l1"] = [p.comment("ACTIVE  —", 12, 75, 508, 19, ACTIVE_PX, LABEL, bold=True)]
    ui["l2"] = [p.comment("arming…", 12, 94, 508, 16, STATE, AMBER)]
    l3 = p.comment("", 12, 110, 508, 14, SMALL, DIM)
    ui["l3"] = [l3]
    b_send = button(p, "SEND NOW", 12, 126, 84, "Send", "Send the selected pattern again now.")
    b_scan = button(p, "SCAN PROJECT", 102, 126, 100, "Scan", "Read all 128 kit names and pattern→kit links (~16 s).")
    t_notes = toggle(p, "NOTES → PTN", 208, 126, 96, "NotesToPattern",
                     "Clip notes select patterns: note 0–127 = A01–H16, any channel, note-on only.")
    p.comment("PC CH", 310, 129, 34, 14, SMALL, DIM)
    chbox = numbox(p, 346, 126, 44, CTRL_H, "Ch", "PC Channel", 1, 16, 14,
                   "Program Change channel = the Rytm's PRG CH IN channel (AUTO -> its auto channel, 14 on this unit).")
    ui["iolabel"] = [p.comment("reading the track's MIDI routing…", 12, 148, 508, 14, SMALL, DIM)]

    # ---------------------------------------------------------- zone 2: KIT
    p.panel(532, 2, 422, 164, PANEL)
    p.header("KIT", 538, 3, 40)
    kmenu = umenu(p, 538, 19, 320, "KitMenu")
    p.comment("Kit #", 864, 21, 32, 14, SMALL, DIM)
    kbox = numbox(p, 898, 19, 50, CTRL_H, "Kit", "Kit", 1, 128, 1, "Kit 1–128 for LOAD KIT / AUTO-LOAD. Automatable.")
    ui["kitsel"] = [p.comment("selected kit 1", 538, 39, 410, 17, STATE, LABEL)]
    b_load = button(p, "LOAD KIT → WORK BUFFER", 538, 58, 170, "LoadKit",
                    "Unofficial sysex route (verified 2026-10-25): replaces the work-buffer kit at once, playing or not. "
                    "Unsaved kit edits are lost.")
    t_auto = toggle(p, "AUTO-LOAD", 714, 58, 84, "AutoKit", "Load the kit whenever Kit # changes (UI or automation). Off by default.")
    p.comment("Unofficial sysex route: replaces the work-buffer kit at once. Unsaved kit edits are lost; the unit still "
              "shows the pattern's own kit slot (SAVE KIT writes there). The next pattern change recalls that pattern's kit.",
              538, 80, 410, 48, SMALL, DIM, linecount=4)
    p.comment("Clip recall: automate Bank / Pattern / Kit, or NOTES → PTN (note 0–127 = A01–H16). While playing, "
              "patterns change at the pattern end (CHNG).", 538, 130, 410, 34, SMALL, DIM, linecount=3)

    # ---------------------------------------------------------- zone 3: TRANSPORT (shared strip, report §3.2)
    p.panel(960, 2, 144, 164, PANEL)
    p.header("TRANSPORT", 966, 3, 80)
    p.comment("BPM", 966, 20, 30, 14, SMALL, DIM)
    style["run"] = [p.comment(SOLID, 966, 36, 20, 22, 16, OFF)]
    bpm = numbox(p, 990, 34, 92, 26, "BPM", "BPM", 20., 999., 120., "Live's tempo, both ways. Not stored with the device.",
                 size=BIG, unitstyle=1, invisible=2)
    ui["bpm"] = [bpm]
    p.comment("BAR.BEAT", 966, 61, 60, 13, SMALL, DIM)
    ui["bb"] = [p.comment("—", 966, 74, 132, 24, BIG, LABEL, bold=True)]
    style["wordbg"] = [p.panel(966, 100, 132, 24, RECESS, border=OFF)]
    word = p.comment("ARMING", 968, 103, 128, 18, STATE, OFF, bold=True, textjustification=1)
    ui["word"] = [word]
    style["wordc"] = [word]
    b_perf = button(p, "PERF VIEW", 966, 128, 132, "PerfView", "Open the floating PERF VIEW window (big pattern, BPM, bar.beat).")
    p.comment("clock: Live's MIDI sync", 966, 148, 132, 14, SMALL, DIM)

    # ---------------------------------------------------------- overlay: not connected
    # hidden until rytmswitcher.js reports conn 0; ignoreclick keeps every control underneath usable
    veil = p.box("panel", 0, PY_OFF, W, H, pres=[0, 0, W, H], mode=0, bgcolor=VEIL, bgfillcolor_type="color",
                 bgfillcolor_color=VEIL, border=0, rounded=0, ignoreclick=1, hidden=1)

    # ---------------------------------------------------------- logic
    js = p.newobj(f"js {JS}", 400, 300, 140, 2, 4, ["", "", "", ""])
    mi = p.newobj("midiin", 600, 220, 50, 1, 1, ["int"])
    p.line(mi, js, 0, 1)
    mo = p.newobj("midiout", 400, 420, 50, 1, 0, [])
    p.line(js, mo, 0, 0)

    for src, sel, x in ((bankt, "bank", 20), (ptnt, "pattern", 120), (chbox, "chan", 220), (t_notes, "notesptn", 320),
                        (kbox, "kit", 420), (kmenu, "kitmenu", 520), (t_auto, "autokit", 620), (bpm, "settempo", 720)):
        pre = p.newobj(f"prepend {sel}", x, 250, 95, 1, 1, [""])
        p.line(src, pre, 0, 0)
        p.line(pre, js)

    for bid, text, x in ((b_send, "send", 840), (b_scan, "scan", 930), (b_load, "loadkit", 1020)):
        t = p.press(bid, x, 200)
        m = p.msg(text, x, 262, 60)
        p.line(t, m)
        p.line(m, js)

    # PERF VIEW: repaint first (the window shows only what changes), then open the floating subpatcher
    t_perf = p.press(b_perf, 1110, 200)
    t_ord = p.newobj("t b b", 1110, 262, 40, 1, 2, ["bang", "bang"])
    p.line(t_perf, t_ord)
    m_rep = p.msg("repaint", 1160, 292, 60)
    p.line(t_ord, m_rep, 1, 0); p.line(m_rep, js)
    m_open = p.msg("open", 1110, 292, 40)
    p.line(t_ord, m_open, 0, 0)
    pc = p.newobj("pcontrol", 1110, 322, 60, 1, 1, [""])
    p.line(m_open, pc)
    perf = p.box("newobj", 1110, 352, 60, 22, "p perf", numinlets=1, numoutlets=0, patcher=build_perf())
    p.line(pc, perf)
    s_ui = p.newobj("s ---rsw.ui", 560, 330, 80, 1, 0, [])
    p.line(js, s_ui, 1, 0)

    mi_out = p.newobj("midiinfo", 1240, 330, 60, 2, 1, [""])     # port names: the Rytm's port exists only while connected
    mi_in = p.newobj("midiinfo", 1320, 330, 60, 2, 1, [""])
    t_ports = p.newobj("t b b", 1240, 270, 40, 1, 2, ["bang", "bang"])
    p.line(js, t_ports, 2, 0)
    m_in = p.msg("-1", 1320, 300, 30)                           # -1 in the right inlet = input devices, no "set"
    p.line(t_ports, m_in, 1, 0); p.line(m_in, mi_in, 0, 1)
    p.line(t_ports, mi_out, 0, 0)
    for src, sel, x in ((mi_out, "portout", 1240), (mi_in, "portin", 1320)):
        pre = p.newobj(f"prepend {sel}", x, 360, 75, 1, 1, [""])
        p.line(src, pre); p.line(pre, js)

    # load: init the js, start the bar.beat poll, (re)write the Push bank
    ltd = p.newobj("live.thisdevice", 1020, 120, 100, 1, 3, ["bang", "int", "int"])
    t_load = p.newobj("t b b b", 1020, 150, 60, 1, 3, ["bang", "bang", "bang"])
    p.line(ltd, t_load)
    m_init = p.msg("init", 1020, 175, 50)
    p.line(t_load, m_init, 0, 0); p.line(m_init, js)
    # Max's transport follows Live's; polled at 20 Hz, the js forwards bar.beat only when the beat changes
    m_on = p.msg("1", 1500, 150, 30)
    p.line(t_load, m_on, 1, 0)
    qm = p.newobj("qmetro 50", 1500, 180, 70, 2, 1, ["bang"])
    p.line(m_on, qm)
    tp = p.newobj("transport", 1500, 210, 90, 2, 9, ["int", "int", "float", "float", "float", "", "int", "float", ""])
    p.line(qm, tp)
    pk = p.newobj("pack 0 0", 1500, 240, 60, 2, 1, [""])
    p.line(tp, pk, 0, 0); p.line(tp, pk, 1, 1)
    pre = p.newobj("prepend barbeat", 1500, 270, 100, 1, 1, [""])
    p.line(pk, pre); p.line(pre, js)
    # Push/Move bank: rewritten on every load so the stored bank always matches BANK
    m_count = p.msg("count", 1650, 150, 50)
    p.line(t_load, m_count, 2, 0)
    banks = p.newobj("live.banks", 1650, 180, 80, 1, 1, [""])
    p.line(m_count, banks)
    r_count = p.newobj("route count", 1650, 210, 80, 1, 2, ["", ""])
    p.line(banks, r_count)
    s_zero = p.newobj("sel 0", 1650, 240, 50, 1, 2, ["bang", ""])
    p.line(r_count, s_zero)
    names = " ".join(f'"{n}"' if " " in n else n for n in BANK)
    m_new = p.msg(f"new 0 Switcher {names}", 1650, 270, 300)
    m_edit = p.msg(f"edit 0 Switcher {names}", 1650, 300, 300)
    p.line(s_zero, m_new, 0, 0); p.line(s_zero, m_edit, 1, 0)
    p.line(m_new, banks); p.line(m_edit, banks)

    text_sels = ["bank", "ptn", "kitnum", "kitmenu"]
    text_targets = {"bank": [bankt], "ptn": [ptnt], "kitnum": [kbox], "kitmenu": [kmenu], **ui}
    sels = text_sels + ["kitclear", "kititem"] + list(ui) + [s for s in style if s not in ui] + ["conn"]
    rt = p.routed(js, 1, sels, 400, 470, text_targets, style)
    m_clear = p.msg("clear", 400, 650, 50)
    p.line(rt, m_clear, sels.index("kitclear"), 0); p.line(m_clear, kmenu)
    p_item = p.newobj("prepend append", 460, 650, 110, 1, 1, [""])
    p.line(rt, p_item, sels.index("kititem"), 0); p.line(p_item, kmenu)
    s_conn = p.newobj("sel 0 1", 1300, 650, 60, 1, 3, ["bang", "bang", ""])
    p.line(rt, s_conn, sels.index("conn"), 0)
    for i, hide in ((0, 0), (1, 1)):
        m = p.msg(f"hidden {hide}", 1300 + 70 * i, 680, 60)
        p.line(s_conn, m, i, 0)
        p.line(m, veil); p.line(m, nc)

    st = p.newobj("route set", 1450, 470, 60, 1, 2, ["", ""])     # status text (outlet 3) borrows the third line
    p.line(js, st, 3, 0)
    ps = p.newobj("prepend set", 1450, 510, 80, 1, 1, [""])
    p.line(st, ps, 0, 0); p.line(ps, l3)

    # Max draws the FIRST box in the list on top, so background panels must come last (stock Ableton devices do the
    # same) or they hide every control in Live; the overlay goes first, its label above it, the word panel above zones.
    order = {nc: -2, veil: -1}
    p.boxes.sort(key=lambda b: order.get(b["box"]["id"], 0 if b["box"]["maxclass"] != "panel"
                                         else (1 if b["box"]["id"] in style["wordbg"] else 2)))
    return p


# ================================================================ PERF VIEW window (floating subpatcher)
def build_perf():
    p = Patch()
    ui, style = {}, {}
    p.panel(0, 0, PERF_W, PERF_H, PANEL, border=PANEL)
    for text, x in (("ACTIVE", 16), ("QUEUED", 146), ("BPM", 276), ("BAR.BEAT", 456)):
        p.comment(text, x, 8, 110, 17, STATE, DIM)
    ui["perfptn"] = [p.comment("—", 16, 26, 120, 58, 48, LABEL, bold=True)]
    ui["perfq"] = [p.comment("—", 146, 26, 120, 58, 48, AMBER, bold=True)]
    ui["perfbpm"] = [p.comment("—", 276, 26, 170, 58, 48, LABEL, bold=True)]
    ui["bb"] = [p.comment("—", 456, 38, 148, 40, 32, LABEL, bold=True)]
    style["wordbg"] = [p.panel(16, 92, 190, 30, RECESS, border=OFF)]
    word = p.comment("ARMING", 20, 96, 182, 24, BIG, OFF, bold=True, textjustification=1)
    ui["word"] = [word]
    style["wordc"] = [word]
    style["run"] = [p.comment(SOLID, 216, 90, 30, 32, 24, OFF)]
    ui["perfkit"] = [p.comment("kit —", 256, 94, 348, 26, BIG, LABEL)]
    ui["perfbank"] = [p.comment("BANK A", 16, 136, 90, 17, STATE, DIM)]
    cell = (PERF_W - 16 - 110) / 16
    for i in range(16):
        x = int(110 + cell * i)
        style[f"dot{i}"] = [p.comment(SOLID, x + 2, 126, 26, 32, 24, OFF)]
        p.comment(str(i + 1), x + 2, 160, 26, 15, SMALL, DIM, textjustification=1)

    p.newobj("inlet", 700, 20, 30, 0, 1, [""])                   # [pcontrol] opens this window through the inlet
    lb = p.newobj("loadbang", 700, 60, 60, 1, 1, ["bang"])
    # float flags must be set BEFORE the window opens, or Live drops out of full screen (MPG "Pop-out Windows")
    flags = p.msg("window flags float, window flags nogrow, window exec, title \"Rytm PERF\"", 700, 90, 330)
    tp = p.newobj("thispatcher", 700, 120, 80, 1, 2, ["", ""])
    p.line(lb, flags); p.line(flags, tp)
    rcv = p.newobj("r ---rsw.ui", 700, 160, 80, 0, 1, [""])
    sels = list(ui) + [s for s in style if s not in ui]
    p.routed(rcv, 0, sels, 700, 200, ui, style)
    order = {style["wordbg"][0]: 1}
    p.boxes.sort(key=lambda b: 0 if b["box"]["maxclass"] != "panel" else order.get(b["box"]["id"], 2))
    return patcher_dict(p, [120.0, 120.0, float(PERF_W), float(PERF_H)], toolbarvisible=0, statusbarvisible=0,
                        enablehscroll=0, enablevscroll=0, description="Rytm Switcher PERF VIEW", digest="")


def patcher_dict(p, rect, **kw):
    d = {"fileversion": 1, "appversion": {"major": 9, "minor": 1, "revision": 5, "architecture": "x64", "modernui": 1},
         "classnamespace": "box", "rect": rect, "bglocked": 0, "openinpresentation": 1, "default_fontsize": 10.0,
         "default_fontface": 0, "default_fontname": "Arial", "gridonopen": 1, "gridsize": [15.0, 15.0],
         "gridsnaponopen": 1, "objectsnaponopen": 1, "statusbarvisible": 2, "toolbarvisible": 1, "lefttoolbarpinned": 0,
         "toptoolbarpinned": 0, "righttoolbarpinned": 0, "bottomtoolbarpinned": 0, "toolbars_unpinned_last_save": 0,
         "tallnewobj": 0, "boxanimatetime": 200, "enablehscroll": 1, "enablevscroll": 1, "style": "",
         "subpatcher_template": "", "boxes": p.boxes, "lines": p.lines, "dependency_cache": [], "autosave": 0}
    d.update(kw)
    return d


DESC = (f"{NAME} — Analog Rytm MKII pattern and kit switcher. Bank/pattern selection by Program Change with the loaded "
        "pattern read back from the unit (loaded vs queued), kit names scanned from the unit, kit loading through the "
        "unofficial sysex work-buffer route. Bank, Pattern and Kit are automatable (Push bank 'Switcher'); clip notes can "
        "select patterns; PERF VIEW opens a floating big-number window. Nothing is transmitted on load or preset restore.")


def build():
    """Return the device's top-level patcher dict (no files written)."""
    p = build_device()
    return {"patcher": patcher_dict(p, [100.0, 100.0, 1800.0, 1100.0], openrect=[0.0, 0.0, float(W), float(H)],
                                    devicewidth=float(W), description=DESC, digest="Analog Rytm pattern and kit switcher",
                                    tags="Analog Rytm Elektron pattern kit program change")}


def write(patcher):
    maxpat = json.dumps(patcher, indent=1)
    open(os.path.join(HERE, f"{NAME}.maxpat"), "w").write(maxpat)
    body = maxpat.encode()
    amxd = (b"ampf" + struct.pack("<I", 4) + b"mmmm" + b"meta" + struct.pack("<I", 4) + struct.pack("<I", 0)
            + b"ptch" + struct.pack("<I", len(body)) + body)
    open(os.path.join(HERE, f"{NAME}.amxd"), "wb").write(amxd)
    print(f"wrote {NAME}.maxpat ({len(patcher['patcher']['boxes'])} boxes) and {NAME}.amxd ({len(amxd)} bytes)")


def install():
    os.makedirs(INSTALL_DIR, exist_ok=True)
    for f in (f"{NAME}.amxd", JS):
        shutil.copy2(os.path.join(HERE, f), os.path.join(INSTALL_DIR, f))
    print(f"installed -> {INSTALL_DIR}")


if __name__ == "__main__":
    write(build())
    if "--no-install" not in sys.argv:
        install()
