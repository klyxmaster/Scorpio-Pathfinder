ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97970 "Camping 101: Mining"
  quest 96046 "Camping 101: Mining"
  quest 97923 "Camping 101: Mining"
  quest 97948 "Camping 101: Mining"

guide a-mining
title: Mining (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "Mining • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Melee attack power. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. A new rank must be trained before crossing its cap.

step "Choose Mining for Dummies if you want Mining." when race is skyborne and zone is "Zephras Isle" and quest 93552 is not completed and skill "Mining" < 1
  label: prof_bookmining
  goto "Zephras Isle" 43.4 24.0 radius=20 optional
  note: Use the reward from Harvesting Windstones in your Alliance Skyborne starter. You can also train later.

step "Train Mining with Messana Crestwind in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Mining" < 1
  label: prof_skymining
  goto "Zephras Isle" 44.8 44.5 radius=20 optional
  note: Follow your Alliance Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: Mining] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "Mining" >= 1 and quest 97970 is not active and quest 97970 is not completed
  label: prof_accept97970
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 97970
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 Mining for Camping 101." when quest 97970 is active and quest 97970 is not complete
  label: prof_finish97970
  complete 97970
  note: Track Copper around rocky hills and smelt your ore.

step "TURN IN [Camping 101: Mining] to Messana Crestwind in Shen'dar Village." when quest 97970 is active and quest 97970 is complete
  label: prof_turnin97970
  goto "Zephras Isle" 44.8 44.5 radius=20 optional
  turnin 97970

step "Learn Apprentice Mining from a local trainer." when skill "Mining" < 1 and zone is not "Zephras Isle"
  label: prof_learnmining
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Mining] from Eric Brighthammer." when zone is "Dun Morogh" and race is not skyborne and quest 96608 is completed and level >= 4 and skill "Mining" >= 1 and quest 96046 is not active and quest 96046 is not completed
  label: prof_accept96046
  optional
  goto "Dun Morogh" 46.7 53.9 radius=20 optional
  accept 96046
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Mining to 20 for Camping 101." when quest 96046 is active and quest 96046 is not complete
  label: prof_finish96046
  complete 96046
  note: Track Copper around rocky hills and smelt your ore.

step "TURN IN [Camping 101: Mining] to Yarr Hammerstone." when quest 96046 is active and quest 96046 is complete
  label: prof_turnin96046
  goto "Dun Morogh" 50.00 50.31 radius=20 optional
  turnin 96046
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Mining] from Sam Sarsaparilla." when zone is "Elwynn Forest" and race is not skyborne and quest 95998 is completed and level >= 4 and skill "Mining" >= 1 and quest 97923 is not active and quest 97923 is not completed
  label: prof_accept97923
  optional
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 97923
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Mining to 20 for Camping 101." when quest 97923 is active and quest 97923 is not complete
  label: prof_finish97923
  complete 97923
  note: Track Copper around rocky hills and smelt your ore.

step "TURN IN [Camping 101: Mining] to Gelman Stonehand." when quest 97923 is active and quest 97923 is complete
  label: prof_turnin97923
  goto "Stormwind City" 59.25 37.86 radius=20 optional
  turnin 97923
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Mining] from Lyreena Duskblade." when zone is "Teldrassil" and race is not skyborne and quest 96606 is completed and level >= 4 and skill "Mining" >= 1 and quest 97948 is not active and quest 97948 is not completed
  label: prof_accept97948
  optional
  goto "Teldrassil" 57.6 56.6 radius=20 optional
  accept 97948
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Mining to 20 for Camping 101." when quest 97948 is active and quest 97948 is not complete
  label: prof_finish97948
  complete 97948
  note: Track Copper around rocky hills and smelt your ore.

step "TURN IN [Camping 101: Mining] to Kurdram Stonehammer." when quest 97948 is active and quest 97948 is complete
  label: prof_turnin97948
  goto "Darkshore" 38.22 40.96 radius=20 optional
  turnin 97948
  note: Use the quest marker for the trainer.

step "Check a local Copper Vein spawn." when zone is "Elwynn Forest" and skill "Mining" >= 1 and skill "Mining" < 65
  label: prof_route_mining_starter1
  optional
  goto "Elwynn Forest" 38.13 71.09 radius=20 optional
  note: Local mapped sample, not a guaranteed live node. Use accessible paths and gather nearby.

step "Check a local Copper Vein spawn." when zone is "Dun Morogh" and skill "Mining" >= 1 and skill "Mining" < 65
  label: prof_route_mining_starter2
  optional
  goto "Dun Morogh" 44.26 53.92 radius=20 optional
  note: Local mapped sample, not a guaranteed live node. Use accessible paths and gather nearby.

step "Check a local Copper Vein spawn." when zone is "Zephras Isle" and skill "Mining" >= 1 and skill "Mining" < 65
  label: prof_route_mining_starter4
  optional
  goto "Zephras Isle" 42.09 43.46 radius=20 optional
  note: Local mapped sample, not a guaranteed live node. Use accessible paths and gather nearby.

step "Track Copper around rocky hills on Zephras Isle or your starter zone. Bring a pick." when skill "Mining" < 65
  label: prof_mining65
  note: Mining target 65. Move on once the skill target is met. Activate Find Minerals. Circle rocky edges and mine Copper; smelt ore at a forge to supplement gathering. In Teldrassil, use the first verified Copper areas after leaving for Darkshore or another Alliance mining zone.

step "Train Journeyman Mining with Gelman Stonehand." when skill "Mining" >= 65 and skill "Mining" < 76
  label: prof_miningJourneyman
  goto "Stormwind City" 59.29 37.83 radius=20 optional
  note: Minimum skill 50. Check character-level eligibility at the trainer; confirm the new cap is 150 before advancing.

step "Check nearby Tin Vein spawn." when skill "Mining" < 125
  label: prof_route_mining125_1
  optional
  goto "Wetlands" 34.14 15.16 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Check nearby Tin Vein spawn." when skill "Mining" < 125
  label: prof_route_mining125_2
  optional
  goto "Wetlands" 39.30 18.54 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Follow the ridges in Wetlands for Tin and Copper." when skill "Mining" < 125
  label: prof_mining125
  goto "Wetlands" 36.37 16.28 radius=20 optional
  note: Mining target 125. Move on once the skill target is met. Tin becomes available at 65. Follow ridges and mine Copper, Tin and eligible Silver; smelt where useful. Sample Tin Vein spawn in this zone; check terrain and respawn, not a complete farming circuit.

step "Train Expert Mining with Geofram Bouldertoe." when skill "Mining" >= 125 and skill "Mining" < 151
  label: prof_miningExpert
  goto "Ironforge" 50.00 26.29 radius=20 optional
  note: Minimum skill 125. Check character-level eligibility at the trainer; confirm the new cap is 225 before advancing.

step "Mine Iron along the cliffs in Arathi Highlands or Riverglades." when skill "Mining" < 175
  label: prof_mining175
  goto "Arathi Highlands" 77.51 43.60 radius=20 optional
  note: Mining target 175. Move on once the skill target is met. Iron requires 125; Gold becomes available at 155. Avoid steep cliffs and elite camps. Sample Iron Deposit spawn in this zone; check terrain and respawn, not a complete farming circuit.

step "Search the Hinterlands ridges for Mithril." when skill "Mining" < 200
  label: prof_mining200
  goto "The Hinterlands" 42.53 41.55 radius=20 optional
  note: Mining target 200. Move on once the skill target is met. Mithril requires 175. Stay on accessible ridge routes and check your character level. Sample Mithril Deposit spawn in this zone; check terrain and respawn, not a complete farming circuit.

step "Train Artisan Mining with Geofram Bouldertoe." when skill "Mining" >= 200 and skill "Mining" < 226
  label: prof_miningArtisan
  goto "Ironforge" 50.00 26.29 radius=20 optional
  note: Minimum skill 200. Check character-level eligibility at the trainer; confirm the new cap is 300 before advancing.

step "Check nearby Mithril Deposit spawn." when skill "Mining" < 245
  label: prof_route_mining245_1
  optional
  goto "Tanaris" 41.34 54.37 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Check nearby Mithril Deposit spawn." when skill "Mining" < 245
  label: prof_route_mining245_2
  optional
  goto "Tanaris" 41.68 57.05 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Mine Mithril along the outer hills of Tanaris." when skill "Mining" < 245
  label: prof_mining245
  goto "Tanaris" 45.45 55.09 radius=20 optional
  note: Mining target 245. Move on once the skill target is met. Mine Mithril and any eligible Truesilver; trace the outer hills. Sample Mithril Deposit spawn in this zone; check terrain and respawn, not a complete farming circuit.

step "Follow the rim of Un’Goro Crater for small Thorium veins." when skill "Mining" < 275
  label: prof_mining275
  goto "Un'Goro Crater" 73.54 70.37 radius=20 optional
  note: Mining target 275. Move on once the skill target is met. Small Thorium veins become available at 245; keep gathering Mithril where small veins are scarce. Sample Small Thorium Vein spawn in this zone; check terrain and respawn, not a complete farming circuit.

step "Mine Thorium on the Winterspring slopes. Avoid elite passes." when skill "Mining" < 300
  label: prof_mining300
  goto "Winterspring" 54.81 52.90 radius=20 optional
  note: Mining target 300. Move on once the skill target is met. Rich Thorium becomes available at 275. Prioritize accessible veins and avoid elite caves. Sample Rich Thorium Vein spawn in this zone; check terrain and respawn, not a complete farming circuit.

step "Mining is at 300." when skill "Mining" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Alliance leveling guide from the guide list.
]])
