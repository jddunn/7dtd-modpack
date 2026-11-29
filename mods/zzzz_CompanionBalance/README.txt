zzzz_CompanionBalance 1.1.0
===========================
For 7 Days to Die V3.4.0 with: 0-SCore 3.4.14, 0-XNPCCore 3.4.05, ChaoticBeastmaster 1.3.0,
DR_EpicDrones 1.5.0, K9Companion 0.10.12.0. Loads last (zzzz_ prefix). XML only, no DLL.
Each part is inert when the mod it retunes is not installed (the game logs a harmless
"xpath did not apply" warning for the missing targets).

Goal: companions are a useful second pair of hands that gets hurt, needs looking after and
never carries the fight. Vanilla reference: player 100 HP, zombie hit 10 base, wolf 200 HP,
vanilla robotic drone hull 300 to 600.

Part 1. What this modlet changes by xpath
-----------------------------------------
NPCCore hired survivors (Config/entityclasses.xml)
- Hired survivors deal 60% of their weapon's damage (EntityDamage -40% while the "Leader"
  cvar is set, so only while hired). Wild survivors and bandits are not touched.
- Hire price (Dukes): tier 1 1000 (was the SCore default 1000, now explicit), tier 2 1500,
  tier 3 2500, bow and crossbow specials 1500, AK47 and Xyth 2500, M60 3500.
  NPCCore's weekly wage on top is unchanged (grows 20% a week, 12 week cap, 2 grace days).

Chaotic's Beastmaster tamed pets (Config/entityclasses.xml)
- Only while the animal carries the mod's companion cvar (chaoticCompanion above 0):
  wolf, coyote, mountain lion damage -40%; bear and small bear damage -50%.
- Health, together with PetHealthScale=0.5 (see part 2): wolf 100 (wild 200, pet was 300),
  coyote 65 (wild 100, pet was 150), mountain lion 120 (wild 750, pet was 1125),
  small bear 140 (wild 800, pet was 1200), bear 150 (wild 2500, pet was 3750).
- Wild animals keep their vanilla stats.

K9 Companion (Config/entityclasses.xml, Config/buffs.xml, Config/items.xml)
- Dog health 200 to 100. Sight range 20 to 14.
- Bite 18 to 10 damage (every 0.8 s), so the dog helps but cannot solo zombies.
- Trained bite bleeds 6 / 12 / 20 HP per second to 3 / 5 / 8 (durations unchanged).
- K9's own files are not edited (it hashes them); everything is patched from here.

Zae's Epic Drones (Config/items.xml, Config/item_modifiers.xml, Config/buffs.xml)
- Hull 1500 flat to 300-600 by quality (vanilla drone values).
- Medic:   damage 4.8-12 to 4-8,    36-60 rpm to 30-45,   range 15 to 10.
- Shadow:  damage 12-30 to 8-18,    55-92 rpm to 40-60,   range 22 to 14.
- Builder: damage 8-20 to 6-12,     45-75 rpm to 35-50,   range 20 to 12.
- Assault: damage 16.8-42 to 8-18,  103-171 rpm to 50-80,  range 26 to 16.
- Specialist cores: +25% damage, +5 m, +25% fire rate to +15%, +2 m, +15%.
- Medic drone owner aura: +20 / +30 max health and +5 / +8 armour to +10 / +15 and +2 / +4.
- Assault drone owner aura (your fire rate): +10% / +15% to +5% / +10%.

Part 2. Direct edits to other mods' own settings files
------------------------------------------------------
These files are read by the mods' DLLs, not by the game's xpath system, so the pack's installer
edits them in place after downloading the mod (the exact lines are listed in patches.json).

0-XNPCCore\Config\Settings.xml
- Progression HealthRegenPerSecond 0.2 to 0 (no passive regeneration).
- Leadership (Charismatic Nature perk on hires): RegenPerSecond 0.5 to 0.03 (about 1 HP per
  33 s), DamageBonus 0.2 to 0.1, DamageResist 0.1 to 0.05.
- Progression HealthPerLevel 0.03 to 0.02 (150 HP at level 1, about 177 at level 10),
  DamagePerLevel 0.02 to 0.01.
- Aim: AimErrorAtLevel1 2 to 3, AimErrorAtMaxLevel 1 to 2 (hires only; bandits keep 3).
- Fire rate: GunBurstTargetRpsAuto 2.0 to 1.5, GunBurstTargetRpsSemi 1.5 to 1.0
  (this key is shared by hires and bandits).
- Power attacks every 3-6 swings to every 5-9 swings.
- Medic SelfHealHealthPercent 70 to 50, SelfHealCooldownSeconds 30 to 60.
- Throw HiresThrow true to false (hires no longer throw molotovs and pipe bombs on their own).
- Loot BagMaxMedical 5 to 2, Trade BuyMaxMedical 10 to 3 (she no longer stocks herself up).
- Bandits PlayerDamage 0.5 to 0.6 (offsets the slower shared fire rate; bandits stay a threat).

0-XNPCCore\Config\modconfig.xml (Defensive "Cover Me" stance, the default)
- EngageContactRadius 2.5 to 3 (enemy this close to YOU is fair game even if it targets nobody).
- EngageNearRadius 5 to 3 and EngageReleaseRadius 7 to 5 (enemies close to HER).
- EngageNearRangedRadius 20 to 8 and its release radius 22 to 10 (a hire with a gun no longer
  opens fire on everything she sees within 20 m).

ChaoticBeastmaster\ChaoticBeastmaster.cfg
- MaxOwnedPets 5 to 0: taming combat pets is OFF (tamed animals attack everything on their own
  and have no passive order). The bait still works as an escape tool and the pasture animals
  (Animal Feed) still work. To allow one wild pet again set MaxOwnedPets=1.
- PetHealthScale 1.5 to 0.5, PetKillXPScale 1 to 0.25 (only matter if taming is switched on).

Part 3. How to heal and command companions
------------------------------------------
Hired survivors (NPCCore)
- Hire: press E on a survivor, choose hire, pay Dukes; a weekly wage follows.
- Orders: E = talk, follow, come here, inventory. Hold E = jobs, roles, weapons, wardrobe.
  ; (semicolon) = order wheel at any distance: follow, stay, guard, stance, formation.
- Stances: Defensive (default), Aggressive, Hold fire, Disengage. Leave it on Defensive.
  Do not pick Aggressive unless you want her to hunt on her own.
- What makes a Defensive hire fight: (1) anything that damages her; (2) an enemy that is
  going for you or a squad mate; (3) any enemy within 3 m of you; (4) any enemy within 3 m of
  her; (5) with a gun, an enemy she can see within 8 m of her. She will not chase beyond
  20 m from you. Hold fire = (1) only, so Hold fire is the follow-only mode.
- House rules: one hired human at a time (the mod has no cap), never the Aggressive stance,
  light armour only (armour you give her never wears out).
- Healing: she does not regenerate. She bandages herself below 50% health, once every 45 s,
  using medical items from HER bag. You keep her alive by putting bandages, first aid
  bandages, first aid kits or painkillers into her inventory (E, "Show me your inventory").
  When her bag is empty she stops healing. She keeps at most 2 looted medical items.
- If she dies she is gone, with her gear.

Beastmaster
- Taming is off (MaxOwnedPets=0). Throw Chaotic's Bloody Bait to distract a wolf, coyote,
  mountain lion or bear and get away. Deer, rabbits, chickens and boars can be settled in a
  pasture with Animal Feed.

K9 Companion (your starting dog comes from zzzz_StarterCompanion)
- Adopt: hold E on the dog, Offer food, put food in (canned food, meat, meals or crops),
  close the window, Feed. Three feedings 10 s apart, then Adopt. Hold the collar and
  right click the dog to put it on.
- Orders on its wheel: follow, stay, guard me, guard here, return home, hunt, search loot,
  and Go passive / Enable combat (Passive = it follows but never fights).
- It levels slowly: training books (combat, guarding, tracking, scavenging, obedience,
  pack training) raise its skills; vests and packs are found, bought or crafted.
- Healing: hold a Bandage, First Aid Bandage or First Aid Kit and right click the dog. It
  only heals by itself while resting at its bed at home. When downed it must be revived with
  a medical item.

Epic Drones
- Hold E on the drone for follow / stay and its options. While you stand it shoots any awake
  enemy in range on its own; crouch to make Medic, Builder and Assault hold fire. Its guns
  only use ammo you put in its cargo: no ammo = it never shoots, so load one stack, not ten.
  Repair it with a Repair Kit. The Medic drone heals YOU from its cargo.

House rule for all companions: one living combat companion out at a time (the dog OR one
hired human), plus at most one drone.

Uninstall: run Uninstall.bat, or delete this folder and reinstall the original mods.
