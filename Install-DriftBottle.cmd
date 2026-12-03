@echo off
setlocal DisableDelayedExpansion
set "DRIFT_INSTALLER=%~f0"
powershell.exe -NoLogo -NoProfile -Command "$source=[IO.File]::ReadAllText($env:DRIFT_INSTALLER); $marker=([char]35)+' Drift Bottle PowerShell'; $index=$source.LastIndexOf($marker); if($index -lt 0){exit 1}; & ([scriptblock]::Create($source.Substring($index)))"
set "DRIFT_RESULT=%ERRORLEVEL%"
echo(
pause
exit /b %DRIFT_RESULT%
# Drift Bottle PowerShell
$ErrorActionPreference = 'Stop'
try {
    $root = [IO.Path]::GetDirectoryName($env:DRIFT_INSTALLER)
    $apk = Join-Path $root 'DriftBottle-Quest-2026-11-25.apk'
    if (!(Test-Path -LiteralPath $apk -PathType Leaf)) {
        throw 'Put DriftBottle-Quest-2026-11-25.apk beside this CMD. If using the bundle, extract all files before running it.'
    }
    $expected = 'fb94b22f5ca3fea9d36684da405eeb022300c585c8415f210c905591b25cd7c3'
    $stream = [IO.File]::OpenRead($apk)
    $hasher = [Security.Cryptography.SHA256]::Create()
    try { $actual = ([BitConverter]::ToString($hasher.ComputeHash($stream))).Replace('-', '') }
    finally { $stream.Dispose(); $hasher.Dispose() }
    if ($actual -ne $expected) {
        throw 'APK checksum mismatch. Download this release again.'
    }
    $adb = Join-Path $root 'platform-tools\adb.exe'
    if (!(Test-Path -LiteralPath $adb -PathType Leaf)) {
        $command = Get-Command adb.exe -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
        $adb = if ($command) { $command.Source } else { Join-Path $env:LOCALAPPDATA 'Android\Sdk\platform-tools\adb.exe' }
    }
    if (!(Test-Path -LiteralPath $adb -PathType Leaf)) {
        Write-Host 'First-time setup: download Google Platform-Tools for Windows, then extract the platform-tools folder beside this CMD.'
        $answer = Read-Host 'Press Enter to open the official download page, or type Q to quit'
        if ($answer -match '^\s*q\s*$') { exit 1 }
        Start-Process 'https://developer.android.com/tools/releases/platform-tools'
        Read-Host 'After extracting the platform-tools folder, return here and press Enter' | Out-Null
        $adb = Join-Path $root 'platform-tools\adb.exe'
        if (!(Test-Path -LiteralPath $adb -PathType Leaf)) { throw 'Still cannot find platform-tools\adb.exe beside the CMD. Check the extraction folder, then run this CMD again.' }
    }
    Write-Host 'Connect Quest 3 by USB, enable Developer Mode, and accept Allow USB debugging in the headset.'
    $listing = @(& $adb devices)
    if ($LASTEXITCODE -ne 0) { throw 'ADB could not list devices. Reconnect USB and check the Meta ADB driver on Windows.' }
    $questDevices = @()
    $pending = $false
    foreach ($line in $listing) {
        if ($line -notmatch '^\s*(\S+)\s+(device|unauthorized|offline)\s*$') { continue }
        $serial = $Matches[1]
        $state = $Matches[2]
        if ($serial -match '^emulator-|[:.]') { continue }
        if ($state -ne 'device') { $pending = $true; continue }
        $model = (& $adb -s $serial shell getprop ro.product.model | Out-String).Trim()
        $maker = (& $adb -s $serial shell getprop ro.product.manufacturer | Out-String).Trim()
        if ($model -match '^Quest(?:\s|$)' -and $maker -match '^(Meta|Oculus)(?:\s|$)') { $questDevices += $serial }
    }
    if ($questDevices.Count -gt 1) { throw 'More than one USB Quest headset detected. Disconnect the others and try again.' }
    if ($questDevices.Count -eq 0) {
        if ($pending) { throw 'The headset is not authorized or is offline. Wake it, accept Allow USB debugging, and run the CMD again.' }
        throw 'No authorized USB Quest headset found. Check the USB data cable, Developer Mode and Meta Windows ADB driver.'
    }
    Write-Host 'Installing Drift Bottle on the detected Quest headset...'
    $result = @(& $adb -s $questDevices[0] install -r $apk)
    $code = $LASTEXITCODE
    $result | ForEach-Object { Write-Host $_ }
    if ($code -ne 0 -or !($result -match '^\s*Success\s*$')) {
        throw 'ADB did not confirm installation. If an existing copy has a different signature, stop and check its version before removing anything.'
    }
    Write-Host 'Installed. If you are in Quest Link, exit Link. In the headset, open App Library > Unknown Sources > Drift Bottle.'
    exit 0
} catch {
    Write-Host ('Installation could not finish: ' + $_.Exception.Message) -ForegroundColor Red
    exit 1
}
