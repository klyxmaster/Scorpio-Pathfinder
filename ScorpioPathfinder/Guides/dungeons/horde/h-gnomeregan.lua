ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 2841 "Rig Wars"
  quest 2904 "A Fine Mess"
  quest 2945 "Grime-Encrusted Ring"
  quest 2949 "Return of the Ring"
  quest 2951 "The Sparklematic 5200!"
  quest 2952 "The Sparklematic 5200!"
  quest 4601 "The Sparklematic 5200!"
  quest 4602 "The Sparklematic 5200!"
  quest 4605 "The Sparklematic 5200!"
  quest 4606 "The Sparklematic 5200!"
  npc 3412 "Nogg"
  npc 7850 "Kernobee"
  npc 7853 "Scooty"
  item 9326 "Grime-Encrusted Ring"

guide h-gnomeregan
title: Gnomeregan (29-38)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 29-38
version: 2

step "About this guide"
  label: dq001
  > Gnomeregan, levels 29-38. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [A Fine Mess], [The Sparklematic 5200!], [The Sparklematic 5200!], [The Sparklematic 5200!], [The Sparklematic 5200!], [The Sparklematic 5200!], [The Sparklematic 5200!], [Grime-Encrusted Ring], [Return of the Ring], [Rig Wars].
  > Boss steps need a click after the kill.

step "ACCEPT [Rig Wars] from Nogg" when quest 2841 is not active and quest 2841 is not completed and level >= 25
  label: dq002
  accept 2841
  goto "Orgrimmar" 75.99 25.41
  > Retrieve the Rig Blueprints and Thermaplugg's Safe Combination from Gnomeregan and bring them to Nogg in Orgrimmar.

step "Enter the building"
  label: s0001
  goto "Dun Morogh" 24.29 39.77 radius=7

step "Ride the elevator down"
  label: s0002
  goto "Dun Morogh" 23.41 39.21 radius=10

step "Follow the path"
  label: s0003
  goto "Dun Morogh" 21.98 36.73 radius=10

step "Follow the path"
  label: s0004
  goto "Dun Morogh" 19.93 36.02 radius=10

step "Enter the Gnomeregan Dungeon with Your Group"
  label: s0005
  enter "Gnomeregan"
  > Quest items and kills you collect while clearing:
  > [Rig Wars] Rig Blueprints
  > [The Sparklematic 5200!] Grime-Encrusted Object

step "ACCEPT [A Fine Mess] from Kernobee" when quest 2904 is not active and quest 2904 is not completed and level >= 24
  label: dq003
  accept 2904
  > Escort Kernobee to the Clockwerk Run exit and then report to Scooty in Booty Bay.

step "ACCEPT [The Sparklematic 5200!] from The Sparklematic 5200" when quest 2951 is not active and quest 2951 is not completed and level >= 25
  label: dq004
  accept 2951
  > Insert a Grime-Encrusted Item into the Sparklematic 5200, and be sure to have three silver coins to start the machine.

step "ACCEPT [The Sparklematic 5200!] from The Sparklematic 5200" when quest 2952 is not active and quest 2952 is not completed and level >= 25 and quest 2951 is completed
  label: dq005
  accept 2952

step "TURN IN [The Sparklematic 5200!] to The Sparklematic 5200" when quest 2952 is active
  label: dq006
  turnin 2952

step "ACCEPT [The Sparklematic 5200!] from The Sparklematic 5200" when quest 4601 is not active and quest 4601 is not completed and level >= 25
  label: dq007
  accept 4601
  > Insert a Grime-Encrusted Item into the Sparklematic 5200, and be sure to have three silver coins to start the machine.

step "ACCEPT [The Sparklematic 5200!] from The Sparklematic 5200" when quest 4602 is not active and quest 4602 is not completed and level >= 25
  label: dq008
  accept 4602
  > Insert a Grime-Encrusted Item into the Sparklematic 5200, and be sure to have three silver coins to start the machine.

step "ACCEPT [The Sparklematic 5200!] from The Sparklematic 5200" when quest 4605 is not active and quest 4605 is not completed and level >= 25 and quest 4601 is completed
  label: dq009
  accept 4605

step "TURN IN [The Sparklematic 5200!] to The Sparklematic 5200" when quest 4605 is active
  label: dq010
  turnin 4605

step "ACCEPT [The Sparklematic 5200!] from The Sparklematic 5200" when quest 4606 is not active and quest 4606 is not completed and level >= 25 and quest 4602 is completed
  label: dq011
  accept 4606

step "TURN IN [The Sparklematic 5200!] to The Sparklematic 5200" when quest 4606 is active
  label: dq012
  turnin 4606

step "TURN IN [Grime-Encrusted Ring] to The Sparklematic 5200" when quest 2945 is active
  label: dq013
  turnin 2945

step "ACCEPT [Return of the Ring] from The Sparklematic 5200" when quest 2949 is not active and quest 2949 is not completed and level >= 28 and quest 2945 is completed
  label: dq014
  accept 2949
  > You may either keep the ring, or you may find the person responsible for the imprint and engravings on the inside of the band.

step "KILL Grubbis"
  label: s0006
  > This boss spawns from an event started by "Blastmaster Emi Shortfuse".
  > She will trigger an explosive tha twill cause mobs to spawn from a cave.
  > Grubbis will eventually spawn.

step "KILL Viscous Fallout"
  label: s0008
  > Before engaging in this encounter, it is recommended that you clear the trash in the room.
  > After that, the fight itself is simple.

step "KILL Electrocutioner 6000"
  label: s0010
  > This encounter is standard.
  > DPS the boss down and move on.

step "KILL Crowd Pummeler 9-60"
  label: s0012
  > For this encounter, place the groups back against the wall to avoid being knocked off the ledge.

step "KILL Dark Iron Ambassador"
  label: s0014
  > This is a rare mob that may not be available.
  > Click the line below to continue.

step "KILL Mekgineer Thermaplugg"
  label: s0016
  > For this encounter, the DPS in the group should focus down "Walking Bombs" as they close in on the group.
  > Other than that, kill Thermaplugg in between them.

step "LOOT Thermaplugg's Safe Combination from Mekgineer Thermaplugg for [Rig Wars]" when quest 2841 is active
  label: dq015
  complete 2841 objective=2

step "FINISH quest kills and loot from the trash" when quest 2841 is active or quest 2951 is active or quest 4601 is active or quest 4602 is active
  label: dq016
  complete 2951 when quest 2951 is active
  complete 4601 when quest 4601 is active
  complete 4602 when quest 4602 is active
  complete 2841 objective=1 when quest 2841 is active
  > LOOT Grime-Encrusted Object [The Sparklematic 5200!]
  > LOOT Grime-Encrusted Object [The Sparklematic 5200!]
  > LOOT Grime-Encrusted Object [The Sparklematic 5200!]
  > LOOT Rig Blueprints [Rig Wars]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "TURN IN [The Sparklematic 5200!] to The Sparklematic 5200" when quest 2951 is active and quest 2951 is complete
  label: dq017
  turnin 2951

step "TURN IN [The Sparklematic 5200!] to The Sparklematic 5200" when quest 4601 is active and quest 4601 is complete
  label: dq018
  turnin 4601

step "TURN IN [The Sparklematic 5200!] to The Sparklematic 5200" when quest 4602 is active and quest 4602 is complete
  label: dq019
  turnin 4602

step "ACCEPT [Grime-Encrusted Ring] from Grime-Encrusted Ring" when quest 2945 is not active and quest 2945 is not completed and level >= 28 and item 9326 >= 1
  label: dq020
  accept 2945
  > Use the Grime-Encrusted Ring from your bags to start this quest.
  > Figure out a way to remove the grime from the Grime-Encrusted Ring.

step "Leave Gnomeregan" when zone is "Gnomeregan"
  label: dq021
  leave "Gnomeregan"
  > Hearth or run out, then hand in your quests.

step "TURN IN [A Fine Mess] to Scooty" when quest 2904 is active
  label: dq022
  turnin 2904
  goto "Stranglethorn Vale" 27.60 77.48

step "TURN IN [Return of the Ring] to Nogg" when quest 2949 is active
  label: dq023
  turnin 2949
  goto "Orgrimmar" 75.99 25.41

step "TURN IN [Rig Wars] to Nogg" when quest 2841 is active and quest 2841 is complete
  label: dq024
  turnin 2841
  goto "Orgrimmar" 75.99 25.41
]])
