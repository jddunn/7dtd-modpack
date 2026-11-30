zzzz_NightMoments 1.0.0
=======================
Some nights, something real happens out there. Every sound a Night Moment makes comes from something
that is really there: if you hear footsteps, something is walking; if a door opens, something opened it.

How often
- At most one moment a night, never two nights in a row, never on your first night, never on a
  blood moon night, and never the same kind twice in a row. Some nights nothing happens at all.
- If you are out at night most nights, expect one roughly every 4 to 7 nights (an estimate, not yet
  measured in play). Stay home at night and you will rarely get one: moments never start inside a
  land claim or a trader's area.

What can happen
- The follower. You are walking or running along a road at night and you hear footsteps behind you.
  A zombie came out where you passed a few seconds ago and it is trailing you at a walk. Keep moving
  and it falls behind; stop to loot and it catches up. If it sees you, it charges like any zombie.
  After about a minute it stops following and goes its own way.
- The visitor. You are inside a building at night. A zombie outside heads for it and walks in: a door it
  reaches opens with its own sound (even a locked one), until it has noticed someone. A few seconds
  after it shows up, the building's own lamps go out (about 6 times in 10, never in a quest building)
  and come back on about half a minute later. It does not know exactly where you are: hide well and
  it may walk past.
- The crate. A parachute snaps open in the dark sky about 100 m away and a supply crate comes down with
  its smoke and lights on. Like every air drop it shows on your map and compass while Mark Air Drops
  is Yes (the game's default; the pack's settings codes set No). A few zombies nearby heard it; once
  it lands they go for it. Get there first, or wait them out. It is a full air drop.

Fair play
- Never inside a land claim (place one at your base), in a trader's area, in a vehicle, while you are
  below 40% health, or while a zombie is already within about 20 m of you. The outdoor moments (the
  follower and the crate) also wait out a deadly storm.
- The threats are ordinary zombies: one follower, one visitor, or 2-4 at a crate, the same mix you
  meet in buildings (stronger as your gamestage grows, one more when a friend is with you). The
  zombies get no markers. If you leave them far behind they go away on their own.
- Your dog treats them like any other zombie, and with Dog's Senses it may growl just before you hear
  them.

Playing together
- Each player has their own nights, but players within about 60 m of each other share one moment: you
  will not both get one that night.

Settings (press F1 for the console; each player has their own values. The game lets only the host
and admins use the cvar command: in co-op the host sets a friend's value by adding -p <playerId>, for
example cvar set nmOff 1 -p 171; listplayers shows the ids. Not yet tried with a second player.)
- cvar set nmOff 1        no night moments for you (cvar set nmOff 0 turns them back on)
- cvar set nmChance 30    chance that a night has a moment, in % (default 50; 0 = default)
- cvar set nmForce 1      for testing: at night, try a moment within a few seconds. It skips the
                          nightly roll (so it works on day 1 too), the rest night and the 'never
                          the same kind twice' rule; every other rule still applies.
- Nothing needs to be set: the defaults just work. Every other number (timings, distances, how many
  zombies) is listed at the top of Config\buffs.xml and in Config\gameevents.xml.
- To remove the mod: delete the zzzz_NightMoments folder from the mods folder of your pack copy
  (one-click setup: %LOCALAPPDATA%\7dtd-modpack\<release>\mods) and run Install.bat in that same
  folder; Setup-7DTD-Modpack.bat would download a fresh copy with it. An update brings it back:
  delete it again after each update. Your save is fine without it. To just switch the moments off,
  cvar set nmOff 1 (above) is enough.

Known limits
- The visitor can open a locked door if it walks up to one while it has not noticed anyone: you will
  find it open. Once it has seen someone it bashes doors like any zombie.
- A moment that cannot start (a zombie is already near, or you are somewhere it is not allowed) tries
  again 20 s later. One that cannot find a spot (you stopped near where the follower would appear, or
  thick trees or a roof hide the sky for the crate) just does not happen, and the night tries again
  about a minute later.
- Rarely the lamps stay off (when the visitor took a long time to find a spot to appear).
- Not tested on a dedicated server yet: there the follower's extra footsteps may not be heard.
- The game log gets lines "ActionTarget implicitly converted to Vector3, but failed" while a follower
  or visitor is out: a few for each follower, up to about 40 for each visitor (fewer once it has
  noticed someone). They are harmless (vanilla prints them too).
- 1.0.0 passed the pack's XML and code checks but has not been played yet; its numbers are first
  values.

1.0.0: first version (follower, visitor with lamps that flicker out, crate). The car alarm from the
draft was held back: it played a car alarm where there was no car.
