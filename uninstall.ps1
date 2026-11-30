# Removes every mod folder this pack installed (listed in Mods\_modpack_installed.txt) and leaves the
# vanilla 0_TFP_Harmony folder and anything you added yourself alone.
# Saves made with the mods may not load cleanly without them.
#   Options: -GameDir "<game folder>" if the game is not found automatically;
#            -ModsDir <folder> if the pack was installed with -ModsDir.
param([string]$GameDir = '', [string]$ModsDir = '')
$ErrorActionPreference = 'Stop'
trap {
  Write-Host ''
  Write-Host "Uninstall stopped: $($_.Exception.Message)" -ForegroundColor Red
  exit 1
}
if (-not $ModsDir) {
  if (-not $GameDir) {
    $steam = (Get-ItemProperty 'HKCU:\Software\Valve\Steam' -ErrorAction SilentlyContinue).SteamPath
    if ($steam) {
      $libs = @($steam)
      $vdf = Join-Path $steam 'steamapps\libraryfolders.vdf'
      if (Test-Path $vdf) { foreach ($m in [regex]::Matches((Get-Content $vdf -Raw), '"path"\s+"([^"]+)"')) { $libs += ($m.Groups[1].Value -replace '\\\\', '\') } }
      foreach ($l in $libs) { $g = Join-Path $l 'steamapps\common\7 Days To Die'; if (Test-Path (Join-Path $g '7DaysToDie.exe')) { $GameDir = $g; break } }
    }
  }
  if (-not $GameDir) { throw 'Could not find 7 Days to Die. Run Uninstall.bat from a Command Prompt with -GameDir "<your game folder>" (in Steam, right-click 7 Days to Die > Manage > Browse local files to see that folder; no backslash at the end).' }
  $ModsDir = Join-Path $GameDir.Trim().Trim('"') 'Mods'
}
$ModsDir = $ModsDir.Trim().Trim('"')
# The game locks its mod files while it runs.
$root = (Split-Path $ModsDir -Parent).TrimEnd('\') + '\'
foreach ($p in @(Get-Process -Name '7DaysToDie', '7DaysToDie_EAC', '7DaysToDieServer' -ErrorAction SilentlyContinue)) {
  $exe = $null; try { $exe = $p.Path } catch { }
  if (-not $exe -or $exe.StartsWith($root, [StringComparison]::OrdinalIgnoreCase)) { throw '7 Days to Die is running. Close the game, then run Uninstall.bat again.' }
}
$list = Join-Path $ModsDir '_modpack_installed.txt'
if (-not (Test-Path $list)) { Write-Host 'Nothing to remove: the pack is not installed here.'; return }
$n = 0
foreach ($line in Get-Content $list) {
  $name = ($line -split "`t")[0]
  if ($name -match '[\\/]|^\.\.?$') { continue }
  if ($name -and $name -ne '0_TFP_Harmony') {
    $p = Join-Path $ModsDir $name
    if (Test-Path $p) {
      try { Remove-Item $p -Recurse -Force }
      catch { throw "Windows did not allow removing $p ($($_.Exception.Message)). Close the game and any window showing that folder, or right-click Uninstall.bat and choose Run as administrator." }
      $n++; Write-Host "removed $name"
    }
  }
}
Remove-Item $list -Force
Write-Host "Removed $n mod folders. The game is back to vanilla mods." -ForegroundColor Green
