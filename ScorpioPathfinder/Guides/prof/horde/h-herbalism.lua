ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97968 "Camping 101: Herbalism"
  quest 97905 "Camping 101: Herbalism"
  quest 97933 "Camping 101: Herbalism"
  quest 97957 "Camping 101: Herbalism"

guide h-herbalism
title: Herbalism (1-300)
group: Scorpio Professions
games: forever
faction: horde
levels: 1-300
version: 2

step "Herbalism • Horde • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Intellect. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. A new rank must be trained before crossing its cap.

step "Choose Wild Harvest if you want Herbalism." when race is skyborne and zone is "Zephras Isle" and quest 93552 is not completed and skill "Herbalism" < 1
  label: prof_bookherbalism
  goto "Zephras Isle" 43.4 24.0 radius=20 optional
  note: Use the reward from Harvesting Windstones in your Horde Skyborne starter. You can also train later.

step "Train Herbalism with Halassa Fernbreeze in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Herbalism" < 1
  label: prof_skyherbalism
  goto "Zephras Isle" 43 43.5 radius=20 optional
  note: Follow your Horde Skyborne guide to Raan Wildwind for The Great Outdoors. Island alternative for Herbalism • Syriel Nightrain in Valanaar.

step "ACCEPT [Camping 101: Herbalism] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "Herbalism" >= 1 and quest 97968 is not active and quest 97968 is not completed
  label: prof_accept97968
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 97968
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 Herbalism for Camping 101." when quest 97968 is active and quest 97968 is not complete
  label: prof_finish97968
  complete 97968
  note: Track Peacebloom and Silverleaf on the grassy slopes.

step "TURN IN [Camping 101: Herbalism] to Halassa Fernbreeze in Shen'dar Village if marked." when quest 97968 is active and quest 97968 is complete
  label: prof_turnin97968
  goto "Zephras Isle" 43 43.5 radius=20 optional
  turnin 97968
  note: The quest text also names Syriel Nightrain in Valanaar. Check the marker.

step "Learn Apprentice Herbalism from a local trainer." when skill "Herbalism" < 1 and zone is not "Zephras Isle"
  label: prof_learnherbalism
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Herbalism] from Brakk." when zone is "Durotar" and race is not skyborne and quest 96604 is completed and level >= 4 and skill "Herbalism" >= 1 and quest 97905 is not active and quest 97905 is not completed
  label: prof_accept97905
  optional
  goto "Durotar" 52 47.3 radius=20 optional
  accept 97905
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Herbalism to 20 for Camping 101." when quest 97905 is active and quest 97905 is not complete
  label: prof_finish97905
  complete 97905
  note: Track Peacebloom and Silverleaf on the grassy slopes.

step "TURN IN [Camping 101: Herbalism] to Jandi." when quest 97905 is active and quest 97905 is complete
  label: prof_turnin97905
  goto "Orgrimmar" 55.62 39.44 radius=20 optional
  turnin 97905
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Herbalism] from Kaga Wildhoof." when zone is "Mulgore" and race is not skyborne and quest 96605 is completed and level >= 4 and skill "Herbalism" >= 1 and quest 97933 is not active and quest 97933 is not completed
  label: prof_accept97933
  optional
  goto "Mulgore" 46.1 67.4 radius=20 optional
  accept 97933
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Herbalism to 20 for Camping 101." when quest 97933 is active and quest 97933 is not complete
  label: prof_finish97933
  complete 97933
  note: Track Peacebloom and Silverleaf on the grassy slopes.

step "TURN IN [Camping 101: Herbalism] to Komin Winterhoof." when quest 97933 is active and quest 97933 is complete
  label: prof_turnin97933
  goto "Thunder Bluff" 49.95 40.40 radius=20 optional
  turnin 97933
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Herbalism] from Eleanor Shackleton." when zone is "Tirisfal Glades" and race is not skyborne and quest 96607 is completed and level >= 4 and skill "Herbalism" >= 1 and quest 97957 is not active and quest 97957 is not completed
  label: prof_accept97957
  optional
  goto "Tirisfal Glades" 57.3 55.5 radius=20 optional
  accept 97957
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Herbalism to 20 for Camping 101." when quest 97957 is active and quest 97957 is not complete
  label: prof_finish97957
  complete 97957
  note: Track Peacebloom and Silverleaf on the grassy slopes.

step "TURN IN [Camping 101: Herbalism] to Faruza." when quest 97957 is active and quest 97957 is complete
  label: prof_turnin97957
  goto "Tirisfal Glades" 59.78 52.11 radius=20 optional
  turnin 97957
  note: Use the quest marker for the trainer.

step "Check a local Peacebloom spawn." when zone is "Durotar" and skill "Herbalism" >= 1 and skill "Herbalism" < 70
  label: prof_route_herbalism_starter1
  optional
  goto "Durotar" 51.52 48.02 radius=20 optional
  note: Local mapped sample, not a guaranteed live node. Use accessible paths and gather nearby.

step "Check a local Peacebloom spawn." when zone is "Mulgore" and skill "Herbalism" >= 1 and skill "Herbalism" < 70
  label: prof_route_herbalism_starter2
  optional
  goto "Mulgore" 41.18 61.26 radius=20 optional
  note: Local mapped sample, not a guaranteed live node. Use accessible paths and gather nearby.

step "Check a local Peacebloom spawn." when zone is "Tirisfal Glades" and skill "Herbalism" >= 1 and skill "Herbalism" < 70
  label: prof_route_herbalism_starter3
  optional
  goto "Tirisfal Glades" 64.87 50.70 radius=20 optional
  note: Local mapped sample, not a guaranteed live node. Use accessible paths and gather nearby.

step "Check a local Peacebloom spawn." when zone is "Zephras Isle" and skill "Herbalism" >= 1 and skill "Herbalism" < 70
  label: prof_route_herbalism_starter4
  optional
  goto "Zephras Isle" 42.36 43.65 radius=20 optional
  note: Local mapped sample, not a guaranteed live node. Use accessible paths and gather nearby.

step "Track Peacebloom and Silverleaf near starter roads or on Zephras Isle." when skill "Herbalism" < 70
  label: prof_herbalism70
  note: Herbalism target 70. Move on once the skill target is met. Activate Find Herbs; gather Peacebloom, Silverleaf and eligible Earthroot near roads and trees.

step "Train Journeyman Herbalism with Jandi." when skill "Herbalism" >= 70 and skill "Herbalism" < 76
  label: prof_herbalismJourneyman
  goto "Orgrimmar" 55.62 39.46 radius=20 optional
  note: Minimum skill 50. Check character-level eligibility at the trainer; confirm the new cap is 150 before advancing.

step "Check nearby Briarthorn spawn." when skill "Herbalism" < 115
  label: prof_route_herbalism115_1
  optional
  goto "Silverpine Forest" 48.13 40.54 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Check nearby Briarthorn spawn." when skill "Herbalism" < 115
  label: prof_route_herbalism115_2
  optional
  goto "Silverpine Forest" 53.37 41.58 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Gather Briarthorn and Mageroyal in Silverpine Forest." when skill "Herbalism" < 115
  label: prof_herbalism115
  goto "Silverpine Forest" 50.88 39.41 radius=20 optional
  note: Herbalism target 115. Move on once the skill target is met. Add Mageroyal at 50 and Briarthorn at 70. Pick only herbs within your skill. Sample Briarthorn spawn in this zone; check terrain and respawn, not a complete farming circuit.

step "Check nearby Bruiseweed spawn." when skill "Herbalism" < 125
  label: prof_route_herbalism125_1
  optional
  goto "Hillsbrad Foothills" 44.22 49.09 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Follow the Hillsbrad hills for Bruiseweed." when skill "Herbalism" < 125
  label: prof_herbalism125
  goto "Hillsbrad Foothills" 44.39 46.38 radius=20 optional
  note: Herbalism target 125. Move on once the skill target is met. Bruiseweed requires 100; continue Briarthorn where plentiful. Sample Bruiseweed spawn in this zone; check terrain and respawn, not a complete farming circuit.

step "Train Expert Herbalism with Jandi." when skill "Herbalism" >= 125 and skill "Herbalism" < 151
  label: prof_herbalismExpert
  goto "Orgrimmar" 55.62 39.46 radius=20 optional
  note: Minimum skill 125. Check character-level eligibility at the trainer; confirm the new cap is 225 before advancing.

step "Check Hillsbrad for Kingsblood and rivers for Liferoot." when skill "Herbalism" < 170
  label: prof_herbalism170
  goto "Hillsbrad Foothills" 37.35 32.72 radius=20 optional
  note: Herbalism target 170. Move on once the skill target is met. Kingsblood at 125, Liferoot at 150. Circle hills and the riverbanks. Sample Kingsblood spawn in this zone; check terrain and respawn, not a complete farming circuit.

step "Check nearby Goldthorn spawn." when skill "Herbalism" < 210
  label: prof_route_herbalism210_1
  optional
  goto "Arathi Highlands" 41.30 40.62 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Check nearby Goldthorn spawn." when skill "Herbalism" < 210
  label: prof_route_herbalism210_2
  optional
  goto "Arathi Highlands" 40.80 44.07 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Gather Goldthorn on Arathi rises and Fadeleaf among trees." when skill "Herbalism" < 210
  label: prof_herbalism210
  goto "Arathi Highlands" 43.14 42.09 radius=20 optional
  note: Herbalism target 210. Move on once the skill target is met. Collect eligible Fadeleaf and Goldthorn; add Khadgar's Whisker at 185; reach 210 before traveling to Tanaris. Sample Goldthorn spawn in this zone; check terrain and respawn, not a complete farming circuit.

step "Train Artisan Herbalism with Jandi." when skill "Herbalism" >= 200 and skill "Herbalism" < 226
  label: prof_herbalismArtisan
  goto "Orgrimmar" 55.62 39.46 radius=20 optional
  note: Minimum skill 200. Check character-level eligibility at the trainer; confirm the new cap is 300 before advancing.

step "Check nearby Purple Lotus spawn." when skill "Herbalism" < 230
  label: prof_route_herbalism230_1
  optional
  goto "Tanaris" 52.64 45.90 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Check nearby Purple Lotus spawn." when skill "Herbalism" < 230
  label: prof_route_herbalism230_2
  optional
  goto "Tanaris" 52.56 45.20 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Sweep Tanaris ruins for Purple Lotus and open sand for Firebloom." when skill "Herbalism" < 230
  label: prof_herbalism230
  goto "Tanaris" 53.74 47.45 radius=20 optional
  note: Herbalism target 230. Move on once the skill target is met. Purple Lotus and Firebloom are available once skill permits; circle ruins and open sand without entering dangerous camps. Sample Purple Lotus spawn in this zone; check terrain and respawn, not a complete farming circuit.

step "Check nearby Sungrass spawn." when skill "Herbalism" < 270
  label: prof_route_herbalism270_1
  optional
  goto "The Hinterlands" 37.60 51.30 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Gather Sungrass in the Hinterlands. Skip cave detours." when skill "Herbalism" < 270
  label: prof_herbalism270
  goto "The Hinterlands" 40.87 49.92 radius=20 optional
  note: Herbalism target 270. Move on once the skill target is met. Sungrass begins at 230. Add other eligible herbs on the Hinterlands circuit; skip unsafe caves. Sample Sungrass spawn in this zone; check terrain and respawn, not a complete farming circuit.

step "Follow the Felwood road for Gromsblood, Dreamfoil and Plaguebloom." when skill "Herbalism" < 300
  label: prof_herbalism300
  goto "Felwood" 40.30 43.05 radius=20 optional
  note: Herbalism target 300. Move on once the skill target is met. Gather lower-tier herbs while leveling into the higher ones; Dreamfoil at 270, Plaguebloom at 285. Avoid dangerous camps. Sample Dreamfoil spawn in this zone; check terrain and respawn, not a complete farming circuit.

step "Herbalism is at 300." when skill "Herbalism" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Horde leveling guide from the guide list.
]])
