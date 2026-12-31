# TIK TIK — Part 1 🎬

A short **silhouette-horror scene** made entirely in [**Bloodshot**](https://github.com/anomalyco/bloodshot) (code-first film studio) — **not Blender**. 16:9 landscape, roughly 15–30 seconds, with Urdu character dialogue plus synthesized SFX and score.

**There is no narration / voice-over.** The story is told purely through the scene: picture, ambience, sound effects, music and the family's spoken lines.

> ⚠️ Bloodshot is early software (`0.1.x`). This project pins engine tag **`v0.1.2`** (Blood `0.0.23`). Windows support is experimental; this repo records one machine's working setup and the exact commands that were verified.

## Status

**Progress: 23% complete (5 of 21 tasks done).** Plan/script approved (narration removed), repo live, Bloodshot `v0.1.2` cloned, portable LLVM 23.1.7 and all Windows native dependencies installed and delay-load verified (Blood 0.0.23 compiler, std store, 15 pkg members, wgpu-native v29, FFmpeg 8.1.3, zlib 1.3.2). First engine build + `copper_relay` verification is running; our film draft is discovered by the launcher.

- [x] 1. Plan + scene script approved — narration removed; dialogue + SFX + music only
- [x] 2. GitHub repo + README + `.gitignore`
- [x] 3. Portable LLVM 23.1.7 installed at `D:\bs\llvm` (clang/lld-link/compiler-rt detected by setup)
- [x] 4. Bloodshot `v0.1.2` source at `D:\bs\bloodshot` (detached tag `51d990d`)
- [x] 5. `windows-setup.ps1` dependencies staged and delay-load verified (Blood `0.0.23 #5451f8f8`, std store, pkg 9 dirs/15 members, wgpu-native v29, FFmpeg 8.1.3 GPL, zlib 1.3.2)
- [ ] 6. `bloodshot.cmd verify copper_relay` → `CLEAN` across 150 frames
- [ ] 7. Benchmark seconds/frame → lock fps, duration and final shot count
- [ ] 8. Urdu dialogue clips generated (first-pass `edge-tts` clips in `voice/lines/`; listening approval + possible re-voice pending)
- [ ] 9. Film `film/tiktik.blood` first draft written; builds and verifies (compile pending toolchain)
- [ ] 10. S1 — house establishing shot
- [ ] 11. S2 — distant tik-tik figure
- [ ] 12. S3 — interior wakes
- [ ] 13. S4 — fear reactions
- [ ] 14. S5 — shadow under the door (stretch)
- [ ] 15. S6 — cliffhanger + TIK TIK title card
- [ ] 16. Audio: tik-tik SFX, ambience, score and dialogue mix
- [ ] 17. `verify` + `--lint` reach `CLEAN`
- [ ] 18. Stills / contact-sheet visual review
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

The verified runbook, benchmark numbers and render commands are added to `docs/` as each step is proven.

## Credits / legal

- Engine: [anomalyco/bloodshot](https://github.com/anomalyco/bloodshot) under its own license.
- Story, scene code and voice direction: this repository's author.
