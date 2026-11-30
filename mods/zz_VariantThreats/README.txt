zz_VariantThreats 1.1.1 - extra enemy types for 7 Days to Die V3.4 (b10)
=========================================================================
XML-only modlet. Seven zombie variants, each extending a vanilla zombie and using only vanilla
meshes, sounds, AI, hand items and buffs (no DLL, no new assets). Boot-tested with the full pack.
Health is the base value; the vanilla template still applies its random -15%..+15%.

Name (class)                      Base zombie     HP    Hit   Special                              Where and when
--------------------------------  --------------  ----  ----  -----------------------------------  ------------------------------------------
Night Runner (zombieVTRunner)     Skateboarder    100    10   small, fast, fragile                 night groups everywhere, downtowns, POI
                                                                                                    sleepers, blood moons; 3x a walker's speed by day
Bruiser (zombieVTBrute)           Biker           900    40   slow; 20% chance per hit to stun      desert and wasteland in the open; any biome
                                                              (vanilla crit-stun trigger)           as a POI sleeper from gamestage 58 or in blood
                                                                                                    moons from 40; never in open forest
Plague Carrier (zombieVTPlague)   Nurse           200    10   20% chance per hit to infect          everywhere from day one (weak fighter)
                                                              (resisted like vanilla vomit)
Frostbitten (zombieVTFrostbitten) Lumberjack      600    20   20% chance per hit to slow you 6 s    snow biome only
Scorched (zombieVTScorched)       Burnt zombie    220    12   25% chance per hit to set you on fire burnt forest and desert only
Leaking Hazmat (zombieVTIrradiated) Hazmat        320    10   regenerates once hurt (radiated)      wasteland only
Armored Soldier (zombieVTArmored) Soldier         300    10   60% physical armor (vanilla 50%):     downtowns, POI sleepers from gamestage 36,
                                                              spears, AP rounds and slugs work      blood moons from 27; a little in the wild

The gamestages above are POI gamestages, and harder biomes raise them: a Bruiser can already sleep
in snow and wasteland POIs in the first days, in desert POIs from about day 7, burnt-forest POIs
from about day 10 and pine-forest POIs from about day 17-21 (typical levelling). Vanilla zombies
follow the same rule (vanilla biomes.xml gamestage_modifier / gamestage_bonus: snow 3 / 30,
wasteland 5 / 50, desert 1 / 10, burnt forest 0.5 / 10, pine forest 0 / 0).

Rewards: each variant gives as much XP as its base zombie or more (Bruiser 1000, Frostbitten 775,
Armored Soldier 700, Leaking Hazmat 600, Scorched 575, Plague Carrier 550, Night Runner 500), and
most drop a loot bag more often than vanilla zombies (4%): Bruiser and Plague Carrier 8% (the
Bruiser's is a Strong bag), Frostbitten, Scorched, Leaking Hazmat and Armored Soldier 6%, Night
Runner 4%. The Bruiser waits longer between swings (2.1 s by day and 1.7 s at night, against 1.5
and 1.1 for ordinary zombies).

Armour (Armored Soldier 60%, Bruiser 20% from the biker) takes its share off every physical hit,
headshots and melee included. Spears get through best from day one: a stone spear does 7 a hit to
an Armored Soldier, where a club does 5. Armour-piercing rounds, shotgun slugs and steel AP arrows
ignore half of it, iron arrows a fifth, a sledgehammer with the Armor Crusher book half; the
Penetrator perk adds 10-20% (20-50% for spears), and at Agility Mastery 5 a fully drawn bow shot
ignores all of it. Clubs, axes, knives, stone arrows and ordinary rounds get no help without those
perks.

Together the variants are about one spawn in ten or rarer in every group they join. WalkerSim2
draws its roaming zombies from the same biome groups, so they also roam. (The wandering-horde
entries in Config/entitygroups.xml only matter without WalkerSim2, which replaces wandering hordes.)

Tuning: scale the p values in Config\entitygroups.xml (rarer or more common); lower the RandomRoll
value (percent chance) in Config\entityclasses.xml for softer on-hit effects. F6 spawn menu lists
them for testing. Install.bat copies this modlet fresh on every run, so make such edits in the
repository's mods\zz_VariantThreats folder, and everyone you play with needs the same files.

1.1.1: README only: Night Runner and Plague Carrier hit for 10 (the hand item's damage, not 8),
the Night Runner's day speed is stated, and the real counters to armour, the rewards and the
Bruiser's swing timing are listed.
