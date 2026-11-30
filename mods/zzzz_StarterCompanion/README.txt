zzzz_StarterCompanion 1.1.1 (needs K9Companion)
===============================================
A new character is not alone: about 10 seconds after you first spawn, a stray German Shepherd
appears next to you and two chat lines explain what to do. Your starting kit also gets
3 cans of dog food, the K9 collar and 2 cloth bandages (the vanilla kit is kept).

Adopt the dog:  soon. Hold E on it > Offer food > put a can of dog food in > close the window >
                Feed. Do this 3 times (10 s apart), then choose Adopt.
Collar:         hold the collar and right-click the dog.
Heal / revive:  once it is yours, hold a bandage, first aid bandage or first aid kit and
                right-click it. A stray can't be bandaged and zombies may knock it down: adopt
                it early. First aid items heal it about twice their value: first aid bandage
                about 64 HP, kit about 360; a cloth bandage gives it about 24.
Bed:            it only heals by itself while resting at its own bed (about 1 HP every 5 s with
                no threat near). Craft the K9 Dog Bed in the backpack (20 cloth, 10 leather) and
                place it at home, bring the dog close to the clear side of the bed, hold E on the
                dog and choose Home & Care > Assign nearby bed. Use Set home here at your base
                too, so Return home sends it back there.
Orders:         its wheel: Follow me, Stay, Guard me, Guard here, Return home, Track & hunt,
                Search & Store, Go passive / Enable combat (passive = follows you but never
                fights).
                Tip: a fighting dog pulls the zombies it bites onto itself. Choose Go passive
                to sneak through buildings or when you want to fight alone.
Needs:          K9 tracks food and water and walks to its bowls at home, but an empty bowl
                does not weaken it.
Strength:       arrives hurt, at 100 of 200-230 HP; bites for 10 and only starts fights within
                about 6 m (it always defends you within 4.5 m). Zombies, wolves, bears and bandits
                hit it at full strength (its vests soften zombie hits) and it never dies: it is
                downed, and once it is yours you revive it with a bandage. It grows slowly with
                training books and gear (up to 750 HP and a bite of 20).

It happens once per new character (onSelfFirstSpawn), not on respawn and not when a save is
loaded. No dog within a minute of starting a new character (for example after quitting in the
first 10 seconds)? Press F1 and run "k9 spawn" (host only): it spawns an ordinary stray to adopt.
Don't use "k9 spawnmax", which makes a fully trained dog.

Multiplayer: every player who joins the world for the first time should get their own dog. The
event may be started from a joining player's game (allow_client_call), but this has not been
tested with a second player yet. If a friend gets no dog, the host runs "k9 spawn <playerId>".

1.1.0: the dog is spawned as a companion (attack_target false), so the spawn no longer aims it at
you or widens its sight; it keeps its own 6 m. Joining players can start their own dog event
(allow_client_call). Both chat lines are posted after the dog has appeared.

1.1.1: README only: the dog's strength and healing now match zzzz_CompanionBalance 1.4.0 (zombies,
wolves, bears and bandits hit it at full strength; items heal it about twice their value; its bed is
crafted in the backpack and assigned from Home & Care); the orders use the names on its wheel.
