# ANGEL — one-command installer
# Run:  powershell -ExecutionPolicy Bypass -c "irm https://raw.githubusercontent.com/Nwazit/angel-update/main/install.ps1 | iex"
#
# Downloads the ANGEL setup and launches it. The setup window opens, installs the watcher
# (always-on background service) and the auto-update watcher, adds Start-menu + Desktop
# shortcuts, and sets it to start on every boot. ANGEL only alerts — it never deletes or blocks.

$ErrorActionPreference = 'Stop'
$url = 'https://raw.githubusercontent.com/Nwazit/angel-update/main/ANGEL-Setup.exe'
$dst = Join-Path $env:TEMP 'ANGEL-Setup.exe'

Write-Host ''
Write-Host '  ANGEL  -  downloading the installer...' -ForegroundColor Cyan
try {
    $pp = $ProgressPreference; $ProgressPreference = 'SilentlyContinue'
    Invoke-WebRequest -Uri $url -OutFile $dst -UseBasicParsing
    $ProgressPreference = $pp
} catch {
    Write-Host "  Download failed: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host '  Check your internet and run the command again.' -ForegroundColor Yellow
    return
}

$mb = [math]::Round((Get-Item $dst).Length / 1MB, 1)
Write-Host "  Got it ($mb MB). Opening the installer - approve the Windows prompt..." -ForegroundColor Cyan

# Launch the setup window elevated (it asks for admin to install the service).
try {
    Start-Process -FilePath $dst -Verb RunAs
    Write-Host '  The ANGEL setup window is opening. Follow it to finish.' -ForegroundColor Green
    Write-Host '  When it is done, the ANGEL eye sits in your taskbar corner.' -ForegroundColor Green
} catch {
    Write-Host '  You dismissed the admin prompt. Run the command again and choose Yes to install.' -ForegroundColor Yellow
}
Write-Host ''
