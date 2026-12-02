# Українізатор GTA V: увімкнути/вимкнути (вимкнено = ASI-завантажувач перейменовано → моди з теки mods не вантажаться, можна в GTA Online)
param([ValidateSet('on','off')][string]$Mode = 'off')
$game = Split-Path -Parent $PSScriptRoot
$id = [Security.Principal.WindowsIdentity]::GetCurrent()
if (-not (New-Object Security.Principal.WindowsPrincipal $id).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process powershell.exe -Verb RunAs -ArgumentList "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$PSCommandPath`" $Mode"
    exit
}
Add-Type -AssemblyName System.Windows.Forms
$on = Join-Path $game 'xinput1_4.dll'; $off = "$on.ua-off"
if (Get-Process GTA5_Enhanced* -ErrorAction SilentlyContinue) { [Windows.Forms.MessageBox]::Show('Спершу закрийте гру.', 'Українізатор GTA V') | Out-Null; exit }
if ($Mode -eq 'off') {
    if (Test-Path $on) { Rename-Item $on $off -Force }
    $t = 'Українізатор вимкнено. Можна грати в GTA Online (з BattlEye).'
} else {
    if (Test-Path $off) { if (Test-Path $on) { Remove-Item $off -Force } else { Rename-Item $off $on -Force } }
    $t = 'Українізатор увімкнено. Сюжет запускайте без BattlEye.'
}
[Windows.Forms.MessageBox]::Show($t, 'Українізатор GTA V') | Out-Null
