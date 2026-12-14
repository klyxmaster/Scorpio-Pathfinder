ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 96260 "Stronger than Steel"
  quest 96241 "Talkin' bout Toxins, Mon"
  quest 96259 "Defending the Dead"
  quest 1086 "The Flying Machine Airport"
  quest 97538 "Pigments for Paints"
  quest 5762 "Hemet Nesingwary Jr."
  quest 5361 "Family Tree"
  zone 1413 "The Barrens"
  zone 1440 "Ashenvale"
  zone 1441 "Thousand Needles"
  zone 1456 "Thunder Bluff"
  quest 882 "Ishamuhale"
  quest 907 "Enraged Thunder Lizards"
  quest 913 "Cry of the Thunderhawk"
  quest 1063 "The Elder Crone"
  quest 1064 "Forsaken Aid"
  quest 1065 "Journey to Tarren Mill"
  quest 1104 "Salt Flat Venom"
  quest 1105 "Hardened Shells"
  quest 1106 "Martek the Exiled"
  quest 1110 "Rocket Car Parts"
  quest 1111 "Wharfmaster Dizzywig"
  quest 1131 "Steelsnap"
  quest 1149 "Test of Faith"
  quest 1150 "Test of Endurance"
  quest 1175 "A Bump in the Road"
  quest 1176 "Load Lightening"
  quest 1178 "Goblin Sponsorship"
  quest 1195 "The Sacred Flame"
  quest 1196 "The Sacred Flame"
  quest 1197 "The Sacred Flame"
  quest 3261 "Jorn Skyseer"
  quest 4542 "Message to Freewind Post"
  quest 4767 "Wind Rider"
  quest 4770 "Homeward Bound"
  quest 4821 "Alien Egg"
  quest 4841 "Pacify the Centaur"
  quest 4865 "Serpent Wild"
  quest 4881 "Assassination Plot"
  quest 4904 "Free at Last"
  quest 4966 "Protect Kanati Greycloud"
  quest 5062 "Sacred Fire"
  quest 5064 "Grimtotem Spying"
  quest 5147 "Wanted - Arnak Grimtotem"
  quest 98069 "Stolen Freewind Supplies"
  quest 98070 "Stop the Screeching"

guide h-10-thousand-needles
title: Chapter 10: Thousand Needles & Shimmering Flats (26-31)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 26-31
version: 13
next: h-11-hillsbrad-arathi

step "FROM Kadrak travel south to the Crossroads and fly to Thunder Bluff; if still in Ashenvale fly from your nearest known flight point"
  label: book0001
  goto "The Barrens" 51.5 30.3 radius=20

step "TURN IN [The Elder Crone] to Magatha Grimtotem." when quest 1063 is active
  label: book0002
  goto "Thunder Bluff" 69.9 30.9 radius=20 optional
  turnin 1063

step "ACCEPT [Forsaken Aid] from Magatha Grimtotem." when quest 1063 is completed and quest 1064 is not completed and quest 1064 is not active
  label: book0003
  goto "Thunder Bluff" 69.9 30.9 radius=20 optional
  accept 1064

step "TURN IN [Forsaken Aid] to Apothecary Zamah." when quest 1064 is active
  label: book0004
  goto "Thunder Bluff" 22.8 20.9 radius=20 optional
  turnin 1064

step "ACCEPT [Journey to Tarren Mill] from Apothecary Zamah. [carry to Tarren Mill  -  Chapter 11]" when quest 1064 is completed and quest 1065 is not completed and quest 1065 is not active
  label: book0005
  goto "Thunder Bluff" 22.8 20.9 radius=20 optional
  accept 1065

step "ACCEPT [Pigments for Paints] from Tah Winterhoof." when game is forever and quest 97538 is not completed and quest 97538 is not active
  label: spf10_97538_accept
  goto "Thunder Bluff" 54.14 47.00 radius=20 optional
  accept 97538

step "TURN IN [The Sacred Flame] to Zangen Stonehoof" when quest 1195 is active
  label: book0006
  goto "Thunder Bluff" 55 51.4 radius=20 optional
  turnin 1195

step "ACCEPT [The Sacred Flame] from Zangen Stonehoof" when quest 1195 is completed and quest 1196 is not completed and quest 1196 is not active
  label: sacred2
  goto "Thunder Bluff" 55 51.4 radius=20 optional
  accept 1196

step "ACCEPT [Steelsnap] from Melor Stonehoof." when quest 1131 is not completed and quest 1131 is not active
  label: book0007
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  accept 1131

step "OPTIONAL: Gloomrise expedition. Leave Thunder Bluff by lift and follow the road north toward the Earthen Ring camp; skip this circuit if you do not want the additional quests." when game is forever and (quest 96260 is not completed or quest 96241 is not completed or quest 96259 is not completed)
  label: cp63_gloom_approach
  goto "Mulgore" 40.6 22.2 radius=20 optional
  optional
  note: Reference approach heads north around the plateau. Follow accessible paths; do not climb cliffs. The camp is north of Thunder Bluff; Mazu'kon is reported at 32.5, 20.6. Exact positions of the other two NPCs are not established.

step "ACCEPT [Stronger than Steel] from Yorn Grimtotem at the Earthen Ring camp, if offered." when game is forever and quest 96260 is not active and quest 96260 is not completed
  label: cp63_accept_96260
  optional
  accept 96260

step "ACCEPT [Talkin' bout Toxins, Mon] from Mazu'kon at the Earthen Ring camp, if offered." when game is forever and quest 96241 is not active and quest 96241 is not completed
  label: cp63_accept_96241
  optional
  accept 96241

step "ACCEPT [Defending the Dead] from Muln Earthfury at the Earthen Ring camp, if offered." when game is forever and quest 96259 is not active and quest 96259 is not completed
  label: cp63_accept_96259
  optional
  accept 96259

step "Complete the Gloomrise spider and toxin objectives together." when game is forever and (quest 96260 is active or quest 96241 is active or quest 96259 is active)
  label: cp63_gloom_hunt
  goto "Mulgore" 33.6 12.8 radius=20 optional
  complete 96259 when quest 96259 is active
    > Kill 10 Gloomrise Hatchlings and 5 Gloomrise Soldiers.
  collect 273181 count=3 for=96260 when quest 96260 is active
    > Collect 3 Crystalline Silk from Gloomrise Spinners.
  use 273015 when quest 96241 is active and quest 96241 is not complete
  collect 273001 count=5 for=96241 when quest 96241 is active
    > Use the Toxin Extractor on Gnawed Corpses to collect 5 Gloomrise Toxin Samples.
  complete 96241 when quest 96241 is active
  note: Follow the plateau approach via 30.5, 8.2 if needed. Avoid Broodmother Valraxx, an elite. Actual safe approach and item button behavior require field testing.

step "TURN IN [Stronger than Steel] to Yorn Grimtotem at the Earthen Ring camp." when game is forever and quest 96260 is active and quest 96260 is complete
  label: cp63_turn_96260
  turnin 96260

step "TURN IN [Talkin' bout Toxins, Mon] to Mazu'kon at the Earthen Ring camp." when game is forever and quest 96241 is active and quest 96241 is complete
  label: cp63_turn_96241
  turnin 96241

step "TURN IN [Defending the Dead] to Muln Earthfury at the Earthen Ring camp." when game is forever and quest 96259 is active and quest 96259 is complete
  label: cp63_turn_96259
  turnin 96259

step "Return south to Thunder Bluff by the same accessible path and lift before flying to Camp Taurajo." when game is forever and zone is "Mulgore"
  label: cp63_gloom_return
  goto "Mulgore" 40.6 22.2 radius=20 optional
  note: SKIP [The Broodmother]: elite encounter. SKIP [A Darker Truth]: elite drop prerequisite.

step "FLY Thunder Bluff  to  Camp Taurajo (Thunder Bluff 47.0, 49.8)."
  label: book0009
  goto "Thunder Bluff" 47 49.8 radius=20 optional
  fly "Camp Taurajo"

step "TURN IN [Jorn Skyseer] to Jorn Skyseer." when quest 3261 is active
  label: book0010
  goto "The Barrens" 44.9 59.1 radius=20 optional
  turnin 3261

step "ACCEPT [Ishamuhale] from Jorn Skyseer." when quest 3261 is completed and quest 882 is not completed and quest 882 is not active
  label: book0011
  goto "The Barrens" 44.9 59.1 radius=20 optional
  accept 882

step "KILL a Zhevra for its Fresh Zhevra Carcass; use it at the dead tree near Ratchet to summon Ishamuhale, defeat him and loot his fang" when quest 882 is active
  label: book0012
  goto "The Barrens" 59.9 30.4 radius=20 optional
  complete 882

step "TURN IN [Ishamuhale] to Jorn Skyseer." when (quest 882 is active) and quest 882 is complete
  label: book0013
  goto "The Barrens" 44.9 59.1 radius=20 optional
  turnin 882

step "ACCEPT [Enraged Thunder Lizards] from Jorn Skyseer." when quest 882 is completed and quest 907 is not completed and quest 907 is not active
  label: book0014
  goto "The Barrens" 44.9 59.1 radius=20 optional
  accept 907

step "KILL Thunderhead / Stormsnout around (The Barrens 46.9, 62.6) until you have 3 Thunder Lizard Blood for [Enraged Thunder Lizards]." when quest 907 is active
  label: book0015
  goto "The Barrens" 46.9 62.6 radius=20 optional
  complete 907
  > KILL Thunderhead / Stormsnout until you have 3 Thunder Lizard Blood

step "TURN IN [Enraged Thunder Lizards] to Jorn Skyseer." when (quest 907 is active) and quest 907 is complete
  label: book0016
  goto "The Barrens" 44.9 59.1 radius=20 optional
  turnin 907

step "ACCEPT [Cry of the Thunderhawk] from Jorn Skyseer." when quest 907 is completed and quest 913 is not completed and quest 913 is not active
  label: book0017
  goto "The Barrens" 44.9 59.1 radius=20 optional
  accept 913

step "KILL Thunderhawk Cloudscraper / Thunderhawk Hatchling around (The Barrens 47.3, 62.4) until you have 1 Thunderhawk Wings for [Cry of the Thunderhawk]." when quest 913 is active
  label: book0018
  goto "The Barrens" 47.3 62.4 radius=20 optional
  complete 913
  > KILL Thunderhawk Cloudscraper / Thunderhawk Hatchling until you have 1 Thunderhawk Wings

step "TURN IN [Cry of the Thunderhawk] to Jorn Skyseer." when (quest 913 is active) and quest 913 is complete
  label: book0019
  goto "The Barrens" 44.9 59.1 radius=20 optional
  turnin 913

step "ACCEPT [Message to Freewind Post] from Brave Moonhorn." when quest 4542 is not completed and quest 4542 is not active
  label: book0020
  goto "The Barrens" 44.2 92.2 radius=20 optional
  accept 4542

step "GO TO Ride the Great Lift down into Thousand Needles (32.0, 22.0)."
  label: book0021
  goto "Thousand Needles" 32 22 radius=20

step "TURN IN [Message to Freewind Post] to Cliffwatcher Longhorn." when quest 4542 is active
  label: book0022
  goto "Thousand Needles" 45.7 50.7 radius=20 optional
  turnin 4542

step "ACCEPT [Family Tree] from Cliffwatcher Longhorn." when quest 5361 is not completed and quest 5361 is not active
  label: spf10_5361_accept
  goto "Thousand Needles" 45.65 50.80 radius=20 optional
  accept 5361
  > Walks around.

step "TAKE FP Nyse, Freewind Post (45.0, 49.1)."
  label: book0023
  goto "Thousand Needles" 45 49.1 radius=20 optional
  taxi "Freewind Post"

step "SET HEARTH Make Freewind your home (46.0, 51.0). [innkeeper  -  field-check]"
  label: book0024
  goto "Thousand Needles" 46 51 radius=20
  hearth set="Freewind Post"

step "ACCEPT [Pacify the Centaur] from Cliffwatcher Longhorn." when quest 4841 is not completed and quest 4841 is not active
  label: book0025
  goto "Thousand Needles" 45.7 50.7 radius=20 optional
  accept 4841

step "ACCEPT [Alien Egg] from Hagar Lightninghoof." when quest 4821 is not completed and quest 4821 is not active
  label: book0026
  goto "Thousand Needles" 44.6 50.3 radius=20 optional
  accept 4821

step "ACCEPT [Wind Rider] from Elu." when quest 4767 is not completed and quest 4767 is not active
  label: book0027
  goto "Thousand Needles" 44.9 48.9 radius=20 optional
  accept 4767

step "ACCEPT [Wanted - Arnak Grimtotem] from Wanted Poster - Arnak Grimtotem." when quest 5147 is not completed and quest 5147 is not active
  label: book0028
  goto "Thousand Needles" 46 50.9 radius=20 optional
  accept 5147

step "TURN IN [The Sacred Flame] to Rau Cliffrunner" when quest 1196 is active
  label: book0030
  goto "Thousand Needles" 46 51 radius=20 optional
  turnin 1196

step "ACCEPT [The Sacred Flame] from Rau Cliffrunner" when quest 1196 is completed and quest 1197 is not completed and quest 1197 is not active
  label: sacred3
  goto "Thousand Needles" 46 51 radius=20 optional
  accept 1197

step "ACCEPT [Stolen Freewind Supplies] from Jandia." when game is forever and level >= 25 and quest 98069 is not completed and quest 98069 is not active
  label: forever98069accept
  goto "Thousand Needles" 46.2 51.5 radius=20 optional
  accept 98069

step "ACCEPT [Stop the Screeching] from Jandia." when game is forever and level >= 25 and quest 98070 is not completed and quest 98070 is not active
  label: forever98070accept
  goto "Thousand Needles" 46.2 51.5 radius=20 optional
  accept 98070
  note: Gather 8 Stolen Freewind Supplies during the same hunt if you have both quests.

step "LOOT 1 Alien Egg from Alien Egg around (54.3, 52.8) for [Alien Egg]." when quest 4821 is active
  label: book0036
  goto "Thousand Needles" 54.3 52.8 radius=20 optional
  complete 4821
  > LOOT 1 Alien Egg from Alien Egg

step "Complete Pacify the Centaur" when (quest 4841 is active)
  label: grouped_book0031
  goto "Thousand Needles" 43.5 38.9 radius=20 optional when quest 4841 is active
  complete 4841 objective=1 when quest 4841 is active
  complete 4841 objective=2 when quest 4841 is active
  complete 4841 objective=3 when quest 4841 is active
  note: KILL 12 Galak Scout; KILL 10 Galak Wrangler; KILL 6 Galak Windchaser.

step "ENTER Splithoof Hold at 44,37.5; clear ordinary centaurs carefully and use the Filled Etched Phial on the brazier at the lowest level, then loot the Cloven Hoof immediately" when quest 1197 is active
  label: sacredkill
  goto "Thousand Needles" 44 37.5 radius=20 optional
  use 5868
  complete 1197

step "ACCEPT [Test of Faith] from Dorn Plainstalker." when quest 1149 is not completed and quest 1149 is not active
  label: book0029
  goto "Thousand Needles" 53.9 41.5 radius=20 optional
  accept 1149

step "SPEAK to Dorn to teleport to the test ledge; follow the stone path to the end of the wooden planks and step off there only and allow the quest teleport to return you safely" when quest 1149 is active
  label: book0044
  goto "Thousand Needles" 53.9 41.5 radius=20 optional
  complete 1149

step "TURN IN [Test of Faith] to Dorn Plainstalker." when quest 1149 is active
  label: book0046
  goto "Thousand Needles" 53.9 41.5 radius=20 optional
  turnin 1149

step "ACCEPT [Test of Endurance] from Dorn Plainstalker" when quest 1149 is completed and quest 1150 is not completed and quest 1150 is not active
  label: book0047
  goto "Thousand Needles" 53.9 41.5 radius=20 optional
  optional
  accept 1150

step "TURN IN [Pacify the Centaur] to Cliffwatcher Longhorn." when (quest 4841 is active) and quest 4841 is complete
  label: book0034
  goto "Thousand Needles" 45.7 50.7 radius=20 optional
  turnin 4841

step "ACCEPT [Grimtotem Spying] from Cliffwatcher Longhorn." when quest 4841 is completed and quest 5064 is not completed and quest 5064 is not active
  label: book0035
  goto "Thousand Needles" 45.7 50.7 radius=20 optional
  accept 5064

step "TURN IN [Alien Egg] to Hagar Lightninghoof." when (quest 4821 is active) and quest 4821 is complete
  label: book0037
  goto "Thousand Needles" 44.6 50.3 radius=20 optional
  turnin 4821

step "ACCEPT [Serpent Wild] from Hagar Lightninghoof." when quest 4821 is completed and quest 4865 is not completed and quest 4865 is not active
  label: book0038
  goto "Thousand Needles" 44.6 50.3 radius=20 optional
  accept 4865

step "TURN IN [The Sacred Flame] to Rau Cliffrunner" when (quest 1197 is active) and quest 1197 is complete
  label: sacredfinish
  goto "Thousand Needles" 46 51 radius=20 optional
  turnin 1197

step "ACCEPT [Stolen Freewind Supplies] from Jandia." when game is forever and level >= 25 and quest 98069 is not completed and quest 98069 is not active
  label: forever98069acceptlate
  goto "Thousand Needles" 46.2 51.5 radius=20 optional
  accept 98069

step "ACCEPT [Stop the Screeching] from Jandia." when game is forever and level >= 25 and quest 98070 is not completed and quest 98070 is not active
  label: forever98070acceptlate
  goto "Thousand Needles" 46.2 51.5 radius=20 optional
  accept 98070
  note: Gather 8 Stolen Freewind Supplies during the same hunt if you have both quests.

step "Complete Grimtotem Spying" when (quest 5064 is active)
  label: grouped_book0039
  goto "Thousand Needles" 39.3 41.5 radius=20 optional
  complete 5064 objective=3
  > Collect Secret Note #3 from Document Chest
  goto "Thousand Needles" 33.8 40 radius=20 optional
  complete 5064 objective=2
  > Collect Secret Note #2 from Document Chest
  goto "Thousand Needles" 31.8 32.6 radius=20 optional
  complete 5064 objective=1
  > Collect Secret Note #1 from Document Chest

step "KILL Arnak Grimtotem around (38.1, 26.9) until you have 1 Arnak's Hoof for [Wanted - Arnak Grimtotem]." when quest 5147 is active
  label: book0042
  goto "Thousand Needles" 38.1 26.9 radius=20 optional
  complete 5147

step "SKIP [Free at Last] on the solo route. Escort through hostile camps." when quest 4904 is not completed and quest 4904 is not active
  label: book0053
  optional
  goto "Thousand Needles" 37.9 26.4 radius=20 optional
  note: Accept manually only if you choose this detour.

step "ESCORT Lakota Windsong down from the Grimtotem camp; wait for credit" when quest 4904 is active
  label: lakotaescort
  optional
  goto "Thousand Needles" 37.9 26.4 radius=20 optional
  complete 4904

step "SEARCH for Galak Messenger patrolling west of the Great Lift and near the road junction; kill and USE Assassination Note if encountered; recheck if absent" when quest 4881 is not completed and quest 4881 is not active
  label: assassin
  goto "Thousand Needles" 29 34 radius=20 optional
  optional
  use 12564
  accept 4881

step "TURN IN [Serpent Wild] to Motega Firemane." when quest 4865 is active
  label: book0048
  goto "Thousand Needles" 21.5 32.3 radius=20 optional
  turnin 4865

step "ACCEPT [Sacred Fire] from Motega Firemane. [Sacred Fire  -  turn in at Thunder Bluff, Chapter 12]" when quest 4865 is completed and quest 5062 is not completed and quest 5062 is not active
  label: book0049
  goto "Thousand Needles" 21.5 32.3 radius=20 optional
  accept 5062

step "TURN IN [Assassination Plot] to Kanati Greycloud" when quest 4881 is active
  label: assassinturn
  goto "Thousand Needles" 21.3 32.5 radius=20 optional
  turnin 4881

step "ACCEPT [Protect Kanati Greycloud] from Kanati Greycloud" when quest 4881 is completed and quest 4966 is not completed and quest 4966 is not active
  label: kanati
  goto "Thousand Needles" 21.3 32.5 radius=20 optional
  accept 4966

step "DEFEND Kanati through the ambush until the objective completes" when quest 4966 is active
  label: kanatifight
  goto "Thousand Needles" 21.3 32.5 radius=20 optional
  complete 4966

step "TURN IN [Protect Kanati Greycloud] to Kanati Greycloud" when quest 4966 is active
  label: kanatiturn
  goto "Thousand Needles" 21.3 32.5 radius=20 optional
  turnin 4966

step "Wind Rider and nearby quests" when (quest 4767 is active) or (quest 1131 is active)
  label: grouped_book0043
  goto "Thousand Needles" 12.1 36.8 radius=20 optional when quest 4767 is active
  complete 4767 when quest 4767 is active
  > LOOT 10 Highperch Wyvern Egg from Highperch Wyvern Egg
  goto "Thousand Needles" 15 33 radius=20 optional when quest 1131 is active
  complete 1131 when quest 1131 is active
  > KILL Steelsnap in western Thousand Needles near Highperch; loot his rib

step "SKIP [Homeward Bound] on the solo route. Escort through hostile camps." when quest 4770 is not completed and quest 4770 is not active
  label: book0051
  optional
  goto "Thousand Needles" 17.9 40.6 radius=20 optional
  note: Accept manually only if you choose this detour.

step "ESCORT Pao'ka to safety before leaving Highperch" when quest 4770 is active
  label: paokaescort
  optional
  goto "Thousand Needles" 17.9 40.6 radius=20 optional
  complete 4770

step "TURN IN [Homeward Bound] to Motega Firemane." when (quest 4770 is active and quest 4770 is complete) and quest 4770 is complete
  label: book0052
  goto "Thousand Needles" 21.5 32.3 radius=20 optional
  turnin 4770

step "LOOT 10 Incendia Agave from Incendia Agave around (33.3, 33.5) for [Sacred Fire]. [Incendia Agave grows around the Grimtotem and Galak camps]" when quest 5062 is active
  label: book0050
  goto "Thousand Needles" 33.3 33.5 radius=20 optional
  complete 5062
  note: Stay on the northwestern edge of the camps and avoid the high-level elite elementals farther east.
  > LOOT 10 Incendia Agave from Incendia Agave

step "Complete the Roguefeather Den hunting and supply objectives" when game is forever and (quest 98070 is active or quest 98069 is active)
  label: forever98070complete
  goto "Thousand Needles" 27 51.9 radius=20 optional
  complete 98070 objective=1 when quest 98070 is active
  > Kill 5 Screeching Harpies
  complete 98070 objective=2 when quest 98070 is active
  > Kill 5 Screeching Roguefeathers
  complete 98070 objective=3 when quest 98070 is active
  > Kill 5 Screeching Windcallers
  complete 98069 when quest 98069 is active
  > Collect 8 Stolen Freewind Supplies
  note: Pull from the edge of the camp; Windcallers cast from range.

step "Destroy harpy food crates in the cave to spawn defenders and Grenka Bloodscreech; loot her claw if safely soloable" when quest 1150 is active
  label: book0079
  goto "Thousand Needles" 26.1 55.1 radius=20 optional
  optional
  complete 1150

step "TURN IN [Test of Endurance] to Dorn Plainstalker" when quest 1150 is active and quest 1150 is complete
  label: book0080
  goto "Thousand Needles" 53.9 41.5 radius=20 optional
  optional
  turnin 1150

step "TURN IN [Stolen Freewind Supplies] to Jandia." when (game is forever and quest 98069 is active) and quest 98069 is complete
  label: forever98069turnin
  goto "Thousand Needles" 46.2 51.5 radius=20 optional
  turnin 98069

step "TURN IN [Stop the Screeching] to Jandia." when (game is forever and quest 98070 is active) and quest 98070 is complete
  label: forever98070turnin
  goto "Thousand Needles" 46.2 51.5 radius=20 optional
  turnin 98070

step "TURN IN [Free at Last] to Thalia Amberhide." when (quest 4904 is active and quest 4904 is complete) and quest 4904 is complete
  label: book0054
  goto "Thousand Needles" 46 51.6 radius=20 optional
  turnin 4904

step "TURN IN [Grimtotem Spying] to Cliffwatcher Longhorn." when (quest 5064 is active) and quest 5064 is complete
  label: book0055
  goto "Thousand Needles" 45.7 50.7 radius=20 optional
  turnin 5064

step "TURN IN [Wanted - Arnak Grimtotem] to Cliffwatcher Longhorn." when (quest 5147 is active) and quest 5147 is complete
  label: book0056
  goto "Thousand Needles" 45.7 50.7 radius=20 optional
  turnin 5147

step "TURN IN [Wind Rider] to Elu." when (quest 4767 is active) and quest 4767 is complete
  label: book0057
  goto "Thousand Needles" 44.9 48.9 radius=20 optional
  turnin 4767

step "CARRY Steelsnap's Rib for Melor Stonehoof during the next Thunder Bluff visit" when quest 1131 is active
  label: steelsnapcarry

step "GO TO East across the salt flats to the Mirage Raceway (78.0, 77.0)."
  label: book0058
  goto "Thousand Needles" 78 77 radius=20

step "ACCEPT [Salt Flat Venom] from Fizzle Brassbolts." when quest 1104 is not completed and quest 1104 is not active
  label: book0059
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  accept 1104

step "ACCEPT [Hardened Shells] from Wizzle Brassbolts." when quest 1105 is not completed and quest 1105 is not active
  label: book0060
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  accept 1105

step "ACCEPT [Rocket Car Parts] from Kravel Koalbeard." when quest 1110 is not completed and quest 1110 is not active
  label: book0061
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  accept 1110

step "ACCEPT [Hemet Nesingwary Jr.] from Kravel Koalbeard." when quest 5762 is not completed and quest 5762 is not active
  label: spf10_5762_accept
  goto "Thousand Needles" 77.79 77.27 radius=20 optional
  accept 5762

step "ACCEPT [Load Lightening] from Pozzik." when quest 1176 is not completed and quest 1176 is not active
  label: book0062
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  accept 1176

step "ACCEPT [A Bump in the Road] from Trackmaster Zherin." when quest 1175 is not completed and quest 1175 is not active
  label: book0074
  goto "Thousand Needles" 81.6 78 radius=20 optional
  accept 1175

step "Salt Flat Venom and nearby quests" when (quest 1104 is active) or (quest 1105 is active) or (quest 1110 is active) or (quest 1176 is active)
  label: grouped_book0064
  goto "Thousand Needles" 71.4 76.3 radius=20 optional when quest 1104 is active
  complete 1104 when quest 1104 is active
  > KILL Scorpid Terror / Scorpid Reaver until you have 6 Salty Scorpid Venom
  goto "Thousand Needles" 70.9 77.9 radius=20 optional when quest 1105 is active
  complete 1105 when quest 1105 is active
  > KILL Sparkleshell Snapper until you have 9 Hardened Tortoise Shell
  goto "Thousand Needles" 72.4 77.8 radius=20 optional when quest 1110 is active
  complete 1110 when quest 1110 is active
  > LOOT 30 Rocket Car Parts from Rocket Car Rubble / Rocket Car Rubble / Rocket Car Rubble
  goto "Thousand Needles" 72 75.8 radius=20 optional when quest 1176 is active
  complete 1176 when quest 1176 is active
  > KILL Salt Flats Vulture / Salt Flats Scavenger until you have 10 Hollow Vulture Bone

step "Shimmering Flats basilisks" when (quest 1175 is active)
  label: flats_basilisks
  goto "Thousand Needles" 77.6 64.9 radius=45 optional when quest 1175 is active
  complete 1175 objective="Saltstone Basilisk" when quest 1175 is active
  > Kill 10 Saltstone Basilisks
  goto "Thousand Needles" 81.9 66.2 radius=45 optional when quest 1175 is active
  complete 1175 objective="Saltstone Crystalhide" when quest 1175 is active
  > Kill 10 Saltstone Crystalhides
  goto "Thousand Needles" 80.6 81.2 radius=45 optional when quest 1175 is active
  complete 1175 objective="Saltstone Gazer" when quest 1175 is active
  > Kill 6 Saltstone Gazers
  note: Avoid the higher-level gazers if unsafe; carry the quest for a later visit.

step "TURN IN [Salt Flat Venom] to Fizzle Brassbolts." when (quest 1104 is active) and quest 1104 is complete
  label: book0068
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  turnin 1104

step "ACCEPT [Martek the Exiled] from Fizzle Brassbolts. [carry to Martek, Badlands]" when quest 1104 is completed and quest 1106 is not completed and quest 1106 is not active
  label: book0069
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  accept 1106

step "TURN IN [Hardened Shells] to Wizzle Brassbolts." when (quest 1105 is active) and quest 1105 is complete
  label: book0070
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  turnin 1105

step "TURN IN [Rocket Car Parts] to Kravel Koalbeard." when (quest 1110 is active) and quest 1110 is complete
  label: book0071
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  turnin 1110

step "ACCEPT [Wharfmaster Dizzywig] from Kravel Koalbeard" when quest 1110 is completed and quest 1111 is not completed and quest 1111 is not active
  label: book0063
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  accept 1111

step "TURN IN [Load Lightening] to Pozzik." when (quest 1176 is active) and quest 1176 is complete
  label: book0072
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  turnin 1176

step "ACCEPT [Goblin Sponsorship] from Pozzik" when quest 1176 is completed and quest 1178 is not completed and quest 1178 is not active
  label: book0073
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  accept 1178

step "TURN IN [A Bump in the Road] to Trackmaster Zherin." when quest 1175 is active and quest 1175 is complete
  label: book0078
  goto "Thousand Needles" 81.6 78 radius=20 optional
  turnin 1175

step "HEARTH to Freewind Post if ready; otherwise return west along the road"
  label: needleshearth
  goto "Thousand Needles" 46 51 radius=20
]])
