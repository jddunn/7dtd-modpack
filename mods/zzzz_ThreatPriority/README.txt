zzzz_ThreatPriority 1.3.0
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
- Side effect: a passive animal (deer, rabbit, chicken) within 4 m can also draw a zombie; zombie
  dogs, wolves and vultures are enemies to the game and are not affected.
Config/entityclasses.xml has eight sets: the target lists of zombieTemplateMale (vanilla and most
mod zombies) and 0-XNPCCore's zombieRegularTemplate (its zombieFemaleTutorial family), plus six
for wolves, mountain lions, bears, boars (through animalTemplateHostile) and dire wolves (two:
targets and chase).
1.1.0: companions are noticed within a fixed 4 m, day or night (before, the distance grew with
feral sense, to about 10 m at night).
1.2.0 adds the second zombie set: before it, the NPC mod's own zombies went for hires from full
sight range and never fought back against the dog.
1.3.0: hostile animals no longer go looking for zombies. WalkerSim 2 spawns wolves, mountain lions
and bears inside zombie groups, and the NPC mod had made them maul their own group on arrival
(wolves hunted any zombie within their full 20 m sight); boars no longer seek zombies either. They
still fight back against what hurts them (bears again as in vanilla), and a bitten animal still
turns on your dog through K9's own code. Dire wolves hear and see you at vanilla range again (28 m /
20 m; the NPC mod had 16 / 10) and give up a chase after 25 s, as in vanilla (the NPC mod made them
chase forever).
