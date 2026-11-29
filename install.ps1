# 7 Days to Die V3.4 mod pack installer.
# Downloads every mod from its author's official page (GitHub or 7daystodiemods.com), checks it is the
# exact file this pack was tested with, installs it into the game's Mods folder, applies the pack's
# small balance edits, and adds the pack's own modlets. Run it again any time to repair or update.
#
#   Double-click Install.bat, or:  powershell -ExecutionPolicy Bypass -File install.ps1
#   Options:  -GameDir "D:\SteamLibrary\steamapps\common\7 Days To Die"   (if auto-detection fails)
#             -ModsDir <folder>   install somewhere else (testing)
#             -Yes                do not ask when a download differs from the tested file
param(
  [string]$GameDir = '',
  [string]$ModsDir = '',
  [switch]$Yes
)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$Here = Split-Path -Parent $MyInvocation.MyCommand.Path
$Manifest = Get-Content (Join-Path $Here 'manifest.json') -Raw | ConvertFrom-Json
$Patches = (Get-Content (Join-Path $Here 'patches.json') -Raw | ConvertFrom-Json).patches
$UA = '7dtd-modpack-installer'

function Say($msg, $color = 'Gray') { Write-Host $msg -ForegroundColor $color }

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
    if (Test-Path $vdf) {
      foreach ($m in [regex]::Matches((Get-Content $vdf -Raw), '"path"\s+"([^"]+)"')) { $libs += ($m.Groups[1].Value -replace '\\\\', '\') }
    }
  }
  foreach ($l in ($libs | Select-Object -Unique)) {
    $g = Join-Path $l 'steamapps\common\7 Days To Die'
    if (Test-Path (Join-Path $g '7DaysToDie.exe')) { return (Resolve-Path $g).Path }
  }
  return $null
}

function Get-File($mod, $dest) {
  $s = $mod.source
  if ($s.type -eq 'url') {
    Invoke-WebRequest -Uri $s.url -OutFile $dest -UseBasicParsing -UserAgent $UA
  } elseif ($s.type -eq '7dtdmods') {
    $api = 'https://api.7daystodiemods.com/v1'
    $t = Invoke-RestMethod -Method Post -Uri "$api/mods/$($s.modId)/files/$($s.fileId)/download" -Body '{}' -ContentType 'application/json' -UserAgent $UA
    $wait = 5000; if ($t.wait_ms) { $wait = [int]$t.wait_ms }
    Start-Sleep -Milliseconds ($wait + 500)
    $u = Invoke-RestMethod -Uri "$api/mods/downloads/$($t.token)" -UserAgent $UA
    Invoke-WebRequest -Uri $u.url -OutFile $dest -UseBasicParsing -UserAgent $UA
  } else { throw "Unknown source type $($s.type)" }
}

# ---------- locate the game ----------
if (-not $ModsDir) {
  if (-not $GameDir) { $GameDir = Find-GameDir }
  if (-not $GameDir -or -not (Test-Path (Join-Path $GameDir '7DaysToDie.exe'))) {
    throw 'Could not find 7 Days to Die. Run again with -GameDir "<your Steam library>\steamapps\common\7 Days To Die".'
  }
  $ModsDir = Join-Path $GameDir 'Mods'
  $acf = Join-Path (Split-Path (Split-Path $GameDir -Parent) -Parent) 'appmanifest_251570.acf'
  if (Test-Path $acf) {
    $b = [regex]::Match((Get-Content $acf -Raw), '"buildid"\s+"(\d+)"').Groups[1].Value
    if ($b -and $b -ne $Manifest.game.steam_buildid) {
      Say "WARNING: your game build is $b, this pack was tested on $($Manifest.game.version) (build $($Manifest.game.steam_buildid))." Yellow
      Say "         In Steam: 7 Days to Die > Properties > Game Versions & Betas > choose '$($Manifest.game.steam_branch)'." Yellow
    }
  }
}
New-Item -ItemType Directory -Force $ModsDir | Out-Null
Say "Installing into: $ModsDir" Cyan

$Cache = Join-Path $env:TEMP '7dtd-modpack-cache'
New-Item -ItemType Directory -Force $Cache | Out-Null
$ListFile = Join-Path $ModsDir '_modpack_installed.txt'
$installed = New-Object System.Collections.Generic.List[string]

# Remove folders from a previous install of this pack that are no longer part of it.
$wanted = @($Manifest.mods | ForEach-Object { $_.folder }) + @(Get-ChildItem (Join-Path $Here 'mods') -Directory | ForEach-Object { $_.Name })
if (Test-Path $ListFile) {
  foreach ($old in Get-Content $ListFile) {
    if ($old -and $wanted -notcontains $old -and $old -ne '0_TFP_Harmony') {
      $p = Join-Path $ModsDir $old
      if (Test-Path $p) { Remove-Item $p -Recurse -Force; Say "  removed old pack folder $old" }
    }
  }
}

# ---------- third-party mods ----------
$i = 0
foreach ($m in $Manifest.mods) {
  $i++
  Say ("[{0}/{1}] {2} {3}" -f $i, $Manifest.mods.Count, $m.name, $m.version) White
  $zip = Join-Path $Cache ($m.folder + '.zip')
  $fresh = $true
  if ((Test-Path $zip) -and $m.sha256 -and ((Get-FileHash $zip -Algorithm SHA256).Hash -eq $m.sha256.ToUpper())) { $fresh = $false; Say '  cached copy OK' }
  if ($fresh) {
    $ok = $false
    for ($try = 1; $try -le 3 -and -not $ok; $try++) {
      try { Get-File $m $zip; $ok = $true } catch { Say "  download attempt $try failed: $($_.Exception.Message)" Yellow; Start-Sleep -Seconds (3 * $try) }
    }
    if (-not $ok) { throw "Could not download $($m.name). Check your internet connection and run the installer again." }
  }
  if ($m.sha256) {
    $hash = (Get-FileHash $zip -Algorithm SHA256).Hash
    if ($hash -ne $m.sha256.ToUpper()) {
      Say "  NOTE: this download differs from the file the pack was tested with (the author may have updated it)." Yellow
      if (-not $Yes) {
        $a = Read-Host '  Install it anyway? (y/N)'
        if ($a -notmatch '^[yY]') { Say "  skipped $($m.name)" Yellow; continue }
      }
    }
  }
  $tmp = Join-Path $Cache ('x_' + $m.folder)
  if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
  Expand-Archive -Path $zip -DestinationPath $tmp -Force
  $infos = @(Get-ChildItem $tmp -Recurse -Filter 'ModInfo.xml' | Where-Object { $_.Directory.Name -notmatch '^(_|\.)' })
  $pick = $infos | Where-Object { $_.Directory.Name -eq $m.folder } | Select-Object -First 1
  if (-not $pick -and $infos.Count -eq 1) { $pick = $infos[0] }
  if (-not $pick) { throw "Could not find the mod folder inside the download of $($m.name)." }
  $dst = Join-Path $ModsDir $m.folder
  if (Test-Path $dst) { Remove-Item $dst -Recurse -Force }
  Copy-Item $pick.Directory.FullName $dst -Recurse
  foreach ($junk in '.idea', '.vs') { $j = Join-Path $dst $junk; if (Test-Path $j) { Remove-Item $j -Recurse -Force } }
  Remove-Item $tmp -Recurse -Force
  $installed.Add($m.folder)
}

# ---------- balance edits to the authors' own settings files ----------
Say 'Applying balance edits...' White
$applied = 0; $missed = 0
foreach ($grp in ($Patches | Group-Object file)) {
  $path = Join-Path $ModsDir ($grp.Name -replace '/', '\')
  if (-not (Test-Path $path)) { Say "  missing file $($grp.Name) (mod skipped?)" Yellow; $missed += $grp.Count; continue }
  $bytes = [IO.File]::ReadAllBytes($path)
  $bom = ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF)
  $text = [Text.Encoding]::UTF8.GetString($bytes)
  if ($bom) { $text = $text.Substring(1) }
  foreach ($p in $grp.Group) {
    if ($text.Contains($p.find)) { $text = $text.Replace($p.find, $p.replace); $applied++ }
    elseif ($text.Contains($p.replace)) { $applied++ }
    else { $missed++; Say "  could not apply in $($grp.Name): $($p.find)" Yellow }
  }
  [IO.File]::WriteAllText($path, $text, (New-Object Text.UTF8Encoding($bom)))
}
Say "  $applied edits applied, $missed not applied" $(if ($missed) { 'Yellow' } else { 'Green' })

# ---------- the pack's own modlets ----------
foreach ($d in Get-ChildItem (Join-Path $Here 'mods') -Directory) {
  $dst = Join-Path $ModsDir $d.Name
  if (Test-Path $dst) { Remove-Item $dst -Recurse -Force }
  Copy-Item $d.FullName $dst -Recurse
  $installed.Add($d.Name)
  Say "  pack modlet $($d.Name)"
}

$installed | Set-Content -Path $ListFile -Encoding UTF8
Say ''
Say "Done: $($installed.Count) mod folders installed." Green
Say 'Start the game from Steam and choose "Launch game without EAC" (the mods need EAC off).' Cyan
Say 'Everyone who plays together must run this same installer.' Cyan
