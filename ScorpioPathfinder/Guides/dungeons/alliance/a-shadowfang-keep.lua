ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1654 "The Test of Righteousness"
  quest 1740 "The Orb of Soran'ruk"
  npc 6181 "Jordan Stilwell"
  npc 6247 "Doan Karhan"

guide a-shadowfang-keep
title: Shadowfang Keep (22-30)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 22-30
version: 2

step "About this guide"
  label: dq001
  > Shadowfang Keep, levels 22-30. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [The Test of Righteousness] (class quest), [The Orb of Soran'ruk] (class quest).
  > Boss steps need a click after the kill.

step "Enter the Shadowfang Keep Dungeon with Your Group"
  label: s0001
  enter "Shadowfang Keep"
  > Quest items and kills you collect while clearing:
  > [The Orb of Soran'ruk] Large Soran'ruk Fragment
  > [The Test of Righteousness] Jordan's Smithing Hammer

step "KILL Rethilgore"
  label: s0002
  > This is a straight forward encounter, with his only ability being "Soul Drain"
  > It will immobilize the target and gain health while casting it.

step "KILL Shadow Charger"
  label: s0004
  > Pulling one of the 3 horses in the stable will pull all 3.
  > Use CC on at least one of the horses if possible as they deal high damage.
  > Focus them down one at a time.
  > Make sure your healer is prepared for the enounter before starting.

step "KILL Razorclaw the Butcher"
  label: s0006
  > Clear the room before starting the encounter.
  > The fight itself is a simple enough.

step "KILL Baron Silverlaine"
  label: s0008
  > Healers will need to watch for the "Veil of Shadow" ability when it is cast.
  > If you have a hybrid class in your group, support the healer when this ability goes off.
  > Veil of Shadows will reduce incoming healing by 75%.

step "KILL Commander Springvale"
  label: s0010
  > This encounter starts with two adds.
  > Start by focus DPSing the Haunted Servitor.
  > You can either kill the Wailing Guardsman next, or have a Warlock or Hunter pet Off-tank it.

step "KILL Odo the Blindwatcher"
  label: s0012
  > This encounter starts with two adds.
  > They have the "Disarm" and "Cleave" abilities, so be sure to keep them away from the group as a tank.
  > You can use CC or focus DPS them down quickly.

step "KILL Deathsworn Captain"
  label: s0014
  > This is a rare mob that may not be available.
  > The tank should keep this boss 10 yards away from the group to avoid the AoE Silence it uses.

step "KILL Fenrus the Devourer"
  label: s0016
  > This boss has a dot ability and is otherwise simple.

step "KILL Wolf Master Nados"
  label: s0018
  > In the he room where this encounter takes place, there are 4 adds that should be killed beforehand.
  > During the fight, he will summon additional Worg that should be killed.

step "KILL Archmage Arugal"
  label: s0020
  > For this encounter, you will want to have ranged DPS and Healers stand at the platform you entered the room in.
  > As the encounter progresses, Arugal will teleport around the room.
  > His standard attack, "Shadow Bolt" hits very hard.

step "FINISH quest kills and loot from the trash" when quest 1654 is active or quest 1740 is active
  label: dq002
  complete 1654 objective=3 when quest 1654 is active
  complete 1740 objective=2 when quest 1740 is active
  > LOOT Jordan's Smithing Hammer [The Test of Righteousness]
  > LOOT Large Soran'ruk Fragment [The Orb of Soran'ruk]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Shadowfang Keep" when zone is "Shadowfang Keep"
  label: dq003
  leave "Shadowfang Keep"
  > Hearth or run out, then hand in your quests.

step "TURN IN [The Test of Righteousness] to Jordan Stilwell" when quest 1654 is active and quest 1654 is complete
  label: dq004
  turnin 1654
  goto "Dun Morogh" 52.49 36.92

step "TURN IN [The Orb of Soran'ruk] to Doan Karhan" when quest 1740 is active and quest 1740 is complete
  label: dq005
  turnin 1740
  goto "The Barrens" 49.31 57.21
]])
