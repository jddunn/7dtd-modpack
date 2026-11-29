zz_VariantThreats 1.1.0 - extra enemy types for 7 Days to Die V3.4 (b10)
=========================================================================
XML-only modlet. Seven zombie variants, each extending a vanilla zombie and using only vanilla
meshes, sounds, AI, hand items and buffs (no DLL, no new assets). Boot-tested with the full pack.
Health is the base value; the vanilla template still applies its random -15%..+15%.

Name (class)                      Base zombie     HP    Hit   Special                              Where and when
--------------------------------  --------------  ----  ----  -----------------------------------  ------------------------------------------
Night Runner (zombieVTRunner)     Skateboarder    100     8   small, fast, fragile                 night groups everywhere, downtowns, POI
                                                                                                    sleepers, blood moons; feral speed even by day
Bruiser (zombieVTBrute)           Biker           900    40   slow; 20% chance per hit to stun      desert and wasteland in the open; any biome
                                                              (vanilla crit-stun trigger)           as a POI sleeper from gamestage 58 or in blood
                                                                                                    moons from 40; never in open forest
Plague Carrier (zombieVTPlague)   Nurse           200     8   20% chance per hit to infect          everywhere from day one (weak fighter)
                                                              (resisted like vanilla vomit)
Frostbitten (zombieVTFrostbitten) Lumberjack      600    20   20% chance per hit to slow you 6 s    snow biome only
Scorched (zombieVTScorched)       Burnt zombie    220    12   25% chance per hit to set you on fire burnt forest and desert only
Leaking Hazmat (zombieVTIrradiated) Hazmat        320    10   regenerates once hurt (radiated)      wasteland only
Armored Soldier (zombieVTArmored) Soldier         300    10   60% physical armor (vanilla 50%):     downtowns, POI sleepers from gamestage 36,
                                                              use armor-piercing ammo or melee      blood moons from 27; a little in the wild

Together the variants are about one spawn in ten or rarer in every group they join. WalkerSim2
draws its roaming zombies from the same biome groups, so they also roam. (The wandering-horde
entries in Config/entitygroups.xml only matter without WalkerSim2, which replaces wandering hordes.)

Tuning: scale the p values in Config\entitygroups.xml (rarer or more common); lower the RandomRoll
value (percent chance) in Config\entityclasses.xml for softer on-hit effects. F6 spawn menu lists
them for testing.
