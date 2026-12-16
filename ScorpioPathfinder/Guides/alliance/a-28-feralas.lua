ScorpioPathfinder.LoadBundled([[
format 2
names
  item 5791 "Henrig Lonebrow's Journal"
  quest 1059 "Reclaiming the Charred Vale"
  quest 1467 "Reagents for Reclaimers Inc."
  quest 1459 "Reagents for Reclaimers Inc."
  quest 3787 "Jonespyre's Request"
  quest 1466 "Reagents for Reclaimers Inc."
  quest 6141 "Brother Anton"
  quest 1052 "Down the Scarlet Path"
  quest 261 "Down the Scarlet Path"
  quest 1374 "Khan Jehn"
  quest 1373 "Ongeku"
  quest 1100 "Lonebrow's Journal"
  quest 1119 "Zanzil's Mixture and a Fool's Stout"
  quest 1120 "Get the Gnomes Drunk"
  quest 1121 "Get the Goblins Drunk"
  quest 1122 "Report Back to Fizzlebub"
  quest 2766 "Find OOX-22/FE!"
  quest 2767 "Rescue OOX-22/FE!"
  quest 2821 "The Mark of Quality"
  quest 2844 "The Giant Guardian"
  quest 2845 "Wandering Shay"
  quest 2866 "The Ruins of Solarsal"
  quest 2867 "Return to Feathermoon Stronghold"
  quest 2869 "Against the Hatecrest"
  quest 2870 "Against Lord Shalzaru"
  quest 2871 "Delivering the Relic"
  quest 2879 "The Stave of Equinex"
  quest 2939 "In Search of Knowledge"
  quest 2942 "The Morrow Stone"
  quest 2943 "Return to Troyas"
  quest 2969 "Freedom for All Creatures"
  quest 2970 "Doling Justice"
  quest 2972 "Doling Justice"
  quest 2982 "The High Wilderness"
  quest 3130 "Against the Hatecrest"
  quest 3445 "The Sunken Temple"
  quest 3520 "Screecher Spirits"
  quest 3788 "Jonespyre's Request"
  quest 3791 "The Mystery of Morrowgrain"
  quest 4124 "The Missing Courier"
  quest 4125 "The Missing Courier"
  quest 4127 "Boat Wreckage"
  quest 4129 "The Knife Revealed"
  quest 4130 "Psychometric Reading"
  quest 4131 "The Woodpaw Gnolls"
  quest 4135 "The Writhing Deep"
  quest 4265 "Freed from the Hive"
  quest 4266 "A Hero's Welcome"
  quest 4267 "Rise of the Silithid"
  quest 4281 "Thalanaar Delivery"
  quest 7003 "Zapped Giants"
  quest 7721 "Fuel for the Zapping"
  quest 7733 "Improved Quality"
  quest 7735 "Pristine Yeti Hide"
  quest 95219 "From Port to Port"
  quest 98155 "Pristine Pesterhide Pelts"
  quest 98156 "Packaged Pristine Pelts"
  zone 1446 "Tanaris"
  zone 1444 "Feralas"
  zone 1441 "Thousand Needles"

guide a-28-feralas
title: Chapter 28: Feralas (44-47)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 44-47
version: 15
next: a-29-hinterlands-alterac

step "ACCEPT [Screecher Spirits] from Yeh'kinya." when quest 3520 is not active and quest 3520 is not completed and zone is "Tanaris" and level >= 40 and quest 1119 is not active
  label: bramble
  goto "Tanaris" 67 22.4 radius=20 optional
  accept 3520
  note: Only visit Steamwheedle if you missed this in Chapter 27. Return west to Gadgetzan.

step "Leave Gadgetzan by the northern pass." when zone is "Tanaris"
  label: flats
  goto "Tanaris" 51.1 24.5 radius=20
  note: Ride north into the Shimmering Flats. Go straight to Kravel if carrying the timed stout. Otherwise stay west of the track.

step "TURN IN [Zanzil's Mixture and a Fool's Stout] to Kravel Koalbeard." when quest 1119 is active
  label: book1346
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  turnin 1119
  note: If the timed delivery expired, abandon the failed quest. Both team choices require this turn-in.

step "Choose one team at Kravel Koalbeard." when quest 1120 is not active and quest 1120 is not completed and quest 1119 is completed and quest 1121 is not active and quest 1121 is not completed and level >= 35
  label: book1347
  optional
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  note: Manually accept [Get the Gnomes Drunk] OR [Get the Goblins Drunk]. The other team locks out.

step "TURN IN [Get the Gnomes Drunk] to the Gnome Pit Boss." when quest 1120 is active
  label: book1349
  goto "Thousand Needles" 77.6 76.9 radius=20 optional
  turnin 1120

step "TURN IN [Get the Goblins Drunk] to the Goblin Pit Boss." when quest 1121 is active
  label: book1350
  goto "Thousand Needles" 79.9 76.7 radius=20 optional
  turnin 1121

step "ACCEPT [Report Back to Fizzlebub] from Kravel Koalbeard." when (quest 1122 is not active and quest 1122 is not completed and (quest 1120 is completed or quest 1121 is completed)) and level >= 35
  label: book1350a
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  accept 1122
  note: Keep the report for the Chapter 34 Booty Bay stop.

step "Leave the salt flats by the western road." when zone is "Tanaris" or zone is "Thousand Needles"
  label: flats_west
  goto "Thousand Needles" 67 63 radius=20
  note: Follow the canyon floor northwest toward the Great Lift. Stay below Freewind Post.

step "Stay on the canyon floor below Freewind Post." when zone is "Thousand Needles"
  label: floor
  goto "Thousand Needles" 56.5 49.3 radius=20

step "Continue northwest through Thousand Needles." when zone is "Thousand Needles"
  label: canyon
  goto "Thousand Needles" 44 38.2 radius=20
  note: Stay on the valley floor and avoid the Horde lifts.

step "Follow the valley toward the Great Lift." when zone is "Thousand Needles"
  label: lift_road
  goto "Thousand Needles" 35.7 35.1 radius=20
  note: Check the fallen dwarf for the optional solo journal delivery before heading west. Its follow-up is a dungeon.

step "Check the fallen dwarf near the Great Lift for Henrig Lonebrow's Journal." when level >= 29 and quest 1100 is not active and quest 1100 is not completed and item 5791 < 1
  label: cp11_recover_cp11_journal_item
  optional
  goto "Thousand Needles" 31.3 28.1 radius=20 optional
  collect 5791 count=1
  note: The journal is a solo delivery despite its elite tag. Other spawn points may exist; if the item cannot be looted, do not wait or fight elite mobs.

step "Read Henrig Lonebrow's Journal to accept [Lonebrow's Journal]." when level >= 29 and item 5791 >= 1 and quest 1100 is not active and quest 1100 is not completed
  label: cp11_recover_cp11_journal_accept
  accept 1100
  note: Right-click the journal in your bags to start the delivery.

step "Take the west road to Thalanaar." when zone is "Thousand Needles"
  label: book1351
  goto "Thousand Needles" 19 22 radius=20
  note: Continue west along the floor of the canyon to the Alliance outpost at the border.

step "TURN IN [Reclaiming the Charred Vale] to Falfindel Waywarder." when quest 1059 is active
  label: cp11_1059_recovery
  goto "Feralas" 89.64 46.57 radius=20 optional
  turnin 1059

step "TURN IN [Lonebrow's Journal] to Falfindel Waywarder." when quest 1100 is active
  label: book1355
  goto "Feralas" 89.64 46.57 radius=20 optional
  turnin 1100

step "Learn the Thalanaar flight path from Thyssiana." when taxi "Thalanaar" is not known
  label: book1354
  goto "Feralas" 89.5 45.86 radius=20 optional
  taxi "Thalanaar"

step "ACCEPT [Pristine Pesterhide Pelts] from Kristy Grant." when game is forever and quest 98155 is not active and quest 98155 is not completed and level >= 24
  label: pelts
  goto "Feralas" 89.33 46.21 radius=20 optional
  accept 98155
  note: Hunt just east of the outpost. Only Pesterhide Snarlers drop the pelts.

step "Hunt Pesterhide Snarlers in western Thousand Needles." when game is forever and quest 98155 is active and quest 98155 is not complete
  label: snarlers
  goto "Thousand Needles" 12.16 16 radius=20 optional
  complete 98155
  > Loot 5 Pristine Pesterhide Pelts.
  note: Sweep between 10.1, 15.7 and 17.7, 19.9. Ignore ordinary Pesterhide Hyenas.

step "TURN IN [Pristine Pesterhide Pelts] to Kristy Grant." when game is forever and quest 98155 is active and quest 98155 is complete
  label: pelts_end
  goto "Feralas" 89.33 46.21 radius=20 optional
  turnin 98155

step "ACCEPT [Packaged Pristine Pelts] from Kristy Grant." when (game is forever and quest 98156 is not active and quest 98156 is not completed and quest 98155 is completed) and level >= 24
  label: package
  optional
  goto "Feralas" 89.33 46.21 radius=20 optional
  accept 98156
  note: Carry this to Kimberly Grant at 37.8, 64.8 on your next Stormwind visit. The Chapter 36 harbor visit has a return step.

step "Follow the road west from Thalanaar."
  label: river
  goto "Feralas" 84.7 45.6 radius=20
  note: SKIP [The Crone of the Kraul] if offered at Thalanaar. It requires Razorfen Kraul. Circle south before Camp Mojache.

step "Follow the road west from Thalanaar."
  label: east_road
  goto "Feralas" 81 46 radius=20
  note: Leave the road before Camp Mojache. Circle south of the Horde guards.

step "Turn southwest well before the Horde guards."
  label: swing
  goto "Feralas" 78 48.1 radius=20

step "Pass south of Camp Mojache."
  label: bypass
  goto "Feralas" 76 51 radius=20
  note: Keep the settlement to your right. Do not ride through the Horde flight point.

step "Work west around the southern edge of the camp."
  label: bypass_west
  goto "Feralas" 71 51 radius=20
  note: Turn northwest toward the Grimtotem camp. Look for the windmill near the cage.

step "Climb the narrow path behind the windmill." when level >= 38 and (quest 2969 is not completed or quest 2970 is not completed or (quest 2972 is not active and quest 2972 is not completed))
  label: ledge
  goto "Feralas" 66.2 46.2 radius=20
  note: Go left around the tree behind the windmill. Clear the path between the ledge and the cage before accepting the timed quest. SKIP [An Orphan Looking For a Home] if offered. The timed pet chain needs two Elixirs of Fortitude and a separate trip.

step "ACCEPT [Freedom for All Creatures] from Kindal Moonweaver." when quest 2969 is not active and quest 2969 is not completed and level >= 38
  label: book1356
  goto "Feralas" 65.94 45.65 radius=20 optional
  accept 2969
  note: Start only when ready. You have six minutes to free the darters and protect Kindal.

step "Unlock the cage door and protect the escaping darters." when quest 2969 is active and quest 2969 is not complete
  label: book1357
  goto "Feralas" 66.66 46.76 radius=20 optional
  use 12301
  complete 2969
  > Keep Kindal and at least 6 Sprite Darters alive.
  note: Use the Bamboo Cage Key at the door. Stay until credit appears. If the timer expires, abandon the failed quest and retry at the ledge.

step "TURN IN [Freedom for All Creatures] to Kindal Moonweaver." when quest 2969 is active and quest 2969 is complete
  label: book1358
  goto "Feralas" 65.94 45.65 radius=20 optional
  turnin 2969
  note: Return behind the windmill and wait for Kindal to reappear.

step "ACCEPT [Doling Justice] from Jer'kai Moonweaver." when (quest 2970 is not active and quest 2970 is not completed and quest 2969 is completed) and level >= 38
  label: book1359
  goto "Feralas" 65.9 45.6 radius=20 optional
  accept 2970

step "Clear the Grimtotem camp below the ledge." when quest 2970 is active and quest 2970 is not complete
  label: grouped_book1360
  goto "Feralas" 66.7 47.4 radius=20 optional
  complete 2970 objective=1
  > Kill 12 Grimtotem Naturalists.
  complete 2970 objective=2
  > Kill 10 Grimtotem Raiders.
  complete 2970 objective=3
  > Kill 6 Grimtotem Shamans.
  note: Sweep both sides of the road from the cage to 68.9, 47.9. Return up the path behind the tree.

step "TURN IN [Doling Justice] to Jer'kai Moonweaver." when quest 2970 is active and quest 2970 is complete
  label: book1363
  goto "Feralas" 65.9 45.6 radius=20 optional
  turnin 2970

step "ACCEPT [Doling Justice] from Jer'kai Moonweaver." when (quest 2972 is not active and quest 2972 is not completed and quest 2970 is completed) and level >= 38
  label: book1363a
  goto "Feralas" 65.9 45.6 radius=20 optional
  accept 2972
  note: Keep the signet ring for Tyrande in Chapter 29.

step "Rejoin the road west toward the Forgotten Coast."
  label: central_road
  goto "Feralas" 60 49 radius=20
  note: Follow the road around the hills and cross the river. Save the ogres for Angelas.

step "Stay on the road toward the coast."
  label: river_w
  goto "Feralas" 56.7 51.3 radius=20

step "Follow the bend west beneath the hills."
  label: bend
  goto "Feralas" 53.3 51.9 radius=20

step "Follow the west road down to the ferry."
  label: coast_fork
  goto "Feralas" 50.1 51.2 radius=20
  note: Visit Zorbin at 45. If you are still 44, pick up his quests after the island loop.

step "Turn northwest toward the ferry pier."
  label: shore
  goto "Feralas" 46.7 46.5 radius=20

step "TURN IN [Zapped Giants] to Zorbin Fandazzle." when quest 7003 is active and quest 7003 is complete
  label: book1414_first
  goto "Feralas" 44.81 43.42 radius=20 optional
  turnin 7003
  note: SKIP [Again With the Zapped Giants]. It is a repeatable turn-in.

step "ACCEPT [Zapped Giants] from Zorbin Fandazzle." when quest 7003 is not active and quest 7003 is not completed and level >= 45
  label: book1364
  goto "Feralas" 44.81 43.42 radius=20 optional
  accept 7003
  note: Keep the Ultra-Shrinker. Use it before fighting any giant.

step "TURN IN [Fuel for the Zapping] to Zorbin Fandazzle." when quest 7721 is active and quest 7721 is complete
  label: book1415_first
  goto "Feralas" 44.81 43.42 radius=20 optional
  turnin 7721
  note: SKIP [Refuel for the Zapping]. It repeats the elemental hunt.

step "ACCEPT [Fuel for the Zapping] from Zorbin Fandazzle." when quest 7721 is not active and quest 7721 is not completed and level >= 45
  label: book1365
  goto "Feralas" 44.81 43.42 radius=20 optional
  accept 7721
  note: Hunt elementals on the beach during the wreckage search.

step "Board the westbound ferry to Feathermoon Stronghold."
  label: book1366
  goto "Feralas" 44.6 43.4 radius=20
  note: Stay aboard until it docks on the island. Both shores are in Feralas.

step "Disembark and follow the path to the gryphons."
  label: land
  goto "Feralas" 30.24 43.25 radius=20
  note: Leave the ship on the island and head into the stronghold.

step "Learn the Feathermoon Stronghold flight path from Fyldren Moonfeather." when taxi "Feathermoon Stronghold" is not known
  label: book1367
  goto "Feralas" 30.24 43.25 radius=20 optional
  taxi "Feathermoon Stronghold"

step "Set your hearthstone with Innkeeper Shyria."
  label: book1368
  goto "Feralas" 30.97 43.49 radius=20 optional
  hearth set="Feathermoon Stronghold"
  note: Save the hearthstone for the return from the Isle of Dread. Use the ferry for mainland crossings.

step "Speak to Fyldren for the Desolace circuit." when game is classic and zone is "Feralas" and (quest 1373 is complete or (quest 6141 is active or (level >= 34 and quest 261 is not completed) or quest 1466 is active or (quest 1459 is completed and quest 1466 is not completed) or (quest 1466 is completed and quest 1467 is not active and quest 1467 is not completed) or (quest 261 is completed and quest 1052 is not active and quest 1052 is not completed)))
  label: spf15_28_flight_source
  goto "Feralas" 30.24 43.25 radius=20

step "Fly from Feathermoon to Nijel’s Point."
  label: a28_desolace_fly
  requires: spf15_28_flight_source
  fly "Nijel's Point" when zone is not "Desolace"
  enter "Desolace"

step "TURN IN [Reagents for Reclaimers Inc.] to Kreldig Ungor." when game is classic and zone is "Desolace" and quest 1459 is complete and quest 1459 is active
  label: spf15_28_1459t
  goto "Desolace" 66.17 9.68 radius=20 optional
  turnin 1459

step "ACCEPT [Reagents for Reclaimers Inc.] from Kreldig Ungor." when game is classic and zone is "Desolace" and quest 1459 is completed and level >= 30 and quest 1466 is not active and quest 1466 is not completed
  label: spf15_28_1466a
  goto "Desolace" 66.17 9.68 radius=20 optional
  accept 1466
  note: Take all three reagents on the same Mannoroc Coven circuit.

step "TURN IN [Brother Anton] to Brother Anton." when game is classic and zone is "Desolace" and quest 6141 is active
  label: spf15_28_6141t
  goto "Desolace" 66.5 7.94 radius=20 optional
  turnin 6141
  note: Take the stairs up inside the Nijel’s Point inn.

step "ACCEPT [Down the Scarlet Path] from Brother Anton." when game is classic and zone is "Desolace" and level >= 34 and quest 261 is not active and quest 261 is not completed
  label: spf15_28_261a
  goto "Desolace" 66.5 7.94 radius=20 optional
  accept 261
  note: Brother Anton is upstairs in the inn. Keep this for the Valley of Bones.

step "Follow the trail from Nijel's Point toward Gelkis Village." when (game is classic and zone is "Desolace" and quest 1373 is complete) or (game is classic and zone is "Desolace" and ((quest 261 is active and quest 261 is not complete) or (quest 1466 is active and quest 1466 is not complete)))
  label: a28_gelkis_road0
  goto "Desolace" 67.1 15.8 radius=20

step "Follow the trail from Nijel's Point toward Gelkis Village." when (game is classic and zone is "Desolace" and quest 1373 is complete) or (game is classic and zone is "Desolace" and ((quest 261 is active and quest 261 is not complete) or (quest 1466 is active and quest 1466 is not complete)))
  label: a28_gelkis_road1
  goto "Desolace" 63.2 21.8 radius=20

step "Follow the trail from Nijel's Point toward Gelkis Village." when (game is classic and zone is "Desolace" and quest 1373 is complete) or (game is classic and zone is "Desolace" and ((quest 261 is active and quest 261 is not complete) or (quest 1466 is active and quest 1466 is not complete)))
  label: a28_gelkis_road2
  goto "Desolace" 59.3 27.9 radius=20

step "Follow the trail from Nijel's Point toward Gelkis Village." when (game is classic and zone is "Desolace" and quest 1373 is complete) or (game is classic and zone is "Desolace" and ((quest 261 is active and quest 261 is not complete) or (quest 1466 is active and quest 1466 is not complete)))
  label: a28_gelkis_road3
  goto "Desolace" 55.4 33.9 radius=20

step "Follow the trail from Nijel's Point toward Gelkis Village." when (game is classic and zone is "Desolace" and quest 1373 is complete) or (game is classic and zone is "Desolace" and ((quest 261 is active and quest 261 is not complete) or (quest 1466 is active and quest 1466 is not complete)))
  label: a28_gelkis_road4
  goto "Desolace" 51.4 40 radius=20

step "Use the central trail toward Mannoroc Coven." when game is classic and zone is "Desolace" and ((quest 261 is active and quest 261 is not complete) or (quest 1466 is active and quest 1466 is not complete)) and quest 1373 is not complete and quest 1374 is not active
  label: spf15_28_coven_direct
  requires: a28_gelkis_road4
  waypoint "Desolace" 56.26 36.62 radius=20
  waypoint "Desolace" 61.63 37.73 radius=20
  waypoint "Desolace" 61.82 40.79 radius=20
  waypoint "Desolace" 61.82 48.85 radius=20
  waypoint "Desolace" 61.45 56.91 radius=20
  waypoint "Desolace" 59.04 64.14 radius=20
  waypoint "Desolace" 57.92 65.81 radius=20
  waypoint "Desolace" 57.18 67.2 radius=20
  goto "Desolace" 56.46 75.72 radius=20

step "Follow the trail from Nijel's Point toward Gelkis Village." when game is classic and zone is "Desolace" and quest 1373 is complete
  label: a28_gelkis_road5
  goto "Desolace" 48.1 45.9 radius=20

step "Follow the trail from Nijel's Point toward Gelkis Village." when game is classic and zone is "Desolace" and quest 1373 is complete
  label: a28_gelkis_road6
  goto "Desolace" 44.8 51.8 radius=20

step "Follow the trail from Nijel's Point toward Gelkis Village." when game is classic and zone is "Desolace" and quest 1373 is complete
  label: a28_gelkis_road7
  goto "Desolace" 41.5 57.8 radius=20

step "Follow the trail from Nijel's Point toward Gelkis Village." when game is classic and zone is "Desolace" and quest 1373 is complete
  label: a28_gelkis_road8
  goto "Desolace" 41 66.3 radius=20

step "Follow the trail from Nijel's Point toward Gelkis Village." when game is classic and zone is "Desolace" and quest 1373 is complete
  label: a28_gelkis_road9
  goto "Desolace" 39.4 73.2 radius=20

step "TURN IN [Ongeku] to Uthek the Wise." when game is classic and zone is "Desolace" and quest 1373 is complete and quest 1373 is active
  label: a28_ongeku
  goto "Desolace" 36.22 79.26 radius=20 optional
  turnin 1373
  note: Uthek is inside the Gelkis village. Follow the trail in and retrace it to the main road.

step "ACCEPT [Khan Jehn] from Uthek the Wise." when game is classic and zone is "Desolace" and quest 1373 is completed and level >= 30 and quest 1374 is not active and quest 1374 is not completed
  label: a28_jehn_pick
  goto "Desolace" 36.22 79.26 radius=20 optional
  accept 1374

step "Take the east road from Gelkis Village to the Magram camp." when game is classic and zone is "Desolace" and (quest 1374 is active and quest 1374 is not complete)
  label: a28_magram_east0
  goto "Desolace" 41.5 77.7 radius=20

step "Take the east road from Gelkis Village to the Magram camp." when game is classic and zone is "Desolace" and (quest 1374 is active and quest 1374 is not complete)
  label: a28_magram_east1
  goto "Desolace" 43.9 75.6 radius=20

step "Take the east road from Gelkis Village to the Magram camp." when game is classic and zone is "Desolace" and (quest 1374 is active and quest 1374 is not complete)
  label: a28_magram_east2
  goto "Desolace" 47.1 75.5 radius=20

step "Take the east road from Gelkis Village to the Magram camp." when game is classic and zone is "Desolace" and (quest 1374 is active and quest 1374 is not complete)
  label: a28_magram_east3
  goto "Desolace" 52.4 76.3 radius=20

step "Gather all three reagents at Mannoroc Coven." when game is classic and zone is "Desolace" and quest 1466 is active
  label: spf15_28_hunt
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

step "Take the east road from Gelkis Village to the Magram camp." when game is classic and zone is "Desolace" and (quest 1374 is active and quest 1374 is not complete)
  label: a28_magram_east4
  goto "Desolace" 55.5 78.2 radius=20

step "Take the east road from Gelkis Village to the Magram camp." when game is classic and zone is "Desolace" and (quest 1374 is active and quest 1374 is not complete)
  label: a28_magram_east5
  goto "Desolace" 61.3 79 radius=20

step "Defeat Khan Jehn and take his head." when game is classic and zone is "Desolace" and (quest 1374 is active and quest 1374 is not complete)
  label: a28_jehn_head
  goto "Desolace" 65.95 80.41 radius=20 optional
  complete 1374 objective=1
  note: Check the tent at the southwest tip of the lake. Clear the centaur guarding it first.

step "Follow the trail to the Valley of Bones entrance." when game is classic and zone is "Desolace" and (quest 261 is active and quest 261 is not complete) and quest 1374 is not active and quest 1466 is complete
  label: spf15_28_valley_approach
  requires: spf15_28_hunt
  waypoint "Desolace" 54.59 78.87 radius=20
  waypoint "Desolace" 59.96 78.6 radius=20
  waypoint "Desolace" 64.6 79.15 radius=20
  waypoint "Desolace" 64.6 78.87 radius=20
  goto "Desolace" 65.0 79.2 radius=20

step "Follow the eastern track to the valley entrance." when game is classic and zone is "Desolace" and (quest 261 is active and quest 261 is not complete) and quest 1374 is not active and quest 1466 is not complete
  label: spf15_28_coven_pass
  requires: spf15_28_coven_direct
  waypoint "Desolace" 61.45 78.87 radius=20
  waypoint "Desolace" 64.6 79.15 radius=20
  waypoint "Desolace" 64.6 78.87 radius=20
  goto "Desolace" 65 79.2 radius=20

step "Enter the Valley of Bones from the north." when game is classic and zone is "Desolace" and (quest 261 is active and quest 261 is not complete)
  label: spf15_28_valley
  waypoint "Desolace" 65.15 79.71 radius=20
  waypoint "Desolace" 64.97 79.99 radius=20
  waypoint "Desolace" 64.41 79.99 radius=20
  waypoint "Desolace" 64.23 80.26 radius=20
  waypoint "Desolace" 64.41 85.55 radius=20
  waypoint "Desolace" 64.04 88.33 radius=20
  waypoint "Desolace" 62.56 90.83 radius=20
  goto "Desolace" 61.1 90.9 radius=20

step "Defeat 30 Undead Ravagers for Brother Anton." when game is classic and zone is "Desolace" and quest 261 is active
  label: spf15_28_ravagers
  goto "Desolace" 61.1 90.9 radius=20 optional
  complete 261 objective=1
  note: Pull the ravagers singly along the valley floor.

step "Retrace the path to the north entrance." when game is classic and zone is "Desolace" and quest 261 is active and quest 261 is complete
  label: spf15_28_exit
  requires: spf15_28_valley
  waypoint "Desolace" 62.56 90.83 radius=20
  waypoint "Desolace" 64.04 88.33 radius=20
  waypoint "Desolace" 64.41 85.55 radius=20
  waypoint "Desolace" 64.23 79.71 radius=20
  waypoint "Desolace" 64.6 78.87 radius=20
  goto "Desolace" 65.0 79.2 radius=20

step "Retrace the road west to Uthek." when game is classic and zone is "Desolace" and quest 1374 is complete
  label: a28_gelkis_west0
  goto "Desolace" 61.3 79 radius=20

step "Retrace the road west to Uthek." when game is classic and zone is "Desolace" and quest 1374 is complete
  label: a28_gelkis_west1
  goto "Desolace" 55.5 78.2 radius=20

step "Retrace the road west to Uthek." when game is classic and zone is "Desolace" and quest 1374 is complete
  label: a28_gelkis_west2
  goto "Desolace" 52.4 76.3 radius=20

step "Retrace the road west to Uthek." when game is classic and zone is "Desolace" and quest 1374 is complete
  label: a28_gelkis_west3
  goto "Desolace" 47.1 75.5 radius=20

step "Retrace the road west to Uthek." when game is classic and zone is "Desolace" and quest 1374 is complete
  label: a28_gelkis_west4
  goto "Desolace" 43.9 75.6 radius=20

step "Retrace the road west to Uthek." when game is classic and zone is "Desolace" and quest 1374 is complete
  label: a28_gelkis_west5
  goto "Desolace" 41.5 77.7 radius=20

step "TURN IN [Khan Jehn] to Uthek the Wise." when game is classic and zone is "Desolace" and quest 1374 is complete and quest 1374 is active
  label: a28_jehn_turn
  goto "Desolace" 36.22 79.26 radius=20 optional
  turnin 1374
  note: SKIP [Khan Hratha]. This follow-up is a group quest.

step "Follow the north road back to Nijel’s Point." when game is classic and zone is "Desolace" and quest 261 is active and quest 261 is complete and quest 1374 is not completed
  label: spf15_28_valley_nijel
  requires: spf15_28_exit
  waypoint "Desolace" 64.97 78.87 radius=20
  waypoint "Desolace" 64.23 79.15 radius=20
  waypoint "Desolace" 59.04 77.21 radius=20
  waypoint "Desolace" 53.66 76.65 radius=20
  waypoint "Desolace" 50.7 71.65 radius=20
  waypoint "Desolace" 50.32 71.09 radius=20
  waypoint "Desolace" 48.1 64.7 radius=20
  waypoint "Desolace" 48.66 56.64 radius=20
  waypoint "Desolace" 49.03 53.3 radius=20
  waypoint "Desolace" 49.58 45.24 radius=20
  waypoint "Desolace" 51.44 40.51 radius=20
  waypoint "Desolace" 54.77 34.12 radius=20
  waypoint "Desolace" 57.0 30.51 radius=20
  waypoint "Desolace" 60.89 25.23 radius=20
  waypoint "Desolace" 64.6 19.67 radius=20
  goto "Desolace" 67.1 15.8 radius=20

step "Return north from Mannoroc Coven to Nijel’s Point." when game is classic and zone is "Desolace" and quest 1466 is active and quest 1466 is complete and quest 261 is not complete and quest 1374 is not completed
  label: spf15_28_camp
  requires: spf15_28_hunt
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

step "Follow the northbound road back to Nijel's Point." when game is classic and zone is "Desolace" and (quest 1374 is completed or (quest 261 is not complete and quest 1466 is not complete))
  label: a28_nijel_road0
  goto "Desolace" 39.4 73.2 radius=20

step "Follow the northbound road back to Nijel's Point." when game is classic and zone is "Desolace" and (quest 1374 is completed or (quest 261 is not complete and quest 1466 is not complete))
  label: a28_nijel_road1
  goto "Desolace" 41 66.3 radius=20

step "Follow the northbound road back to Nijel's Point." when game is classic and zone is "Desolace" and (quest 1374 is completed or (quest 261 is not complete and quest 1466 is not complete))
  label: a28_nijel_road2
  goto "Desolace" 41.5 57.8 radius=20

step "Follow the northbound road back to Nijel's Point." when game is classic and zone is "Desolace" and (quest 1374 is completed or (quest 261 is not complete and quest 1466 is not complete))
  label: a28_nijel_road3
  goto "Desolace" 44.8 51.8 radius=20

step "Follow the northbound road back to Nijel's Point." when game is classic and zone is "Desolace" and (quest 1374 is completed or (quest 261 is not complete and quest 1466 is not complete))
  label: a28_nijel_road4
  goto "Desolace" 48.1 45.9 radius=20

step "Follow the northbound road back to Nijel's Point." when game is classic and zone is "Desolace" and (quest 1374 is completed or (quest 261 is not complete and quest 1466 is not complete))
  label: a28_nijel_road5
  goto "Desolace" 51.4 40 radius=20

step "Follow the northbound road back to Nijel's Point." when game is classic and zone is "Desolace" and (quest 1374 is completed or (quest 261 is not complete and quest 1466 is not complete))
  label: a28_nijel_road6
  goto "Desolace" 55.4 33.9 radius=20

step "Follow the northbound road back to Nijel's Point." when game is classic and zone is "Desolace" and (quest 1374 is completed or (quest 261 is not complete and quest 1466 is not complete))
  label: a28_nijel_road7
  goto "Desolace" 59.3 27.9 radius=20

step "Follow the northbound road back to Nijel's Point." when game is classic and zone is "Desolace" and (quest 1374 is completed or (quest 261 is not complete and quest 1466 is not complete))
  label: a28_nijel_road8
  goto "Desolace" 63.2 21.8 radius=20

step "Follow the northbound road back to Nijel's Point." when game is classic and zone is "Desolace" and (quest 1374 is completed or (quest 261 is not complete and quest 1466 is not complete))
  label: a28_nijel_road9
  goto "Desolace" 67.1 15.8 radius=20

step "TURN IN [Reagents for Reclaimers Inc.] to Kreldig Ungor." when game is classic and zone is "Desolace" and quest 1466 is complete and quest 1466 is active
  label: spf15_28_1466t
  goto "Desolace" 66.17 9.68 radius=20 optional
  turnin 1466

step "ACCEPT [Reagents for Reclaimers Inc.] from Kreldig Ungor." when game is classic and zone is "Desolace" and quest 1466 is completed and level >= 30 and quest 1467 is not active and quest 1467 is not completed
  label: spf15_28_1467a
  goto "Desolace" 66.17 9.68 radius=20 optional
  accept 1467
  note: Keep Leftwitch’s Package for Roetten in Ironforge.

step "TURN IN [Down the Scarlet Path] to Brother Anton." when game is classic and zone is "Desolace" and quest 261 is complete and quest 261 is active
  label: spf15_28_261t
  goto "Desolace" 66.5 7.94 radius=20 optional
  turnin 261

step "ACCEPT [Down the Scarlet Path] from Brother Anton." when game is classic and zone is "Desolace" and quest 261 is completed and level >= 34 and quest 1052 is not active and quest 1052 is not completed
  label: spf15_28_1052a
  goto "Desolace" 66.5 7.94 radius=20 optional
  accept 1052
  note: Deliver the Letter of Commendation to Raleigh in Southshore.

step "Fly back to Feathermoon." when game is classic and zone is "Desolace"
  label: a28_feathermoon_back
  goto "Desolace" 64.7 10.5 radius=20 optional
  fly "Feathermoon Stronghold"
  enter "Feralas"

step "ACCEPT [Jonespyre's Request] from Innkeeper Shyria." when quest 3788 is not active and quest 3787 is not active and quest 3787 is not completed and quest 3788 is not completed and level >= 47 and quest 3785 is completed
  label: request
  goto "Feralas" 30.97 43.49 radius=20 optional
  accept 3788

step "TURN IN [From Port to Port] to Mardrack Greenwell." when game is forever and quest 95219 is active
  label: spf28_95219_turnin
  goto "Feralas" 31.04 43.12 radius=20 optional
  turnin 95219

step "TURN IN [The Mark of Quality] to Pratt McGrubben." when quest 2821 is active and quest 2821 is complete
  label: book1401_first
  goto "Feralas" 30.63 42.71 radius=20 optional
  turnin 2821

step "ACCEPT [Improved Quality] from Pratt McGrubben." when (quest 7733 is not active and quest 7733 is not completed and quest 2821 is completed) and level >= 40
  label: book1402_first
  goto "Feralas" 30.63 42.71 radius=20 optional
  accept 7733
  note: Rage Scar Yetis are in the north. Save a Pristine Yeti Hide if one drops.

step "TURN IN [Improved Quality] to Pratt McGrubben." when quest 7733 is active and quest 7733 is complete
  label: book1420_first
  goto "Feralas" 30.63 42.71 radius=20 optional
  turnin 7733

step "TURN IN [Pristine Yeti Hide] to Pratt McGrubben." when quest 7735 is active and quest 7735 is complete
  label: book1420a_first
  goto "Feralas" 30.63 42.71 radius=20 optional
  turnin 7735

step "ACCEPT [The Mark of Quality] from Pratt McGrubben." when quest 2821 is not active and quest 2821 is not completed and level >= 40
  label: book1374
  goto "Feralas" 30.63 42.71 radius=20 optional
  accept 2821
  note: SKIP [Wild Leather Armor]. Leatherworking chain. Save any OOX-22/FE Distress Beacon you find.

step "TURN IN [Jonespyre's Request] to Quintis Jonespyre." when quest 3788 is active
  label: jones_first
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3788
  note: Climb the tower. SKIP [The Mystery of Morrowgrain] unless carrying 10 Morrowgrain for this turn-in.

step "TURN IN [Jonespyre's Request] to Quintis Jonespyre." when quest 3787 is active
  label: a28_city_jones_1
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3787

step "ACCEPT [The Mystery of Morrowgrain] from Quintis Jonespyre." when (quest 3791 is not active and quest 3791 is not completed and level >= 47 and (quest 3788 is completed or quest 3787 is completed) and item 11040 >= 10) and quest 3781 is completed
  label: grain_first
  goto "Feralas" 32.45 43.79 radius=20 optional
  accept 3791

step "TURN IN [The Mystery of Morrowgrain] to Quintis Jonespyre." when quest 3791 is active and item 11040 >= 10
  label: grain_end_first
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3791
  note: SKIP [Morrowgrain to Feathermoon Stronghold]. Repeatable reputation turn-in.

step "ACCEPT [The Ruins of Solarsal] from Shandris Feathermoon." when quest 2866 is not active and quest 2866 is not completed and level >= 40
  label: book1369
  goto "Feralas" 30.28 46.17 radius=20 optional
  accept 2866
  note: SKIP [WANTED: Ohk'zi] if posted on Forever. It is an elite hunt.

step "ACCEPT [The Missing Courier] from Latronicus Moonspear." when quest 4124 is not active and quest 4124 is not completed and level >= 40
  label: book1370
  goto "Feralas" 30.38 46.17 radius=20 optional
  accept 4124
  note: SKIP [Lethtendris's Web] and [Elven Legends] if offered. Both require Dire Maul.

step "TURN IN [The Missing Courier] to Ginro Hearthkindle." when quest 4124 is active
  label: book1371
  goto "Feralas" 31.86 45.13 radius=20 optional
  turnin 4124

step "ACCEPT [The Missing Courier] from Ginro Hearthkindle." when (quest 4125 is not active and quest 4125 is not completed and quest 4124 is completed) and level >= 40
  label: book1372
  goto "Feralas" 31.86 45.13 radius=20 optional
  accept 4125
  note: The wreck is on the mainland beach. Finish the island errands first.

step "TURN IN [Boat Wreckage] to Ginro Hearthkindle." when quest 4127 is active and quest 4127 is complete
  label: book1395_first
  goto "Feralas" 31.86 45.13 radius=20 optional
  turnin 4127

step "ACCEPT [The Knife Revealed] from Ginro Hearthkindle." when (quest 4129 is not active and quest 4129 is not completed and quest 4127 is completed) and level >= 40
  label: book1396_first
  goto "Feralas" 31.86 45.13 radius=20 optional
  accept 4129

step "TURN IN [The High Wilderness] to Angelas Moonbreeze." when quest 2982 is active and quest 2982 is complete
  label: book1403_first
  goto "Feralas" 31.83 45.61 radius=20 optional
  turnin 2982

step "TURN IN [The Knife Revealed] to Quintis Jonespyre." when quest 4129 is active
  label: book1397_first
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 4129
  note: Climb the tower. Quintis is on the upper level.

step "ACCEPT [Psychometric Reading] from Quintis Jonespyre." when (quest 4130 is not active and quest 4130 is not completed and quest 4129 is completed) and level >= 40
  label: book1398_first
  goto "Feralas" 32.45 43.79 radius=20 optional
  accept 4130

step "TURN IN [Psychometric Reading] to Ginro Hearthkindle." when quest 4130 is active
  label: book1399_first
  goto "Feralas" 31.86 45.13 radius=20 optional
  turnin 4130

step "ACCEPT [The Woodpaw Gnolls] from Ginro Hearthkindle." when (quest 4131 is not active and quest 4131 is not completed and quest 4130 is completed) and level >= 40
  label: book1400_first
  goto "Feralas" 31.86 45.13 radius=20 optional
  accept 4131
  note: Search the southern gnoll camps after the northern circuit.

step "ACCEPT [The High Wilderness] from Angelas Moonbreeze." when quest 2982 is not active and quest 2982 is not completed and level >= 39
  label: book1373
  goto "Feralas" 31.83 45.61 radius=20 optional
  accept 2982
  note: All three types of ogres live in the southern ruins.

step "ACCEPT [The Sunken Temple] from Angelas Moonbreeze." when quest 3445 is not active and quest 3445 is not completed and level >= 46
  label: temple_first
  goto "Feralas" 31.83 45.61 radius=20 optional
  accept 3445
  note: Solo delivery to Marvon at 52.7, 45.9 in Tanaris during Chapter 31. SKIP the dungeon chain if solo.

step "ACCEPT [In Search of Knowledge] from Troyas Moonbreeze." when game is forever and zone is "Feralas" and quest 2939 is not active and quest 2939 is not completed and level >= 42
  label: cp145_knowledge
  goto "Feralas" 31.78 45.5 radius=20 optional
  accept 2939
  note: Deliver to Daryn Lightwind during the planned Rut’theran visit. This introductory courier chain does not require fighting Gammerita.

step "ACCEPT [In Search of Knowledge] from Troyas Moonbreeze." when quest 2939 is not active and quest 2939 is not completed and level >= 42
  label: knowledge
  optional
  goto "Feralas" 31.78 45.5 radius=20 optional
  accept 2939
  note: Chapter 29 takes you upstairs to Daryn Lightwind in Rut'theran Village.

step "TURN IN [Return to Troyas] to Troyas Moonbreeze." when quest 2943 is active
  label: troyas
  goto "Feralas" 31.78 45.5 radius=20 optional
  turnin 2943

step "ACCEPT [The Stave of Equinex] from Troyas Moonbreeze." when quest 2879 is not active and quest 2879 is not completed and level >= 42 and quest 2943 is completed
  label: stave
  goto "Feralas" 31.78 45.5 radius=20 optional
  accept 2879
  note: Keep the stave for the northern ruins.

step "TURN IN [The Morrow Stone] to Troyas Moonbreeze." when quest 2942 is active and (quest 2942 is complete or (item 9307 >= 1 and item 9306 >= 1))
  label: stone_first
  goto "Feralas" 31.78 45.5 radius=20 optional
  turnin 2942

step "TURN IN [The Ruins of Solarsal] to the Solarsal Gazebo." when quest 2866 is active
  label: book1375
  goto "Feralas" 26.3 52.3 radius=20 optional
  turnin 2866
  note: Follow the island southwest. Interact with the gazebo in the ruins.

step "ACCEPT [Return to Feathermoon Stronghold] from the Solarsal Gazebo." when (quest 2867 is not active and quest 2867 is not completed and quest 2866 is completed) and level >= 40
  label: book1376
  goto "Feralas" 26.3 52.3 radius=20 optional
  accept 2867

step "TURN IN [Return to Feathermoon Stronghold] to Shandris Feathermoon." when quest 2867 is active
  label: book1391
  goto "Feralas" 30.28 46.17 radius=20 optional
  turnin 2867

step "ACCEPT [Against the Hatecrest] from Shandris Feathermoon." when (quest 3130 is not active and quest 3130 is not completed and quest 2867 is completed) and level >= 40
  label: book1392
  goto "Feralas" 30.28 46.17 radius=20 optional
  accept 3130

step "TURN IN [Against the Hatecrest] to Latronicus Moonspear." when quest 3130 is active
  label: book1393
  goto "Feralas" 30.38 46.17 radius=20 optional
  turnin 3130

step "ACCEPT [Against the Hatecrest] from Latronicus Moonspear." when (quest 2869 is not active and quest 2869 is not completed and quest 3130 is completed) and level >= 40
  label: book1394
  goto "Feralas" 30.38 46.17 radius=20 optional
  accept 2869

step "Clear the Hatecrest naga around Solarsal." when quest 2869 is active and quest 2869 is not complete
  label: book1404
  goto "Feralas" 28 52 radius=20 optional
  complete 2869
  > Loot 10 Hatecrest Naga Scales.
  note: Stay on the stronghold island. Warriors, Wave Riders, Screamers and Sirens here all drop scales.

step "TURN IN [Against the Hatecrest] to Latronicus Moonspear." when quest 2869 is active and quest 2869 is complete
  label: book1421
  goto "Feralas" 30.38 46.17 radius=20 optional
  turnin 2869

step "ACCEPT [Against Lord Shalzaru] from Latronicus Moonspear." when quest 2870 is not active and quest 2870 is not completed and quest 2869 is completed and level >= 40
  label: book1422
  goto "Feralas" 30.38 46.17 radius=20 optional
  accept 2870
  note: Carry this quest through the mainland circuit. Lord Shalzaru is level 47; clear the naga guards individually on the later island visit.

step "Board the eastbound ferry at Feathermoon." when (quest 3520 is active and quest 3520 is not complete) or (quest 7003 is active and quest 7003 is not complete) or (quest 7721 is active and quest 7721 is not complete) or (quest 2821 is active and quest 2821 is not complete) or (quest 2982 is active and quest 2982 is not complete) or quest 4125 is active or quest 2766 is active or (quest 7003 is not active and quest 7003 is not completed) or (quest 7721 is not active and quest 7721 is not completed) or (quest 2766 is not active and quest 2766 is not completed and item 8705 >= 1)
  label: first_boat
  goto "Feralas" 31 39.5 radius=20
  note: Wait for the eastbound boat. Ride to the mainland dock before disembarking.

step "Disembark at the Forgotten Coast dock."
  label: first_dock
  requires: first_boat
  goto "Feralas" 44.6 43.4 radius=20
  note: Follow the pier inland to Zorbin.

step "Call up the spirits of fallen Rogue Vale Screechers." when quest 3520 is active and quest 3520 is not complete and level < 45
  label: coast_spirits
  goto "Feralas" 46.89 48.52 radius=20 optional
  use 10699
  complete 3520 objective=1
  > Speak to 3 Screecher Spirits.
  note: Kill Rogue Vale Screechers. Use Yeh'kinya's Bramble on each corpse and speak to its spirit. Return in Chapter 31.

step "ACCEPT [Zapped Giants] from Zorbin Fandazzle." when quest 7003 is not active and quest 7003 is not completed and level >= 45
  label: z_late
  goto "Feralas" 44.81 43.42 radius=20 optional
  accept 7003
  note: Keep the Ultra-Shrinker. Use it before fighting any giant.

step "ACCEPT [Fuel for the Zapping] from Zorbin Fandazzle." when quest 7721 is not active and quest 7721 is not completed and level >= 45
  label: fuel_late
  goto "Feralas" 44.81 43.42 radius=20 optional
  accept 7721
  note: Hunt elementals on the beach during the wreckage search.

step "Call up the spirits of fallen Rogue Vale Screechers." when quest 3520 is active and quest 3520 is not complete
  label: beach_spirits
  goto "Feralas" 46.89 48.52 radius=20 optional
  use 10699
  complete 3520 objective=1
  > Speak to 3 Screecher Spirits.
  note: Kill Rogue Vale Screechers. Use Yeh'kinya's Bramble on each corpse and speak to its spirit. Return in Chapter 31.

step "Work south along the Forgotten Coast toward the rowboat." when (quest 7003 is active and quest 7003 is not complete) or (quest 7721 is active and quest 7721 is not complete)
  label: book1388
  goto "Feralas" 46.4 58.6 radius=20 optional
  use 18904 when quest 7003 is active and quest 7003 is not complete
  complete 7003 when quest 7003 is active and quest 7003 is not complete
  > Shrink giants and loot 15 Miniaturization Residues.
  complete 7721 when quest 7721 is active and quest 7721 is not complete
  > Loot 10 Water Elemental Cores.
  note: Shrink Shore Striders before engaging. Kill Sea Sprays and Sea Elementals between giants. Continue south to 45.4, 65.

step "TURN IN [The Missing Courier] to the Wrecked Row Boat." when quest 4125 is active
  label: book1377
  goto "Feralas" 45.4 65 radius=20 optional
  turnin 4125
  note: Find the small broken boat on the beach at the waterline.

step "ACCEPT [Boat Wreckage] from the Wrecked Row Boat." when (quest 4127 is not active and quest 4127 is not completed and quest 4125 is completed) and level >= 40
  label: book1378
  goto "Feralas" 45.4 65 radius=20 optional
  accept 4127

step "Leave the beach by the inland trail." when (quest 2982 is active and quest 2982 is not complete) or (quest 3520 is active and quest 3520 is not complete) or (quest 2821 is active and quest 2821 is not complete) or (quest 2766 is not active and quest 2766 is not completed) or quest 2766 is active
  label: high_road
  goto "Feralas" 49.3 50 radius=20
  note: Go north around the hills before turning southeast. Loot every creature for the OOX-22/FE beacon.

step "Call up the spirits of fallen Vale Screechers." when quest 3520 is active and quest 3520 is not complete
  label: book1389
  goto "Feralas" 57.6 59.4 radius=20 optional
  use 10699
  complete 3520 objective=1
  > Speak to 3 Screecher Spirits.
  note: Use Yeh'kinya's Bramble on each dead screecher and speak to the spirit. Return to Steamwheedle in Chapter 31.

step "The High Wilderness: sweep south through the Gordunni ruins." when quest 2982 is active and quest 2982 is not complete
  label: book1386
  goto "Feralas" 59.31 63.63 radius=20 optional
  complete 2982 objective=3
  > Kill 8 Gordunni Brutes.
  goto "Feralas" 59.22 69.70 radius=20 optional
  complete 2982 objective=1
  > Kill 8 Gordunni Warlocks.
  goto "Feralas" 59.1 71.56 radius=20 optional
  complete 2982 objective=2
  > Kill 8 Gordunni Shamans.
  note: Start with Brutes near 60, 57. Work south, killing Warlocks and Shamans together. Pull single targets from the edge. Head northwest toward Feral Scar Vale when done.

step "Hunt Feral Scar Yetis on the slopes west of the ruins." when quest 2821 is active and quest 2821 is not complete
  label: book1379
  goto "Feralas" 55.5 57.2 radius=20 optional
  complete 2821
  > Loot 10 Thick Yeti Hides.
  note: Hulking and Enraged Feral Scars count too. Save any OOX-22/FE Distress Beacon.

step "Hunt for the OOX-22/FE Distress Beacon." when quest 2766 is not active and quest 2766 is not completed and item 8705 < 1
  label: book1380
  optional
  goto "Feralas" 55.9 58.8 radius=20 optional
  collect 8705 count=1
  note: Hunt Feral Scar Yetis outside the cave if you want an extra chance at the beacon; do not wait for a random drop. Check your bags first.

step "ACCEPT [Find OOX-22/FE!] from the OOX-22/FE Distress Beacon." when (quest 2766 is not active and quest 2766 is not completed and item 8705 >= 1) and level >= 40
  label: book1381
  use 8705
  accept 2766

step "Approach the Feral Scar cave." when quest 2766 is active
  label: yeti_in
  goto "Feralas" 55.5 56 radius=20
  note: Clear toward the robot. Keep the exit clear if you plan to escort it.

step "Follow the tunnel west." when quest 2766 is active
  label: yeti_pass
  goto "Feralas" 54.64 56.13 radius=20

step "Continue toward the robot in the western den." when quest 2766 is active
  label: yeti_den
  goto "Feralas" 54.27 55.66 radius=20

step "TURN IN [Find OOX-22/FE!] to Homing Robot OOX-22/FE." when quest 2766 is active
  label: book1382
  goto "Feralas" 53.35 55.7 radius=20 optional
  turnin 2766
  note: Look inside the yeti cave at the western end of the vale.
  note: SKIP [Rescue OOX-22/FE!]. Ambush escort. To opt in, accept manually now. Chapter 34 handles the reward.

step "Stay with OOX-22/FE until it reaches the coast." when quest 2767 is active and quest 2767 is not complete
  label: escort
  optional
  complete 2767
  > Protect the robot until the escort finishes.
  note: Follow the robot and stop for each ambush. If it fails, abandon the failed escort before continuing.

step "Return east through the den." when quest 2767 is not complete
  label: den_back
  requires: yeti_in
  goto "Feralas" 54.27 55.66 radius=20

step "Stay in the cleared tunnel to the exit." when quest 2767 is not complete
  label: pass_back
  requires: yeti_in
  goto "Feralas" 54.64 56.13 radius=20

step "Exit the yeti cave by the same opening." when quest 2767 is not complete
  label: yeti_out
  requires: yeti_in
  goto "Feralas" 55.5 56 radius=20
  note: Retrace the cleared passage and take the road west.

step "ACCEPT [Zapped Giants] from Zorbin Fandazzle." when level >= 45 and quest 7003 is not active and quest 7003 is not completed and level >= 45
  label: cp15_firstreturn_z_late
  goto "Feralas" 44.81 43.42 radius=20 optional
  accept 7003
  note: Keep the Ultra-Shrinker. Use it before fighting any giant.

step "ACCEPT [Fuel for the Zapping] from Zorbin Fandazzle." when level >= 45 and quest 7721 is not active and quest 7721 is not completed and level >= 45
  label: cp15_firstreturn_fuel_late
  goto "Feralas" 44.81 43.42 radius=20 optional
  accept 7721
  note: Hunt elementals on the beach during the wreckage search.

step "Work south along the Forgotten Coast toward the rowboat." when (quest 7003 is active and quest 7003 is not complete) or (quest 7721 is active and quest 7721 is not complete)
  label: cp15_firstreturn_book1388
  goto "Feralas" 46.4 58.6 radius=20 optional
  use 18904 when quest 7003 is active and quest 7003 is not complete
  complete 7003 when quest 7003 is active and quest 7003 is not complete
  > Shrink giants and loot 15 Miniaturization Residues.
  complete 7721 when quest 7721 is active and quest 7721 is not complete
  > Loot 10 Water Elemental Cores.
  note: Shrink Shore Striders before engaging. Kill Sea Sprays and Sea Elementals between giants. Continue south to 45.4, 65.

step "TURN IN [Zapped Giants] to Zorbin Fandazzle." when quest 7003 is active and quest 7003 is complete
  label: book1414
  goto "Feralas" 44.81 43.42 radius=20 optional
  turnin 7003
  note: SKIP [Again With the Zapped Giants]. It is a repeatable turn-in.

step "TURN IN [Fuel for the Zapping] to Zorbin Fandazzle." when quest 7721 is active and quest 7721 is complete
  label: book1415
  goto "Feralas" 44.81 43.42 radius=20 optional
  turnin 7721
  note: SKIP [Refuel for the Zapping]. It repeats the elemental hunt.

step "Take the ferry west to Feathermoon Stronghold."
  label: ferry_back
  goto "Feralas" 44.6 43.4 radius=20
  note: Disembark on the island and head to the stronghold.
  requires: first_dock

step "Disembark and walk to Pratt McGrubben on the island."
  label: ferry_land
  requires: ferry_back
  goto "Feralas" 30.63 42.71 radius=20

step "ACCEPT [Jonespyre's Request] from Innkeeper Shyria." when quest 3788 is not active and quest 3787 is not active and quest 3787 is not completed and quest 3788 is not completed and level >= 47 and quest 3781 is completed
  label: request_mid
  goto "Feralas" 30.97 43.49 radius=20 optional
  accept 3788

step "TURN IN [The Mark of Quality] to Pratt McGrubben." when quest 2821 is active and quest 2821 is complete
  label: book1401
  goto "Feralas" 30.63 42.71 radius=20 optional
  turnin 2821

step "ACCEPT [Improved Quality] from Pratt McGrubben." when (quest 7733 is not active and quest 7733 is not completed and quest 2821 is completed) and level >= 40
  label: book1402
  goto "Feralas" 30.63 42.71 radius=20 optional
  accept 7733
  note: Rage Scar Yetis are in the north. Save a Pristine Yeti Hide if one drops.

step "TURN IN [The High Wilderness] to Angelas Moonbreeze." when quest 2982 is active and quest 2982 is complete
  label: book1403
  goto "Feralas" 31.83 45.61 radius=20 optional
  turnin 2982

step "TURN IN [Boat Wreckage] to Ginro Hearthkindle." when quest 4127 is active
  label: book1395
  goto "Feralas" 31.86 45.13 radius=20 optional
  turnin 4127

step "ACCEPT [The Knife Revealed] from Ginro Hearthkindle." when (quest 4129 is not active and quest 4129 is not completed and quest 4127 is completed) and level >= 40
  label: book1396
  goto "Feralas" 31.86 45.13 radius=20 optional
  accept 4129

step "TURN IN [The Knife Revealed] to Quintis Jonespyre." when quest 4129 is active
  label: book1397
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 4129
  note: Climb the tower. Quintis is on the upper level.

step "ACCEPT [Psychometric Reading] from Quintis Jonespyre." when (quest 4130 is not active and quest 4130 is not completed and quest 4129 is completed) and level >= 40
  label: book1398
  goto "Feralas" 32.45 43.79 radius=20 optional
  accept 4130

step "TURN IN [Jonespyre's Request] to Quintis Jonespyre." when quest 3788 is active
  label: jones
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3788
  note: Climb the tower. SKIP [The Mystery of Morrowgrain] unless carrying 10 Morrowgrain for this turn-in.

step "TURN IN [Jonespyre's Request] to Quintis Jonespyre." when quest 3787 is active
  label: a28_city_jones_2
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3787

step "ACCEPT [The Mystery of Morrowgrain] from Quintis Jonespyre." when (quest 3791 is not active and quest 3791 is not completed and level >= 47 and (quest 3788 is completed or quest 3787 is completed) and item 11040 >= 10) and quest 3781 is completed
  label: grain_mid
  goto "Feralas" 32.45 43.79 radius=20 optional
  accept 3791

step "TURN IN [The Mystery of Morrowgrain] to Quintis Jonespyre." when quest 3791 is active and item 11040 >= 10
  label: grain_end_mid
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3791
  note: SKIP [Morrowgrain to Feathermoon Stronghold]. Repeatable reputation turn-in.

step "TURN IN [Psychometric Reading] to Ginro Hearthkindle." when quest 4130 is active
  label: book1399
  goto "Feralas" 31.86 45.13 radius=20 optional
  turnin 4130

step "ACCEPT [The Woodpaw Gnolls] from Ginro Hearthkindle." when (quest 4131 is not active and quest 4131 is not completed and quest 4130 is completed) and level >= 40
  label: book1400
  goto "Feralas" 31.86 45.13 radius=20 optional
  accept 4131
  note: Search the southern gnoll camps after the northern circuit.

step "ACCEPT [Thalanaar Delivery] from the Undelivered Parcel." when (quest 4131 is completed and quest 4281 is not active and quest 4281 is not completed and item 11463 >= 1) and level >= 40
  label: parcel_bag
  use 11463
  accept 4281
  note: Keep the parcel. Deliver it after freeing Raschal.

step "ACCEPT [Pristine Yeti Hide] from the Pristine Yeti Hide." when (quest 7735 is not active and quest 7735 is not completed and item 18969 >= 1) and level >= 40
  label: hide_bag
  use 18969
  accept 7735

step "TURN IN [Pristine Yeti Hide] to Pratt McGrubben." when quest 7735 is active and quest 7735 is complete
  label: hide_now
  goto "Feralas" 30.63 42.71 radius=20 optional
  turnin 7735

step "Board the eastbound ferry at Feathermoon." when (quest 2844 is not active and quest 2844 is not completed and level >= 44) or quest 2844 is active or quest 2879 is active or (quest 2879 is completed and quest 2942 is not active and quest 2942 is not completed) or (quest 2845 is active and quest 2845 is not complete) or (quest 7733 is active and quest 7733 is not complete) or quest 4131 is active or (quest 4131 is completed and quest 4135 is not active and quest 4135 is not completed) or quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete) or quest 4281 is active or (level >= 45 and ((quest 7003 is not completed) or (quest 7721 is not completed)))
  label: second_boat
  goto "Feralas" 31 39.5 radius=20
  note: Wait for the eastbound boat. Ride to the mainland dock before disembarking.

step "Disembark at the Forgotten Coast dock."
  label: second_dock
  requires: second_boat
  goto "Feralas" 44.6 43.4 radius=20
  note: Follow the pier inland to Zorbin.

step "ACCEPT [Zapped Giants] from Zorbin Fandazzle." when level >= 45 and quest 7003 is not active and quest 7003 is not completed and level >= 45
  label: cp15_secondpass_z_late
  goto "Feralas" 44.81 43.42 radius=20 optional
  accept 7003
  note: Keep the Ultra-Shrinker. Use it before fighting any giant.

step "ACCEPT [Fuel for the Zapping] from Zorbin Fandazzle." when level >= 45 and quest 7721 is not active and quest 7721 is not completed and level >= 45
  label: cp15_secondpass_fuel_late
  goto "Feralas" 44.81 43.42 radius=20 optional
  accept 7721
  note: Hunt elementals on the beach during the wreckage search.

step "Work south along the Forgotten Coast toward the rowboat." when (quest 7003 is active and quest 7003 is not complete) or (quest 7721 is active and quest 7721 is not complete)
  label: cp15_secondpass_book1388
  goto "Feralas" 46.4 58.6 radius=20 optional
  use 18904 when quest 7003 is active and quest 7003 is not complete
  complete 7003 when quest 7003 is active and quest 7003 is not complete
  > Shrink giants and loot 15 Miniaturization Residues.
  complete 7721 when quest 7721 is active and quest 7721 is not complete
  > Loot 10 Water Elemental Cores.
  note: Shrink Shore Striders before engaging. Kill Sea Sprays and Sea Elementals between giants. Continue south to 45.4, 65.

step "TURN IN [Zapped Giants] to Zorbin Fandazzle." when quest 7003 is active and quest 7003 is complete
  label: cp15_secondpass_book1414
  goto "Feralas" 44.81 43.42 radius=20 optional
  turnin 7003
  note: SKIP [Again With the Zapped Giants]. It is a repeatable turn-in.

step "TURN IN [Fuel for the Zapping] to Zorbin Fandazzle." when quest 7721 is active and quest 7721 is complete
  label: cp15_secondpass_book1415
  goto "Feralas" 44.81 43.42 radius=20 optional
  turnin 7721
  note: SKIP [Refuel for the Zapping]. It repeats the elemental hunt.

step "Follow the mainland trail north." when (quest 2844 is not active and quest 2844 is not completed and level >= 44) or quest 2844 is active or quest 2879 is active or (quest 2879 is completed and quest 2942 is not active and quest 2942 is not completed) or (quest 2845 is active and quest 2845 is not complete) or (quest 7733 is active and quest 7733 is not complete)
  label: track
  goto "Feralas" 46.5 38 radius=20

step "Keep to the lower trail around the ridge." when (quest 2844 is not active and quest 2844 is not completed and level >= 44) or quest 2844 is active or quest 2879 is active or (quest 2879 is completed and quest 2942 is not active and quest 2942 is not completed) or (quest 2845 is active and quest 2845 is not complete) or (quest 7733 is active and quest 7733 is not complete)
  label: turn
  goto "Feralas" 47.5 36.2 radius=20

step "Follow the inland trail to the fork." when (quest 2844 is not active and quest 2844 is not completed and level >= 44) or quest 2844 is active or quest 2879 is active or (quest 2879 is completed and quest 2942 is not active and quest 2942 is not completed) or (quest 2845 is active and quest 2845 is not complete) or (quest 7733 is active and quest 7733 is not complete)
  label: north_road
  goto "Feralas" 48.3 34.1 radius=20
  note: Stay on the road past the giants, then turn west into the ruins. SKIP [To the Top] if offered. It is a repeatable transport.

step "Follow the northwest trail to Rockbiter." when (quest 2844 is not active and quest 2844 is not completed and level >= 44) or quest 2844 is active or quest 2879 is active or (quest 2879 is completed and quest 2942 is not active and quest 2942 is not completed) or (quest 2845 is active and quest 2845 is not complete)
  label: rock_trail
  goto "Feralas" 45.9 26.2 radius=20

step "ACCEPT [The Giant Guardian] from Rockbiter." when quest 2844 is not active and quest 2844 is not completed and level >= 44
  label: book1410
  goto "Feralas" 42.39 22 radius=20 optional
  accept 2844
  note: Look for Shay in the ruins to the northwest. Avoid large groups of harpies.

step "Take the northwest path into the Ruins of Ravenwind." when quest 2844 is active or quest 2879 is active or (quest 2879 is completed and quest 2942 is not active and quest 2942 is not completed)
  label: ruins
  goto "Feralas" 40 15.5 radius=20
  note: Clear the way back before speaking to Shay.

step "Loot the Flame of Byltan." when (quest 2879 is active and quest 2879 is not complete) and item 9306 < 1 and item 9258 < 1
  label: flame9258
  goto "Feralas" 38.50 15.79 radius=20 optional
  collect 9258 count=1 for=2879
  > Loot 1 Byltan Essence.

step "Loot the Flame of Samha." when (quest 2879 is active and quest 2879 is not complete) and item 9306 < 1 and item 9257 < 1
  label: flame9257
  goto "Feralas" 40.54 12.66 radius=20 optional
  collect 9257 count=1 for=2879
  > Loot 1 Samha Essence.

step "Loot the Flame of Imbel." when (quest 2879 is active and quest 2879 is not complete) and item 9306 < 1 and item 9256 < 1
  label: flame9256
  goto "Feralas" 39.92 9.44 radius=20 optional
  collect 9256 count=1 for=2879
  > Loot 1 Imbel Essence.

step "Loot the Flame of Lahassa." when (quest 2879 is active and quest 2879 is not complete) and item 9306 < 1 and item 9255 < 1
  label: flame9255
  goto "Feralas" 37.75 12.18 radius=20 optional
  collect 9255 count=1 for=2879
  > Loot 1 Lahassa Essence.

step "Use Troyas' Stave beside the Equinex Monolith." when (quest 2879 is active and quest 2879 is not complete) and item 9306 < 1
  label: energize
  goto "Feralas" 38.83 13.17 radius=20 optional
  use 9263
  complete 2879
  note: Check for all four essences before using the stave.

step "TURN IN [The Stave of Equinex] to the Equinex Monolith." when quest 2879 is active and (quest 2879 is complete or item 9306 >= 1)
  label: monolith
  goto "Feralas" 38.83 13.17 radius=20 optional
  turnin 2879

step "ACCEPT [The Morrow Stone] from the Equinex Monolith." when quest 2942 is not active and quest 2942 is not completed and quest 2879 is completed and level >= 42
  label: morrow
  goto "Feralas" 38.83 13.17 radius=20 optional
  accept 2942
  note: Keep both the Sparkling Stone and the Stave of Equinex for Troyas.

step "Approach Shay Leafrunner in the ruins." when quest 2844 is active
  label: shay_site
  goto "Feralas" 38.22 10.3 radius=20

step "TURN IN [The Giant Guardian] to Shay Leafrunner." when quest 2844 is active
  label: book1411
  goto "Feralas" 38.22 10.3 radius=20 optional
  turnin 2844
  note: SKIP [Wandering Shay]. Timed escort. To opt in, accept manually and take the bell immediately.

step "Open Shay's Chest next to her." when quest 2845 is active and quest 2845 is not complete and item 9189 < 1
  label: bell
  optional
  goto "Feralas" 38.25 10.29 radius=20 optional
  collect 9189 count=1 for=2845
  > Loot Shay's Bell.

step "Lead Shay southeast out of the ruins." when quest 2845 is active
  label: shay_back
  optional
  goto "Feralas" 40 15.5 radius=20
  use 9189
  note: Walk slowly. When she wanders, ring the bell and wait for her to catch up.

step "Bring Shay beside Rockbiter and wait for credit." when quest 2845 is active
  label: shay_gate
  optional
  goto "Feralas" 42.39 22 radius=20
  note: Keep Shay close even if the bell already shows credit. Wait for her beside Rockbiter.

step "TURN IN [Wandering Shay] to Rockbiter." when quest 2845 is active and quest 2845 is complete
  label: book1413
  goto "Feralas" 42.39 22 radius=20 optional
  use 9189
  turnin 2845
  note: Ring the bell if Shay strays. If the escort fails, abandon the failed quest before moving on.

step "Return south through the ruins." when quest 2845 is not active and ((quest 7733 is active and quest 7733 is not complete) or quest 4131 is active or (quest 4131 is completed and quest 4135 is not active and quest 4135 is not completed) or quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete) or quest 4281 is active)
  label: ruin_exit
  requires: ruins
  goto "Feralas" 39.7 15.7 radius=20

step "Rejoin the trail by Rockbiter." when quest 2845 is not active and ((quest 7733 is active and quest 7733 is not complete) or quest 4131 is active or (quest 4131 is completed and quest 4135 is not active and quest 4135 is not completed) or quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete) or quest 4281 is active)
  label: rock_back
  requires: ruins
  goto "Feralas" 42.39 22 radius=20

step "Return to the road and head southeast to the Rage Scar hills." when (quest 7733 is active and quest 7733 is not complete)
  label: rage_path
  goto "Feralas" 48.4 24.7 radius=20
  note: Follow the foothills east. Avoid the dragons near the portal.
  requires: rock_trail

step "Follow the foothills toward the outdoor yetis." when (quest 7733 is active and quest 7733 is not complete)
  label: rage_approach
  goto "Feralas" 51.7 31 radius=20

step "Hunt Rage Scar Yetis on the northern slopes." when quest 7733 is active and quest 7733 is not complete
  label: book1409
  goto "Feralas" 52.45 31.79 radius=20 optional
  complete 7733
  > Loot 10 Rage Scar Yeti Hides.
  note: Elder and Ferocious Rage Scars count. Watch for the Pristine Yeti Hide as you loot.

step "Hunt for the Pristine Yeti Hide." when quest 7735 is not active and quest 7735 is not completed and item 18969 < 1
  label: book1409a
  optional
  goto "Feralas" 52.45 31.79 radius=20 optional
  collect 18969 count=1
  note: If desired, hunt a few extra outdoor Rage Scar Yetis for the hide; do not wait for a random drop. Stay outside the cave.

step "ACCEPT [Pristine Yeti Hide] from the Pristine Yeti Hide." when (quest 7735 is not active and quest 7735 is not completed and item 18969 >= 1) and level >= 40
  label: book1409b
  use 18969
  accept 7735

step "Leave the yeti slopes by the same trail." when quest 4131 is active or (quest 4131 is completed and quest 4135 is not active and quest 4135 is not completed) or quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete) or quest 4281 is active
  label: rage_exit
  requires: rage_approach
  goto "Feralas" 51.7 31 radius=20

step "Return to the lower fork west of Dire Maul." when quest 4131 is active or (quest 4131 is completed and quest 4135 is not active and quest 4135 is not completed) or quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete) or quest 4281 is active
  label: foothill
  requires: north_road
  goto "Feralas" 48.3 34.1 radius=20

step "Follow the trail back toward the pier." when quest 4131 is active or (quest 4131 is completed and quest 4135 is not active and quest 4135 is not completed) or quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete) or quest 4281 is active
  label: south_trail
  requires: north_road
  goto "Feralas" 46.5 38 radius=20

step "Turn inland at the southern fork." when quest 4131 is active or (quest 4131 is completed and quest 4135 is not active and quest 4135 is not completed) or quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete) or quest 4281 is active
  label: south_fork
  requires: north_road
  goto "Feralas" 46.7 46.5 radius=20

step "Follow the road east." when quest 4131 is active or (quest 4131 is completed and quest 4135 is not active and quest 4135 is not completed) or quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete) or quest 4281 is active
  label: road_back
  requires: north_road
  goto "Feralas" 50.1 51.2 radius=20

step "Stay on the road around the hills." when quest 4131 is active or (quest 4131 is completed and quest 4135 is not active and quest 4135 is not completed) or quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete) or quest 4281 is active
  label: east_bend
  requires: north_road
  goto "Feralas" 53.3 51.9 radius=20

step "Cross toward the central road." when quest 4131 is active or (quest 4131 is completed and quest 4135 is not active and quest 4135 is not completed) or quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete) or quest 4281 is active
  label: east_river
  requires: north_road
  goto "Feralas" 56.7 51.3 radius=20

step "Take the road southeast toward the Woodpaw camps." when quest 4131 is active or (quest 4131 is completed and quest 4135 is not active and quest 4135 is not completed) or quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete) or quest 4281 is active
  label: wood_road
  goto "Feralas" 60 49 radius=20
  note: Stay south of the Grimtotem camp. Avoid the Horde road through Camp Mojache.

step "Pass south of the Grimtotem camp." when quest 4131 is active or (quest 4131 is completed and quest 4135 is not active and quest 4135 is not completed) or quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete) or quest 4281 is active
  label: south_camp
  goto "Feralas" 65.6 49.4 radius=20

step "Turn east below Camp Mojache." when quest 4131 is active or (quest 4131 is completed and quest 4135 is not active and quest 4135 is not completed) or quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete) or quest 4281 is active
  label: wood_turn
  goto "Feralas" 70 52 radius=20
  note: Stay on the south side and look for the gnoll camps farther southeast.

step "TURN IN [The Woodpaw Gnolls] to the Large Leather Backpacks." when quest 4131 is active
  label: book1405
  goto "Feralas" 73.3 56.3 radius=20 optional
  turnin 4131
  note: Search the packs against the camp structure. Read the note before leaving.

step "ACCEPT [The Writhing Deep] from the Large Leather Backpacks." when (quest 4135 is not active and quest 4135 is not completed and quest 4131 is completed) and level >= 40
  label: book1406
  goto "Feralas" 73.3 56.3 radius=20 optional
  accept 4135
  note: Use the Undelivered Parcel for a second delivery. If it is missing, check the packs again.

step "ACCEPT [Thalanaar Delivery] from the Undelivered Parcel." when (quest 4131 is completed and quest 4281 is not active and quest 4281 is not completed and item 11463 >= 1) and level >= 40
  label: parcel
  use 11463
  accept 4281
  note: Keep the parcel. Deliver it after freeing Raschal.

step "Approach the rim of the Writhing Deep." when quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete)
  label: spiral
  goto "Feralas" 73 63 radius=20
  note: Find the spiral path. Stay on the path and avoid jumping down.

step "Descend the spiral to the southwest tunnel." when quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete)
  label: bottom
  goto "Feralas" 73.57 63.52 radius=20
  note: Take the southwest passage on the lowest level. The arrow can point through the floor.

step "Keep right inside the southwest tunnel." when quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete)
  label: hive_tunnel
  goto "Feralas" 72.78 64.56 radius=20
  note: Look for a chamber with a pod in the middle. Clear the insects around it first.

step "Follow the lower passage to the pod chamber." when quest 4135 is active or (quest 4135 is completed and quest 4265 is not active and quest 4265 is not completed) or (quest 4265 is active and quest 4265 is not complete)
  label: pod_approach
  goto "Feralas" 72.3 63.68 radius=20

step "TURN IN [The Writhing Deep] to the Zukk'ash Pod." when quest 4135 is active
  label: book1407
  goto "Feralas" 72.1 63.7 radius=20 optional
  turnin 4135
  note: Interact with the pod in the chamber. If still sealed, break the outer shell and check again.

step "ACCEPT [Freed from the Hive] from the Zukk'ash Pod." when (quest 4265 is not active and quest 4265 is not completed and quest 4135 is completed) and level >= 40
  label: book1408
  goto "Feralas" 72.1 63.7 radius=20 optional
  accept 4265
  note: Stay beside Raschal until he finishes speaking. Wait for credit before leaving.

step "Wait in the chamber while Raschal speaks." when quest 4265 is active and quest 4265 is not complete
  label: raschal
  goto "Feralas" 72.1 63.7 radius=20 optional
  complete 4265
  > Free Raschal and wait for quest credit.
  note: Leave once the quest log shows completion. He does not need to follow you to the stronghold.

step "Return southeast through the lower passage."
  label: pod_back
  requires: spiral
  goto "Feralas" 72.78 64.56 radius=20

step "Return to the base of the spiral."
  label: hive_base
  requires: spiral
  goto "Feralas" 73.57 63.52 radius=20

step "Retrace the tunnel to the spiral and climb out."
  label: hive_out
  requires: spiral
  goto "Feralas" 73 63 radius=20
  note: Stay on the spiral until you reach daylight.

step "Head northeast from the hive toward Thalanaar." when quest 4281 is active
  label: east_out
  goto "Feralas" 75.1 59.4 radius=20
  note: Stay south of Camp Mojache, then rejoin the eastbound road.

step "Follow the low ground north below Camp Mojache." when quest 4281 is active
  label: east_trail
  goto "Feralas" 76.1 52.2 radius=20

step "Keep to the south side of the Horde camp." when quest 4281 is active
  label: camp_edge
  goto "Feralas" 77 48.7 radius=20

step "Turn east onto the road beyond the guards." when quest 4281 is active
  label: road_e
  goto "Feralas" 79.3 46 radius=20

step "Stay on the road to Thalanaar." when quest 4281 is active
  label: outpost
  goto "Feralas" 84.1 45.2 radius=20

step "Approach Falfindel Waywarder at Thalanaar." when quest 4281 is active
  label: thal_arrival
  goto "Feralas" 89.64 46.57 radius=20

step "TURN IN [Thalanaar Delivery] to Falfindel Waywarder." when quest 4281 is active
  label: parcel_end
  goto "Feralas" 89.64 46.57 radius=20 optional
  turnin 4281
  note: The Alliance flight point is just north of Falfindel.

step "Meet Thyssiana at the Thalanaar flight point." when quest 4281 is completed
  label: flight_out
  requires: thal_arrival
  goto "Feralas" 89.5 45.86 radius=20
  note: Use the flight back to the island. Both ends are in Feralas.

step "Fly to Feathermoon Stronghold and land by Fyldren."
  label: island_flight
  requires: flight_out
  fly "Feathermoon Stronghold"
  goto "Feralas" 30.24 43.25 radius=20
  note: If the flight is unavailable, hearth to Feathermoon. If the flight line stays active after landing, choose Next once beside Fyldren.

step "Hearth back to Feathermoon Stronghold." when subzone is not "Feathermoon Stronghold"
  label: book1416
  goto "Feralas" 30.63 42.71 radius=20
  note: Use your hearthstone and choose Next after arrival. If on cooldown, follow the road to the ferry at 44.6, 43.4. This step completes when you arrive, whether you hearth or travel.
  requires: second_dock

step "TURN IN [Improved Quality] to Pratt McGrubben." when quest 7733 is active and quest 7733 is complete
  label: book1420
  goto "Feralas" 30.63 42.71 radius=20 optional
  turnin 7733

step "TURN IN [Pristine Yeti Hide] to Pratt McGrubben." when quest 7735 is active and quest 7735 is complete
  label: book1420a
  goto "Feralas" 30.63 42.71 radius=20 optional
  turnin 7735

step "TURN IN [Freed from the Hive] to Ginro Hearthkindle." when quest 4265 is active and quest 4265 is complete
  label: book1417
  goto "Feralas" 31.86 45.13 radius=20 optional
  turnin 4265

step "ACCEPT [A Hero's Welcome] from Ginro Hearthkindle." when (quest 4266 is not active and quest 4266 is not completed and quest 4265 is completed) and level >= 40
  label: book1418
  goto "Feralas" 31.86 45.13 radius=20 optional
  accept 4266

step "TURN IN [The Morrow Stone] to Troyas Moonbreeze." when quest 2942 is active and (quest 2942 is complete or (item 9307 >= 1 and item 9306 >= 1))
  label: stone
  goto "Feralas" 31.78 45.5 radius=20 optional
  turnin 2942

step "TURN IN [A Hero's Welcome] to Shandris Feathermoon." when quest 4266 is active
  label: book1419
  goto "Feralas" 30.28 46.17 radius=20 optional
  turnin 4266

step "ACCEPT [Rise of the Silithid] from Shandris Feathermoon." when (quest 4267 is not active and quest 4267 is not completed and quest 4266 is completed) and level >= 40
  label: report
  goto "Feralas" 30.28 46.17 radius=20 optional
  accept 4267
  note: Chapter 29 takes you to Gracina Spiritmight in the Temple of the Moon.

step "ACCEPT [The Sunken Temple] from Angelas Moonbreeze." when quest 3445 is not active and quest 3445 is not completed and level >= 46
  label: temple
  goto "Feralas" 31.83 45.61 radius=20 optional
  accept 3445
  note: Solo delivery to Marvon at 52.7, 45.9 in Tanaris during Chapter 31. SKIP the dungeon chain if solo.

step "ACCEPT [Jonespyre's Request] from Innkeeper Shyria." when quest 3788 is not active and quest 3787 is not active and quest 3787 is not completed and quest 3788 is not completed and level >= 47 and quest 3781 is completed
  label: request_last
  goto "Feralas" 30.97 43.49 radius=20 optional
  accept 3788

step "TURN IN [Jonespyre's Request] to Quintis Jonespyre." when quest 3788 is active
  label: jones_last
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3788
  note: Climb the tower. SKIP [The Mystery of Morrowgrain] unless carrying 10 Morrowgrain for this turn-in.

step "TURN IN [Jonespyre's Request] to Quintis Jonespyre." when quest 3787 is active
  label: a28_city_jones_3
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3787

step "ACCEPT [The Mystery of Morrowgrain] from Quintis Jonespyre." when (quest 3791 is not active and quest 3791 is not completed and level >= 47 and (quest 3788 is completed or quest 3787 is completed) and item 11040 >= 10) and quest 3781 is completed
  label: grain_last
  goto "Feralas" 32.45 43.79 radius=20 optional
  accept 3791

step "TURN IN [The Mystery of Morrowgrain] to Quintis Jonespyre." when quest 3791 is active and item 11040 >= 10
  label: grain_end_last
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3791
  note: SKIP [Morrowgrain to Feathermoon Stronghold]. Repeatable reputation turn-in.

step "Cross the narrow channel south of Solarsal." when quest 2870 is active and quest 2870 is not complete
  label: isle_cross
  goto "Feralas" 26 57 radius=20
  note: Swim to the north shore of the Isle of Dread. Avoid the elite chimaeras farther inland.

step "Pass through the arch on the northern shore." when quest 2870 is active and quest 2870 is not complete
  label: arch
  goto "Feralas" 25 63 radius=20
  note: Follow the path uphill to the northern cave mouth.

step "Enter Shalzaru's Lair." when quest 2870 is active and quest 2870 is not complete
  label: lair
  goto "Feralas" 26 67 radius=20
  note: Stay in the tunnel. Pull the naga one at a time.

step "Follow the tunnel into the naga chambers." when quest 2870 is active and quest 2870 is not complete
  label: lair_in
  goto "Feralas" 27.3 68.4 radius=20
  note: Clear the next group before approaching the rear of the cave.

step "Follow the passage southeast toward Shalzaru." when quest 2870 is active and quest 2870 is not complete
  label: lair_bend
  goto "Feralas" 28.12 69.48 radius=20

step "Defeat Lord Shalzaru in the rear chamber." when quest 2870 is active and quest 2870 is not complete
  label: book1422a
  goto "Feralas" 28.4 70.6 radius=20 optional
  complete 2870
  > KILL Lord Shalzaru (1) and LOOT the Mysterious Relic.
  note: Clear his guards first. If unsafe, choose Next and retrace the tunnel. Abandon the quest if leaving it undone.

step "Retrace the cleared passage northwest." when quest 2870 is active
  label: lair_reverse
  requires: lair_bend
  goto "Feralas" 28.12 69.48 radius=20

step "Retrace the tunnel toward the cave mouth." when quest 2870 is active
  label: lair_out
  requires: lair_in
  goto "Feralas" 27.3 68.4 radius=20
  note: Follow the cleared passage north.

step "Leave through the northern cave opening." when quest 2870 is active
  label: lair_exit
  requires: lair
  goto "Feralas" 26 67 radius=20
  note: Return to the arch if your hearthstone is unavailable.

step "Hearth to Feathermoon Stronghold." when quest 2870 is active
  label: book1390
  requires: lair
  goto "Feralas" 30.38 46.17 radius=20
  note: Choose Next after arrival. If on cooldown, swim back via 25, 63 and Solarsal. This step completes when you arrive, whether you hearth or travel.

step "TURN IN [Against Lord Shalzaru] to Latronicus Moonspear." when quest 2870 is active and quest 2870 is complete
  label: book1422b
  goto "Feralas" 30.38 46.17 radius=20 optional
  turnin 2870

step "ACCEPT [Delivering the Relic] from Latronicus Moonspear." when (quest 2871 is not active and quest 2871 is not completed and quest 2870 is completed) and level >= 40
  label: book1422c
  goto "Feralas" 30.38 46.17 radius=20 optional
  accept 2871

step "TURN IN [Delivering the Relic] to Vestia Moonspear." when quest 2871 is active
  label: book1422d
  goto "Feralas" 30.08 45.06 radius=20 optional
  turnin 2871

step "Meet Fyldren Moonfeather for Chapter 29."
  label: handoff
  goto "Feralas" 30.24 43.25 radius=20
  note: Wait for Chapter 29 to direct the flight. Keep the deliveries for Daryn, Tyrande and Gracina.
]])
