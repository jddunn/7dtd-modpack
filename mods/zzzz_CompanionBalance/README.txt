zzzz_CompanionBalance 1.2.0
===========================
For 7 Days to Die V3.4.0 with 0-SCore 3.4.34.641, 0-XNPCCore 3.4.06, K9Companion 0.10.12.0,
DR_EpicDrones 1.5.0, ChaoticBeastmaster 1.3.0 and KitsuneKitchen 1.5.1. Loads late (zzzz_ prefix).
XML only. Each part does nothing if the mod it retunes is not installed.

Goal: companions are company and a useful second pair of hands. They get hurt, need looking after
and never carry the fight. Vanilla reference: player 100 HP, ordinary zombie hit about 10, wolf 200 HP.

Part 1. Changes made by xpath (this folder)
-------------------------------------------
NPCCore hired survivors (Config/entityclasses.xml)
- While hired (the SCore "Leader" cvar is set) a survivor deals 60% of her weapon's damage.
  Wild survivors and bandits are not touched by this.
- Hire price in Dukes: tier 1 1000, tier 2 1500, tier 3 2500, bow and crossbow specials 1500,
  AK47 and Xyth 2500, M60 3500. NPCCore's weekly wage comes on top (grows 20% a week).

K9 dog (Config/entityclasses.xml, buffs.xml, items.xml, spawning.xml, entitygroups.xml)
- The stray arrives hurt: 100 of its maximum. K9's own code sets the maximum to 200 + 10 per coat
  quality (200 to 230), growing with training XP. XML cannot change that.
- Zombies and wild animals deal it 65% damage (inside K9's code). It never dies: at 0 HP it is
  downed, attackers leave it, and a bandage or first aid item revives it.
- Bite 18 to 10 damage. Trained bite bleeds 6 / 12 / 20 HP per second to 3 / 5 / 8.
- Sight 20 to 6 m: it only starts fights within about 6 m. K9 always defends you against zombies
  within 4.5 m. A dog that bites a zombie pulls that zombie onto itself; use "Go passive" to sneak.
- Stray dogs: only in the pine forest, 4% per area roll, once a week (they were in every biome).

Zae's Epic Drones (Config/items.xml, item_modifiers.xml, buffs.xml, progression.xml)
- Hull 1500 flat to 300-600 by quality (the vanilla drone's values).
- Medic:   damage 4.8-12 to 4-8,    36-60 rpm to 30-45,   range 15 to 10.
- Shadow:  damage 12-30 to 8-18,    55-92 rpm to 40-60,   range 22 to 14.
- Builder: damage 8-20 to 6-12,     45-75 rpm to 35-50,   range 20 to 12.
- Assault: damage 16.8-42 to 8-18,  103-171 rpm to 50-80,  range 26 to 16.
- Specialist cores: +25% damage, +5 m, +25% fire rate to +15%, +2 m, +15%.
- Owner auras: Medic +20 / +30 max health and +5 / +8 armour to +10 / +15 and +2 / +4;
  Assault +10% / +15% fire rate to +5% / +10%.
- Unlocks: Medic and Builder at Robotics 51, Shadow, Assault and their ammo at 76 (were all at 15),
  like vanilla's turret (51) and drone (76).

Kitsune Kitchen food (Config/buffs.xml)
- Health regeneration cut to medical-item scale: Feast 1.5 HP/s for 45 min to 0.25, Hearty 1 to
  0.15, Herbal Remedy 0.5 to 0.15, Refreshed 0.5 to 0.1. Durations, stamina and resist unchanged.

Part 2. Edits to the other mods' own settings files
---------------------------------------------------
These files are read by the mods' DLLs, not by the game's xpath system, so Install.bat edits them
after downloading the mod (the exact lines are in patches.json). Uninstall.bat removes the pack.

0-XNPCCore\Config\Settings.xml
- No passive regeneration (HealthRegenPerSecond 0.2 to 0). Charismatic Nature on hires:
  regeneration 0.5 to 0.03 HP/s (about 1 HP per 33 s), damage bonus 0.2 to 0.1, resist 0.1 to 0.05.
- Levelling: health per level 0.03 to 0.02 (150 HP at level 1, about 177 at level 10), damage per
  level 0.02 to 0.01, weapon perk ranks capped at 1 (was 3).
- Aim error 2..1 to 3..2 by level (shared with bandits). Burst fire 2.0 / 1.5 to 1.5 / 1.0 shots per
  second (shared with bandits). Power attacks every 3-6 swings to every 5-9.
- Self-heal below 50% health (was 70%), at most once every 60 s (was 30 s), only from medical items
  in her own bag; she keeps at most 2 looted medical items and buys at most 3 (was 5 and 10).
- No thrown explosives from hires (HiresThrow false).
- After a revive she is invulnerable for 20 s (was 60 s).
- Bandits hit YOU for 70% of their weapon's damage (PlayerDamage 0.5 to 0.7; with the slower bursts
  that is about the author's original pressure). Your dog, hires and zombies take full damage.

0-XNPCCore\Config\modconfig.xml (Defensive stance, the default)
- Fights enemies within 3 m of you (was 2.5) or of her (was 5); releases at 5 m (was 7).
- With a gun, opens fire only within 8 m (was 20), releases at 10 m (was 22).

ChaoticBeastmaster\ChaoticBeastmaster.cfg
- Taming of combat pets is off (MaxOwnedPets 5 to 0): tamed animals fought everything on their own
  with no passive order. The bait still works as an escape tool and the pasture animals still work.

Part 3. How to heal and command companions
------------------------------------------
Dog: see zzzz_StarterCompanion\README.txt.

Hired survivors (NPCCore)
- Hire: press E on a survivor, choose hire, pay Dukes; a weekly wage follows.
- Orders: E = talk, follow, come here, inventory. Hold E = jobs, roles, weapons, wardrobe.
  ; (semicolon) = order wheel at any distance: follow, stay, guard, stance, formation.
- Stances: Defensive (default), Aggressive, Hold fire, Disengage. Hold fire = self-defence only.
- A Defensive hire fights: what damages her; an enemy going for you or a squad mate; any enemy
  within 3 m of you or of her; with a gun, enemies she sees within 8 m; a gun threat up to 40 m from
  you. She will not chase beyond 20 m from you.
- Healing: put bandages, first aid bandages or first aid kits in her bag (E, inventory). Below half
  health she uses one, at most once a minute. When her bag is empty she stops healing.
- When her health runs out she goes down and bleeds out in 60 s. Get within 4 m and use a First Aid
  Bandage or First Aid Kit on her. She gets up with 10 HP and 20 s of invulnerability. A second down
  within 10 minutes kills her, and she is gone with her gear.
- House rules: one hired human at a time (the mod has no cap), never the Aggressive stance, light
  armour only (armour you give her never wears out).

Epic Drones
- Hold E on the drone for follow / stay. While you stand it shoots awake enemies in range on its own;
  crouch to make Medic, Builder and Assault hold fire. Guns only use ammo you put in its cargo: no
  ammo, no shooting. Repair it with a repair kit. The Medic drone heals YOU from its cargo.

House rule for all companions: one living companion out at a time (the dog OR one hired human),
plus at most one drone.
