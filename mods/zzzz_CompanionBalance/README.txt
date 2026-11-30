zzzz_CompanionBalance 1.5.0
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
  AK47 and Xyth 2500, M60 3500 (all were 1000, SCore's default). NPCCore's weekly wage comes on
  top (grows 20% a week).

K9 dog (Config/entityclasses.xml, buffs.xml, items.xml, recipes.xml, spawning.xml, entitygroups.xml)
- The stray arrives hurt: 100 of its maximum. K9's own code sets the maximum to 200 + 10 per coat
  quality (200 to 230), growing with training XP. XML cannot change that.
- K9's code cuts humanoid zombies' hits on the dog to 65%; this pack gives zombies +54% damage
  against the dog only, so their hits land at full strength (10 stays 10). Wolves, bears, zombie
  dogs, vultures and bandits always hit it at 100%. K9 armour (15/25/35%) and Guarding training (2%
  per level) only reduce zombie hits. It never dies: at 0 HP it is
  downed and attackers leave it. Once it is yours, a bandage or first aid item revives it; K9 only
  lets the owner treat a dog, so a stray can't be bandaged.
- Medical items heal the dog about twice their value (K9 heals 8 HP per tick while the game drains
  the item by 2; this pack drains 2 more on the dog only): first aid bandage about 64 HP, first aid
  kit about 360 (x1.5 with the K9 medical pack). They healed it 4x. A cloth bandage, which only
  stops a player's bleeding, counts as 10 on the dog: about 24 HP. The K9 Recover order from its
  cargo still stands it up at 25% of its maximum.
- The K9 Dog Bed is crafted in the backpack (20 cloth, 10 leather) instead of at a workbench.
- Bite 18 to 10 damage (training multiplies it by up to 2). Trained bite bleeds 6 / 12 / 20 HP per
  second to 3 / 5 / 8.
- Sight 20 to 6 m: it only starts fights within about 6 m. K9 always defends you against zombies
  within 4.5 m; on Guard here it engages zombies within 12 m of its post (up to 35 m with Guarding
  training) and animals within 12 m, without needing to see them. A dog that bites a zombie pulls
  that zombie onto itself; use "Go passive" to sneak.
- Stray dogs are very rare and only in the pine forest: each pine-forest area rolls once every 21
  days, and about 1 new area in 300 gets a dog (1 entry against 400 "none"; K9 lets half the rolls
  through and the game redraws a repeated "none" up to 3 times). It was about 1 in 18. Keep one dog:
  K9 has no adoption limit. If the starter dog is lost before you adopt it, the host runs "k9 spawn".

Zae's Epic Drones (Config/items.xml, buffs.xml, progression.xml)
- Hull 1500 flat to 300-600 by quality (the vanilla drone's values).
- Gun damage, fire rate and range are computed inside the mod's DLL from the drone's role, quality
  and core, and it never reads XML gun values (until 1.4.0 this modlet changed only the tooltips).
  So quality is capped instead: Shadow and Assault craft at quality 1 only, Medic and Builder at
  quality 1 from Robotics 51 and quality 2 from 55. Real numbers per shot:
  Medic:   5 damage at 36 rpm (quality 1) or 6 at 41 rpm (quality 2), range 15 m.
  Builder: 8 at 45 rpm or 10 at 51 rpm, range 20 m.
  Shadow:  12 at 55 rpm, range 22 m; poison dart 3 HP/s for 4 s every 8 s within 15 m.
  Assault: 17 at 103 rpm, range 26 m; flame 16 every 2 s within 9 m plus 4 HP/s for 4 s.
  Core: damage and fire rate x1.25, +5 m, flame 20, dart every 5 s at 4 HP/s. HP rounds +20%, AP +10%.
- Owner auras: Medic +20 / +30 max health and +5 / +8 armour to +10 / +15 and +2 / +4;
  Assault +10% / +15% fire rate to +5% / +10%.
- Unlocks: Medic and Builder at Robotics 51, Shadow, Assault and their ammo at 76 (were all at 15),
  like vanilla's turret (51) and drone (76).
- The drones' in-game descriptions are the mod's own and still show its original numbers
  (treatment every 8 s, 5 s with the core; +20 max health and +5 armour, +30 and +8 with the core;
  +10% fire rate, +15% with the core). The values above are what applies.

Kitsune Kitchen food (Config/buffs.xml, items.xml, Localization.csv)
- Health regeneration cut to medical-item scale: Feast 1.5 HP/s to 0.25, Hearty 1 to 0.15,
  Herbal Remedy 0.5 to 0.15, Refreshed 0.5 to 0.1.
- The Feast buff (from Survivor's Feast) lasts 15 minutes instead of 45 (900 s), so it gives
  225 HP in all. Other durations and stamina unchanged.
- Food damage resistance is flat armour points: Hearty +1, Spicy +2, Feast +2 (they were +10% /
  +15% / +15% of your whole armour, which together could pass 100%).
- Herbal Honey Tea cures 5% of an infection (was 15%), like the vanilla honey tea it replaces.
- Dishes smell like the game's own food when you eat them (Kitsune set them all to 0). Each
  gets the smell of the vanilla dish it is built on: stews, soups, chowder, gumbo, steak and chicken
  plates and the breakfast 50 m; Burnt Ends 25 m (like grilled meat); Fox's Hash, Mushroom Omelette
  and Honey Corn Cake 10 m (like a baked potato or corn bread). For about 90 seconds after you eat,
  zombies and animals that close can smell you and come to look; under a roof it is a fifth of that.
  Harvest Pot Pie stays smell-free (it is vanilla's smell-free Ash Chicken Stew under a crust, and its
  text says so), drinks stay smell-free like the game's own, and the Walker Milkshake still reeks.
  The tooltip shows each dish's smell. The Kitsune Gumbo's description no longer says it keeps
  zombies away (Config/Localization.csv): it smells like any gumbo.

Part 2. Edits to the other mods' own settings files
---------------------------------------------------
These files are read by the mods' DLLs, not by the game's xpath system, so Install.bat edits them
after downloading the mod (the exact lines are in patches.json in the pack's repository).
Uninstall.bat removes the pack.

0-XNPCCore\Config\Settings.xml
- One hired follower at a time (PartyMaxMembers 8 to 1). A hire counts while her order is Follow
  or follow-and-loot; Stay, Guard, Patrol and the base jobs don't count, and the K9 dog is not
  counted. A second follower is refused with "party full".
- No hire keeps her area loaded while you are away (KeepAreaLoadedMax -1 to 0; each one kept about
  7 x 7 chunks running): hires on jobs pause when you leave, so nobody works on their own.
- No passive regeneration (HealthRegenPerSecond 0.2 to 0). Your Charismatic Nature perk on hires:
  regeneration 0.5 to 0.03 HP/s (rank 1 and up; about 1 HP per 33 s), extra damage +20% to +10%
  (rank 2 and up), damage resistance 10% to 5% (rank 3 and up).
- Levelling: health per level 0.03 to 0.02 (150 HP at level 1, about 177 at level 10); damage per
  level stays 0.01 (NPCCore 3.4.06's own value; the pack's 0.02-to-0.01 edit only matters for older
  NPCCore versions); weapon perk ranks capped at 1 (was 3).
- Aim: a hire's gun spread is 3 times a player's aimed spread at level 1 (was 2) and 2 times at
  level 10 (was 1); bandits start at 3 times as before and now only improve to 2 times.
- Automatic guns fire 1.5 rounds a second on average (was 2), other guns and bows 1 (was 1.5),
  bandits' too. Power attacks every 3-6 swings to every 5-9.
- Self-heal below 50% health (was 70%), at most once every 60 s (was 30 s), only from medical items
  in her own bag; she keeps at most 2 looted medical items and buys at most 3 (was 5 and 10).
- No thrown explosives from hires (HiresThrow false).
- After a revive she is invulnerable for 20 s (was 60 s).
- Bandits hit YOU for 50% of their weapon's damage (NPCCore's own PlayerDamage; the pack used 0.7
  until 1.4.0). The game's Player Damage In setting multiplies it: at the normal 100% a bandit hits
  you for 50% of the weapon, with the README's optional Hard code (150%) for 75%. Your dog, hires
  and zombies take full damage.

0-XNPCCore\Config\modconfig.xml (Defensive stance, the default)
- Fights enemies within 3 m of you (was 2.5) or of her (was 5); once fighting, she keeps at it until
  the enemy is 5 m from her (was 7).
- With a gun, she opens fire only on enemies she sees within 8 m of her (was 20) and keeps firing
  out to 10 m (was 22).
- The enemy-mark key is off (MarkKey Mouse2 to None): middle mouse no longer pins a red skull with
  its distance on any zombie or animal you look at, visible through walls.

ChaoticBeastmaster\ChaoticBeastmaster.cfg
- Taming of combat pets is off (MaxOwnedPets 5 to 0): tamed animals fought everything on their own
  with no passive order. The bait still works as an escape tool and the pasture animals still work.
- Only matters if taming is ever switched back on: pet health scale 1.5 to 0.5 and pet kill XP 1 to
  0.25; Config/entityclasses.xml then also makes tamed wolves, coyotes and mountain lions deal 40%
  less damage and tamed bears 50% less, and adjusts their health assuming these two values.

Part 3. How to heal and command companions
------------------------------------------
Dog: see zzzz_StarterCompanion\README.txt.

Hired survivors (NPCCore)
- Hire: press E on a survivor, choose hire, pay Dukes; a weekly wage follows.
- Orders: tap E = talk, hire or dismiss, Follow me, Come here, Equipment... (her gear and backpack),
  Craft..., Pay / Gift..., Order wheel, Jobs and gear. Hold E = Jobs, Roles, Equipment, Emotes,
  Read, Progress, Inventory, Pick me up. ; (semicolon) = order wheel at any distance: follow, stay,
  guard, come here, stance, positioning, formation.
- Stances: Defensive (default), Aggressive, Hold fire, Disengage. Hold fire = self-defence only.
- A Defensive hire fights: what damages her; an enemy going for you or a squad mate; any enemy
  within 3 m of you or of her; with a gun, enemies she sees within 8 m; a gun threat up to 40 m from
  you. She will not chase beyond 20 m from you.
- Healing: she heals herself only with the medical items she carries. Give her First Aid Bandages
  or First Aid Kits as a gift (tap E > Pay / Gift... > Give a gift..., or hold the item and pick
  Gift on her hold-E ring); plain bandages are refused as a gift. Below half health she uses one,
  at most once a minute. When she has none left she stops healing.
- When her health runs out she goes down and bleeds out in 60 s. Get within 4 m and use a First Aid
  Bandage or First Aid Kit on her. She gets up with 10 HP and 20 s of invulnerability. A second down
  within 10 minutes kills her, and she is gone with her gear. Revive her when the fight is over, or
  tap the whistle key (' next to ;) right after reviving her so she breaks off and comes to you.
- Her gun is as loud as yours: a rifle shot pulls roaming zombies from up to 175 m and draws
  screamers. A bow or crossbow hire stays quiet.
- Only one hire can follow you at a time (see Part 2). Others can stay, guard or work, but they
  pause while you are away.
- House rules: never the Aggressive stance, light armour only (armour you give her never wears out).

Epic Drones
- Hold E on the drone for follow / stay. While you stand it shoots awake enemies in range on its own;
  crouch to make Medic, Builder and Assault hold fire. Guns only use ammo you put in its cargo: no
  ammo, no shooting. Repair it with a repair kit. The Medic drone heals you instantly from its
  cargo (aloe 5, first aid bandage 30, first aid kit 100 HP; +25% with its core), at most once
  every 30 s per person (20 s with the core; the mod's own 8 s and 5 s).

House rule for all companions: at most one drone (the pack already limits you to one hired follower;
the dog is not counted).

1.2.0: dog sight 14 to 6 m; stray dogs only in the pine forest, and rare; Kitsune Kitchen health
regeneration cut to medical-item scale; Epic Drones unlock at Robotics 51 and 76 (were 15); hire
weapon perk ranks capped at 1 and 20 s of invulnerability after a revive (was 60 s); bandits hit you
for 70% of their weapon's damage (was 60%; back to 50% in 1.4.0).

1.3.0: Kitsune Feast buff 45 to 15 minutes; each pine-forest area rolls for a stray every 21 days
(was 7). This README now also covers the NPCCore follower cap and no-remote-work edits (Part 2).

1.4.0: zombies hit the dog at full strength; medical items heal it about 2x (was 4x); dog bed
crafted in the backpack; stray dogs in about 1 of 300 new pine-forest areas (was about 1 in 18);
drone guns capped through quality (the XML gun values were display-only); the Medic drone treats
each person once per 30 s (20 s with its core); Kitsune food armour is flat (+1/+2/+2) and Herbal
Honey Tea cures 5% infection; bandits hit you for 50% of their weapon's damage; no enemy-mark key.

1.5.0: Kitsune Kitchen dishes smell like the vanilla dishes they are built on (10, 25 or 50 m; they
had none); Harvest Pot Pie, drinks and the Walker Milkshake unchanged; the Gumbo's text no longer
promises that it keeps zombies away.
