ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 3341 "Bring the End"
  quest 3523 "Scourge of the Downs"
  quest 3525 "Extinguishing the Idol"
  quest 6522 "An Unholy Alliance"
  quest 6626 "A Host of Evil"
  quest 97196 "The Coldbringer's Eye"
  npc 2308 "Andrew Brownell"
  npc 2425 "Varimathras"
  npc 8516 "Belnistrasz"
  npc 12866 "Myriam Moonsinger"
  npc 264078 "Sutara Plainstalker"
  item 17008 "Small Scroll"

guide h-razorfen-downs
title: Razorfen Downs (37-43)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 37-43
version: 2

step "About this guide"
  label: dq001
  > Razorfen Downs, levels 37-43. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [A Host of Evil], [An Unholy Alliance], [Scourge of the Downs], [Extinguishing the Idol], [The Coldbringer's Eye], [Bring the End].
  > Boss steps need a click after the kill.

step "ACCEPT [A Host of Evil] from Myriam Moonsinger" when quest 6626 is not active and quest 6626 is not completed and level >= 28
  label: dq002
  accept 6626
  goto "The Barrens" 49.01 94.94
  > Kill 8 Razorfen Battleguard, 8 Razorfen Thornweavers, and 8 Death's Head Cultists and return to Myriam Moonsinger near the entrance to Razorfen Downs.

step "ACCEPT [Bring the End] from Andrew Brownell" when quest 3341 is not active and quest 3341 is not completed and level >= 37
  label: dq003
  accept 3341
  goto "Undercity" 74.05 33.31
  > Andrew Brownell wants you to kill Amnennar the Coldbringer and return his skull.

step "ACCEPT [The Coldbringer's Eye] from Sutara Plainstalker" when quest 97196 is not active and quest 97196 is not completed and level >= 34
  label: dq004
  accept 97196
  > Recover The Coldbringer's Eye from Razorfen Downs.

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
  > Its "Web Spray" ability will immobilize any ally in front of it.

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

step "LOOT Skull of the Coldbringer from Amnennar the Coldbringer for [Bring the End]" when quest 3341 is active
  label: dq009
  complete 3341

step "KILL Plaguemaw the Rotting"
  label: s0012
  > This is an optional fight.
  > Speak with Belnistrasz to start the event.
  > Waves of enemies will spawn and may require additional off tanks.
  > When Belnistrasz is finished channeling, Plaguemaw the Rotting will spawn.

step "FINISH quest kills and loot from the trash" when quest 6626 is active or quest 97196 is active
  label: dq010
  complete 6626 objective=1 when quest 6626 is active
  complete 6626 objective=2 when quest 6626 is active
  complete 6626 objective=3 when quest 6626 is active
  complete 97196 when quest 97196 is active
  > KILL Razorfen Battleguard [A Host of Evil]
  > KILL Razorfen Thornweaver [A Host of Evil]
  > KILL Death's Head Cultist [A Host of Evil]
  > LOOT The Coldbringer's Eye [The Coldbringer's Eye]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "ACCEPT [An Unholy Alliance] from Small Scroll" when quest 6522 is not active and quest 6522 is not completed and level >= 28 and item 17008 >= 1
  label: dq011
  accept 6522
  > Use the Small Scroll from your bags to start this quest.
  > Take the Small Scroll to Varimathras in the Undercity.

step "Leave Razorfen Downs" when zone is "Razorfen Downs"
  label: dq012
  leave "Razorfen Downs"
  > Hearth or run out, then hand in your quests.

step "TURN IN [A Host of Evil] to Myriam Moonsinger" when quest 6626 is active and quest 6626 is complete
  label: dq013
  turnin 6626
  goto "The Barrens" 49.01 94.94

step "TURN IN [An Unholy Alliance] to Varimathras" when quest 6522 is active
  label: dq014
  turnin 6522
  goto "Undercity" 56.25 92.20

step "TURN IN [Bring the End] to Andrew Brownell" when quest 3341 is active and quest 3341 is complete
  label: dq015
  turnin 3341
  goto "Undercity" 74.05 33.31

step "TURN IN [The Coldbringer's Eye] to Sutara Plainstalker" when quest 97196 is active and quest 97196 is complete
  label: dq016
  turnin 97196
]])
