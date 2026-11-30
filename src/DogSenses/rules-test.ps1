# Offline test of DogSenses.Rules (no game). Compiles Rules.cs in memory with Add-Type (no .exe is written or run).
#   powershell -NoProfile -ExecutionPolicy Bypass -File rules-test.ps1
$ErrorActionPreference = 'Stop'
Add-Type -Path (Join-Path $PSScriptRoot 'Rules.cs')
$fail = 0
function Check([string]$what, $got, $want) {
  $ok = if ($want -is [double] -or $want -is [single]) { [Math]::Abs([double]$got - [double]$want) -lt 0.006 } else { $got -eq $want }
  if (-not $ok) { $script:fail++; "FAIL $what : got $got want $want" } else { "ok   $what = $got" }
}
$R = [DogSenses.Rules]
# Score(human, dOwner, minDist 8, range 20, hunting, approaching, sleeper); growl at >= 0.5
Check 'idle zombie 14 m'          $R::Score($false, 14, 8, 20, $false, $false, $false) 0.70
Check 'idle zombie 18 m'          $R::Score($false, 18, 8, 20, $false, $false, $false) 0.50
Check 'idle zombie 20 m (quiet)'  $R::Score($false, 20, 8, 20, $false, $false, $false) 0.40
Check 'approaching 20 m'          $R::Score($false, 20, 8, 20, $false, $true,  $false) 0.48
Check 'hunting 24 m'              $R::Score($false, 24, 8, 20, $true,  $false, $false) 0.30
Check 'hunting 20 m'              $R::Score($false, 20, 8, 20, $true,  $false, $false) 0.60
Check 'bandit 18 m'               $R::Score($true,  18, 8, 20, $false, $false, $false) 0.65
Check 'far floor 0.2'             $R::Score($false, 60, 8, 20, $false, $false, $false) 0.20
# blood-moon phases with dusk 22, dawn 4, blood moon on day 7
Check 'day 6 19:00 none'          $R::BloodMoonPhase(6, 19, 7, 22, 4) 0
Check 'day 6 20:00 night before'  $R::BloodMoonPhase(6, 20, 7, 22, 4) 1
Check 'day 7 03:00 night before'  $R::BloodMoonPhase(7, 3, 7, 22, 4) 1
Check 'day 7 04:00 bm day'        $R::BloodMoonPhase(7, 4, 7, 22, 4) 2
Check 'day 7 22:00 none (horde)'  $R::BloodMoonPhase(7, 22, 7, 22, 4) 0
Check 'howl day 6 21:00'          $R::HowlWindow(6, 21, 7, 22) $true
Check 'howl day 6 20:00'          $R::HowlWindow(6, 20, 7, 22) $false
Check 'howl day 7 21:00'          $R::HowlWindow(7, 21, 7, 22) $false
# cooldown and budget periods
Check 'cooldown normal'           $R::GrowlCooldown(1, 3, 45, 10, 120) 55
Check 'cooldown burst'            $R::GrowlCooldown(3, 3, 45, 10, 120) 120
Check 'period day 5 noon'         $R::Period(5, 12, $false, 4) 10
Check 'period night 5 23:00'      $R::Period(5, 23, $true, 4) 11
Check 'period night 5 -> 6 02:00' $R::Period(6, 2, $true, 4) 11
Check 'game minutes 90'           $R::GameMinutes(90) ([uint64]1500)
if ($fail) { "FAILED: $fail"; exit 1 } else { 'ALL RULE CHECKS PASSED' }
