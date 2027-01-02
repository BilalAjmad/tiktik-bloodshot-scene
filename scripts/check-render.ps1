# Verify the rendered TIK TIK mp4: ffprobe summary, extract review frames,
# build a 4x2 contact sheet, and print EBU R128 loudness/peak.
# Usage: powershell -ExecutionPolicy Bypass -File scripts\check-render.ps1 [-Mp4 path]
param(
  [string]$Mp4 = "D:\bs\tiktik-scene\renders\tiktik-part1-540p.mp4"
)
$ErrorActionPreference = "Continue"
$root = "D:\bs\tiktik-scene"
$ff  = "D:\bs\bloodshot\target\win\bin\ffmpeg.exe"
$fp  = "D:\bs\bloodshot\target\win\bin\ffprobe.exe"
if (-not (Test-Path $ff)) { $ff = "ffmpeg" }
if (-not (Test-Path $fp)) { $fp = "ffprobe" }

if (-not (Test-Path $Mp4)) { throw "Missing render: $Mp4" }

"=== FFPROBE ==="
& $fp -v error -show_entries format=duration,size,bit_rate:stream=index,codec_type,codec_name,width,height,r_frame_rate,sample_rate,channels -of default=noprint_wrappers=1 $Mp4

$stillDir = Join-Path $root "stills\final"
New-Item -ItemType Directory -Force -Path $stillDir | Out-Null
Get-ChildItem $stillDir -Filter *.jpg -ErrorAction SilentlyContinue | Remove-Item -Force

$times = @(3.0, 9.0, 14.0, 22.0, 29.0, 30.5, 33.53, 35.5)
$names = @("s1-house", "s2-figure", "s3-family", "s4-reactions", "s5-shadow", "s5-shadow-mid", "s5-knock", "s6-title")
for ($i = 0; $i -lt $times.Count; $i++) {
    $jpg = Join-Path $stillDir ("{0:D2}-{1}.jpg" -f ($i + 1), $names[$i])
    & $ff -y -v error -ss $times[$i] -i $Mp4 -frames:v 1 -q:v 3 $jpg
    Write-Host "frame -> $jpg"
}

$seq = Join-Path $stillDir "seq"
New-Item -ItemType Directory -Force -Path $seq | Out-Null
Get-ChildItem $seq -Filter *.jpg -ErrorAction SilentlyContinue | Remove-Item -Force
$jpgs = Get-ChildItem $stillDir -Filter *.jpg | Sort-Object Name
for ($i = 0; $i -lt $jpgs.Count; $i++) {
    Copy-Item $jpgs[$i].FullName (Join-Path $seq ("{0:D2}.jpg" -f ($i + 1))) -Force
}
$sheet = Join-Path $root "stills\contact-sheet-final.jpg"
& $ff -y -v error -framerate 1 -i (Join-Path $seq "%02d.jpg") -frames:v 1 `
    -filter_complex "scale=480:270,tile=4x2:margin=4:padding=4:color=0x111111" -q:v 3 $sheet
"SHEET=$sheet"

"=== LOUDNESS (EBU R128) ==="
$eb = & $ff -hide_banner -nostats -i $Mp4 -af ebur128=peak=true -f null NUL 2>&1
$eb | Select-String -Pattern "^\s+I:|^\s+Peak:|Integrated loudness|True peak" | Select-Object -Last 6 | ForEach-Object { $_.Line.Trim() }
"CHECK_DONE"
