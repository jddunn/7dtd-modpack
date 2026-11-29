zzzz_ThreatPriority 1.0.0
=========================
Zombies go for YOU. Before this, zombies attacked whichever listed target was nearest, so a hired
survivor standing closer pulled every zombie off you, and the dog (an "animal" to the game) was not
on their list at all, so zombies ignored it even while it bit them.
Now every humanoid zombie (vanilla, the NPC mod's, the weather mod's and zz_VariantThreats):
- hunts the player first;
- turns on a hired survivor or the dog only when it is within about 4 m (next to it, in its way);
- always fights back against a survivor or the dog that hurts it.
Bandits keep attacking everyone as before. One xpath on zombieTemplateMale's AITarget.
