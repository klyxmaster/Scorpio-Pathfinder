ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1077 "Special Delivery for Gaxim"
  quest 1074 "Ineptitude + Chemicals = Fun"
  quest 1056 "Journey to Stonetalon Peak"
  quest 86574 "Stonetalon Supply Run"
  quest 5821 "Bodyguard for Hire"
  quest 1371 "Gizmo for Warug"
  quest 6132 "Get Me Out of Here!"
  quest 1459 "Reagents for Reclaimers Inc."
  quest 1438 "Vahlarriel's Search"
  quest 1465 "Vahlarriel's Search"
  quest 1437 "Vahlarriel's Search"
  quest 1458 "Reagents for Reclaimers Inc."
  quest 1373 "Ongeku"
  quest 1369 "Broken Tears"
  quest 1386 "Assault on the Kolkar"
  quest 1385 "Brutal Politics"
  quest 6027 "Book of the Ancients"
  quest 1457 "The Karnitol Shipwreck"
  quest 1456 "The Karnitol Shipwreck"
  quest 1455 "The Karnitol Shipwreck"
  quest 1454 "The Karnitol Shipwreck"
  quest 1057 "Reclaiming the Charred Vale"
  quest 1082 "Update for Sentinel Thenysil"
  quest 1084 "Wounded Ancients"
  quest 1083 "Enraged Spirits"
  quest 1091 "Kaela's Update"
  quest 1080 "Covert Ops - Beta"
  quest 1079 "Covert Ops - Alpha"
  zone 1443 "Desolace"
  zone 1442 "Stonetalon Mountains"
  quest 1370 "Stealing Supplies"
  quest 1382 "Strange Alliance"
  quest 1384 "Raid on the Kolkar"
  quest 1387 "Centaur Bounty"
  quest 1439 "Search for Tyranis"
  quest 1440 "Return to Vahlarriel"
  quest 1453 "Reclaimers' Business in Desolace"
  quest 5501 "Bone Collector"
  quest 5561 "Kodo Roundup"
  quest 5741 "Sceptre of Light"
  quest 6161 "Claim Rackmore's Treasure!"
  quest 93224 "Carved Centaur Totems"
  quest 97284 "Vahlarriel's Vengeance"

guide a-21-stonetalon-desolace
title: Chapter 21: Stonetalon Peak to Desolace (33-37)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 33-37
version: 14
next: a-22-dustwallow

step "TURN IN [Ineptitude + Chemicals = Fun] to Gaxim Rustfizzle." when quest 1074 is active
  label: spf21_1074_turnin
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  turnin 1074

step "TURN IN [Special Delivery for Gaxim] to Gaxim Rustfizzle." when quest 1077 is active
  label: spf21_1077_turnin
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  turnin 1077

step "ACCEPT [Covert Ops - Alpha] from Gaxim Rustfizzle." when quest 1074 is completed and quest 1077 is completed and quest 1079 is not completed and quest 1079 is not active
  label: book0962a
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  accept 1079

step "ACCEPT [Covert Ops - Beta] from Gaxim Rustfizzle." when quest 1074 is completed and quest 1077 is completed and quest 1080 is not completed and quest 1080 is not active
  label: book0962b
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  accept 1080

step "LOOT Venture Co. Engineering Plans from the crate at the mill." when quest 1079 is active
  label: book0962c
  goto "Stonetalon Mountains" 66 53 radius=20 optional
  note: Use the Covert Ops Pack explosives for distraction if needed. Classic crate near (66.1, 51.3).
  complete 1079

step "LOOT Venture Co. Letters outside the mine entrance." when quest 1080 is active
  label: book0962d
  goto "Stonetalon Mountains" 74.5 59.3 radius=20 optional
  note: Use the Covert Ops Pack; do not enter the cave unnecessarily.
  complete 1080

step "TURN IN [Covert Ops - Alpha] to Gaxim." when (quest 1079 is active) and quest 1079 is complete
  label: book0962e
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  turnin 1079

step "TURN IN [Covert Ops - Beta] to Gaxim." when (quest 1080 is active) and quest 1080 is complete
  label: book0962f
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  turnin 1080

step "ACCEPT [Kaela's Update] from Gaxim." when quest 1079 is completed and quest 1080 is completed and quest 1091 is not completed and quest 1091 is not active
  label: book0962g
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  accept 1091

step "TURN IN [Kaela's Update] to Kaela Shadowspear." when quest 1091 is active
  label: book0962h
  goto "Stonetalon Mountains" 59.9 66.8 radius=20 optional
  turnin 1091

step "ACCEPT [Enraged Spirits] from Kaela." when quest 1091 is completed and quest 1083 is not completed and quest 1083 is not active
  label: book0962i
  goto "Stonetalon Mountains" 59.9 66.8 radius=20 optional
  accept 1083

step "ACCEPT [Wounded Ancients] from Kaela." when quest 1091 is completed and quest 1084 is not completed and quest 1084 is not active
  label: book0962j
  goto "Stonetalon Mountains" 59.9 66.8 radius=20 optional
  accept 1084

step "GO TO Stonetalon Peak after the Gaxim camp pickups and objectives."
  label: book0962
  goto "Stonetalon Mountains" 37.0 9.0 radius=20

step "TAKE FP Teloren, Stonetalon Peak (Stonetalon Mountains 36.4, 7.2)."
  label: book0963
  goto "Stonetalon Mountains" 36.4 7.2 radius=20 optional
  taxi "Stonetalon Peak"

step "TURN IN [Stonetalon Supply Run] to Innkeeper Faralia" when game is forever and quest 86574 is active and quest 86574 is complete
  label: spf_full_86574_turnin
  goto "Stonetalon Mountains" 35.79 5.73 radius=20 optional
  turnin 86574

step "TURN IN [Journey to Stonetalon Peak] to Keeper Albagorm." when quest 1056 is active
  label: spf21_1056_turnin
  goto "Stonetalon Mountains" 37.10 8.10 radius=20 optional
  turnin 1056
  note: Accepted in Astranaar in Chapter 11.

step "ACCEPT [Reclaiming the Charred Vale] from Keeper Albagorm if offered." when quest 1057 is not completed and quest 1057 is not active
  label: book0963a
  optional
  goto "Stonetalon Mountains" 37 8 radius=20 optional
  accept 1057

step "Enraged Spirits and nearby quests" when (quest 1083 is active) or (quest 1084 is active)
  label: grouped_book0963b
  goto "Stonetalon Mountains" 35 68 radius=20 optional when quest 1083 is active
  complete 1083 when quest 1083 is active
  > KILL Rogue Flame Spirits in the Charred Vale until you have 8 Smoldering Embers
  goto "Stonetalon Mountains" 35 68 radius=20 optional when quest 1084 is active
  complete 1084 when quest 1084 is active
  > KILL Charred and Blackened Ancients until Corroded Shrapnel drops

step "KILL Bloodfury Harpies, Ambushers, Slayers and Roguefeathers for [Reclaiming the Charred Vale]." when quest 1057 is active
  label: book0963d
  goto "Stonetalon Mountains" 32 67 radius=20 optional
  note: Forever requires 6 of each; Classic 7 of each. Finish the in-game counter.
  complete 1057

step "TURN IN [Enraged Spirits] to Kaela." when (quest 1083 is active) and quest 1083 is complete
  label: book0963e
  goto "Stonetalon Mountains" 59.9 66.8 radius=20 optional
  turnin 1083

step "TURN IN [Wounded Ancients] to Kaela." when (quest 1084 is active) and quest 1084 is complete
  label: book0963f
  goto "Stonetalon Mountains" 59.9 66.8 radius=20 optional
  turnin 1084

step "ACCEPT [Update for Sentinel Thenysil] from Kaela; carry to Astranaar on a later transit." when quest 1083 is completed and quest 1084 is completed and quest 1082 is not completed and quest 1082 is not active
  label: book0963g
  goto "Stonetalon Mountains" 59.9 66.8 radius=20 optional
  accept 1082

step "TURN IN [Reclaiming the Charred Vale] to Keeper Albagorm." when (quest 1057 is active) and quest 1057 is complete
  label: book0963h
  goto "Stonetalon Mountains" 37 8 radius=20 optional
  turnin 1057

step "GO TO Follow the road south out of Stonetalon into Desolace; Nijel's Point is just over the border (66.0, 8.0)."
  label: book0964
  goto "Desolace" 66.0 8.0 radius=20

step "TAKE FP Baritanas Skyriver, Nijel's Point (64.7, 10.5)."
  label: book0965
  goto "Desolace" 64.7 10.5 radius=20 optional
  taxi "Nijel's Point"

step "SET HEARTH Make Nijel's Point your home (66.3, 6.6)."
  label: book0966
  goto "Desolace" 66.3 6.6 radius=20
  hearth set="Nijel's Point"

step "TURN IN [Reclaimers' Business in Desolace] to Kreldig Ungor." when quest 1453 is active
  label: book0967
  goto "Desolace" 66.2 9.6 radius=20 optional
  turnin 1453

step "ACCEPT [Reagents for Reclaimers Inc.] from Kreldig Ungor." when (quest 1458 is not completed and quest 1458 is not active) and quest 1453 is completed
  label: book0968
  goto "Desolace" 66.2 9.6 radius=20 optional
  accept 1458

step "ACCEPT [The Karnitol Shipwreck] from Kreldig Ungor. Hold  -  Karnitol's Chest is on the west coast (Circuit 3)." when (quest 1454 is not completed and quest 1454 is not active) and quest 1453 is completed
  label: book0972
  goto "Desolace" 66.2 9.6 radius=20 optional
  accept 1454

step "ACCEPT [Centaur Bounty] from Corporal Melkins." when quest 1387 is not completed and quest 1387 is not active
  label: book0969
  goto "Desolace" 66.7 10.9 radius=20 optional
  accept 1387

step "ACCEPT [Carved Centaur Totems] from Captain Pentigast." when game is forever and level >= 30 and quest 93224 is not active and quest 93224 is not completed
  label: get93224
  goto "Desolace" 66.67 10.94 radius=20 optional
  accept 93224
  note: Loot totems alongside Centaur Ears. Save your clan choice until the Warug work is finished.

step "ACCEPT [Strange Alliance] from Captain Pentigast; hold until the Magram branch is finished." when quest 1382 is not completed and quest 1382 is not active
  label: book0971
  goto "Desolace" 66.7 10.9 radius=20 optional
  accept 1382

step "ACCEPT [Brutal Politics] from Captain Pentigast; first earn Friendly with Magram." when quest 1385 is not completed and quest 1385 is not active
  label: book0973
  goto "Desolace" 66.7 10.9 radius=20 optional
  accept 1385

step "ACCEPT [Vahlarriel's Search] from Vahlarriel Demonslayer." when quest 1437 is not completed and quest 1437 is not active
  label: book0970
  goto "Desolace" 66.4 11.8 radius=20 optional
  accept 1437

step "ACCEPT [Sceptre of Light] from Azore Aldamort." when quest 5741 is not completed and quest 5741 is not active
  label: book0992
  goto "Desolace" 38.9 27.2 radius=20 optional
  accept 5741

step "ACCEPT [Claim Rackmore's Treasure!] from Rackmore's Log." when quest 6161 is not completed and quest 6161 is not active
  label: book0993
  goto "Desolace" 36.1 30.4 radius=20 optional
  accept 6161

step "TURN IN [The Karnitol Shipwreck] at Karnitol's Chest." when quest 1454 is active
  label: book0997
  goto "Desolace" 36.1 30.5 radius=20 optional
  turnin 1454

step "ACCEPT [The Karnitol Shipwreck] from Karnitol's Chest." when (quest 1455 is not completed and quest 1455 is not active) and quest 1454 is completed
  label: book0998
  goto "Desolace" 36.1 30.5 radius=20 optional
  accept 1455

step "TURN IN [Vahlarriel's Search] at Malem Chest." when quest 1437 is active
  label: book0974
  goto "Desolace" 56.5 17.8 radius=20 optional
  turnin 1437

step "ACCEPT [Vahlarriel's Search] from Malem Chest." when (quest 1465 is not completed and quest 1465 is not active) and quest 1437 is completed
  label: book0975
  goto "Desolace" 56.5 17.8 radius=20 optional
  accept 1465

step "Complete Reagents for Reclaimers Inc." when (quest 1458 is active)
  label: grouped_book0976
  goto "Desolace" 75.6 17.8 radius=20 optional when quest 1458 is active
  complete 1458 objective=1 when quest 1458 is active
  complete 1458 objective=2 when quest 1458 is active
  note: KILL Hatefury Hellcaller / Hatefury Betrayer / Hatefury Shadowstalker until you have 10 Hatefury Claw; KILL Hatefury Hellcaller / Hatefury Betrayer / Hatefury Shadowstalker until you have 10 Hatefury Horn.

step "TURN IN [Vahlarriel's Search] to Vahlarriel Demonslayer." when quest 1465 is active
  label: book0978
  goto "Desolace" 66.4 11.8 radius=20 optional
  turnin 1465

step "ACCEPT [Vahlarriel's Vengeance] from Vahlarriel Demonslayer." when game is forever and level >= 30 and quest 97284 is not active and quest 97284 is not completed and quest 1465 is completed
  label: get97284
  goto "Desolace" 66.44 11.82 radius=20 optional
  accept 97284

step "Kill 4 Burning Blade Augurs." when game is forever and quest 97284 is active and quest 97284 is not complete
  label: do972841
  goto "Desolace" 52.54 29.99 radius=20 optional
  complete 97284 objective=1
  note: Clear the fortress before starting any escort.

step "Kill 4 Burning Blade Reavers." when game is forever and quest 97284 is active and quest 97284 is not complete
  label: do972842
  goto "Desolace" 52.29 28.23 radius=20 optional
  complete 97284 objective=2

step "Kill 4 Burning Blade Adepts." when game is forever and quest 97284 is active and quest 97284 is not complete
  label: do972843
  goto "Desolace" 52.26 29.71 radius=20 optional
  complete 97284 objective=3

step "Kill 4 Burning Blade Felsworn." when game is forever and quest 97284 is active and quest 97284 is not complete
  label: do972844
  goto "Desolace" 52.47 28.42 radius=20 optional
  complete 97284 objective=4

step "ACCEPT [Vahlarriel's Search] from Vahlarriel Demonslayer." when (quest 1438 is not completed and quest 1438 is not active) and quest 1465 is completed
  label: book0979
  goto "Desolace" 66.4 11.8 radius=20 optional
  accept 1438

step "TURN IN [Reagents for Reclaimers Inc.] to Kreldig Ungor." when (quest 1458 is active) and quest 1458 is complete
  label: book0980
  goto "Desolace" 66.2 9.6 radius=20 optional
  turnin 1458

step "ACCEPT [Reagents for Reclaimers Inc.] from Kreldig Ungor." when (quest 1459 is not completed and quest 1459 is not active) and quest 1458 is completed
  label: book0981
  goto "Desolace" 66.2 9.6 radius=20 optional
  accept 1459

step "TURN IN [The Karnitol Shipwreck] to Kreldig Ungor." when quest 1455 is active
  label: book1033
  goto "Desolace" 66.2 9.6 radius=20 optional
  turnin 1455

step "ACCEPT [The Karnitol Shipwreck] from Kreldig Ungor." when (quest 1456 is not completed and quest 1456 is not active) and quest 1455 is completed
  label: book0991a
  goto "Desolace" 66.2 9.6 radius=20 optional
  accept 1456

step "TURN IN [Vahlarriel's Search] to Dalinda Malem." when quest 1438 is active
  label: book0982
  goto "Desolace" 54.9 26.1 radius=20 optional
  turnin 1438

step "ACCEPT [Search for Tyranis] from Dalinda Malem." when (quest 1439 is not completed and quest 1439 is not active) and quest 1438 is completed
  label: book0983
  goto "Desolace" 54.9 26.1 radius=20 optional
  accept 1439

step "Search for Tyranis and nearby quests" when (quest 1439 is active) or (quest 5741 is active)
  label: grouped_book0984
  goto "Desolace" 53.0 29.1 radius=20 optional when quest 1439 is active
  complete 1439 when quest 1439 is active
  > KILL Tyranis Malem until you have 1 Tyranis' Pendant
  goto "Desolace" 55.2 30.1 radius=20 optional when quest 5741 is active
  complete 5741 when quest 5741 is active
  > KILL Burning Blade Seer until you have 1 Sceptre of Light
  note: Kill the Burning Blade Seer at the tower in Thunder Axe Fortress while there for Vahlarriel, before escorting Dalinda.

step "TURN IN [Search for Tyranis] to Dalinda Malem." when (quest 1439 is active) and quest 1439 is complete
  label: book0985
  goto "Desolace" 54.9 26.1 radius=20 optional
  turnin 1439

step "SKIP [Return to Vahlarriel] on the solo route. Escort with ambush or pathing risk." when (quest 1440 is not completed and quest 1440 is not active) and quest 1439 is completed
  label: book0986
  goto "Desolace" 54.9 26.1 radius=20 optional
  note: Accept manually only if you choose this detour.

step "KILL Scorpashi Snapper around (69.5, 29.9) until you have 7 Scorpashi Venom for [Reagents for Reclaimers Inc.]." when quest 1459 is active and quest 1459 is not complete
  label: book0987
  goto "Desolace" 69.5 29.9 radius=20 optional
  complete 1459 objective="Scorpashi Venom"

step "HEARTH Hearth to Nijel's Point."
  label: book0989
  hearth
  note: If the hearth is on cooldown, skip this action and follow the road back to Nijel's Point.

step "TURN IN [Return to Vahlarriel] to Vahlarriel Demonslayer." when (quest 1440 is active) and quest 1440 is complete
  label: book0990
  goto "Desolace" 66.4 11.8 radius=20 optional
  turnin 1440

step "TURN IN [Vahlarriel's Vengeance] to Vahlarriel Demonslayer." when game is forever and quest 97284 is active and quest 97284 is complete
  label: give97284
  goto "Desolace" 66.44 11.82 radius=20 optional
  turnin 97284

step "TURN IN [Sceptre of Light] to Azore Aldamort." when (quest 5741 is active) and quest 5741 is complete
  label: book1000
  goto "Desolace" 38.9 27.2 radius=20 optional
  turnin 5741

step "ACCEPT [Book of the Ancients] from Azore Aldamort." when (quest 6027 is not completed and quest 6027 is not active) and quest 5741 is completed
  label: book1001
  goto "Desolace" 38.9 27.2 radius=20 optional
  accept 6027

step "KILL Drysnap Pincer / Drysnap Crawler around (32.8, 32.4) until you have 1 Rackmore's Silver Key for [Claim Rackmore's Treasure!]." when quest 6161 is active and quest 6161 is not complete
  label: book0995
  goto "Desolace" 32.8 32.4 radius=20 optional
  complete 6161 objective="Rackmore's Silver Key"

step "KILL Slitherblade Naga / Slitherblade Warrior / Slitherblade Myrmidon around (37.0, 23.0) until you have 1 Rackmore's Golden Key for [Claim Rackmore's Treasure!]." when quest 6161 is active and quest 6161 is not complete
  label: book0994
  goto "Desolace" 37.0 23.0 radius=20 optional
  complete 6161 objective="Rackmore's Golden Key"

step "KILL Slitherblade Tidehunters and Sea Witches until Karnitol's Satchel drops." when quest 1456 is active and quest 1456 is not complete
  label: book0994a
  goto "Desolace" 33.99 8.72 radius=20 optional
  note: Low drop rate, continue until found. Avoid the elite giant on Ranazjar Isle.
  complete 1456

step "TURN IN [Claim Rackmore's Treasure!] at Rackmore's Chest." when (quest 6161 is active) and quest 6161 is complete
  label: book0996
  goto "Desolace" 30.0 8.7 radius=20 optional
  turnin 6161

step "Use the supplied Gem of the Serpent on the statue. Loot the book from Lord Kragaru." when quest 6027 is active and quest 6027 is not complete
  label: book0996a
  goto "Desolace" 28 6 radius=20 optional
  use 15766
  complete 6027
  note: Clear nearby naga first. Avoid the elite giant.

step "TURN IN [Book of the Ancients] to Azore Aldamort." when (quest 6027 is active) and quest 6027 is complete
  label: book0996b
  goto "Desolace" 38.9 27.2 radius=20 optional
  turnin 6027

step "SKIP [Get Me Out of Here!] on the solo route. Escort with ambush or pathing risk." when quest 6132 is not completed and quest 6132 is not active
  label: book1003
  optional
  goto "Desolace" 33.9 53.5 radius=20 optional
  note: Accept manually only if you choose this detour.

step "TURN IN [Get Me Out of Here!] to Hornizz Brimbuzzle." when (quest 6132 is active) and quest 6132 is complete
  label: book1004
  goto "Desolace" 47.8 61.8 radius=20 optional
  turnin 6132

step "ACCEPT [Bone Collector] from Bibbly F'utzbuckle." when quest 5501 is not completed and quest 5501 is not active
  label: book1002
  goto "Desolace" 62.3 39.0 radius=20 optional
  accept 5501

step "ACCEPT [Kodo Roundup] from Smeed Scrabblescrew. Use the Kodo Kombobulator on Aged/Dying Kodos and lead them back to Smeed." when quest 5561 is not completed and quest 5561 is not active
  label: book1005
  goto "Desolace" 60.9 61.9 radius=20 optional
  accept 5561

step "TAME 5 Aged or Dying Kodos, one at a time, for [Kodo Roundup]." when quest 5561 is active and quest 5561 is not complete
  label: book1006
  goto "Desolace" 56 63 radius=20
  note: Lead each to Smeed within 5 minutes; wait for his dialogue, then interact with the kodo to receive credit before taming the next.
  use 13892
  complete 5561

step "LOOT 10 Kodo Bone from Kodo Bones / Kodo Bones around (51.9, 59.5) for [Bone Collector]." when quest 5501 is active
  label: book1007
  goto "Desolace" 51.9 59.5 radius=20 optional
  complete 5501

step "KILL Aged Kodo around (51.4, 58.4) until you have 3 Aged Kodo Hide for [Reagents for Reclaimers Inc.]." when quest 1459 is active and quest 1459 is not complete
  label: book1008
  goto "Desolace" 51.4 58.4 radius=20 optional
  complete 1459 objective="Aged Kodo Hide"

step "TURN IN [Kodo Roundup] to Smeed Scrabblescrew." when (quest 5561 is active) and quest 5561 is complete
  label: book1009
  goto "Desolace" 60.9 61.9 radius=20 optional
  turnin 5561

step "TURN IN [Bone Collector] to Bibbly F'utzbuckle." when (quest 5501 is active) and quest 5501 is complete
  label: book1010
  goto "Desolace" 62.3 39.0 radius=20 optional
  turnin 5501

step "Loot 5 Carved Centaur Totems from Gelkis while building Magram reputation." when game is forever and quest 93224 is active and quest 93224 is not complete
  label: do93224
  goto "Desolace" 36 79 radius=20 optional
  complete 93224
  note: Keep the Centaur Ears too. If already friendly with Gelkis, use Kolkar at 69.2, 45.2 instead.

step "GRIND Gelkis Centaur until Friendly with the Magram for [Brutal Politics]." when quest 1385 is active and quest 1385 is not complete
  label: book1011a
  goto "Desolace" 36 79 radius=20 optional
  note: Use the reputation panel to mark Gelkis At War if needed. Do not start killing Magram yet. Loot Centaur Ears while grinding.
  complete 1385

step "TURN IN [Brutal Politics] to Warug." when quest 1385 is active
  label: book1011
  goto "Desolace" 75.0 68.2 radius=20 optional
  note: Warug is Magram, not Gelkis. Only approach once Friendly.
  turnin 1385

step "ACCEPT [Assault on the Kolkar] from Warug." when (quest 1386 is not completed and quest 1386 is not active) and quest 1385 is completed
  label: book1012
  goto "Desolace" 75.0 68.2 radius=20 optional
  accept 1386

step "ACCEPT [Broken Tears] from Warug." when (quest 1369 is not completed and quest 1369 is not active) and quest 1385 is completed
  label: book1013
  goto "Desolace" 75.0 68.2 radius=20 optional
  accept 1369

step "KILL 12 Kolkar Centaur around (69.2, 45.2) for [Assault on the Kolkar]." when quest 1386 is active and quest 1386 is not complete
  label: book1014
  goto "Desolace" 69.2 45.2 radius=20 optional
  complete 1386 objective="Kolkar Centaur"

step "KILL 12 Kolkar Scout around (69.2, 45.2) for [Assault on the Kolkar]." when quest 1386 is active and quest 1386 is not complete
  label: book1015
  goto "Desolace" 69.2 45.2 radius=20 optional
  complete 1386 objective="Kolkar Scout"

step "KILL 6 Kolkar Mauler around (72.0, 44.7) for [Assault on the Kolkar]." when quest 1386 is active and quest 1386 is not complete
  label: book1016
  goto "Desolace" 72.0 44.7 radius=20 optional
  complete 1386 objective="Kolkar Mauler"

step "LOOT 3 Broken Tears from Tear of Theradras around (39.6, 93.5) for [Broken Tears]." when quest 1369 is active and quest 1369 is not complete
  label: book1023
  goto "Desolace" 39.6 93.5 radius=20 optional
  complete 1369 objective="Broken Tears"

step "TURN IN [Assault on the Kolkar] to Warug." when (quest 1386 is active) and quest 1386 is complete
  label: book1017
  goto "Desolace" 75.0 68.2 radius=20 optional
  turnin 1386

step "TURN IN [Broken Tears] to Warug." when (quest 1369 is active) and quest 1369 is complete
  label: book1024
  goto "Desolace" 75.0 68.2 radius=20 optional
  turnin 1369
  note: SKIP [Gizmo for Warug] if you lack an Advanced Target Dummy. SKIP [A Conqueror's Crown], [A New Need for Shadow Protection] and [Big, No, MASSIVE Iron Axes] if offered. They require Magram standing and this route switches to Gelkis.

step "ACCEPT [Gizmo for Warug] from Warug. [OPTIONAL]" when (quest 1371 is not completed and quest 1371 is not active) and quest 1369 is completed and level >= 30 and item 4392 >= 1
  label: book1025
  optional
  goto "Desolace" 75.0 68.2 radius=20 optional
  note: Hand it in at Warug before switching allegiance.
  accept 1371

step "TURN IN [Gizmo for Warug] to Warug." when quest 1371 is active and (quest 1371 is complete or item 4392 >= 1)
  label: spf21_1371_turnin
  goto "Desolace" 75.0 68.2 radius=20 optional
  turnin 1371

step "GRIND Magram Centaur until Friendly with Gelkis for [Strange Alliance]." when quest 1382 is active and quest 1382 is not complete
  label: book1018a
  goto "Desolace" 70.8 76.7 radius=20 optional
  note: Only switch after finishing the Warug objectives. Mark Magram At War, farm them until Gelkis becomes Friendly, then visit Uthek. Do not alternate kills between clans.
  complete 1382

step "TURN IN [Strange Alliance] to Uthek the Wise." when quest 1382 is active
  label: book1018
  goto "Desolace" 36.2 79.2 radius=20 optional
  note: Uthek is Gelkis, not Magram; approach only when Friendly.
  turnin 1382
  note: SKIP [Khan Hratha] if offered. Group encounter.

step "ACCEPT [Raid on the Kolkar] from Uthek the Wise." when (quest 1384 is not completed and quest 1384 is not active) and quest 1382 is completed
  label: book1019
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 1384

step "KILL Kolkar Battle Lord / Kolkar Windchaser / Kolkar Destroyer around (72.7, 46.7) until you have 10 Crude Charm for [Raid on the Kolkar]." when quest 1384 is active and quest 1384 is not complete
  label: book1021
  goto "Desolace" 72.7 46.7 radius=20 optional
  complete 1384 objective="Crude Charm"

step "KILL Kolkar Mauler / Kolkar Destroyer / Kolkar Centaur around (72.0, 44.7) until you have 15 Centaur Ear for [Centaur Bounty]." when quest 1387 is active
  label: book0988
  goto "Desolace" 72.0 44.7 radius=20 optional
  note: Finish ears only if still needed after the reputation and Kolkar kills.
  complete 1387

step "TURN IN [Raid on the Kolkar] to Uthek the Wise." when (quest 1384 is active) and quest 1384 is complete
  label: book1026
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1384

step "ACCEPT [Stealing Supplies] from Uthek the Wise." when quest 1370 is not completed and quest 1370 is not active and quest 1384 is completed and level >= 30
  label: book1020
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 1370

step "LOOT 6 Crudely Dried Meat from Sack of Meat around (70.8, 76.7) for [Stealing Supplies]." when quest 1370 is active and quest 1370 is not complete
  label: book1022
  goto "Desolace" 70.8 76.7 radius=20 optional
  complete 1370 objective="Crudely Dried Meat"

step "TURN IN [Stealing Supplies] to Uthek the Wise." when (quest 1370 is active) and quest 1370 is complete
  label: book1027
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1370

step "ACCEPT [Ongeku] from Uthek the Wise. Carry to Swamp of Sorrows (Chapter 25)." when (quest 1373 is not completed and quest 1373 is not active) and quest 1370 is completed
  label: book1028
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 1373

step "SKIP [Bodyguard for Hire] on the solo route. Escort with ambush or pathing risk." when quest 5821 is not completed and quest 5821 is not active
  label: book1029
  optional
  goto "Desolace" 39.5 78.1 radius=20 optional
  note: Accept manually only if you choose this detour.

step "TURN IN [Bodyguard for Hire ] to Smeed Scrabblescrew. [OPTIONAL]" when ((quest 5821 is active) and quest 5821 is complete) and quest 5821 is complete
  label: book1030
  optional
  goto "Desolace" 60.9 61.9 radius=20 optional
  turnin 5821

step "HEARTH Hearth to Nijel's Point."
  label: book1031
  hearth
  note: If the hearth is on cooldown, skip this action and follow the road back to Nijel's Point.

step "TURN IN [Centaur Bounty] to Corporal Melkins." when (quest 1387 is active) and quest 1387 is complete
  label: book0991
  goto "Desolace" 66.7 10.9 radius=20 optional
  turnin 1387

step "TURN IN [Carved Centaur Totems] to Captain Pentigast." when game is forever and quest 93224 is active and quest 93224 is complete
  label: give93224
  goto "Desolace" 66.67 10.94 radius=20 optional
  turnin 93224
  note: Save [Buying Friendship: Gelkis] for the later Shen’dralas trip. SKIP [Buying Friendship: Magram] because the route finishes with Gelkis.

step "TURN IN [Reagents for Reclaimers Inc.] to Kreldig Ungor." when (quest 1459 is active) and quest 1459 is complete
  label: book1032
  goto "Desolace" 66.2 9.6 radius=20 optional
  turnin 1459

step "TURN IN [The Karnitol Shipwreck] to Kreldig Ungor." when (quest 1456 is active) and quest 1456 is complete
  label: book1033a
  goto "Desolace" 66.2 9.6 radius=20 optional
  turnin 1456

step "ACCEPT [The Karnitol Shipwreck] from Kreldig; carry to Roetten Stonehammer in Ironforge." when (quest 1457 is not completed and quest 1457 is not active) and quest 1456 is completed
  label: book1033b
  goto "Desolace" 66.2 9.6 radius=20 optional
  accept 1457
]])
