# TIK TIK / Bloodshot build environment for THIS machine.
# C: has only ~4 GB free, so every cache, temp dir and toolchain lives on D:.
# Usage in the current PowerShell session:
#   . D:\bs\tiktik-scene\scripts\dev-env.ps1

$ErrorActionPreference = "Stop"

$env:BS_ROOT         = "D:\bs\bloodshot"
$env:BS_LLVM         = "D:\bs\llvm"
$env:BLOOD_CC        = Join-Path $env:BS_LLVM "bin\clang.exe"
$env:BLOOD_CACHE_DIR = "D:\bs\cache\blood"
$env:PIP_CACHE_DIR   = "D:\bs\cache\pip"
$env:TMP             = "D:\bs\tmp"
$env:TEMP            = "D:\bs\tmp"

# The Quadro K5100M (Kepler) has no usable modern ray-tracing path.
# Our film is 2D panels anyway; force the CPU tracer to avoid GPU probe hangs.
$env:BLOODSHOT_TRACE = "cpu"

$env:PATH = "$(Join-Path $env:BS_LLVM 'bin');$env:PATH"

New-Item -ItemType Directory -Force -Path `
  $env:BLOOD_CACHE_DIR, $env:PIP_CACHE_DIR, $env:TMP, "D:\bs\dl" | Out-Null

Write-Host "[dev-env] BS_ROOT  = $env:BS_ROOT"
Write-Host "[dev-env] BLOOD_CC = $env:BLOOD_CC (exists: $(Test-Path $env:BLOOD_CC))"
Write-Host "[dev-env] CACHE    = $env:BLOOD_CACHE_DIR"
