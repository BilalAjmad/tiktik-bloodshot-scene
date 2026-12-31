# -*- coding: utf-8 -*-
"""Generate the TIK TIK Part 1 Urdu dialogue clips with edge-tts (free).

Output: voice/lines/<cue>.mp3
Voices: ur-PK-AsadNeural (male), ur-PK-UzmaNeural (female).
The Urdu script is the TTS source on purpose (correct pronunciation);
the Roman text lives in docs/SCRIPT.md for review only.

Usage:
  D:\\bs\\tts-venv\\Scripts\\python.exe scripts\\make_voice.py
"""
from __future__ import annotations

import asyncio
import sys
from pathlib import Path

import edge_tts

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "voice" / "lines"
OUT.mkdir(parents=True, exist_ok=True)

# cue, voice, rate, pitch, Urdu line
LINES = [
    ("d1_father",      "ur-PK-AsadNeural", "-8%",  "-4Hz",  "سنو… یہ کیا ہے؟"),
    ("d2_mother",      "ur-PK-UzmaNeural", "-5%",  "+0Hz",  "ٹک ٹک… باہر سے آ رہی ہے۔"),
    ("d3_child",       "ur-PK-UzmaNeural", "+10%", "+38Hz", "ابا… مجھے ڈر لگ رہا ہے۔"),
    ("d4_grandmother", "ur-PK-UzmaNeural", "-12%", "-24Hz", "چپ… دروازے کی طرف مت دیکھو۔"),
    ("d5_father",      "ur-PK-AsadNeural", "-10%", "-6Hz",  "دروازہ… بند ہی ہے نا؟"),
]


async def one(cue: str, voice: str, rate: str, pitch: str, text: str) -> None:
    dest = OUT / f"{cue}.mp3"
    communicate = edge_tts.Communicate(text, voice, rate=rate, pitch=pitch)
    await communicate.save(str(dest))
    print(f"OK {cue:16s} {voice:18s} {dest.stat().st_size:>7d} bytes")


async def main() -> int:
    for cue, voice, rate, pitch, text in LINES:
        for attempt in range(3):
            try:
                await one(cue, voice, rate, pitch, text)
                break
            except Exception as exc:  # network flakiness -> retry
                print(f"RETRY {cue} attempt {attempt + 1}: {exc}", file=sys.stderr)
                await asyncio.sleep(2 + attempt * 2)
        else:
            print(f"FAIL {cue}", file=sys.stderr)
            return 1
    print("ALL_VOICE_CLIPS_DONE")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
