# TIK TIK — Part 1 🎬

A short **silhouette-horror scene** made entirely in [**Bloodshot**](https://github.com/anomalyco/bloodshot) (code-first film studio) — **not Blender**. 16:9 landscape, roughly 15–30 seconds, with Urdu character dialogue plus synthesized SFX and score.

**There is no narration / voice-over.** The story is told purely through the scene: picture, ambience, sound effects, music and the family's spoken lines.

> ⚠️ Bloodshot is early software (`0.1.x`). This project pins engine tag **`v0.1.2`** (Blood `0.0.23`). Windows support is experimental; this repo records one machine's working setup and the exact commands that were verified.

## Status

**Progress: 71% complete (15 of 21 tasks done).** All six shots and the full audio bed are implemented in `film/tiktik.blood`; the film compiles and `verify tiktik` is **CLEAN across all 2220 frames (0 findings)**, `--lint` reports `clean=true, defects=0`, and the audio gate passes (−19.55 LUFS, −1.25 dBTP, clean start). Key-frame stills were visually reviewed and one polish pass was applied. A 540p review render with audio is in progress; 1080p final render, QA and the GitHub Release remain. On this machine the native D3D12 UI pipeline fails on the old Quadro driver, so frames render through the software adapter with **`BLOOD_UI_FORCE_WARP=1`**.

- [x] 1. Plan + scene script approved — narration removed; dialogue + SFX + music only
- [x] 2. GitHub repo + README + `.gitignore`
- [x] 3. Portable LLVM 23.1.7 installed at `D:\bs\llvm` (clang/lld-link/compiler-rt detected by setup)
- [x] 4. Bloodshot `v0.1.2` source at `D:\bs\bloodshot` (detached tag `51d990d`)
- [x] 5. `windows-setup.ps1` dependencies staged and delay-load verified (Blood `0.0.23 #5451f8f8`, std store, pkg 9 dirs/15 members, wgpu-native v29, FFmpeg 8.1.3 GPL, zlib 1.3.2)
- [x] 6. `bloodshot.cmd verify copper_relay` → `CLEAN` across 150 frames (toolchain proven)
- [ ] 7. Benchmark seconds/frame → lock fps, duration and final shot count
- [ ] 8. Urdu dialogue clips generated (first-pass `edge-tts` clips in `voice/lines/`; listening approval + possible re-voice pending)
- [x] 9. Film `film/tiktik.blood` builds and verifies (`CLEAN`, 2220 frames)
- [x] 10. S1 — house establishing shot
- [x] 11. S2 — distant tik-tik figure
- [x] 12. S3 — interior wakes
- [x] 13. S4 — fear reactions
- [x] 14. S5 — shadow under the door + knock flash
- [x] 15. S6 — cliffhanger + TIK TIK title card
- [x] 16. Audio: tik-tik SFX, drone/heartbeat bed, knock and dialogue mix
- [x] 17. `verify` + `--lint` reach `CLEAN` (audio QA also passes)
- [ ] 18. Stills / contact-sheet visual review (WARP-rendered 960×540 frames under review)
- [ ] 19. Final 1080p render
- [ ] 20. QA: decode check, loudness and true peak
- [ ] 21. MP4 on a GitHub Release + final status update

## The scene (Part 1)

Night. An old courtyard house. A distant figure makes an ambiguous human **"tik-tik"** sound. The family inside hears it and freezes with fear. The sound reaches the door — cut to black. Part 2 continues later.

Full script, Urdu dialogue and shot list: [`docs/SCRIPT.md`](docs/SCRIPT.md).

### Voice audition (first pass)

Generated with free `edge-tts` (`ur-PK-AsadNeural` / `ur-PK-UzmaNeural`, pitch/rate treated per character):

- `voice/lines/d1_father.mp3` — سنو… یہ کیا ہے؟ (3.38 s)
- `voice/lines/d2_mother.mp3` — ٹک ٹک… باہر سے آ رہی ہے۔ (3.89 s)
- `voice/lines/d3_child.mp3` — ابا… مجھے ڈر لگ رہا ہے۔ (3.29 s)
- `voice/lines/d4_grandmother.mp3` — چپ… دروازے کی طرف مت دیکھو۔ (4.27 s)
- `voice/lines/d5_father.mp3` — دروازہ… بند ہی ہے نا؟ (3.96 s)

Listen and tell me if any voice/line should be regenerated (or replace a file with your own recording using the same cue name).

## Repository layout

```
film/      Bloodshot film sources (synced into the engine's examples tree)
voice/     Final Urdu dialogue clips (mp3; 48 kHz wav intermediates are ignored)
scripts/   dev-env.ps1 (D: paths), sync and render helpers
docs/      Script, decisions, benchmark and verified runbook
renders/   Local MP4 output (ignored by git; the MP4 ships via GitHub Releases)
stills/    Review frames and contact sheets
```

The Bloodshot engine is cloned separately at `D:\bs\bloodshot` and is **not** committed here.

## Build (this machine)

```powershell
# 1. Load D:-drive build environment (LLVM, cache, temp, CPU tracer)
. D:\bs\tiktik-scene\scripts\dev-env.ps1

# 2. One-time engine setup (outside this repo)
cd D:\bs\bloodshot
.\scripts\windows-setup.ps1
.\scripts\bloodshot.cmd verify copper_relay
```

### Verified film workflow (this machine)

The engine checkout is `D:\bs\bloodshot`; our canonical source is `film/tiktik.blood`.

```powershell
# Sync film + normalized voice clips into the engine tree
powershell -ExecutionPolicy Bypass -File D:\bs\tiktik-scene\scripts\sync-film.ps1

# Verify (CPU structural checks; no GPU)
. D:\bs\tiktik-scene\scripts\dev-env.ps1
cd D:\bs\bloodshot
.\scripts\bloodshot.cmd verify tiktik

# Render stills / video: the Quadro K5100M D3D12 pipeline is broken
# (CreateGraphicsPipelineState 0x80004005), so force the WARP software adapter.
$env:BLOOD_UI_FORCE_WARP = "1"
. .\target\win\env.ps1
#   review stills (960x540 = exact point space, no crop):
.\target\tiktik.exe --size 960x540 --scale 1 --stills target\tk --at f180,f540,f840,f1320,f1830,f2012,f2130
#   full review cut with audio:
.\target\tiktik.exe -o D:\bs\tiktik-scene\renders\tiktik-part1-540p.mp4 --layout-size
```

`--layout-size` exports one pixel per 960×540 layout point while keeping the authored 60 fps, shutter and audio. Final 1080p uses the default canvas (drop `--layout-size`).

## Credits / legal

- Engine: [anomalyco/bloodshot](https://github.com/anomalyco/bloodshot) under its own license.
- Story, scene code and voice direction: this repository's author.
