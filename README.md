# 7 Days to Die V3.4 Mod Pack

A vanilla-spirit pack for **7 Days to Die V3.4.0 (b10)** on Windows (Steam). It adds:

- roaming hordes;
- rare, dangerous bandits;
- seven new zombie variants;
- a weak starter dog that needs care and warns you of what you can't see yet;
- harsher weather and darker nights;
- rare night scares that always have a real cause;
- a cleaner HUD.

Companions stay weak, so you still lead the fight. It is the vanilla game with more tension, not an overhaul.

Pack version **1.4.0**. [What changed](CHANGELOG.md)

This repository holds none of the other authors' mods. The installer:

- downloads each mod from its author's page;
- checks that each file is the exact one the pack was tested with;
- applies the pack's balance edits;
- adds the pack's own modlets from [`mods/`](mods).

**Tested:**

- the installer, fresh and over older installs;
- single-player with an earlier build;
- a dedicated server, which starts with all the mods.

**Not yet played:** the 1.3.0 balance and the 1.4.0 additions. They were checked against the game files only. Co-op is untested.

## Install

You need:

- Windows 10 or 11;
- 7 Days to Die on Steam;
- about 275 MB of downloads and 1 GB of disk space.

1. Download **[Setup-7DTD-Modpack.bat](https://github.com/jddunn/7dtd-modpack/releases/latest/download/Setup-7DTD-Modpack.bat)** (choose **Keep** if the browser asks).
2. Close the game and double-click the file.
   - If Windows warns you, choose **Run**, or **More info > Run anyway**. The script is not code-signed.
   - It finds your game, downloads the mods and installs 25 folders into the game's `Mods` folder. This takes 2–10 minutes.
   - A good run ends with `47 edits applied, 0 not applied`.
3. In Steam, press **Play** and choose **Launch game without EAC**. The mods contain code, so anti-cheat must be off.
4. Choose **Play Game**, set the **Preset** box to **Nomad** and press **Start**.

**Recommended:** in Steam, open **Properties > Game Versions & Betas** and pick **`v3.4.0`**, so a game update can't break the mods.

**Other ways to install:**

- **ZIP:** download **Source code (zip)** from the [latest release](https://github.com/jddunn/7dtd-modpack/releases/latest), unzip it into a new folder and run **`Install.bat`**. It runs the same installer.
- **Game not found:** if the installer can't find your game, it asks you to paste the game folder. In Steam, right-click the game > **Manage > Browse local files**. You can also run `Setup-7DTD-Modpack.bat -GameDir "D:\...\7 Days To Die"` from a Command Prompt.
- **Mods you added yourself** and the game's `0_TFP_Harmony` folder are never touched.
- **The pack's own modlets** are copied fresh on every run. To change them, edit the `mods` folder of a ZIP copy instead.

## Settings

**Play on Nomad**: 100% damage both ways. V3.4 preselects the easier *Adventurer*, where you deal 150% and take 75%, so change it before you press Start.

Nothing else is needed. The pack already adds:

- up to 19 roaming zombies around you;
- armoured variants;
- bandits with guns;
- storms that hurt;
- a dog to protect.

**Want it harder?** After the first blood moon, raise only **Player Damage In** to 150% in Sandbox Options.

**Avoid Survivalist and Insane.** They also cut your own damage to 65% or 50%, which turns the armoured zombies into damage sponges.

**Optional extras.** Copy a code. On the New Game tab press **Sandbox Options > Paste Code**, then **Back > Start**.

- A code resets every option it doesn't set, so paste first and change other options afterwards.
- The *Unsaved* label the Preset box shows afterwards is normal.

| Code | What it sets |
| --- | --- |
| `ABACBJCBXCCBACXFDAGDDI` (extras) | See the list below. |
| `AARJBACBJCBXCCBACXFDAGDDI` (Hard) | The same, plus Player Damage In 150%. |

Both codes set:

- **Injured** death penalty: your injuries stay after death, and food and water restart at 50%.
- Zombies **run** at night instead of sprinting.
- A blood moon every **7–9 days**.
- **Unmarked** air drops.
- Loot respawns after **20 days**.
- Loot at **85%** and medical loot at **125%**.

**A game you already started:** from the main menu, choose **Play Game > Continue Game**, select the save, then **Sandbox Options**. In-game the settings window is view-only. To turn an Adventurer save into Nomad, set:

- Ranged Damage, Melee Damage and Player Damage In to 100%;
- AI Smell Mode to *Run*.

**Old-school feel (optional):**

- **Intro Quest** and **Intro Challenges**: *No*.
- **Show Location Info**: *Name Only*.
- **Blood Moon Range**: *0* (a horde exactly every 7th night).
- **Options > Audio > Daily Time Allotted**: 20% (less music).

**Leave these at their defaults:**

- **Zombie Feral Sense**.
- **Entity Damage In**: lower makes zombies spongy.
- **Enemy Damage Dealt**: it also boosts your dog and hires.
- **Animal density**: it also multiplies bandits.

**Video** (each player, **Options > Video**):

1. Set **Quality Preset** to **High** first.
2. Set **Upscaler Mode** to *DLSS* on NVIDIA RTX cards, *FSR 3* on any other card.
3. Set **Upscaler Preset** to *Quality*.
4. Set **Motion Blur** *Off*.
5. Set **Brightness** to 50%. Nights are dark on purpose; use 55–65% if they're too dark on your screen, and never go below 50%.

## What's in the pack

| Mod | Version | What it adds | Pack changes |
| --- | --- | --- | --- |
| [WalkerSim 2](https://github.com/ZehMatt/7dtd-WalkerSim2) (ZehMatt) | 2.0.5 | Roaming hordes that follow roads and hear gunfire | Groups of 12; at most 30% of the zombie cap (19 near a solo player) |
| [Atmospheric Weather](https://7daystodiemods.com/mods/atmospheric-weather) (scamer2000) | 6.2.0 | Storms, fog, snow, weather audio | No horde fog; storms don't destroy blocks; deadly storms last about 4 h, with a countdown |
| [No Blurry Textures](https://7daystodiemods.com/mods/no-blurry-textures) (Byteblazar) | 1.2.0.1 | Texture fix | none |
| [SCore](https://github.com/SphereII/SphereII.Mods) (SphereII) | 3.4.34.641 | Framework for NPCCore | none |
| [NPCCore](https://7daystodiemods.com/mods/npccore) (Xyth and the NPCMod team) | 3.4.06 | Hireable survivors, hostile bandits | Weak hires, one follower at a time; rare daytime bandits that deal 50% damage |
| [K9 Companion](https://7daystodiemods.com/mods/k9-companion) (K9 Companion Project) | 0.10.12.0 (test build 9) | Dog companion with orders and training | Bite 10; zombies hit it at full strength; healing 2x item value; strays very rare |
| [Zae's Epic Drones](https://7daystodiemods.com/mods/zaes-epic-drones) (Zae) | 1.5.0 | Late-game robot drones | Low quality caps; unlocked at Robotics 51 and 76 |
| [Chaotic's Beastmaster](https://7daystodiemods.com/mods/chaotic-beast-master) (Chaotic) | 1.3.0 | Animal bait, pasture animals | No taming of combat pets |
| [AGF HUD Plus and friends](https://auroragigglefairy.github.io/) (AuroraGiggleFairy) | 6.6.2 / 3.1.4 / 2.0.1 / 1.1.3 / 2.2.1 | Cleaner HUD, weekday, small pop-ups, map POI names, auto-run | Inventory grid fixed for V3.4 search |
| Kitsune [Foxacary](https://github.com/Kitsune-Den/KitsuneFoxacary), [Kitchen](https://github.com/Kitsune-Den/KitsuneKitchen7D), [Spikes Extended](https://github.com/Kitsune-Den/KitsuneSpikesExtended) (AdaInTheLab) | 1.2.3 / 1.5.1 / 1.0.0 | Medicine, recipes, spike traps | Food healing and buffs cut to vanilla scale; dishes have the vanilla eating smell |

The pack's own modlets are in [`mods/`](mods). Each `README.txt` lists every number it changes, from what to what, and why.

| Modlet | What it does |
| --- | --- |
| [`zz_VariantThreats`](mods/zz_VariantThreats/README.txt) | 7 zombie variants built from vanilla zombies |
| [`zzzz_CompanionBalance`](mods/zzzz_CompanionBalance/README.txt) | Keeps every companion weak and healable; details on hires |
| [`zzzz_DogSenses`](mods/zzzz_DogSenses/README.txt) | The dog growls at unseen threats, whines when hurt and gets restless before a blood moon. Small DLL; source in [`src/DogSenses`](src/DogSenses) |
| [`zzzz_NightMoments`](mods/zzzz_NightMoments/README.txt) | Some nights, one real thing happens: a zombie trails you, one walks into the building you're looting, or a crate falls with zombies drawn to it |
| [`zzzz_OldSchool`](mods/zzzz_OldSchool/README.txt) | Darker nights; the moon's phase matters |
| [`zzzz_RareHumans`](mods/zzzz_RareHumans/README.txt) | Rare daytime bandits with good loot; rare survivors |
| [`zzzz_StarterCompanion`](mods/zzzz_StarterCompanion/README.txt) | A stray dog plus starter supplies; how to adopt, heal and command it |
| [`zzzz_ThreatPriority`](mods/zzzz_ThreatPriority/README.txt) | Zombies hunt you first, not your companions |
| [`zzzz_WeatherTweaks`](mods/zzzz_WeatherTweaks/README.txt) | Horde fog off, honest storms, believable heat |

Download sources and checksums are in [`manifest.json`](manifest.json). The installer's edits to other mods' files are in [`patches.json`](patches.json).

## Playing the pack

**Your dog.** A stray German Shepherd finds you about 10 s after a new character spawns; the chat explains how to adopt it.

- **Adopt it early:** feed it dog food three times, then put the collar on.
- **Heal it** with first aid items: hold one and right-click the dog.
- **Give it a bed** (crafted in your backpack). It only regenerates while resting there.
- **It never dies:** at 0 HP it is downed until you revive it.
- **Passive mode** keeps it from fighting, which is useful when sneaking.
- Full guide: [`zzzz_StarterCompanion/README.txt`](mods/zzzz_StarterCompanion/README.txt).

**Hired survivors** are rare and weak. Heal them by gifting First Aid Bandages or Kits, and keep them on *Defensive*. Their guns are as loud as yours. See [`zzzz_CompanionBalance/README.txt`](mods/zzzz_CompanionBalance/README.txt).

**Out in the open:**

- **Noise:** a rifle shot pulls roaming zombies from up to 175 m. Bows and silenced pistols stay quiet.
- **Storms** in the burnt forest, desert, snow and wasteland count down, then hurt. Get under a roof.
- **Blood moons:** every roaming zombie near you joins the horde. Build away from towns and roads.
- **Nights are darker,** most of all under a thin moon. A light shows the zombies where you are.
- **Night moments:** at most one a night, never two in a row, never in your land claim.

**Console fixes** (host, F1):

- No dog within a minute of a new character: `k9 spawn`. Don't use `spawnmax`.
- After editing `WalkerSim.xml` mid-game: `walkersim restart`.
- Don't use *Reset to Defaults* in Atmospheric Weather's F10 menu. If you did, run the installer again.

## Playing together

- **Everyone installs the same release.** To match a friend's older one, run `Setup-7DTD-Modpack.bat -Tag v1.3.0` (with their release number).
- **Hosting:** the host launches without EAC and picks Nomad. On the **Server** tab, set *Server Enabled* to *Online*. The host's settings apply to everyone.
- **Friends** launch without EAC and choose **Join a Game**.
- **Dogs:** each player should get their own dog; this is untested. If a friend gets none, the host runs `k9 spawn <playerId>` (`listplayers` shows the ids).
- **Night moments:** players within about 60 m of each other share one.
- **More roamers:** players near each other share the roaming cap. For solo density, the host raises `<MaxSpawnedZombies>` in `Mods\WalkerSim2\WalkerSim.xml` (60% for two players, at most 75%), then runs `walkersim restart`.
- **Dedicated server (Windows):**
  - Run `Setup-7DTD-Modpack.bat -GameDir "<server folder>"`.
  - In `serverconfig.xml`, set `EACEnabled` to `false`.
  - Replace its `SandboxCode`, which is an Adventurer code. Use a code from [Settings](#settings) or the Nomad code: choose Nomad on the New Game tab, then **Sandbox Options > Copy Code**.

## Updating

1. Back up `%AppData%\7DaysToDie\Saves`. Avoid updating mid-playthrough.
2. Close the game and run `Setup-7DTD-Modpack.bat` again.
   - With the ZIP: unzip the new release into a new, empty folder and run `Install.bat` from there.
3. The installer:
   - keeps unchanged mods;
   - replaces changed ones;
   - re-applies its edits;
   - copies the modlets fresh.
4. If the [CHANGELOG](CHANGELOG.md) says WalkerSim's settings changed, run `walkersim restart` in your save.
5. Everyone who plays together updates.

To repair one mod, delete its folder in `Mods` and run the installer again.

## Uninstalling

Close the game and run **`Uninstall.bat`**. After the one-click setup it is in `%LOCALAPPDATA%\7dtd-modpack\<release>`; the installer's summary shows the exact folder. With the ZIP, it is in the ZIP folder.

- It removes only the pack's mod folders.
- Saves made with the mods may not load cleanly without them.
- To free space, delete `%TEMP%\7dtd-modpack-cache` (about 275 MB) and `%LOCALAPPDATA%\7dtd-modpack`.

## Troubleshooting

"The installer" means `Setup-7DTD-Modpack.bat` or `Install.bat`.

| Message | What to do |
| --- | --- |
| Could not reach / download from GitHub; download attempt failed | Check your connection and run it again. Finished downloads are reused. |
| GitHub allows 60 release checks an hour | Wait the time shown, or use the ZIP. |
| No release of the pack has been published yet | Use the ZIP install. |
| Could not find 7 Days to Die | Paste the game folder when asked, or use `-GameDir "<folder>"`. |
| 7 Days to Die is running | Quit the game. The installer continues by itself. |
| Windows does not let this account write to ... | Choose **Yes** when Windows asks for administrator rights. |
| WARNING: your game build is ... | Switch Steam to the **`v3.4.0`** branch and run it again. |
| This download differs from the file the pack was tested with | The author replaced the file. **N** skips that mod; **y** installs it untested. Check for a newer pack. |
| Yellow "could not apply" / "missing file" lines | Run the installer again. If they stay, check for a newer pack. |
| Disconnects in co-op | Everyone runs the same version. Run the installer again. |

To report a problem, open an issue with the installer's output. You can replace your user name with `...`.

## Credits and licence

Every third-party mod belongs to its author and keeps its own licence. Please support them on their pages, linked above.

The pack's own files are under the [MIT licence](LICENSE):

- the modlets in `mods/`;
- their source in `src/`;
- the installer scripts;
- `manifest.json` and `patches.json`;
- the docs.
