# 7 Days to Die V3.4 mod pack installer.
# Downloads every mod from its author's official page (GitHub or 7daystodiemods.com), checks it is the
# exact file this pack was tested with, installs it into the game's Mods folder, applies the pack's
# small balance edits, and adds the pack's own modlets. Running it again repairs or updates the pack
# (back up your saves first: see Updating in README.md).
#
#   Double-click Install.bat (or Setup-7DTD-Modpack.bat, which first downloads the newest release), or:
#     powershell -ExecutionPolicy Bypass -File install.ps1
#   Options:  -GameDir "D:\SteamLibrary\steamapps\common\7 Days To Die"   if auto-detection fails; a
#                                 dedicated server folder (with 7DaysToDieServer.exe) works too
#             -ModsDir <folder>   install into this Mods folder instead (testing)
#             -Yes                do not ask when a download differs from the tested file
#             -NoElevate          never ask Windows for administrator rights; stop with a message instead
#             -GameWaitSeconds N  how long to wait for a running game to close (default 600)
#   Set by the launchers: -Launcher (the .bat that started the install, for the closing messages) and
#   -Elevated (this run was restarted with administrator rights; it waits for Enter before closing).
#   Maintainers: every copy of Setup-7DTD-Modpack.bat players already have downloads the NEWEST release
#   and calls its install.ps1 with -Launcher and the options above. Never rename or remove them.
param(
  [string]$GameDir = '',
  [string]$ModsDir = '',
  [switch]$Yes,
  [switch]$NoElevate,
  [int]$GameWaitSeconds = 600,
  [string]$Launcher = '',
  [switch]$Elevated
)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

function Say($msg, $color = 'Gray') { Write-Host $msg -ForegroundColor $color }

# Any error ends the run with a plain message instead of a PowerShell error listing.
trap {
  Say ''
  Say "The installer stopped: $($_.Exception.Message)" Red
  Say 'Run it again once that is fixed: downloads that already finished are reused. Help: Troubleshooting in README.md.' Yellow
  if ($Elevated) { try { [void](Read-Host 'Press Enter to close this window') } catch { } }
  exit 1
}

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$Here = Split-Path -Parent $MyInvocation.MyCommand.Path
$Manifest = Get-Content (Join-Path $Here 'manifest.json') -Raw | ConvertFrom-Json
$Patches = (Get-Content (Join-Path $Here 'patches.json') -Raw | ConvertFrom-Json).patches
$UA = '7dtd-modpack-installer'
$Readme = 'https://github.com/jddunn/7dtd-modpack#readme'

# Prints a long line wrapped at the window width; continuation lines start with $indent.
function Say-Wrapped([string]$text, [string]$indent = '    ', $color = 'Gray') {
  $width = 100
  try { $w = $Host.UI.RawUI.WindowSize.Width; if ($w -ge 40) { $width = $w - 1 } } catch { }
  $line = $text.Substring(0, $text.Length - $text.TrimStart().Length)
  $first = $true
  foreach ($word in $text.Trim().Split(' ')) {
    if ($first) { $line += $word; $first = $false }
    elseif ($line.Length + 1 + $word.Length -gt $width) { Say $line $color; $line = $indent + $word }
    else { $line += ' ' + $word }
  }
  Say $line $color
}

function Format-Size($bytes) {
  $b = [double]$bytes
  if ($b -ge 1e6) { '{0:N0} MB' -f ($b / 1e6) } else { '{0:N0} KB' -f [Math]::Max(1, $b / 1e3) }
}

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

# A pasted path can carry quotes and invisible marks (a path copied from a file's Properties window
# starts with U+202A, for example).
function Clear-PathText([string]$s) {
  if (-not $s) { return '' }
  ($s -replace '[\x00-\x1F\u200B-\u200F\u202A-\u202E\u2060\uFEFF]', '').Trim().Trim('"').Trim()
}

# A game folder holds 7DaysToDie.exe, a dedicated server folder 7DaysToDieServer.exe. Also accepts the
# path of the exe, of a folder inside the game folder (such as Mods) or of the Steam library, with
# quotes or a final backslash.
function Resolve-GameFolder([string]$p) {
  $p = Clear-PathText $p
  if ($p.Length -gt 3) { $p = $p.TrimEnd('\', '/') }
  if (-not $p) { return $null }
  try { $item = Get-Item -LiteralPath $p -ErrorAction Stop } catch { return $null }
  if (-not $item.PSIsContainer) { $item = $item.Directory }
  $dirs = @($item.FullName)
  if ($item.Parent) { $dirs += $item.Parent.FullName }
  foreach ($sub in 'steamapps\common\7 Days To Die', 'common\7 Days To Die', '7 Days To Die') { $dirs += Join-Path $item.FullName $sub }
  foreach ($dir in $dirs) {
    foreach ($exe in '7DaysToDie.exe', '7DaysToDieServer.exe') {
      if (Test-Path -LiteralPath (Join-Path $dir $exe)) { return (Get-Item -LiteralPath $dir).FullName }
    }
  }
  return $null
}

# When the game is not found: explain where its folder is and let the player paste it.
function Request-GameFolder {
  $bat = $Launcher; if (-not $bat) { $bat = Join-Path $Here 'Install.bat' }
  Say ''
  Say 'Could not find 7 Days to Die on this PC.' Yellow
  Say '  The installer looks for the game in your Steam libraries. If it is not installed yet, install it'
  Say '  in Steam first. If it is installed somewhere else, tell the installer where its folder is:'
  Say '    1. In Steam, right-click 7 Days to Die > Manage > Browse local files.'
  Say '    2. In the folder that opens, click the address bar and copy the address'
  Say '       (for example D:\SteamLibrary\steamapps\common\7 Days To Die).'
  Say '    3. Paste it here and press Enter.'
  Say '  You can also give the folder when you start the installer from a Command Prompt, with -GameDir:'
  Say "    `"$bat`" -GameDir `"D:\SteamLibrary\steamapps\common\7 Days To Die`""
  Say '  (your own folder, in quotes, with no backslash at the end).'
  for ($n = 0; $n -lt 5; $n++) {
    $ans = $null
    try { $ans = Read-Host 'Game folder (or press Enter alone to stop)' } catch { }
    if (-not $ans) { break }
    $f = Resolve-GameFolder $ans
    if ($f) { return $f }
    Say "  There is no 7DaysToDie.exe in $(Clear-PathText $ans). Check the address and paste it again." Yellow
  }
  throw 'Could not find 7 Days to Die. Run the installer again and paste the game folder, or start it with -GameDir "<your game folder>" (see above).'
}

# Game or dedicated-server processes started from this folder. A process whose path Windows does not
# show (one running as administrator) counts too, to be safe.
function Get-GameProcesses([string]$folder) {
  $root = $folder.TrimEnd('\') + '\'
  foreach ($p in @(Get-Process -Name '7DaysToDie', '7DaysToDie_EAC', '7DaysToDieServer' -ErrorAction SilentlyContinue)) {
    $exe = $null
    try { $exe = $p.Path } catch { }
    if (-not $exe -or $exe.StartsWith($root, [StringComparison]::OrdinalIgnoreCase)) { $p }
  }
}

function Test-Writable([string]$dir) {
  try {
    New-Item -ItemType Directory -Force -Path $dir -ErrorAction Stop | Out-Null
    $probe = Join-Path $dir ('_modpack_write_test_' + [Guid]::NewGuid().ToString('N') + '.tmp')
    [IO.File]::WriteAllText($probe, 'ok')
    Remove-Item -LiteralPath $probe -Force -ErrorAction Stop
    return $true
  } catch { return $false }
}

function Test-Admin {
  ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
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

# A kept mod folder holds the settings files as an earlier run of the pack edited them, so an edit whose
# value changed in a newer pack would find the old edited line instead of the author's. Before the edits
# are applied, every file that patches.json edits in a kept folder is put back from the tested download
# (the cached copy, downloaded again if it is gone). Nothing else in the folder is touched: hire rosters,
# memories, caches and logs stay as they are.
function Restore-PatchedFiles($m, $dst) {
  $prefix = $m.folder + '/'
  $rels = @($Patches | ForEach-Object { $_.file } | Where-Object { $_.StartsWith($prefix) } | ForEach-Object { $_.Substring($prefix.Length) } | Select-Object -Unique)
  if ($rels.Count -eq 0) { return }
  $zip = Join-Path $Cache ($m.folder + '.zip')
  $want = $m.sha256.ToUpper()
  if (-not ((Test-Path $zip) -and (Get-FileHash $zip -Algorithm SHA256).Hash -eq $want)) {
    for ($try = 1; $try -le 3; $try++) {
      try { Get-File $m $zip; break } catch { Say "  download attempt $try failed: $($_.Exception.Message)" Yellow; Start-Sleep -Seconds (3 * $try) }
    }
    if (-not ((Test-Path $zip) -and (Get-FileHash $zip -Algorithm SHA256).Hash -eq $want)) {
      Say '  could not get the tested download, so its settings files are edited as they are' Yellow
      return
    }
  }
  $z = [IO.Compression.ZipFile]::OpenRead($zip)
  try {
    # The mod folder inside the download is found as in a fresh install: the folder holding ModInfo.xml.
    $roots = @()
    foreach ($e in $z.Entries) {
      $n = $e.FullName -replace '\\', '/'
      if (($n -split '/')[-1] -ne 'ModInfo.xml') { continue }
      $dir = ''; if ($n.Contains('/')) { $dir = $n.Substring(0, $n.LastIndexOf('/')) }
      $name = ($dir -split '/')[-1]
      if ($name -match '^(_|\.)') { continue }
      $roots += [pscustomobject]@{ Prefix = $(if ($dir) { $dir + '/' } else { '' }); Name = $name }
    }
    $root = $roots | Where-Object { $_.Name -eq $m.folder } | Select-Object -First 1
    if (-not $root -and $roots.Count -eq 1) { $root = $roots[0] }
    if (-not $root) { Say '  could not find the mod folder in the download, so its settings files are edited as they are' Yellow; return }
    $done = @()
    foreach ($rel in $rels) {
      $entry = $z.Entries | Where-Object { ($_.FullName -replace '\\', '/') -eq ($root.Prefix + $rel) } | Select-Object -First 1
      if (-not $entry) { Say "  $rel is not in the download" Yellow; continue }
      $target = Join-Path $dst ($rel -replace '/', '\')
      New-Item -ItemType Directory -Force (Split-Path $target -Parent) | Out-Null
      [IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $target, $true)
      $done += $rel
    }
    if ($done.Count) { Say "  settings files put back to the author's version before the pack's edits: $($done -join ', ')" }
  } finally { $z.Dispose() }
}

# ---------- locate the game ----------
$ModsDirGiven = [bool]$ModsDir
$AutoFound = $false; $IsServer = $false; $BuildWarn = $false; $BranchTip = $false
if ($ModsDirGiven) {
  $ModsDir = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath((Clear-PathText $ModsDir))
} else {
  $found = $null
  if ($GameDir) {
    $found = Resolve-GameFolder $GameDir
    if (-not $found) { Say "There is no 7DaysToDie.exe in $GameDir." Yellow }
  } else {
    $found = Find-GameDir
    $AutoFound = [bool]$found
  }
  if (-not $found) { $found = Request-GameFolder }
  $GameDir = $found
  $ModsDir = Join-Path $GameDir 'Mods'
  $IsServer = -not (Test-Path -LiteralPath (Join-Path $GameDir '7DaysToDie.exe'))
  if ($IsServer) {
    Say "Dedicated server folder: $GameDir" Cyan
  } else {
    $acf = Join-Path (Split-Path (Split-Path $GameDir -Parent) -Parent) 'appmanifest_251570.acf'
    if (Test-Path -LiteralPath $acf) {
      $acfText = Get-Content -LiteralPath $acf -Raw
      $b = [regex]::Match($acfText, '"buildid"\s+"(\d+)"').Groups[1].Value
      if ($b -and $b -ne $Manifest.game.steam_buildid) {
        $BuildWarn = $true
        Say "WARNING: your game build is $b, this pack was tested on $($Manifest.game.version) (build $($Manifest.game.steam_buildid))." Yellow
        Say "         In Steam: 7 Days to Die > Properties > Game Versions & Betas > choose '$($Manifest.game.steam_branch)'." Yellow
      }
      $beta = [regex]::Match($acfText, '"betakey"\s+"([^"]*)"', 'IgnoreCase').Groups[1].Value
      if ($beta -ne $Manifest.game.steam_branch) { $BranchTip = $true }
    }
  }
}

# ---------- the game must be closed (its mod files are in use while it runs) ----------
$GameFolder = Split-Path $ModsDir -Parent
if ($GameFolder -and @(Get-GameProcesses $GameFolder).Count) {
  $limit = "$GameWaitSeconds seconds"
  if ($GameWaitSeconds -ge 120) { $limit = "$([int]($GameWaitSeconds / 60)) minutes" }
  Say ''
  Say '7 Days to Die is running. Please close the game now (Quit on the main menu).' Yellow
  Say "The installer waits and goes on by itself once the game has closed (at most $limit)." Yellow
  $until = (Get-Date).AddSeconds($GameWaitSeconds)
  while (@(Get-GameProcesses $GameFolder).Count) {
    if ((Get-Date) -ge $until) { throw '7 Days to Die is still running. Close the game, then run the installer again.' }
    Start-Sleep -Seconds 2
  }
  Say 'The game has closed. Going on.' Green
  Start-Sleep -Seconds 2
}

# ---------- the Mods folder must be writable (some game folders need administrator rights) ----------
if (-not (Test-Writable $ModsDir)) {
  if ($Elevated -or (Test-Admin)) {
    throw "Windows does not allow writing to $ModsDir, even with administrator rights. Check that the drive is not read-only and that no other program (such as an antivirus or backup tool) is blocking the folder."
  }
  if ($NoElevate) {
    throw "Windows does not let this account write to $ModsDir. Run the installer again without -NoElevate and choose Yes when Windows asks for permission, or right-click the .bat file and choose Run as administrator."
  }
  Say ''
  Say "Windows does not let this account write to $ModsDir." Yellow
  Say 'Asking Windows for administrator rights: choose Yes in the Windows prompt. The install then runs in a second window.' Yellow
  $quote = { param($s) '"' + ([string]$s).TrimEnd('\') + '"' }
  $argList = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', (& $quote $PSCommandPath))
  if ($ModsDirGiven) { $argList += '-ModsDir', (& $quote $ModsDir) } elseif (-not $AutoFound) { $argList += '-GameDir', (& $quote $GameDir) }
  if ($Yes) { $argList += '-Yes' }
  if ($Launcher) { $argList += '-Launcher', (& $quote $Launcher) }
  $argList += '-GameWaitSeconds', [string]$GameWaitSeconds, '-Elevated'
  try { $proc = Start-Process -FilePath (Join-Path $PSHOME 'powershell.exe') -ArgumentList ($argList -join ' ') -Verb RunAs -Wait -PassThru }
  catch { throw 'Windows did not give administrator rights (the prompt was declined or closed), so nothing was installed.' }
  $code = 1; if ($proc -and $null -ne $proc.ExitCode) { $code = [int]$proc.ExitCode }
  if ($code -eq 0) { Say 'The install finished in the administrator window.' Green }
  else { Say "The install in the administrator window stopped (code $code); that window showed why." Yellow }
  exit $code
}
New-Item -ItemType Directory -Force $ModsDir | Out-Null
Say "Installing into: $ModsDir" Cyan

$Cache = Join-Path $env:TEMP '7dtd-modpack-cache'
New-Item -ItemType Directory -Force $Cache | Out-Null
$ListFile = Join-Path $ModsDir '_modpack_installed.txt'
$installed = New-Object System.Collections.Generic.List[string]
$skipped = New-Object System.Collections.Generic.List[string]

# Remove folders from a previous install of this pack that are no longer part of it.
$wanted = @($Manifest.mods | ForEach-Object { $_.folder }) + @(Get-ChildItem (Join-Path $Here 'mods') -Directory | ForEach-Object { $_.Name })
if (Test-Path $ListFile) {
  foreach ($line in Get-Content $ListFile) {
    $old = ($line -split "`t")[0]
    if ($old -match '[\\/]|^\.\.?$') { continue }
    if ($old -and $wanted -notcontains $old -and $old -ne '0_TFP_Harmony') {
      $p = Join-Path $ModsDir $old
      if (Test-Path $p) { Remove-Item $p -Recurse -Force; Say "  removed old pack folder $old" }
    }
  }
}
# What a previous run installed, and from which file (folder -> sha256), so unchanged mods are kept
# as they are, including data some mods save in their own folder (hire rosters, caches, logs); only
# the settings files listed in patches.json are put back to the author's version and edited again.
$prev = @{}
if (Test-Path $ListFile) {
  foreach ($line in Get-Content $ListFile) {
    $cols = $line -split "`t"
    if ($cols.Count -ge 2 -and $cols[0]) { $prev[$cols[0]] = $cols[1] }
  }
}
$record = New-Object System.Collections.Generic.List[string]

# How much has to be downloaded: mods that are neither kept nor in the download cache (a kept mod whose
# settings files are edited needs its download too, to put those files back).
$patchedFolders = @($Patches | ForEach-Object { ($_.file -split '/')[0] } | Select-Object -Unique)
$toGet = @($Manifest.mods | Where-Object {
  $z = Join-Path $Cache ($_.folder + '.zip')
  $inCache = (Test-Path $z) -and $_.size -and ((Get-Item $z).Length -eq [int64]$_.size)
  $kept = $_.sha256 -and $prev[$_.folder] -eq $_.sha256 -and (Test-Path (Join-Path (Join-Path $ModsDir $_.folder) 'ModInfo.xml'))
  -not $inCache -and (-not $kept -or $patchedFolders -contains $_.folder)
})
if ($toGet.Count) {
  $total = ($toGet | Measure-Object -Property size -Sum).Sum
  Say "To download: $($toGet.Count) of $($Manifest.mods.Count) mods, about $(Format-Size $total). On a slow connection this takes several minutes; each mod is listed as it goes."
} else {
  Say 'Nothing to download: every mod is already installed or in the download cache.'
}

# ---------- third-party mods ----------
$i = 0
foreach ($m in $Manifest.mods) {
  $i++
  Say ("[{0}/{1}] {2} {3}" -f $i, $Manifest.mods.Count, $m.name, $m.version) White
  $dst = Join-Path $ModsDir $m.folder
  if ($m.sha256 -and $prev.ContainsKey($m.folder) -and $prev[$m.folder] -eq $m.sha256 -and (Test-Path (Join-Path $dst 'ModInfo.xml'))) {
    Say '  already installed, kept'
    Restore-PatchedFiles $m $dst
    $installed.Add($m.folder); $record.Add($m.folder + "`t" + $m.sha256.ToLower())
    continue
  }
  $zip = Join-Path $Cache ($m.folder + '.zip')
  $fresh = $true
  if ((Test-Path $zip) -and $m.sha256 -and ((Get-FileHash $zip -Algorithm SHA256).Hash -eq $m.sha256.ToUpper())) { $fresh = $false; Say '  cached copy OK' }
  if ($fresh) {
    $size = ''; if ($m.size) { $size = " $(Format-Size $m.size)" }
    $from = '7daystodiemods.com'; if ($m.source.type -eq 'url') { $from = ([uri]$m.source.url).Host }
    Say "  downloading$size from $from..."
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
        if ($a -notmatch '^[yY]') { Say "  skipped $($m.name)" Yellow; $skipped.Add($m.name); continue }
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
  if (Test-Path $dst) { Remove-Item $dst -Recurse -Force }
  Copy-Item $pick.Directory.FullName $dst -Recurse
  foreach ($junk in '.idea', '.vs') { $j = Join-Path $dst $junk; if (Test-Path $j) { Remove-Item $j -Recurse -Force } }
  Remove-Item $tmp -Recurse -Force
  $installed.Add($m.folder); $record.Add($m.folder + "`t" + (Get-FileHash $zip -Algorithm SHA256).Hash.ToLower())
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
    # Already applied first: some new lines contain the old line, so a second replace would apply it twice.
    if ($text.Contains($p.replace)) { $applied++ }
    elseif ($text.Contains($p.find)) { $text = $text.Replace($p.find, $p.replace); $applied++ }
    else { $missed++; Say "  could not apply in $($grp.Name): $($p.find)" Yellow }
  }
  [IO.File]::WriteAllText($path, $text, (New-Object Text.UTF8Encoding($bom)))
}
Say "  $applied edits applied, $missed not applied" $(if ($missed) { 'Yellow' } else { 'Green' })

# ---------- the pack's own modlets ----------
$own = @()
foreach ($d in Get-ChildItem (Join-Path $Here 'mods') -Directory) {
  $dst = Join-Path $ModsDir $d.Name
  if (Test-Path $dst) { Remove-Item $dst -Recurse -Force }
  Copy-Item $d.FullName $dst -Recurse
  $installed.Add($d.Name); $record.Add($d.Name + "`tpack"); $own += $d.Name
  Say "  pack modlet $($d.Name)"
}

$record | Set-Content -Path $ListFile -Encoding UTF8
Say ''
Say "Done: $($installed.Count) mod folders installed." Green

# ---------- summary ----------
$third = @($Manifest.mods | Where-Object { $installed.Contains($_.folder) } | ForEach-Object { "$($_.name) $($_.version)" })
Say ''
Say 'What was installed' White
Say "  Into $ModsDir"
Say-Wrapped "  $($third.Count) mods from their authors' pages: $($third -join ', ')."
Say-Wrapped "  The pack's $($own.Count) modlets: $($own -join ', ')."
if ($skipped.Count) { Say-Wrapped "  Not installed, as you chose: $($skipped -join ', ')." '    ' Yellow }
if ($missed) { Say "  $missed balance edits could not be applied: see the yellow lines above and Troubleshooting in README.md." Yellow }
if ($BuildWarn) { Say '  Your game build differs from the one the pack was tested on: see the WARNING near the top.' Yellow }
Say ''
Say 'How to play' White
Say '  1. In Steam, press Play on 7 Days to Die and choose "Launch game without EAC".'
Say '     The mods contain code, so Easy Anti-Cheat must be off.'
Say '  2. On the main menu choose Play Game, stay on the New Game tab, set the Preset box to Nomad'
Say '     and press Start. Nomad is the normal difficulty; the game preselects the easier Adventurer.'
Say '  3. Everyone who plays together installs this same version of the pack.'
Say "  Optional settings codes, video settings and tips: $Readme"
if ($IsServer) { Say '  Dedicated server: set EACEnabled to false in its serverconfig.xml (and SandboxCode: see Playing together in the README).' }
Say ''
Say 'Later' White
# The game was not found automatically: the commands must name the Mods folder again.
$where = ''
if (-not $AutoFound) { $where = " -ModsDir `"$ModsDir`"" }
$pad = '             '
if ($Launcher) {
  Say "  Update:    run $(Split-Path $Launcher -Leaf) again (it is in $(Split-Path $Launcher -Parent))."
  if ($where) { Say "$pad(from a Command Prompt:  `"$Launcher`"$where )" }
  Say "${pad}It installs the newest release and downloads only what changed."
} else {
  Say '  Update:    get the newest version of the pack and run its Install.bat (see Updating in README.md).'
}
if ($where) {
  Say '  Uninstall: in a Command Prompt run'
  Say "$pad`"$(Join-Path $Here 'Uninstall.bat')`"$where"
} else {
  Say "  Uninstall: double-click Uninstall.bat in $Here"
}
Say '  Back up %AppData%\7DaysToDie\Saves before you update or uninstall.'
if ($BranchTip) { Say-Wrapped "  Tip: so that a Steam update can't break the mods, choose '$($Manifest.game.steam_branch)' in Steam: 7 Days to Die > Properties > Game Versions & Betas." '       ' Cyan }
if ($Elevated) { try { [void](Read-Host 'Press Enter to close this window') } catch { } }
