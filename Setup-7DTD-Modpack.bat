<# : Setup-7DTD-Modpack.bat
@echo off
rem One-click setup for the 7 Days to Die V3.4 mod pack: https://github.com/jddunn/7dtd-modpack
rem Double-click this file. It downloads the newest release of the pack from GitHub and runs that
rem release's installer, which gets every mod from its author's page. Run it again later to update.
rem The batch part ends at "exit /b"; the rest of the file is its PowerShell part.
setlocal
set "MODPACK_SETUP_PS1=%TEMP%\7dtd-modpack-setup.ps1"
copy /y "%~f0" "%MODPACK_SETUP_PS1%" >nul 2>&1 || goto :nocopy
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%MODPACK_SETUP_PS1%" -SetupBat "%~f0" %*
set "MODPACK_RC=%ERRORLEVEL%"
del "%MODPACK_SETUP_PS1%" >nul 2>&1
echo.
pause
exit /b %MODPACK_RC%
:nocopy
echo Could not write a temporary file to the TEMP folder: "%TEMP%"
echo.
pause
exit /b 1
#>
# ---------------------------------------------------------------------------------------------------
# PowerShell part. Options (from a Command Prompt, after the file name):
#   -Tag <release>      install that release (for example v1.3.0) instead of the newest one, so that
#                       everyone in a group can have the same version
#   -Source <zip|dir>   install from a local copy of the pack (a GitHub-style zip or a folder) instead
#                       of downloading it (testing)
# Every other argument (-GameDir, -ModsDir, -Yes, -NoElevate, ...) is passed on to the pack's
# install.ps1; see the README. -SetupBat is set by the batch part above.
# Testing only: the environment variable MODPACK_SETUP_TEST_URL replaces https://api.github.com and
# https://github.com with "<url>/api" and "<url>/web".
# Writes only to %LOCALAPPDATA%\7dtd-modpack (the pack's files), %TEMP% (downloads) and, through
# install.ps1, the game's Mods folder.
param(
  [string]$Source = '',
  [string]$Tag = '',
  [string]$SetupBat = ''
)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$Forward = @($args)
$Repo = 'jddunn/7dtd-modpack'
$ApiRoot = 'https://api.github.com'
$WebRoot = 'https://github.com'
if ($env:MODPACK_SETUP_TEST_URL) {
  $ApiRoot = $env:MODPACK_SETUP_TEST_URL.TrimEnd('/') + '/api'
  $WebRoot = $env:MODPACK_SETUP_TEST_URL.TrimEnd('/') + '/web'
}
$UA = '7dtd-modpack-setup'
$Base = $env:LOCALAPPDATA
if (-not $Base) { $Base = [Environment]::GetFolderPath('LocalApplicationData') }
$HomeDir = Join-Path $Base '7dtd-modpack'

function Say($msg, $color = 'Gray') { Write-Host $msg -ForegroundColor $color }
function Stop-Setup($msg) { Say ''; Say $msg Red; exit 1 }
trap { Stop-Setup "Setup stopped: $($_.Exception.Message)" }

# Status code, rate-limit headers and message of a failed web request.
function Get-WebError($err) {
  $info = [pscustomobject]@{ Code = 0; Status = ''; Remaining = ''; Reset = ''; Message = $err.Exception.Message }
  $ex = $err.Exception
  while ($ex -and -not ($ex -is [Net.WebException])) { $ex = $ex.InnerException }
  if ($ex) {
    $info.Status = [string]$ex.Status
    $info.Message = $ex.Message
    if ($ex.Response) {
      try {
        $info.Code = [int]$ex.Response.StatusCode
        $info.Remaining = [string]$ex.Response.Headers['X-RateLimit-Remaining']
        $info.Reset = [string]$ex.Response.Headers['X-RateLimit-Reset']
      } catch { }
    }
  }
  $info
}

# The releases page redirects to /releases/tag/<newest tag>. This does not count against GitHub's
# hourly API limit, and works where api.github.com is blocked.
function Get-NewestTagFromPage {
  try {
    $req = [Net.HttpWebRequest]::Create("$WebRoot/$Repo/releases/latest")
    $req.Method = 'HEAD'
    $req.AllowAutoRedirect = $false
    $req.UserAgent = $UA
    $req.Timeout = 30000
    $resp = $req.GetResponse()
    try { $loc = [string]$resp.Headers['Location'] } finally { $resp.Close() }
    if ($loc -match '/releases/tag/([^/?#]+)') { return [uri]::UnescapeDataString($Matches[1]) }
  } catch { }
  return $null
}

function Get-NewestRelease {
  $e = $null
  try {
    $r = Invoke-RestMethod -Uri "$ApiRoot/repos/$Repo/releases/latest" -UserAgent $UA -Headers @{ Accept = 'application/vnd.github+json' } -TimeoutSec 30
    if ($r.tag_name) {
      $date = ''
      if ($r.published_at) { try { $date = ([datetime]$r.published_at).ToString('yyyy-MM-dd') } catch { } }
      return [pscustomobject]@{ Tag = [string]$r.tag_name; Date = $date }
    }
    $e = [pscustomobject]@{ Code = 0; Status = ''; Remaining = ''; Reset = ''; Message = 'GitHub answered without a release name.' }
  } catch { $e = Get-WebError $_ }
  if ($e.Code -eq 404) {
    Stop-Setup "No release of the pack has been published yet (https://github.com/$Repo/releases). Try again later, or install from the ZIP as the README describes."
  }
  # No usable answer (offline, blocked, GitHub's hourly limit, a GitHub fault): ask the releases page.
  $t = Get-NewestTagFromPage
  if ($t) { return [pscustomobject]@{ Tag = $t; Date = '' } }
  if ($e.Code -eq 429 -or ($e.Code -eq 403 -and $e.Remaining -eq '0')) {
    $when = 'in an hour'
    if ($e.Reset -match '^\d+$') { $when = 'after ' + ([DateTimeOffset]::FromUnixTimeSeconds([int64]$e.Reset)).LocalDateTime.ToString('HH:mm') }
    Stop-Setup "GitHub allows 60 release checks an hour from one internet connection, and that limit is used up right now. Run this file again $when."
  }
  if ($e.Code -ge 500) { Stop-Setup "GitHub is having trouble right now (error $($e.Code)). Try again in a few minutes." }
  if ($e.Code) { Stop-Setup "GitHub did not answer the release check (error $($e.Code): $($e.Message))" }
  if ($e.Status -match 'Trust|SecureChannel') { Stop-Setup "Could not make a secure connection to GitHub. Check that this PC's date and time are right; security software that inspects web traffic can also cause this." }
  Stop-Setup "Could not reach GitHub ($($e.Message)). Check that this PC is online, then run this file again."
}

function Save-Archive($tagName, $dest) {
  $url = "$WebRoot/$Repo/archive/refs/tags/$([uri]::EscapeDataString($tagName)).zip"
  for ($try = 1; $try -le 3; $try++) {
    try { Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing -UserAgent $UA -TimeoutSec 300; return }
    catch {
      $e = Get-WebError $_
      if ($e.Code -eq 404) { Stop-Setup "There is no release called '$tagName' (https://github.com/$Repo/releases). Check the name, or run this file without -Tag to get the newest release." }
      Say "  download attempt $try failed: $($e.Message)" Yellow
      if ($try -lt 3) { Start-Sleep -Seconds (3 * $try) }
    }
  }
  Stop-Setup 'Could not download the pack from GitHub. Check that this PC is online, then run this file again.'
}

Say '7 Days to Die V3.4 mod pack: one-click setup' White
Say "This gets the pack from https://github.com/$Repo and installs it into your game. The mods"
Say "themselves come from their authors' pages and are checked against the files the pack was tested with."
Say "Files go to $HomeDir (the pack), $(Join-Path $env:TEMP '7dtd-modpack-cache') (mod downloads)"
Say "and the game's Mods folder; nothing else on the PC is changed."
Say ''
if ($PSVersionTable.PSVersion.Major -lt 5) { Stop-Setup 'This needs Windows PowerShell 5.1, which comes with Windows 10 and 11.' }
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem

# ---------- which release, and where from ----------
$zip = ''; $folder = ''; $tmpZip = ''
if ($Source) {
  $src = $Source.Trim().Trim('"')
  if (-not (Test-Path -LiteralPath $src)) { Stop-Setup "There is nothing at $src (given with -Source)." }
  $src = (Resolve-Path -LiteralPath $src).Path
  $tagName = 'local'; if ($Tag) { $tagName = $Tag }
  Say "Using the local copy $src instead of downloading (release name '$tagName')." Cyan
  if (Test-Path -LiteralPath $src -PathType Container) { $folder = $src } else { $zip = $src }
} elseif ($Tag) {
  $tagName = $Tag
  Say "Release $tagName (chosen with -Tag)." Cyan
} else {
  Say 'Looking up the newest release on GitHub...'
  $rel = Get-NewestRelease
  $tagName = $rel.Tag
  if ($rel.Date) { Say "Newest release: $tagName, published $($rel.Date)." Cyan } else { Say "Newest release: $tagName." Cyan }
}
$safe = ($tagName -replace '[^A-Za-z0-9._-]', '_').Trim('.')
if (-not $safe) { $safe = 'release' }
if (-not $zip -and -not $folder) {
  $tmpZip = Join-Path $env:TEMP "7dtd-modpack-$safe.zip"
  Say "Downloading release $tagName of the pack (its installer, settings and modlets; well under 1 MB)..."
  Save-Archive $tagName $tmpZip
  $zip = $tmpZip
}

# ---------- unpack into %LOCALAPPDATA%\7dtd-modpack\<release> ----------
New-Item -ItemType Directory -Force -Path $HomeDir | Out-Null
foreach ($old in @(Get-ChildItem -LiteralPath $HomeDir -Directory -Filter '_unpack_*' -ErrorAction SilentlyContinue)) {
  if ($old.LastWriteTime -lt (Get-Date).AddHours(-1)) { Remove-Item -LiteralPath $old.FullName -Recurse -Force -ErrorAction SilentlyContinue }
}
$stage = Join-Path $HomeDir ('_unpack_' + [Guid]::NewGuid().ToString('N').Substring(0, 8))
if ($folder) {
  New-Item -ItemType Directory -Path $stage | Out-Null
  Get-ChildItem -LiteralPath $folder -Force | Where-Object { $_.Name -ne '.git' } | ForEach-Object { Copy-Item -LiteralPath $_.FullName -Destination $stage -Recurse -Force }
} else {
  try { [IO.Compression.ZipFile]::ExtractToDirectory($zip, $stage) }
  catch {
    $why = $_.Exception.Message; if ($_.Exception.InnerException) { $why = $_.Exception.InnerException.Message }
    if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
    Stop-Setup "The download could not be unpacked: it is damaged or incomplete ($why). Run this file again."
  }
}
if ($tmpZip) { Remove-Item -LiteralPath $tmpZip -Force -ErrorAction SilentlyContinue }
# A GitHub download holds one top folder (such as 7dtd-modpack-1.0.0) with the pack inside.
$root = $stage
$top = @(Get-ChildItem -LiteralPath $stage -Force)
if ($top.Count -eq 1 -and $top[0].PSIsContainer) { $root = $top[0].FullName }
foreach ($need in 'install.ps1', 'manifest.json', 'patches.json', 'mods') {
  if (-not (Test-Path -LiteralPath (Join-Path $root $need))) {
    Remove-Item -LiteralPath $stage -Recurse -Force
    Stop-Setup "This does not look like the mod pack: $need is missing."
  }
}
$dest = Join-Path $HomeDir $safe
if (Test-Path -LiteralPath $dest) {
  try { Remove-Item -LiteralPath $dest -Recurse -Force }
  catch {
    $dest = Join-Path $HomeDir ($safe + '-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
    Say "  The older copy of $safe is in use (is a window showing it?), so this one goes to $dest" Yellow
  }
}
Move-Item -LiteralPath $root -Destination $dest
if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
Say "Pack files: $dest"

# ---------- run the release's own installer ----------
$total = 0
try { $total = (@((Get-Content -LiteralPath (Join-Path $dest 'manifest.json') -Raw | ConvertFrom-Json).mods) | Measure-Object -Property size -Sum).Sum } catch { }
$fwd = @()
if ($SetupBat) { $fwd += '-Launcher', $SetupBat }
foreach ($a in $Forward) {
  $s = [string]$a
  # A quoted path ending in a backslash would swallow the closing quote on the way to install.ps1.
  if ($s -match '\s' -and $s.EndsWith('\')) { $s = $s.TrimEnd('\') }
  if ($s -ne '') { $fwd += $s }
}
Say ''
if ($total) { Say ('Starting the installer. A first install downloads about {0:N0} MB of mods and usually takes' -f ($total / 1e6)) Cyan }
else { Say 'Starting the installer. A first install downloads the mods and usually takes' Cyan }
Say '2 to 10 minutes; later runs download only what changed. Keep this window open until it says Done.' Cyan
Say ''
& (Join-Path $PSHOME 'powershell.exe') -NoProfile -ExecutionPolicy Bypass -File (Join-Path $dest 'install.ps1') @fwd
$rc = $LASTEXITCODE
Say ''
if ($rc -eq 0) { Say "Setup finished: release $tagName of the pack is installed." Green }
else { Say "Setup did not finish: the installer stopped (code $rc). The lines above say why; run this file again once that is fixed." Yellow }
exit $rc
