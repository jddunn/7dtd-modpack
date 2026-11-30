# 7 Days to Die V3.4 Mod Pack

A vanilla-spirit mod pack for **7 Days to Die V3.4.0 (b10)** on Windows (Steam): tense roaming
hordes, rare dangerous bandits, seven new zombie variants, a weak starter dog that needs looking
after and warns you of what you can't see yet, richer weather, darker nights, rare night scares
that always have a real cause, and a cleaner HUD. Companions are deliberately weak, so you still
lead the fight. It is made for solo players and small groups of friends who want the vanilla game
with more tension, not an overhaul.

Pack version **1.4.0** (2026-11-30). What changed: [CHANGELOG.md](CHANGELOG.md).

This repository does **not** contain other authors' mods. The installer downloads each one from
its author's official page, checks it is the exact file the pack was built with, applies the
pack's balance edits and adds the pack's own modlets (in [`mods/`](mods)). That way every author
keeps control of their own files, and everyone who uses the pack gets exactly the same versions.

What has been tested: the installer, on an empty `Mods` folder and over an older install of the
pack, also through the one-click setup (with a local copy of release 1.3.0 before it was
published), and single-player play with an earlier build. Version 1.4.0 has been installed into a
test folder, fresh and over a 1.3.0 install, and a dedicated server started with it. The balance
changes of 1.3.0 and the new parts of 1.4.0 (night moments, the dog's senses, darker nights) have
been checked against the game's and the mods' files, but not yet in play. Co-op with a second
player has not been tested, and a dedicated server has only been checked to start with all the
mods.

## Requirements

- Windows 10 or 11 (the installer uses the built-in Windows PowerShell 5.1).
- 7 Days to Die on Steam, best switched to the **v3.4.0** build (**Properties > Game Versions &
  Betas** in Steam).
- An internet connection for about 275 MB of downloads, and about 1 GB of free disk space.
- Easy Anti-Cheat off while you play with the mods (Steam's **Launch game without EAC**): they
  contain code.

## Install (every player)

### Quick install (one click)

1. Download **[Setup-7DTD-Modpack.bat](https://github.com/jddunn/7dtd-modpack/releases/latest/download/Setup-7DTD-Modpack.bat)**
   from the latest release. If your browser asks whether to keep the file, choose **Keep**.
2. Close the game and double-click the file. If Windows warns that the file came from the internet,
   choose **Run**; on a blue *Windows protected your PC* screen choose **More info > Run anyway**
   (the script is not code-signed). It finds your game through Steam, downloads the pack and about
   275 MB of mods from their authors' pages, and installs 25 mod folders into the game's `Mods`
   folder, usually in 2 to 10 minutes. The window stays open at the end with a summary.
3. In Steam, press **Play** on 7 Days to Die and choose **Launch game without EAC**.
4. On the main menu choose **Play Game**, stay on the **New Game** tab, set the **Preset** box to
   **Nomad** and press **Start** (see
   [Recommended new-game settings](#recommended-new-game-settings)).

- **Update:** run `Setup-7DTD-Modpack.bat` again (back up your saves first: [Updating](#updating)).
- **Uninstall:** double-click `Uninstall.bat` in `%LOCALAPPDATA%\7dtd-modpack\<release>` (the
  installer's summary shows the exact folder).
- **Playing together:** every player installs the same release; when one of you updates, everyone
  does. See [Playing together](#playing-together).
- **Dedicated server (Windows):** in a Command Prompt,
  `Setup-7DTD-Modpack.bat -GameDir "<server folder>"` installs into the `Mods` folder of the server
  folder (the one with `7DaysToDieServer.exe`).

Also recommended: in Steam, **7 Days to Die > Properties > Game Versions & Betas**, pick
**`v3.4.0`**, so a game update can't break the mods (the installer reminds you if it isn't set).
The setup file keeps the pack in `%LOCALAPPDATA%\7dtd-modpack` and its downloads in `%TEMP%`, and
changes nothing outside those and the game's `Mods` folder. If that folder needs administrator
rights, Windows asks you for them.

### Alternative: download the ZIP and run Install.bat

1. In Steam: **7 Days to Die > Properties > Game Versions & Betas**, pick **`v3.4.0`**. This
   stops Steam from updating the game to a version the mods were not tested on.
2. Download the pack: **Source code (zip)** on the
   [latest release](https://github.com/jddunn/7dtd-modpack/releases/latest) (or **Code > Download
   ZIP** on this page), and unzip it into a new folder (not into the game's `Mods` folder).
3. Close the game, then double-click **`Install.bat`**. It finds your game, downloads about 275 MB
   and installs 25 mod folders into `7 Days To Die\Mods`. If Windows warns that the file came from
   the internet, choose **Run** (on a blue *Windows protected your PC* screen: **More info > Run
   anyway**).
4. Start the game from Steam and choose **Launch game without EAC**. The mods contain code, so
   Easy Anti-Cheat must be off (you can only join servers that also have EAC off).
5. On the main menu choose **Play Game**, stay on the **New Game** tab, set the **Preset** box to
   **Nomad** and press **Start** (see
   [Recommended new-game settings](#recommended-new-game-settings)).

### What the installer does

Both ways run the same installer (`install.ps1`).

- It finds the game through Steam. If it can't, it explains how to find the game folder (in Steam:
  right-click 7 Days to Die > **Manage > Browse local files**, then copy the folder's address) and
  asks you to paste it. You can also give the folder when you start it: open a Command Prompt in
  the folder that holds the `.bat` file (type `cmd` in the folder's address bar and press Enter)
  and run `Install.bat -GameDir "D:\SteamLibrary\steamapps\common\7 Days To Die"` (or
  `Setup-7DTD-Modpack.bat -GameDir "..."`) with your own game folder, no backslash at the end.
- If the game is running, it asks you to close it and goes on by itself once you have.
- If Windows doesn't let your account write to the game's `Mods` folder, it asks Windows for
  administrator rights (choose **Yes**) and finishes in a second window.
- A good run shows `47 edits applied, 0 not applied` and `Done: 25 mod folders installed.`,
  followed by a summary: what was installed, how to start the game, update and uninstall. Yellow
  lines are explained under [Troubleshooting](#troubleshooting).
- It keeps its downloads in `%TEMP%\7dtd-modpack-cache` (about 275 MB), so a re-run doesn't
  download them again. `Uninstall.bat` leaves them; delete that folder to free the space (the next
  run then downloads again).
- If an author has replaced a file since the pack was tested, it says so and asks
  `Install it anyway? (y/N)`. **N** (the default) skips that mod; `Install.bat -Yes` installs
  without asking.
- It removes mod folders that an earlier version of this pack installed and this one no longer
  has. Mods you added yourself and the game's own `0_TFP_Harmony` folder are left alone.
- It copies the pack's own modlets fresh every time, so changes you make to them inside the game's
  `Mods` folder are lost. Make them in the `mods` folder of your unzipped copy of this repository
  instead (the one-click setup replaces its own copy on every run, so use the ZIP way for this);
  everyone you play with needs the same files.
- One of those modlets, `zzzz_DogSenses`, contains a small DLL (`DogSenses.dll`, no Harmony) that
  the installer copies as it is; it builds nothing. Its source is in
  [`src/DogSenses`](src/DogSenses). To rebuild it after changing the source (this needs the game
  with the pack installed, for K9 Companion's DLL; the C# compiler comes with Windows), run
  `powershell -NoProfile -ExecutionPolicy Bypass -File src\DogSenses\build.ps1` in this folder: it
  writes `mods\zzzz_DogSenses\DogSenses.dll`. Then run the installer again.
- Running it again repairs or updates the pack: see [Updating](#updating).

## Recommended new-game settings

Play at the game's normal difficulty. On the main menu choose **Play Game**, stay on the
**New Game** tab, set the **Preset** box (Group *Difficulty*) to **Nomad** and press **Start**.
Nomad is 100% damage both ways. V3.4 preselects *Adventurer*, which is easier (you deal 150% and
take 75%), so change the box before you press Start. Nothing else needs changing and no settings
code is needed: the mods already add roaming hordes, new zombie types, bandits and storms that
hurt.

### Choosing a difficulty

A difficulty preset only sets how hard your weapons hit, how hard you are hit and how fast zombies
come after a smell (*AI Smell Mode*):

| Preset | Your weapon damage | Damage you take | AI Smell Mode |
| --- | --- | --- | --- |
| Scavenger | 200% | 50% | Walk |
| Adventurer (preselected) | 150% | 75% | Jog |
| **Nomad** (normal) | 100% | 100% | Run |
| Warrior | 85% | 150% | Run |
| Survivalist | 65% | 200% | Sprint |
| Insane | 50% | 250% | Nightmare |

- Start on **Nomad**. The pack already adds a lot of danger: roaming groups (up to 19 roaming
  zombies around you at once), armoured zombie variants, bandits with guns, storms that hurt and a
  dog to protect.
- After the first blood moon (day 7), if it feels easy, raise only **Player Damage In** to 150%:
  Warrior-level hits while your own weapons stay at full strength. The optional *Hard* code below
  does this plus the pack's extras.
- Avoid Survivalist and Insane with this pack. They also cut your own weapon damage to 65% and
  50%, which turns the armoured zombies into slow damage sponges: a grind, not tension.
- How to change it in a game you already started:
  [Changing a game you already started](#changing-a-game-you-already-started).

### Optional: the pack's extras

You don't need these. A code sets the options listed with it and puts every other option back to
its default, so paste first and change anything else afterwards. Copy a code, press **Sandbox
Options** on the New Game tab, press **Paste Code** (it pastes what you copied), then press
**Back** and **Start**. After the paste the Group and Preset boxes say *Unsaved*; that is normal
(**Save** would only ask you to name a new preset).

- **Pack extras at normal damage:** `ABACBJCBXCCBACXFDAGDDI`
- **Hard:** `AARJBACBJCBXCCBACXFDAGDDI` (the same, plus Player Damage In 150%)

| Option | Default | Pack extras | Hard | What it changes |
| --- | --- | --- | --- | --- |
| Player Damage In | 100% | 100% | 150% | How hard enemies hit you; your own damage stays 100% |
| Death Penalty | XP Only | Injured | Injured | Cuts, concussion, dysentery and infection stay with you through death, and food and water restart at 50% |
| Zombie Night Speed | Sprint | Run | Run | Ordinary zombies run at night instead of sprinting (ferals and special zombies are not affected) |
| Blood Moon Range | 0 days | 2 days | 2 days | A blood moon every 7-9 days instead of exactly every 7 |
| Mark Air Drops | Yes | No | No | Air drops are not marked on your map and compass |
| Loot Respawn Days | 7 | 20 | 20 | Looted containers in areas you stay away from refill after 20 days instead of 7 |
| Loot Abundance | 100% | 85% | 85% | A little less loot |
| Medical Abundance | 100% | 125% | 125% | Medicine stays about as common as normal (85% x 125%), because you also patch up your dog |

Don't raise *Enemy Damage Dealt* for a harder game: it multiplies every non-player attacker, so
your dog's bite and your hire's gun would hit harder too.

### Changing a game you already started

Settings can only be changed from the main menu (the settings window inside the game only shows
them): **Play Game** > **Continue Game** tab > select the save > **Sandbox Options**. Change an
option or press **Paste Code**, then press **Back** and **Start**. A save started on Adventurer
becomes Nomad when you set **Ranged Damage**, **Melee Damage** and **Player Damage In** to 100% and
**AI Smell Mode** to *Run*. Pasting the *Pack extras* code does the same (the *Hard* code too, except
that it sets Player Damage In to 150%), because a paste puts every option the code doesn't set back
to its default.

### Tuning by hand

- Want it harsher? Change one thing at a time in Sandbox Options: **Player Damage In** 150% (or
  the Hard code), **Zombie Night Speed** back to *Sprint* if you used a code, **Infection Chance**
  125% (vitamins and chicken wings then stop only about 3 in 4 infections), **Hunger Multiplier**
  and **Thirst Multiplier** 125%, or **Daylight Length** 16 (longer nights; every blood moon then
  lasts 8 hours instead of 6).
- Leave **Zombie Feral Sense** at *Disabled* (the default): set to *Night*, it lets zombies see you
  2.5 times farther and hear you 2.5 times louder at night.
- Leave **Entity Damage In** at 100% (lower makes zombies spongy), and **Enemy Spawning** and
  **Day/Night Animal Density** at their defaults (higher animal density also multiplies bandits and
  stray dogs).
- Max Zombies is not a New Game option in V3.4; WalkerSim 2 uses at most 30% of the game's 64.

### Old-school options (optional)

For more of the early-days feel, change any of these in **Sandbox Options** (New Game tab, or the
Continue Game tab for a save). If you also paste a settings code, paste it first: a code puts every
option it doesn't list back to its default.

- **Intro Quest** *No* and **Intro Challenges** *No*: no opening quest to buried supplies and no
  step-by-step challenges, so you're on your own from the first minute. They only matter for a new
  character; your dog still comes.
- **Show Location Info** *Name Only*: places show their name but not their skulls, so you only learn
  how dangerous a building is once you're inside.
- **Blood Moon Range** *0 days* (the default; the pack's codes set 2): the horde comes on exactly
  every 7th night, so you count down the week as in the early game. With 2 it comes every 7-9 days:
  more surprise and no countdown, though your dog still gets restless the evening before and so
  gives the day away.
- For bunker bases: **Zombie Digging** *No* stops zombies digging down to you, but it makes blood
  moons much easier.

In **Options > Audio** (each player): **Daily Time Allotted** *20%* (the default is 45%) means less
music and longer silences, so you hear the footsteps, doors and groans.

## Video settings (each player sets these)

The game saves video settings per Windows user, so the pack can't set them for you. Open
**Options > Video**:

1. **Quality** tab: set **Quality Preset** to **High** first. Choosing a preset later changes
   almost every other video setting again.
2. **Display** tab: **Upscaler Mode** *DLSS* on an NVIDIA RTX card (*FSR 3* on any other card) and
   **Upscaler Preset** *Quality*. If a town at night runs below about 55 fps, use *Balanced*; if it
   is still too slow, *Performance*.
3. Press **Apply**.

Also worth setting (press **Apply** again afterwards):

- **Motion Blur** *Off* (Quality tab).
- **Brightness** 50% (Display tab). The pack makes nights darker on purpose (see
  [`zzzz_OldSchool`](mods/zzzz_OldSchool/README.txt)) and 50% is the look it was made for. If nights
  are too dark on your screen, use 55-65%: nights and interiors get lighter, and the whole picture a
  bit lighter too. Don't go below 50%: darker settings don't make the game harder; below 49% clouds
  can hide the moon, which actually makes you harder for zombies to see. Never use 0%.
- With FSR 3: **AA Sharpening** 0.3 (Quality tab).
- **Resolution** at your screen's native resolution, **Fullscreen** *On* (*Exclusive* if the
  picture tears) and **VSync** *On* for a normal 60 Hz screen (Display tab).
- Keep everything else, Texture Quality included, as the High preset sets it. After your first
  hour, open `Mods\ByteblazarsNoBlurryTextures\LastSessionStats.log` in the game folder: if it
  reports a VRAM deficit, set **Texture Quality** (Quality tab) one step lower.
- View Distance and Occlusion only change after you go back to the main menu.

On a laptop, plug in the charger and set Windows power mode to Best performance.

## Playing together

- **Everyone** (host and friends) installs the same pack version (shown at the top of this page).
  Mismatched mods cause disconnects or errors. The one-click setup says which release it installed;
  to match a friend who installed an earlier release, run it from a Command Prompt with that
  release's name, for example `Setup-7DTD-Modpack.bat -Tag v1.3.0`.
- The host launches without EAC, chooses **Play Game**, sets the **Preset** box on the **New Game**
  tab to **Nomad** (and pastes a code from
  [Recommended new-game settings](#recommended-new-game-settings) for the extras), then on the
  **Server** tab sets *Server Enabled* to *Online* and *Server Visibility* to *Friends Only*, and
  presses **Start**. The host's settings apply to everyone.
- Friends launch without EAC and choose **Play Game** > **Join a Game** (the host appears under
  friends) or **Connect to IP...**.
- Every player should get their own starter dog the first time they join that world. This is not
  yet tested with a second player: if a friend gets no dog, the host presses F1 and runs
  `k9 spawn <playerId>` (`listplayers` shows the ids). Only the host can use the `k9` console
  commands.
- Night Moments: players within about 60 m of each other share one moment. To switch them off for
  one player, the host presses F1 and runs `cvar set nmOff 1` (for a friend:
  `cvar set nmOff 1 -p <playerId>`, read from the game's code and not yet tried with a second
  player); the game allows the `cvar` command only to the host and admins. Dog's Senses runs on the
  host; everyone near a dog hears it.
- Hosting from the game, as above, is the tested setup (so far with one player). A dedicated
  server has only been checked to start with all the mods.
- Players who stay together share one roaming-zombie cap (WalkerSim 2 splits it between players).
  To keep the solo density, the host sets `<MaxSpawnedZombies>` in `Mods\WalkerSim2\WalkerSim.xml`
  to about 30% per player (60% for two, at most 75%), then presses F1 and runs `walkersim restart`.
  Each run of the installer puts it back to 30%.
- For a 24/7 dedicated server on Windows, open a Command Prompt where the `.bat` file is and install
  into the server folder (the one with `7DaysToDieServer.exe`) with
  `Setup-7DTD-Modpack.bat -GameDir "<server folder>"` or `Install.bat -GameDir "<server folder>"`
  (`-ModsDir "<server folder>\Mods"` works too), and set `EACEnabled` to `false` in its
  `serverconfig.xml`. A dedicated server has no Preset box: it takes its settings
  from `SandboxCode` in `serverconfig.xml`, which starts as an Adventurer code (players deal 150%,
  also to blocks and terrain, and take 75%). Replace it with one of the codes above, or, for plain
  Nomad, with the code the game gives you: choose Nomad on the New Game tab, open **Sandbox
  Options** and press the **Copy Code** button.

## What's in the pack

| Mod | Version | Author | What it adds, and why it is here | Pack changes |
| --- | --- | --- | --- | --- |
| [WalkerSim 2](https://github.com/ZehMatt/7dtd-WalkerSim2) | 2.0.5 | ZehMatt | Persistent roaming hordes that follow roads and react to gunfire, so no area stays safe between blood moons | Groups of 12 (was 24), at most 30% of the zombie cap (19 roamers around a solo player), a quarter of the population on day one |
| [Atmospheric Weather](https://7daystodiemods.com/mods/atmospheric-weather) | 6.2.0 | scamer2000 | Storms, fog, snow, lightning and weather audio: weather you plan around, and a moodier world | Horde fog (a hidden, uncapped zombie spawner) off; quakes and tornadoes don't destroy blocks; no wind camera roll; calmer wasteland storm; storms deadly outside again but about 4 hours long, with a countdown; believable desert, wasteland and burnt-forest heat; heat stroke and frostbite shown with their cures |
| [No Blurry Textures](https://7daystodiemods.com/mods/no-blurry-textures) | 1.2.0.1 | Byteblazar | Fixes textures that stay blurry; no gameplay change | none |
| [SCore](https://github.com/SphereII/SphereII.Mods) | 3.4.34.641 | SphereII | Framework needed by NPCCore | none |
| [NPCCore](https://7daystodiemods.com/mods/npccore) | 3.4.06 | Xyth and the NPCMod team | Hireable survivors and hostile bandits: the only human enemies, and a weak helper you must look after | Weak, defensive hires (see below), one follower at a time, no work while you are away; bandits rare and daytime only, hitting you for 50% of their weapon's damage; no enemy-mark key |
| [K9 Companion](https://7daystodiemods.com/mods/k9-companion) | 0.10.12.0 (test build 9) | K9 Companion Project | German Shepherd companion with orders, training and gear: your starter dog, company that needs care rather than a bodyguard | Bite 10 (was 18), weaker bleeds, sight 6 m; zombies hit it at full strength; medical items heal it about twice their value (was four times); dog bed crafted in the backpack; strays very rare and only in the pine forest |
| [Zae's Epic Drones](https://7daystodiemods.com/mods/zaes-epic-drones) | 1.5.0 | Zae | Four armed robot drones: late-game helpers on vanilla's Robotics ladder, capped so they stay weak | Vanilla hull; armed drones craft at quality 1 only, utility drones at most quality 2; the Medic drone treats you at most once every 30 s; unlock at Robotics 51 and 76 like vanilla's turret and drone |
| [Chaotic's Beastmaster](https://7daystodiemods.com/mods/chaotic-beast-master) | 1.3.0 | Chaotic | Bait to distract dangerous animals so you can get away, and pasture animals for food | Taming of combat pets switched off, so no animal army |
| [AGF HUD Plus, Weekday, Tiny Buffs Pop-Up, Map Plus, Auto Run](https://auroragigglefairy.github.io/) | 6.6.2 / 3.1.4 / 2.0.1 / 1.1.3 / 2.2.1 | AuroraGiggleFairy | A cleaner, readable HUD with the weekday, smaller pop-ups, POI names on the map and auto-run | HUD Plus inventory grid updated for the V3.4 search bar |
| Kitsune [Foxacary](https://github.com/Kitsune-Den/KitsuneFoxacary), [Kitchen](https://github.com/Kitsune-Den/KitsuneKitchen7D), [Spikes Extended](https://github.com/Kitsune-Den/KitsuneSpikesExtended) | 1.2.3 / 1.5.1 / 1.0.0 | AdaInTheLab (Kitsune Den) | Craftable medical items, recipes and spike traps: more cooking, medicine and trap choices | Food health regeneration cut to medical-item scale; Feast buff 15 minutes (was 45); honey tea cures 5% infection (was 15%); food armour +1-2 points (was +10-15% of your armour); Kitsune dishes smell like the game's own when you eat them (they had no smell) |
| [`zz_VariantThreats`](mods/zz_VariantThreats/README.txt) (this pack) | 1.1.1 | this pack | 7 zombie variants built from vanilla zombies | |
| [`zzzz_CompanionBalance`](mods/zzzz_CompanionBalance/README.txt) (this pack) | 1.5.0 | this pack | Keeps every companion weak and healable; Kitsune dishes smell like vanilla food | |
| [`zzzz_DogSenses`](mods/zzzz_DogSenses/README.txt) (this pack) | 1.0.0 | this pack | Your dog growls at what you can't see yet, whines when hurt and gets restless before a blood moon: information, not firepower | |
| [`zzzz_NightMoments`](mods/zzzz_NightMoments/README.txt) (this pack) | 1.0.0 | this pack | Some nights one real thing happens: a zombie trails you on the road, one walks into the building you loot, or a crate comes down with a few zombies drawn to it | |
| [`zzzz_OldSchool`](mods/zzzz_OldSchool/README.txt) (this pack) | 1.0.0 | this pack | Darker nights like the early game: the moon's phase matters and a light is a choice | |
| [`zzzz_RareHumans`](mods/zzzz_RareHumans/README.txt) (this pack) | 1.1.0 | this pack | Bandits as a rare daytime event with good loot; rare survivors; rabbits and chickens at vanilla rates | |
| [`zzzz_StarterCompanion`](mods/zzzz_StarterCompanion/README.txt) (this pack) | 1.1.1 | this pack | Start with a stray dog, dog food, a collar and bandages | |
| [`zzzz_ThreatPriority`](mods/zzzz_ThreatPriority/README.txt) (this pack) | 1.3.0 | this pack | Zombies hunt you first; companions only within a fixed 4 m or when they attack; hostile animals don't hunt zombies; dire wolves as alert as in vanilla | |
| [`zzzz_WeatherTweaks`](mods/zzzz_WeatherTweaks/README.txt) (this pack) | 1.2.0 | this pack | Turns off horde fog and the wasteland storm's sway and phantom footsteps; vanilla storm danger with a countdown; believable heat; readable heat stroke and frostbite | |

Each of the pack's own modlets has a `README.txt` with every number it changes, from what to what
and why, and a changelog.

Exact download sources and checksums: [`manifest.json`](manifest.json). The installer also edits a
few lines in other mods' own settings files (every line is in [`patches.json`](patches.json)):

- NPCCore and Chaotic's Beastmaster: weaker hires and no taming, explained in
  [`zzzz_CompanionBalance/README.txt`](mods/zzzz_CompanionBalance/README.txt), Part 2.
- Atmospheric Weather: no wind camera roll, and earthquakes and tornadoes don't destroy blocks, so
  they can't wreck your base (see
  [`zzzz_WeatherTweaks/README.txt`](mods/zzzz_WeatherTweaks/README.txt)).
- WalkerSim 2: roaming groups of 12 instead of 24; at most 30% of the game's 64-zombie limit may be
  roamers (WalkerSim's default is 75%), so about 19 roam near a solo player; the roaming population
  starts at 25% of its full size on day one (default 10%) and reaches full size on day 8. When a
  blood moon starts, every roamer near you joins the horde, so the lower cap keeps that first rush
  from becoming a flood.
- HUD Plus: two lines of its item grid copied from the vanilla V3.4 grid, so the V3.4 inventory
  search box also filters HUD Plus's grid and its item icons display as in vanilla.

## Your dog

About 10 seconds after a new character spawns, a stray German Shepherd appears and the chat
tells you what to do. Adopt it soon.

Once it is yours it also warns you: it turns toward a zombie, a dangerous animal or a bandit you
haven't seen yet and growls once, whines a few times when it is badly hurt, and gets restless before
a blood moon. That is information, not extra fighting; it misses things and stays quiet in a fight.
See [`zzzz_DogSenses/README.txt`](mods/zzzz_DogSenses/README.txt).

- **Adopt:** hold **E** on the dog > *Offer food* > put a can of dog food in > close > *Feed*.
  Three times, 10 seconds apart, then *Adopt*. Hold the collar and right-click the dog.
- **Heal or revive (once adopted):** hold a bandage, first aid bandage or first aid kit and
  right-click your dog. First aid items heal it about twice what they say (first aid bandage about
  64 HP, kit about 360); a cloth bandage, which only stops your own bleeding, gives it about 24. A
  stray can't be bandaged and zombies may knock it down, so adopt it early and don't hit it.
- **Its bed:** it only heals on its own while resting at its own bed (about 1 HP every 5 s with no
  threat near). Craft a Dog Bed in your backpack (20 cloth, 10 leather) and place it at home. Bring
  the dog close to the clear side of the bed, hold **E** on the dog and choose *Home & Care* >
  *Assign nearby bed*. Use *Set home here* at your base too, so *Return home* sends it back there.
- **Orders:** its wheel has *Follow me*, *Stay*, *Guard me*, *Guard here*, *Return home*,
  *Track & hunt*, *Search & Store* and **Go passive** / *Enable combat* (passive: it follows you and
  never fights). A fighting dog pulls the zombies it bites onto itself, so go passive when you want
  to sneak. *Track & hunt* sends it 50-100 m away to kill and butcher game; *Search & Store* sends
  it 25-75 m away to empty containers it can see, unopened ones included, and it does not wake
  sleepers. House rule: use both only around your base or on cleared ground.
- It arrives hurt at 100 of 200-230 HP and bites for 10; training slowly raises it toward 750 HP
  and a bite of 20. It only starts fights within about 6 m (it always defends you within 4.5 m; on
  *Guard here* it engages zombies within 12 m of its post, up to 35 m with Guarding training, and
  animals within 12 m, without needing to see them), and a zombie it fights stays on it while it is
  within 10 m. Zombies, wolves, bears, zombie dogs and bandits hit it at full strength; its vests
  (15/25/35%) and Guarding training soften only zombie hits, and it sometimes dodges a blow. It
  never dies: at 0 HP it is downed until you revive it, which only works once it is yours. If it is
  knocked down before you adopt it and won't take food, the host can press F1 and run `k9 spawn`.
- Other stray dogs are very rare: they only appear in the pine forest, in about one of every 300
  new areas you cross (each area rolls once every three weeks). Keep one dog: K9 lets you adopt
  more and rewards a second with Pack training, but this pack is balanced for one.

Hired humans are rare and cost Dukes plus a weekly wage. They have 150 HP (about 177 at level 10)
and deal 60% of their weapon's damage. They don't regenerate on their own: only your Charismatic
Nature perk heals them slowly (about 1 HP per 33 s). Otherwise they heal themselves with medical
items they carry: give them First Aid Bandages or First Aid Kits as gifts (tap **E** on them >
*Pay / Gift...* > *Give a gift...*; plain bandages are refused). Keep them on the *Defensive* or
*Hold fire* stance. The pack allows one hired follower at a time (your dog doesn't count); other
hires can stay, guard or work, but they pause while you are away. After a revive a hire has 10 HP
and 20 s of invulnerability, and a second down within 10 minutes kills her: revive her when the
fight is over, or tap the whistle key (' next to ;) right after reviving her so she breaks off and
comes to you. Her gun is as loud as yours: a rifle shot pulls roaming zombies from up to 175 m and
draws screamers, so hire a bow or crossbow survivor if you want to stay quiet. Recommended: at most
one drone as well.

## Out in the open

- Roaming groups (WalkerSim 2) take their members from the biome's spawn list. In the snow,
  desert and wasteland, and in towns everywhere, a group can bring wolves, mountain lions, bears,
  zombie dogs or dire wolves along.
- Noise carries: a rifle shot pulls roaming zombies from up to 175 m, a pistol from about 40 m;
  bows and the silenced pistol stay quiet. A hired survivor's gun is as loud as yours.
- Storms in the burnt forest, desert, snow and wasteland can kill: a blinking storm icon counts
  down your time outside, then you lose 2 health a second (4 in the wasteland). In a storm the
  roaming zombies there move at your blood-moon speed, even by day, and hear you twice as well.
  Get under any roof.
- When a blood moon starts, every roaming zombie still near you (up to about 100 m) joins the
  horde, on top of the blood moon's own zombies, and keeps coming even if you die that night.
  Build away from towns and roads and clear your surroundings before dusk.
- Nights are darker than in the plain game, most of all when the moon is thin (nights 4, 11, 18...):
  a light shows you the way and shows the zombies where you are.
- Some nights something real happens, at most one a night and never two nights in a row: a zombie
  trails you on a road, one walks into the building you are looting (a door it reaches opens, even a
  locked one, and the building's lamps may go out for half a minute), or a supply crate comes down
  in the dark with a few zombies drawn to it. Never in a land claim. See
  [`zzzz_NightMoments/README.txt`](mods/zzzz_NightMoments/README.txt).

## Keeping your game healthy

- Back up `%AppData%\7DaysToDie\Saves` before changing or updating anything, and never update a
  mod in the middle of a playthrough. K9 refuses dog data from a different save format, and
  WalkerSim keeps its own `walkersim.bin`.
- After editing `Mods\WalkerSim2\WalkerSim.xml` for a game in progress, press F1 and run
  `walkersim restart` once. Otherwise the old settings stay in the save.
- No dog within a minute of starting a new character (for example after quitting in the first
  10 seconds)? Press F1 and run `k9 spawn` (host only). Don't use `k9 spawnmax`, which makes a
  fully trained dog.
- Don't use *Reset to Defaults* in Atmospheric Weather's F10 menu, because it undoes the pack's
  weather settings. If you did, run the installer again (`Setup-7DTD-Modpack.bat` or `Install.bat`):
  it puts them back.
- To repair a single mod, delete its folder in `Mods` and run the installer again: it reinstalls a
  mod folder only when it is missing or its download changed.

## Updating

1. Back up `%AppData%\7DaysToDie\Saves`, and don't update in the middle of a playthrough unless
   something is broken.
2. Close the game and run **`Setup-7DTD-Modpack.bat`** again: it gets the newest release into
   `%LOCALAPPDATA%\7dtd-modpack` and runs its installer. With the ZIP instead, download the new
   version (**Source code (zip)** on the
   [latest release](https://github.com/jddunn/7dtd-modpack/releases/latest)), unzip it into a new,
   empty folder, not over the old one (files the pack removed would stay behind and be installed
   again), and run **`Install.bat`** from the new folder.
3. The installer keeps each mod whose download has not changed (including files some mods save in
   their own folder, such as NPCCore's hire roster), replaces the mods whose download changed, puts
   back the author's version of the 6 settings files the pack edits (listed in
   [`patches.json`](patches.json)) before editing them again, and copies the pack's own modlets
   fresh. This also resets anything you changed in Atmospheric Weather's F10 menu.
4. If you go on with a saved game and the update changed WalkerSim's settings (see
   [CHANGELOG.md](CHANGELOG.md)), press F1 in the game and run `walkersim restart` once.
5. Everyone who plays together updates to the same version.

## Uninstalling

Close the game and double-click **`Uninstall.bat`**. After the one-click setup it is in
`%LOCALAPPDATA%\7dtd-modpack\<release>` (paste that into File Explorer's address bar; the
installer's summary shows the exact folder); after the ZIP install it is in the pack folder. It
deletes only the mod folders the installer put in `Mods`: the game's own `0_TFP_Harmony` folder and
mods you added yourself stay. Saves made with the mods may not load cleanly without them, so keep a
backup. The downloads stay in `%TEMP%\7dtd-modpack-cache` (about 275 MB); delete that folder to
free the space, and `%LOCALAPPDATA%\7dtd-modpack` too if you used the one-click setup. To let Steam
update the game again, switch **Game Versions & Betas** back to the normal (public) version.

## Troubleshooting

"The installer" below means `Setup-7DTD-Modpack.bat` or `Install.bat`, whichever you used.

- **Setup says "Could not reach GitHub" or "Could not download the pack from GitHub":** check
  your internet connection and run the file again.
- **Setup says "No release of the pack has been published yet":** use the ZIP way
  ([Alternative](#alternative-download-the-zip-and-run-installbat)) for now.
- **Setup says "GitHub allows 60 release checks an hour":** many checks came from your internet
  connection (shared networks do this). Run the file again after the time it shows, or use the ZIP
  way.
- **"Could not find 7 Days to Die":** paste the game folder when the installer asks for it (in
  Steam: right-click 7 Days to Die > **Manage > Browse local files**, then copy the address bar),
  or start the installer with `-GameDir "<your game folder>"` as described in
  [What the installer does](#what-the-installer-does). `Uninstall.bat` takes the same option.
- **"7 Days to Die is running":** close the game (**Quit** on the main menu). The installer
  goes on by itself; if it gave up after 10 minutes, run it again.
- **"Windows does not let this account write to ...":** choose **Yes** when Windows asks for
  administrator rights, or right-click the `.bat` file and choose **Run as administrator**.
- **"WARNING: your game build is ...":** the game is not on the build the pack was tested with.
  Switch the branch (Steam: **7 Days to Die > Properties > Game Versions & Betas** > **`v3.4.0`**),
  let Steam download it, and run the installer again.
- **"download attempt 1 failed" or "Could not download ...":** check your internet connection and
  run the installer again; files it has already downloaded are reused. If one keeps failing, its
  author may have moved or replaced the file: look on this page for a newer version of the pack.
- **"this download differs from the file the pack was tested with":** the author has replaced the
  file. **N** skips that mod (the parts of the pack that need it then do nothing); **y** installs
  the new file, which the pack has not been tested with. Look on this page for a newer version of
  the pack.
- **Yellow "could not apply" or "missing file" lines:** one of the pack's edits did not find its
  line, usually because a mod was skipped or has changed. The game still starts, but that mod is
  not set up as this page describes. Run the installer again; if the lines stay, look on this page
  for a newer version of the pack.
- **Disconnects or errors in co-op:** everyone must install the same pack version; run the
  installer again to repair.
- **Reporting a problem:** open an issue on this repository's GitHub page, say what happened and
  paste the installer's output (you can replace your Windows user name in the paths with `...`).

## Changes

Every version's changes, newest first: [CHANGELOG.md](CHANGELOG.md). Each of the pack's own
modlets also lists its changes at the end of its `README.txt`.

## Credits and licence

Every third-party mod belongs to its author and keeps its own licence or terms; please support the
authors on their pages (links in [What's in the pack](#whats-in-the-pack)). This repository holds
none of their files: the installer downloads them from those pages. The pack's own files (the
modlets in `mods/` and their source in `src/`, the installer scripts, `manifest.json`,
`patches.json` and the docs) are released under the [MIT licence](LICENSE).
