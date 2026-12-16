ScorpioPathfinder.LoadBundled([[
format 2
names
  item 5456 "Divining Scroll"
  item 12220 "Intact Elemental Bracer"
  quest 1026 "Raene's Cleansing"
  quest 1140 "The Tower of Althalaxx"
  quest 990 "Trek to Ashenvale"
  quest 1056 "Journey to Stonetalon Peak"
  quest 967 "The Tower of Althalaxx"
  quest 970 "The Tower of Althalaxx"
  quest 973 "The Tower of Althalaxx"
  quest 976 "Supplies to Auberdine"
  quest 991 "Raene's Cleansing"
  quest 1009 "Ruuzel"
  quest 1017 "Mage Summoner"
  quest 1023 "Raene's Cleansing"
  quest 1024 "Raene's Cleansing"
  quest 1070 "On Guard in Stonetalon"
  zone 1440 "Ashenvale"
  zone 1413 "The Barrens"
  quest 945 "Therylune's Escape"
  quest 1007 "The Ancient Statuette"
  quest 1008 "The Zoram Strand"
  quest 1010 "Bathran's Hair"
  quest 1016 "Elemental Bracers"
  quest 1020 "Orendil's Cure"
  quest 1025 "An Aggressive Defense"
  quest 1033 "Elune's Tear"
  quest 1034 "The Ruins of Stardust"
  quest 1054 "Culling the Threat"
  quest 1134 "Pridewings of Stonetalon"
  quest 86757 "Slowing the Orc Advance"
  quest 98027 "Gleaming Crescent Necklace"

guide a-11-ashenvale
title: Chapter 11: Ashenvale, Visit 1 (21-24)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 21-24
version: 12
next: a-12-stonetalon

step "TURN IN [The Tower of Althalaxx] to Delgren the Purifier." when quest 967 is active
  label: book0525
  goto "Ashenvale" 26.2 38.7 radius=20 optional
  note: Circuit 1 | Maestra's Post and the northern quest loop.
  turnin 967

step "ACCEPT [The Tower of Althalaxx] from Delgren the Purifier." when (quest 970 is not completed and quest 970 is not active) and quest 967 is completed
  label: book0526
  goto "Ashenvale" 26.2 38.7 radius=20 optional
  accept 970

step "ACCEPT [Bathran's Hair] from Orendil Broadleaf." when quest 1010 is not completed and quest 1010 is not active
  label: book0527
  goto "Ashenvale" 26.4 38.6 radius=20 optional
  accept 1010

step "Bathran's Hair and nearby quests" when (quest 1010 is active) or (quest 970 is active)
  label: grouped_book0528
  goto "Ashenvale" 31.6 22.9 radius=20 optional when quest 1010 is active
  complete 1010 objective="Bathran's Hair" when quest 1010 is active
  > LOOT 5 Bathran's Hair from Plant Bundle
  goto "Ashenvale" 31.3 30.4 radius=20 optional when quest 970 is active
  complete 970 when quest 970 is active
  > KILL Dark Strand Cultists, Adepts and Enforcers at Ordil'Aran (31.3, 30.4) until you have a Glowing Soul Gem
  note: Low drop rate; the kills count toward leveling XP. Farm here until the gem drops; do not travel to the actual tower in Darkshore.

step "TURN IN [Bathran's Hair] to Orendil Broadleaf." when (quest 1010 is active) and quest 1010 is complete
  label: book0530
  goto "Ashenvale" 26.4 38.6 radius=20 optional
  turnin 1010

step "ACCEPT [Orendil's Cure] from Orendil Broadleaf." when (quest 1020 is not completed and quest 1020 is not active) and quest 1010 is completed
  label: book0531
  goto "Ashenvale" 26.4 38.6 radius=20 optional
  accept 1020

step "TURN IN [The Tower of Althalaxx] to Delgren the Purifier." when (quest 970 is active) and quest 970 is complete
  label: book0532
  goto "Ashenvale" 26.2 38.7 radius=20 optional
  turnin 970

step "ACCEPT [The Tower of Althalaxx] from Delgren the Purifier." when (quest 973 is not completed and quest 973 is not active) and quest 970 is completed
  label: book0533
  goto "Ashenvale" 26.2 38.7 radius=20 optional
  accept 973

step "TAKE FP Daelyshia, Astranaar (34.4, 48.0)."
  label: book0534
  goto "Ashenvale" 34.4 48.0 radius=20 optional
  note: Circuit 2 | Astranaar pickups; bind hearth here.
  taxi "Astranaar"

step "ACCEPT [The Zoram Strand] from Shindrell Swiftfire." when quest 1008 is not completed and quest 1008 is not active
  label: book0539
  goto "Ashenvale" 34.7 48.8 radius=20 optional
  accept 1008

step "ACCEPT [On Guard in Stonetalon] from Sentinel Thenysil. Carry to Kaela Shadowspear (Stonetalon, Chapter 12)." when level >= 17 and quest 1070 is not completed and quest 1070 is not active
  label: book0540
  goto "Ashenvale" 34.9 49.8 radius=20 optional
  accept 1070

step "ACCEPT [Journey to Stonetalon Peak] from Faldreas Goeth'Shael." when level >= 18 and quest 1056 is not completed and quest 1056 is not active
  label: spf11_1056_accept
  goto "Ashenvale" 35.76 49.10 radius=20 optional
  accept 1056
  note: Carry this to Keeper Albagorm at Stonetalon Peak. The route reaches him in Chapter 12.

step "SET HEARTH Make Astranaar your home with Innkeeper Kimlya (37.0, 49.2)."
  label: book0535
  goto "Ashenvale" 37.0 49.2 radius=20 optional
  hearth set="Astranaar"

step "TURN IN [Trek to Ashenvale] to Raene Wolfrunner." when quest 990 is active
  label: spf16_t990
  goto "Ashenvale" 36.62 49.58 radius=20 optional
  turnin 990

step "ACCEPT [Raene's Cleansing] from Raene Wolfrunner." when quest 991 is not completed and quest 991 is not active
  label: book0538
  goto "Ashenvale" 36.6 49.6 radius=20 optional
  accept 991

step "ACCEPT [Culling the Threat] from Raene Wolfrunner. [CAREFUL  -  Dal Bloodclaw, level 25]" when quest 1054 is not completed and quest 1054 is not active
  label: book0573
  goto "Ashenvale" 36.6 49.6 radius=20 optional
  accept 1054

step "TURN IN [Orendil's Cure] to Pelturas Whitemoon." when quest 1020 is active
  label: book0536
  goto "Ashenvale" 37.4 51.8 radius=20 optional
  turnin 1020

step "ACCEPT [Elune's Tear] from Pelturas Whitemoon." when (quest 1033 is not completed and quest 1033 is not active) and quest 1020 is completed
  label: book0537
  goto "Ashenvale" 37.4 51.8 radius=20 optional
  accept 1033

step "LOOT 1 Elune's Tear from Elune's Tear around (46.4, 46.4) for [Elune's Tear]." when quest 1033 is active
  label: book0558
  goto "Ashenvale" 46.4 46.4 radius=20 optional
  note: Collect Elune's Tear and return to Pelturas before the western circuit.
  complete 1033 objective="Elune's Tear"

step "TURN IN [Elune's Tear] to Pelturas Whitemoon." when (quest 1033 is active) and quest 1033 is complete
  label: book0570
  goto "Ashenvale" 37.4 51.8 radius=20 optional
  turnin 1033

step "ACCEPT [The Ruins of Stardust] from Pelturas Whitemoon." when (quest 1034 is not completed and quest 1034 is not active) and quest 1033 is completed
  label: book0571
  goto "Ashenvale" 37.4 51.8 radius=20 optional
  accept 1034

step "LOOT 5 Handful of Stardust from Stardust Covered Bush around (33.4, 67.6) for [The Ruins of Stardust]." when quest 1034 is active
  label: book0575
  goto "Ashenvale" 33.4 67.6 radius=20 optional
  complete 1034 objective="Handful of Stardust"

step "KILL Ilkrud Magthrull around (25.3, 60.7) until you have 1 Ilkrud Magthrull's Tome for [The Tower of Althalaxx]." when quest 973 is active
  label: book0576
  goto "Ashenvale" 25.3 60.7 radius=20 optional
  complete 973
  note: Approach Fire Scar Shrine from the east. Pull the two Felslayers separately before fighting Ilkrud.

step "TURN IN [Therylune's Escape] to Therysil." when quest 945 is active and quest 945 is complete
  label: book0544
  goto "Ashenvale" 22.6 51.9 radius=20 optional
  note: Circuit 3 | Stardust, Fire Scar Shrine, Therysil, Teronis, Maestra's Post and Zoram Strand.
  turnin 945

step "TURN IN [Raene's Cleansing] to Teronis' Corpse." when quest 991 is active
  label: book0541
  goto "Ashenvale" 20.3 42.3 radius=20 optional
  turnin 991

step "ACCEPT [Raene's Cleansing] from Teronis' Corpse." when (quest 1023 is not completed and quest 1023 is not active) and quest 991 is completed
  label: book0542
  goto "Ashenvale" 20.3 42.3 radius=20 optional
  accept 1023

step "KILL Saltspittle Puddlejumper / Saltspittle Warrior / Saltspittle Muckdweller around (20.3, 42.6) until you have 1 Glowing Gem for [Raene's Cleansing]." when quest 1023 is active
  label: book0543
  goto "Ashenvale" 20.3 42.6 radius=20 optional
  note: Kill murlocs until the gem drops, then follow the west coast quest circuit.
  complete 1023 objective="Glowing Gem"

step "TURN IN [The Tower of Althalaxx] to Delgren the Purifier." when (quest 973 is active) and quest 973 is complete
  label: book0577
  goto "Ashenvale" 26.2 38.7 radius=20 optional
  turnin 973
  note: SKIP [Supplies to Auberdine] from Feero Ironhand nearby; multiple escort ambushes.

step "ACCEPT [The Tower of Althalaxx] from Delgren the Purifier at Maestra's Post." when quest 973 is completed and quest 1140 is not completed and quest 1140 is not active
  label: cp06_1140_accept
  goto "Ashenvale" 26.20 38.70 radius=20 optional
  accept 1140
  note: Hold for Chapter 20; its satyr objectives are completed on the higher-level eastern circuit.

step "TURN IN [Supplies to Auberdine] to Delgren the Purifier. [ONLY AFTER ESCORT COMPLETES]" when ((quest 976 is active) and quest 976 is complete) and quest 976 is complete
  label: book0579
  optional
  goto "Ashenvale" 26.2 38.7 radius=20 optional
  turnin 976

step "ACCEPT [The Ancient Statuette] from Talen." when quest 1007 is not completed and quest 1007 is not active
  label: book0545
  goto "Ashenvale" 14.8 31.3 radius=20 optional
  accept 1007

step "LOOT 1 Ancient Statuette from Ancient Statuette around (14.2, 20.6) for [The Ancient Statuette]." when quest 1007 is active
  label: book0546
  goto "Ashenvale" 14.2 20.6 radius=20 optional
  note: Collect Wrathtail Heads as you pass the northern beach on the first trip; finish any remaining heads after accepting Ruuzel.
  complete 1007 objective="Ancient Statuette"

step "TURN IN [The Ancient Statuette] to Talen." when (quest 1007 is active) and quest 1007 is complete
  label: book0547
  goto "Ashenvale" 14.8 31.3 radius=20 optional
  turnin 1007

step "ACCEPT [Ruuzel] from Talen." when (quest 1009 is not completed and quest 1009 is not active) and quest 1007 is completed
  label: book0548
  goto "Ashenvale" 14.8 31.3 radius=20 optional
  accept 1009

step "The Zoram Strand and nearby quests" when (quest 1008 is active) or (quest 1009 is active)
  label: grouped_book0549
  goto "Ashenvale" 7.0 14.1 radius=20 optional when quest 1008 is active
  complete 1008 objective="Wrathtail Head" when quest 1008 is active
  > KILL Wrathtail Myrmidon / Wrathtail Priestess / Wrathtail Sea Witch until you have 20 Wrathtail Head
  goto "Ashenvale" 7.4 13.4 radius=20 optional when quest 1009 is active
  complete 1009 objective="Ring of Zoram" when quest 1009 is active
  > KILL Ruuzel until you have 1 Ring of Zoram
  note: Ruuzel is a normal level 22 naga with escorts. Clear the nearby mobs carefully; avoid Lady Vespia, an elite.

step "TURN IN [Ruuzel] to Talen." when (quest 1009 is active) and quest 1009 is complete
  label: book0551
  goto "Ashenvale" 14.8 31.3 radius=20 optional
  turnin 1009

step "HEARTH Hearth to Astranaar."
  label: book0552
  goto "Ashenvale" 36.6 49.6 radius=20

step "TURN IN [The Zoram Strand] to Shindrell Swiftfire." when (quest 1008 is active) and quest 1008 is complete
  label: book0556
  goto "Ashenvale" 34.7 48.8 radius=20 optional
  turnin 1008

step "ACCEPT [Pridewings of Stonetalon] from Shindrell Swiftfire. Pridewings live in Stonetalon  -  hold for Chapter 12." when (quest 1134 is not completed and quest 1134 is not active) and quest 1008 is completed
  label: book0557
  goto "Ashenvale" 34.7 48.8 radius=20 optional
  accept 1134

step "TURN IN [Raene's Cleansing] to Raene Wolfrunner." when (quest 1023 is active) and quest 1023 is complete
  label: book0553
  goto "Ashenvale" 36.6 49.6 radius=20 optional
  turnin 1023

step "ACCEPT [Raene's Cleansing] from Raene Wolfrunner." when (quest 1024 is not completed and quest 1024 is not active) and quest 1023 is completed
  label: book0554
  goto "Ashenvale" 36.6 49.6 radius=20 optional
  accept 1024

step "ACCEPT [An Aggressive Defense] from Raene Wolfrunner." when (quest 1025 is not completed and quest 1025 is not active) and quest 1023 is completed
  label: book0555
  goto "Ashenvale" 36.6 49.6 radius=20 optional
  accept 1025

step "TURN IN [Raene's Cleansing] to Shael'dryn." when quest 1024 is active
  label: book0559
  goto "Ashenvale" 53.5 46.2 radius=20 optional
  turnin 1024

step "ACCEPT [Raene's Cleansing] from Shael'dryn." when (quest 1026 is not completed and quest 1026 is not active) and quest 1024 is completed
  label: cp06_1026_accept
  goto "Ashenvale" 53.5 46.2 radius=20 optional
  accept 1026
  note: Hold for Chapter 20 when the route visits the treant glade.

step "Complete An Aggressive Defense" when (quest 1025 is active)
  label: grouped_book0560
  goto "Ashenvale" 52.2 60.9 radius=20 optional when quest 1025 is active
  complete 1025 objective=1 when quest 1025 is active
  > KILL 1 Foulweald Den Watcher
  note: Circuit 5 | Foulweald, Silverwind Refuge and eastern objectives; return via Dal Bloodclaw.
  complete 1025 objective=2 when quest 1025 is active
  > KILL 2 Foulweald Ursa
  goto "Ashenvale" 53.5 62.7 radius=20 optional when quest 1025 is active
  complete 1025 objective=3 when quest 1025 is active
  > KILL 10 Foulweald Totemic
  complete 1025 objective=4 when quest 1025 is active
  > KILL 12 Foulweald Warrior
  note: Pull the Den Watcher and Ursas individually; they guard the den together.

step "ACCEPT [Elemental Bracers] from Sentinel Velene Starstrike." when quest 1016 is not completed and quest 1016 is not active
  label: book0564
  goto "Ashenvale" 49.8 67.2 radius=20 optional
  accept 1016

step "KILL Befouled Water Elementals until you have 5 Intact Elemental Bracers for [Elemental Bracers]." when quest 1016 is active and quest 1016 is not complete and item 12220 < 5
  label: cp06_bracers_collect
  goto "Ashenvale" 49.6 71.3 radius=20 optional
  collect 12220 count=5 for=1016
  > LOOT 5 Intact Elemental Bracers.
  note: Avoid Tideress (level 27) on the west shore.

step "USE the Divining Scroll after collecting five Intact Elemental Bracers." when quest 1016 is active and quest 1016 is not complete
  label: book0565
  goto "Ashenvale" 49.6 71.3 radius=20 optional
  use 5456
  complete 1016 objective=1
  > Obtain the Divined Scroll.

step "TURN IN [Elemental Bracers] to Sentinel Velene Starstrike." when (quest 1016 is active) and quest 1016 is complete
  label: book0566
  goto "Ashenvale" 49.8 67.2 radius=20 optional
  turnin 1016

step "ACCEPT [Mage Summoner] from Sentinel Velene Starstrike. [OPTIONAL: Dreadmist Peak is in the Barrens]" when (quest 1017 is not completed and quest 1017 is not active) and quest 1016 is completed
  label: book0567
  optional
  goto "Ashenvale" 49.8 67.2 radius=20 optional
  accept 1017

step "ACCEPT [Slowing the Orc Advance] from Shandrina." when game is forever and level >= 25 and quest 86757 is not active and quest 86757 is not completed
  label: get86757
  goto "Ashenvale" 49.48 67.08 radius=20 optional
  accept 86757
  note: Hunt scouts and grunts south of the road. Stay clear of the Horde outpost.

step "ACCEPT [Gleaming Crescent Necklace] from the Gleaming Crescent Pendant." when game is forever and level >= 22 and quest 98027 is not active and quest 98027 is not completed
  label: get98027
  goto "Ashenvale" 63.00 71.48 radius=20 optional
  accept 98027
  note: Deliver the necklace when you return to Astranaar.
  note: Clear the nearby level 26–27 Bark Rippers individually; if unsafe, recover this quest in Chapter 20.

step "Complete Slowing the Orc Advance" when game is forever and quest 86757 is active and quest 86757 is not complete
  label: do867572
  goto "Ashenvale" 69.71 84.39 radius=20 optional
  complete 86757 objective=2
  > Collect 4 Curved Orcish Daggers from Horde Scouts
  note: Collect swords from nearby grunts too; avoid Horde guards.
  goto "Ashenvale" 72.92 80.43 radius=20 optional
  complete 86757 objective=1
  > Collect 6 Jagged Orcish Swords from Horde Grunts

step "KILL Sarilus Foulborne at the summit of Dreadmist Peak (The Barrens 48.2, 19.0) and loot his head. [OPTIONAL]" when quest 1017 is active and quest 1017 is not complete
  label: book0568
  optional
  goto "The Barrens" 48.2 19.0 radius=20 optional
  note: Use the Ashenvale road into the Barrens, avoid Horde guards and crossroads, clear acolytes before pulling Sarilus. Return by the same road to Silverwind Refuge; skip this whole optional detour if unsafe.
  complete 1017

step "TURN IN [Mage Summoner] to Sentinel Velene Starstrike. [OPTIONAL]" when (quest 1017 is active) and quest 1017 is complete
  label: book0569
  optional
  goto "Ashenvale" 49.8 67.2 radius=20 optional
  turnin 1017

step "TURN IN [Slowing the Orc Advance] to Shandrina." when game is forever and quest 86757 is active and quest 86757 is complete
  label: give86757
  goto "Ashenvale" 49.48 67.08 radius=20 optional
  turnin 86757

step "KILL Dal Bloodclaw around (37.7, 34.7) until you have 1 Dal Bloodclaw's Skull for [Culling the Threat]." when quest 1054 is active
  label: book0574
  goto "Ashenvale" 37.7 34.7 radius=20 optional
  complete 1054 objective="Dal Bloodclaw's Skull"
  note: Clear nearby furbolgs along Dal Bloodclaw’s path before pulling him.

step "TURN IN [Gleaming Crescent Necklace] to Maliynn." when game is forever and quest 98027 is active
  label: give98027
  goto "Ashenvale" 36.62 49.97 radius=20 optional
  turnin 98027

step "TURN IN [The Ruins of Stardust] to Pelturas Whitemoon." when (quest 1034 is active) and quest 1034 is complete
  label: book0580
  goto "Ashenvale" 37.4 51.8 radius=20 optional
  turnin 1034

step "TURN IN [An Aggressive Defense] to Raene Wolfrunner." when (quest 1025 is active) and quest 1025 is complete
  label: book0572
  goto "Ashenvale" 36.6 49.6 radius=20 optional
  note: Circuit 6 | Turn in the southern objectives and Dal Bloodclaw before departing for Stonetalon.
  turnin 1025

step "TURN IN [Culling the Threat] to Raene Wolfrunner." when (quest 1054 is active) and quest 1054 is complete
  label: book0581
  goto "Ashenvale" 36.6 49.6 radius=20 optional
  turnin 1054

step "ACCEPT [On Guard in Stonetalon] from Sentinel Thenysil. Carry to Kaela Shadowspear (Stonetalon, Chapter 12)." when level >= 17 and quest 1070 is not completed and quest 1070 is not active
  label: cp06_1070_retry
  goto "Ashenvale" 34.9 49.8 radius=20 optional
  accept 1070

step "ACCEPT [Journey to Stonetalon Peak] from Faldreas Goeth'Shael." when level >= 18 and quest 1056 is not completed and quest 1056 is not active
  label: cp06_1056_retry
  goto "Ashenvale" 35.76 49.10 radius=20 optional
  accept 1056
  note: Carry this to Keeper Albagorm at Stonetalon Peak. The route reaches him in Chapter 12.

step "GO TO Talondeep Path entrance (south-western Ashenvale) into Stonetalon Mountains (42.2, 71.4)."
  label: book0582
  goto "Ashenvale" 42.2 71.4 radius=20
  note: Follow the tunnel to the Stonetalon exit.
]])
