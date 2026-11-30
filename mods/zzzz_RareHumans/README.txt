zzzz_RareHumans 1.1.0 (needs 0-XNPCCore)
========================================
Bandits: a rare, tense daytime encounter with a guaranteed reward.
- Why this was needed: WalkerSim2 switches off the game's enemy biome spawns, and the game treats a
  spawn line as "enemy" when the first entry of its group is an enemy, so NPCCore's bandits would
  never spawn in the open world. New groups start with a near-zero rabbit entry so the lines run.
- Rolls happen per 80 m map cell, once every 3 in-game days, in daylight, outside towns, so
  encounters scale with the ground you cover:
  pine forest, burnt forest, desert: tier 1, one melee bandit, 0.4% per roll
  burnt forest, desert, snow, wasteland: tier 2, a gunman with 1-2 mates, 0.4% per roll
  snow, wasteland: tier 3, a well-armed gunman with 1-2 mates, 0.6% per roll
  On foot that is about one encounter every 5 days in the pine forest, every 2-3 days in burnt
  forest or desert, and every 2 days in snow or wasteland. Long vehicle trips meet more.
  (Before 1.1.0 the real rates were about 2.8 times these: the game redraws a result that repeats
  the previous biome roll, and with WalkerSim2 that is almost always "none".)
- Every ambush bandit drops a loot bag: tier 1 and 2 the Strong bag (the pack raises tier 1 from the
  Regular bag), tier 3 the Boss bag. Bag contents scale with your loot stage.
- Bandits have about 150 HP (tiers 2-3 wear armour) and aim poorly at range. They hit YOU for 50% of
  their weapon's damage at the normal Player Damage In 100% (75% with the README's optional Hard
  code, Player Damage In 150%); your dog, hires and zombies take full damage, so a gunman can down
  your dog in seconds. Bandits and zombies fight each other, and their gunfire carries like yours,
  so a firefight draws nearby roaming zombies.
Survivors you can hire: daytime only, outside towns, once every 3 days per area, 0.25% per roll (was
1.5% by day and night), so meeting one is an event.
Removed: the NPC mod's arctic foxes and its "Jeerkoa" creature (not vanilla wildlife).
Rabbits and chickens: the same redraw made them about twice as common as in vanilla; their group
gets +80 "none", which brings them close to vanilla (about 15% of new areas by day instead of 26%).
Turn all humans off (before you start a new game): delete the folders 0-XNPCCore, 0-SCore and
zzzz_RareHumans from the game's Mods folder. Don't run Install.bat again afterwards (it would put
them back), and everyone you play with must do the same.
1.1.0: higher "none" weights: bandits and survivors now come at the rates above (they came about
2.8 times as often), rabbits and chickens about as often as in vanilla (they came twice as often).
