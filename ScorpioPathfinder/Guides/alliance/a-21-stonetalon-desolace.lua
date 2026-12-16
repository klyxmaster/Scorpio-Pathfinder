ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1059 "Reclaiming the Charred Vale"
  item 277915 "Stonetalon Supply Satchel"
  item 277917 "Stonetalon Supply Bundle"
  quest 1096 "Gerenzo Wrenchwhistle"
  quest 1095 "Further Instructions"
  quest 1078 "Retrieval for Mauren"
  quest 1466 "Reagents for Reclaimers Inc."
  quest 6141 "Brother Anton"
  quest 261 "Down the Scarlet Path"
  quest 79229 "Highway Robbery"
  quest 79235 "On the Lam"
  quest 94841 "Lost Shipping Crate"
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
  item 6948 "Hearthstone"
  quest 690 "Malin's Request"
  quest 1301 "James Hyal"
  zone 1439 "Darkshore"
  zone 1437 "Wetlands"
  zone 1455 "Ironforge"
  zone 1453 "Stormwind City"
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
  quest 93227 "Buying Friendship: Gelkis"
  quest 97284 "Vahlarriel's Vengeance"

guide a-21-stonetalon-desolace
title: Chapter 21: Stonetalon Peak to Desolace (33-37)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 33-37
version: 22
next: a-22-dustwallow

step "Follow Talondeep Path into Stonetalon Mountains." when zone is "Ashenvale"
  label: cp11_talondeep_enter
  enter "Stonetalon Mountains"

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

step "TURN IN [Further Instructions] to Ziz Fizziks." when quest 1095 is active
  label: spf16_t1095
  goto "Stonetalon Mountains" 58.99 62.59 radius=20 optional
  turnin 1095

step "ACCEPT [Gerenzo Wrenchwhistle] from Ziz Fizziks." when level >= 16 and quest 1095 is completed and quest 1096 is not active and quest 1096 is not completed
  label: spf16_a1096
  goto "Stonetalon Mountains" 58.99 62.59 radius=20 optional
  accept 1096

step "LOOT Venture Co. Engineering Plans from the crate at the mill." when quest 1079 is active
  label: book0962c
  goto "Stonetalon Mountains" 66 53 radius=20 optional when game is forever
  goto "Stonetalon Mountains" 66.1 51.3 radius=20 optional when game is classic
  note: Use the Covert Ops Pack explosives for distraction if needed. Classic crate near (66.1, 51.3).
  complete 1079

step "Follow the lakeshore path up to the Venture Co. logging platform." when quest 1096 is active and quest 1096 is not complete
  label: spf16_gerenzo_ramp
  goto "Stonetalon Mountains" 64.5 40.3 radius=20 optional
  note: At Cragpool Lake follow the rising path by the waterwheel. Cross the wooden walkways to Gerenzo on the upper platform.

step "Defeat Gerenzo Wrenchwhistle and recover his mechanical arm." when quest 1096 is active and quest 1096 is not complete
  label: spf16_gerenzo_arm
  goto "Stonetalon Mountains" 64.5 40.3 radius=20 optional
  complete 1096 objective=1
  > Loot Gerenzo’s Mechanical Arm.
  note: Descend by the same walkway and lakeshore path before continuing to the mine.

step "LOOT Venture Co. Letters outside the mine entrance." when quest 1080 is active
  label: book0962d
  goto "Stonetalon Mountains" 74.5 59.3 radius=20 optional
  note: Use the Covert Ops Pack; do not enter the cave unnecessarily.
  complete 1080

step "TURN IN [Gerenzo Wrenchwhistle] to Ziz Fizziks." when quest 1096 is active and quest 1096 is complete
  label: spf16_t1096
  goto "Stonetalon Mountains" 58.99 62.59 radius=20 optional
  turnin 1096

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

step "ACCEPT [Stonetalon Supply Run] from Night Elf Courier" when (game is forever and quest 86574 is not active and quest 86574 is not completed) and level >= 20
  label: cp06_86574_retry
  goto "Stonetalon Mountains" 48.7 39.9 radius=20 optional
  accept 86574
  note: Kill Pridewings for both bundles and venom sacs. Keep the supply satchel for Innkeeper Faralia at Stonetalon Peak.

step "Collect 6 Stonetalon Supply Bundles from Pridewing Wyverns if the courier quest is still unfinished." when game is forever and quest 86574 is active and quest 86574 is not complete
  label: cp06_86574_collect
  goto "Stonetalon Mountains" 49.0 40.3 radius=20 optional
  collect 277917 count=6 for=86574
  > LOOT 6 Stonetalon Supply Bundles.
  note: Keep the supplied satchel. Avoid Sorrow Wing.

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

step "ACCEPT [Reclaiming the Charred Vale] from Keeper Albagorm if offered." when level >= 20 and quest 1057 is not completed and quest 1057 is not active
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
  > Loot Crystalized Scales from basilisks while you work the vale. when quest 1078 is active and quest 1078 is not complete

step "Gather scales from the basilisks in the Charred Vale." when quest 1078 is active and quest 1078 is not complete
  label: spf16_mauren_scales
  goto "Stonetalon Mountains" 32.66 67.44 radius=20 optional
  complete 1078 objective=1
  > Loot 8 Crystalized Scales from Scorched, Singed or Blackened Basilisks.
  note: Kill basilisks alongside the spirits and wounded ancients in this same clearing.

step "KILL Bloodfury Harpies, Ambushers, Slayers and Roguefeathers for [Reclaiming the Charred Vale]." when quest 1057 is active
  label: book0963d
  goto "Stonetalon Mountains" 32 67 radius=20 optional
  note: Forever requires 6 of each; Classic 7 of each. Finish the in-game counter.
  complete 1057 objective=1
  > Defeat Bloodfury Harpy enemies until the counter fills.
  complete 1057 objective=2
  > Defeat Bloodfury Ambusher enemies until the counter fills.
  complete 1057 objective=3
  > Defeat Bloodfury Slayer enemies until the counter fills.
  complete 1057 objective=4
  > Defeat Bloodfury Roguefeather enemies until the counter fills.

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
  note: Accept the follow-up for the upcoming western Thousand Needles circuit.

step "ACCEPT [Reclaiming the Charred Vale] from Keeper Albagorm." when level >= 20 and quest 1057 is completed and quest 1059 is not active and quest 1059 is not completed
  label: cp11_1059_pickup
  goto "Stonetalon Mountains" 37.1 8.1 radius=20 optional
  accept 1059
  note: Deliver to Falfindel Waywarder at Thalanaar during Chapter 22. Chapter 28 remains a recovery visit.

step "Follow the pass into Desolace, then climb to the flight master at Nijel's Point."
  label: book0964
  waypoint "Desolace" 67.10 15.80 radius=20 when subzone is not "Nijel's Point"
  waypoint "Desolace" 67.01 15.50 radius=20 when subzone is not "Nijel's Point"
  waypoint "Desolace" 67.01 12.44 radius=20 when subzone is not "Nijel's Point"
  waypoint "Desolace" 65.89 10.49 radius=20 when subzone is not "Nijel's Point"
  waypoint "Desolace" 65.34 10.22 radius=20 when subzone is not "Nijel's Point"
  waypoint "Desolace" 64.97 10.22 radius=20 when subzone is not "Nijel's Point"
  goto "Desolace" 64.67 10.44 radius=20
  note: At the guards below the camp, follow the trail uphill.

step "TAKE FP Baritanas Skyriver, Nijel's Point (64.7, 10.5)."
  label: book0965
  goto "Desolace" 64.7 10.5 radius=20 optional
  taxi "Nijel's Point"

step "ACCEPT [Lost Shipping Crate] from the crate beside the flight master." when game is forever and zone is "Desolace" and level >= 36 and quest 94841 is not active and quest 94841 is not completed and quest 93443 is not active and quest 93443 is not completed and quest 94895 is not active and quest 94895 is not completed
  label: spf10_crate_first
  goto "Desolace" 64.59 10.34 radius=20 optional
  accept 94841
  note: Carry it to Friz Frazzlespark at Powderfuse Port in Chapter 26a. One crate is enough.

step "SET HEARTH Make Nijel's Point your home (66.3, 6.6)."
  label: book0966
  goto "Desolace" 66.3 6.6 radius=20
  hearth set="Nijel's Point"

step "If still below level 30, leave Nijel's Point by the downhill trail to the road." when level < 30 and quest 1453 is not active and quest 1453 is not completed
  label: cp125_reclaimers_gap_exit
  waypoint "Desolace" 64.97 10.22 radius=20
  waypoint "Desolace" 65.34 10.22 radius=20
  waypoint "Desolace" 65.89 10.49 radius=20
  waypoint "Desolace" 67.01 12.44 radius=20
  waypoint "Desolace" 67.01 15.50 radius=20
  goto "Desolace" 67.10 15.80 radius=20

step "If still below level 30, hunt isolated Scorpashi Snappers until level 30." when level < 30 and quest 1453 is not active and quest 1453 is not completed
  label: cp125_reclaimers_gap
  goto "Desolace" 70.4 21.3 radius=20 optional
  grind 30
  note: Follow the road southeast, fight only normal level 30-31 snappers, and stop at level 30.

step "Return by the road and uphill trail to Nijel's Point."
  label: cp125_reclaimers_gap_return
  requires: cp125_reclaimers_gap_exit
  waypoint "Desolace" 67.10 15.80 radius=20
  waypoint "Desolace" 67.01 15.50 radius=20
  waypoint "Desolace" 67.01 12.44 radius=20
  waypoint "Desolace" 65.89 10.49 radius=20
  waypoint "Desolace" 65.34 10.22 radius=20
  waypoint "Desolace" 64.97 10.22 radius=20
  goto "Desolace" 64.67 10.44 radius=20

step "Return to the Nijel's Point flight master and FLY to Auberdine if the Reclaimers pickup was missed." when level >= 30 and quest 1453 is not active and quest 1453 is not completed
  label: cp125_reclaimers_fly
  goto "Desolace" 64.7 10.5 radius=20 optional
  fly "Auberdine"
  enter "Darkshore"

step "BOAT Take the southern Auberdine dock to Menethil Harbor." when quest 1453 is not active and quest 1453 is not completed
  label: cp125_reclaimers_pier
  requires: cp125_reclaimers_fly
  goto "Darkshore" 32.3 44.1 radius=20
  note: In Forever, disembark at the first stop, Menethil Harbor.

step "Disembark at Menethil Harbor." when quest 1453 is not active and quest 1453 is not completed
  label: cp125_reclaimers_boat
  requires: cp125_reclaimers_pier
  enter "Wetlands"

step "FLY from Menethil Harbor to Ironforge." when quest 1453 is not active and quest 1453 is not completed
  label: cp125_reclaimers_ironforge
  requires: cp125_reclaimers_boat
  goto "Wetlands" 9.5 59.7 radius=20 optional
  fly "Ironforge"
  enter "Ironforge"

step "ACCEPT [Reclaimers' Business in Desolace] from Roetten Stonehammer." when level >= 30 and quest 1453 is not active and quest 1453 is not completed
  label: cp125_reclaimers_pickup
  requires: cp125_reclaimers_ironforge
  goto "Ironforge" 69.9 21.3 radius=20 optional
  accept 1453

step "Walk to the Deeprun Tram for the missed level-30 Stormwind deliveries." when quest 1453 is active and ((quest 690 is not active and quest 690 is not completed) or (quest 1301 is not active and quest 1301 is not completed and quest 1282 is not completed and quest 1302 is not active and quest 1302 is not completed))
  label: cp125_reclaimers_tram
  requires: cp125_reclaimers_ironforge
  goto "Ironforge" 76.5 51.2 radius=20

step "Ride the tram and leave the station in Stormwind." when quest 1453 is active
  label: cp125_reclaimers_sw
  requires: cp125_reclaimers_tram
  enter "Stormwind City"

step "ACCEPT [Malin's Request] from Archmage Malin in the Slaughtered Lamb." when level >= 30 and quest 690 is not active and quest 690 is not completed
  label: cp125_reclaimers_malin
  requires: cp125_reclaimers_sw
  goto "Stormwind City" 39.8 81.5 radius=20 optional when game is classic
  goto "Stormwind City" 50.5 87.3 radius=20 optional when game is forever
  accept 690
  note: Carry to Skuerto at Refuge Pointe in Chapter 23.

step "ACCEPT [James Hyal] from Connor Rivers in the Blue Recluse." when level >= 30 and quest 1301 is not active and quest 1301 is not completed and quest 1282 is not completed and quest 1302 is not active and quest 1302 is not completed
  label: cp125_reclaimers_hyal
  requires: cp125_reclaimers_sw
  goto "Stormwind City" 51.13 95.54 radius=20 optional when game is forever
  goto "Stormwind City" 40.6 91.9 radius=20 optional when game is classic
  accept 1301
  note: Carry to Vincent Hyal in Menethil Harbor in Chapter 22.

step "USE your Hearthstone to return to Nijel's Point." when quest 1453 is active and zone is not "Desolace"
  label: cp125_reclaimers_hearth
  requires: cp125_reclaimers_ironforge
  use 6948
  enter "Desolace"
  note: If on cooldown, wait until ready. Keep Nijel's Point as your home.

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

step "TURN IN [The Karnitol Shipwreck] to Kreldig Ungor." when quest 1455 is active and quest 1455 is complete
  label: spf12_wreck_first
  goto "Desolace" 66.2 9.6 radius=20 optional
  turnin 1455

step "ACCEPT [The Karnitol Shipwreck] from Kreldig Ungor." when (quest 1456 is not completed and quest 1456 is not active) and quest 1455 is completed
  label: spf12_satchel_first
  goto "Desolace" 66.2 9.6 radius=20 optional
  accept 1456

step "TURN IN [Centaur Bounty] to Corporal Melkins." when quest 1387 is complete
  label: spf12_ears_first
  goto "Desolace" 66.74 10.87 radius=20 optional
  turnin 1387

step "ACCEPT [Centaur Bounty] from Corporal Melkins." when level >= 30 and quest 1387 is not completed and quest 1387 is not active
  label: book0969
  goto "Desolace" 66.7 10.9 radius=20 optional
  accept 1387

step "ACCEPT [Carved Centaur Totems] from Captain Pentigast." when game is forever and level >= 30 and quest 93224 is not active and quest 93224 is not completed
  label: get93224
  goto "Desolace" 66.67 10.94 radius=20 optional
  accept 93224
  note: Loot the centaur you already fight for ears and clan standing. Keep five totems for Pentigast.

step "TURN IN [Carved Centaur Totems] to Captain Pentigast if you already have all five." when game is forever and quest 93224 is complete
  label: spf11_totems_first
  goto "Desolace" 66.67 10.94 radius=20 optional
  turnin 93224
  note: Choose Gelkis only in Forever. Never accept the rival Magram friendship.

step "ACCEPT [Buying Friendship: Gelkis] from Captain Pentigast." when game is forever and level >= 30 and quest 93224 is completed and rep 92 >= neutral and quest 93227 is not completed and quest 93227 is not active and quest 93226 is not active and quest 93226 is not completed
  label: spf12_gelkis_first
  goto "Desolace" 66.67 10.94 radius=20 optional
  accept 93227
  note: Keep the Totem Tote for Molkar. Follow the Gelkis delivery when the guide reaches it.

step "ACCEPT [Strange Alliance] from Captain Pentigast." when level >= 30 and quest 1382 is not completed and quest 1382 is not active
  label: book0971
  goto "Desolace" 66.7 10.9 radius=20 optional
  accept 1382

step "ACCEPT [Brutal Politics] from Captain Pentigast; first earn Friendly with Magram." when game is classic and (level >= 30 and quest 1385 is not completed and quest 1385 is not active)
  label: book0973
  goto "Desolace" 66.7 10.9 radius=20 optional
  accept 1385

step "TURN IN [Return to Vahlarriel] to Vahlarriel Demonslayer." when (quest 1440 is active) and quest 1440 is complete
  label: spf12_escort_first
  goto "Desolace" 66.4 11.8 radius=20 optional
  turnin 1440

step "TURN IN [Vahlarriel's Vengeance] to Vahlarriel Demonslayer." when game is forever and quest 97284 is active and quest 97284 is complete
  label: spf12_vengeance_reward_first
  goto "Desolace" 66.44 11.82 radius=20 optional
  turnin 97284

step "TURN IN [Vahlarriel's Search] to Vahlarriel Demonslayer." when quest 1465 is active
  label: spf12_pendant_first
  goto "Desolace" 66.4 11.8 radius=20 optional
  turnin 1465

step "ACCEPT [Vahlarriel's Search] from Vahlarriel Demonslayer." when level >= 30 and quest 1437 is not completed and quest 1437 is not active
  label: book0970
  goto "Desolace" 66.4 11.8 radius=20 optional
  accept 1437

step "ACCEPT [Vahlarriel's Search] from Vahlarriel Demonslayer." when level >= 30 and (quest 1438 is not completed and quest 1438 is not active) and quest 1465 is completed
  label: spf12_search_first
  goto "Desolace" 66.4 11.8 radius=20 optional
  accept 1438

step "ACCEPT [Vahlarriel's Vengeance] from Vahlarriel Demonslayer." when game is forever and level >= 30 and quest 97284 is not active and quest 97284 is not completed and quest 1465 is completed
  label: spf12_vengeance_first
  goto "Desolace" 66.44 11.82 radius=20 optional
  accept 97284

step "ACCEPT [Sceptre of Light] from Azore Aldamort." when zone is "Desolace" and subzone in ("Ethel Rethor", "Sar'theris Strand") and level >= 30 and quest 5741 is not completed and quest 5741 is not active
  label: book0992
  goto "Desolace" 38.9 27.2 radius=20 optional
  accept 5741

step "ACCEPT [Claim Rackmore's Treasure!] from Rackmore's Log." when zone is "Desolace" and subzone in ("Ethel Rethor", "Sar'theris Strand") and quest 6161 is not completed and quest 6161 is not active
  label: book0993
  goto "Desolace" 36.1 30.4 radius=20 optional
  accept 6161

step "TURN IN [The Karnitol Shipwreck] at Karnitol's Chest." when zone is "Desolace" and subzone in ("Ethel Rethor", "Sar'theris Strand") and quest 1454 is active
  label: book0997
  goto "Desolace" 36.1 30.5 radius=20 optional
  turnin 1454

step "ACCEPT [The Karnitol Shipwreck] from Karnitol's Chest." when zone is "Desolace" and subzone in ("Ethel Rethor", "Sar'theris Strand") and (quest 1455 is not completed and quest 1455 is not active) and quest 1454 is completed
  label: book0998
  goto "Desolace" 36.1 30.5 radius=20 optional
  accept 1455

step "TURN IN [Vahlarriel's Search] at Malem Chest." when quest 1437 is active
  label: book0974
  waypoint "Desolace" 67.01 12.72 radius=20
  waypoint "Desolace" 67.01 15.50 radius=20
  waypoint "Desolace" 67.19 15.77 radius=20
  waypoint "Desolace" 63.48 16.89 radius=20
  waypoint "Desolace" 58.11 16.89 radius=20
  waypoint "Desolace" 56.81 17.72 radius=20
  goto "Desolace" 56.52 17.84 radius=20 optional
  turnin 1437

step "ACCEPT [Vahlarriel's Search] from Malem Chest." when level >= 30 and (quest 1465 is not completed and quest 1465 is not active) and quest 1437 is completed
  label: book0975
  goto "Desolace" 56.52 17.84 radius=20 optional
  accept 1465

step "Complete Reagents for Reclaimers Inc." when quest 1458 is active and quest 1458 is not complete
  label: grouped_book0976
  waypoint "Desolace" 61.82 17.44 radius=20
  waypoint "Desolace" 67.19 17.44 radius=20
  waypoint "Desolace" 72.01 17.44 radius=20
  waypoint "Desolace" 73.31 17.16 radius=20
  waypoint "Desolace" 74.61 17.16 radius=20
  waypoint "Desolace" 75.35 17.72 radius=20
  goto "Desolace" 75.6 17.8 radius=20 optional when quest 1458 is active
  complete 1458 objective=1 when quest 1458 is active
  complete 1458 objective=2 when quest 1458 is active
  note: KILL Hatefury Hellcaller / Hatefury Betrayer / Hatefury Shadowstalker until you have 10 Hatefury Claw; KILL Hatefury Hellcaller / Hatefury Betrayer / Hatefury Shadowstalker until you have 10 Hatefury Horn.

step "TURN IN [Vahlarriel's Search] to Vahlarriel Demonslayer." when quest 1465 is active
  label: book0978
  waypoint "Desolace" 74.42 17.16 radius=20 when quest 1458 is complete
  waypoint "Desolace" 69.42 17.44 radius=20 when quest 1458 is complete
  waypoint "Desolace" 68.30 16.61 radius=20 when quest 1458 is complete
  waypoint "Desolace" 67.01 14.66 radius=20 when quest 1458 is complete
  waypoint "Desolace" 67.01 12.72 radius=20 when quest 1458 is complete
  waypoint "Desolace" 66.64 12.16 radius=20 when quest 1458 is complete
  goto "Desolace" 66.4 11.8 radius=20 optional
  turnin 1465

step "ACCEPT [Vahlarriel's Search] from Vahlarriel Demonslayer." when level >= 30 and (quest 1438 is not completed and quest 1438 is not active) and quest 1465 is completed
  label: book0979
  goto "Desolace" 66.4 11.8 radius=20 optional
  accept 1438

step "ACCEPT [Vahlarriel's Vengeance] from Vahlarriel Demonslayer." when game is forever and level >= 30 and quest 97284 is not active and quest 97284 is not completed and quest 1465 is completed
  label: get97284
  goto "Desolace" 66.44 11.82 radius=20 optional
  accept 97284

step "ACCEPT [Vahlarriel's Search] from Vahlarriel Demonslayer." when level >= 30 and (quest 1438 is not completed and quest 1438 is not active) and quest 1465 is completed
  label: spf12_search_resume_at_hub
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

step "ACCEPT [Sceptre of Light] from Azore Aldamort." when level >= 30 and quest 5741 is not completed and quest 5741 is not active
  label: spf12_azore
  waypoint "Desolace" 67.01 12.72 radius=20
  waypoint "Desolace" 67.01 15.50 radius=20
  waypoint "Desolace" 67.19 15.77 radius=20
  waypoint "Desolace" 62.00 17.44 radius=20
  waypoint "Desolace" 56.81 19.67 radius=20
  waypoint "Desolace" 54.22 23.00 radius=20
  waypoint "Desolace" 54.03 22.72 radius=20
  waypoint "Desolace" 52.92 23.84 radius=20
  waypoint "Desolace" 52.55 23.84 radius=20
  waypoint "Desolace" 52.18 23.56 radius=20
  waypoint "Desolace" 52.18 23.84 radius=20
  waypoint "Desolace" 47.54 28.01 radius=20
  waypoint "Desolace" 42.35 28.84 radius=20
  waypoint "Desolace" 39.76 28.56 radius=20
  waypoint "Desolace" 39.02 27.45 radius=20
  goto "Desolace" 38.9 27.2 radius=20 optional
  accept 5741

step "ACCEPT [Claim Rackmore's Treasure!] from Rackmore's Log." when quest 6161 is not completed and quest 6161 is not active
  label: spf12_rackmore
  goto "Desolace" 36.1 30.4 radius=20 optional
  accept 6161

step "TURN IN [The Karnitol Shipwreck] at Karnitol's Chest." when quest 1454 is active
  label: spf12_wreck_chest
  goto "Desolace" 36.1 30.5 radius=20 optional
  turnin 1454

step "ACCEPT [The Karnitol Shipwreck] from Karnitol's Chest." when (quest 1455 is not completed and quest 1455 is not active) and quest 1454 is completed
  label: spf12_wreck_pendant
  goto "Desolace" 36.1 30.5 radius=20 optional
  accept 1455

step "Leave for Thunder Axe Fortress." when zone is "Desolace" and subzone in ("Sar'theris Strand", "Ethel Rethor") and (quest 1438 is active or quest 1439 is active or (quest 1438 is completed and quest 1439 is available) or (quest 5741 is active and quest 5741 is not complete) or (game is forever and quest 97284 is active and quest 97284 is not complete))
  label: spf12_gate_origin_west
  enter "Desolace"

step "Follow the road inland to the fortress gate." when zone is "Desolace" and subzone is not "Thunder Axe Fortress" and (quest 1438 is active or quest 1439 is active or (quest 1438 is completed and quest 1439 is available) or (quest 5741 is active and quest 5741 is not complete) or (game is forever and quest 97284 is active and quest 97284 is not complete))
  label: spf12_gate_west
  requires: spf12_gate_origin_west
  waypoint "Desolace" 36.42 27.17 radius=20
  waypoint "Desolace" 36.98 26.34 radius=20
  waypoint "Desolace" 38.09 25.23 radius=20
  waypoint "Desolace" 39.57 25.50 radius=20
  waypoint "Desolace" 43.65 30.51 radius=20
  waypoint "Desolace" 48.66 33.01 radius=20
  waypoint "Desolace" 53.85 33.29 radius=20
  waypoint "Desolace" 54.40 33.01 radius=20
  waypoint "Desolace" 55.70 31.34 radius=20
  waypoint "Desolace" 56.26 30.51 radius=20
  goto "Desolace" 56.30 30.00 radius=20

step "Leave for Thunder Axe Fortress." when zone is "Desolace" and subzone is "Nijel's Point" and (quest 1438 is active or quest 1439 is active or (quest 1438 is completed and quest 1439 is available) or (quest 5741 is active and quest 5741 is not complete) or (game is forever and quest 97284 is active and quest 97284 is not complete))
  label: spf12_gate_origin_east
  enter "Desolace"

step "Descend the camp ramp and take the road to the fortress gate." when zone is "Desolace" and subzone is not "Thunder Axe Fortress" and (quest 1438 is active or quest 1439 is active or (quest 1438 is completed and quest 1439 is available) or (quest 5741 is active and quest 5741 is not complete) or (game is forever and quest 97284 is active and quest 97284 is not complete))
  label: spf12_gate_east
  requires: spf12_gate_origin_east
  waypoint "Desolace" 67.01 12.72 radius=20
  waypoint "Desolace" 67.01 15.50 radius=20
  waypoint "Desolace" 67.19 15.77 radius=20
  waypoint "Desolace" 63.48 21.33 radius=20
  waypoint "Desolace" 59.78 26.89 radius=20
  waypoint "Desolace" 56.44 30.23 radius=20
  goto "Desolace" 56.30 30.00 radius=20

step "Enter Thunder Axe Fortress through the front gate." when zone is "Desolace" and subzone is not "Thunder Axe Fortress" and (quest 1438 is active or quest 1439 is active or (quest 1438 is completed and quest 1439 is available) or (quest 5741 is active and quest 5741 is not complete) or (game is forever and quest 97284 is active and quest 97284 is not complete))
  label: spf12_fort_gate
  goto "Desolace" 56.30 30.00 radius=20

step "Defeat Burning Blade Augurs as you search the fortress." when game is forever and quest 97284 is active and quest 97284 is not complete
  label: do972841
  complete-with: spf12_blade_finish
  complete 97284 objective=1
  > Defeat 4 Burning Blade Augurs.

step "Defeat Burning Blade Reavers as you search the fortress." when game is forever and quest 97284 is active and quest 97284 is not complete
  label: do972842
  complete-with: spf12_blade_finish
  complete 97284 objective=2
  > Defeat 4 Burning Blade Reavers.

step "Defeat Burning Blade Adepts as you search the fortress." when game is forever and quest 97284 is active and quest 97284 is not complete
  label: do972843
  complete-with: spf12_blade_finish
  complete 97284 objective=3
  > Defeat 4 Burning Blade Adepts.

step "Defeat Burning Blade Felsworn as you search the fortress." when game is forever and quest 97284 is active and quest 97284 is not complete
  label: do972844
  complete-with: spf12_blade_finish
  complete 97284 objective=4
  > Defeat 4 Burning Blade Felsworn.

step "ACCEPT [Vahlarriel's Search] from Vahlarriel Demonslayer." when level >= 30 and (quest 1438 is not completed and quest 1438 is not active) and quest 1465 is completed
  label: spf12_search_resume_field
  goto "Desolace" 66.4 11.8 radius=20 optional
  accept 1438

step "TURN IN [Reagents for Reclaimers Inc.] to Kreldig Ungor." when zone is "Desolace" and subzone is "Nijel's Point" and (quest 1458 is active) and quest 1458 is complete
  label: spf12_reagents_resume
  goto "Desolace" 66.2 9.6 radius=20 optional
  turnin 1458

step "ACCEPT [Reagents for Reclaimers Inc.] from Kreldig Ungor." when zone is "Desolace" and subzone is "Nijel's Point" and (quest 1459 is not completed and quest 1459 is not active) and quest 1458 is completed
  label: spf12_reagents_next_resume
  goto "Desolace" 66.2 9.6 radius=20 optional
  accept 1459

step "TURN IN [The Karnitol Shipwreck] to Kreldig Ungor." when zone is "Desolace" and subzone is "Nijel's Point" and quest 1455 is active
  label: spf12_kreldig_resume
  goto "Desolace" 66.2 9.6 radius=20 optional
  turnin 1455

step "ACCEPT [The Karnitol Shipwreck] from Kreldig Ungor." when zone is "Desolace" and subzone is "Nijel's Point" and (quest 1456 is not completed and quest 1456 is not active) and quest 1455 is completed
  label: spf12_kreldig_next_resume
  goto "Desolace" 66.2 9.6 radius=20 optional
  accept 1456

step "Leave for Thunder Axe Fortress." when zone is "Desolace" and subzone is "Nijel's Point" and (quest 1438 is active or quest 1439 is active or (quest 1438 is completed and quest 1439 is available) or (quest 5741 is active and quest 5741 is not complete) or (game is forever and quest 97284 is active and quest 97284 is not complete))
  label: spf12_gate_resume_origin
  enter "Desolace"

step "Descend the camp ramp and take the road to the fortress gate." when zone is "Desolace" and subzone is not "Thunder Axe Fortress" and (quest 1438 is active or quest 1439 is active or (quest 1438 is completed and quest 1439 is available) or (quest 5741 is active and quest 5741 is not complete) or (game is forever and quest 97284 is active and quest 97284 is not complete))
  label: spf12_gate_resume
  requires: spf12_gate_resume_origin
  waypoint "Desolace" 67.01 12.72 radius=20
  waypoint "Desolace" 67.01 15.50 radius=20
  waypoint "Desolace" 67.19 15.77 radius=20
  waypoint "Desolace" 63.48 21.33 radius=20
  waypoint "Desolace" 59.78 26.89 radius=20
  waypoint "Desolace" 56.44 30.23 radius=20
  goto "Desolace" 56.30 30.00 radius=20

step "Climb the guard tower just inside the gate for [Sceptre of Light]." when quest 5741 is active and quest 5741 is not complete
  label: spf12_seer
  goto "Desolace" 55.17 30.15 radius=20 optional
  complete 5741
  note: Take the ramp in the first tower on the left. Loot the sceptre from the Burning Blade Seer at the top, then come down the same ramp.

step "TURN IN [Vahlarriel's Search] to Dalinda Malem." when quest 1438 is active
  label: book0982
  goto "Desolace" 54.86 26.13 radius=20 optional
  turnin 1438
  note: Follow the courtyard into the large central building. Look for Dalinda in the inner room.

step "ACCEPT [Search for Tyranis] from Dalinda Malem." when level >= 30 and (quest 1439 is not completed and quest 1439 is not active) and quest 1438 is completed
  label: book0983
  goto "Desolace" 54.86 26.13 radius=20 optional
  accept 1439

step "Find Tyranis Malem in the smaller western building." when quest 1439 is active and quest 1439 is not complete
  label: grouped_book0984
  goto "Desolace" 53.01 29.08 radius=20 optional
  complete 1439
  > Loot Tyranis' Pendant.
  note: Leave Dalinda’s building by the way you entered. Enter the smaller building west of the courtyard and pull Tyranis away from the other cultists.

step "TURN IN [Search for Tyranis] to Dalinda Malem." when (quest 1439 is active) and quest 1439 is complete
  label: book0985
  > After turning in the pendant, SKIP [Return to Vahlarriel]. It escorts Dalinda through the occupied fortress. when quest 1440 is available
  goto "Desolace" 54.86 26.13 radius=20 optional
  turnin 1439

step "Finish any remaining Burning Blade kills in the fortress courtyard." when game is forever and quest 97284 is active and quest 97284 is not complete
  label: spf12_blade_finish
  goto "Desolace" 55.01 29.02 radius=20 optional
  complete 97284 objective=1
  > Defeat 4 Burning Blade Augurs.
  complete 97284 objective=2
  > Defeat 4 Burning Blade Reavers.
  complete 97284 objective=3
  > Defeat 4 Burning Blade Adepts.
  complete 97284 objective=4
  > Defeat 4 Burning Blade Felsworn.
  note: Check the courtyard and the paths between buildings for the types still missing.

step "Leave Thunder Axe Fortress by the front gate." when zone is "Desolace" and subzone is "Thunder Axe Fortress"
  label: book0986
  > SKIP [Return to Vahlarriel] if Dalinda offers it. This is an escort. when quest 1439 is completed and quest 1440 is available
  > If you chose the escort, stay with Dalinda until she reaches safety. when quest 1440 is active and quest 1440 is not complete
  goto "Desolace" 56.30 30.00 radius=20

step "KILL Scorpashi Snapper around (66.6, 22.9) until you have 7 Scorpashi Venom for [Reagents for Reclaimers Inc.]." when quest 1459 is active and quest 1459 is not complete
  label: book0987
  goto "Desolace" 66.63 22.92 radius=20 optional
  complete 1459 objective="Scorpashi Venom"

step "KILL Kolkar Centaur and Scouts for Carved Centaur Totems and Centaur Ears." when game is forever and ((quest 93224 is active and quest 93224 is not complete) or (quest 1387 is active and quest 1387 is not complete))
  label: cp160_kolkar_first
  waypoint "Desolace" 69.2 45.2 radius=20
  goto "Desolace" 72.7 46.7 radius=20 optional
  complete 93224 when quest 93224 is active and quest 93224 is not complete
  > LOOT 5 Carved Centaur Totems.
  complete 1387 when quest 1387 is active and quest 1387 is not complete
  > LOOT 15 Centaur Ears.
  note: Finish both counters together. Keep any additional totems for Gelkis reputation; do not kill either allied clan.

step "Return north from Kolkar Village toward Nijel's Point." when game is forever and (quest 93224 is complete or quest 1387 is complete)
  label: cp160_kolkar_north
  waypoint "Desolace" 69.2 45.2 radius=20
  waypoint "Desolace" 66.6 22.9 radius=20
  goto "Desolace" 67.10 15.80 radius=20

step "Return to the upper camp at Nijel's Point."
  label: book0989
  waypoint "Desolace" 67.10 15.80 radius=20 when zone is "Desolace" and subzone is not "Nijel's Point"
  goto "Desolace" 66.4 11.8 radius=35
  note: Hearth if bound here and ready. Otherwise take the guarded uphill trail to the camp.

step "ACCEPT [Lost Shipping Crate] from the crate beside the flight master." when game is forever and zone is "Desolace" and level >= 36 and quest 94841 is not active and quest 94841 is not completed and quest 93443 is not active and quest 93443 is not completed and quest 94895 is not active and quest 94895 is not completed
  label: spf10_crate_middle
  goto "Desolace" 64.59 10.34 radius=20 optional
  accept 94841
  note: Carry it to Friz Frazzlespark at Powderfuse Port in Chapter 26a. One crate is enough.

step "TURN IN [Centaur Bounty] to Corporal Melkins." when quest 1387 is complete
  label: spf12_ears_middle
  goto "Desolace" 66.74 10.87 radius=20 optional
  turnin 1387

step "TURN IN [Carved Centaur Totems] to Captain Pentigast." when game is forever and quest 93224 is active and quest 93224 is complete
  label: cp160_totems_middle
  goto "Desolace" 66.67 10.94 radius=20 optional
  turnin 93224

step "ACCEPT [Buying Friendship: Gelkis] from Captain Pentigast." when game is forever and level >= 30 and quest 93224 is completed and rep 92 >= neutral and quest 93227 is not completed and quest 93227 is not active and quest 93226 is not active and quest 93226 is not completed
  label: cp160_gelkis_middle
  goto "Desolace" 66.67 10.94 radius=20 optional
  accept 93227
  note: Keep the supplied Totem Tote. Do not accept the Magram version.

step "TURN IN [Return to Vahlarriel] to Vahlarriel Demonslayer." when (quest 1440 is active) and quest 1440 is complete
  label: book0990
  goto "Desolace" 66.4 11.8 radius=20 optional
  turnin 1440

step "TURN IN [Vahlarriel's Vengeance] to Vahlarriel Demonslayer." when game is forever and quest 97284 is active and quest 97284 is complete
  label: give97284
  goto "Desolace" 66.44 11.82 radius=20 optional
  turnin 97284

step "TURN IN [The Karnitol Shipwreck] to Kreldig Ungor." when quest 1455 is active
  label: spf12_wreck_middle
  goto "Desolace" 66.2 9.6 radius=20 optional
  turnin 1455

step "ACCEPT [The Karnitol Shipwreck] from Kreldig Ungor." when (quest 1456 is not completed and quest 1456 is not active) and quest 1455 is completed
  label: spf12_satchel_middle
  goto "Desolace" 66.2 9.6 radius=20 optional
  accept 1456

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
  note: Collect the keys on this later coastal circuit so the island can also serve Karnitol and the Book of the Ancients.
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
  > SKIP [Ghost-o-plasm Round Up] on the solo route. The ghost magnets draw spectres beside the elite Valley of Bones patrols. when level >= 34 and quest 6134 is not completed

step "TURN IN [Highway Robbery] to Bibbly F'utzbuckle." when game is forever and quest 79229 is active and quest 79229 is complete
  label: spf13_robbery_first
  goto "Desolace" 62.33 38.99 radius=20 optional
  turnin 79229

step "ACCEPT [On the Lam] from Bibbly F'utzbuckle." when game is forever and level >= 30 and quest 79235 is not active and quest 79235 is not completed and quest 79229 is completed
  label: spf13_lam_first
  goto "Desolace" 62.33 38.99 radius=20 optional
  accept 79235
  note: Carry this to Tokal in the Booty Bay tavern.

step "TURN IN [Bone Collector] to Bibbly F'utzbuckle." when quest 5501 is active and quest 5501 is complete
  label: spf13_bones_first
  goto "Desolace" 62.33 38.99 radius=20 optional
  turnin 5501

step "ACCEPT [Bone Collector] from Bibbly F'utzbuckle." when level >= 33 and quest 5501 is not completed and quest 5501 is not active
  label: book1002
  goto "Desolace" 62.33 38.99 radius=20 optional
  accept 5501

step "ACCEPT [Kodo Roundup] from Smeed Scrabblescrew. Take the Kodo Kombobulator." when level >= 30 and quest 5561 is not completed and quest 5561 is not active
  label: book1005
  goto "Desolace" 60.86 61.86 radius=20 optional
  accept 5561

step "Tame five Aged, Dying or Ancient Kodos, one at a time." when quest 5561 is active and quest 5561 is not complete
  label: book1006
  goto "Desolace" 56 63 radius=20 optional
  use 13892
  complete 5561
  note: Use the Kodo Kombobulator, lead the animal to Smeed, then speak to the tamed kodo for credit. Keep the device for the hand-in.

step "TURN IN [Kodo Roundup] as soon as Smeed credits your fifth kodo." when quest 5561 is active and quest 5561 is complete
  label: spf13_roundup_now
  goto "Desolace" 60.86 61.86 radius=20 optional
  turnin 5561

step "Collect any missing Scorpashi Venom on the way into the graveyard." when quest 1459 is active and quest 1459 is not complete
  label: spf13_venom_recovery
  goto "Desolace" 55.72 63.67 radius=20 optional
  complete 1459 objective="Scorpashi Venom"
  note: Scorpashi Lashers in this area can supply the rest of the seven venom. Continue west to the Aged Kodos.

step "Collect three Aged Kodo Hides while looking for Kodo Bones." when quest 1459 is active and quest 1459 is not complete and quest 5501 is active and quest 5501 is not complete
  label: spf13_hides_with_bones
  complete-with: book1007
  goto "Desolace" 50.51 56.63 radius=20 optional
  complete 1459 objective="Aged Kodo Hide"
  note: Kill Aged Kodos as you pass them. Leave any kodo you are leading alive.

step "Loot 10 Kodo Bones among the skeletons in the graveyard." when quest 5501 is active and quest 5501 is not complete
  label: book1007
  waypoint "Desolace" 55.51 61.92 radius=20
  waypoint "Desolace" 52.92 61.36 radius=20
  waypoint "Desolace" 52.73 61.64 radius=20
  waypoint "Desolace" 52.36 61.08 radius=20
  waypoint "Desolace" 51.81 60.53 radius=20
  waypoint "Desolace" 50.32 60.53 radius=20
  waypoint "Desolace" 49.21 58.86 radius=20
  goto "Desolace" 48.89 58.81 radius=20 optional
  complete 5501
  note: Check the bone piles west toward 47.41, 57.67. Kill Aged Kodos along the way if you still need hides.

step "Finish collecting three Aged Kodo Hides in the graveyard." when quest 1459 is active and quest 1459 is not complete
  label: book1008
  goto "Desolace" 48.29 60.25 radius=20 optional
  complete 1459 objective="Aged Kodo Hide"

step "ACCEPT [Highway Robbery] at the Extinguished Campfire." when game is forever and level >= 30 and quest 79229 is not active and quest 79229 is not completed
  label: spf13_campfire
  waypoint "Desolace" 47.73 56.08 radius=20
  waypoint "Desolace" 47.54 54.97 radius=20
  goto "Desolace" 47.46 54.55 radius=20 optional
  accept 79229
  note: Look just north of the bone piles for the abandoned campsite.

step "TURN IN [Kodo Roundup] to Smeed Scrabblescrew." when (quest 5561 is active) and quest 5561 is complete
  label: book1009
  goto "Desolace" 60.86 61.86 radius=20 optional
  turnin 5561

step "TURN IN [Highway Robbery] to Bibbly F'utzbuckle." when game is forever and quest 79229 is active
  label: spf13_robbery_return
  waypoint "Desolace" 47.73 56.36 radius=20
  waypoint "Desolace" 48.66 55.80 radius=20
  waypoint "Desolace" 50.32 51.63 radius=20
  waypoint "Desolace" 54.22 46.07 radius=20
  waypoint "Desolace" 57.74 41.63 radius=20
  waypoint "Desolace" 61.26 39.40 radius=20
  waypoint "Desolace" 61.63 39.12 radius=20
  waypoint "Desolace" 62.00 39.12 radius=20
  goto "Desolace" 62.33 38.99 radius=20 optional
  turnin 79229

step "ACCEPT [On the Lam] from Bibbly F'utzbuckle." when game is forever and level >= 30 and quest 79235 is not active and quest 79235 is not completed and quest 79229 is completed
  label: spf13_lam_return
  goto "Desolace" 62.33 38.99 radius=20 optional
  accept 79235
  note: Carry this to Tokal in the Booty Bay tavern.

step "TURN IN [Bone Collector] to Bibbly F'utzbuckle." when (quest 5501 is active) and quest 5501 is complete
  label: book1010
  goto "Desolace" 62.33 38.99 radius=20 optional
  turnin 5501

step "GRIND Gelkis Centaur until Friendly with the Magram for [Brutal Politics]." when game is classic and (quest 1385 is active and quest 1385 is not complete)
  label: book1011a
  goto "Desolace" 36 79 radius=20 optional
  note: Use the reputation panel to mark Gelkis At War if needed. Do not start killing Magram yet. Loot Centaur Ears while grinding.
  complete 1385

step "TURN IN [Brutal Politics] to Warug." when game is classic and (quest 1385 is active and quest 1385 is complete)
  label: book1011
  goto "Desolace" 75.0 68.2 radius=20 optional
  note: Warug is Magram, not Gelkis. Only approach once Friendly.
  turnin 1385

step "ACCEPT [Assault on the Kolkar] from Warug." when game is classic and ((quest 1386 is not completed and quest 1386 is not active) and quest 1385 is completed)
  label: book1012
  goto "Desolace" 75.0 68.2 radius=20 optional
  accept 1386

step "Complete [Assault on the Kolkar] in the Kolkar camp." when game is classic and (quest 1386 is active and quest 1386 is not complete)
  label: book1014
  > Loot Carved Centaur Totems from the centaur you fight here. when game is forever and quest 93224 is active and quest 93224 is not complete
  goto "Desolace" 69.2 45.2 radius=20 optional
  complete 1386 objective="Kolkar Centaur"
  > KILL 12 Kolkar Centaur.
  complete 1386 objective="Kolkar Scout"
  > KILL 12 Kolkar Scouts.
  goto "Desolace" 72.0 44.7 radius=20 optional
  complete 1386 objective="Kolkar Mauler"
  > KILL 6 Kolkar Maulers.

step "TURN IN [Assault on the Kolkar] to Warug." when game is classic and ((quest 1386 is active) and quest 1386 is complete)
  label: book1017
  goto "Desolace" 75.0 68.2 radius=20 optional
  turnin 1386

step "ACCEPT [Broken Tears] from Warug." when game is classic and (quest 1369 is not completed and quest 1369 is not active and (quest 1367 is completed or quest 1386 is completed))
  label: book1013
  goto "Desolace" 75.0 68.2 radius=20 optional
  accept 1369

step "LOOT 3 Broken Tears from Tear of Theradras around (39.6, 93.5) for [Broken Tears]." when game is classic and (quest 1369 is active and quest 1369 is not complete)
  label: book1023
  goto "Desolace" 39.6 93.5 radius=20 optional
  complete 1369 objective="Broken Tears"

step "TURN IN [Broken Tears] to Warug." when game is classic and ((quest 1369 is active) and quest 1369 is complete)
  label: book1024
  goto "Desolace" 75.0 68.2 radius=20 optional
  turnin 1369
  note: SKIP [Gizmo for Warug] if you lack an Advanced Target Dummy. SKIP [A Conqueror's Crown], [A New Need for Shadow Protection] and [Big, No, MASSIVE Iron Axes] if offered. They require Magram standing and this route switches to Gelkis.

step "ACCEPT [Gizmo for Warug] from Warug. [OPTIONAL]" when game is classic and ((quest 1371 is not completed and quest 1371 is not active) and quest 1369 is completed and level >= 30 and rep 93 >= friendly and item 4392 >= 1)
  label: book1025
  optional
  goto "Desolace" 75.0 68.2 radius=20 optional
  note: Hand it in at Warug before switching allegiance.
  accept 1371

step "TURN IN [Gizmo for Warug] to Warug." when game is classic and (quest 1371 is active and quest 1371 is complete)
  label: spf21_1371_turnin
  goto "Desolace" 75.0 68.2 radius=20 optional
  turnin 1371
  note: SKIP [Khan Shaka] if offered. It needs a trip to Khan Shaka at the far southern edge of Desolace and is only reachable through the optional Gizmo branch.

step "Follow the southern trail toward Molkar in Gelkis Village." when game is forever and quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: cp160_molkar_road_01
  goto "Desolace" 61.26 39.40 radius=20

step "Follow the southern trail toward Molkar in Gelkis Village." when game is forever and quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: cp160_molkar_road_02
  goto "Desolace" 57.74 41.63 radius=20

step "Follow the southern trail toward Molkar in Gelkis Village." when game is forever and quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: cp160_molkar_road_03
  goto "Desolace" 54.22 46.07 radius=20

step "Follow the southern trail toward Molkar in Gelkis Village." when game is forever and quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: cp160_molkar_road_04
  goto "Desolace" 48.1 45.9 radius=20

step "Follow the southern trail toward Molkar in Gelkis Village." when game is forever and quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: cp160_molkar_road_05
  goto "Desolace" 44.8 51.8 radius=20

step "Follow the southern trail toward Molkar in Gelkis Village." when game is forever and quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: cp160_molkar_road_06
  goto "Desolace" 41.5 57.8 radius=20

step "Follow the southern trail toward Molkar in Gelkis Village." when game is forever and quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: cp160_molkar_road_07
  goto "Desolace" 41.0 66.3 radius=20

step "Follow the southern trail toward Molkar in Gelkis Village." when game is forever and quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: cp160_molkar_road_08
  goto "Desolace" 39.4 73.2 radius=20

step "Follow the southern trail toward Molkar in Gelkis Village." when game is forever and quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: cp160_molkar_road_09
  goto "Desolace" 36.2 79.2 radius=20

step "Follow the southern trail toward Molkar in Gelkis Village." when game is forever and quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: cp160_molkar_road_10
  goto "Desolace" 37.7 82.7 radius=20

step "Follow the southern trail toward Molkar in Gelkis Village." when game is forever and quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: cp160_molkar_road_11
  goto "Desolace" 36.2 83.7 radius=20

step "Follow the southern trail toward Molkar in Gelkis Village." when game is forever and quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: cp160_molkar_road_12
  goto "Desolace" 35.4 86.5 radius=20

step "TURN IN [Buying Friendship: Gelkis] to Molkar." when game is forever and quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: cp160_molkar_turn
  goto "Desolace" 35.7 92.2 radius=20 optional
  turnin 93227
  note: This supplies 3,000 Gelkis reputation. Keep all remaining totems for Economic Warfare.

step "Use spare Carved Centaur Totems for Gelkis reputation at Molkar." when game is forever and quest 93227 is completed and rep 92 >= friendly and rep 92 < honored and item 254432 >= 5
  label: cp160_spare_totems
  optional
  goto "Desolace" 35.7 92.2 radius=20 optional
  note: Turn in [Economic Warfare] with five spare totems at a time until Honored or out of totems. No XP is awarded. Never grind extra here.

step "Return north through Gelkis Village to Uthek." when game is forever and quest 93227 is completed and quest 1382 is active and rep 92 >= friendly
  label: cp160_gelkis_ready
  waypoint "Desolace" 35.4 86.5 radius=20
  waypoint "Desolace" 36.2 83.7 radius=20
  waypoint "Desolace" 37.7 82.7 radius=20
  goto "Desolace" 36.2 79.2 radius=20 optional
  complete 1382

step "GRIND Magram Centaur until Friendly with Gelkis for [Strange Alliance]." when quest 1382 is active and quest 1382 is not complete and (game is classic or (game is forever and quest 93227 is not completed and rep 92 >= neutral))
  label: book1018a
  > Loot Carved Centaur Totems from the centaur you fight here. when game is forever and quest 93224 is active and quest 93224 is not complete
  goto "Desolace" 70.8 76.7 radius=20 optional
  note: Classic: switch only after finishing Warug. Forever: the supplied friendship tote is the preferred way to gain standing; this is only a neutral-standing fallback. Never attack Gelkis. Mark Magram At War if needed.
  complete 1382

step "TURN IN [Strange Alliance] to Uthek the Wise." when quest 1382 is active and quest 1382 is complete
  label: book1018
  goto "Desolace" 36.2 79.2 radius=20 optional
  note: Uthek is Gelkis, not Magram; approach only when Friendly.
  turnin 1382
  note: SKIP [Khan Hratha] if offered. Group encounter.

step "ACCEPT [Raid on the Kolkar] from Uthek the Wise." when (quest 1384 is not completed and quest 1384 is not active) and quest 1382 is completed
  label: book1019
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 1384

step "Complete remaining Kolkar collections together." when (quest 1384 is active and quest 1384 is not complete) or (quest 1387 is active and quest 1387 is not complete) or (game is forever and quest 93224 is active and quest 93224 is not complete)
  label: book1021
  goto "Desolace" 72.7 46.7 radius=20 optional
  > Collect 10 Crude Charms. when quest 1384 is active
  complete 1384 objective="Crude Charm" when quest 1384 is active
  > Collect 15 Centaur Ears. when quest 1387 is active
  complete 1387 when quest 1387 is active
  > Collect 5 Carved Centaur Totems. when game is forever and quest 93224 is active
  complete 93224 when game is forever and quest 93224 is active
  note: Prefer level 30-31 Kolkar Centaur and Scouts. Finish only outstanding collections before leaving the Kolkar camp for Uthek.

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

step "Collect Carved Centaur Totems for the later Gelkis reputation hand-in." when game is forever and quest 93227 is completed and quest 1370 is active and rep 92 < honored and item 254432 < 15
  label: cp161_a_rep_reserve
  goto "Desolace" 69.7 76.6 radius=20 optional
  collect 254432 count=15
  > KILL Magram Wranglers and Windchasers; LOOT Carved Centaur Totems. Keep every totem.
  note: This is the same Magram camp as Stealing Supplies. Check 68.1, 75.5; 68.5, 76.7; 66.0, 78.6. Pull one at a time.
  note: You will gain 1,500 more reputation from Stealing Supplies and Ongeku. Stop early and choose Next if already Honored, or if Friendly progress is 4,500/6,000, or the current Friendly bar plus 750 per full batch of 5 carried totems reaches 4,500. Otherwise gather up to 15 total, including totems already in your bags.
  note: Keep these for Molkar on the later Shen'dralas visit. No need to visit the quartermaster now.

step "TURN IN [Stealing Supplies] to Uthek the Wise." when (quest 1370 is active) and quest 1370 is complete
  label: book1027
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1370

step "ACCEPT [Ongeku] from Uthek the Wise. Carry to Swamp of Sorrows (Chapter 25)." when (quest 1373 is not completed and quest 1373 is not active) and quest 1370 is completed and rep 92 >= friendly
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

step "Return to the upper camp at Nijel's Point."
  label: book1031
  waypoint "Desolace" 67.10 15.80 radius=20 when zone is "Desolace" and subzone is not "Nijel's Point"
  goto "Desolace" 66.2 9.6 radius=35
  note: Hearth if bound here and ready. Otherwise take the guarded uphill trail to the camp.

step "ACCEPT [Lost Shipping Crate] from the crate beside the flight master." when game is forever and zone is "Desolace" and level >= 36 and quest 94841 is not active and quest 94841 is not completed and quest 93443 is not active and quest 93443 is not completed and quest 94895 is not active and quest 94895 is not completed
  label: spf10_crate_last
  goto "Desolace" 64.59 10.34 radius=20 optional
  accept 94841
  note: Carry it to Friz Frazzlespark at Powderfuse Port in Chapter 26a. One crate is enough.

step "TURN IN [Centaur Bounty] to Corporal Melkins." when (quest 1387 is active) and quest 1387 is complete
  label: book0991
  goto "Desolace" 66.7 10.9 radius=20 optional
  turnin 1387

step "TURN IN [Carved Centaur Totems] to Captain Pentigast." when game is forever and quest 93224 is active and quest 93224 is complete
  label: give93224
  goto "Desolace" 66.67 10.94 radius=20 optional
  turnin 93224
  note: SKIP [Buying Friendship: Magram] if offered. Your next clan delivery is to Gelkis.

step "ACCEPT [Buying Friendship: Gelkis] from Captain Pentigast." when game is forever and level >= 30 and quest 93224 is completed and rep 92 >= neutral and quest 93227 is not completed and quest 93227 is not active and quest 93226 is not active and quest 93226 is not completed
  label: spf11_gelkis_depart
  goto "Desolace" 66.67 10.94 radius=20 optional
  accept 93227
  note: Keep the Totem Tote for Molkar. Follow the Gelkis delivery when the guide reaches it.

step "TURN IN [Reagents for Reclaimers Inc.] to Kreldig Ungor." when (quest 1459 is active) and quest 1459 is complete
  label: book1032
  goto "Desolace" 66.2 9.6 radius=20 optional
  turnin 1459
  note: SKIP the next [Reagents for Reclaimers Inc.] until the later Mannoroc Coven circuit; pick it up on the scheduled Nijel’s Point return.

step "TURN IN [The Karnitol Shipwreck] to Kreldig Ungor." when (quest 1456 is active) and quest 1456 is complete
  label: book1033a
  goto "Desolace" 66.2 9.6 radius=20 optional
  turnin 1456

step "ACCEPT [The Karnitol Shipwreck] from Kreldig; carry to Roetten Stonehammer in Ironforge." when (quest 1457 is not completed and quest 1457 is not active) and quest 1456 is completed
  label: book1033b
  goto "Desolace" 66.2 9.6 radius=20 optional
  accept 1457

step "TURN IN [Brother Anton] to Brother Anton." when zone is "Desolace" and quest 6141 is active
  label: spf15_21_6141t
  goto "Desolace" 66.5 7.94 radius=20 optional
  turnin 6141
  note: Take the stairs up inside the Nijel’s Point inn.

step "ACCEPT [Down the Scarlet Path] from Brother Anton." when zone is "Desolace" and level >= 34 and quest 261 is not active and quest 261 is not completed
  label: spf15_21_261a
  goto "Desolace" 66.5 7.94 radius=20 optional
  accept 261
  note: Brother Anton is upstairs in the inn. Keep this for the Valley of Bones.
]])
