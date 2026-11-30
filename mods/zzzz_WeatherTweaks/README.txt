zzzz_WeatherTweaks 1.2.0 (needs AtmosphericWeather)
===================================================
Keeps Atmospheric Weather's look and sound, and removes what made it overwhelming or unreadable:
- Wasteland "horde fog" weather is never chosen. While it lasted, the weather mod's code kept up to
  64 sprinting blood-moon zombies alive (many radiated, charged or infernal) outside every spawn cap,
  at any gamestage.
- Wasteland storm: no more "drunk" camera sway; in-head geiger clicks drop from about 15 to about 5 a
  minute; no phantom footsteps (the storm played 20 fake footsteps in your head at once, about every
  100 s), so every footstep you hear comes from something real.
- Storms in the burnt forest, desert, snow and wasteland kill again, as in vanilla: a blinking storm
  icon counts down your time outside, 30 s plus 30 s for each point of clothing insulation (up to
  2.5 minutes in four T3 pieces). Then you lose 2 health a second (4 in the wasteland), half with the
  biome badge or its smoothie. Any roof stops it, and the clock winds back three times as fast while
  you are out of the storm. Zombies you kill outside in a storm drop loot bags more often, as in
  vanilla. Storms last about 4 in-game hours (they were about 6-12) every 40-60 hours.
- Believable heat. Atmospheric Weather ran the desert at 135-155 F (heat waves up to 200 F), the
  wasteland up to 150-200 F and the burnt forest up to 120 F, so without its T2/T3 clothing you were
  Sweltering even indoors and got heat stroke while sheltering. Now: burnt forest mostly 80-100 F,
  desert 105-115 F (heat waves 115-125), wasteland mostly 60-105 F (hot spells 105-115); heavy
  rain, dry thunderstorms and a few other weathers reach up to 110 F. Storms are back to vanilla
  temperatures, and blood moons in the burnt forest and wasteland are 90 F. The cold desert and snow
  nights stay (Atmospheric Weather cools desert nights toward 48 F, blood moons included).
- Heat stroke and frostbite (after 5 minutes Sweltering or Freezing) now show an icon and say how to
  cure them; the Sweltering and Freezing texts warn about them; a lightning strike has a name.
- Wind camera roll is switched off (in Atmospheric Weather's Config.json, via the installer).
Also set by the installer: earthquakes and tornadoes no longer destroy blocks, so they can't wreck
your base.
Foxacary's storm-relief effects (Cold Compress, Burn Salve, Rad Shot) need vanilla storm stages that
Atmospheric Weather removes, so they do nothing here; their healing still works.

1.0.0: first version: horde fog off; the wasteland storm without camera sway and with fewer geiger
clicks; wind camera roll off (installer).
1.1.0: storms kill outside again (with a countdown) but last about 4 hours; believable heat; heat
stroke, frostbite and lightning are shown with their texts; one phantom footstep instead of a burst.
1.2.0: no phantom footsteps at all in the wasteland storm (1.1.0 kept one about every 100 s).
