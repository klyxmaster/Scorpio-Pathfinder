ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 174 "Look To The Stars"
  quest 2609 "The Touch of Zanzil"
  quest 2904 "A Fine Mess"
  quest 2924 "Essential Artificials"
  quest 2926 "Gnogaine"
  quest 2927 "The Day After"
  quest 2928 "Gyrodrillmatic Excavationators"
  quest 2929 "The Grand Betrayal"
  quest 2930 "Data Rescue"
  quest 2945 "Grime-Encrusted Ring"
  quest 2947 "Return of the Ring"
  quest 2951 "The Sparklematic 5200!"
  quest 2952 "The Sparklematic 5200!"
  quest 2962 "The Only Cure is More Green Glow"
  quest 4601 "The Sparklematic 5200!"
  quest 4602 "The Sparklematic 5200!"
  quest 4605 "The Sparklematic 5200!"
  quest 4606 "The Sparklematic 5200!"
  npc 276 "Viktori Prism'Antras"
  npc 1268 "Ozzie Togglevolt"
  npc 6169 "Klockmort Spannerspan"
  npc 6579 "Shoni the Shilent"
  npc 6826 "Talvash del Kissel"
  npc 7207 "Doc Mixilpixil"
  npc 7850 "Kernobee"
  npc 7853 "Scooty"
  npc 7937 "High Tinker Mekkatorque"
  npc 7950 "Master Mechanic Castpipe"
  item 9326 "Grime-Encrusted Ring"

guide a-gnomeregan
title: Gnomeregan (29-38)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 29-38
version: 2

step "About this guide"
  label: dq001
  > Gnomeregan, levels 29-38. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [The Touch of Zanzil] (class quest), [Look To The Stars], [Gnogaine], [A Fine Mess], [Essential Artificials], [Gyrodrillmatic Excavationators], [Data Rescue], [The Sparklematic 5200!], [The Sparklematic 5200!], [The Only Cure is More Green Glow], [The Sparklematic 5200!], [The Sparklematic 5200!], [The Sparklematic 5200!], [The Sparklematic 5200!], [Grime-Encrusted Ring], [Return of the Ring], [The Grand Betrayal].
  > Boss steps need a click after the kill.

step "ACCEPT [Look To The Stars] from Viktori Prism'Antras" when quest 174 is not active and quest 174 is not completed and level >= 20
  label: dq002
  accept 174
  goto "Duskwood" 79.80 48.02
  > Viktori Prism'Antras of Darkshire wants you to bring him a bronze tube.

step "ACCEPT [Essential Artificials] from Klockmort Spannerspan" when quest 2924 is not active and quest 2924 is not completed and level >= 24
  label: dq003
  accept 2924
  goto "Ironforge" 67.92 46.10
  > Bring 12 Essential Artificials to Klockmort Spannerspan in Ironforge.

step "ACCEPT [Data Rescue] from Master Mechanic Castpipe" when quest 2930 is not active and quest 2930 is not completed and level >= 25
  label: dq004
  accept 2930
  goto "Ironforge" 69.83 48.10
  > Bring a Prismatic Punch Card to Master Mechanic Castpipe in Ironforge.

step "ACCEPT [The Grand Betrayal] from High Tinker Mekkatorque" when quest 2929 is not active and quest 2929 is not completed and level >= 25
  label: dq005
  accept 2929
  goto "Ironforge" 68.75 48.97
  > Venture to Gnomeregan and kill Mekgineer Thermaplugg. Return to High Tinker Mekkatorque when the task is complete.

step "ACCEPT [Gyrodrillmatic Excavationators] from Shoni the Shilent" when quest 2928 is not active and quest 2928 is not completed and level >= 20
  label: dq006
  accept 2928
  goto "Stormwind City" 62.63 34.11
  > Bring twenty-four Robo-mechanical Guts to Shoni in Stormwind.

step "ACCEPT [Gnogaine] from Ozzie Togglevolt" when quest 2926 is not active and quest 2926 is not completed and level >= 20 and quest 2927 is completed
  label: dq007
  accept 2926
  goto "Dun Morogh" 45.89 49.39
  > Needs the earlier quest [The Day After] done first. This step stays hidden until then.
  > Use the Empty Leaden Collection Phial on Irradiated Invaders or Irradiated Pillagers to collect radioactive fallout. Once it is full, take it back to Ozzie Togglevolt in Kharanos.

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
  > [Data Rescue] Prismatic Punch Card
  > [Essential Artificials] Essential Artificial
  > [Gnogaine] Full Leaden Collection Phial
  > [Gyrodrillmatic Excavationators] Robo-mechanical Guts
  > [The Only Cure is More Green Glow] High Potency Radioactive Fallout
  > [The Sparklematic 5200!] Grime-Encrusted Object

step "ACCEPT [A Fine Mess] from Kernobee" when quest 2904 is not active and quest 2904 is not completed and level >= 24
  label: dq008
  accept 2904
  > Escort Kernobee to the Clockwerk Run exit and then report to Scooty in Booty Bay.

step "ACCEPT [The Sparklematic 5200!] from The Sparklematic 5200" when quest 2951 is not active and quest 2951 is not completed and level >= 25
  label: dq009
  accept 2951
  > Insert a Grime-Encrusted Item into the Sparklematic 5200, and be sure to have three silver coins to start the machine.

step "ACCEPT [The Sparklematic 5200!] from The Sparklematic 5200" when quest 2952 is not active and quest 2952 is not completed and level >= 25 and quest 2951 is completed
  label: dq010
  accept 2952

step "TURN IN [The Sparklematic 5200!] to The Sparklematic 5200" when quest 2952 is active
  label: dq011
  turnin 2952

step "ACCEPT [The Sparklematic 5200!] from The Sparklematic 5200" when quest 4601 is not active and quest 4601 is not completed and level >= 25
  label: dq012
  accept 4601
  > Insert a Grime-Encrusted Item into the Sparklematic 5200, and be sure to have three silver coins to start the machine.

step "ACCEPT [The Sparklematic 5200!] from The Sparklematic 5200" when quest 4602 is not active and quest 4602 is not completed and level >= 25
  label: dq013
  accept 4602
  > Insert a Grime-Encrusted Item into the Sparklematic 5200, and be sure to have three silver coins to start the machine.

step "ACCEPT [The Sparklematic 5200!] from The Sparklematic 5200" when quest 4605 is not active and quest 4605 is not completed and level >= 25 and quest 4601 is completed
  label: dq014
  accept 4605

step "TURN IN [The Sparklematic 5200!] to The Sparklematic 5200" when quest 4605 is active
  label: dq015
  turnin 4605

step "ACCEPT [The Sparklematic 5200!] from The Sparklematic 5200" when quest 4606 is not active and quest 4606 is not completed and level >= 25 and quest 4602 is completed
  label: dq016
  accept 4606

step "TURN IN [The Sparklematic 5200!] to The Sparklematic 5200" when quest 4606 is active
  label: dq017
  turnin 4606

step "TURN IN [Grime-Encrusted Ring] to The Sparklematic 5200" when quest 2945 is active
  label: dq018
  turnin 2945

step "ACCEPT [Return of the Ring] from The Sparklematic 5200" when quest 2947 is not active and quest 2947 is not completed and level >= 28 and quest 2945 is completed
  label: dq019
  accept 2947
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

step "LOOT Bronze Tube from Crowd Pummeler 9-60 for [The Touch of Zanzil]" when quest 2609 is active
  label: dq020
  complete 2609 objective=3

step "LOOT Bronze Tube from Crowd Pummeler 9-60 for [Look To The Stars]" when quest 174 is active
  label: dq021
  complete 174

step "KILL Dark Iron Ambassador"
  label: s0014
  > This is a rare mob that may not be available.
  > Click the line below to continue.

step "KILL Mekgineer Thermaplugg"
  label: s0016
  > For this encounter, the DPS in the group should focus down "Walking Bombs" as they close in on the group.
  > Other than that, kill Thermaplugg in between them.

step "KILL Mekgineer Thermaplugg for [The Grand Betrayal]" when quest 2929 is active
  label: dq022
  complete 2929

step "FINISH quest kills and loot from the trash" when quest 2924 is active or quest 2926 is active or quest 2928 is active or quest 2930 is active or quest 2951 is active or quest 2962 is active or quest 4601 is active or quest 4602 is active
  label: dq023
  complete 2926 when quest 2926 is active
  complete 2924 when quest 2924 is active
  complete 2928 when quest 2928 is active
  complete 2930 when quest 2930 is active
  complete 2951 when quest 2951 is active
  complete 2962 when quest 2962 is active
  complete 4601 when quest 4601 is active
  complete 4602 when quest 4602 is active
  > LOOT Full Leaden Collection Phial [Gnogaine]
  > LOOT Essential Artificial [Essential Artificials]
  > LOOT Robo-mechanical Guts [Gyrodrillmatic Excavationators]
  > LOOT Prismatic Punch Card [Data Rescue]
  > LOOT Grime-Encrusted Object [The Sparklematic 5200!]
  > LOOT High Potency Radioactive Fallout [The Only Cure is More Green Glow]
  > LOOT Grime-Encrusted Object [The Sparklematic 5200!]
  > LOOT Grime-Encrusted Object [The Sparklematic 5200!]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "TURN IN [The Sparklematic 5200!] to The Sparklematic 5200" when quest 2951 is active and quest 2951 is complete
  label: dq024
  turnin 2951

step "TURN IN [The Sparklematic 5200!] to The Sparklematic 5200" when quest 4601 is active and quest 4601 is complete
  label: dq025
  turnin 4601

step "TURN IN [The Sparklematic 5200!] to The Sparklematic 5200" when quest 4602 is active and quest 4602 is complete
  label: dq026
  turnin 4602

step "ACCEPT [Grime-Encrusted Ring] from Grime-Encrusted Ring" when quest 2945 is not active and quest 2945 is not completed and level >= 28 and item 9326 >= 1
  label: dq027
  accept 2945
  > Use the Grime-Encrusted Ring from your bags to start this quest.
  > Figure out a way to remove the grime from the Grime-Encrusted Ring.

step "Leave Gnomeregan" when zone is "Gnomeregan"
  label: dq028
  leave "Gnomeregan"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Gyrodrillmatic Excavationators] to Shoni the Shilent" when quest 2928 is active and quest 2928 is complete
  label: dq029
  turnin 2928
  goto "Stormwind City" 62.63 34.11

step "TURN IN [The Touch of Zanzil] to Doc Mixilpixil" when quest 2609 is active and quest 2609 is complete
  label: dq030
  turnin 2609
  goto "Stormwind City" 80.06 69.90

step "TURN IN [Look To The Stars] to Viktori Prism'Antras" when quest 174 is active and quest 174 is complete
  label: dq031
  turnin 174
  goto "Duskwood" 79.80 48.02

step "TURN IN [Gnogaine] to Ozzie Togglevolt" when quest 2926 is active and quest 2926 is complete
  label: dq032
  turnin 2926
  goto "Dun Morogh" 45.89 49.39

step "TURN IN [A Fine Mess] to Scooty" when quest 2904 is active
  label: dq033
  turnin 2904
  goto "Stranglethorn Vale" 27.60 77.48

step "TURN IN [The Grand Betrayal] to High Tinker Mekkatorque" when quest 2929 is active and quest 2929 is complete
  label: dq034
  turnin 2929
  goto "Ironforge" 68.75 48.97

step "TURN IN [Data Rescue] to Master Mechanic Castpipe" when quest 2930 is active and quest 2930 is complete
  label: dq035
  turnin 2930
  goto "Ironforge" 69.83 48.10

step "TURN IN [Essential Artificials] to Klockmort Spannerspan" when quest 2924 is active and quest 2924 is complete
  label: dq036
  turnin 2924
  goto "Ironforge" 67.92 46.10

step "TURN IN [Return of the Ring] to Talvash del Kissel" when quest 2947 is active
  label: dq037
  turnin 2947
  goto "Ironforge" 36.38 3.61

step "ACCEPT [The Only Cure is More Green Glow] from Ozzie Togglevolt" when quest 2962 is not active and quest 2962 is not completed and level >= 20 and quest 2926 is completed
  label: dq038
  accept 2962
  goto "Dun Morogh" 45.89 49.39
  > Travel to Gnomeregan and bring back High Potency Radioactive Fallout. Be warned, the fallout is unstable and will collapse rather quickly.
  > You finish this one on your next run through Gnomeregan.

step "TURN IN [The Only Cure is More Green Glow] to Ozzie Togglevolt" when quest 2962 is active and quest 2962 is complete
  label: dq039
  turnin 2962
  goto "Dun Morogh" 45.89 49.39
]])
