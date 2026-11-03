# CLAUDE.md — RytmSwitcher

Coding guidelines: @~/private-projects/claude-infra/global/guidelines/max-for-live.md, @~/private-projects/claude-infra/global/guidelines/hardware.md, @~/private-projects/claude-infra/global/guidelines/python.md

Max for Live **MIDI Effect** that switches patterns (Program Change) and kits (unofficial sysex work-buffer load) on an
Elektron Analog Rytm MKII and reads the unit's real state back by polling sysex dumps. Stack: Max for Live (js), Python generator and verify tools, Node tests.

Team rules (clean code, structure, token efficiency, git workflow) come from the global `CLAUDE.md`; this file only adds
what is specific to this project.

## Branches

`main` (aa46633) is the untouched v0.1 import. Most advanced and INSTALLED: `visibility` (8f6aee5, v0.2: fonts >= 9 px,
TRANSPORT strip, PERF VIEW window; worktree `.claude/worktrees/visibility`). Unmerged, no remote.

## Commands (quiet variants — always use these)

| Task | Command |
|---|---|
| Generate patcher/.amxd + install | `python3 build_rytm_switcher.py` |
| Generate only | `python3 build_rytm_switcher.py --no-install` |
| Node tests | `node tests/rytmswitcher_test.js 2>&1 \| tail -n 40` |
| Layout tests (visibility branch) | `python3 -m unittest tests/test_layout.py 2>&1 \| tail -n 40` |
| Hardware probes (needs unit) | `python3 rytm_verify.py probe` (also `kits`, `links`, `pc`, `kitload`) |
| Layout previews (visibility branch) | `python3 tools/preview.py [out_dir]` |

## Architecture (one line)

`build_rytm_switcher.py` generates the patcher around `rytmswitcher.js` (all logic: PC, sysex dump parsing, polling, confirmation).

## Where things live

```
build_rytm_switcher.py   generator + install
rytmswitcher.js          device logic (must stay beside the .amxd)
rytm_verify.py           hardware verification CLI (mido)
tools/                   preview.py, preview_state.js (visibility branch)
tests/  verification/    node + layout tests; logged hardware runs and captured .syx
```

## Conventions specific to this project

- Edit the generator and `rytmswitcher.js`; never the generated `.maxpat`/`.amxd`.
- Hardware facts (PC 0-127 = A01-H16, kit load via request 0x62 -> byte 5 = 0x58, checksum = sum of packed bytes & 0x3FFF) are in README.md; don't change them without re-verifying on the unit.

## Workflow

- Plan/decisions: `docs/PLAN.md` and `docs/DECISIONS.md` once created by /plan-project.

## Gotchas

- Panels must be last in `boxes` (generator sorts them); a first-panel patcher showed a blank UI in Live.
- Delete the loaded device in Live and re-drag it after installing.
- `rytm_verify.py`: mido/python-rtmidi port close hangs, so scripts end with `os._exit`.
- Kit load discards unsaved kit edits and the unit's slot number does not follow; AUTO-LOAD is off by default.
- Loaded in Live 2026-11-02 (panel renders) but MIDI To was No Output: not functionally tested. v0.2 not yet seen in Live.
