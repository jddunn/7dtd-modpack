zzzz_RareHumans 1.0.0 (needs 0-XNPCCore)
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
- Every ambush bandit drops a loot bag: tier 1 and 2 the Strong bag, tier 3 the Boss bag. Bag
  contents scale with your loot stage.
- Bandits have about 150 HP (tiers 2-3 wear armour) and aim poorly at range. They hit YOU for 70% of
  their weapon's damage; your dog, hires and zombies take full damage, so a gunman can down your dog
  in seconds. Bandits and zombies fight each other.
Survivors you can hire: daytime only, outside towns, once every 3 days per area, 0.25% per roll (was
1.5% by day and night), so meeting one is an event.
Removed: the NPC mod's arctic foxes and its "Jeerkoa" creature (not vanilla wildlife).
Turn all humans off: delete the folders 0-XNPCCore, 0-SCore and zzzz_RareHumans.
