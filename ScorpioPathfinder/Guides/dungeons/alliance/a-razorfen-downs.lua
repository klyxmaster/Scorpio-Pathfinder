ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 3523 "Scourge of the Downs"
  quest 3525 "Extinguishing the Idol"
  quest 3636 "Bring the Light"
  quest 6626 "A Host of Evil"
  quest 96773 "The Coldbringer's Eye"
  npc 1284 "Archbishop Benedictus"
  npc 8516 "Belnistrasz"
  npc 12866 "Myriam Moonsinger"
  npc 20735 "Archmage Lan'dalock"

guide a-razorfen-downs
title: Razorfen Downs (37-43)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 37-43
version: 2

step "About this guide"
  label: dq001
  > Razorfen Downs, levels 37-43. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [A Host of Evil], [Scourge of the Downs], [Extinguishing the Idol], [The Coldbringer's Eye], [Bring the Light].
  > Boss steps need a click after the kill.

step "ACCEPT [A Host of Evil] from Myriam Moonsinger" when quest 6626 is not active and quest 6626 is not completed and level >= 28
  label: dq002
  accept 6626
  goto "The Barrens" 49.01 94.94
  > Kill 8 Razorfen Battleguard, 8 Razorfen Thornweavers, and 8 Death's Head Cultists and return to Myriam Moonsinger near the entrance to Razorfen Downs.

step "ACCEPT [The Coldbringer's Eye] from Archmage Lan'dalock" when quest 96773 is not active and quest 96773 is not completed and level >= 34
  label: dq003
  accept 96773
  goto "Alterac Mountains" 15.40 74.00
  > Recover The Coldbringer's Eye from Razorfen Downs.

step "ACCEPT [Bring the Light] from Archbishop Benedictus" when quest 3636 is not active and quest 3636 is not completed and level >= 39
  label: dq004
  accept 3636
  goto "Stormwind City" 50.31 45.47
  > Archbishop Bendictus wants you to slay Amnennar the Coldbringer in Razorfen Downs.

step "Enter the Razorfen Downs Dungeon with Your Group"
  label: s0001
  enter "Razorfen Downs"
  > Quest items and kills you collect while clearing:
  > [A Host of Evil] Death's Head Cultist
  > [A Host of Evil] Razorfen Battleguard
  > [A Host of Evil] Razorfen Thornweaver
  > [The Coldbringer's Eye] The Coldbringer's Eye

step "ACCEPT [Scourge of the Downs] from Belnistrasz" when quest 3523 is not active and quest 3523 is not completed and level >= 32
  label: dq005
  accept 3523
  > If you agree to aid Belnistrasz, speak with him again and hand the Oathstone he gave you back to him.

step "TURN IN [Scourge of the Downs] to Belnistrasz" when quest 3523 is active
  label: dq006
  turnin 3523

step "ACCEPT [Extinguishing the Idol] from Belnistrasz" when quest 3525 is not active and quest 3525 is not completed and level >= 32 and quest 3523 is completed
  label: dq007
  accept 3525
  > Escort Belnistrasz to the Quilboar's idol in Razorfen Downs.

step "TURN IN [Extinguishing the Idol] to Belnistrasz" when quest 3525 is active
  label: dq008
  turnin 3525

step "KILL Tuten'kash"
  label: s0002
  > Clear the room and ring the gong to begin the encounter.
  > After each wave, you will need to ring the gong again until the boss appears.
  > The tank should face the boss away from the group when it spawns.
  > It's "Web Spray" ability will immobilize any ally in front of it.

step "KILL Mordresh Fire Eye"
  label: s0004
  > Before engaging, clear the enemies around Mordresh.
  > The last pack of skeletons will draw the aggro of the boss.
  > This boss is vulnerable to melee damage.
  > Be sure to interrupt the "Fireball" ability.

step "KILL Glutton"
  label: s0006
  > Have the tank move out of it's "Disease Cloud" ability.
  > Heavy heals will be needed when Glutton enrages.

step "KILL Ragglesnout"
  label: s0008
  > This is a rare mob that may not be available.
  > He will use "Dominate Mind" on a random group member, including the tank or healer.
  > It'll be important to have a back up healer or tank in case this happens.
  > Interrupt his "Heal" ability when possible.

step "KILL Amnennar the Coldbringer"
  label: s0010
  > The tank should tank him facing the tent where he's at.
  > The group should then stack on top of the tank to reduce damage from "Frost Nova".
  > He will summon "Frost Spectres".
  > As soon as one appears, the damage should switch and kill it quickly.

step "KILL Amnennar the Coldbringer for [Bring the Light]" when quest 3636 is active
  label: dq009
  complete 3636

step "KILL Plaguemaw the Rotting"
  label: s0012
  > This is an optional fight.
  > Speak with Belnistrasz to start the event.
  > Waves of enemies will spawn and may require additional off tanks.
  > When Belnistrasz is finished channeling, Plaguemaw the Rotting will spawn.

step "FINISH quest kills and loot from the trash" when quest 6626 is active or quest 96773 is active
  label: dq010
  complete 6626 objective=1 when quest 6626 is active
  complete 6626 objective=2 when quest 6626 is active
  complete 6626 objective=3 when quest 6626 is active
  complete 96773 when quest 96773 is active
  > KILL Razorfen Battleguard [A Host of Evil]
  > KILL Razorfen Thornweaver [A Host of Evil]
  > KILL Death's Head Cultist [A Host of Evil]
  > LOOT The Coldbringer's Eye [The Coldbringer's Eye]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Razorfen Downs" when zone is "Razorfen Downs"
  label: dq011
  leave "Razorfen Downs"
  > Hearth or run out, then hand in your quests.

step "TURN IN [A Host of Evil] to Myriam Moonsinger" when quest 6626 is active and quest 6626 is complete
  label: dq012
  turnin 6626
  goto "The Barrens" 49.01 94.94

step "TURN IN [The Coldbringer's Eye] to Archmage Lan'dalock" when quest 96773 is active and quest 96773 is complete
  label: dq013
  turnin 96773
  goto "Alterac Mountains" 15.40 74.00

step "TURN IN [Bring the Light] to Archbishop Benedictus" when quest 3636 is active and quest 3636 is complete
  label: dq014
  turnin 3636
  goto "Stormwind City" 50.31 45.47
]])
