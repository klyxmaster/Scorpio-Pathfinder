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
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Melee attack power.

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
  turnin 97948
  note: Use the quest marker for the trainer.

step "Track Copper around rocky hills on Zephras Isle or your starter zone. Bring a pick." when skill "Mining" < 65
  label: prof_mining65
  note: Mining target 65. Move on once the skill target is met.

step "Train Journeyman Mining with Gelman Stonehand." when skill "Mining" >= 65 and skill "Mining" < 76
  label: prof_miningJourneyman
  goto "Stormwind City" 59.29 37.83 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Follow the ridges in Wetlands for Tin and Copper." when skill "Mining" < 125
  label: prof_mining125
  goto "Wetlands" 34.74 16.82 radius=20 optional
  note: Mining target 125. Move on once the skill target is met.

step "Train Expert Mining with Geofram Bouldertoe." when skill "Mining" >= 125 and skill "Mining" < 151
  label: prof_miningExpert
  goto "Ironforge" 50.00 26.29 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Mine Iron along the cliffs in Arathi Highlands or Riverglades." when skill "Mining" < 175
  label: prof_mining175
  goto "Arathi Highlands" 76.64 42.59 radius=20 optional
  note: Mining target 175. Move on once the skill target is met.

step "Search the Hinterlands ridges for Mithril." when skill "Mining" < 200
  label: prof_mining200
  note: Mining target 200. Move on once the skill target is met.

step "Train Artisan Mining with Geofram Bouldertoe." when skill "Mining" >= 200 and skill "Mining" < 226
  label: prof_miningArtisan
  goto "Ironforge" 50.00 26.29 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Mine Mithril along the outer hills of Tanaris." when skill "Mining" < 245
  label: prof_mining245
  note: Mining target 245. Move on once the skill target is met.

step "Follow the rim of Un’Goro Crater for small Thorium veins." when skill "Mining" < 275
  label: prof_mining275
  goto "Un'Goro Crater" 66.46 78.95 radius=20 optional
  note: Mining target 275. Move on once the skill target is met.

step "Mine Thorium on the Winterspring slopes. Avoid elite passes." when skill "Mining" < 300
  label: prof_mining300
  note: Mining target 300. Move on once the skill target is met.

step "Check Mining in your skill list."
  label: prof_end
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Alliance leveling guide from the guide list.
]])
