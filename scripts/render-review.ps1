# Render the TIK TIK Part 1 review cut (960x540, 60 fps, audio) with WARP.
# Safe to re-run: clears the renderer's temp files first and writes a DONE marker.
# Requires the Bloodshot checkout at D:\bs\bloodshot and scripts/dev-env.ps1.
$ErrorActionPreference = "Continue"

. D:\bs\tiktik-scene\scripts\dev-env.ps1 | Out-Null
$ErrorActionPreference = "Continue"

# Old Quadro K5100M D3D12 pipeline fails; force the WARP software adapter.
$env:BLOOD_UI_FORCE_WARP = "1"
. D:\bs\bloodshot\target\win\env.ps1

Set-Location D:\bs\bloodshot
$out = "D:\bs\tiktik-scene\renders\tiktik-part1-540p.mp4"
$done = "D:\bs\tiktik-scene\renders\RENDER_DONE.txt"
Remove-Item ($out + ".bloodshot-tmp*") -Force -ErrorAction SilentlyContinue
Remove-Item $done -Force -ErrorAction SilentlyContinue

"START $(Get-Date -Format o)" | Out-File -FilePath $done -Encoding utf8

& .\target\tiktik.exe -o $out --layout-size
$code = $LASTEXITCODE

$size = 0
if (Test-Path $out) { $size = (Get-Item $out).Length }
"EXIT=$code SIZE=$size END=$(Get-Date -Format o)" | Out-File -FilePath $done -Append -Encoding utf8
Write-Host "RENDER_EXIT=$code SIZE=$size"
