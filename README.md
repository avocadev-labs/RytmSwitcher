# Rytm Switcher v0.2 — Max for Live device for the Analog Rytm MKII

Repo: `~/github/RytmSwitcher` (imported 2026-11-03 from `~/Desktop/Rytm Switcher/`, which is now superseded). Installed device: `User Library/Presets/MIDI Effects/Max MIDI Effect/Rytm Switcher/Rytm Switcher.amxd`
(+ `rytmswitcher.js`, which must stay beside the .amxd). Separate from Octatrack Bridge; nothing is shared at run time.

**Scope of v0.1:** switch patterns and kits inside the project currently loaded on the unit, with the unit's real state read back.
No sound editing, no sample transfer, no audio routing.

## What was verified on the unit (2026-10-25, Rytm MKII over USB, Overbridge Engine running alongside)

| Question | Result | How |
|---|---|---|
| How does a pattern change work over MIDI? | **Program Change 0–127 = A01–H16** on the unit's PRG CH IN channel (here AUTO = channel 14). Verified: PC 6 switched the loaded pattern within ~136 ms with the sequencer stopped; PC 5 back in ~147 ms. While the sequencer runs the manual says the change is **queued to the pattern end** (or the CHNG length). | manual 8.6 / 11.1.1 / 14.5.1, `verification/2026-10-25_pc_test_log.txt` |
| Does the unit report the change back? | **No Program Change was echoed** for a change we triggered over MIDI, even with PRG CH SEND on. PRG CH SEND does report changes made on the panel. | same log |
| How can "active vs queued" be shown, then? | By reading the **work-buffer pattern** (sysex request `0x6A`, reply `0x5A`): header byte 8 = index of the loaded pattern, unpacked byte `0x3325` = the kit it is linked to (255 = pattern never used). ~110 ms per read, 15 KB. | `rytm_verify.py probe` |
| Can a kit be selected independently of the pattern? | **Not through any documented MIDI message.** Appendix C has no kit select CC/NRPN, Program Change only selects patterns, and the pattern recalls its own linked kit. The only independent route is the **unofficial sysex work-buffer load** (Elektronauts "change kit using MIDI", libanalogrytm / rytm-rs): request flash kit N (`0x62` → dump `0x52`), rewrite byte 5 of the dump to `0x58`, send it back. Verified: work-buffer kit content became "KIT 1" **75 ms** after sending; the pattern was untouched; re-sending the captured original restored "KIT 5". | `verification/2026-10-25_kitload_test_log.txt` |
| Can kit names be read reliably? | **Yes.** Every kit dump carries the name at unpacked offset 4 (15 ASCII bytes, checksum-verified). All 128 names take ~2 s (3 KB each, ~13 ms round trip). The work-buffer kit request `0x68` returns the loaded kit and its slot. | `rytm_verify.py kits` |

### Limitations you should know before relying on it

1. **Kit loading is unofficial.** It is the same mechanism rytm-rs and libanalogrytm use (firmware 1.70 structures; the unit here answered with the expected sizes). Elektron does not document or support it; a future OS could change the format. Nothing is written to the +Drive: only the work buffer changes.
2. **The kit slot number on the unit does not follow.** After a sysex kit load the unit still shows the pattern's own kit slot (observed: content "KIT 1", slot stayed 5). Pressing SAVE KIT on the unit would then save the loaded content **into the pattern's own slot**. To keep a kit choice permanently, load it on the unit (or save on the unit knowingly).
3. **Unsaved edits of the current kit are discarded** by a kit load, exactly as on the panel. The device cannot ask first; the AUTO-LOAD toggle is off by default for that reason.
4. **Switching patterns recalls the pattern's linked kit**, so a kit loaded by sysex only lasts until the next pattern change to a pattern with a different kit link.
5. **Kit load timing is immediate**, not queued to the pattern end. If you want the kit to land with the pattern, load it after the pattern change is confirmed (the ACTIVE line turns to the new pattern), or link the kit on the unit.
6. **Confirmation is polled**, not pushed: the device reads the work-buffer pattern every 300 ms while a change is pending and every 2 s otherwise, plus the work-buffer kit every 2 s. Overbridge Engine polls the same unit at the same time; both worked side by side during the tests.
7. **The unit must have PRG CH RECEIVE on** and the device's PC CH must equal the unit's PRG CH IN channel (AUTO → the auto channel; here 14). Both were already set on this unit. `rytm_verify.py probe` prints them.
8. **Live clips cannot contain Program Change**, so clip recall uses either clip envelopes on the Bank / Pattern / Kit parameters, or **NOTES → PTN**: a note in a MIDI clip on the device's track selects a pattern (note number 0–127 = A01–H16, any channel, note-on only).

## The device

| Control | What it does |
|---|---|
| **BANK A–H / PTN 1–16** (parameters, automatable) | choose the pattern. Bank and pattern changes within 25 ms send **one** Program Change, so automation that moves both does not glitch through an intermediate pattern. |
| **16 dots** under the pattern tab | green = loaded on the unit, amber = queued (sent, unit has not switched yet), dark = unused pattern (known after a scan), grey = other, **hollow green** = last-known loaded pattern while the Rytm is not connected (assumed). Key in the header row. |
| **ACTIVE line** | loaded pattern and loaded kit (slot + name), as read from the unit |
| **QUEUED line** | `QUEUED B03 — waiting…` until the unit reports the pattern, then `in sync`; after 20 s without confirmation it says so and names the two usual causes |
| **third line** | the loaded pattern's own kit (from its link), scan progress, PC channel, enabled options |
| **SEND NOW** | re-send the selected pattern now (also what happens automatically on a change once armed) |
| **SCAN PROJECT** | read all 128 kit names and all 128 pattern→kit links (~16 s). Kit names alone are scanned automatically when the device arms. |
| **NOTES → PTN** | clip notes select patterns (see limitation 8) |
| **PC CH** | the Program Change channel, default 14 |
| **Kit menu / Kit #** (Kit # is the automatable parameter) | choose a kit by name or number |
| **LOAD KIT → WORK BUFFER** | the sysex route described above |
| **AUTO-LOAD** | load whenever Kit # changes (UI or automation). Off by default. |
| **TRANSPORT strip** (right edge, same order as the other Avocado devices) | RUN lamp (red while Live plays), **BPM** (18 px, two-way with Live's tempo; not stored, not automatable), **bar.beat** of Live's transport, and the **state word**: IN SYNC (green), QUEUED (amber), SELECTED / NOT CONFIRMED (hollow amber), NO RYTM / ARMING / WAITING (hollow grey). No SYNC BPM / SYNC RUN / RESYNC: this device sends no clock or start/stop; the Rytm follows Live through Live's own MIDI sync settings. |
| **PERF VIEW** | opens a floating window (`[pcontrol]` → `[p perf]`, `window flags float` set at load): active and queued pattern and BPM at 48 px, bar.beat 32 px, state word, RUN lamp, kit, and the 16 dots of the bank at 24 px. Untested in Live: reload/Freeze behaviour and window placement are unknown. |
| **Push / Move bank** "Switcher" | Bank, Pattern, NotesToPattern, PC Channel, Kit, AutoKit (GUI order). Written with `[live.banks]` on every load (`new` when the device has no bank, `edit` otherwise). |
| **Grey overlay + NOT CONNECTED** | shown while the Rytm is not connected; controls stay usable underneath. Every 2 s `[midiinfo]` lists the MIDI ports; connected = a port named \*rytm\* (CoreMIDI name `Elektron Analog Rytm MKII`, matched on "rytm" because the Octatrack is also "Elektron …"), or a Rytm sysex reply within the last 6 s. If Max lists no hardware ports at all, only the replies count. Clears by itself on reconnect. |

**Transmission policy.** Nothing is sent when the device loads, when the set loads, or when a preset is restored. 0.8 s after loading it arms itself
(green dot), scans the kit names, and from then on UI moves, automation, clip notes and button presses transmit. Pattern changes made on
the unit's panel arrive as Program Change and move the UI without being echoed back.

## Live setup

1. MIDI track, drop **Rytm Switcher** on it. The device reads the track routing and warns on the bottom line if either side is not the Rytm.
2. *MIDI From*: `Elektron Analog Rytm MKII`, channel **All** (the device filters), Monitor **In**. This carries the sysex replies and panel Program Changes.
3. *MIDI To*: `Elektron Analog Rytm MKII`. Nothing else on this track should address the Rytm; the device does not pass incoming MIDI through.
4. Rytm: SETTINGS › MIDI CONFIG › SYNC › **PRG CH RECEIVE on** (PRG CH SEND on if you want panel changes mirrored); PORT CONFIG › INPUT FROM / OUTPUT TO include **USB**.
5. Not yet done in this session: loading the .amxd inside Live itself (Live 12.4 beta with Max 9.1.5 is installed; the patcher targets that Max version). First thing to check when you open it: the ACTIVE line fills within ~2 s.

## Files and tests

- `build_rytm_switcher.py` — generates the .maxpat/.amxd and installs it: `python3 build_rytm_switcher.py` (`--no-install` to only write).
  Importing it has no side effects; `build()` returns the patcher dict.
- `rytmswitcher.js` — all logic (ES5 for Max's js object), including the colour language (`STYLE`) and change-only display
  (a UI message is sent only when its content changed; `repaint` re-sends everything). `node tests/rytmswitcher_test.js`
  runs the logic checks with Max shimmed.
- `python3 -m unittest tests/test_layout.py` — presentation geometry: inside the device and a zone, no overlaps, text ≥ 9 px,
  controls ≥ 16 px tall, LEDs r ≥ 3.5, static text fits, Push bank names are Automated parameters, every js display
  selector is routed. The same for the PERF window.
- `python3 tools/preview.py [dir]` — renders device and PERF window to SVG/PNG in a busy demo state (default `/tmp/rytm-switcher-preview`).
- `rytm_verify.py` — probe / kits / links / pc / kitload against the connected unit (uses the Octatrack Bridge midienv:
  `~/.claude/jobs/ba686aeb/tmp/midienv/bin/python rytm_verify.py probe`). `kitload N` backs the work-buffer kit up first; `kitload restore` undoes it.
- `verification/` — today's raw test logs and the work-buffer kit dump captured before the kit test (`…kit5_workbuffer_as_found.syx`, the unit's unsaved KIT 5 state at 2026-10-25, restored afterwards).

Sources: Analog Rytm MKII manual OS 1.72 (8.6 MIDI notes, 11.1.1 selecting a pattern, 14.5 MIDI config, Appendix C);
libanalogrytm `sysex.h`/`kit.h`/`pattern.h`/`global.h` (via the rytm-sys 0.1.5 crate on this Mac); Elektronauts threads
"Does anyone know a midi or sysex message that will change just the current kit?" and "Rytm Sysex list?".
