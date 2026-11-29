zzzz_ThreatPriority 1.1.0
=========================
Zombies go for YOU. Before this, zombies attacked whichever listed target was nearest, so a hired
survivor standing closer pulled every zombie off you, and the dog (an "animal" to the game) was not
on their list at all, so zombies ignored it even while it bit them.

Now every humanoid zombie (vanilla, the NPC mod's, the weather mod's and zz_VariantThreats):
- hunts the player first;
- turns on a hired survivor or the dog only when it is within a fixed 4 m (next to it, in its way),
  day or night (a fixed distance, so feral sense at night does not stretch it);
- always fights back against a survivor or the dog that hurts it.

Notes
- The pack's bandits are "NPCs" to the game, so zombies treat them like hires: they notice them
  within 4 m or when the bandits attack them. Bandits and zombies fight each other.
- The K9 mod's own code makes a dog that bites a zombie pull that zombie onto itself (up to 8 m,
  12 m once bitten). "Go passive" on the dog's wheel avoids that.
One xpath on zombieTemplateMale's AITarget.
