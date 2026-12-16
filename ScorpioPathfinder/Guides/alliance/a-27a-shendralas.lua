ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 5501 "Bone Collector"
  quest 79229 "Highway Robbery"
  item 257685 "Totem Tote"
  quest 1467 "Reagents for Reclaimers Inc."
  quest 1459 "Reagents for Reclaimers Inc."
  quest 1466 "Reagents for Reclaimers Inc."
  quest 6141 "Brother Anton"
  quest 1052 "Down the Scarlet Path"
  quest 261 "Down the Scarlet Path"
  item 256061 "Uthek's Draenethyst Staff"
  item 256058 "Uthek's Staff"
  item 258661 "Uthek's Draenethyst Staff"
  quest 93678 "Abridged Notes on Draenethyst"
  quest 93465 "Notes on Draenethyst"
  quest 93464 "The Visiting Mage"
  zone 1443 "Desolace"
  zone 1445 "Dustwallow Marsh"
  zone 2652 "Shen'dralas"
  zone 1446 "Tanaris"
  quest 1373 "Ongeku"
  quest 93034 "Valley of Bones"
  quest 1374 "Khan Jehn"
  quest 1382 "Strange Alliance"
  quest 1387 "Centaur Bounty"
  quest 93224 "Carved Centaur Totems"
  quest 93227 "Buying Friendship: Gelkis"
  quest 92812 "Economic Warfare"
  quest 93062 "Bone Burying"
  quest 93128 "Khan Jehn"
  quest 93035 "Ravaging Ravagers"
  quest 93037 "Outing Outcasts"
  quest 93644 "Tattered Journal"
  quest 93041 "Facing the Truth"
  quest 92914 "Strange Pylons"
  quest 96010 "Fragments of the Pylons"
  quest 93044 "A Cleansing Cry"
  quest 93045 "Test Your Theory"
  quest 93058 "Saving Our Own"
  quest 96018 "Powering the Pylons"
  quest 93122 "Checking Things Out"
  quest 93016 "A Brief History Lesson"
  quest 93394 "Meeting the Magister"
  quest 99257 "A Heart of Crystal"
  quest 93450 "Phantasmal Problems"
  quest 93546 "Spectral Iron Ore"
  quest 93341 "Forlorn Gardens"
  quest 93362 "What They've Done to My Peonies"
  quest 93594 "Word of the Woods"
  quest 93601 "Passing the Blame"
  quest 93125 "Going Home"
  quest 96060 "Tempered Expectations"
  quest 93568 "Partially Digested Collar"
  item 254432 "Carved Centaur Totem"
  item 255875 "Necromantic Garb"
  item 260347 "Tattered Journal"
  item 259461 "Partially Digested Collar"
  item 255656 "Pylon Shard"

guide a-27a-shendralas
title: Chapter 27a: Shen'dralas (45-47)
group: Scorpio Leveling
games: forever
faction: alliance
levels: 45-47
version: 11
next: a-28-feralas

step "FLY Gadgetzan to Nijel's Point." when zone is "Tanaris"
  label: shda_fly_in
  > Choose the through flight to Nijel's Point if listed. Otherwise choose Theramore and speak to Baldruc when you land.
  note: QUEST LOG: this chapter adds up to about 7 quests at once. Keep about 7 slots free. Nijel's Point was learned in Chapter 21. Keep your hearthstone bound in Gadgetzan: it brings you back for Chapter 28.
  goto "Tanaris" 51.0 29.3 radius=20 optional
  fly "Nijel's Point"

step "Reach Desolace for Nijel's Point." when zone is not "Shen'dralas"
  label: spf10_desolace_arrival
  goto "Dustwallow Marsh" 67.46 51.20 radius=20 optional when zone is "Dustwallow Marsh" and subzone is "Theramore Isle"
  fly "Nijel's Point" when zone is "Dustwallow Marsh" and subzone is "Theramore Isle"
  enter "Desolace"
  note: Choose Nijel's Point if offered as a through flight. If you land in Theramore, take the next flight from Baldruc.

step "ARRIVE at Nijel's Point." when zone is not "Shen'dralas"
  label: shda_arrive
  > [Strange Alliance] is picked up here for a Gelkis delivery if you are Friendly and carrying their tote. Chapter 21 covers the reputation work. when level >= 30 and quest 1382 is available
  > SKIP [Brutal Politics] on this visit. The Forever route follows Gelkis exclusively; the rival Magram branch is Classic-only. when level >= 30 and quest 1385 is available
  > SKIP [Vahlarriel's Search] on this visit. The wagon starts the and fortress circuit in Chapter 21. when level >= 30 and quest 1437 is available
  > SKIP [Vahlarriel's Search] on this visit. It leads to Dalinda in Thunder Axe Fortress. Follow Chapter 21 for that circuit. when quest 1465 is completed and quest 1438 is available
  > SKIP [Vahlarriel's Vengeance] on this visit. Chapter 21 combines it with the search inside the fortress. when quest 1465 is completed and quest 97284 is available
  > SKIP [Lost Shipping Crate] here if offered. The Rebel Camp crate was an alternative, and the last scheduled visit to Friz has passed.
  goto "Desolace" 64.7 10.5 radius=20

step "TURN IN [Reagents for Reclaimers Inc.] to Kreldig Ungor." when zone is "Desolace" and quest 1459 is complete and quest 1459 is active
  label: spf15_27_1459t
  goto "Desolace" 66.17 9.68 radius=20 optional
  turnin 1459

step "ACCEPT [Reagents for Reclaimers Inc.] from Kreldig Ungor." when zone is "Desolace" and quest 1459 is completed and level >= 30 and quest 1466 is not active and quest 1466 is not completed
  label: spf15_27_1466a
  goto "Desolace" 66.17 9.68 radius=20 optional
  accept 1466
  note: Take all three reagents on the same Mannoroc Coven circuit.

step "TURN IN [Brother Anton] to Brother Anton." when zone is "Desolace" and quest 6141 is active
  label: spf15_27_6141t
  goto "Desolace" 66.5 7.94 radius=20 optional
  turnin 6141
  note: Take the stairs up inside the Nijel’s Point inn.

step "ACCEPT [Down the Scarlet Path] from Brother Anton." when zone is "Desolace" and level >= 34 and quest 261 is not active and quest 261 is not completed
  label: spf15_27_261a
  goto "Desolace" 66.5 7.94 radius=20 optional
  accept 261
  note: Brother Anton is upstairs in the inn. Keep this for the Valley of Bones.

step "TURN IN [Centaur Bounty] to Corporal Melkins on arrival." when zone is "Desolace" and quest 1387 is complete
  label: spf12_bounty_ready
  goto "Desolace" 66.74 10.87 radius=20 optional
  turnin 1387

step "ACCEPT [Centaur Bounty] from Corporal Melkins if you missed it in Chapter 21." when zone is "Desolace" and level >= 30 and quest 1387 is available
  label: spf12_bounty_start
  goto "Desolace" 66.74 10.87 radius=20 optional
  accept 1387

step "ACCEPT [Carved Centaur Totems] from Captain Pentigast." when zone is "Desolace" and level >= 30 and quest 93224 is not completed and quest 93224 is not active
  label: shda_93224_accept
  goto "Desolace" 66.7 10.9 radius=20 optional
  accept 93224
  note: Alliance version (Horde has 93225). Its hand-in unlocks Buying Friendship: Gelkis (+3,000).

step "TURN IN [Carved Centaur Totems] to Captain Pentigast on arrival." when zone is "Desolace" and quest 93224 is complete
  label: spf11_nijel_ready
  goto "Desolace" 66.67 10.94 radius=20 optional
  turnin 93224

step "ACCEPT [Buying Friendship: Gelkis] from Captain Pentigast." when zone is "Desolace" and level >= 30 and (quest 93227 is not completed and quest 93227 is not active) and quest 93224 is completed and quest 93226 is not active and quest 93226 is not completed and rep 92 >= neutral
  label: spf12_gelkis_before_hunt
  goto "Desolace" 66.7 10.9 radius=20 optional
  accept 93227
  note: Carry the supplied Totem Tote to Molkar. Keep at least Neutral standing with Gelkis. SKIP [Buying Friendship: Magram]. Its delivery costs Gelkis standing.

step "Hunt Kolkar centaur for the items still needed." when zone is "Desolace" and ((quest 93224 is active and quest 93224 is not complete) or (quest 1387 is active and quest 1387 is not complete))
  label: shda_kolkar_totems
  waypoint "Desolace" 67.01 13.27 radius=20
  waypoint "Desolace" 67.01 15.50 radius=20
  waypoint "Desolace" 67.19 15.77 radius=20
  waypoint "Desolace" 67.38 18.83 radius=20
  waypoint "Desolace" 68.12 26.89 radius=20
  waypoint "Desolace" 69.60 33.56 radius=20
  waypoint "Desolace" 70.16 37.46 radius=20
  waypoint "Desolace" 70.16 43.02 radius=20
  waypoint "Desolace" 70.53 43.57 radius=20
  goto "Desolace" 70.46 44.08 radius=20 optional
  complete 93224 when quest 93224 is active
  > Loot 5 Carved Centaur Totems.
  complete 1387 when quest 1387 is active
  > Loot 15 Centaur Ears.
  note: Descend the guarded trail. At Kolkar Village, loot the centaur as you fight.

step "Follow the trail north out of Kolkar Village." when zone is "Desolace" and subzone is not "Nijel's Point" and (quest 93224 is complete or quest 1387 is complete) and (quest 93224 is not active or quest 93224 is complete) and (quest 1387 is not active or quest 1387 is complete)
  label: shda_to_nijel2_01
  goto "Desolace" 70.16 43.02 radius=20

step "Continue north through the valley." when zone is "Desolace" and subzone is not "Nijel's Point" and (quest 93224 is complete or quest 1387 is complete) and (quest 93224 is not active or quest 93224 is complete) and (quest 1387 is not active or quest 1387 is complete)
  label: shda_to_nijel2_02
  goto "Desolace" 70.16 34.95 radius=20

step "Follow the lower trail toward Nijel’s Point." when zone is "Desolace" and subzone is not "Nijel's Point" and (quest 93224 is complete or quest 1387 is complete) and (quest 93224 is not active or quest 93224 is complete) and (quest 1387 is not active or quest 1387 is complete)
  label: shda_to_nijel2_03
  goto "Desolace" 68.49 28.84 radius=20

step "Approach the guards below the camp." when zone is "Desolace" and subzone is not "Nijel's Point" and (quest 93224 is complete or quest 1387 is complete) and (quest 93224 is not active or quest 93224 is complete) and (quest 1387 is not active or quest 1387 is complete)
  label: shda_to_nijel2_04
  goto "Desolace" 67.56 21.06 radius=20

step "Take the guarded trail uphill." when zone is "Desolace" and subzone is not "Nijel's Point" and (quest 93224 is complete or quest 1387 is complete) and (quest 93224 is not active or quest 93224 is complete) and (quest 1387 is not active or quest 1387 is complete)
  label: shda_to_nijel2_05
  waypoint "Desolace" 67.19 15.77 radius=20
  goto "Desolace" 67.01 15.50 radius=20

step "Follow the ramp into Nijel’s Point." when zone is "Desolace" and subzone is not "Nijel's Point" and (quest 93224 is complete or quest 1387 is complete) and (quest 93224 is not active or quest 93224 is complete) and (quest 1387 is not active or quest 1387 is complete)
  label: shda_to_nijel2_06
  waypoint "Desolace" 67.01 11.88 radius=20
  goto "Desolace" 66.82 11.33 radius=20

step "TURN IN [Centaur Bounty] to Corporal Melkins." when zone is "Desolace" and quest 1387 is complete
  label: spf12_bounty_return
  goto "Desolace" 66.74 10.87 radius=20 optional
  turnin 1387

step "TURN IN [Carved Centaur Totems] to Captain Pentigast." when zone is "Desolace" and quest 93224 is complete
  label: shda_93224_turnin
  goto "Desolace" 66.7 10.9 radius=20 optional
  turnin 93224

step "ACCEPT [Buying Friendship: Gelkis] from Captain Pentigast." when zone is "Desolace" and level >= 30 and (quest 93227 is not completed and quest 93227 is not active) and quest 93224 is completed and quest 93226 is not active and quest 93226 is not completed and rep 92 >= neutral
  label: shda_93227_accept
  goto "Desolace" 66.7 10.9 radius=20 optional
  accept 93227
  note: Carry the supplied Totem Tote to Molkar. Keep at least Neutral standing with Gelkis. SKIP [Buying Friendship: Magram]. Its delivery costs Gelkis standing.

step "ACCEPT [Strange Alliance] from Pentigast for your visit to Gelkis Village." when zone is "Desolace" and level >= 30 and rep 92 >= friendly and quest 93227 is complete and quest 1382 is available
  label: spf12_gelkis_parallel
  goto "Desolace" 66.66 10.93 radius=20 optional
  accept 1382

step "RIDE SOUTH through Desolace to Uthek in Gelkis Village. (1/11)" when ((zone is "Desolace" and quest 1382 is complete) or quest 1373 is complete or (quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral) or (quest 1373 is completed and ((quest 93034 is not completed and quest 93034 is not active) or (quest 1374 is not completed and quest 1374 is not active)) and rep 92 >= friendly)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_uthek1_01
  goto "Desolace" 67.1 15.8 radius=20
  note: A long ride south (about 2,000 yd). Shen'dralas has no flight master; Gelkis Village and the Valley of Bones are the way in.

step "RIDE SOUTH through Desolace to Uthek in Gelkis Village. (2/11)" when ((zone is "Desolace" and quest 1382 is complete) or quest 1373 is complete or (quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral) or (quest 1373 is completed and ((quest 93034 is not completed and quest 93034 is not active) or (quest 1374 is not completed and quest 1374 is not active)) and rep 92 >= friendly)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_uthek1_02
  goto "Desolace" 63.2 21.8 radius=20

step "RIDE SOUTH through Desolace to Uthek in Gelkis Village. (3/11)" when ((zone is "Desolace" and quest 1382 is complete) or quest 1373 is complete or (quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral) or (quest 1373 is completed and ((quest 93034 is not completed and quest 93034 is not active) or (quest 1374 is not completed and quest 1374 is not active)) and rep 92 >= friendly)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_uthek1_03
  goto "Desolace" 59.3 27.9 radius=20

step "ACCEPT [Bone Collector] from Bibbly F’utzbuckle." when game is forever and zone is "Desolace" and level >= 33 and quest 79229 is completed and quest 5501 is not completed and quest 5501 is not active
  label: cp153_bones_pick
  goto "Desolace" 62.33 38.99 radius=20 optional
  accept 5501

step "RIDE SOUTH through Desolace to Uthek in Gelkis Village. (4/11)" when ((zone is "Desolace" and quest 1382 is complete) or quest 1373 is complete or (quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral) or (quest 1373 is completed and ((quest 93034 is not completed and quest 93034 is not active) or (quest 1374 is not completed and quest 1374 is not active)) and rep 92 >= friendly)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_uthek1_04
  goto "Desolace" 55.4 33.9 radius=20

step "TURN IN [The Visiting Mage] to Azore Aldamort." when game is forever and quest 93464 is active
  label: give93464
  goto "Desolace" 38.9 27.2 radius=20 optional
  turnin 93464
  note: From the northern road, turn west to Ethel Rethor. Rejoin the southbound road after the pickup.

step "ACCEPT [Notes on Draenethyst] from Azore Aldamort." when game is forever and level >= 30 and quest 93465 is not active and quest 93465 is not completed and quest 93464 is completed
  label: get93465
  goto "Desolace" 38.9 27.2 radius=20 optional
  accept 93465

step "RIDE SOUTH through Desolace to Uthek in Gelkis Village. (5/11)" when ((zone is "Desolace" and quest 1382 is complete) or quest 1373 is complete or (quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral) or (quest 1373 is completed and ((quest 93034 is not completed and quest 93034 is not active) or (quest 1374 is not completed and quest 1374 is not active)) and rep 92 >= friendly)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_uthek1_05
  goto "Desolace" 51.4 40.0 radius=20

step "RIDE SOUTH through Desolace to Uthek in Gelkis Village. (6/11)" when ((zone is "Desolace" and quest 1382 is complete) or quest 1373 is complete or (quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral) or (quest 1373 is completed and ((quest 93034 is not completed and quest 93034 is not active) or (quest 1374 is not completed and quest 1374 is not active)) and rep 92 >= friendly)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_uthek1_06
  goto "Desolace" 48.1 45.9 radius=20

step "RIDE SOUTH through Desolace to Uthek in Gelkis Village. (7/11)" when ((zone is "Desolace" and quest 1382 is complete) or quest 1373 is complete or (quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral) or (quest 1373 is completed and ((quest 93034 is not completed and quest 93034 is not active) or (quest 1374 is not completed and quest 1374 is not active)) and rep 92 >= friendly)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_uthek1_07
  goto "Desolace" 44.8 51.8 radius=20

step "Loot 10 Kodo Bones among the skeletons in the graveyard." when game is forever and quest 5501 is active and quest 5501 is not complete
  label: cp153_bones_obj
  waypoint "Desolace" 47.41 57.67 radius=20
  goto "Desolace" 48.89 58.81 radius=20 optional
  complete 5501
  note: Check the bone piles west toward 47.41, 57.67. Kill Aged Kodos along the way if you still need hides.

step "TURN IN [Bone Collector] to Bibbly F’utzbuckle." when game is forever and quest 5501 is active and quest 5501 is complete
  label: cp153_bones_reward
  waypoint "Desolace" 47.73 56.36 radius=20
  waypoint "Desolace" 48.66 55.80 radius=20
  waypoint "Desolace" 50.32 51.63 radius=20
  waypoint "Desolace" 54.22 46.07 radius=20
  waypoint "Desolace" 57.74 41.63 radius=20
  waypoint "Desolace" 61.26 39.40 radius=20
  goto "Desolace" 62.33 38.99 radius=20 optional
  turnin 5501

step "Return to the southern road toward Gelkis Village." when game is forever and zone is "Desolace"
  label: cp153_bones_road
  requires: cp153_bones_reward
  waypoint "Desolace" 61.26 39.40 radius=20
  waypoint "Desolace" 57.74 41.63 radius=20
  waypoint "Desolace" 54.22 46.07 radius=20
  waypoint "Desolace" 48.1 45.9 radius=20
  goto "Desolace" 44.8 51.8 radius=20

step "RIDE SOUTH through Desolace to Uthek in Gelkis Village. (8/11)" when ((zone is "Desolace" and quest 1382 is complete) or quest 1373 is complete or (quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral) or (quest 1373 is completed and ((quest 93034 is not completed and quest 93034 is not active) or (quest 1374 is not completed and quest 1374 is not active)) and rep 92 >= friendly)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_uthek1_08
  goto "Desolace" 41.5 57.8 radius=20

step "RIDE SOUTH through Desolace to Uthek in Gelkis Village. (9/11)" when ((zone is "Desolace" and quest 1382 is complete) or quest 1373 is complete or (quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral) or (quest 1373 is completed and ((quest 93034 is not completed and quest 93034 is not active) or (quest 1374 is not completed and quest 1374 is not active)) and rep 92 >= friendly)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_uthek1_09
  goto "Desolace" 41.0 66.3 radius=20

step "RIDE SOUTH through Desolace to Uthek in Gelkis Village. (10/11)" when ((zone is "Desolace" and quest 1382 is complete) or quest 1373 is complete or (quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral) or (quest 1373 is completed and ((quest 93034 is not completed and quest 93034 is not active) or (quest 1374 is not completed and quest 1374 is not active)) and rep 92 >= friendly)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_uthek1_10
  goto "Desolace" 39.4 73.2 radius=20

step "RIDE SOUTH through Desolace to Uthek in Gelkis Village. (11/11)" when ((zone is "Desolace" and quest 1382 is complete) or quest 1373 is complete or (quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral) or (quest 1373 is completed and ((quest 93034 is not completed and quest 93034 is not active) or (quest 1374 is not completed and quest 1374 is not active)) and rep 92 >= friendly)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_uthek1_11
  goto "Desolace" 36.2 79.2 radius=20

step "TURN IN [Strange Alliance] to Uthek the Wise." when zone is "Desolace" and quest 1382 is complete
  label: spf12_gelkis_reward
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1382
  > SKIP [Raid on the Kolkar] on this southern visit. Chapter 21 covers the Kolkar hunt and its follow-ups. when quest 1384 is available

step "TURN IN [Ongeku] to Uthek the Wise." when quest 1373 is active and quest 1373 is complete
  label: shda_1373_turnin
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1373
  note: The Draenethyst Shard from Chapter 25. Ongeku leads straight into the Forever Valley of Bones chain.

step "ACCEPT [Valley of Bones] from Uthek the Wise." when (quest 93034 is not completed and quest 93034 is not active) and quest 1373 is completed
  label: shda_93034_accept
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 93034

step "ACCEPT [Khan Jehn] from Uthek the Wise." when (quest 1374 is not completed and quest 1374 is not active) and quest 1373 is completed
  label: shda_1374_accept
  optional
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 1374
  note: Follow-up of Ongeku. Take it only if offered; the route passes Khan Jehn twice.

step "TURN IN [Buying Friendship: Gelkis] to Molkar." when quest 93227 is active and item 257685 >= 1 and rep 92 >= neutral
  label: shda_93227_turnin
  goto "Desolace" 35.7 92.2 radius=20 optional
  turnin 93227
  note: Molkar, the Gelkis quartermaster, stands at the south end of Gelkis Village. Each repeatable [Economic Warfare] turn-in gives 750 Gelkis reputation for 5 Carved Centaur Totems. Use any spare totems before leaving; no XP is awarded.

step "TURN IN [Economic Warfare] at Molkar until Honored or fewer than five totems remain." when quest 93034 is active and quest 93034 is not complete and quest 93227 is completed and rep 92 < honored and item 254432 >= 5
  label: cp15_economic_warfare
  goto "Desolace" 35.7 92.2 radius=20 optional
  note: Accept and turn in the repeatable quest at Molkar; each exchange consumes five totems and gives 750 Gelkis reputation. Repeat while needed and available. No visit to Magram is needed if already Honored. No XP is awarded.

step "Collect the remaining Carved Centaur Totems needed for Honored." when quest 93034 is active and quest 93034 is not complete and quest 93227 is completed and rep 92 < honored
  label: shda_rep_topup
  waypoint "Desolace" 35.4 86.5 radius=20
  waypoint "Desolace" 36.2 83.7 radius=20
  waypoint "Desolace" 36.2 79.2 radius=20
  goto "Desolace" 69.7 76.6 radius=20 optional
  collect 254432 count=15
  > KILL Magram Wranglers or Windchasers around 69.7,76.6; 68.1,75.5; 68.5,76.7; 66.0,78.6. LOOT Carved Centaur Totems.
  note: Stop early and choose Next if already Honored or when your Friendly bar plus 750 per full batch of 5 carried totems reaches 6,000. Never fight Gelkis. Do not wait for Valley of Bones to complete before returning to Molkar.

step "Return to Molkar with the totems collected." when quest 93034 is active and quest 93034 is not complete and quest 93227 is completed and rep 92 < honored
  label: cp161_a_rep_return
  requires: shda_rep_topup
  waypoint "Desolace" 36.2 79.2 radius=20
  waypoint "Desolace" 36.2 83.7 radius=20
  waypoint "Desolace" 35.4 86.5 radius=20
  goto "Desolace" 35.7 92.2 radius=20

step "TURN IN [Economic Warfare] until Gelkis is Honored." when quest 93034 is active and quest 93034 is not complete and quest 93227 is completed and rep 92 < honored
  label: shda_92812_turnin
  goto "Desolace" 35.7 92.2 radius=20 optional
  note: Exchange five totems per hand-in. Repeat until Honored. The previous step collected enough for a normal character following the route; if below Honored due to missed earlier quests, repeat the Magram totem collection before proceeding. No XP is awarded.

step "COMPLETE Valley of Bones reputation objective before entering the valley." when quest 93034 is active and quest 93034 is not complete and rep 92 >= honored
  label: cp161_a_honored_ready
  complete 93034
  note: You are Honored. Continue to Nerlokh.

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (1/10)" when ((quest 93034 is active and quest 93034 is complete)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_valley_01
  goto "Desolace" 35.4 86.5 radius=20
  note: Shen'dralas has no flight master. The only way in is this valley. Nerlokh stands at the southern entrance of the valley. Undead Ravagers roam the valley floor beside him.

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (2/10)" when ((quest 93034 is active and quest 93034 is complete)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_valley_02
  goto "Desolace" 36.2 83.7 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (3/10)" when ((quest 93034 is active and quest 93034 is complete)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_valley_03
  goto "Desolace" 40.1 80.6 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (4/10)" when ((quest 93034 is active and quest 93034 is complete)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_valley_04
  goto "Desolace" 42.9 84.8 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (5/10)" when ((quest 93034 is active and quest 93034 is complete)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_valley_05
  goto "Desolace" 45.3 86.2 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (6/10)" when ((quest 93034 is active and quest 93034 is complete)) or (zone is "Desolace" and (quest 261 is active and quest 261 is not complete))
  label: shda_to_valley_06
  goto "Desolace" 48.5 87.1 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (7/10)" when ((quest 93034 is active and quest 93034 is complete)) or (zone in ("Desolace", "Shen'dralas") and (quest 261 is active and quest 261 is not complete))
  label: shda_to_valley_07
  goto "Shen'dralas" 4.4 18.9 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (8/10)" when ((quest 93034 is active and quest 93034 is complete)) or (zone in ("Desolace", "Shen'dralas") and (quest 261 is active and quest 261 is not complete))
  label: shda_to_valley_08
  goto "Shen'dralas" 11.3 17.0 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (9/10)" when ((quest 93034 is active and quest 93034 is complete)) or (zone in ("Desolace", "Shen'dralas") and (quest 261 is active and quest 261 is not complete))
  label: shda_to_valley_09
  goto "Shen'dralas" 17.5 19.1 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (10/10)" when ((quest 93034 is active and quest 93034 is complete)) or (zone in ("Desolace", "Shen'dralas") and (quest 261 is active and quest 261 is not complete))
  label: shda_to_valley_10
  goto "Shen'dralas" 21.2 23.2 radius=20

step "COMPLETE [Valley of Bones]: reach Honored with the Gelkis Clan Centaur." when quest 93034 is active and quest 93034 is not complete
  label: cp75_93034_complete
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  complete 93034
  note: The only objective is Honored with the Gelkis Clan Centaur. If the hand-in button is grey, you are not Honored yet: go back to the Magram Village step (Magram centaur kills) or Economic Warfare at Molkar.

step "TURN IN [Valley of Bones] to Nerlokh." when quest 93034 is active and quest 93034 is complete
  label: shda_93034_turnin
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93034

step "ACCEPT [Ravaging Ravagers] from Nerlokh." when (quest 93035 is not completed and quest 93035 is not active) and quest 93034 is completed
  label: shda_93035_accept
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  accept 93035

step "ACCEPT [Outing Outcasts] from Nerlokh." when (quest 93037 is not completed and quest 93037 is not active) and quest 93034 is completed
  label: shda_93037_accept
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  accept 93037

step "Hunt Undead Ravagers and Outcast Necromancers on the valley floor." when (quest 93035 is active or quest 93037 is active) or ((quest 261 is active and quest 261 is not complete))
  label: shda_valley_loop
  goto "Shen'dralas" 23.0 21.3 radius=20 optional
  goto "Shen'dralas" 30.3 25.4 radius=20 optional
  complete 93035 objective=1 when quest 93035 is active
  > KILL 6 Undead Ravager (valley floor, 20-35, 6-30)
  goto "Shen'dralas" 31.6 25.5 radius=20 optional
  complete 93037 objective=1 when quest 93037 is active
  > KILL Outcast Necromancers (23-32, 24-26) and LOOT the Necromantic Garb.
  goto "Shen'dralas" 32.93 25.25 radius=20 optional when quest 261 is active and quest 261 is not complete
  complete 261 objective=1 when quest 261 is active
  > For Brother Anton, finish 30 Undead Ravagers here. The first six also count for Nerlokh when you carry both quests. when quest 261 is active
  note: Elder Thunder Lizards and Scorpashi wander the same floor. The Magram Necromancers and Necrokhans further east belong to the Magram chain; leave the Necrokhan elite alone.

step "AS YOU GO: if a Tattered Journal drops from an Outcast Necromancer, use it to start [Tattered Journal]." when quest 93644 is not completed and quest 93644 is not active and item 260347 >= 1
  label: shda_journal
  optional
  use 260347
  accept 93644
  note: A very rare drop: luck only, do not farm it. Hand it to Mordent Evenshade (the guide reminds you there).

step "TURN IN [Ravaging Ravagers] to Nerlokh." when quest 93035 is active
  label: shda_93035_turnin
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93035

step "TURN IN [Outing Outcasts] to Nerlokh." when quest 93037 is active
  label: shda_93037_turnin
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93037

step "ACCEPT [Facing the Truth] from Nerlokh." when (quest 93041 is not completed and quest 93041 is not active) and quest 93035 is completed and quest 93037 is completed
  label: shda_93041_accept
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  accept 93041
  note: Bring an Accursed Skull and a Gelkis Necromantic Garb to Uthek. If your garb went with Outing Outcasts, kill necromancers for another.

step "LOOT an Accursed Skull at the necromancer camp (and a garb if needed) for [Facing the Truth]." when quest 93041 is active and quest 93041 is not complete
  label: shda_93041_obj
  goto "Shen'dralas" 31.3 24.9 radius=20 optional
  complete 93041 objective=1
  > Loot the Accursed Skull.
  complete 93041 objective=2
  > Maintain Honored standing with the Gelkis Clan.
  note: Three Accursed Skulls stand at 31.3 24.9, 31.3 24.4 and 31.7 23.7.

step "CLICK the Shen'dralar Pylon to start [Strange Pylons] (western pylon)." when quest 92914 is not completed and quest 92914 is not active
  label: shda_92914_accept
  goto "Shen'dralas" 33.3 31.1 radius=25
  goto "Shen'dralas" 40.6 31.3 radius=25
  goto "Shen'dralas" 43.8 34.4 radius=20 optional
  accept 92914
  note: Decrepit Pylon Protectors (not elite, quick respawn) guard it. The pylon sits on a rise; the path climbs from 40.6 31.3.

step "Western pylon found for [Strange Pylons]." when quest 92914 is active and quest 92914 is not complete
  label: shda_92914_west
  goto "Shen'dralas" 43.8 34.4 radius=20 optional
  complete 92914 objective="Western pylon found"
  note: SKIP Orgrul's Magram quests in this valley ([Mountain of Bones], [Corrupting Tears], [Outcast Necromancers], [Proof of Concept], [Bone Raising], [No Mercy for the Weak]): they need Honored with the Magram and each costs 2,500 Gelkis reputation, which locks you out of the Gelkis chain you are on.

step "GO EAST to the eastern pylon above Bristleback Retreat. (1/3)" when quest 92914 is active and quest 92914 is not complete
  label: shda_to_epylon_01
  goto "Shen'dralas" 53.3 24.0 radius=20
  note: Bristleback quilboar (normal) and Corpsefeeders (ELITE, roaming 40-73, 14-54) share this area. Pull carefully.

step "GO EAST to the eastern pylon above Bristleback Retreat. (2/3)" when quest 92914 is active and quest 92914 is not complete
  label: shda_to_epylon_02
  goto "Shen'dralas" 63.5 23.6 radius=20

step "GO EAST to the eastern pylon above Bristleback Retreat. (3/3)" when quest 92914 is active and quest 92914 is not complete
  label: shda_to_epylon_03
  goto "Shen'dralas" 73.7 23.2 radius=20

step "Eastern pylon found for [Strange Pylons]." when quest 92914 is active and quest 92914 is not complete
  label: shda_92914_east
  goto "Shen'dralas" 73.7 23.2 radius=20 optional
  complete 92914 objective="Eastern pylon found"
  note: SKIP the Bristleback quests here: [Agamaggan's Blood] (Razorfen Downs dungeon), [Not on Squealing Terms] and [Forlorn Necklace] (need an item from Razorfen Downs), [Corpsefeeder's Carapace] (ELITE Corpsefeeder), [Bristleback Retreat] and [Long-Term Solutions] (Magram chain).

step "GO SOUTH to the temple of Shen'dralas. (1/7)" when quest 92914 is active and quest 92914 is not complete
  label: shda_to_temple1_01
  goto "Shen'dralas" 69.9 26.4 radius=20
  note: About 1,000 yd. Blind Screechers and Nascent Pylon Protectors (ELITE) roam 40-55, 45-65: stay on the open ground the waypoints follow.

step "GO SOUTH to the temple of Shen'dralas. (2/7)" when quest 92914 is active and quest 92914 is not complete
  label: shda_to_temple1_02
  goto "Shen'dralas" 69.0 36.6 radius=20

step "GO SOUTH to the temple of Shen'dralas. (3/7)" when quest 92914 is active and quest 92914 is not complete
  label: shda_to_temple1_03
  goto "Shen'dralas" 62.5 41.6 radius=20

step "GO SOUTH to the temple of Shen'dralas. (4/7)" when quest 92914 is active and quest 92914 is not complete
  label: shda_to_temple1_04
  goto "Shen'dralas" 56.8 50.4 radius=20

step "GO SOUTH to the temple of Shen'dralas. (5/7)" when quest 92914 is active and quest 92914 is not complete
  label: shda_to_temple1_05
  goto "Shen'dralas" 51.1 59.2 radius=20

step "GO SOUTH to the temple of Shen'dralas. (6/7)" when quest 92914 is active and quest 92914 is not complete
  label: shda_to_temple1_06
  goto "Shen'dralas" 47.5 61.1 radius=20

step "GO SOUTH to the temple of Shen'dralas. (7/7)" when quest 92914 is active and quest 92914 is not complete
  label: shda_to_temple1_07
  goto "Shen'dralas" 47.4 77.7 radius=20

step "Temple pylon found for [Strange Pylons]." when quest 92914 is active and quest 92914 is not complete
  label: shda_92914_temple
  goto "Shen'dralas" 47.4 77.7 radius=20 optional
  complete 92914 objective="Temple pylon found"
  note: The temple's Shen'dralar will not talk to you yet. They open up after [Meeting the Magister].

step "GO TO Mordent Evenshade on the rise north of the temple. (1/3)" when quest 92914 is active
  label: shda_to_mordent1_01
  goto "Shen'dralas" 46.7 60.7 radius=20
  note: Mordent stands on a rise. Climb it from the east side at 36.5 45.2.

step "GO TO Mordent Evenshade on the rise north of the temple. (2/3)" when quest 92914 is active
  label: shda_to_mordent1_02
  goto "Shen'dralas" 36.5 45.1 radius=20

step "GO TO Mordent Evenshade on the rise north of the temple. (3/3)" when quest 92914 is active
  label: shda_to_mordent1_03
  goto "Shen'dralas" 35.1 46.2 radius=20

step "TURN IN [Strange Pylons] to Mordent Evenshade." when quest 92914 is active
  label: shda_92914_turnin
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  turnin 92914

step "TURN IN [Tattered Journal] to Mordent Evenshade." when quest 93644 is active and quest 93644 is complete
  label: shda_93644_turnin
  optional
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  turnin 93644

step "ACCEPT [Fragments of the Pylons] from Mordent Evenshade." when (quest 96010 is not completed and quest 96010 is not active) and quest 92914 is completed
  label: shda_96010_accept
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  accept 96010

step "GO NORTH through the Valley of Bones toward Magram Village. (1/10)" when quest 96010 is active or quest 93041 is active
  label: shda_to_mshard_01
  goto "Shen'dralas" 36.2 45.0 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (2/10)" when quest 96010 is active or quest 93041 is active
  label: shda_to_mshard_02
  goto "Shen'dralas" 41.1 47.9 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (3/10)" when quest 96010 is active or quest 93041 is active
  label: shda_to_mshard_03
  goto "Shen'dralas" 44.7 46.4 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (4/10)" when quest 96010 is active or quest 93041 is active
  label: shda_to_mshard_04
  goto "Shen'dralas" 45.4 43.9 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (5/10)" when quest 96010 is active or quest 93041 is active
  label: shda_to_mshard_05
  goto "Shen'dralas" 43.6 34.2 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (6/10)" when quest 96010 is active or quest 93041 is active
  label: shda_to_mshard_06
  goto "Shen'dralas" 36.1 24.7 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (7/10)" when quest 96010 is active or quest 93041 is active
  label: shda_to_mshard_07
  goto "Shen'dralas" 35.4 20.7 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (8/10)" when quest 96010 is active or quest 93041 is active
  label: shda_to_mshard_08
  goto "Shen'dralas" 35.6 14.6 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (9/10)" when quest 96010 is active or quest 93041 is active
  label: shda_to_mshard_09
  goto "Shen'dralas" 40.6 7.7 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (10/10)" when quest 96010 is active or quest 93041 is active
  label: shda_to_mshard_10
  goto "Desolace" 68.1 79.1 radius=20

step "LOOT the Pylon Shard at the south end of Magram Village for [Fragments of the Pylons]." when (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is not complete)
  label: shda_96010_magram
  goto "Desolace" 68.1 79.1 radius=20 optional when quest 96010 is active
  complete 96010 objective=1 when quest 96010 is active
  note: Magram Wranglers and Windchasers guard it. Killing Magram also raises your Gelkis standing. If this shard does not tick, the step for the other shard still finishes it.
  goto "Shen'dralas" 37.0 4.2 radius=20 optional when quest 1374 is active
  complete 1374 when quest 1374 is active
  > If you took [Khan Jehn] from Uthek: Khan Jehn stands at 37.0 4.2, right beside this path. Kill him now for his head; Uthek is the next stop.

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (1/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shda_to_uthek2_01
  goto "Shen'dralas" 39.6 3.0 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (2/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shda_to_uthek2_02
  goto "Desolace" 61.3 79.0 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (3/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shda_to_uthek2_03
  goto "Desolace" 55.5 78.2 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (4/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shda_to_uthek2_04
  goto "Desolace" 52.4 76.3 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (5/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shda_to_uthek2_05
  goto "Desolace" 47.1 75.5 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (6/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shda_to_uthek2_06
  goto "Desolace" 43.9 75.6 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (7/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shda_to_uthek2_07
  goto "Desolace" 41.5 77.7 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (8/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shda_to_uthek2_08
  goto "Desolace" 36.2 79.2 radius=20

step "TURN IN [Facing the Truth] to Uthek the Wise." when quest 93041 is active
  label: shda_93041_turnin
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 93041

step "TURN IN [Khan Jehn] to Uthek the Wise." when quest 1374 is active and quest 1374 is complete
  label: shda_1374_turnin_early
  optional
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1374
  note: SKIP his follow-up [Khan Hratha]: it is a group quest.

step "ACCEPT [A Cleansing Cry] from Uthek the Wise." when (quest 93044 is not completed and quest 93044 is not active) and quest 93041 is completed
  label: shda_93044_accept
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 93044

step "LOOT the Pylon Shard in Gelkis Village for [Fragments of the Pylons]." when quest 96010 is active and quest 96010 is not complete
  label: shda_96010_gelkis
  goto "Desolace" 36.1 85.6 radius=20 optional
  complete 96010 objective=2
  note: Gelkis centaur stand around it; at Honored they are friendly.

step "ENTER Mulara's cave over the bridge; SPEAK with Mulara and LOOT 3 Tears of Theradras for [A Cleansing Cry]." when quest 93044 is active and quest 93044 is not complete
  label: shda_93044_obj
  goto "Desolace" 40.1 87.0 radius=25
  goto "Desolace" 38.0 87.0 radius=25
  goto "Desolace" 38.4 90.7 radius=25
  goto "Desolace" 38.6 92.0 radius=25
  goto "Desolace" 39.0 95.4 radius=10 optional
  complete 93044 objective=2
  > SPEAK with Mulara.
  complete 93044 objective=1
  > LOOT 3 Tears of Theradras beside her.
  note: The cave entrance is at 38.4 90.7: cross the bridge at 40.1 87.0, go west to 38.0 87.0 and south to the entrance, then down to Mulara (39.0 95.4). The two Tear of Theradras objects are beside her. Mulara is ELITE but friendly to the Gelkis. Leave the cave the way you came.

step "Retrace the Mulara cave approach to Gelkis Village. (1/4)"
  label: cp15_mulara_exit_1
  requires: shda_93044_obj
  goto "Desolace" 38.6 92.0 radius=20

step "Retrace the Mulara cave approach to Gelkis Village. (2/4)"
  label: cp15_mulara_exit_2
  requires: shda_93044_obj
  goto "Desolace" 38.4 90.7 radius=20

step "Retrace the Mulara cave approach to Gelkis Village. (3/4)"
  label: cp15_mulara_exit_3
  requires: shda_93044_obj
  goto "Desolace" 38.0 87.0 radius=20

step "Retrace the Mulara cave approach to Gelkis Village. (4/4)"
  label: cp15_mulara_exit_4
  requires: shda_93044_obj
  goto "Desolace" 40.1 87.0 radius=20

step "TURN IN [A Cleansing Cry] to Uthek the Wise." when quest 93044 is active
  label: shda_93044_turnin
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 93044
  note: Walk back out of the cave the way you came: 38.6 92.0, 38.4 90.7, 38.0 87.0.

step "ACCEPT [Test Your Theory] from Uthek the Wise." when (quest 93045 is not completed and quest 93045 is not active) and quest 93044 is completed
  label: shda_93045_accept
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 93045
  note: The staff and skull are together beside the pond on the road east.

step "GO BACK EAST through the valley mouth to Nerlokh. (1/8)" when quest 93045 is active or quest 96010 is active
  label: shda_to_nerlokh2_01
  goto "Desolace" 40.1 80.6 radius=20

step "Assemble Uthek’s Draenethyst Staff beside the pond." when (quest 93045 is active and quest 93045 is not complete) and item 256061 < 1
  label: shda_staff
  goto "Desolace" 42.39 81.91 radius=20 optional
  use 256058
  collect 256061 count=1 for=93045
  > Loot Uthek's Staff and use it with the crystal.

step "Dispel the curse on the skull by the pond." when (quest 93045 is active and quest 93045 is not complete)
  label: shda_dispel
  goto "Desolace" 42.4 82.22 radius=20 optional
  use 256061
  complete 93045 objective=2
  > Target the Accursed Skull and use the assembled staff.
  complete 93045 objective=3
  > Maintain Honored standing with the Gelkis Clan.

step "GO BACK EAST through the valley mouth to Nerlokh. (2/8)" when quest 93045 is active or quest 96010 is active
  label: shda_to_nerlokh2_02
  goto "Desolace" 42.9 84.8 radius=20

step "GO BACK EAST through the valley mouth to Nerlokh. (3/8)" when quest 93045 is active or quest 96010 is active
  label: shda_to_nerlokh2_03
  goto "Desolace" 45.3 86.2 radius=20

step "GO BACK EAST through the valley mouth to Nerlokh. (4/8)" when quest 93045 is active or quest 96010 is active
  label: shda_to_nerlokh2_04
  goto "Desolace" 48.5 87.1 radius=20

step "GO BACK EAST through the valley mouth to Nerlokh. (5/8)" when quest 93045 is active or quest 96010 is active
  label: shda_to_nerlokh2_05
  goto "Shen'dralas" 4.4 18.9 radius=20

step "GO BACK EAST through the valley mouth to Nerlokh. (6/8)" when quest 93045 is active or quest 96010 is active
  label: shda_to_nerlokh2_06
  goto "Shen'dralas" 11.3 17.0 radius=20

step "GO BACK EAST through the valley mouth to Nerlokh. (7/8)" when quest 93045 is active or quest 96010 is active
  label: shda_to_nerlokh2_07
  goto "Shen'dralas" 17.5 19.1 radius=20

step "GO BACK EAST through the valley mouth to Nerlokh. (8/8)" when quest 93045 is active or quest 96010 is active
  label: shda_to_nerlokh2_08
  goto "Shen'dralas" 21.2 23.2 radius=20

step "TURN IN [Test Your Theory] to Nerlokh." when quest 93045 is active
  label: shda_93045_turnin
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93045

step "ACCEPT [Saving Our Own] from Nerlokh." when (quest 93058 is not completed and quest 93058 is not active) and quest 93045 is completed
  label: shda_93058_accept
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  accept 93058

step "ACCEPT [Bone Burying] from Nerlokh." when level >= 35 and quest 93045 is completed and quest 93062 is not active and quest 93062 is not completed
  label: spf_93062_accept
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  accept 93062

step "GO TO Mordent Evenshade. (1/9)" when quest 96010 is active
  label: shda_to_mordent2_01
  goto "Shen'dralas" 24.9 26.4 radius=20

step "GO TO Mordent Evenshade. (2/9)" when quest 96010 is active
  label: shda_to_mordent2_02
  goto "Shen'dralas" 30.2 29.5 radius=20

step "GO TO Mordent Evenshade. (3/9)" when quest 96010 is active
  label: shda_to_mordent2_03
  goto "Shen'dralas" 33.3 31.1 radius=20

step "GO TO Mordent Evenshade. (4/9)" when quest 96010 is active
  label: shda_to_mordent2_04
  goto "Shen'dralas" 41.9 31.3 radius=20

step "GO TO Mordent Evenshade. (5/9)" when quest 96010 is active
  label: shda_to_mordent2_05
  goto "Shen'dralas" 44.9 37.5 radius=20

step "GO TO Mordent Evenshade. (6/9)" when quest 96010 is active
  label: shda_to_mordent2_06
  goto "Shen'dralas" 44.7 46.4 radius=20

step "GO TO Mordent Evenshade. (7/9)" when quest 96010 is active
  label: shda_to_mordent2_07
  goto "Shen'dralas" 40.5 47.5 radius=20

step "GO TO Mordent Evenshade. (8/9)" when quest 96010 is active
  label: shda_to_mordent2_08
  goto "Shen'dralas" 36.5 45.2 radius=20

step "GO TO Mordent Evenshade. (9/9)" when quest 96010 is active
  label: shda_to_mordent2_09
  goto "Shen'dralas" 35.1 46.2 radius=20

step "TURN IN [Fragments of the Pylons] to Mordent Evenshade." when quest 96010 is active
  label: shda_96010_turnin
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  turnin 96010

step "ACCEPT [Powering the Pylons] from Mordent Evenshade." when (quest 96018 is not completed and quest 96018 is not active) and quest 96010 is completed
  label: shda_96018_accept
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  accept 96018

step "GO TO the temple and climb to its top floor. (1/3)" when quest 96018 is active and quest 96018 is not complete
  label: shda_to_sieve_01
  goto "Shen'dralas" 36.5 45.1 radius=20
  note: Take the stairs inside at about 48.1 80.9: go up, turn right, and look for a large silver bowl of glowing water on the upper floor.

step "GO TO the temple and climb to its top floor. (2/3)" when quest 96018 is active and quest 96018 is not complete
  label: shda_to_sieve_02
  goto "Shen'dralas" 46.7 60.7 radius=20

step "GO TO the temple and climb to its top floor. (3/3)" when quest 96018 is active and quest 96018 is not complete
  label: shda_to_sieve_03
  goto "Shen'dralas" 46.1 78.1 radius=20

step "TAKE the Mana Sieve from the silver bowl on the top floor." when quest 96018 is active and quest 96018 is not complete
  label: shda_96018_sieve
  goto "Shen'dralas" 46.1 78.1 radius=10 optional
  complete 96018 objective=1
  note: If this does not tick, press > once you have the sieve.

step "AS YOU GO: catch blue mana sparks from Unstable Mana Rifts for 8 Coalesced Mana Crystals." when quest 96018 is active and quest 96018 is not complete
  label: shda_96018_crystals
  sticky
  collect 255667 count=8 for=96018
  note: Blue orbs fly out of Unstable Mana Rifts around Shen'dralas; stand in them. 4 crystals per pylon, 8 in all. Look along the walk north from the temple.

step "Follow the western path and USE Pile of Pylon Parts at the pylon if needed." when (quest 96018 is active and quest 96018 is not complete) or (quest 93062 is active and quest 93062 is not complete)
  label: shda_west_sweep
  goto "Shen'dralas" 47.2 73.9 radius=25
  goto "Shen'dralas" 46.7 61.0 radius=25
  goto "Shen'dralas" 45.6 42.4 radius=25
  goto "Shen'dralas" 43.8 34.4 radius=20 optional
  use 271882 when quest 96018 is active and quest 96018 is not complete
  complete 96018 objective=2 when quest 96018 is active
  > USE a Pile of Pylon Parts on the western pylon once you hold 4 crystals (it works from stealth).

step "USE the quest dispelling item on 8 Haggard Bones." when quest 93062 is active and quest 93062 is not complete
  label: shda_west_sweep_bones
  goto "Shen'dralas" 38.7 29.8 radius=20 optional
  goto "Shen'dralas" 47.4 34.4 radius=20 optional
  goto "Shen'dralas" 48.6 29.2 radius=20 optional
  goto "Shen'dralas" 50.0 23.2 radius=20 optional
  use 258661
  complete 93062 objective=1 when quest 93062 is active
  > Haggard Bones (8 needed; they respawn): 38.7 29.8, 47.4 34.4, 47.4 36.0, 48.6 29.2, 49.4 24.0, 50.0 23.2.
  complete 93062 objective=2 when quest 93062 is active
  > Keep Honored standing with the Gelkis Clan.

step "RESCUE 5 Gelkis Captives for [Saving Our Own]." when quest 93058 is active and quest 93058 is not complete
  label: shda_93058_obj
  goto "Shen'dralas" 52.9 24.2 radius=25
  goto "Shen'dralas" 56.3 24.8 radius=25
  goto "Shen'dralas" 60.6 26.9 radius=20 optional
  complete 93058 objective=1
  > Rescue five captives.
  complete 93058 objective=2
  > Maintain Honored standing with the Gelkis Clan.
  note: Gelkis Captives stand at 61.0 26.8, 60.6 27.3 and 60.1 26.2; wait for respawns. These are the same captives the Magram chain asks you to kill.

step "USE a Pile of Pylon Parts on the eastern pylon for [Powering the Pylons]." when quest 96018 is active and quest 96018 is not complete
  label: shda_96018_east
  goto "Shen'dralas" 66.0 25.0 radius=25
  goto "Shen'dralas" 70.8 27.4 radius=25
  goto "Shen'dralas" 73.7 23.2 radius=20 optional
  use 271882
  complete 96018 objective=3
  > Repair the eastern pylon.

step "GO WEST across the north of Shen'dralas back to Nerlokh. (1/8)" when quest 93062 is active or quest 93058 is active
  label: shda_to_nerlokh3_01
  goto "Shen'dralas" 66.0 25.0 radius=20
  note: About 1,100 yd. This one walk carries both Nerlokh hand-ins and the Checking Things Out pick-up, which is needed before the south half of the zone.

step "GO WEST across the north of Shen'dralas back to Nerlokh. (2/8)" when quest 93062 is active or quest 93058 is active
  label: shda_to_nerlokh3_02
  goto "Shen'dralas" 56.3 24.8 radius=20

step "GO WEST across the north of Shen'dralas back to Nerlokh. (3/8)" when quest 93062 is active or quest 93058 is active
  label: shda_to_nerlokh3_03
  goto "Shen'dralas" 50.5 25.6 radius=20

step "GO WEST across the north of Shen'dralas back to Nerlokh. (4/8)" when quest 93062 is active or quest 93058 is active
  label: shda_to_nerlokh3_04
  goto "Shen'dralas" 45.1 28.8 radius=20

step "GO WEST across the north of Shen'dralas back to Nerlokh. (5/8)" when quest 93062 is active or quest 93058 is active
  label: shda_to_nerlokh3_05
  goto "Shen'dralas" 39.7 28.6 radius=20

step "GO WEST across the north of Shen'dralas back to Nerlokh. (6/8)" when quest 93062 is active or quest 93058 is active
  label: shda_to_nerlokh3_06
  goto "Shen'dralas" 32.3 28.0 radius=20

step "GO WEST across the north of Shen'dralas back to Nerlokh. (7/8)" when quest 93062 is active or quest 93058 is active
  label: shda_to_nerlokh3_07
  goto "Shen'dralas" 26.7 26.5 radius=20

step "GO WEST across the north of Shen'dralas back to Nerlokh. (8/8)" when quest 93062 is active or quest 93058 is active
  label: shda_to_nerlokh3_08
  goto "Shen'dralas" 21.2 23.2 radius=20

step "TURN IN [Bone Burying] to Nerlokh." when quest 93062 is complete and quest 93062 is active
  label: spf_93062_turnin
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93062

step "TURN IN [Saving Our Own] to Nerlokh." when quest 93058 is active
  label: shda_93058_turnin
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93058

step "ACCEPT [Checking Things Out] from Nerlokh." when ((quest 93122 is not completed and quest 93122 is not active) and quest 93058 is completed) and quest 93062 is completed
  label: shda_93122_accept
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  accept 93122
  note: Investigate both points of interest on the southern circuit.

step "GO TO Mordent Evenshade. (1/9)" when quest 96018 is active
  label: shda_to_mordent3_01
  goto "Shen'dralas" 24.9 26.4 radius=20

step "GO TO Mordent Evenshade. (2/9)" when quest 96018 is active
  label: shda_to_mordent3_02
  goto "Shen'dralas" 30.2 29.5 radius=20

step "GO TO Mordent Evenshade. (3/9)" when quest 96018 is active
  label: shda_to_mordent3_03
  goto "Shen'dralas" 33.3 31.1 radius=20

step "GO TO Mordent Evenshade. (4/9)" when quest 96018 is active
  label: shda_to_mordent3_04
  goto "Shen'dralas" 41.9 31.3 radius=20

step "GO TO Mordent Evenshade. (5/9)" when quest 96018 is active
  label: shda_to_mordent3_05
  goto "Shen'dralas" 44.9 37.5 radius=20

step "GO TO Mordent Evenshade. (6/9)" when quest 96018 is active
  label: shda_to_mordent3_06
  goto "Shen'dralas" 44.7 46.4 radius=20

step "GO TO Mordent Evenshade. (7/9)" when quest 96018 is active
  label: shda_to_mordent3_07
  goto "Shen'dralas" 40.5 47.5 radius=20

step "GO TO Mordent Evenshade. (8/9)" when quest 96018 is active
  label: shda_to_mordent3_08
  goto "Shen'dralas" 36.5 45.2 radius=20

step "GO TO Mordent Evenshade. (9/9)" when quest 96018 is active
  label: shda_to_mordent3_09
  goto "Shen'dralas" 35.1 46.2 radius=20

step "TURN IN [Powering the Pylons] to Mordent Evenshade." when quest 96018 is active
  label: shda_96018_turnin
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  turnin 96018

step "ACCEPT [A Brief History Lesson] from Mordent Evenshade." when (quest 93016 is not completed and quest 93016 is not active) and quest 96018 is completed
  label: shda_93016_accept
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  accept 93016
  note: A talk-only quest: listen to Mordent, then hand it straight back.

step "TURN IN [A Brief History Lesson] to Mordent Evenshade." when quest 93016 is active
  label: shda_93016_turnin
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  turnin 93016

step "ACCEPT [Meeting the Magister] from Mordent Evenshade." when (quest 93394 is not completed and quest 93394 is not active) and quest 93016 is completed
  label: shda_93394_accept
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  accept 93394

step "GO TO the temple of Shen'dralas. (1/6)" when quest 93394 is active
  label: shda_to_temple2_01
  goto "Shen'dralas" 36.5 45.1 radius=20

step "GO TO the temple of Shen'dralas. (2/6)" when quest 93394 is active
  label: shda_to_temple2_02
  goto "Shen'dralas" 39.6 49.9 radius=20

step "GO TO the temple of Shen'dralas. (3/6)" when quest 93394 is active
  label: shda_to_temple2_03
  goto "Shen'dralas" 43.4 56.6 radius=20

step "GO TO the temple of Shen'dralas. (4/6)" when quest 93394 is active
  label: shda_to_temple2_04
  goto "Shen'dralas" 46.7 61.0 radius=20

step "GO TO the temple of Shen'dralas. (5/6)" when quest 93394 is active
  label: shda_to_temple2_05
  goto "Shen'dralas" 47.2 73.9 radius=20

step "GO TO the temple of Shen'dralas. (6/6)" when quest 93394 is active
  label: shda_to_temple2_06
  goto "Shen'dralas" 47.2 76.6 radius=20

step "TURN IN [Meeting the Magister] to Magister Kirandis." when quest 93394 is active
  label: shda_93394_turnin
  goto "Shen'dralas" 47.2 76.6 radius=20 optional
  turnin 93394
  note: The temple Shen'dralar now talk to you. Kirandis is one floor below the temple terrace (the temple has 3 floors). If the arrow says you have arrived but he is not there, go in at 47.2 76.6 and down.

step "ACCEPT [A Heart of Crystal] from Historian Biraxas." when (quest 99257 is not completed and quest 99257 is not active) and quest 93394 is completed
  label: shda_99257_accept
  goto "Shen'dralas" 45.7 77.6 radius=20 optional
  accept 99257
  note: SKIP [Mana Mania], which Biraxas offers after this one: it is a group quest against an ELITE Nascent Pylon Protector.

step "ACCEPT [Phantasmal Problems] from Vindael." when (quest 93450 is not completed and quest 93450 is not active) and quest 93394 is completed
  label: shda_93450_accept
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  accept 93450

step "LOOT the Unfinished Masterwork Sword from the anvil in front of Vindael, then DIE and RELEASE so it becomes the Phantasmal Blade." when quest 93450 is active and quest 93450 is not complete
  label: shda_93450_obj
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  complete 93450
  deathskip
  note: Take the sword off the anvil FIRST, unequip gear with durability, then jump off the temple cliff (or let mobs kill you). When you release, the sword turns into the Phantasmal Blade. A Spirit Healer is reported near Mordent Evenshade. Run back to your corpse, resurrect, re-equip, and hand in while alive.

step "TURN IN [Phantasmal Problems] to Vindael." when quest 93450 is active
  label: shda_93450_turnin
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  turnin 93450

step "ACCEPT [Spectral Iron Ore] from Vindael." when (quest 93546 is not completed and quest 93546 is not active) and quest 93450 is completed
  label: shda_93546_accept
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  accept 93546

step "ACCEPT [Forlorn Gardens] from Mithera." when (quest 93341 is not completed and quest 93341 is not active) and quest 93394 is completed
  label: shda_93341_accept
  goto "Shen'dralas" 53.0 76.0 radius=20 optional
  accept 93341

step "Examine the pedestal in the Forlorn Gardens." when (quest 93341 is active and quest 93341 is not complete)
  label: shda_gardens
  goto "Shen'dralas" 50.7 72.7 radius=25
  goto "Shen'dralas" 58.0 72.6 radius=25
  goto "Shen'dralas" 70.2 79.7 radius=20 optional
  complete 93341 objective=1

step "TURN IN [Forlorn Gardens] to Mithera." when quest 93341 is active
  label: shda_93341_turnin
  goto "Shen'dralas" 53.0 76.0 radius=20 optional
  turnin 93341

step "ACCEPT [What They've Done to My Peonies] from Mithera." when ((quest 93362 is not completed and quest 93362 is not active) and quest 93394 is completed) and quest 93341 is completed
  label: shda_93362_accept
  goto "Shen'dralas" 53.0 76.0 radius=20 optional
  accept 93362

step "ACCEPT [Word of the Woods] from Mithera." when ((quest 93594 is not completed and quest 93594 is not active) and quest 93394 is completed) and quest 93341 is completed
  label: shda_93594_accept
  goto "Shen'dralas" 53.0 76.0 radius=20 optional
  accept 93594

step "Cull the roses, tulips and marigolds in the Forlorn Gardens." when (quest 93362 is active and quest 93362 is not complete)
  label: shda_garden_flowers
  goto "Shen'dralas" 50.7 72.7 radius=25
  goto "Shen'dralas" 58.0 72.6 radius=25
  goto "Shen'dralas" 64.7 72.5 radius=20 optional
  complete 93362 objective=2 when quest 93362 is active
  > CULL 4 Rowdy Roses.
  complete 93362 objective=1 when quest 93362 is active
  > CULL 4 Terrible Tulips.
  complete 93362 objective=3 when quest 93362 is active
  > CULL 20 Malevolent Marigolds.
  > Roses and Tulips grow at 57-73, 65-83. Do not walk over Marigolds: they trample and hurt you (about 200 damage).

step "TURN IN [Word of the Woods] to Woodwyrd." when quest 93594 is active
  label: shda_93594_turnin
  goto "Shen'dralas" 69.9 71.8 radius=20 optional
  turnin 93594
  note: SKIP [Rot and Regret]. It requires water from Maraudon. [Passing the Blame] opens after that dungeon quest.

step "ACCEPT [Passing the Blame] from Woodwyrd." when ((quest 93601 is not completed and quest 93601 is not active) and quest 93594 is completed) and quest 93404 is completed
  label: shda_93601_accept
  optional
  goto "Shen'dralas" 69.9 71.8 radius=20 optional
  accept 93601

step "TURN IN [What They've Done to My Peonies] to Mithera." when quest 93362 is active
  label: shda_93362_turnin
  goto "Shen'dralas" 53.0 76.0 radius=20 optional
  turnin 93362

step "MINE 10 Spectral Iron Ore from Spectral Iron Deposits on the stone hillsides around the temple." when quest 93546 is active and quest 93546 is not complete
  label: shda_93546_obj
  goto "Shen'dralas" 40.1 73.7 radius=20 optional
  goto "Shen'dralas" 36.0 74.0 radius=20 optional
  complete 93546
  note: Deposits lie all around the temple hills (one here at 40.1 73.7, another at 30.2 54.1) and do not show on the minimap.

step "Explore the large tent in the Outcast Hideaway." when (quest 93122 is active and quest 93122 is not complete)
  label: shda_93122_obj_b
  goto "Shen'dralas" 32.25 71.11 radius=20 optional
  complete 93122 objective=2
  > Walk into the Outcast Hideaway tent.

step "ACCEPT [Going Home] from Rokren." when quest 93125 is not completed and quest 93125 is not active
  label: shda_93125
  optional
  goto "Shen'dralas" 34.2 77.9 radius=20 optional
  accept 93125
  note: OPTIONAL escort (+500 Gelkis, 2,700 XP). If you do not want it, press > to skip; the escort step then hides.

step "ESCORT Rokren out of the Outcast Hideaway for [Going Home]." when quest 93125 is active and quest 93125 is not complete
  label: shda_93125_obj
  optional
  goto "Shen'dralas" 34.2 77.9 radius=20 optional
  complete 93125
  note: If he dies, abandon and re-take it, or skip it. Hand it to Nerlokh when you leave the zone.

step "GO TO the second Spectral Iron Deposit if you still need ore." when quest 93546 is active and quest 93546 is not complete
  label: shda_93546_obj2
  optional
  goto "Shen'dralas" 30.2 54.1 radius=20 optional
  complete 93546

step "TURN IN [Spectral Iron Ore] to Vindael." when quest 93546 is active
  label: shda_93546_turnin
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  turnin 93546

step "ACCEPT [Tempered Expectations] from Vindael." when (quest 96060 is not completed and quest 96060 is not active) and quest 93546 is completed
  label: shda_96060_accept
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  accept 96060

step "WEAKEN Blind Screechers to 20% health or lower and USE the Phantasmal Blade to finish 8." when game is forever and quest 96060 is active and quest 96060 is not complete
  label: shda_north_mid
  goto "Shen'dralas" 46.7 61.0 radius=20
  goto "Shen'dralas" 49.9 62.6 radius=20 optional
  goto "Shen'dralas" 47.0 53.0 radius=20 optional
  use 271992 when item 271992 >= 1
  complete 96060 when quest 96060 is active
  > KILL 8 Blind Screecher with the blade.
  note: Target a normal bat; reduce its health without killing it, USE the quest blade, and repeat until eight credits. Bears at 46.6,50.8 also qualify; avoid elite protectors.

step "Optional: kill the Prowler for the collar while passing." when quest 93568 is not completed and quest 93568 is not active and item 259461 < 1
  label: shda_collar_optional
  optional
  goto "Shen'dralas" 51.8 59.2 radius=20 optional
  collect 259461 count=1 for=93568
  > The Prowler (51.8 59.2) can drop the Partially Digested Collar. It starts a quest (next step).

step "Collect the Depleted Crystal Heart from Decrepit Pylon Protectors." when quest 99257 is active and quest 99257 is not complete
  label: shda_crystal_heart
  goto "Shen'dralas" 45.6 41.6 radius=20 optional
  complete 99257 when quest 99257 is active
  > Decrepit Pylon Protectors at 44.9 44.5, 46.9 43.5 and 45.6 41.6 drop the hearts.

step "ACCEPT [Partially Digested Collar] from the collar in your bags." when item 259461 >= 1 and quest 93568 is not completed and quest 93568 is not active
  label: shda_93568_accept
  use 259461
  accept 93568

step "Explore the Magram Front tent." when (quest 93122 is active and quest 93122 is not complete)
  label: shda_93122_obj_m
  goto "Shen'dralas" 58.58 53.94 radius=20 optional
  complete 93122 objective=1
  > Enter the Magram Front.
  note: Give elite Corpsefeeders room on the approach.

step "TURN IN [Partially Digested Collar] to Liranne." when quest 93568 is active
  label: shda_93568_turnin
  goto "Shen'dralas" 47.4 66.2 radius=20 optional
  turnin 93568

step "TURN IN [Tempered Expectations] to Vindael." when quest 96060 is active
  label: shda_96060_turnin
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  turnin 96060

step "TURN IN [A Heart of Crystal] to Historian Biraxas." when quest 99257 is active
  label: shda_99257_turnin
  goto "Shen'dralas" 45.7 77.6 radius=20 optional
  turnin 99257

step "GO NORTH-EAST to Kog'thug the Brave at Bristleback Retreat. (1/5)" when quest 93601 is active
  label: shda_to_kogthug_01
  goto "Shen'dralas" 47.5 61.1 radius=20
  note: Only if you took [Passing the Blame].

step "GO NORTH-EAST to Kog'thug the Brave at Bristleback Retreat. (2/5)" when quest 93601 is active
  label: shda_to_kogthug_02
  goto "Shen'dralas" 56.0 50.0 radius=20

step "GO NORTH-EAST to Kog'thug the Brave at Bristleback Retreat. (3/5)" when quest 93601 is active
  label: shda_to_kogthug_03
  goto "Shen'dralas" 64.6 38.8 radius=20

step "GO NORTH-EAST to Kog'thug the Brave at Bristleback Retreat. (4/5)" when quest 93601 is active
  label: shda_to_kogthug_04
  goto "Shen'dralas" 71.2 35.7 radius=20

step "GO NORTH-EAST to Kog'thug the Brave at Bristleback Retreat. (5/5)" when quest 93601 is active
  label: shda_to_kogthug_05
  goto "Shen'dralas" 73.0 31.1 radius=20

step "TURN IN [Passing the Blame] to Kog'thug the Brave." when quest 93601 is active
  label: shda_93601_turnin
  optional
  goto "Shen'dralas" 73.0 31.1 radius=20 optional
  turnin 93601
  note: SKIP his follow-up [Agamaggan's Blood]: Razorfen Downs dungeon quest (Virulent Blood of Agamaggan). SKIP [Not on Squealing Terms]: it needs the Virulent Blood of Agamaggan from Razorfen Downs.

step "GO WEST along the north of the zone to Nerlokh. (1/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4k_01
  goto "Shen'dralas" 71.0 27.1 radius=20

step "GO WEST along the north of the zone to Nerlokh. (2/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4k_02
  goto "Shen'dralas" 64.9 23.7 radius=20

step "GO WEST along the north of the zone to Nerlokh. (3/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4k_03
  goto "Shen'dralas" 56.4 24.3 radius=20

step "GO WEST along the north of the zone to Nerlokh. (4/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4k_04
  goto "Shen'dralas" 47.9 24.8 radius=20

step "GO WEST along the north of the zone to Nerlokh. (5/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4k_05
  goto "Shen'dralas" 45.1 28.8 radius=20

step "GO WEST along the north of the zone to Nerlokh. (6/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4k_06
  goto "Shen'dralas" 37.1 28.4 radius=20

step "GO WEST along the north of the zone to Nerlokh. (7/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4k_07
  goto "Shen'dralas" 29.1 28.0 radius=20

step "GO WEST along the north of the zone to Nerlokh. (8/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4k_08
  goto "Shen'dralas" 21.2 23.2 radius=20

step "LEAVE the south: north past Mordent to the Valley of Bones and Nerlokh. (1/6)" when quest 93601 is not completed and quest 93601 is not active and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4_01
  goto "Shen'dralas" 47.2 67.0 radius=20
  note: About 1,100 yd. There is no flight master in Shen'dralas.

step "LEAVE the south: north past Mordent to the Valley of Bones and Nerlokh. (2/6)" when quest 93601 is not completed and quest 93601 is not active and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4_02
  goto "Shen'dralas" 46.9 54.5 radius=20

step "LEAVE the south: north past Mordent to the Valley of Bones and Nerlokh. (3/6)" when quest 93601 is not completed and quest 93601 is not active and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4_03
  goto "Shen'dralas" 43.6 34.2 radius=20

step "LEAVE the south: north past Mordent to the Valley of Bones and Nerlokh. (4/6)" when quest 93601 is not completed and quest 93601 is not active and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4_04
  goto "Shen'dralas" 41.9 31.3 radius=20

step "LEAVE the south: north past Mordent to the Valley of Bones and Nerlokh. (5/6)" when quest 93601 is not completed and quest 93601 is not active and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4_05
  goto "Shen'dralas" 29.1 28.0 radius=20

step "LEAVE the south: north past Mordent to the Valley of Bones and Nerlokh. (6/6)" when quest 93601 is not completed and quest 93601 is not active and (quest 93122 is active or quest 93125 is active)
  label: shda_to_nerlokh4_06
  goto "Shen'dralas" 21.2 23.2 radius=20

step "TURN IN [Checking Things Out] to Nerlokh." when quest 93122 is active
  label: shda_93122_turnin
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93122

step "TURN IN [Going Home] to Nerlokh." when quest 93125 is active
  label: shda_93125_turnin
  optional
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93125

step "ACCEPT [Khan Jehn] from Nerlokh." when level >= 35 and quest 93122 is completed and quest 93128 is not active and quest 93128 is not completed
  label: spf_93128_accept
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  accept 93128

step "GO NORTH-EAST out of the Valley of Bones to Khan Jehn. (1/4)" when quest 93128 is active or quest 1374 is active
  label: shda_to_khan_01
  goto "Shen'dralas" 22.0 10.6 radius=20

step "GO NORTH-EAST out of the Valley of Bones to Khan Jehn. (2/4)" when quest 93128 is active or quest 1374 is active
  label: shda_to_khan_02
  goto "Shen'dralas" 25.5 6.3 radius=20

step "GO NORTH-EAST out of the Valley of Bones to Khan Jehn. (3/4)" when quest 93128 is active or quest 1374 is active
  label: shda_to_khan_03
  goto "Shen'dralas" 37.7 2.7 radius=20

step "GO NORTH-EAST out of the Valley of Bones to Khan Jehn. (4/4)" when quest 93128 is active or quest 1374 is active
  label: shda_to_khan_04
  goto "Shen'dralas" 37.0 4.2 radius=20

step "KILL Khan Jehn at the south end of Magram Village for [Khan Jehn]." when quest 93128 is active or quest 1374 is active
  label: shda_93128_obj
  goto "Shen'dralas" 37.0 4.2 radius=20 optional
  complete 93128 objective=1 when quest 93128 is active
  complete 1374 when quest 1374 is active
  note: Khan Jehn (not elite) stands at 37.0 4.2 inside Magram Village's southern camp. If he is not up, wait at his tent.
  complete 93128 objective=2 when quest 93128 is active
  > Maintain Honored standing with the Gelkis Clan.

step "Approach the southeastern ravine from the north." when quest 93465 is active and quest 93465 is not complete
  label: shda_ravine
  goto "Desolace" 76 76 radius=20
  note: Take the right fork past the stables and climb to the invoker. Loot the Burning Keystone from the stone beside the invoker.

step "Defeat Gimashi and loot Gimashi’s Findings." when game is forever and quest 93465 is active and quest 93465 is not complete
  label: do93465
  goto "Desolace" 81 77 radius=20 optional
  complete 93465
  note: Return to the left fork. Open the fire barrier with the keystone, climb the spiral stairs and watch for Gimashi’s pet.

step "Leave the tower and retrace the ravine." when quest 93465 is active and quest 93465 is complete
  label: shda_leave
  goto "Desolace" 76 76 radius=20

step "GO WEST to Uthek the Wise. (1/9)" when quest 93128 is active or quest 1374 is active
  label: shda_to_uthek_final_01
  goto "Shen'dralas" 38.0 3.0 radius=20

step "GO WEST to Uthek the Wise. (2/9)" when quest 93128 is active or quest 1374 is active
  label: shda_to_uthek_final_02
  goto "Desolace" 65.0 79.2 radius=20

step "GO WEST to Uthek the Wise. (3/9)" when quest 93128 is active or quest 1374 is active
  label: shda_to_uthek_final_03
  goto "Desolace" 59.8 78.6 radius=20

step "GO WEST to Uthek the Wise. (4/9)" when quest 93128 is active or quest 1374 is active
  label: shda_to_uthek_final_04
  goto "Desolace" 54.5 78.0 radius=20

step "GO WEST to Uthek the Wise. (5/9)" when quest 93128 is active or quest 1374 is active
  label: shda_to_uthek_final_05
  goto "Desolace" 52.4 76.3 radius=20

step "GO WEST to Uthek the Wise. (6/9)" when quest 93128 is active or quest 1374 is active
  label: shda_to_uthek_final_06
  goto "Desolace" 47.3 75.5 radius=20

step "GO WEST to Uthek the Wise. (7/9)" when quest 93128 is active or quest 1374 is active
  label: shda_to_uthek_final_07
  goto "Desolace" 43.9 75.6 radius=20

step "GO WEST to Uthek the Wise. (8/9)" when quest 93128 is active or quest 1374 is active
  label: shda_to_uthek_final_08
  goto "Desolace" 41.5 77.7 radius=20

step "GO WEST to Uthek the Wise. (9/9)" when quest 93128 is active or quest 1374 is active
  label: shda_to_uthek_final_09
  goto "Desolace" 36.2 79.2 radius=20

step "TURN IN [Khan Jehn] to Uthek the Wise." when quest 93128 is complete and quest 93128 is active
  label: spf_93128_turnin
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 93128

step "TURN IN [Khan Jehn] to Uthek the Wise." when quest 1374 is active
  label: shda_1374_turnin
  optional
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1374
  note: SKIP [Khan Hratha], which Uthek offers next: it is a group quest.

step "Leave the valley by the northern pass." when zone is "Shen'dralas" and (quest 1466 is active and quest 1466 is not complete)
  label: spf15_shendra_origin
  enter "Shen'dralas"

step "Leave Shen'dralas through the northern Valley of Bones pass." when zone is "Shen'dralas"
  label: spf10_shendra_exit
  waypoint "Shen'dralas" 20.93 13.11 radius=20
  waypoint "Shen'dralas" 22.15 9.45 radius=20
  waypoint "Shen'dralas" 27.44 2.74 radius=20
  waypoint "Shen'dralas" 33.94 1.52 radius=20
  waypoint "Shen'dralas" 33.94 0.91 radius=20
  waypoint "Shen'dralas" 34.35 0.91 radius=20
  enter "Desolace"
  note: If you carry Azore’s notes, deliver them at Ethel Rethor on the northbound route. Finish outstanding work for Kreldig and Brother Anton at Nijel’s Point before hearthing to Gadgetzan.

step "Take the road west from the northern valley pass to Mannoroc Coven." when zone is "Desolace" and (quest 1466 is active and quest 1466 is not complete)
  label: spf15_exit_coven
  requires: spf15_shendra_origin
  waypoint "Desolace" 64.97 78.87 radius=20
  waypoint "Desolace" 64.23 79.15 radius=20
  waypoint "Desolace" 59.04 77.21 radius=20
  goto "Desolace" 56.46 75.72 radius=20

step "Take the road east from Gelkis Village." when zone is "Desolace" and subzone is "Gelkis Village" and (quest 1466 is active and quest 1466 is not complete)
  label: spf15_gelkis_origin
  enter "Desolace"

step "Follow the roads from Uthek toward Mannoroc Coven." when zone is "Desolace" and (quest 1466 is active and quest 1466 is not complete)
  label: spf15_gelkis_coven
  requires: spf15_gelkis_origin
  waypoint "Desolace" 39.39 73.59 radius=20
  waypoint "Desolace" 39.57 73.59 radius=20
  waypoint "Desolace" 41.98 66.92 radius=20
  waypoint "Desolace" 42.54 64.7 radius=20
  waypoint "Desolace" 45.13 60.53 radius=20
  waypoint "Desolace" 47.54 61.64 radius=20
  waypoint "Desolace" 48.1 63.31 radius=20
  waypoint "Desolace" 49.03 70.81 radius=20
  waypoint "Desolace" 53.1 76.09 radius=20
  goto "Desolace" 56.46 75.72 radius=20

step "Leave Nijel’s Point for Mannoroc Coven." when zone is "Desolace" and subzone is "Nijel's Point" and (quest 1466 is active and quest 1466 is not complete)
  label: spf15_nijel_origin
  enter "Desolace"

step "Take the switchback down from Nijel’s Point to the central road." when zone is "Desolace" and (quest 1466 is active and quest 1466 is not complete)
  label: spf15_coven_road_start
  requires: spf15_nijel_origin
  waypoint "Desolace" 67.10 15.80 radius=20
  waypoint "Desolace" 59.3 27.9 radius=20
  goto "Desolace" 51.4 40 radius=20

step "Follow the central road south to the coven." when zone is "Desolace" and (quest 1466 is active and quest 1466 is not complete)
  label: spf15_coven_from_nijel
  requires: spf15_coven_road_start
  waypoint "Desolace" 56.26 36.62 radius=20
  waypoint "Desolace" 61.63 37.73 radius=20
  waypoint "Desolace" 61.82 40.79 radius=20
  waypoint "Desolace" 61.82 48.85 radius=20
  waypoint "Desolace" 61.45 56.91 radius=20
  waypoint "Desolace" 59.04 64.14 radius=20
  waypoint "Desolace" 57.92 65.81 radius=20
  waypoint "Desolace" 57.18 67.2 radius=20
  goto "Desolace" 56.46 75.72 radius=20

step "Enter the eastern side of Mannoroc Coven." when zone is "Desolace" and (quest 1466 is active and quest 1466 is not complete)
  label: spf15_coven_field
  goto "Desolace" 56.46 75.72 radius=20

step "Gather all three reagents at Mannoroc Coven." when zone is "Desolace" and quest 1466 is active
  label: spf15_27_hunt
  goto "Desolace" 56.46 75.72 radius=20 optional
  complete 1466 objective=1
  > Loot 10 Felhound Brains from Mana Eaters or other felhounds.
  goto "Desolace" 54.4 76.94 radius=20 optional
  complete 1466 objective=2
  > Loot 10 Nether Wings from nether maidens and their kin.
  goto "Desolace" 51.56 83.17 radius=20 optional
  complete 1466 objective=3
  > Loot 10 Doomwarder Blood from normal Doomwarder Captains.
  note: Work south through the coven, taking all three drops as you go. Pull single enemies away from patrols. Give the elite Lord Azrethoc a wide berth.

step "Leave the coven for Azore’s hill at Ethel Rethor." when zone is "Desolace" and quest 1466 is active and quest 1466 is complete and quest 93465 is active and quest 93465 is complete
  label: spf15_coven_azore
  requires: spf15_coven_field
  waypoint "Desolace" 51.81 81.1 radius=20
  waypoint "Desolace" 50.7 73.31 radius=20
  waypoint "Desolace" 48.66 66.92 radius=20
  waypoint "Desolace" 47.73 61.92 radius=20
  waypoint "Desolace" 44.76 57.75 radius=20
  waypoint "Desolace" 44.39 52.47 radius=20
  waypoint "Desolace" 44.39 44.41 radius=20
  waypoint "Desolace" 42.91 36.62 radius=20
  waypoint "Desolace" 42.54 31.34 radius=20
  waypoint "Desolace" 41.98 29.95 radius=20
  waypoint "Desolace" 41.43 29.12 radius=20
  waypoint "Desolace" 39.76 28.56 radius=20
  goto "Desolace" 38.9 27.2 radius=20

step "Return north on the road to the foot of Nijel’s Point." when zone is "Desolace" and quest 1466 is active and quest 1466 is complete and (quest 93465 is not active or quest 93465 is not complete)
  label: spf15_coven_camp
  requires: spf15_coven_field
  waypoint "Desolace" 51.81 81.1 radius=20
  waypoint "Desolace" 50.7 73.31 radius=20
  waypoint "Desolace" 48.66 66.92 radius=20
  waypoint "Desolace" 48.47 58.86 radius=20
  waypoint "Desolace" 49.03 53.02 radius=20
  waypoint "Desolace" 49.58 44.96 radius=20
  waypoint "Desolace" 51.62 40.24 radius=20
  waypoint "Desolace" 54.96 33.84 radius=20
  waypoint "Desolace" 57.0 30.51 radius=20
  waypoint "Desolace" 60.89 25.23 radius=20
  waypoint "Desolace" 64.6 19.67 radius=20
  goto "Desolace" 67.1 15.8 radius=20

step "Follow the northbound trail from Gelkis Village to Azore at Ethel Rethor." when zone is "Desolace" and subzone is "Gelkis Village" and quest 93465 is active and quest 93465 is complete
  label: spf10_gelkis_azore_start
  enter "Desolace"

step "Follow the northbound trail from Gelkis Village to Azore at Ethel Rethor." when zone is "Desolace" and quest 93465 is active and quest 93465 is complete
  label: spf10_gelkis_azore
  requires: spf10_gelkis_azore_start
  waypoint "Desolace" 39.39 73.59 radius=20
  waypoint "Desolace" 39.57 73.59 radius=20
  waypoint "Desolace" 40.87 65.81 radius=20
  waypoint "Desolace" 41.43 57.75 radius=20
  waypoint "Desolace" 41.80 49.69 radius=20
  waypoint "Desolace" 41.80 41.63 radius=20
  waypoint "Desolace" 41.80 33.56 radius=20
  waypoint "Desolace" 41.80 30.23 radius=20
  waypoint "Desolace" 41.98 29.95 radius=20
  waypoint "Desolace" 41.43 29.12 radius=20
  waypoint "Desolace" 39.76 28.56 radius=20
  waypoint "Desolace" 39.02 27.45 radius=20
  goto "Desolace" 38.9 27.2 radius=20

step "Head northwest from the ravine to Azore at Ethel Rethor." when zone is "Desolace" and subzone in ("Shadowbreak Ravine", "Magram Village") and quest 93465 is active and quest 93465 is complete
  label: spf10_ravine_azore_start
  enter "Desolace"

step "Head northwest from the ravine to Azore at Ethel Rethor." when zone is "Desolace" and quest 93465 is active and quest 93465 is complete
  label: spf10_ravine_azore
  requires: spf10_ravine_azore_start
  waypoint "Desolace" 75.72 71.09 radius=20
  waypoint "Desolace" 73.86 68.59 radius=20
  waypoint "Desolace" 71.46 61.64 radius=20
  waypoint "Desolace" 68.86 54.69 radius=20
  waypoint "Desolace" 68.49 52.47 radius=20
  waypoint "Desolace" 67.19 44.96 radius=20
  waypoint "Desolace" 64.23 40.51 radius=20
  waypoint "Desolace" 61.08 34.68 radius=20
  waypoint "Desolace" 58.85 27.45 radius=20
  waypoint "Desolace" 57.74 25.78 radius=20
  waypoint "Desolace" 55.14 21.33 radius=20
  waypoint "Desolace" 54.77 22.45 radius=20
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
  goto "Desolace" 38.9 27.2 radius=20

step "Reach Azore Aldamort at Ethel Rethor." when quest 93465 is active and quest 93465 is complete
  label: shda_return_azore
  goto "Desolace" 38.9 27.2 radius=20
  note: Approach the tower from the east. Deliver the notes before returning to Gadgetzan.

step "TURN IN [Notes on Draenethyst] to Azore Aldamort." when game is forever and quest 93465 is active and quest 93465 is complete
  label: give93465
  goto "Desolace" 38.9 27.2 radius=20 optional
  turnin 93465

step "ACCEPT [Abridged Notes on Draenethyst] from Azore Aldamort." when game is forever and level >= 30 and quest 93678 is not active and quest 93678 is not completed and quest 93465 is completed
  label: get93678
  goto "Desolace" 38.9 27.2 radius=20 optional
  accept 93678
  note: Carry the notes to Magtoor in Chapter 34.

step "From Gelkis Village, head north to the foot of the Nijel's Point trail." when zone is "Desolace" and subzone is "Gelkis Village"
  label: spf10_nijel_gelkis_start
  enter "Desolace"

step "From Gelkis Village, head north to the foot of the Nijel's Point trail." when zone is "Desolace" and subzone is not "Nijel's Point"
  label: spf10_nijel_gelkis
  requires: spf10_nijel_gelkis_start
  waypoint "Desolace" 39.39 73.59 radius=20
  waypoint "Desolace" 39.57 73.59 radius=20
  waypoint "Desolace" 40.87 65.81 radius=20
  waypoint "Desolace" 41.43 57.75 radius=20
  waypoint "Desolace" 44.02 53.58 radius=20
  waypoint "Desolace" 44.39 52.74 radius=20
  waypoint "Desolace" 48.10 47.19 radius=20
  waypoint "Desolace" 51.25 40.79 radius=20
  waypoint "Desolace" 54.77 34.68 radius=20
  waypoint "Desolace" 56.81 30.79 radius=20
  waypoint "Desolace" 60.70 25.50 radius=20
  waypoint "Desolace" 64.41 19.94 radius=20
  waypoint "Desolace" 66.82 16.05 radius=20
  goto "Desolace" 67.1 15.8 radius=20
  note: Finish your deliveries at Nijel’s Point before using your Gadgetzan hearthstone.

step "Leave Azore's hill to the east, then follow the northern approach to Nijel's Point." when zone is "Desolace" and subzone is "Ethel Rethor"
  label: spf10_nijel_ethel_start
  enter "Desolace"

step "Leave Azore's hill to the east, then follow the northern approach to Nijel's Point." when zone is "Desolace" and subzone is not "Nijel's Point"
  label: spf10_nijel_ethel
  requires: spf10_nijel_ethel_start
  waypoint "Desolace" 39.76 28.56 radius=20
  waypoint "Desolace" 42.35 28.84 radius=20
  waypoint "Desolace" 47.54 28.01 radius=20
  waypoint "Desolace" 50.14 25.23 radius=20
  waypoint "Desolace" 52.36 21.89 radius=20
  waypoint "Desolace" 54.40 21.06 radius=20
  waypoint "Desolace" 54.96 21.06 radius=20
  waypoint "Desolace" 54.96 21.33 radius=20
  waypoint "Desolace" 59.78 18.00 radius=20
  waypoint "Desolace" 65.15 17.16 radius=20
  waypoint "Desolace" 66.82 16.05 radius=20
  goto "Desolace" 67.1 15.8 radius=20
  note: Finish your deliveries at Nijel’s Point before using your Gadgetzan hearthstone.

step "Climb the trail to Baritanas Skyriver at Nijel's Point." when zone is "Desolace"
  label: spf10_nijel_platform
  > SKIP [Lost Shipping Crate] here if offered. The Rebel Camp crate was an alternative, and the last scheduled visit to Friz has passed.
  waypoint "Desolace" 67.10 15.80 radius=20
  waypoint "Desolace" 67.01 15.50 radius=20
  waypoint "Desolace" 67.01 12.44 radius=20
  waypoint "Desolace" 65.89 10.49 radius=20
  waypoint "Desolace" 65.34 10.22 radius=20
  waypoint "Desolace" 64.97 10.22 radius=20
  goto "Desolace" 64.67 10.44 radius=20
  note: Stay on the switchback up to the hippogryph platform. Visit Kreldig below the inn and Brother Anton upstairs if you have a delivery before leaving.

step "TURN IN [Reagents for Reclaimers Inc.] to Kreldig Ungor." when zone is "Desolace" and quest 1466 is complete and quest 1466 is active
  label: spf15_27_1466t
  goto "Desolace" 66.17 9.68 radius=20 optional
  turnin 1466

step "ACCEPT [Reagents for Reclaimers Inc.] from Kreldig Ungor." when zone is "Desolace" and quest 1466 is completed and level >= 30 and quest 1467 is not active and quest 1467 is not completed
  label: spf15_27_1467a
  goto "Desolace" 66.17 9.68 radius=20 optional
  accept 1467
  note: Keep Leftwitch’s Package for Roetten in Ironforge.

step "TURN IN [Down the Scarlet Path] to Brother Anton." when zone is "Desolace" and quest 261 is complete and quest 261 is active
  label: spf15_27_261t
  goto "Desolace" 66.5 7.94 radius=20 optional
  turnin 261

step "ACCEPT [Down the Scarlet Path] from Brother Anton." when zone is "Desolace" and quest 261 is completed and level >= 34 and quest 1052 is not active and quest 1052 is not completed
  label: spf15_27_1052a
  goto "Desolace" 66.5 7.94 radius=20 optional
  accept 1052
  note: Deliver the Letter of Commendation to Raleigh in Southshore.

step "Take the flight toward Gadgetzan." when zone is "Desolace"
  label: spf10_nijel_flight
  goto "Desolace" 64.67 10.44 radius=20 optional
  fly "Gadgetzan"
  note: Choose Gadgetzan if offered as a through flight. If only Theramore is offered, take it and speak to Baldruc when you land. If your hearthstone is ready and bound to Gadgetzan, use it now.

step "Reach Tanaris for the return to Gadgetzan."
  label: spf10_tanaris_arrival
  goto "Dustwallow Marsh" 67.46 51.20 radius=20 optional when zone is "Dustwallow Marsh" and subzone is "Theramore Isle"
  fly "Gadgetzan" when zone is "Dustwallow Marsh" and subzone is "Theramore Isle"
  enter "Tanaris"
  note: Stay aboard a through flight. If you land at Theramore, ask Baldruc for Gadgetzan. If it is unavailable, use your Gadgetzan hearth or take the western road to the Barrens, the Great Lift and the Shimmering Flats.

step "Return to the Gadgetzan inn for Chapter 28."
  label: shda_hearth_out
  > SKIP [Troll Temper]. Its trolls are inside Zul'Farrak. when level >= 40 and quest 3042 is available
  > Marin's [The Thirsty Goblin] is scheduled for the Thistleshrub Valley hunt in Chapter 31. when level >= 44 and quest 2605 is available
  > SKIP [A Good Head On Your Shoulders] if Trenton offers it. It is a blacksmithing assignment. when level >= 40 and skill "Blacksmithing" >= 210 and (quest 2760 is completed or quest 2764 is completed) and quest 2771 is available and (game is forever or class in ("warrior", "paladin"))
  > SKIP [The World At Your Feet] if Trenton offers it. It is a blacksmithing assignment. when level >= 40 and skill "Blacksmithing" >= 210 and (quest 2760 is completed or quest 2764 is completed) and quest 2772 is available
  > SKIP [The Mithril Kid] if Trenton offers it. It is a blacksmithing assignment. when level >= 40 and skill "Blacksmithing" >= 210 and (quest 2760 is completed or quest 2764 is completed) and quest 2773 is available
  > SKIP [Did You Lose This?]. It finishes Trenton's blacksmithing chain. when level >= 40 and skill "Blacksmithing" >= 210 and quest 2771 is completed and quest 2772 is completed and quest 2773 is completed and quest 3321 is available
  > SKIP [A Blue Light Bargain] if offered. Derotain teaches blacksmithing plans. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is available
  > SKIP [Imperial Plate Belt] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7653 is available
  > SKIP [Imperial Plate Boots] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7654 is available
  > SKIP [Imperial Plate Bracer] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7655 is available
  > SKIP [Imperial Plate Chest] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7656 is available
  > SKIP [Imperial Plate Helm] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7657 is available
  > SKIP [Imperial Plate Leggings] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7658 is available
  > SKIP [Imperial Plate Shoulders] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7659 is available
  > SKIP [Fire Plume Forged] if Krinkle offers it. The dungeon key costs two Thorium Bars and ends with elite Araj. when level >= 55 and quest 5538 is completed and quest 5801 is available and quest 5803 is available
  waypoint "Tanaris" 51.48 29.08 radius=20 when zone is "Tanaris"
  waypoint "Tanaris" 51.96 28.35 radius=20 when zone is "Tanaris"
  waypoint "Tanaris" 52.08 28.35 radius=20 when zone is "Tanaris"
  goto "Tanaris" 52.5 27.9 radius=45
  note: From the Alliance flight master, go through the town gates to the inn. A hearth bound to Gadgetzan also brings you here.
]])
