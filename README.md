# 7 Days to Die V3.4 Mod Pack

A tested, vanilla-spirit mod pack for **7 Days to Die V3.4.0 (b10)**: tense roaming hordes, rare
dangerous bandits, seven new zombie variants, a weak starter dog that needs looking after, richer
weather and a cleaner HUD. Companions are deliberately weak, so you still lead the fight.

This repository does **not** contain other authors' mods. `Install.bat` downloads each one from
its author's official page, checks it is the exact file the pack was tested with, applies the
pack's balance edits and adds the pack's own modlets (in [`mods/`](mods)).

## Install (every player)

1. In Steam: **7 Days to Die > Properties > Game Versions & Betas**, pick **`v3.4.0`**. This
   stops Steam from updating the game to a version the mods were not tested on.
2. Download this repository (**Code > Download ZIP**) and unzip it anywhere.
3. Double-click **`Install.bat`**. It finds your game, downloads about 275 MB and installs
   22 mod folders into `7 Days To Die\Mods`. Run it again any time to repair or update.
4. Start the game from Steam and choose **Launch game without EAC**. The mods contain code, so
   Easy Anti-Cheat must be off (you can only join servers that also have EAC off).

If the installer cannot find the game, run it from PowerShell with
`.\install.ps1 -GameDir "D:\SteamLibrary\steamapps\common\7 Days To Die"`.
To remove everything again, double-click **`Uninstall.bat`**.

## Playing together

- **Everyone** (host and friends) installs the pack from the same version of this repo.
  Mismatched mods cause disconnects or errors.
- The host launches without EAC, creates a **New Game** and sets *Server Visibility* to
  *Friends Only*. Friends launch without EAC and use **Join a Game** (the host appears under
  friends) or connect by IP.
- Every player gets their own starter dog the first time they spawn on that world.
- For a 24/7 server, install into the dedicated server's `Mods` folder with
  `install.ps1 -ModsDir "<server>\Mods"` and set `EACEnabled` to `false` in `serverconfig.xml`.

## What's in the pack

| Mod | Version | Author | What it adds | Pack changes |
| --- | --- | --- | --- | --- |
| [WalkerSim 2](https://github.com/ZehMatt/7dtd-WalkerSim2) | 2.0.5 | ZehMatt | Persistent roaming hordes that follow roads and react to gunfire | Groups of 12 (was 24), at most 50% of the zombie cap, a quarter of the population on day one |
| [Atmospheric Weather](https://7daystodiemods.com/mods/atmospheric-weather) | 6.2.0 | see mod page | Storms, fog, snow, lightning, weather audio | Horde fog (a hidden, uncapped zombie spawner) off; quakes and tornadoes don't destroy blocks; no wind camera roll; calmer wasteland storm |
| [No Blurry Textures](https://7daystodiemods.com/mods/no-blurry-textures) | 1.2.0.1 | Byteblazar | Fixes textures that stay blurry | none |
| [SCore](https://github.com/SphereII/SphereII.Mods) | 3.4.34.641 | SphereII | Framework needed by NPCCore | none |
| [NPCCore](https://7daystodiemods.com/mods/npccore) | 3.4.06 | Xyth and the NPCMod team | Hireable survivors, hostile bandits | Weak, defensive hires (see below); bandits rare and daytime only |
| [K9 Companion](https://7daystodiemods.com/mods/k9-companion) | 0.10.12.0 | see mod page | German Shepherd companion with orders, training and gear | Bite 10 (was 18), weaker bleeds, sight 6 m, strays rare |
| [Zae's Epic Drones](https://7daystodiemods.com/mods/zaes-epic-drones) | 1.5.0 | Zae | Four armed robot drones | Vanilla hull, weaker short-range guns, unlock at Robotics 51 and 76 like vanilla's turret and drone |
| [Chaotic's Beastmaster](https://7daystodiemods.com/mods/chaotic-beast-master) | 1.3.0 | Chaotic | Bait to distract animals, pasture animals | Taming of combat pets switched off |
| [AGF HUD Plus, Weekday, Tiny Buffs Pop-Up, Map Plus, Auto Run](https://auroragigglefairy.github.io/) | various | AuroraGiggleFairy | Cleaner HUD, weekday, smaller pop-ups, POI names on the map, auto-run | HUD Plus inventory grid updated for the V3.4 search bar |
| [Kitsune Foxacary, Kitchen, Spikes Extended](https://github.com/Kitsune-Den) | 1.2.3 / 1.5.1 / 1.0.0 | Kitsune Den | Craftable medical items, recipes, spike traps | Food health regeneration cut to medical-item scale |
| `zz_VariantThreats` (this pack) | 1.1.0 | this pack | 7 zombie variants built from vanilla zombies | |
| `zzzz_CompanionBalance` (this pack) | 1.2.0 | this pack | Keeps every companion weak and healable | |
| `zzzz_RareHumans` (this pack) | 1.0.0 | this pack | Bandits as a rare daytime event with good loot; rare survivors | |
| `zzzz_StarterCompanion` (this pack) | 1.0.0 | this pack | Start with a stray dog, dog food, a collar and bandages | |
| `zzzz_ThreatPriority` (this pack) | 1.1.0 | this pack | Zombies hunt you first; companions only within a fixed 4 m or when they attack | |
| `zzzz_WeatherTweaks` (this pack) | 1.0.0 | this pack | Turns off horde fog and the wasteland storm's sway | |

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
  **Go passive** (follows you, never fights). A fighting dog pulls the zombies it bites onto
  itself, so go passive when you want to sneak.
- It arrives hurt at 100 of 200-230 HP, bites for 10, and only starts fights within about 6 m
  (it always defends you within 4.5 m). It never dies: at 0 HP it is downed until you revive it.

Hired humans are rare and cost Dukes plus a weekly wage. They have 150 HP (about 177 at level 10)
and deal 60% of their weapon's damage. They regenerate only with your Charismatic Nature perk
(about 1 HP per 33 s), otherwise only with medical items you put in their bag. Keep them on the
*Defensive* or *Hold fire* stance. Recommended: one living companion at a time, plus at most one
drone.

## Recommended new-game settings

Difficulty *Nomad*, then: enemy damage one step up; zombie speed Walk by day, Run at night,
Sprint on blood moons; feral sense at night only; blood moon every 7 days with a 2-day range,
Blood Moon Count 8, Blood Moon Warning on; loot abundance one step down (medical at most one step
down, you need it for your companions); air drops every 3 days, not marked; death penalty
*Injured*. Leave Enemy Spawning on and Max Zombies at its default (64): WalkerSim 2 spawns at most
half of it. On 8 GB graphics cards set Texture Quality one step below maximum, and after your first
hour check `Mods/ByteblazarsNoBlurryTextures/LastSessionStats.log`: if it reports a VRAM deficit,
drop texture quality one more step.

## Credits and licence

Every third-party mod belongs to its author; please support them on their pages. The pack's own
modlets, scripts and docs are released under the MIT licence (see `LICENSE`).
