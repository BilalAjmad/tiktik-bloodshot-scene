# Sync the canonical TIK TIK film into the Bloodshot checkout.
# - Copies film/tiktik.blood -> $BS_ROOT/src/examples/flagship/tiktik.blood
# - Converts voice/lines/*.mp3 -> $BS_ROOT/target/tiktik-voice/*.wav (48k stereo)
# Run from anywhere:  powershell -ExecutionPolicy Bypass -File scripts\sync-film.ps1
$ErrorActionPreference = "Stop"
$repo = Split-Path $PSScriptRoot -Parent
. (Join-Path $PSScriptRoot "dev-env.ps1")

$flagship = Join-Path $env:BS_ROOT "src\examples\flagship"
if (-not (Test-Path (Join-Path $flagship "copper_relay.blood"))) {
    throw "Bloodshot checkout not found at $env:BS_ROOT (expected src/examples/flagship)."
}

Copy-Item (Join-Path $repo "film\tiktik.blood") (Join-Path $flagship "tiktik.blood") -Force
Write-Host "[sync] film -> $flagship\tiktik.blood"

$voiceDst = Join-Path $env:BS_ROOT "target\tiktik-voice"
New-Item -ItemType Directory -Force -Path $voiceDst | Out-Null

# Prefer the Bloodshot-staged FFmpeg 8.x (has loudnorm); fall back to PATH.
$ff = Join-Path $env:BS_ROOT "target\win\bin\ffmpeg.exe"
if (-not (Test-Path $ff)) { $ff = "ffmpeg" }
Get-ChildItem (Join-Path $repo "voice\lines\*.mp3") | ForEach-Object {
    $wav = Join-Path $voiceDst ($_.BaseName + ".wav")
    # Speech-normalize to ~-19 LUFS with a -4 dBTP ceiling so the delivery
    # mix (bed + dialogue) stays under the verifier's -1.0 dBTP gate.
    & $ff -y -v error -i $_.FullName -af "loudnorm=I=-19:TP=-4.0:LRA=11" -ar 48000 -ac 2 -c:a pcm_s16le $wav
    if ($LASTEXITCODE -ne 0) { throw "ffmpeg failed on $($_.Name)" }
    Write-Host "[sync] voice -> $wav"
}

Write-Host "SYNC_OK"
