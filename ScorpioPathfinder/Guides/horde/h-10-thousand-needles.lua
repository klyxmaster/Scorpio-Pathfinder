ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 79007 "... and that note you found"
  item 10338 "Fresh Zhevra Carcass"
  quest 5881 "Calling in the Reserves"
  quest 857 "The Tear of the Moons"
  quest 264 "Until Death Do Us Part"
  item 12564 "Assassination Note"
  quest 893 "Weapons of Choice"
  quest 1153 "A New Ore Sample"
  quest 874 "Mahren Skyseer"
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
version: 16
next: h-11-hillsbrad-arathi

step "FROM Kadrak travel south to the Crossroads flight master"
  label: book0001
  goto "The Barrens" 51.5 30.3 radius=20

step "FLY Crossroads to Thunder Bluff" when zone is not "Thunder Bluff"
  label: cp27_fly_tb
  goto "The Barrens" 51.5 30.3 radius=20 optional
  fly "Thunder Bluff"

step "ACCEPT [Until Death Do Us Part] from Clarice Foster" when level >= 12 and quest 264 is not completed and quest 264 is not active
  label: cp66_book0033
  goto "Thunder Bluff" 28.9 26.4 radius=20 optional
  accept 264
  note: Follow the building interior, cross the bridge, then turn right into the cave. Clarice patrols nearby. Save for Silverpine.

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

step "ACCEPT [Pigments for Paints] from Tah Winterhoof." when game is forever and quest 97538 is not completed and quest 97538 is not active and level >= 20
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

step "Leave Thunder Bluff by lift and follow the road north toward the Earthen Ring camp for the Gloomrise quests." when game is forever and (quest 96260 is not completed or quest 96241 is not completed or quest 96259 is not completed) and level >= 25
  label: cp63_gloom_approach
  goto "Mulgore" 40.6 22.2 radius=20 optional
  note: Reference approach heads north around the plateau. Follow accessible paths; do not climb cliffs. The camp is north of Thunder Bluff; The three NPCs are at 33.4,22.6; 32.5,20.0; and 32.5,20.7. Safe terrain approach remains to be field checked.

step "ACCEPT [Defending the Dead] from Muln Earthfury at the Earthen Ring camp." when game is forever and quest 96259 is not active and quest 96259 is not completed and level >= 25
  label: cp63_accept_96259
  goto "Mulgore" 33.4 22.6 radius=20 optional
  accept 96259

step "ACCEPT [Stronger than Steel] from Yorn Grimtotem at the Earthen Ring camp." when game is forever and quest 96260 is not active and quest 96260 is not completed and level >= 25
  label: cp63_accept_96260
  goto "Mulgore" 32.5 20.0 radius=20 optional
  accept 96260

step "ACCEPT [Talkin' bout Toxins, Mon] from Mazu'kon at the Earthen Ring camp." when game is forever and quest 96241 is not active and quest 96241 is not completed and level >= 25
  label: cp63_accept_96241
  goto "Mulgore" 32.5 20.7 radius=20 optional
  accept 96241

step "Complete the Gloomrise spider and toxin objectives together." when game is forever and level >= 25 and (quest 96260 is active or quest 96241 is active or quest 96259 is active)
  label: cp63_gloom_hunt
  goto "Mulgore" 31.8 10.3 radius=20 optional
  complete 96259 objective=1 when quest 96259 is active
  > Kill 10 Gloomrise Hatchlings
  goto "Mulgore" 31.4 11.9 radius=20 optional when quest 96259 is active and quest 96259 is not complete
  complete 96259 objective=2 when quest 96259 is active
  > Kill 5 Gloomrise Soldiers
  goto "Mulgore" 33.2 10.3 radius=20 optional when quest 96260 is active and quest 96260 is not complete
  collect 273181 count=3 for=96260 when quest 96260 is active
  > Collect 3 Crystalline Silk from Gloomrise Spinners.
  complete 96260 when quest 96260 is active
  use 273015 when quest 96241 is active and quest 96241 is not complete
  collect 273001 count=5 for=96241 when quest 96241 is active
    > Use the Toxin Extractor on Gnawed Corpses to collect 5 Gloomrise Toxin Samples.
  complete 96241 when quest 96241 is active
  note: Follow the plateau approach via 30.5, 8.2 if needed. Avoid Broodmother Valraxx, an elite. Actual safe approach and item button behavior require field testing.

step "TURN IN [Stronger than Steel] to Yorn Grimtotem at the Earthen Ring camp." when game is forever and quest 96260 is active and quest 96260 is complete
  label: cp63_turn_96260
  goto "Mulgore" 32.5 20.0 radius=20 optional
  turnin 96260

step "TURN IN [Talkin' bout Toxins, Mon] to Mazu'kon at the Earthen Ring camp." when game is forever and quest 96241 is active and quest 96241 is complete
  label: cp63_turn_96241
  goto "Mulgore" 32.5 20.7 radius=20 optional
  turnin 96241

step "TURN IN [Defending the Dead] to Muln Earthfury at the Earthen Ring camp." when game is forever and quest 96259 is active and quest 96259 is complete
  label: cp63_turn_96259
  goto "Mulgore" 33.4 22.6 radius=20 optional
  turnin 96259

step "Return south to Thunder Bluff by the same accessible path and lift before flying to Camp Taurajo." when game is forever and zone is "Mulgore"
  label: cp63_gloom_return
  goto "Mulgore" 40.6 22.2 radius=20 optional
  enter "Thunder Bluff"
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
  use 10338
  complete 882
  > Kill Ishamuhale and loot 1 Ishamuhale's Fang.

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

step "ACCEPT [Mahren Skyseer]" when quest 874 is not completed and quest 874 is not active and quest 913 is completed and level >= 9
  label: cp27_mahren_accept
  goto "The Barrens" 44.9 59.1 radius=20 optional
  accept 874

step "ACCEPT [A New Ore Sample] from Tatternack Steelforge." when level >= 25 and quest 893 is completed and quest 1153 is not completed and quest 1153 is not active and zone is "The Barrens"
  label: cp65_ore_pickup
  goto "The Barrens" 45.1 57.7 radius=20 optional
  accept 1153

step "ACCEPT [... and that note you found]." when game is forever and level >= 14 and quest 79007 is not active and quest 79007 is not completed
  label: cp112_bag_start
  goto "The Barrens" 46.35 73.89 radius=20 optional
  accept 79007
  note: Inspect the Burned-Out Remains at the ruined tower south of Camp Taurajo, just off the Gold Road.

step "ACCEPT [The Tear of the Moons] from Feegly the Exiled south of Bael Modan." when level >= 27 and zone is "The Barrens" and quest 857 is not active and quest 857 is not completed
  label: cp68_lift_tear_accept
  goto "The Barrens" 49.0 86.3 radius=20 optional
  accept 857

step "Retrieve the Tear of the Moons from the strongbox inside Bael’dun Keep." when level >= 27 and zone is "The Barrens" and quest 857 is active and quest 857 is not complete
  label: cp68_lift_tear_hunt
  goto "The Barrens" 49.1 84.2 radius=20 optional
  complete 857
  > Loot General Twinbraid's Strongbox.
  note: Clear the ordinary level 26 officers separately, then defeat level 30 General Twinbraid alone. Retrace the keep entrance.

step "TURN IN [The Tear of the Moons] to Feegly the Exiled." when zone is "The Barrens" and quest 857 is active and quest 857 is complete
  label: cp68_lift_tear_turn
  goto "The Barrens" 49.0 86.3 radius=20 optional
  turnin 857

step "ACCEPT [Message to Freewind Post] from Brave Moonhorn." when level >= 23 and quest 4542 is not completed and quest 4542 is not active
  label: book0020
  goto "The Barrens" 44.2 92.2 radius=20 optional
  accept 4542

step "TURN IN [Calling in the Reserves] to Grish Longrunner at the top of the Great Lift before descending." when quest 5881 is active
  label: cp72_reserves_turn
  goto "Thousand Needles" 31.86 21.66 radius=20 optional
  turnin 5881

step "GO TO Ride the Great Lift down into Thousand Needles (32.0, 22.0)."
  label: book0021
  goto "Thousand Needles" 32 22 radius=20
  goto "Thousand Needles" 44.9 48.9 radius=20
  note: Wait for the Great Lift; follow the canyon road east and use Freewind Post's north-side lift.

step "TURN IN [Message to Freewind Post] to Cliffwatcher Longhorn." when quest 4542 is active
  label: book0022
  goto "Thousand Needles" 45.7 50.7 radius=20 optional
  turnin 4542

step "ACCEPT [Family Tree] from Cliffwatcher Longhorn." when quest 5361 is not completed and quest 5361 is not active and level >= 32
  label: spf10_5361_accept
  goto "Thousand Needles" 45.65 50.80 radius=20 optional
  accept 5361
  > Walks around.

step "SKIP Family Tree until level 32" when level < 32 and quest 5361 is not active and quest 5361 is not completed
  label: cp53_family_low
  note: Family Tree requires level 32. Recheck at Freewind before departure or during the Chapter 12 return.

step "TURN IN [The Sacred Flame] to Rau Cliffrunner" when quest 1196 is active
  label: book0030
  goto "Thousand Needles" 46 51 radius=20 optional
  turnin 1196

step "ACCEPT [The Sacred Flame] from Rau Cliffrunner" when quest 1196 is completed and quest 1197 is not completed and quest 1197 is not active
  label: sacred3
  goto "Thousand Needles" 46 51 radius=20 optional
  accept 1197

step "ACCEPT [Pacify the Centaur] from Cliffwatcher Longhorn." when level >= 23 and quest 4841 is not completed and quest 4841 is not active
  label: book0025
  goto "Thousand Needles" 45.7 50.7 radius=20 optional
  accept 4841

step "TAKE FP Nyse, Freewind Post (45.0, 49.1)."
  label: book0023
  goto "Thousand Needles" 45 49.1 radius=20 optional
  taxi "Freewind Post"

step "SET HEARTH Make Freewind your home (46.0, 51.0). [innkeeper  -  field-check]"
  label: book0024
  goto "Thousand Needles" 46 51 radius=20
  hearth set="Freewind Post"

step "ACCEPT [Alien Egg] from Hagar Lightninghoof." when level >= 24 and quest 4821 is not completed and quest 4821 is not active
  label: book0026
  goto "Thousand Needles" 44.6 50.3 radius=20 optional
  accept 4821

step "ACCEPT [Wind Rider] from Elu." when level >= 25 and quest 4767 is not completed and quest 4767 is not active
  label: book0027
  goto "Thousand Needles" 44.9 48.9 radius=20 optional
  accept 4767

step "ACCEPT [Wanted - Arnak Grimtotem] from Wanted Poster - Arnak Grimtotem." when level >= 25 and quest 5147 is not completed and quest 5147 is not active
  label: book0028
  goto "Thousand Needles" 46 50.9 radius=20 optional
  accept 5147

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
  note: If absent, check nests at 52.3,55.2; 56.4,50.4; and 37.6,56.1 on the canyon floor.

step "Complete Pacify the Centaur" when (quest 4841 is active)
  label: grouped_book0031
  goto "Thousand Needles" 43.5 38.9 radius=20 optional when quest 4841 is active
  complete 4841 objective=1 when quest 4841 is active
  > Kill 12 Galak Scouts
  complete 4841 objective=2 when quest 4841 is active
  > Kill 10 Galak Wranglers
  complete 4841 objective=3 when quest 4841 is active
  > Kill 6 Galak Windchasers
  note: Avoid the elite storm elementals and pull ordinary centaurs from the camp edges.

step "ENTER Splithoof Hold at 44,37.5; clear ordinary centaurs carefully and use the Filled Etched Phial on the brazier at the lowest level, then loot the Cloven Hoof immediately" when level >= 26 and quest 1197 is active and quest 1197 is not complete
  label: sacredkill
  goto "Thousand Needles" 44 37.5 radius=20 optional
  goto "Thousand Needles" 42.0 31.5 radius=20 optional
  note: Inside the cave, pull the level 30 Galak Flame Guards separately before using the phial.
  use 5868
  complete 1197

step "KILL Gravelsnout Diggers for the Unrefined Ore Sample at Windbreak Canyon." when zone is "Thousand Needles" and quest 1153 is active and quest 1153 is not complete
  label: cp65_ore_hunt
  goto "Thousand Needles" 53.6 48.5 radius=35 optional
  complete 1153
  > Kill Gravelsnout Digger until you have 1 Unrefined Ore Sample.
  note: Diggers are level 28–29; pull individually. Surveyors also drop the sample.

step "ACCEPT [Test of Faith] from Dorn Plainstalker." when level >= 25 and quest 1149 is not completed and quest 1149 is not active
  label: book0029
  goto "Thousand Needles" 53.9 41.5 radius=20 optional
  accept 1149

step "SPEAK to Dorn to teleport to the test ledge; follow the stone path to the end of the wooden planks and step off there only and allow the quest teleport to return you safely" when quest 1149 is active
  label: book0044
  goto "Thousand Needles" 53.9 41.5 radius=20 optional
  complete 1149

step "TURN IN [Test of Faith] to Dorn Plainstalker." when quest 1149 is active and quest 1149 is complete
  label: book0046
  goto "Thousand Needles" 53.9 41.5 radius=20 optional
  turnin 1149

step "ACCEPT [Test of Endurance] from Dorn Plainstalker" when quest 1149 is completed and quest 1150 is not completed and quest 1150 is not active and level >= 25
  label: book0047
  goto "Thousand Needles" 53.9 41.5 radius=20 optional
  optional
  accept 1150

step "TURN IN [Pacify the Centaur] to Cliffwatcher Longhorn." when (quest 4841 is active) and quest 4841 is complete
  label: book0034
  goto "Thousand Needles" 45.7 50.7 radius=20 optional
  turnin 4841

step "ACCEPT [Grimtotem Spying] from Cliffwatcher Longhorn." when level >= 24 and quest 4841 is completed and quest 5064 is not completed and quest 5064 is not active
  label: book0035
  goto "Thousand Needles" 45.7 50.7 radius=20 optional
  accept 5064

step "TURN IN [Alien Egg] to Hagar Lightninghoof." when (quest 4821 is active) and quest 4821 is complete
  label: book0037
  goto "Thousand Needles" 44.6 50.3 radius=20 optional
  turnin 4821

step "ACCEPT [Serpent Wild] from Hagar Lightninghoof." when level >= 24 and quest 4821 is completed and quest 4865 is not completed and quest 4865 is not active
  label: book0038
  goto "Thousand Needles" 44.6 50.3 radius=20 optional
  accept 4865

step "TURN IN [The Sacred Flame] to Rau Cliffrunner" when (quest 1197 is active) and quest 1197 is complete
  label: sacredfinish
  goto "Thousand Needles" 46 51 radius=20 optional
  turnin 1197

step "ACCEPT [Pacify the Centaur] from Cliffwatcher Longhorn." when level >= 23 and quest 4841 is not completed and quest 4841 is not active
  label: cp62_pacify_after_rewards
  goto "Thousand Needles" 45.7 50.7 radius=20 optional
  accept 4841

step "ACCEPT [Alien Egg] from Hagar Lightninghoof." when level >= 24 and quest 4821 is not completed and quest 4821 is not active
  label: cp62_egg_after_rewards
  goto "Thousand Needles" 44.6 50.3 radius=20 optional
  accept 4821

step "LOOT 1 Alien Egg from Alien Egg around (54.3, 52.8) for [Alien Egg]." when quest 4821 is active and quest 4821 is not complete
  label: cp62_egg_late_obj
  goto "Thousand Needles" 54.3 52.8 radius=20 optional
  complete 4821
  > LOOT 1 Alien Egg from Alien Egg
  note: If absent, check nests at 52.3,55.2; 56.4,50.4; and 37.6,56.1 on the canyon floor.

step "Complete Pacify the Centaur" when quest 4841 is active and quest 4841 is not complete
  label: cp62_pacify_late_obj
  goto "Thousand Needles" 43.5 38.9 radius=20 optional when quest 4841 is active
  complete 4841 objective=1 when quest 4841 is active
  > Kill 12 Galak Scouts
  complete 4841 objective=2 when quest 4841 is active
  > Kill 10 Galak Wranglers
  complete 4841 objective=3 when quest 4841 is active
  > Kill 6 Galak Windchasers
  note: Avoid the elite storm elementals and pull ordinary centaurs from the camp edges.

step "TURN IN [Pacify the Centaur] to Cliffwatcher Longhorn." when (quest 4841 is active) and quest 4841 is complete
  label: cp62_pacify_late_turn
  goto "Thousand Needles" 45.7 50.7 radius=20 optional
  turnin 4841

step "TURN IN [Alien Egg] to Hagar Lightninghoof." when (quest 4821 is active) and quest 4821 is complete
  label: cp62_egg_late_turn
  goto "Thousand Needles" 44.6 50.3 radius=20 optional
  turnin 4821

step "ACCEPT [Grimtotem Spying] from Cliffwatcher Longhorn." when level >= 24 and quest 4841 is completed and quest 5064 is not completed and quest 5064 is not active
  label: cp62_spying_late_accept
  goto "Thousand Needles" 45.7 50.7 radius=20 optional
  accept 5064

step "ACCEPT [Serpent Wild] from Hagar Lightninghoof." when level >= 24 and quest 4821 is completed and quest 4865 is not completed and quest 4865 is not active
  label: cp62_serpent_late_accept
  goto "Thousand Needles" 44.6 50.3 radius=20 optional
  accept 4865

step "ACCEPT [Wind Rider] from Elu." when level >= 25 and quest 4767 is not completed and quest 4767 is not active
  label: cp62_wind_after_rewards
  goto "Thousand Needles" 44.9 48.9 radius=20 optional
  accept 4767

step "ACCEPT [Wanted - Arnak Grimtotem] from Wanted Poster - Arnak Grimtotem." when level >= 25 and quest 5147 is not completed and quest 5147 is not active
  label: cp62_arnak_after_rewards
  goto "Thousand Needles" 46 50.9 radius=20 optional
  accept 5147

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
  note: SKIP [Free at Last]: optional escort through hostile camps.

step "ESCORT Lakota Windsong down from the Grimtotem camp; wait for credit" when quest 4904 is active
  label: lakotaescort
  optional
  goto "Thousand Needles" 37.9 26.4 radius=20 optional
  complete 4904

step "KILL Galak Messenger on its patrol near Darkcloud Pinnacle and loot the Assassination Note." when level >= 24 and quest 4881 is not completed and quest 4881 is not active and item 12564 < 1
  label: assassin
  goto "Thousand Needles" 39.4 33.1 radius=40 optional
  collect 12564 count=1
  note: Intercept the level-26 messenger on the canyon floor; avoid climbing the mesas or pulling nearby packs.

step "USE the Assassination Note to ACCEPT [Assassination Plot]." when level >= 24 and quest 4881 is not completed and quest 4881 is not active and item 12564 >= 1
  label: cp66_assassin_use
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
  note: SKIP [Protect Kanati Greycloud] below level 31: three enemies spawn together.

step "ACCEPT [Protect Kanati Greycloud] from Kanati Greycloud" when quest 4881 is completed and quest 4966 is not completed and quest 4966 is not active and level >= 31
  label: kanati
  goto "Thousand Needles" 21.2 32.1 radius=20 optional
  accept 4966

step "DEFEND Kanati through the ambush until the objective completes" when quest 4966 is active
  label: kanatifight
  goto "Thousand Needles" 21.1 31.7 radius=20 optional
  complete 4966

step "TURN IN [Protect Kanati Greycloud] to Kanati Greycloud" when quest 4966 is active and quest 4966 is complete
  label: kanatiturn
  goto "Thousand Needles" 21.2 32.1 radius=20 optional
  turnin 4966

step "Wind Rider and nearby quests" when (quest 4767 is active and quest 4767 is not complete) or (level >= 26 and quest 1131 is active and quest 1131 is not complete)
  label: grouped_book0043
  goto "Thousand Needles" 12.1 36.8 radius=20 optional when quest 4767 is active
  complete 4767 when quest 4767 is active
  > LOOT 10 Highperch Wyvern Egg from Highperch Wyvern Egg
  goto "Thousand Needles" 15 33 radius=20 optional when level >= 26 and quest 1131 is active and quest 1131 is not complete
  complete 1131 when level >= 26 and quest 1131 is active and quest 1131 is not complete
  > KILL Steelsnap and loot 1 Steelsnap's Rib
  note: Steelsnap is level 30; pull him alone.
  note: SKIP [Homeward Bound]: optional escort through hostile camps.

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
  note: Carry Steelsnap’s Rib for the scheduled Thunder Bluff visit.

step "ACCEPT [Test of Faith] from Dorn Plainstalker." when level >= 25 and quest 1149 is not completed and quest 1149 is not active
  label: cp62_faith_late_accept
  goto "Thousand Needles" 53.9 41.5 radius=20 optional
  accept 1149

step "SPEAK to Dorn to teleport to the test ledge; follow the stone path to the end of the wooden planks and step off there only and allow the quest teleport to return you safely" when quest 1149 is active
  label: cp62_faith_late_obj
  goto "Thousand Needles" 53.9 41.5 radius=20 optional
  complete 1149

step "TURN IN [Test of Faith] to Dorn Plainstalker." when quest 1149 is active and quest 1149 is complete
  label: cp62_faith_late_turn
  goto "Thousand Needles" 53.9 41.5 radius=20 optional
  turnin 1149

step "Carry any unavailable Freewind quests to Chapter 12 for recovery rather than grinding."
  label: cp62_needles_deferred
  note: Pathfinder returns to Freewind when the lower-level quest circuit is eligible; the Shimmering Flats pickups also have Chapter 12 recovery.

step "GO TO East across the salt flats to the Mirage Raceway (78.0, 77.0)." when level >= 28
  label: book0058
  goto "Thousand Needles" 78 77 radius=20

step "ACCEPT [Salt Flat Venom] from Fizzle Brassbolts." when quest 1104 is not completed and quest 1104 is not active and level >= 28
  label: book0059
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  accept 1104

step "ACCEPT [Hardened Shells] from Wizzle Brassbolts." when quest 1105 is not completed and quest 1105 is not active and level >= 28
  label: book0060
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  accept 1105

step "ACCEPT [Rocket Car Parts] from Kravel Koalbeard." when quest 1110 is not completed and quest 1110 is not active and level >= 28
  label: book0061
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  accept 1110

step "ACCEPT [Hemet Nesingwary Jr.] from Kravel Koalbeard." when quest 5762 is not completed and quest 5762 is not active and level >= 28
  label: spf10_5762_accept
  goto "Thousand Needles" 77.79 77.27 radius=20 optional
  accept 5762

step "ACCEPT [A Bump in the Road] from Trackmaster Zherin." when level >= 28 and quest 1175 is not completed and quest 1175 is not active
  label: cp72_book0062_bump_accept
  goto "Thousand Needles" 81.6 78 radius=20 optional
  accept 1175

step "ACCEPT [Load Lightening] from Pozzik." when quest 1176 is not completed and quest 1176 is not active and level >= 29
  label: book0062
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  accept 1176

step "Salt Flat Venom and nearby quests" when (quest 1104 is active) or (quest 1105 is active) or (quest 1110 is active) or (quest 1176 is active)
  label: grouped_book0064
  goto "Thousand Needles" 74.7 56.4 radius=35 optional when quest 1104 is active
  complete 1104 when quest 1104 is active
  > KILL Scorpid Reaver until you have 6 Salty Scorpid Venom
  goto "Thousand Needles" 74.7 56.4 radius=35 optional when quest 1105 is active
  complete 1105 when quest 1105 is active
  > KILL Sparkleshell Tortoise until you have 9 Hardened Tortoise Shell
  goto "Thousand Needles" 74.7 56.4 radius=35 optional when quest 1110 is active
  complete 1110 when quest 1110 is active
  > LOOT 30 Rocket Car Parts from Rocket Car Rubble / Rocket Car Rubble / Rocket Car Rubble
  goto "Thousand Needles" 80.7 59.5 radius=20 optional when quest 1176 is active
  complete 1176 when quest 1176 is active
  > KILL Salt Flats Scavenger until you have 10 Hollow Vulture Bone

step "Hunt the lower-level Saltstone Basilisks and Crystalhides during the Raceway circuit." when quest 1175 is active and quest 1175 is not complete
  label: flats_basilisks
  goto "Thousand Needles" 77.6 64.9 radius=45 optional
  complete 1175 objective="Saltstone Basilisk"
  > Kill 10 Saltstone Basilisks
  goto "Thousand Needles" 81.9 66.2 radius=45 optional
  complete 1175 objective="Saltstone Crystalhide"
  > Kill 10 Saltstone Crystalhides
  note: At level 28 select level-30 basilisks and level-32 crystalhides, one at a time. Do not hunt gazers yet.

step "Finish the Saltstone Gazer objective when level 30 or higher." when level >= 30 and quest 1175 is active and quest 1175 is not complete
  label: cp72_flats_basilisks_gazers
  goto "Thousand Needles" 80.6 81.2 radius=45 optional
  complete 1175 objective="Saltstone Gazer"
  > Kill 6 Saltstone Gazers
  note: Select level-34 gazers at level 30; if below level 30, carry the unfinished quest for Chapter 19 rather than making a separate trip.

step "TURN IN [Salt Flat Venom] to Fizzle Brassbolts." when (quest 1104 is active) and quest 1104 is complete
  label: book0068
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  turnin 1104

step "TURN IN [Hardened Shells] to Wizzle Brassbolts." when (quest 1105 is active) and quest 1105 is complete
  label: book0070
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  turnin 1105

step "ACCEPT [Martek the Exiled] from Fizzle Brassbolts. [carry to Martek, Badlands]" when quest 1104 is completed and quest 1105 is completed and quest 1106 is not completed and quest 1106 is not active and level >= 26
  label: book0069
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  accept 1106

step "TURN IN [Rocket Car Parts] to Kravel Koalbeard." when (quest 1110 is active) and quest 1110 is complete
  label: book0071
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  turnin 1110

step "ACCEPT [Wharfmaster Dizzywig] from Kravel Koalbeard" when quest 1110 is completed and quest 1111 is not completed and quest 1111 is not active and level >= 30
  label: book0063
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  accept 1111

step "ACCEPT [Load Lightening] from Pozzik if the Raceway rewards just unlocked level 29." when level >= 29 and quest 1176 is not completed and quest 1176 is not active
  label: cp73_book0072_late_accept
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  accept 1176

step "Finish [Load Lightening] before leaving the Raceway." when level >= 29 and quest 1176 is active and quest 1176 is not complete
  label: cp73_book0072_late_hunt
  goto "Thousand Needles" 80.7 59.5 radius=35 optional
  complete 1176
  > Kill Salt Flats Scavengers until you have 10 Hollow Vulture Bone.
  note: Prefer the level-30 scavengers; use the quest counter, not a fixed kill count.

step "TURN IN [Load Lightening] to Pozzik." when (quest 1176 is active) and quest 1176 is complete
  label: book0072
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  turnin 1176

step "ACCEPT [Goblin Sponsorship] from Pozzik" when quest 1176 is completed and quest 1178 is not completed and quest 1178 is not active and level >= 29
  label: book0073
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  accept 1178

step "TURN IN [A Bump in the Road] to Trackmaster Zherin." when quest 1175 is active and quest 1175 is complete
  label: book0078
  goto "Thousand Needles" 81.6 78 radius=20 optional
  turnin 1175

step "ACCEPT [Salt Flat Venom] from Fizzle Brassbolts." when quest 1104 is not completed and quest 1104 is not active and level >= 28
  label: cp28_late_book0059
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  accept 1104

step "ACCEPT [Hardened Shells] from Wizzle Brassbolts." when quest 1105 is not completed and quest 1105 is not active and level >= 28
  label: cp28_late_book0060
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  accept 1105

step "ACCEPT [Rocket Car Parts] from Kravel Koalbeard." when quest 1110 is not completed and quest 1110 is not active and level >= 28
  label: cp28_late_book0061
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  accept 1110

step "ACCEPT [Hemet Nesingwary Jr.] from Kravel Koalbeard." when quest 5762 is not completed and quest 5762 is not active and level >= 28
  label: cp28_late_spf10_5762_accept
  goto "Thousand Needles" 77.79 77.27 radius=20 optional
  accept 5762

step "ACCEPT [Load Lightening] from Pozzik." when quest 1176 is not completed and quest 1176 is not active and level >= 29
  label: cp28_late_book0062
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  accept 1176

step "Finish the newly unlocked [Load Lightening] before leaving the Raceway." when level >= 29 and quest 1176 is active and quest 1176 is not complete
  label: cp73_h10_final_hunt
  goto "Thousand Needles" 80.7 59.5 radius=35 optional
  complete 1176
  > Kill Salt Flats Scavengers until you have 10 Hollow Vulture Bone.

step "TURN IN [Load Lightening] to Pozzik." when quest 1176 is active and quest 1176 is complete
  label: cp73_h10_final_reward
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  turnin 1176

step "ACCEPT [Martek the Exiled] from Fizzle Brassbolts. [carry to Martek, Badlands]" when quest 1104 is completed and quest 1105 is completed and quest 1106 is not completed and quest 1106 is not active and level >= 26
  label: cp28_late_book0069
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  accept 1106

step "ACCEPT [Wharfmaster Dizzywig] from Kravel Koalbeard" when quest 1110 is completed and quest 1111 is not completed and quest 1111 is not active and level >= 30
  label: cp28_late_book0063
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  accept 1111

step "ACCEPT [Goblin Sponsorship] from Pozzik" when quest 1176 is completed and quest 1178 is not completed and quest 1178 is not active and level >= 29
  label: cp28_late_book0073
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  accept 1178
  note: Newly accepted unfinished raceway quests are recovered in Chapter 12 before Ratchet. Do not grind to meet an acceptance level.

step "HEARTH to Freewind Post if ready; otherwise return west along the road"
  label: needleshearth
  goto "Thousand Needles" 46 51 radius=20
]])
