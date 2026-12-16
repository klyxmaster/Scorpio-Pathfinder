ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 647 "MacKreel's Moonshine"
  quest 634 "Plea to the Alliance"
  quest 537 "Dark Council"
  quest 669 "Sunken Treasure"
  quest 668 "Sunken Treasure"
  quest 666 "Sunken Treasure"
  quest 665 "Sunken Treasure"
  quest 693 "Wand over Fist"
  quest 661 "Hints of a New Plague?"
  quest 660 "Hints of a New Plague?"
  quest 657 "Hints of a New Plague?"
  quest 658 "Hints of a New Plague?"
  quest 659 "Hints of a New Plague?"
  quest 689 "A King's Tribute"
  quest 635 "Crystal in the Mountains"
  quest 690 "Malin's Request"
  quest 87318 "Hearts of the Lost"
  quest 88758 "Sentiments of the Lost"
  quest 92432 "An Alarming Request"
  quest 92872 "Dutiful Steps"
  quest 95315 "The Riverglades Report"
  quest 98059 "Hillsbrad's Hoard"
  quest 98071 "Brewer's Trade"
  quest 98219 "The Shamed Lieutenant"
  quest 98459 "A Lack of Virtue"
  zone 1416 "Alterac Mountains"
  zone 1417 "Arathi Highlands"
  zone 1445 "Dustwallow Marsh"
  zone 1424 "Hillsbrad Foothills"
  zone 1437 "Wetlands"
  quest 525 "Further Mysteries"
  quest 642 "The Princess Trapped"
  quest 651 "Stones of Binding"
  quest 662 "Deep Sea Salvage"
  quest 663 "Land Ho!"
  quest 664 "Drowned Sorrows"
  quest 681 "Northfold Manor"
  quest 691 "Worth Its Weight in Gold"
  item 4614 "Pendant of Myzrael"
  item 278543 "Pouch of Tomb Dust"
  item 279390 "Case of Fallrook Varietal"
  item 279386 "Sealed Company Request"
  item 4491 "Goggles of Gem Hunting"
  item 4492 "Elven Gem"
  item 4483 "Burning Key"
  item 4484 "Cresting Key"
  item 4485 "Thundering Key"
  item 4487 "Maiden's Folly Charts"
  item 4489 "Maiden's Folly Log"
  item 4488 "Spirit of Silverpine Charts"
  item 4490 "Spirit of Silverpine Log"
  item 4521 "Alterac Granite"
  item 4503 "Witherbark Tusk"
  item 4522 "Witherbark Medicine Pouch"
  item 5040 "Shadow Hunter Knife"

guide a-23-arathi
title: Chapter 23: Arathi Highlands & Southshore (35-38)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 35-38
version: 9
next: a-24-stranglethorn

step "Go to the Menethil boat at the end of the Theramore pier." when zone is "Dustwallow Marsh"
  label: book1075
  goto "Dustwallow Marsh" 71.7 56.7 radius=20

step "Ride the boat to Menethil Harbor and disembark." when zone is "Dustwallow Marsh"
  label: cross
  enter "Wetlands"

step "TURN IN [A Lack of Virtue] to Bart Tidewater." when game is forever and quest 98459 is active and zone is "Wetlands"
  label: a23_98459_turnin
  goto "Wetlands" 9.4 59 radius=20 optional
  turnin 98459

step "Learn the Menethil Harbor flight path from Shellei Brondir." when zone is "Wetlands" and taxi "Menethil Harbor" is not known
  label: harborFP
  goto "Wetlands" 9.5 59.7 radius=20 optional
  taxi "Menethil Harbor"

step "Go to Shellei Brondir in Menethil Harbor." when zone is "Wetlands" and taxi "Refuge Pointe" is known and (game is classic or (game is forever and quest 88758 is completed))
  label: harborTaxi
  goto "Wetlands" 9.5 59.7 radius=20

step "Fly to Refuge Pointe." when zone is "Wetlands" and taxi "Refuge Pointe" is known and (game is classic or (game is forever and quest 88758 is completed))
  label: book1076
  fly "Refuge Pointe"
  note: If there is no connection, follow the Wetlands road east and turn north at Dun Modr for Thandol Span.

step "Follow the road east from Menethil." when zone is "Wetlands" and (taxi "Refuge Pointe" is not known or (game is forever and quest 88758 is not completed))
  label: wetEast
  goto "Wetlands" 20.5 51.5 radius=20

step "Take the northern road toward Dun Modr." when zone is "Wetlands" and (taxi "Refuge Pointe" is not known or (game is forever and quest 88758 is not completed))
  label: wetFork
  goto "Wetlands" 49.5 47.0 radius=20

step "Stay on the causeway to Thandol Span." when zone is "Wetlands" and (taxi "Refuge Pointe" is not known or (game is forever and quest 88758 is not completed))
  label: wetNorth
  goto "Wetlands" 50.0 18.0 radius=20
  note: SKIP [The Thandol Span] from Rhag Garmason. Elite Dark Iron dwarves guard the eastern bridge.

step "ACCEPT [Hearts of the Lost] from Corma Villard near the bridge." when game is forever and level >= 28 and quest 87318 is not active and quest 87318 is not completed and zone is "Wetlands" and quest 88758 is not active and quest 88758 is not completed
  label: get87318
  goto "Wetlands" 49.9 12.6 radius=20 optional
  accept 87318
  note: Corma patrols the approach. Check the road from 49.7, 14.2 to 49.3, 10.4.

step "TURN IN [Hearts of the Lost] to Essene Villard at the span." when game is forever and quest 87318 is active
  label: give87318
  goto "Wetlands" 51.5 9.0 radius=20 optional
  turnin 87318

step "ACCEPT [Sentiments of the Lost] from Essene Villard." when game is forever and level >= 28 and quest 88758 is not active and quest 88758 is not completed and quest 87318 is completed and zone is "Wetlands"
  label: get88758
  goto "Wetlands" 51.5 9.0 radius=20 optional
  accept 88758

step "TURN IN [Sentiments of the Lost] to Corma Villard on the road." when game is forever and quest 88758 is active
  label: give88758
  goto "Wetlands" 49.9 12.6 radius=20 optional
  turnin 88758

step "Cross the intact span north into Arathi." when zone is "Wetlands"
  label: span
  requires: wetNorth
  goto "Wetlands" 50.1 8.0 radius=20
  note: Stay on the bridge above the water.

step "Reach Arathi Highlands. If flying, stay aboard until Refuge Pointe."
  label: arathi
  enter "Arathi Highlands"

step "Follow the road north of the span."
  label: spanNorth
  requires: wetNorth
  goto "Arathi Highlands" 44.0 92.0 radius=20

step "Stay north on the road to Refuge Pointe."
  label: spanFork
  requires: wetNorth
  goto "Arathi Highlands" 44.3 64.1 radius=20

step "Learn the Refuge Pointe flight path from Cedrik Prose." when taxi "Refuge Pointe" is not known
  label: refugeFP
  goto "Arathi Highlands" 45.73 46.10 radius=20 optional
  taxi "Refuge Pointe"

step "Resupply in Refuge Pointe. Keep your current hearth binding."
  label: book1077
  goto "Arathi Highlands" 45.83 47.56 radius=20
  note: SKIP [WANTED: Marez Cowl] and [WANTED: Otto and Falconcrest] on the board. Both are elite targets. Stay bound at your previous inn.

step "TURN IN [Plea to the Alliance] to Captain Nials." when quest 634 is active
  label: cp12_634_delivery
  goto "Arathi Highlands" 45.83 47.56 radius=20 optional
  turnin 634

step "TURN IN [Malin's Request] to Skuerto." when quest 690 is active
  label: give690
  goto "Arathi Highlands" 46.65 47.02 radius=20 optional
  turnin 690

step "ACCEPT [Northfold Manor] from Captain Nials." when quest 681 is not completed and quest 681 is not active
  label: book1078
  goto "Arathi Highlands" 45.8 47.6 radius=20 optional
  accept 681
  note: Clear Northfold Manor on the westbound loop after the eastern quests.

step "ACCEPT [The Riverglades Report] from Captain Nials." when game is forever and level >= 36 and quest 95315 is not active and quest 95315 is not completed
  label: reportFirst
  goto "Arathi Highlands" 45.83 47.56 radius=20 optional
  accept 95315
  note: Carry the correspondence to Demar Brant at Farholde Keep in Chapter 26a.

step "ACCEPT [Worth Its Weight in Gold] from Apprentice Kryten." when quest 691 is not completed and quest 691 is not active
  label: book1079
  goto "Arathi Highlands" 46.2 47.8 radius=20 optional
  accept 691
  note: Keep any Pendant of Myzrael. Collect the pendant before [The Princess Trapped].

step "FLY Refuge Pointe to Southshore for the deferred plague investigation." when level >= 30 and quest 659 is not active and quest 659 is not completed and taxi "Southshore" is known
  label: cp123_plague_fly_south
  goto "Arathi Highlands" 45.73 46.1 radius=20 optional
  fly "Southshore"

step "ACCEPT [Hints of a New Plague?] from Phin Odelic." when level >= 30 and quest 659 is not active and quest 659 is not completed and taxi "Southshore" is known
  label: cp123_plague_pickup
  requires: cp123_plague_fly_south
  goto "Hillsbrad Foothills" 50.35 59.05 radius=20 optional
  accept 659

step "FLY back to Refuge Pointe. Continue the eastern Arathi circuit." when quest 659 is active
  label: cp123_plague_return
  requires: cp123_plague_pickup
  goto "Hillsbrad Foothills" 49.34 52.27 radius=20 optional
  fly "Refuge Pointe"

step "TURN IN [Hints of a New Plague?] to Quae." when quest 659 is active
  label: book1082
  goto "Arathi Highlands" 60.2 53.8 radius=20 optional
  turnin 659

step "ACCEPT [Hints of a New Plague?] from Quae." when (quest 658 is not completed and quest 658 is not active) and quest 659 is completed
  label: book1083
  goto "Arathi Highlands" 60.2 53.8 radius=20 optional
  accept 658

step "Loot the Sealed Folder from the Forsaken Courier." when quest 658 is active and quest 658 is not complete
  label: book1084
  goto "Arathi Highlands" 60.22 59.12 radius=20 optional
  complete 658
  note: Watch the westbound road from Go'Shek Farm. Wait for a safe pull away from the guards. If unsafe, skip the patrol. The escort and delivery require the folder.

step "TURN IN [Hints of a New Plague?] to Quae." when quest 658 is active and quest 658 is complete
  label: book1085
  goto "Arathi Highlands" 60.20 53.82 radius=20 optional
  turnin 658

step "ACCEPT [Hints of a New Plague?] from Quae." when (quest 657 is not completed and quest 657 is not active) and quest 658 is completed
  label: book1086
  goto "Arathi Highlands" 60.2 53.8 radius=20 optional
  accept 657

step "TURN IN [Hints of a New Plague?] to Kinelory." when quest 657 is active
  label: book1087
  goto "Arathi Highlands" 60.2 53.9 radius=20 optional
  turnin 657
  note: SKIP the next [Hints of a New Plague?] farm escort if unsafe; hostile orcs and an ambush. Accept manually only if prepared.

step "Stay with Kinelory through the farm and back to Quae." when quest 660 is active and quest 660 is not complete
  label: do660
  optional
  goto "Arathi Highlands" 60.20 53.82 radius=20 optional
  complete 660
  note: Follow Kinelory until she finishes speaking. The pin marks her return point.

step "TURN IN [Hints of a New Plague?] to Quae." when quest 660 is active and quest 660 is complete
  label: book1089
  goto "Arathi Highlands" 60.20 53.82 radius=20 optional
  turnin 660

step "ACCEPT [Hints of a New Plague?] from Quae. Carry to Phin Odelic (Southshore)." when (quest 661 is not completed and quest 661 is not active) and quest 660 is completed
  label: book1090
  goto "Arathi Highlands" 60.2 53.8 radius=20 optional
  accept 661

step "Loot 4 Witherbark Medicine Pouches from Witch Doctors." when quest 691 is active and quest 691 is not complete
  label: book1097
  goto "Arathi Highlands" 69.61 66.59 radius=20 optional
  collect 4522 count=4 for=691
  note: Collect tusks from every Witherbark troll as you go.

step "Follow the lakeshore to the Witherbark cave entrance." when quest 691 is active and quest 691 is not complete and item 5040 < 1
  label: trollMouth
  goto "Arathi Highlands" 68.0 72.0 radius=20
  note: Clear the entrance first and keep runners from pulling more trolls.

step "Follow the tunnel toward the Shadow Hunters." when quest 691 is active and quest 691 is not complete and item 5040 < 1
  label: trollIn
  goto "Arathi Highlands" 68.0 74.0 radius=20

step "Kill Witherbark Shadow Hunters until one drops a Shadow Hunter Knife." when quest 691 is active and quest 691 is not complete and item 5040 < 1
  label: book1098
  goto "Arathi Highlands" 69.87 78.79 radius=20 optional
  collect 5040 count=1 for=691
  note: Check the inner bend near 68.58, 80.89 if needed.

step "Retrace the tunnel to the lake."
  label: trollBack
  requires: trollIn
  goto "Arathi Highlands" 68.0 74.0 radius=20

step "Leave the cave at the lakeshore."
  label: trollOut
  requires: trollMouth
  goto "Arathi Highlands" 68.0 72.0 radius=20

step "Kill ordinary Witherbark Trolls and finish collecting 10 Witherbark Tusks." when quest 691 is active and quest 691 is not complete
  label: book1096
  goto "Arathi Highlands" 66.02 62.87 radius=20 optional
  collect 4503 count=10 for=691
  complete 691

step "Check for a Pendant of Myzrael while hunting Witherbark trolls." when quest 635 is not active and quest 635 is not completed and quest 642 is not active and quest 642 is not completed and quest 651 is not active and quest 651 is not completed
  label: pendant
  goto "Arathi Highlands" 71.88 63.02 radius=20 optional
  optional
  collect 4614 count=1
  note: Check your bags first. This is a very rare breadcrumb. The main crystal chain can start without it. Also hunt Axe Throwers and Witch Doctors around the lake.

step "Use the Pendant of Myzrael to ACCEPT [Crystal in the Mountains]." when quest 635 is not active and quest 635 is not completed and quest 642 is not active and quest 642 is not completed and quest 651 is not active and quest 651 is not completed and item 4614 >= 1
  label: start635
  use 4614
  accept 635

step "TURN IN [Crystal in the Mountains] to the Shards of Myzrael." when quest 635 is active
  label: give635
  goto "Arathi Highlands" 62.51 33.74 radius=20 optional
  turnin 635

step "ACCEPT [The Princess Trapped] from the Shards of Myzrael." when level >= 30 and quest 642 is not active and quest 642 is not completed
  label: book1091
  goto "Arathi Highlands" 62.51 33.74 radius=20 optional
  accept 642

step "Stay south of Hammerfall and follow the road east." when (quest 642 is active) or (quest 642 is completed and quest 651 is not active and quest 651 is not completed)
  label: dryRoad
  goto "Arathi Highlands" 70.9 39.1 radius=20

step "Turn up the kobold trail past the Horde walls." when (quest 642 is active) or (quest 642 is completed and quest 651 is not active and quest 651 is not completed)
  label: dryRise
  goto "Arathi Highlands" 75.94 44.28 radius=20
  note: Collect Motes of Myzrael from the kobolds as you climb.

step "Follow the rising trail into Drywhisker Gorge." when (quest 642 is active) or (quest 642 is completed and quest 651 is not active and quest 651 is not completed)
  label: dryBend
  goto "Arathi Highlands" 80.04 40.05 radius=20

step "Enter the kobold cave." when (quest 642 is active) or (quest 642 is completed and quest 651 is not active and quest 651 is not completed)
  label: dryMouth
  goto "Arathi Highlands" 81.82 35.80 radius=20

step "Finish collecting 12 Motes of Myzrael from Drywhisker kobolds. Stay on the ledge path." when quest 642 is active and quest 642 is not complete
  label: book1092
  goto "Arathi Highlands" 82.76 35.98 radius=20 optional
  complete 642

step "Follow the tunnel up toward the crystal ledge." when quest 642 is active and quest 642 is complete or (quest 642 is completed and quest 651 is not active and quest 651 is not completed)
  label: dryInner
  goto "Arathi Highlands" 83.07 33.03 radius=20

step "TURN IN [The Princess Trapped] to the Iridescent Shards on the ledge." when quest 642 is active and quest 642 is complete
  label: book1093
  goto "Arathi Highlands" 84.31 30.95 radius=20 optional
  turnin 642

step "ACCEPT [Stones of Binding] from the Iridescent Shards." when quest 651 is not active and quest 651 is not completed and quest 642 is completed
  label: book1094
  goto "Arathi Highlands" 84.31 30.95 radius=20 optional
  accept 651

step "Retrace the passage from the ledge."
  label: dryBack
  requires: dryInner
  goto "Arathi Highlands" 83.07 33.03 radius=20

step "Leave the cave through the kobold tunnel."
  label: dryExit
  requires: dryMouth
  goto "Arathi Highlands" 81.82 35.80 radius=20

step "Descend by the trail. Stay off the cliff edge."
  label: dryDown
  requires: dryBend
  goto "Arathi Highlands" 80.04 40.05 radius=20

step "Return to the base of the gorge."
  label: dryBase
  requires: dryRise
  goto "Arathi Highlands" 75.94 44.28 radius=20

step "Pass south of Hammerfall before turning northwest."
  label: dryWest
  requires: dryRoad
  goto "Arathi Highlands" 70.9 39.1 radius=20

step "Loot the Cresting Key from the Stone of East Binding." when quest 651 is active and quest 651 is not complete
  label: book1095
  goto "Arathi Highlands" 66.70 29.72 radius=20 optional
  collect 4484 count=1 for=651

step "Loot the Thundering Key from the Stone of Outer Binding." when quest 651 is active and quest 651 is not complete
  label: book1099
  goto "Arathi Highlands" 52.04 50.73 radius=20 optional
  collect 4485 count=1 for=651

step "Return to Refuge Pointe before heading south."
  label: book1102
  goto "Arathi Highlands" 46.20 47.76 radius=20

step "TURN IN [Worth Its Weight in Gold] to Apprentice Kryten." when quest 691 is active and quest 691 is complete
  label: book1104
  goto "Arathi Highlands" 46.20 47.76 radius=20 optional
  turnin 691

step "ACCEPT [Wand over Fist] from Skuerto." when level >= 30 and quest 693 is not active and quest 693 is not completed and quest 691 is completed
  label: book1105
  goto "Arathi Highlands" 46.65 47.02 radius=20 optional
  accept 693
  note: Use the right-hand cave at Boulderfist Hall. The other entrance leads away from the target.

step "ACCEPT [The Riverglades Report] from Captain Nials." when game is forever and level >= 36 and quest 95315 is not active and quest 95315 is not completed
  label: reportMid
  goto "Arathi Highlands" 45.83 47.56 radius=20 optional
  accept 95315
  note: Carry the correspondence to Demar Brant at Farholde Keep in Chapter 26a.

step "Follow the southern road toward Boulderfist Hall." when quest 693 is active and quest 693 is not complete
  label: ogreRoad
  goto "Arathi Highlands" 54.05 71.76 radius=20

step "Enter the right-hand cave as you face the two openings." when quest 693 is active and quest 693 is not complete
  label: ogreIn
  goto "Arathi Highlands" 54.25 77.72 radius=20

step "Take the left fork inside. Clear one ogre at a time." when quest 693 is active and quest 693 is not complete
  label: ogreFork
  goto "Arathi Highlands" 54.52 78.63 radius=20

step "Kill Kor'gresh Coldrage and loot Trelane's Wand of Invocation." when quest 693 is active and quest 693 is not complete
  label: book1106
  goto "Arathi Highlands" 54.75 81.87 radius=20 optional
  complete 693

step "Retrace the passage to the fork."
  label: ogreBack
  requires: ogreFork
  goto "Arathi Highlands" 54.52 78.63 radius=20

step "Leave Boulderfist Hall through the same entrance."
  label: ogreExit
  requires: ogreIn
  goto "Arathi Highlands" 54.25 77.72 radius=20

step "TURN IN [Wand over Fist] to Skuerto." when quest 693 is active and quest 693 is complete
  label: book1107
  goto "Arathi Highlands" 46.65 47.02 radius=20 optional
  turnin 693
  note: SKIP [Trelane's Defenses]. The next stage is elite.

step "Complete Northfold Manor hunting objectives." when (quest 681 is active and quest 681 is not complete)
  label: grouped_book1080
  > Kill 10 Syndicate Highwaymen. when quest 681 is active and quest 681 is not complete
  goto "Arathi Highlands" 32.24 31.87 radius=20 optional when quest 681 is active and quest 681 is not complete
  complete 681 objective=1 when quest 681 is active and quest 681 is not complete
  note: Kill Mercenaries on the same circuit.
  > Kill 6 Syndicate Mercenaries. when quest 681 is active and quest 681 is not complete
  goto "Arathi Highlands" 31.02 28.76 radius=20 optional when quest 681 is active and quest 681 is not complete
  complete 681 objective=2 when quest 681 is active and quest 681 is not complete

step "Loot the Burning Key from the Stone of West Binding." when quest 651 is active and quest 651 is not complete
  label: book1100
  goto "Arathi Highlands" 25.46 30.11 radius=20 optional
  collect 4483 count=1 for=651

step "TURN IN [Stones of Binding] to the Stone of Inner Binding." when quest 651 is active and quest 651 is complete
  label: book1101
  goto "Arathi Highlands" 36.23 57.38 radius=20 optional
  turnin 651
  note: SKIP [Breaking the Keystone]. Fozruk is an elite with guards.

step "Enter Stromgarde through the north gate. Keep to the Alliance side." when game is forever and level >= 32 and quest 92872 is not active and quest 92872 is not completed
  label: gateDust
  goto "Arathi Highlands" 27.27 49.54 radius=20

step "Pass under the bridge and turn right toward the Alliance defenders." when game is forever and level >= 32 and quest 92872 is not active and quest 92872 is not completed
  label: underDust
  goto "Arathi Highlands" 26.0 54.7 radius=20

step "Follow the guarded right-hand lane around to the bridge." when game is forever and level >= 32 and quest 92872 is not active and quest 92872 is not completed
  label: bendDust
  goto "Arathi Highlands" 24.86 57.13 radius=20

step "Cross the bridge toward the town hall." when game is forever and level >= 32 and quest 92872 is not active and quest 92872 is not completed
  label: bridgeDust
  goto "Arathi Highlands" 26.79 58.32 radius=20
  note: SKIP [Ground to Keep] from Groundskeeper Lomar. The targets are elite.

step "Pass to the right of the town hall and enter the crypt." when game is forever and level >= 32 and quest 92872 is not active and quest 92872 is not completed
  label: tombDust
  goto "Arathi Highlands" 29.28 59.00 radius=20

step "ACCEPT [Dutiful Steps] from Caretaker Alaric at the bottom of the crypt." when game is forever and level >= 32 and quest 92872 is not active and quest 92872 is not completed
  label: get92872
  goto "Arathi Highlands" 28.97 59.63 radius=20 optional
  accept 92872
  note: Descend three levels by the stairs. If Alaric has no offer, continue out by the same stairs.

step "Climb all three flights of stairs to daylight."
  label: stairsDust
  requires: gateDust
  goto "Arathi Highlands" 29.28 59.00 radius=20

step "Cross back over the Alliance bridge."
  label: crossBackDust
  requires: gateDust
  goto "Arathi Highlands" 26.79 58.32 radius=20

step "Follow the defenders back around the bend."
  label: laneDust
  requires: gateDust
  goto "Arathi Highlands" 24.86 57.13 radius=20

step "Pass under the bridge toward the north gate."
  label: underBackDust
  requires: gateDust
  goto "Arathi Highlands" 26.0 54.7 radius=20

step "Exit through the main gate. Turn along the east wall."
  label: leaveDust
  requires: gateDust
  goto "Arathi Highlands" 27.27 49.54 radius=20

step "Follow the outside of the east wall south." when (level >= 35 and (quest 663 is not completed or quest 662 is not completed or quest 664 is not completed or quest 665 is active or quest 666 is active or quest 668 is active)) or (game is forever and quest 92872 is active and quest 92872 is not complete)
  label: wall
  goto "Arathi Highlands" 31.60 61.30 radius=20
  note: Stay outside the keep. Avoid the ogre camps west of the walls.

step "Round the southeast corner and follow the rear wall west." when (level >= 35 and (quest 663 is not completed or quest 662 is not completed or quest 664 is not completed or quest 665 is active or quest 666 is active or quest 668 is active)) or (game is forever and quest 92872 is active and quest 92872 is not complete)
  label: corner
  goto "Arathi Highlands" 30.9 67.5 radius=20

step "Follow the slope west behind Stromgarde." when (level >= 35 and (quest 663 is not completed or quest 662 is not completed or quest 664 is not completed or quest 665 is active or quest 666 is active or quest 668 is active)) or (game is forever and quest 92872 is active and quest 92872 is not complete)
  label: ledge
  goto "Arathi Highlands" 25.1 69.3 radius=20

step "Use the Pouch of Tomb Dust from the cliff above the sea." when game is forever and quest 92872 is active and quest 92872 is not complete
  label: scatter
  goto "Arathi Highlands" 19.8 71.3 radius=20 optional
  use 278543
  complete 92872
  note: Stay on the ledge. Try 17.6, 71.9 if needed. Watch for a Bitter Spirit. Return to Alaric after the cove.

step "Take the short tunnel down to Faldir's Cove." when level >= 35 and (quest 663 is not completed or quest 662 is not completed or quest 664 is not completed or quest 665 is active or quest 666 is active or quest 668 is active)
  label: coveIn
  goto "Arathi Highlands" 21.0 75.0 radius=20
  note: Follow the tunnel through the rock. Do not jump off the cliff. If below level 35, the entire cove circuit appears in Chapter 26 instead.

step "Leave the tunnel on the water side."
  label: coveOut
  requires: coveIn
  goto "Arathi Highlands" 22.0 80.0 radius=20

step "Swim east along the surface toward the pirates' camp."
  label: coveSwim
  requires: coveIn
  goto "Arathi Highlands" 27.0 82.0 radius=20
  note: Wait to dive until you have the salvage quests.

step "ACCEPT [Land Ho!] from Lolo the Lookout." when quest 663 is not active and quest 663 is not completed and (level >= 35)
  label: book1108
  requires: coveIn
  goto "Arathi Highlands" 31.78 82.68 radius=20 optional
  accept 663

step "TURN IN [Land Ho!] to Shakes O'Breen." when quest 663 is active
  label: book1109
  requires: coveIn
  goto "Arathi Highlands" 32.28 81.36 radius=20 optional
  turnin 663

step "ACCEPT [Deep Sea Salvage] from First Mate Nilzlix." when level >= 35 and quest 662 is not active and quest 662 is not completed and quest 663 is completed
  label: book1121
  requires: coveIn
  goto "Arathi Highlands" 32.80 81.48 radius=20 optional
  accept 662

step "ACCEPT [Drowned Sorrows] from Captain Steelgut." when level >= 35 and quest 664 is not active and quest 664 is not completed
  label: book1110
  requires: coveIn
  goto "Arathi Highlands" 34.00 80.80 radius=20 optional
  accept 664

step "Check [Sunken Treasure] with Professor Phizzlethorpe." when quest 665 is not active and quest 665 is not completed and level >= 35
  label: book1111
  requires: coveIn
  optional
  goto "Arathi Highlands" 33.87 80.55 radius=20 optional
  note: SKIP if two level 40 elementals would be unsafe. Accept manually to escort him now. Skipping delays the gem hunt and Booty Bay delivery.

step "Stay with Professor Phizzlethorpe into the cave and back." when quest 665 is active and quest 665 is not complete
  label: do665
  requires: coveIn
  optional
  goto "Arathi Highlands" 33.86 80.45 radius=20 optional
  complete 665
  note: Follow the professor through the fight and wait for escort credit. The pin marks the doctor.

step "TURN IN [Sunken Treasure] to Doctor Draxlegauge." when quest 665 is active and quest 665 is complete
  label: book1112
  requires: coveIn
  goto "Arathi Highlands" 33.86 80.45 radius=20 optional
  turnin 665

step "ACCEPT [Sunken Treasure] from Doctor Draxlegauge." when level >= 35 and quest 666 is not active and quest 666 is not completed and quest 665 is completed
  label: book1113
  requires: coveIn
  goto "Arathi Highlands" 33.86 80.45 radius=20 optional
  accept 666
  note: Keep the Goggles of Gem Hunting for the turn-in. They locate gems. Surface for air.

step "Equip the Goggles of Gem Hunting before diving." when quest 666 is active and quest 666 is not complete
  label: goggles
  requires: coveIn
  equip 4491
  note: Put your normal headpiece back on after the dive. Advance when equipped.

step "Swim west on the surface toward the two wrecks." when (quest 662 is active and quest 662 is not complete) or (quest 664 is active and quest 664 is not complete) or (quest 666 is active and quest 666 is not complete)
  label: dive
  requires: coveIn
  goto "Arathi Highlands" 25.14 89.41 radius=20
  note: Kill Daggerspine Raiders and Sorceresses and loot Calcified Elven Gems throughout both wrecks. Surface between dives.

step "Loot the Maiden's Folly Charts." when quest 662 is active and quest 662 is not complete
  label: grouped_book1115
  requires: coveIn
  goto "Arathi Highlands" 23.05 84.51 radius=20 optional
  collect 4487 count=1 for=662
  note: Eastern wreck. Look beside the central mast on the first deck below.

step "Loot the Maiden's Folly Log." when quest 662 is active and quest 662 is not complete
  label: maidenLog
  requires: coveIn
  goto "Arathi Highlands" 23.39 85.09 radius=20 optional
  collect 4489 count=1 for=662
  note: Look in the container among the debris by the wall. Surface before swimming west.

step "Loot the Spirit of Silverpine Charts." when quest 662 is active and quest 662 is not complete
  label: spiritCharts
  requires: coveIn
  goto "Arathi Highlands" 20.46 85.61 radius=20 optional
  collect 4488 count=1 for=662
  note: Western wreck. Look on a crate by the cannons. Refill your breath before the bottom deck.

step "Loot the Spirit of Silverpine Log." when quest 662 is active and quest 662 is not complete
  label: spiritLog
  requires: coveIn
  goto "Arathi Highlands" 20.65 85.10 radius=20 optional
  collect 4490 count=1 for=662
  note: Search the sand beside the bench on the lowest deck. Return to the surface.

step "Finish remaining Faldir Cove hunting and gem objectives." when (quest 664 is active and quest 664 is not complete) or (quest 666 is active and quest 666 is not complete)
  label: sorceress
  requires: coveIn
  > Kill 3 Daggerspine Sorceresses. when quest 664 is active and quest 664 is not complete
  goto "Arathi Highlands" 20.55 84.85 radius=20 optional when quest 664 is active and quest 664 is not complete
  complete 664 objective=2 when quest 664 is active and quest 664 is not complete
  > Kill 10 Daggerspine Raiders. when quest 664 is active and quest 664 is not complete
  goto "Arathi Highlands" 21.86 86.45 radius=20 optional when quest 664 is active and quest 664 is not complete
  complete 664 objective=1 when quest 664 is active and quest 664 is not complete
  > Collect 10 Elven Gems. when quest 666 is active and quest 666 is not complete
  goto "Arathi Highlands" 22.68 88.54 radius=20 optional when quest 666 is active and quest 666 is not complete
  collect 4492 count=10 for=666 when quest 666 is active and quest 666 is not complete
  note: Check the seabed toward 25.25, 90.75 and surface frequently.

step "Swim back east on the surface and return to the camp."
  label: swimBack
  requires: dive
  goto "Arathi Highlands" 31.78 82.68 radius=20

step "TURN IN [Drowned Sorrows] to Captain Steelgut." when quest 664 is active and quest 664 is complete
  label: book1127
  requires: coveIn
  goto "Arathi Highlands" 34.0 80.80 radius=20 optional
  turnin 664

step "TURN IN [Sunken Treasure] to Doctor Draxlegauge." when quest 666 is active and quest 666 is complete
  label: book1117
  requires: coveIn
  goto "Arathi Highlands" 33.86 80.45 radius=20 optional
  turnin 666

step "ACCEPT [Sunken Treasure] from Doctor Draxlegauge." when (quest 668 is not completed and quest 668 is not active) and quest 666 is completed
  label: book1118
  requires: coveIn
  goto "Arathi Highlands" 33.86 80.45 radius=20 optional
  accept 668

step "TURN IN [Deep Sea Salvage] to First Mate Nilzlix." when quest 662 is active and quest 662 is complete
  label: book1126
  requires: coveIn
  goto "Arathi Highlands" 32.80 81.48 radius=20 optional
  turnin 662

step "TURN IN [Sunken Treasure] to Shakes O'Breen." when quest 668 is active
  label: book1119
  requires: coveIn
  goto "Arathi Highlands" 32.28 81.36 radius=20 optional
  turnin 668

step "ACCEPT [Sunken Treasure] from Shakes O'Breen. Carry to Fleet Master Seahorn in Booty Bay (Chapter 24)." when (quest 669 is not completed and quest 669 is not active) and quest 668 is completed
  label: book1120
  requires: coveIn
  goto "Arathi Highlands" 32.28 81.36 radius=20 optional
  accept 669

step "Swim west along the surface toward the tunnel."
  label: westSwim
  requires: coveIn
  goto "Arathi Highlands" 27.0 82.0 radius=20

step "Enter the tunnel from the water side."
  label: coveBack
  requires: coveIn
  goto "Arathi Highlands" 22.0 80.0 radius=20

step "Climb the tunnel back to the mainland."
  label: coveClimb
  requires: coveIn
  goto "Arathi Highlands" 21.0 75.0 radius=20

step "Turn east behind Stromgarde."
  label: wallBack
  requires: wall
  goto "Arathi Highlands" 25.1 69.3 radius=20

step "Round the corner and follow the outside of the wall north."
  label: cornerBack
  requires: wall
  goto "Arathi Highlands" 30.9 67.5 radius=20

step "Stay outside the walls on the eastern slope."
  label: eastBack
  requires: wall
  goto "Arathi Highlands" 31.60 61.30 radius=20

step "Enter Stromgarde through the north gate." when game is forever and quest 92872 is active and quest 92872 is complete
  label: gateReturn
  goto "Arathi Highlands" 27.27 49.54 radius=20

step "Pass under the bridge and turn right toward the Alliance defenders." when game is forever and quest 92872 is active and quest 92872 is complete
  label: underReturn
  goto "Arathi Highlands" 26.0 54.7 radius=20

step "Follow the guarded right-hand lane around to the bridge." when game is forever and quest 92872 is active and quest 92872 is complete
  label: bendReturn
  goto "Arathi Highlands" 24.86 57.13 radius=20

step "Cross the bridge toward the town hall." when game is forever and quest 92872 is active and quest 92872 is complete
  label: bridgeReturn
  goto "Arathi Highlands" 26.79 58.32 radius=20

step "Pass to the right of the town hall and enter the crypt." when game is forever and quest 92872 is active and quest 92872 is complete
  label: tombReturn
  goto "Arathi Highlands" 29.28 59.00 radius=20

step "TURN IN [Dutiful Steps] to Caretaker Alaric three levels down in the crypt." when game is forever and quest 92872 is active and quest 92872 is complete
  label: give92872
  goto "Arathi Highlands" 28.97 59.63 radius=20 optional
  turnin 92872
  note: Take the stairs from the crypt entrance. The marker overlaps the floor above.

step "Climb all three flights of stairs to daylight."
  label: stairsReturn
  requires: gateReturn
  goto "Arathi Highlands" 29.28 59.00 radius=20

step "Cross back over the Alliance bridge."
  label: crossBackReturn
  requires: gateReturn
  goto "Arathi Highlands" 26.79 58.32 radius=20

step "Follow the defenders back around the bend."
  label: laneReturn
  requires: gateReturn
  goto "Arathi Highlands" 24.86 57.13 radius=20

step "Pass under the bridge toward the north gate."
  label: underBackReturn
  requires: gateReturn
  goto "Arathi Highlands" 26.0 54.7 radius=20

step "Exit through the main gate. Return to the eastbound road."
  label: leaveReturn
  requires: gateReturn
  goto "Arathi Highlands" 27.27 49.54 radius=20

step "Rejoin the eastbound road to Refuge Pointe."
  label: refugeRoad
  goto "Arathi Highlands" 37.5 46.6 radius=20

step "TURN IN [Northfold Manor] to Captain Nials." when quest 681 is active and quest 681 is complete
  label: book1103
  goto "Arathi Highlands" 45.83 47.56 radius=20 optional
  turnin 681
  note: SKIP [Stromgarde Badges]. The quest requires elite kills inside Stromgarde.

step "ACCEPT [The Riverglades Report] from Captain Nials." when game is forever and level >= 36 and quest 95315 is not active and quest 95315 is not completed
  label: reportLast
  goto "Arathi Highlands" 45.83 47.56 radius=20 optional
  accept 95315
  note: Deliver to Demar Brant in Chapter 26a. If below 36, the Chapter 26 Refuge Pointe recovery is scheduled before the Riverglades visit.

step "Go to Cedrik Prose at Refuge Pointe."
  label: book1128a
  goto "Arathi Highlands" 45.73 46.10 radius=20

step "Fly to Southshore." when taxi "Southshore" is known
  label: book1128
  fly "Southshore"
  note: If the flight is unavailable, take the west road through Thoradin's Wall.

step "Take the west road toward Thoradin's Wall." when taxi "Southshore" is not known and zone is "Arathi Highlands"
  label: westRoad
  goto "Arathi Highlands" 20.0 30.0 radius=20

step "Reach Hillsbrad Foothills. If flying, wait for the Southshore landing."
  label: southshore
  enter "Hillsbrad Foothills"

step "Follow the road west from Thoradin's Wall. Stay south of Durnholde."
  label: wallHills
  requires: westRoad
  goto "Hillsbrad Foothills" 70.0 59.0 radius=20

step "Turn toward Southshore and the flight master."
  label: southRoad
  requires: westRoad
  goto "Hillsbrad Foothills" 56.0 55.0 radius=20

step "TURN IN [MacKreel's Moonshine] to Brewmeister Bilger if the timed delivery is still active." when quest 647 is active
  label: cp12_647_delivery
  goto "Hillsbrad Foothills" 52.1 58.7 radius=20 optional
  turnin 647
  note: Complete the delivery before other town transactions; the 15-minute timer is already running.

step "Learn the Southshore flight path from Darla Harris." when taxi "Southshore" is not known
  label: learnSouth
  goto "Hillsbrad Foothills" 49.34 52.27 radius=20 optional
  taxi "Southshore"

step "TURN IN [The Shamed Lieutenant] to Lieutenant Farren Orinelle." when game is forever and quest 98219 is active
  label: a23_98219_turnin
  goto "Hillsbrad Foothills" 51.5 58.4 radius=20 optional
  turnin 98219
  note: Finish the Arathi deliveries in town before the Dun Garok run.

step "TURN IN [Brewer's Trade] to Brewmeister Bilger." when game is forever and quest 98071 is active and quest 98071 is complete
  label: a23_98071_turnin
  goto "Hillsbrad Foothills" 52.1 58.7 radius=20 optional
  turnin 98071

step "ACCEPT [Brewer's Trade] from Brewmeister Bilger." when game is forever and quest 98071 is not active and quest 98071 is not completed and level >= 23
  label: a23_98071_accept
  goto "Hillsbrad Foothills" 52.1 58.7 radius=20 optional
  accept 98071
  note: Take the case to Dun Garok before heading west. Save [Talk of the Town] for departure in Chapter 24. SKIP [In the Name of the Light] if offered by Raleigh here. Dungeon.

step "TURN IN [Hints of a New Plague?] to Phin Odelic." when quest 661 is active
  label: book1129
  goto "Hillsbrad Foothills" 50.3 59.0 radius=20 optional
  turnin 661

step "TURN IN [Further Mysteries] to Magistrate Henry Maleb." when quest 525 is active
  label: book1130
  goto "Hillsbrad Foothills" 48.14 59.11 radius=20 optional
  turnin 525

step "TURN IN [Dark Council] to Magistrate Henry Maleb." when quest 537 is active and quest 537 is complete
  label: councilReady
  goto "Hillsbrad Foothills" 48.14 59.11 radius=20 optional
  turnin 537

step "Save [Dark Council] for Chapter 29 to keep a quest slot free." when quest 525 is completed and quest 537 is not active and quest 537 is not completed
  label: book1131
  optional
  goto "Hillsbrad Foothills" 48.14 59.11 radius=20 optional
  note: If you want it now, accept manually from Magistrate Henry Maleb. Chapter 29 covers Strahnbrad.

step "ACCEPT [An Alarming Request] from Emissary Jacques." when game is forever and quest 92432 is not active and quest 92432 is not completed and level >= 30
  label: a23_92432_accept
  goto "Hillsbrad Foothills" 48.2 60 radius=20 optional
  accept 92432
  note: Visit the image outside Dalaran on the western loop. Stay outside the dungeon. Save [A Lack of Virtue] at the docks for Chapter 29.

step "Take the southeast road toward Dun Garok." when game is forever and quest 98071 is active and quest 98071 is not complete
  label: dun_road
  goto "Hillsbrad Foothills" 63.7 65.8 radius=20
  note: Stay south of Durnholde Keep.

step "Approach Dun Garok from the north." when game is forever and quest 98071 is active and quest 98071 is not complete
  label: dun_gate
  goto "Hillsbrad Foothills" 70.34 77.17 radius=20
  note: Enter from the courtyard. Follow the interior stairs down to the bottom floor. Stay inside for the hops.

step "Leave the Case of Fallrook Varietal at the fireplace." when game is forever and quest 98071 is active and quest 98071 is not complete
  label: wine
  goto "Hillsbrad Foothills" 72.1 80.4 radius=20 optional
  use 279390
  complete 98071 objective=1
  > Deliver the Fallrook Varietal.
  note: Use the case at the bottom-floor fireplace. The marker is near the lower hops sack. Follow the interior stairs, not the hill above.

step "Loot Homebrew Hops in the fort." when game is forever and quest 98071 is active and quest 98071 is not complete
  label: hops
  goto "Hillsbrad Foothills" 72 80.45 radius=20 optional
  complete 98071 objective=2
  > Collect a Sack of Homebrew Hops.
  note: Try the lower sack first. More sacks are upstairs at 71.8, 81.7 and 72.9, 80.3.

step "Climb back up and leave by the courtyard." when game is forever and quest 98071 is active and quest 98071 is complete
  label: dun_out
  requires: dun_gate
  goto "Hillsbrad Foothills" 70.34 77.17 radius=20
  note: Return northwest to Southshore.

step "Take the road northwest back to the inn." when game is forever and quest 98071 is active and quest 98071 is complete
  label: dun_return
  requires: dun_out
  goto "Hillsbrad Foothills" 63.7 65.8 radius=20
  note: Use the road back to Bilger at the Southshore inn.

step "TURN IN [Brewer's Trade] to Brewmeister Bilger." when game is forever and quest 98071 is active and quest 98071 is complete
  label: brew_return
  goto "Hillsbrad Foothills" 52.1 58.7 radius=20 optional
  turnin 98071

step "TURN IN [Hillsbrad's Hoard] to Captain McManus." when game is forever and quest 98059 is active and quest 98059 is complete
  label: hoard_ready
  goto "Hillsbrad Foothills" 46.4 50.2 radius=20 optional
  turnin 98059

step "ACCEPT [Hillsbrad's Hoard] from Captain McManus." when game is forever and quest 98059 is not active and quest 98059 is not completed and level >= 23
  label: a23_98059_accept
  goto "Hillsbrad Foothills" 46.4 50.2 radius=20 optional
  accept 98059
  note: Use the request in the town hall west of here. Return after the lakeshore visit if you are also carrying [An Alarming Request].

step "Follow the west road to Hillsbrad Fields." when game is forever and quest 98059 is active and quest 98059 is not complete
  label: fields
  goto "Hillsbrad Foothills" 36 46 radius=20
  note: Stay on the road toward the town hall.

step "Use the Sealed Company Request at the town hall lectern." when game is forever and quest 98059 is active and quest 98059 is not complete
  label: lectern
  goto "Hillsbrad Foothills" 29.7 41.7 radius=20 optional
  use 279386
  complete 98059
  > Deliver the request to the Hillsbrad council.
  note: Stand at the lectern in front of the magistrate's usual spot.

step "Ride northwest toward Lordamere Lake." when game is forever and quest 92432 is active
  label: mod_west
  goto "Hillsbrad Foothills" 27.5 24.8 radius=20
  note: Skirt the hills west of the ruins. Avoid the ogres.

step "Follow the lakeside path north." when game is forever and quest 92432 is active
  label: mod_lake
  goto "Hillsbrad Foothills" 17.8 13.5 radius=20
  note: Watch for the image outside the city at water level.

step "TURN IN [An Alarming Request] to the Image of Archmage Modera." when game is forever and quest 92432 is active
  label: a23_92432_turnin
  goto "Alterac Mountains" 7.36 59.17 radius=20 optional
  turnin 92432
  note: Find the image outside the city at lake level. SKIP [Heart of Disruption] and [Starving Arcane]. Both require the City of Dalaran dungeon.
  note: SKIP [Friend of the Kirin Tor] on the solo route. Its prerequisite [Heart of Disruption] takes place in the City of Dalaran dungeon.

step "Return south along the lakeshore." when game is forever and quest 92432 is completed
  label: mod_out
  requires: mod_lake
  goto "Hillsbrad Foothills" 18.6 20.1 radius=20

step "Ride southeast toward the Southshore road." when game is forever and quest 92432 is completed
  label: mod_fields
  requires: mod_out
  goto "Hillsbrad Foothills" 31.9 30.3 radius=20

step "Enter the yeti cave on the south side of the hill." when quest 689 is active and quest 689 is not complete
  label: yetiMouth
  goto "Hillsbrad Foothills" 46.33 31.95 radius=20

step "Follow the tunnel down toward the granite." when quest 689 is active and quest 689 is not complete
  label: yetiSlope
  goto "Hillsbrad Foothills" 44.59 31.20 radius=20

step "Gather 5 Alterac Granite from deposits along the cave walls." when quest 689 is active and quest 689 is not complete
  label: book1131a
  goto "Hillsbrad Foothills" 44.08 29.02 radius=20 optional
  collect 4521 count=5 for=689
  note: Check the lower chamber near 43.11, 26.23. Keep the granite for Grand Mason Marblesten in Ironforge, Chapter 26.

step "Climb the passage back to the upper tunnel."
  label: yetiBack
  requires: yetiSlope
  goto "Hillsbrad Foothills" 44.59 31.20 radius=20

step "Leave the cave through the south entrance."
  label: yetiOut
  requires: yetiMouth
  goto "Hillsbrad Foothills" 46.33 31.95 radius=20

step "TURN IN [Hillsbrad's Hoard] to Captain McManus." when game is forever and quest 98059 is active and quest 98059 is complete
  label: a23_98059_turnin
  goto "Hillsbrad Foothills" 46.4 50.2 radius=20 optional
  turnin 98059

step "Return to the Southshore inn for Chapter 24."
  label: end23
  goto "Hillsbrad Foothills" 51.57 58.57 radius=20
  note: Keep any Sunken Treasure delivery for Fleet Master Seahorn in Booty Bay. Begin Chapter 24 here before flying.
]])
