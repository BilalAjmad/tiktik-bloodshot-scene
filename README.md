# TIK TIK — Part 1 🎬

A short **silhouette-horror scene** made entirely in [**Bloodshot**](https://github.com/anomalyco/bloodshot) (code-first film studio) — **not Blender**. 16:9 landscape, roughly 15–30 seconds, with Urdu character dialogue plus synthesized SFX and score.

**There is no narration / voice-over.** The story is told purely through the scene: picture, ambience, sound effects, music and the family's spoken lines.

> ⚠️ Bloodshot is early software (`0.1.x`). This project pins engine tag **`v0.1.2`** (Blood `0.0.23`). Windows support is experimental; this repo records one machine's working setup and the exact commands that were verified.

## Status

**Progress: 9% complete (2 of 21 tasks done).** Plan and scene script approved (narration removed); GitHub repository scaffolded.

- [x] 1. Plan + scene script approved — narration removed; dialogue + SFX + music only
- [x] 2. GitHub repo + README + `.gitignore`
- [ ] 3. Portable LLVM 23.1.7 installed at `D:\bs\llvm`
- [ ] 4. Bloodshot `v0.1.2` source at `D:\bs\bloodshot`
- [ ] 5. `windows-setup.ps1` dependencies staged (Blood toolchain, pkg, wgpu-native, FFmpeg 8.1.3, zlib)
- [ ] 6. `bloodshot.cmd verify copper_relay` → `CLEAN` across 150 frames
- [ ] 7. Benchmark seconds/frame → lock fps, duration and final shot count
- [ ] 8. Urdu dialogue clips generated and voice-approved
- [ ] 9. Film skeleton (`main.blood`) builds and verifies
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
