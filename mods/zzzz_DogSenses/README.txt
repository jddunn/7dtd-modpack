zzzz_DogSenses 1.0.0 (needs K9Companion)
=========================================
For 7 Days to Die V3.4.0. XML (Config/sounds.xml, Config/entityclasses.xml) and a small DLL
(DogSenses.dll, no Harmony; source in src/DogSenses of the pack's repository).

Your adopted dog notices things before you do and tells you with a sound and with where it looks.
It never fights more because of this: it does not pick targets, bite, move or get stronger. Nothing
shows on the map or the HUD, and zombies cannot hear these sounds.

What you hear, and what it means
- A growl, and the dog turns to look: a zombie, a dangerous animal (wolf, bear...) or a bandit is
  near and you have not seen it yet (behind you, behind a wall, in the dark). Look where the dog
  looks. It is a dog, not a radar: it misses about one in four, more while it eats, drinks or rests.
  It ignores sleeping zombies, foxes and other harmless animals, traders, other players and their
  pets, and the see-through ghosts of a wasteland storm.
  It stays rare: one growl per creature, about a minute (45-75 s) between growls, a longer pause
  after three quick ones, at most 6 a day and 5 a night. It stays quiet while you are already
  fighting (something within 8 m of you, or you just got hurt), while you look right at the thing,
  while you drive, during a blood moon, and when you are more than about 30 m from the dog. At your
  base (inside a land claim) and at a trader it only growls at something that is coming closer or
  is after you.
- A whine, a few times: the dog is badly hurt (under 30% of its health). It waits until the fight
  is over, whines up to 3 times about a minute apart, then goes quiet. It starts again if it gets
  hit again, the next day, or when you come back to it after being more than 40 m away. Healing it
  above 30% or letting it rest at its bed stops it.
- Whimpering: the dog is downed and waiting for you to revive it. You hear it while you are within
  about 40 m: every 25-40 s at first (6 times), then every 2-3 minutes.
- The evening before a blood moon (from 2 hours before dusk) and on the blood-moon day itself, the
  dog sometimes turns away, stares at nothing and then looks back at you. Once a day this comes with
  a short uneasy cry. (Your clock only turns red on the day itself.)
- Its own random wolf calls now come every 1.5-3 minutes instead of every 12-25 seconds, and not for
  a minute after any of the sounds above, so a growl means something.
- A dog that is not yours yet (a stray) does none of this.

Settings.xml (in this folder; the host's or server's file decides)
  Enabled            true   false switches everything in the DLL off
  DayRange           20     how far the dog senses things by day, in metres (+1 m per Guarding level)
  NightRange         20     ... at night
  NoticeChance       0.75   chance that the dog notices a creature at all (rolled once per creature)
  SleeperChance      0      0.5 lets it also hint at about half of the sleeping zombies within 12 m
  OwnerMaxDistance   30     it only warns you when you are this close to it (metres)
  GrowlCooldown      45     seconds between growls (plus 0-30 s at random)
  MaxGrowlsPerDay    6      most growls in one day
  MaxGrowlsPerNight  5      most growls in one night
  HurtFraction       0.3    "badly hurt" means below this share of its health
  WhinesPerEpisode   3      whines each time it gets badly hurt
  Restless           true   false turns off the blood-moon restlessness
  Howl               false  true adds one howl at dusk the evening before a blood moon
The file is read when the game starts. A wrong name or value is reported in the log and ignored.
Every other public value in the Settings class of DogSenses.cs (in src/DogSenses of the pack's
repository) can be set the same way.

Turning it off
- For good: set <Enabled>false</Enabled> in Settings.xml, or delete the zzzz_DogSenses folder from
  the mods folder of your pack copy (one-click setup: %LOCALAPPDATA%\7dtd-modpack\<release>\mods) and
  run Install.bat in that same folder; Setup-7DTD-Modpack.bat would download a fresh copy with it.
  Deleting it also brings back the dog's frequent wolf calls. Running the pack installer again
  (update or repair) restores the default Settings.xml, and an update brings the folder back, so
  make the change again after each update.
- For one session: F1 console on the host, "dogsenses off" (and "dogsenses on").
- Other console commands (host or server admin): dogsenses status | dogsenses test growl (or whine,
  whimper, uneasy, howl) | dogsenses debug (one log line per decision).

Known limits
- Needs K9Companion (the pack installs it). Without it the DLL does nothing and writes one line to
  the log, and the game also logs one warning that this modlet's entityclasses.xml patch did not
  apply (there is no dog to patch). Both are harmless.
- Host or server only: it runs where the world runs. In co-op every player's adopted dog works, and
  everyone nearby hears it.
- "You have not seen it yet" is an estimate, not your screen: the creature is outside a cone of about
  100 degrees in front of you, behind blocks, or in the dark beyond 12 m (20 m with a light on). Fog
  and rain are not counted.
- The dog only turns to look when it is standing still and not eating, drinking or resting; while it
  walks, K9 Companion steers it and only the growl tells you.
- While the dog is badly hurt or downed, and for a minute after each of its warning sounds, its own
  random calls (including its alert call) are held back.
- The sounds are vanilla wolf sounds played at the dog. How far they carry is set by the game's
  sound settings for those clips.
- In a storm, K9 Companion's own fighting may still go after a storm ghost that walks right up.
- Nothing is saved: after loading a game the dog's growl counts start fresh.
- 1.0.0 passed the pack's code and XML checks; its timings and sounds are first values and may be
  tuned after more play.

1.0.0: first version.
