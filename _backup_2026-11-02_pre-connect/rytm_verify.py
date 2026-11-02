#!/usr/bin/env python3
"""rytm_verify.py — command-line checks against a connected Analog Rytm MKII (USB MIDI), the facts the device relies on.

  probe                 read-only: MIDI config flags, loaded pattern + its kit, work-buffer kit name   (~0.3 s)
  kits                  read-only: the 128 kit names                                                    (~2 s)
  links                 read-only: pattern -> kit map, 255 = pattern never used                         (~14 s)
  pc <0-127> [ch]       send a Program Change (default: the unit's PRG CH IN channel) and poll until the loaded pattern matches
  kitload <0-127>       load flash kit N into the work buffer by the sysex route, after saving the current work-buffer
                        kit to kit_wb_backup.syx; `kitload restore` sends that backup back
Requires mido + python-rtmidi (the midienv used for the Octatrack Bridge works)."""
import os, sys, time, mido

NAME = "Elektron Analog Rytm MKII"
HDR = [0x00, 0x20, 0x3C, 0x07, 0x00]
REQ_KIT, REQ_PAT, REQ_KIT_WB, REQ_PAT_WB, REQ_GLOBAL_WB = 0x62, 0x64, 0x68, 0x6A, 0x6D
BACKUP = os.path.join(os.path.dirname(os.path.abspath(__file__)), "kit_wb_backup.syx")


def req(idbyte, nr):
    return mido.Message("sysex", data=HDR + [idbyte, 1, 1, nr, 0, 0, 0, 5])


def unpack(p):
    out = []
    for g in range(0, len(p), 8):
        grp = p[g:g + 8]
        out.extend(c | ((grp[0] << (i + 1)) & 0x80) for i, c in enumerate(grp[1:]))
    return bytes(out)


class Rytm:
    def __init__(self):
        self.inp = mido.open_input(NAME); self.out = mido.open_output(NAME)

    def ask(self, idbyte, nr, timeout=3.0):
        for _ in self.inp.iter_pending(): pass
        t0 = time.time(); self.out.send(req(idbyte, nr))
        while time.time() - t0 < timeout:
            for m in self.inp.iter_pending():
                d = m.data if m.type == "sysex" else ()
                if len(d) > 13 and list(d[:5]) == HDR and d[5] == idbyte - 0x10:
                    return bytes(d)
            time.sleep(0.002)
        sys.exit("no reply from the Rytm (INPUT FROM/OUTPUT TO = USB? another app holding the port?)")

    def kit(self, idbyte, nr=0):
        d = self.ask(idbyte, nr); raw = unpack(d[9:-4])
        return d, d[8], raw[4:19].split(b"\0")[0].decode("ascii", "replace")

    def pattern(self, idbyte, nr=0):
        d = self.ask(idbyte, nr); return d[8], unpack(d[9:-4])[0x3325]

    def global_flags(self):
        g = unpack(self.ask(REQ_GLOBAL_WB, 0)[9:-4])
        ch = lambda v: "AUTO" if v == 255 else str(v + 1)
        return {"auto channel": g[0x0B] + 1, "PRG CH IN channel": ch(g[0x19]), "PRG CH OUT channel": ch(g[0x1A]),
                "PRG CH RECEIVE": bool(g[0x25]), "PRG CH SEND": bool(g[0x26]), "CLOCK RECEIVE": bool(g[0x21]),
                "TRANSPORT RECEIVE": bool(g[0x23])}


def pat_name(i): return "ABCDEFGH"[i // 16] + f"{i % 16 + 1:02d}"


def main(argv):
    cmd = argv[1] if len(argv) > 1 else "probe"
    r = Rytm()
    if cmd == "probe":
        for k, v in r.global_flags().items(): print(f"  {k:20} {v}")
        p, k = r.pattern(REQ_PAT_WB); _, slot, name = r.kit(REQ_KIT_WB)
        print(f"  loaded pattern       {pat_name(p)}   its kit field = {k if k != 255 else 'none (empty pattern)'}")
        print(f"  work-buffer kit      slot {slot + 1}  name {name!r}")
    elif cmd == "kits":
        for i in range(128): print(f"  {i + 1:3}  {r.kit(REQ_KIT, i)[2]}")
    elif cmd == "links":
        for i in range(128):
            nr, k = r.pattern(REQ_PAT, i); print(f"  {pat_name(i)}  ->  {'(unused)' if k == 255 else 'kit ' + str(k + 1)}")
    elif cmd == "pc":
        target = int(argv[2]); flags = r.global_flags()
        ch = int(argv[3]) if len(argv) > 3 else (flags["auto channel"] if flags["PRG CH IN channel"] == "AUTO" else int(flags["PRG CH IN channel"]))
        t0 = time.time(); r.out.send(mido.Message("program_change", channel=ch - 1, program=target))
        print(f"sent PC {target} ({pat_name(target)}) on channel {ch}; polling the loaded pattern…")
        while time.time() - t0 < 60:
            p, k = r.pattern(REQ_PAT_WB)
            if p == target: print(f"  loaded after {(time.time() - t0) * 1000:.0f} ms (kit field {k})"); break
            time.sleep(0.2)
        else: print("  not loaded within 60 s: PRG CH RECEIVE off, wrong channel, or a very long pattern/CHNG")
    elif cmd == "kitload":
        if argv[2] == "restore":
            if not os.path.exists(BACKUP): sys.exit("no kit_wb_backup.syx to restore")
            r.out.send(mido.Message("sysex", data=open(BACKUP, "rb").read()[1:-1])); time.sleep(0.2)
            print("restored; work-buffer kit now", r.kit(REQ_KIT_WB)[2]); return
        n = int(argv[2]); d, slot, name = r.kit(REQ_KIT_WB)
        open(BACKUP, "wb").write(bytes([0xF0]) + d + bytes([0xF7])); print(f"work-buffer kit (slot {slot + 1} {name!r}) saved to {BACKUP}")
        flash, _, fname = r.kit(REQ_KIT, n); mod = bytearray(flash); mod[5] = 0x58
        t0 = time.time(); r.out.send(mido.Message("sysex", data=bytes(mod))); time.sleep(0.1)
        _, slot2, name2 = r.kit(REQ_KIT_WB)
        print(f"sent kit {n + 1} {fname!r} as work-buffer dump; {(time.time() - t0) * 1000:.0f} ms later the work buffer reads slot {slot2 + 1} {name2!r}")
        print("undo: rytm_verify.py kitload restore")
    else: sys.exit(__doc__)
    sys.stdout.flush(); os._exit(0)      # python-rtmidi can hang on port close


if __name__ == "__main__":
    main(sys.argv)
