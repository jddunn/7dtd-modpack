# 7 Days to Die V3.4 Mod Pack

A tested, vanilla-spirit mod pack for **7 Days to Die V3.4.0 (b10)**: tenser roaming hordes, rare
dangerous bandits, seven new zombie variants, a weak starter dog that needs looking after,
better weather and a cleaner HUD. Companions are deliberately weak so you still lead the fight.

This repository does **not** contain other authors' mods. `Install.bat` downloads each one from
its author's official page, checks it is the exact file the pack was tested with, and then
applies the pack's balance edits and adds the pack's own modlets (in [`mods/`](mods)).

## Install (every player)

1. In Steam: **7 Days to Die > Properties > Game Versions & Betas** and pick **`v3.4.0`**.
   This keeps Steam from updating the game to a version the mods were not tested on.
2. Download this repository (**Code > Download ZIP**) and unzip it anywhere.
3. Double-click **`Install.bat`**. It finds your game, downloads about 275 MB and installs
   22 mod folders into `7 Days To Die\Mods`. Run it again any time to repair or update.
4. Start the game from Steam and choose **Launch game without EAC**. The mods contain code, so
   Easy Anti-Cheat must be off (you can only join servers that also have EAC off).

If the installer cannot find the game, run it from PowerShell with
`.\install.ps1 -GameDir "D:\SteamLibrary\steamapps\common\7 Days To Die"`.
To remove everything again, double-click **`Uninstall.bat`**.

## Playing together

- **Everyone** (host and friends) must install the pack with the same version of this repo.
  Mismatched mods cause disconnects or errors.
- The host starts the game without EAC, creates a **New Game**, and sets *Server Visibility*
  to *Friends Only* (or *Public*). Friends launch without EAC and use **Join a Game** (the host
  appears under friends) or connect by IP.
- Every player gets their own starter dog the first time they spawn on that world.
- For a 24/7 server, install the same mods into the dedicated server's `Mods` folder with
  `install.ps1 -ModsDir "<server>\Mods"` and set `EACEnabled` to `false` in `serverconfig.xml`.

## What's in the pack

| Mod | Version | Author | What it adds | Pack changes |
| --- | --- | --- | --- | --- |
| [WalkerSim 2](https://github.com/ZehMatt/7dtd-WalkerSim2) | 2.0.5 | ZehMatt | Persistent roaming hordes that follow roads and react to gunfire | Smaller groups (12), 50% of the zombie cap, fuller world on day one |
| [Atmospheric Weather](https://7daystodiemods.com/mods/atmospheric-weather) | 6.2.0 | see mod page | Storms, fog, snow, lightning, weather audio | Quakes and tornadoes no longer destroy blocks |
| [No Blurry Textures](https://7daystodiemods.com/mods/no-blurry-textures) | 1.2.0.1 | Byteblazar | Fixes textures that stay blurry | none |
| [SCore](https://github.com/SphereII/SphereII.Mods) | 3.4.34.641 | SphereII | Framework needed by NPCCore | none |
| [NPCCore](https://7daystodiemods.com/mods/npccore) | 3.4.06 | Xyth and the NPCMod team | Hireable survivors, hostile bandits | Weaker, defensive hires; no regeneration; see below |
| [K9 Companion](https://7daystodiemods.com/mods/k9-companion) | 0.10.12.0 | see mod page | German Shepherd companion with orders, training and gear | 100 HP, 10 damage bite, weaker bleeds |
| [Zae's Epic Drones](https://7daystodiemods.com/mods/zaes-epic-drones) | 1.5.0 | Zae | Four armed robot drones | Vanilla hull, weaker and shorter-range guns |
| [Chaotic's Beastmaster](https://7daystodiemods.com/mods/chaotic-beast-master) | 1.3.0 | Chaotic | Bait to distract animals, pasture animals | Taming of combat pets switched off |
| [AGF HUD Plus, Weekday, BM Counter, Tiny Buffs Pop-Up, Map Plus, Auto Run](https://auroragigglefairy.github.io/) | various | AuroraGiggleFairy | Cleaner HUD, weekday, blood moon countdown, smaller pop-ups, POI names on the map, auto-run | HUD Plus inventory grid updated for the V3.4 search bar |
| [Kitsune Foxacary, Kitchen, Spikes Extended](https://github.com/Kitsune-Den) | 1.2.3 / 1.5.1 / 1.0.0 | Kitsune Den | Craftable medical items, recipes, spike traps | none |
| `zz_VariantThreats` (this pack) | 1.1.0 | this pack | 7 zombie variants built from vanilla zombies | |
| `zzzz_CompanionBalance` (this pack) | 1.1.0 | this pack | Keeps every companion weak and healable | |
| `zzzz_RareHumans` (this pack) | 1.0.0 | this pack | Bandits as a rare daytime event with good loot; rare survivors | |
| `zzzz_StarterCompanion` (this pack) | 1.0.0 | this pack | Start with a stray dog, dog food, a collar and bandages | |
| `zzzz_ThreatPriority` (this pack) | 1.0.0 | this pack | Zombies hunt you first; companions only when close or attacking | |

Exact download sources and checksums: [`manifest.json`](manifest.json). The line-by-line edits
made to the authors' settings files: [`patches.json`](patches.json).

## Your dog

About 10 seconds after a new character spawns, a stray German Shepherd appears and the chat
tells you what to do.

- **Adopt:** hold **E** on the dog > *Offer food* > put a can of dog food in > close > *Feed*.
  Three times, 10 seconds apart, then *Adopt*. Hold the collar and right-click the dog.
- **Heal or revive:** hold a bandage, first aid bandage or first aid kit and right-click the dog.
  It only heals on its own while resting at its bed.
- **Orders:** its wheel has Follow, Stay, Guard me, Guard here, Hunt, Search loot and
  **Go passive** (follows you, never fights).
- It has 100 HP and bites for 10. Training books and gear make it better slowly.

Hired humans (rare, cost Dukes and a weekly wage) have 150 HP, deal 60% damage, never
regenerate, and only heal with medical items you put in their bag. Keep them on the
*Defensive* or *Hold fire* stance. Recommended: one living companion at a time, plus at most
one drone.

## Recommended new-game settings

Difficulty *Nomad*, then: enemy damage one step up; zombie speed Walk by day, Run at night,
Sprint on blood moons; feral sense at night only; blood moon every 7 days with a 2-day range,
8 to 12 zombies per player; loot abundance one step down (medical at most one step down,
you need it for your companions); air drops every 3 days, not marked; death penalty *Injured*.
Leave enemy density and respawn at default (WalkerSim 2 handles roaming zombies).

## Credits and licence

Every third-party mod belongs to its author; please support them on their pages. The pack's
own modlets, scripts and docs are released under the MIT licence (see `LICENSE`).
