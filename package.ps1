# Package PM Second Brain skills as ZIPs for Claude.ai upload
# Usage: .\package.ps1 [-OutputDir dist]
#
# Skills live in _design/ in the vault. This script packages them
# as ZIPs that Claude.ai's Customize > Skills UI can accept.

param(
    [string]$OutputDir = ".\dist"
)

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

if (-not (Test-Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir | Out-Null
}

Write-Host "Packaging PM Second Brain skills..." -ForegroundColor Cyan
Write-Host ""

# Package pm-content-analyzer
$analyzerSrc = Join-Path $ScriptDir "_design\pm-content-analyzer"
$analyzerDst = Join-Path $OutputDir "pm-content-analyzer.zip"
Compress-Archive -Path "$analyzerSrc\*" -DestinationPath $analyzerDst -Force
Write-Host "  pm-content-analyzer.zip" -ForegroundColor Green

# Package pm-reflector
$reflectorSrc = Join-Path $ScriptDir "_design\pm-reflector"
$reflectorDst = Join-Path $OutputDir "pm-reflector.zip"
Compress-Archive -Path "$reflectorSrc\*" -DestinationPath $reflectorDst -Force
Write-Host "  pm-reflector.zip" -ForegroundColor Green

Write-Host ""
Write-Host "Packages saved to: $OutputDir" -ForegroundColor Cyan
Write-Host ""
Write-Host "To install in Claude.ai:"
Write-Host "  1. Go to Customize > Skills"
Write-Host "  2. Click '+' and upload each .zip file"
Write-Host "  3. Toggle both skills on"
Write-Host ""
Write-Host "Note: dist/ is gitignored, so ZIPs won't be committed." -ForegroundColor DarkGray
