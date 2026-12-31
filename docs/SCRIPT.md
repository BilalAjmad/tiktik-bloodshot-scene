# TIK TIK — Part 1 · Scene Script

**Approved:** 2026-12-31
**Engine:** Bloodshot `v0.1.2` (Blood `0.0.23`), **not Blender**
**Format:** 16:9 landscape; target ~24 fps (fps control to be confirmed against the pinned docs/examples)
**Style:** 2.5D silhouette horror — near-black blue night, one warm amber bulb, cold moon rim light, fog bands, film grain and vignette, parallax layers
**Setting:** old courtyard house (village / old city), deep night
**Tik-tik source:** an ambiguous human rhythmic click/knock from a distant figure; the source is **not revealed** in Part 1

> ## No narration
> The user explicitly removed all narration / voice-over. This is a **pure scene**: the story is carried by the pictures, ambience, sound effects, music and the family's dialogue only. Do not add a narrator.

## Dialogue

The Urdu-script text is the source sent to TTS (correct pronunciation). Roman text is for review only.

| Cue | Character | Urdu line (TTS source) | Roman / meaning |
|---|---|---|---|
| D1 | Father | سنو… یہ کیا ہے؟ | *Suno… yeh kya hai?* — Listen… what is that? |
| D2 | Mother | ٹک ٹک… باہر سے آ رہی ہے۔ | *Tik-tik… bahar se aa rahi hai.* — Tik-tik… it is coming from outside. |
| D3 | Child | ابا… مجھے ڈر لگ رہا ہے۔ | *Abba… mujhe darr lag raha hai.* — Papa… I am scared. |
| D4 | Grandmother | چپ… دروازے کی طرف مت دیکھو۔ | *Chup… darwaze ki taraf mat dekho.* — Quiet… do not look toward the door. |
| D5 | Father | دروازہ… بند ہی ہے نا؟ | *Darwaza… band hi hai na?* — The door… it is locked, isn't it? |

### Voice casting (first pass)

- Father (D1, D5): `ur-PK-AsadNeural` (male), slightly slower, low gain.
- Mother (D2): `ur-PK-UzmaNeural` (female).
- Grandmother (D4): Uzma pitch-lowered and slowed in post.
- Child (D3): Asad or Uzma pitch-raised in post.
- Audition clips live in `voice/audition/`; final clips in `voice/lines/`.
- Fallback order: free `edge-tts` → user records the lines → paid ElevenLabs (only after explicit cost approval).

## Shot list

Timings are targets; the BeatGrid and the render benchmark lock the final frame counts.

| # | Shot | Target time | Visual | Sound / dialogue |
|---|---|---|---|---|
| S1 | House establishing | 0–6 s | Wide courtyard house, tiled roof, one warm bulb under the eave, tree, courtyard wall, drifting fog; slow push-in with parallax | Night insects, sparse wind; distant tik-tik enters around 2 s |
| S2 | Distant figure | 6–11 s | Thin silhouette under a far tree / broken wall on the field lane; faint rhythmic hand/head motion; face hidden; tiny warm glint optional | Tik-tik centered in the distance with space/delay; wind bed |
| S3 | Interior wakes | 11–17 s | Charpai with the family as silhouettes under one blanket, slow ceiling fan, father sits up, mother's hand stops mid-motion | Fan hum, cloth rustle; **D1** then **D2** |
| S4 | Fear reactions | 17–22 s | Child grips the blanket, mother freezes, grandmother raises a finger to her lips; only eye glints catch the bulb | Heartbeat rises under the scene; **D3** then **D4** |
| S5 | Shadow under the door *(stretch)* | 22–27 s | A long shadow sways across the floor through the door gap; bulb flickers; rotating fan shadow | Tik-tik closer and louder, faint scrape; **D5** |
| S6 | Cliffhanger + title | 27–32 s | Door latch slowly moves → sharp tik-tik + knock → everyone freezes → hard cut to black → title **TIK TIK** and **Part 2** card | Knock, sudden full silence, one last tik from the black; no narration |

**MVP guaranteed shots:** S1, S2, S3+S4 (merged interior sequence), S6.
**Stretch shots:** S5 and a separately cut S4, added only if the build/render loop stays fast.

## Audio design (Bloodshot mixer)

- **Synthesized foley/SFX in Bloodshot:** tik-tik ticks (panned to the figure's screen position, distance gain/tone), night insects, sparse wind, heartbeat, ceiling-fan hum, cloth rustle, door creak, final wooden knock.
- **Score:** sparse low drone with a few minor-key notes; music ducks under dialogue. Silence is the default — no continuous hiss bed.
- **Dialogue:** TTS/recorded clips converted to 48 kHz stereo WAV, placed with `AudioClip` on the voice bus; voice bus targets about −18 dBFS active RMS.
- **Master:** Bloodshot default loudness target (−16.5 LUFS integrated, −1.6 dBTP ceiling); verify with `bloodshot qa` and a decoded-WAV loudness report.

## Visual system

- Stage coordinates follow the engine's point system (the shipped `copper_relay` example uses 960×540 points and renders to 1080p).
- Palette anchors: night blue-black background, indigo shadow layers, warm amber bulb (`~#ffb454`), cold moon rim (`~#8fb4ff`), near-black character silhouettes.
- Depth via 4–6 parallax layers, not detailed models: sky/moon, far field/trees, house/roof, courtyard wall, characters/props, foreground fog.
- One motivated warm light (bulb/lamp) plus a cool moon rim; fog bands separate layers; subtle grain and vignette in compositing.
- Camera moves are slow pushes / small parallax drifts only — cheap to render and more frightening than fast motion.
