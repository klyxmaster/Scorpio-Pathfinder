ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1013 "The Book of Ur"
  quest 1014 "Arugal Must Die"
  quest 1098 "Deathstalkers in Shadowfang"
  quest 1740 "The Orb of Soran'ruk"
  npc 1938 "Dalar Dawnweaver"
  npc 1952 "High Executor Hadrec"
  npc 2934 "Keeper Bel'dugur"
  npc 4444 "Deathstalker Vincent"
  npc 6247 "Doan Karhan"

guide h-shadowfang-keep
title: Shadowfang Keep (22-30)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 22-30
version: 2

step "About this guide"
  label: dq001
  > Shadowfang Keep, levels 22-30. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Deathstalkers in Shadowfang], [The Orb of Soran'ruk] (class quest), [The Book of Ur], [Arugal Must Die].
  > Boss steps need a click after the kill.

step "ACCEPT [Deathstalkers in Shadowfang] from High Executor Hadrec" when quest 1098 is not active and quest 1098 is not completed and level >= 18
  label: dq002
  accept 1098
  goto "Silverpine Forest" 43.42 40.86
  > Find the Deathstalker Adamant and Deathstalker Vincent.

step "ACCEPT [Arugal Must Die] from Dalar Dawnweaver" when quest 1014 is not active and quest 1014 is not completed and level >= 18
  label: dq003
  accept 1014
  goto "Silverpine Forest" 44.20 39.81
  > Kill Arugal and bring his head to Dalar Dawnweaver at the Sepulcher.

step "ACCEPT [The Book of Ur] from Keeper Bel'dugur" when quest 1013 is not active and quest 1013 is not completed and level >= 16
  label: dq004
  accept 1013
  goto "Undercity" 53.74 54.46
  > Bring the Book of Ur to Keeper Bel'dugur at the Apothecarium in the Undercity.

step "Enter the Shadowfang Keep Dungeon with Your Group"
  label: s0001
  enter "Shadowfang Keep"
  > Quest items and kills you collect while clearing:
  > [The Book of Ur] The Book of Ur
  > [The Orb of Soran'ruk] Large Soran'ruk Fragment

step "TURN IN [Deathstalkers in Shadowfang] to Deathstalker Vincent" when quest 1098 is active
  label: dq005
  turnin 1098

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

step "LOOT Head of Arugal from Archmage Arugal for [Arugal Must Die]" when quest 1014 is active
  label: dq006
  complete 1014

step "FINISH quest kills and loot from the trash" when quest 1013 is active or quest 1740 is active
  label: dq007
  complete 1740 objective=2 when quest 1740 is active
  complete 1013 when quest 1013 is active
  > LOOT Large Soran'ruk Fragment [The Orb of Soran'ruk]
  > LOOT The Book of Ur [The Book of Ur]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Shadowfang Keep" when zone is "Shadowfang Keep"
  label: dq008
  leave "Shadowfang Keep"
  > Hearth or run out, then hand in your quests.

step "TURN IN [The Orb of Soran'ruk] to Doan Karhan" when quest 1740 is active and quest 1740 is complete
  label: dq009
  turnin 1740
  goto "The Barrens" 49.31 57.21

step "TURN IN [The Book of Ur] to Keeper Bel'dugur" when quest 1013 is active and quest 1013 is complete
  label: dq010
  turnin 1013
  goto "Undercity" 53.74 54.46

step "TURN IN [Arugal Must Die] to Dalar Dawnweaver" when quest 1014 is active and quest 1014 is complete
  label: dq011
  turnin 1014
  goto "Silverpine Forest" 44.20 39.81
]])
