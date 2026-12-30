# ACCD installer: creates a desktop app shortcut that opens the online game
$ErrorActionPreference = 'Stop'
$url = 'https://muse.ai/s/accd-cxe79xkcxoxf6bg/ZWB6aDtrW6NKQICIz9lu26P3ZtZ8UkyTlUCauiOBxYw'
$browser = $null
foreach ($p in @("$env:ProgramFiles\Google\Chrome\Application\chrome.exe","${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe","$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe","${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe","$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe")) {
  if (Test-Path $p) { $browser = $p; break }
}
if (-not $browser) { Write-Host 'Chrome or Edge is required.'; pause; exit 1 }
$desktop = [Environment]::GetFolderPath('Desktop')
$shortcutPath = Join-Path $desktop 'ACCD.lnk'
$shell = New-Object -ComObject WScript.Shell
$shortcut = $shell.CreateShortcut($shortcutPath)
$shortcut.TargetPath = $browser
$shortcut.Arguments = "--app=`"$url`" --window-size=1280,800"
$shortcut.Description = 'ACCD - Multiplayer 3D Horror Game'
$shortcut.Save()
Write-Host 'ACCD installed on your desktop. The teacher is waiting...'
Start-Process $shortcutPath
