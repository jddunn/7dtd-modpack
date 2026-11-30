# Changelog

Newest first. The pack's own modlets also list their changes at the end of their `README.txt`
(in [`mods/`](mods)). Every line edit to another mod's settings file is in
[`patches.json`](patches.json).

## 1.4.0 (2026-11-30)

Not yet played in game. The 1.4.0 changes have passed static checks only (the XML merged with the
game's own files, facts read from the game's code, the dog's DLL built and checked against the
game's), plus the installer into a test folder (fresh and over 1.3.0) and a dedicated server
started with the whole pack without new warnings. Their numbers are first values and may change
after play.

### Night moments (new zzzz_NightMoments 1.0.0)
- Some nights one real thing happens out there, at most one a night, never two nights in a row,
  never the same kind twice in a row, never on day 1, never on a blood moon and never inside a land
  claim or trader area: a zombie trails you at a walk on a road at night, a zombie walks into the
  building you are looting (a door it reaches opens, even a locked one, until it has noticed
  someone, and about 6 times in 10 the building's own lamps go out for about half a minute), or a
  supply crate comes down in the dark with a few zombies drawn to it (like any air drop it is marked
  on your map and compass unless Mark Air Drops is No, as in the pack's settings codes). Every sound
  comes from something that is really there.
- Nothing to set up. In the F1 console, `cvar set nmOff 1` switches them off for you and
  `cvar set nmChance 30` changes the nightly chance (default 50). The game allows `cvar` only to the
  host and admins; the host can set a friend's value with `-p <playerId>` (not yet tried with a
  second player).

### Your dog's senses (new zzzz_DogSenses 1.0.0, needs K9 Companion)
- Your adopted dog turns toward a zombie, dangerous animal or bandit you can't see yet and growls once.
  It misses some, stays quiet in fights, and warns at most about 6 times a day and 5 a night.
- It whines a few times when badly hurt and whimpers when downed; it gets restless before a blood moon.
- Its random wolf calls come every 1.5-3 minutes (were every 12-25 seconds).
- Nothing on the HUD or map, and it never fights more because of this: apart from turning the dog to
  look, the only thing it changes on the dog is the timer of its random calls.
- The pack's first modlet with code: a small DLL (no Harmony), built from `src/DogSenses` with
  `src\DogSenses\build.ps1`. It runs on the host or server only. Without K9 Companion it does nothing
  and writes one line to the log. Its numbers are in its `Settings.xml` (the installer puts the
  defaults back on every run).

### Old-school nights (new zzzz_OldSchool 1.0.0)
- Nights are darker, like the early game, and the moon matters: in the middle of the night about 20%
  darker under a full moon and on blood moons, about 40% on the darkest night of the moon's 7-night
  cycle (nights 4, 11, 18...), about 30% on average; inside buildings at night about 20%. Days
  outdoors are unchanged. Brightness 55-65% lightens nights for one player.

### Honest sounds (zzzz_WeatherTweaks 1.2.0)
- The wasteland storm no longer plays a phantom footstep in your head (1.1.0 kept one about every
  100 s): every footstep you hear comes from something real. Its geiger clicks stay.

### Food (zzzz_CompanionBalance 1.5.0)
- Kitsune Kitchen dishes smell like the vanilla dishes they are built on when you eat them (10, 25 or
  50 m for about 90 s); they had no smell. Harvest Pot Pie and drinks stay smell-free. The Gumbo's text
  no longer says it keeps zombies away, in every language (the English text replaces Kitsune
  Kitchen's translations of that one description).

### Installer and docs
- The installer itself is unchanged; it now installs 25 mod folders (16 downloaded, 9 of the pack's
  own) and still reports 47 edits.
- "Old-school options (optional)" in the README: no intro quest or challenges, building names without
  skulls, a blood moon on exactly every 7th night, less music, and what turning off zombie digging
  costs. None is needed: the defaults and Nomad are still the recommended start.
- The Brightness tip now explains the darker nights.
- "What the installer does" says where the dog's DLL comes from and how to rebuild it.

## 1.3.0 (2026-11-30)

### Difficulty and docs
- The recommended start is now the game's normal difficulty: **Play Game** > **New Game** tab,
  Preset *Nomad*, **Start**, with no settings code. Before, the README asked for "enemy damage one
  step up" and feral sense at night; Enemy Damage Dealt also made your dog's bite and your hire's
  gun hit harder, and feral sense at night lets zombies see you 2.5 times farther.
- Settings codes are optional: *Pack extras at normal damage* and *Hard* (the same plus Player
  Damage In 150%).
- New in the README: choosing a difficulty, video settings with the game's real tab and option
  names, requirements, updating, uninstalling, troubleshooting, a dedicated server's difficulty
  (`SandboxCode`), and "Out in the open" (predators in zombie groups, how far gunfire carries,
  storms, roamers joining blood moons).

### Your dog (zzzz_CompanionBalance 1.4.0, zzzz_StarterCompanion 1.1.1)
- Zombies hit the dog at full strength. K9's own code cut their hits to 65% (a 10-point hit did 7);
  the pack makes up for it. Its vests and Guarding training still soften zombie hits.
- Medical items heal it about twice their value (was four times): a first aid bandage about 64 HP,
  a kit about 360.
- The Dog Bed is crafted in the backpack (20 cloth, 10 leather); it needed a workbench.
- Stray dogs: about 1 new pine-forest area in 300 gets one (was about 1 in 18).

### Drones (zzzz_CompanionBalance 1.4.0)
- The earlier gun cuts only changed the tooltips: the mod's own code works out gun damage, fire
  rate and range from the drone's role, quality and core. Now the Shadow and Assault drones craft
  at quality 1 only, and the Medic and Builder drones at quality 1 from Robotics 51 and quality 2
  from 55; before, quality rose with your Robotics level. The tooltips show the mod's real values
  again, and the core edits (also display-only) are gone.
- The Medic drone treats each person at most once every 30 s, 20 s with its core (was 8 s and 5 s).

### Food (zzzz_CompanionBalance 1.4.0)
- Kitsune Herbal Honey Tea cures 5% of an infection (was 15%), like the vanilla honey tea.
- Kitsune meals add flat armour points: Hearty +1, Spicy +2, Feast +2. They added +10%, +15% and
  +15% of your whole armour, which together could pass 100%.

### Humans (zzzz_RareHumans 1.1.0, NPCCore settings)
- Bandits and hireable survivors appear at the rates the modlet's README gives. A game quirk (a
  result that repeats the previous roll is drawn again) made them about 2.8 times as common.
- Rabbits and chickens are back near vanilla numbers: about 15% of new areas by day (was 26%).
- Bandits hit you for 50% of their weapon's damage, NPCCore's own value (was 70%).
- NPCCore's enemy-mark key is off: middle mouse pinned a red skull, visible through walls, on any
  zombie or animal you looked at.

### Roaming zombies (WalkerSim 2 settings)
- At most 30% of the game's 64-zombie limit may be roamers: about 19 around a solo player (was
  50%, about 32). When a blood moon starts, every roamer near you joins the horde.

### Animals (zzzz_ThreatPriority 1.3.0)
- Wolves, mountain lions and bears that come along in WalkerSim's zombie groups no longer attack
  the zombies they travel with (the NPC mod made them hunt zombies); boars no longer seek zombies
  either. They still fight back against what hurts them.
- Dire wolves hear and see you at vanilla range again (28 m and 20 m; the NPC mod had 16 and 10)
  and give up a chase after 25 s, as in vanilla (the NPC mod made them chase forever).

### Weather (zzzz_WeatherTweaks 1.1.0)
- Storms in the burnt forest, desert, snow and wasteland can kill outside again, as in vanilla: a
  blinking icon counts down 30 s plus 30 s per point of clothing insulation, then you lose 2
  health a second (4 in the wasteland) until you get under a roof. Storms last about 4 in-game
  hours (were about 6-12), and zombies killed outside in a storm drop loot bags more often, as in
  vanilla.
- Believable heat. Atmospheric Weather ran the desert at 135-155 F (heat waves up to 200 F) and the
  wasteland up to 150-200 F, so you got heat stroke even indoors. Now the desert is 105-115 F (heat
  waves 115-125), the wasteland mostly 60-105 F and the burnt forest mostly 80-100 F.
- Heat stroke and frostbite show an icon that says how to cure them, the Sweltering and Freezing
  texts warn about them, and a lightning strike has a name.
- The wasteland storm plays one phantom footstep about every 100 s instead of a burst of 20.

### Zombie variants (zz_VariantThreats 1.1.1)
- README only: the Night Runner and Plague Carrier hit for 10 (not 8), the Night Runner's day
  speed, the real counters to armoured zombies (spears, armour-piercing rounds, slugs, steel AP
  arrows), and their XP and loot bags.

### Installer
- New one-click install: `Setup-7DTD-Modpack.bat`, a single file attached to each GitHub release.
  It gets the newest release of the pack into `%LOCALAPPDATA%\7dtd-modpack` and runs its installer;
  running it again updates. `-Tag` installs a given release, so a group can match versions.
- A re-run puts back the author's version of the 6 settings files the pack edits, from the checked
  download, before editing them again, so an edit whose value changed applies cleanly. This also
  resets anything you changed in Atmospheric Weather's F10 menu.
- If the game is running, the installer asks you to close it and waits. If the game's `Mods`
  folder needs administrator rights, it asks Windows for them (`-NoElevate` stops instead). If it
  can't find the game, it explains how to find the game folder in Steam and lets you paste it.
- `-GameDir` also accepts a dedicated server folder (with `7DaysToDieServer.exe`).
- It shows how much it will download and the size of each download, and ends with a summary:
  what was installed, how to start the game (without EAC, preset Nomad), how to update and
  uninstall.
- `Uninstall.bat` stops with a clear message while the game is running.

## 1.2.0 (2026-11-29)

### Starter dog (zzzz_StarterCompanion 1.1.0)
- The dog is spawned as a companion, so the spawn no longer aims it at you or widens its sight; it
  keeps its own 6 m.
- A player who joins a co-op world for the first time can start their own dog event (not yet tested
  with a second player).
- Both chat lines appear after the dog does, and the second says a stray can't be bandaged until
  you adopt it.

### Companions
- One hired follower at a time (NPCCore's party limit 8 to 1; the dog doesn't count).
- Hires no longer keep their area loaded while you are away (NPCCore had no limit), so hires on
  jobs pause when you leave.
- Kitsune's Feast buff lasts 15 minutes (was 45), and each pine-forest area rolls for a stray dog
  every 21 days (was 7) (zzzz_CompanionBalance 1.3.0).

### Zombies (zzzz_ThreatPriority 1.2.0)
- NPCCore's own zombies also hunt you first and fight back against the dog. Before, they went for
  hires from their full sight range.

### Installer
- A re-run keeps every mod whose download has not changed, with the files mods save in their own
  folder (such as NPCCore's hire roster), instead of reinstalling everything.

### Docs
- New "Keeping your game healthy" section, co-op notes and video settings; the dog can only be
  healed once adopted; harder biomes raise the gamestage of zombies sleeping in buildings
  (zz_VariantThreats).

## 1.1.0 (2026-11-29)

### Weather (new zzzz_WeatherTweaks 1.0.0)
- The wasteland's horde fog is never chosen: while it lasted, the weather mod kept up to 64
  sprinting blood-moon zombies alive outside every spawn cap.
- The wasteland storm no longer sways the camera, and its geiger clicks drop from about 15 to
  about 5 a minute. Atmospheric Weather's wind camera roll is off (an installer edit).

### HUD
- Removed AGF Blood Moon Counter: it showed the exact day of the next blood moon, which cancels a
  random Blood Moon Range.

### Companions (zzzz_CompanionBalance 1.2.0, NPCCore settings)
- Dog sight 14 to 6 m (K9's own value is 20): it only starts fights within about 6 m.
- Stray dogs only in the pine forest, and rare (they appeared in every biome).
- Kitsune food health regeneration cut to medical-item scale: Feast 1.5 HP/s to 0.25, Hearty 1 to
  0.15, Herbal Remedy 0.5 to 0.15, Refreshed 0.5 to 0.1.
- Zae's drones unlock at Robotics 51 (Medic, Builder) and 76 (Shadow, Assault), like vanilla's
  turret and drone (all four were at 15).
- Hires: weapon perk ranks capped at 1 (was 3), and 20 s of invulnerability after a revive (was
  60 s). Bandits hit you for 70% of their weapon's damage (was 60%).

### Zombies (zzzz_ThreatPriority 1.1.0)
- Zombies notice a hire or the dog within a fixed 4 m, day or night. Before, feral sense stretched
  that to about 10 m at night.

## 1.0.0 (2026-11-29)

- First version. `Install.bat` downloads 17 mods from their authors' pages, checks each file, makes
  40 edits to their settings files and adds five modlets: zz_VariantThreats 1.1.0,
  zzzz_CompanionBalance 1.1.0, zzzz_RareHumans 1.0.0, zzzz_StarterCompanion 1.0.0 and
  zzzz_ThreatPriority 1.0.0.
- WalkerSim 2: groups of 12 (was 24), at most 50% of the zombie cap (was 75%), a quarter of the
  roaming population on day one (was 10%).
- NPCCore: weaker, defensive hires that don't regenerate; bandits hit you for 60% of their weapon's
  damage (NPCCore's own value is 50%).
- K9 Companion: the dog arrives with 100 HP, sight 14 m (was 20), bite 10 (was 18), weaker bleeds.
- Zae's Epic Drones: vanilla hull and weaker guns (the gun part only changed the tooltips; see
  1.3.0). Chaotic's Beastmaster: taming of combat pets off. Atmospheric Weather: earthquakes and
  tornadoes don't destroy blocks. AGF HUD Plus: inventory grid updated for the V3.4 search bar.
