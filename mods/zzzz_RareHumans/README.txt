zzzz_RareHumans 1.0.0 (needs 0-XNPCCore)
========================================
Bandits: a rare, tense daytime encounter with a guaranteed reward.
- Why this was needed: WalkerSim2 switches off the game's enemy biome spawns, and the game treats a
  spawn line as "enemy" when the first entry of its group is an enemy, so NPCCore's bandits would
  never spawn in the open world. New groups start with a near-zero rabbit entry so the lines run.
- Each biome area rolls a bandit line once every 3 in-game days, in daylight only:
  pine forest / burnt forest / desert: tier 1, one melee bandit, 0.4% per roll
  burnt forest / desert / snow / wasteland: tier 2, a gunman with 1-2 mates, 0.4% per roll
  snow / wasteland: tier 3, a well-armed gunman with 1-2 mates, 0.6% per roll
  Expect roughly one bandit encounter every few days of exploring, more in the hard biomes.
- Every bandit drops a loot bag: tier 1 and 2 the Strong bag, tier 3 the Boss bag.
- Bandits have about 150 HP, aim poorly at range and hit for 60% of their weapon's damage.
Survivors you can hire: daytime only, once every 3 days per area, 0.25% per roll (was 1.5% day and
night), so meeting one is an event. Hiring costs Dukes plus a weekly wage.
Removed: the NPC mod's arctic foxes and its "Jeerkoa" creature (not vanilla wildlife).
Turn all humans off: delete the folders 0-XNPCCore, 0-SCore and zzzz_RareHumans.
