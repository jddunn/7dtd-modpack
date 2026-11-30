zzzz_OldSchool 1.0.0
====================
For 7 Days to Die V3.4.0. XML only (Config/worldglobal.xml). Works with Atmospheric Weather: that mod
changes fog colours, never the night light.

Darker nights, like the early game. Not pitch black.
- In the middle of the night, outdoors gets less light and the moon matters again. Under a full moon
  (and on every blood moon) the shadows are about 20% darker than before; moonlit ground keeps its
  light and you can still make out shapes. On the darkest night of the moon's 7-night cycle it is
  about 40% darker: past a few metres you want a light, and a light shows zombies where you are.
- The moon's cycle: full moon on nights 1, 8, 15, 22 and so on; it gets dimmer for three nights, so
  nights 4, 11, 18, 25... are the darkest, then brighter again for three nights.
- Inside buildings at night it is about 20% darker. You can still find the door, but searching a room
  calls for a flashlight. Mornings and evenings are a little darker indoors too (about 15% at dawn
  and dusk, hardly noticeable by 8:00).
- Days outdoors, dawn and dusk outdoors are unchanged.
- Darkness works both ways: standing in the dark without a light, zombies have to come a little closer
  before they notice you. Switch your light on and they see you as before, from farther away.
- Too dark for your screen? Raise Brightness (Options > Video > Display tab) to 55-65%: nights and
  interiors get lighter, and the whole picture a bit lighter too. At 49% or more Brightness never
  changes how well zombies see you. Below 49% the game also lets thick clouds hide the moon, which
  makes you harder to see on cloudy nights; please don't go below 50% to make the game "harder".
- Co-op and dedicated servers: the host's (or server's) files decide, for every player. On a dedicated
  server the game's code appears never to update the moon (read from the code, not tested), so there
  every night would count as a moonless one for how well zombies see an unlit player (vanilla does
  the same, just less strongly).
- To turn the darker nights off: delete the zzzz_OldSchool folder from the mods folder of your pack
  copy (one-click setup: %LOCALAPPDATA%\7dtd-modpack\<release>\mods) and run Install.bat in that same
  folder; Setup-7DTD-Modpack.bat would download a fresh copy with it. An update brings it back:
  delete it again after each update.
- 1.0.0 passed the pack's XML checks but has not been played yet; its numbers are first values.

The numbers (Config/worldglobal.xml; the inside values are "day, night" pairs and only their night
values change; ambientMoon is "add, scale")
- Moon factor (ambientMoon, "add, scale") .8, .4 to .4, .56. It is only used outdoors in the middle of
  the night. Outdoor night light versus vanilla by moon brightness: 1 (full) 80%, .9 78%, .65 72%,
  .6 71%, .45 67%, .4 65%, .25 (darkest) 60%.
- Indoors at night x0.8: ambientInsideEquatorScale 1.5 to 1.2, ambientInsideGroundScale .2 to .16,
  ambientInsideSkyScale .4 to .32.

1.0.0: first version.
