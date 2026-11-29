# Removes every mod folder this pack installed (listed in Mods\_modpack_installed.txt) and leaves the
# vanilla 0_TFP_Harmony folder and anything you added yourself alone.
# Saves made with the mods may not load cleanly without them.
param([string]$GameDir = '', [string]$ModsDir = '')
$ErrorActionPreference = 'Stop'
if (-not $ModsDir) {
  if (-not $GameDir) {
    $steam = (Get-ItemProperty 'HKCU:\Software\Valve\Steam' -ErrorAction SilentlyContinue).SteamPath
    $libs = @($steam)
    $vdf = Join-Path $steam 'steamapps\libraryfolders.vdf'
    if (Test-Path $vdf) { foreach ($m in [regex]::Matches((Get-Content $vdf -Raw), '"path"\s+"([^"]+)"')) { $libs += ($m.Groups[1].Value -replace '\\\\', '\') } }
    foreach ($l in $libs) { $g = Join-Path $l 'steamapps\common\7 Days To Die'; if (Test-Path (Join-Path $g '7DaysToDie.exe')) { $GameDir = $g; break } }
  }
  if (-not $GameDir) { throw 'Could not find 7 Days to Die. Run with -GameDir "<path to 7 Days To Die>".' }
  $ModsDir = Join-Path $GameDir 'Mods'
}
$list = Join-Path $ModsDir '_modpack_installed.txt'
if (-not (Test-Path $list)) { Write-Host 'Nothing to remove: the pack is not installed here.'; return }
$n = 0
foreach ($name in Get-Content $list) {
  if ($name -and $name -ne '0_TFP_Harmony') {
    $p = Join-Path $ModsDir $name
    if (Test-Path $p) { Remove-Item $p -Recurse -Force; $n++; Write-Host "removed $name" }
  }
}
Remove-Item $list -Force
Write-Host "Removed $n mod folders. The game is back to vanilla mods." -ForegroundColor Green
