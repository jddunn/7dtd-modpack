# Builds DogSenses.dll for the zzzz_DogSenses modlet from DogSenses.cs and Rules.cs.
# Uses the C# compiler that comes with Windows (.NET Framework 4, C# 5) and compiles against the game's own
# DLLs and K9Companion.dll. Nothing in the game folder is changed. No Harmony.
#
#   powershell -NoProfile -ExecutionPolicy Bypass -File build.ps1 [-GameDir <folder>] [-OutDir <folder>] [-K9Dll <file>]
#
#   -GameDir  the 7 Days to Die folder (or a dedicated server folder). Default: found through Steam, the same
#             way install.ps1 finds it.
#   -K9Dll    K9Companion.dll to compile against. Default: <GameDir>\Mods\K9Companion\K9Companion.dll
#             (install the pack first so K9 Companion is in the game's Mods folder).
#   -OutDir   where DogSenses.dll is written. Default: mods\zzzz_DogSenses in this repository.
#
# Test the pure rules without the game: powershell -NoProfile -ExecutionPolicy Bypass -File rules-test.ps1
param(
  [string]$GameDir = '',
  [string]$OutDir = '',
  [string]$K9Dll = ''
)
$ErrorActionPreference = 'Stop'

function Find-GameDir {
  $roots = @()
  foreach ($k in 'HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam', 'HKLM:\SOFTWARE\Valve\Steam') {
    $p = Get-ItemProperty $k -ErrorAction SilentlyContinue
    if ($p.SteamPath) { $roots += $p.SteamPath }
    if ($p.InstallPath) { $roots += $p.InstallPath }
  }
  $libs = @()
  foreach ($r in ($roots | Select-Object -Unique)) {
    $libs += $r
    $vdf = Join-Path $r 'steamapps\libraryfolders.vdf'
    if (Test-Path -LiteralPath $vdf) {
      foreach ($m in [regex]::Matches((Get-Content -LiteralPath $vdf -Raw), '"path"\s+"([^"]+)"')) { $libs += ($m.Groups[1].Value -replace '\\\\', '\') }
    }
  }
  foreach ($l in ($libs | Select-Object -Unique)) {
    foreach ($sub in 'steamapps\common\7 Days To Die', 'steamapps\common\7 Days to Die Dedicated Server') {
      $g = Join-Path $l $sub
      if ((Test-Path -LiteralPath (Join-Path $g '7DaysToDie.exe')) -or (Test-Path -LiteralPath (Join-Path $g '7DaysToDieServer.exe'))) {
        return (Resolve-Path -LiteralPath $g).Path
      }
    }
  }
  return $null
}

if (-not $GameDir) {
  $GameDir = Find-GameDir
  if (-not $GameDir) { throw 'Could not find 7 Days to Die through Steam. Run again with -GameDir "<your 7 Days To Die folder>".' }
}
$GameDir = $GameDir.Trim().Trim('"').TrimEnd('\')
$Managed = $null
foreach ($d in '7DaysToDie_Data\Managed', '7DaysToDieServer_Data\Managed') {
  $c = Join-Path $GameDir $d
  if (Test-Path -LiteralPath (Join-Path $c 'Assembly-CSharp.dll')) { $Managed = $c; break }
}
if (-not $Managed) { throw "No game DLLs in '$GameDir' (expected 7DaysToDie_Data\Managed\Assembly-CSharp.dll). Pass the game folder with -GameDir." }
if (-not $K9Dll) { $K9Dll = Join-Path $GameDir 'Mods\K9Companion\K9Companion.dll' }
if (-not (Test-Path -LiteralPath $K9Dll)) { throw "K9Companion.dll not found at '$K9Dll'. Install the pack first, or pass -K9Dll <path to K9Companion.dll>." }
if (-not $OutDir) { $OutDir = Join-Path $PSScriptRoot '..\..\mods\zzzz_DogSenses' }

$csc = $null
foreach ($fw in 'Framework64', 'Framework') {
  $c = Join-Path $env:WINDIR "Microsoft.NET\$fw\v4.0.30319\csc.exe"
  if (Test-Path -LiteralPath $c) { $csc = $c; break }
}
if (-not $csc) { throw 'The .NET Framework 4 C# compiler (csc.exe) was not found under %WINDIR%\Microsoft.NET.' }

$refs = @()
foreach ($n in 'Assembly-CSharp', 'Assembly-CSharp-firstpass', 'LogLibrary', 'UnityEngine', 'UnityEngine.CoreModule',
               'UnityEngine.PhysicsModule', 'UnityEngine.AnimationModule', 'UnityEngine.AssetBundleModule', 'InControl',
               'MemoryPack', 'netstandard') {
  $f = Join-Path $Managed ($n + '.dll')
  if (-not (Test-Path -LiteralPath $f)) { throw "Missing game DLL: $f" }
  $refs += '/r:' + $f
}
$refs += '/r:' + (Resolve-Path -LiteralPath $K9Dll).Path
$Src = @((Join-Path $PSScriptRoot 'DogSenses.cs'), (Join-Path $PSScriptRoot 'Rules.cs'))

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$Out = Join-Path (Resolve-Path -LiteralPath $OutDir).Path 'DogSenses.dll'
$tmp = $Out + '.new'
& $csc /nologo /langversion:5 /nowarn:1684 /optimize+ /target:library ('/out:' + $tmp) @refs $Src
if ($LASTEXITCODE -ne 0) { if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force }; throw "csc failed ($LASTEXITCODE)" }
Move-Item -LiteralPath $tmp -Destination $Out -Force
$i = Get-Item -LiteralPath $Out
"built $($i.FullName) ($($i.Length) bytes)"
