ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97970 "Camping 101: Mining"
  quest 97907 "Camping 101: Mining"
  quest 97935 "Camping 101: Mining"
  quest 97959 "Camping 101: Mining"

guide h-mining
title: Mining (1-300)
group: Scorpio Professions
games: forever
faction: horde
levels: 1-300
version: 2

step "Mining • Horde • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Melee attack power.

step "Choose Mining for Dummies if you want Mining." when race is skyborne and zone is "Zephras Isle" and quest 93552 is not completed and skill "Mining" < 1
  label: prof_bookmining
  goto "Zephras Isle" 43.4 24.0 radius=20 optional
  note: Use the reward from Harvesting Windstones in your Horde Skyborne starter. You can also train later.

step "Train Mining with Messana Crestwind in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Mining" < 1
  label: prof_skymining
  goto "Zephras Isle" 44.8 44.5 radius=20 optional
  note: Follow your Horde Skyborne guide to Raan Wildwind for The Great Outdoors.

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

step "ACCEPT [Camping 101: Mining] from Brakk." when zone is "Durotar" and race is not skyborne and quest 96604 is completed and level >= 4 and skill "Mining" >= 1 and quest 97907 is not active and quest 97907 is not completed
  label: prof_accept97907
  optional
  goto "Durotar" 52 47.3 radius=20 optional
  accept 97907
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Mining to 20 for Camping 101." when quest 97907 is active and quest 97907 is not complete
  label: prof_finish97907
  complete 97907
  note: Track Copper around rocky hills and smelt your ore.

step "TURN IN [Camping 101: Mining] to Krunn." when quest 97907 is active and quest 97907 is complete
  label: prof_turnin97907
  turnin 97907
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Mining] from Kaga Wildhoof." when zone is "Mulgore" and race is not skyborne and quest 96605 is completed and level >= 4 and skill "Mining" >= 1 and quest 97935 is not active and quest 97935 is not completed
  label: prof_accept97935
  optional
  goto "Mulgore" 46.1 67.4 radius=20 optional
  accept 97935
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Mining to 20 for Camping 101." when quest 97935 is active and quest 97935 is not complete
  label: prof_finish97935
  complete 97935
  note: Track Copper around rocky hills and smelt your ore.

step "TURN IN [Camping 101: Mining] to Brek Stonehoof." when quest 97935 is active and quest 97935 is complete
  label: prof_turnin97935
  turnin 97935
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Mining] from Eleanor Shackleton." when zone is "Tirisfal Glades" and race is not skyborne and quest 96607 is completed and level >= 4 and skill "Mining" >= 1 and quest 97959 is not active and quest 97959 is not completed
  label: prof_accept97959
  optional
  goto "Tirisfal Glades" 57.3 55.5 radius=20 optional
  accept 97959
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Mining to 20 for Camping 101." when quest 97959 is active and quest 97959 is not complete
  label: prof_finish97959
  complete 97959
  note: Track Copper around rocky hills and smelt your ore.

step "TURN IN [Camping 101: Mining] to Brom Killian." when quest 97959 is active and quest 97959 is complete
  label: prof_turnin97959
  turnin 97959
  note: Use the quest marker for the trainer.

step "Track Copper around rocky hills on Zephras Isle or your starter zone. Bring a pick." when skill "Mining" < 65
  label: prof_mining65
  note: Mining target 65. Move on once the skill target is met.

step "Train Journeyman Mining with Makaru." when skill "Mining" >= 65 and skill "Mining" < 76
  label: prof_miningJourneyman
  goto "Orgrimmar" 73.12 26.08 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Follow the ridges in the Barrens for Tin and Copper." when skill "Mining" < 125
  label: prof_mining125
  goto "The Barrens" 59.10 40.30 radius=20 optional
  note: Mining target 125. Move on once the skill target is met.

step "Train Expert Mining with Makaru." when skill "Mining" >= 125 and skill "Mining" < 151
  label: prof_miningExpert
  goto "Orgrimmar" 73.12 26.08 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Mine Iron along the cliffs in Arathi Highlands or Riverglades." when skill "Mining" < 175
  label: prof_mining175
  goto "Arathi Highlands" 78.66 36.13 radius=20 optional
  note: Mining target 175. Move on once the skill target is met.

step "Search the Hinterlands ridges for Mithril." when skill "Mining" < 200
  label: prof_mining200
  note: Mining target 200. Move on once the skill target is met.

step "Train Artisan Mining with Makaru." when skill "Mining" >= 200 and skill "Mining" < 226
  label: prof_miningArtisan
  goto "Orgrimmar" 73.12 26.08 radius=20 optional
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
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Horde leveling guide from the guide list.
]])
