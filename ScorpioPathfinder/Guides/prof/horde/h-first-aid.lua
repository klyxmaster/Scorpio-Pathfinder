ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97965 "Camping 101: First Aid"
  quest 97903 "Camping 101: First Aid"
  quest 97931 "Camping 101: First Aid"
  quest 97955 "Camping 101: First Aid"
  quest 6622 "Triage"

guide h-first-aid
title: First Aid (1-300)
group: Scorpio Professions
games: forever
faction: horde
levels: 1-300
version: 2

step "First Aid • Horde • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Stamina.

step "Train First Aid with Naleeia Tattermend in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "First Aid" < 1
  label: prof_skyfirst-aid
  goto "Zephras Isle" 43.1 46.3 radius=20 optional
  note: Follow your Horde Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: First Aid] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "First Aid" >= 1 and quest 97965 is not active and quest 97965 is not completed
  label: prof_accept97965
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 97965
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 First Aid for Camping 101." when quest 97965 is active and quest 97965 is not complete
  label: prof_finish97965
  complete 97965
  note: Make Linen Bandages.

step "TURN IN [Camping 101: First Aid] to Naleeia Tattermend in Shen'dar Village." when quest 97965 is active and quest 97965 is complete
  label: prof_turnin97965
  goto "Zephras Isle" 43.1 46.3 radius=20 optional
  turnin 97965

step "Learn Apprentice First Aid from a local trainer." when skill "First Aid" < 1 and zone is not "Zephras Isle"
  label: prof_learnfirst-aid
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: First Aid] from Brakk." when zone is "Durotar" and race is not skyborne and quest 96604 is completed and level >= 4 and skill "First Aid" >= 1 and quest 97903 is not active and quest 97903 is not completed
  label: prof_accept97903
  optional
  goto "Durotar" 52 47.3 radius=20 optional
  accept 97903
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise First Aid to 20 for Camping 101." when quest 97903 is active and quest 97903 is not complete
  label: prof_finish97903
  complete 97903
  note: Make Linen Bandages.

step "TURN IN [Camping 101: First Aid] to Rawrk." when quest 97903 is active and quest 97903 is complete
  label: prof_turnin97903
  turnin 97903
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: First Aid] from Kaga Wildhoof." when zone is "Mulgore" and race is not skyborne and quest 96605 is completed and level >= 4 and skill "First Aid" >= 1 and quest 97931 is not active and quest 97931 is not completed
  label: prof_accept97931
  optional
  goto "Mulgore" 46.1 67.4 radius=20 optional
  accept 97931
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise First Aid to 20 for Camping 101." when quest 97931 is active and quest 97931 is not complete
  label: prof_finish97931
  complete 97931
  note: Make Linen Bandages.

step "TURN IN [Camping 101: First Aid] to Vira Younghoof." when quest 97931 is active and quest 97931 is complete
  label: prof_turnin97931
  turnin 97931
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: First Aid] from Eleanor Shackleton." when zone is "Tirisfal Glades" and race is not skyborne and quest 96607 is completed and level >= 4 and skill "First Aid" >= 1 and quest 97955 is not active and quest 97955 is not completed
  label: prof_accept97955
  optional
  goto "Tirisfal Glades" 57.3 55.5 radius=20 optional
  accept 97955
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise First Aid to 20 for Camping 101." when quest 97955 is active and quest 97955 is not complete
  label: prof_finish97955
  complete 97955
  note: Make Linen Bandages.

step "TURN IN [Camping 101: First Aid] to Nurse Neela." when quest 97955 is active and quest 97955 is complete
  label: prof_turnin97955
  turnin 97955
  note: Use the quest marker for the trainer.

step "Make Linen Bandages or Minor Healing Potions." when skill "First Aid" < 40
  label: prof_first-aid40
  note: First Aid target 40.

step "Make Heavy Linen Bandages." when skill "First Aid" < 75
  label: prof_first-aid75
  note: First Aid target 75.

step "Train Journeyman First Aid with Arnok." when skill "First Aid" >= 50 and skill "First Aid" < 76
  label: prof_first-aidJourneyman
  goto "Orgrimmar" 34.18 84.58 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Continue Heavy Linen Bandages." when skill "First Aid" < 80
  label: prof_first-aid80
  note: First Aid target 80.

step "Make Wool Bandages." when skill "First Aid" < 115
  label: prof_first-aid115
  note: First Aid target 115.

step "Make Heavy Wool Bandages or switch to Healing Potions at 125." when skill "First Aid" < 150
  label: prof_first-aid150
  note: First Aid target 150.

step "Buy and read Expert First Aid - Under Wraps from Balai Lok'Wein." when skill "First Aid" >= 125 and skill "First Aid" < 151
  label: prof_first-aidExpert
  goto "Dustwallow Marsh" 36.49 30.36 radius=20 optional
  note: Also buy the Heavy Silk and Mageweave Bandage manuals while here.

step "Make Silk Bandages." when skill "First Aid" < 180
  label: prof_first-aid180
  note: First Aid target 180.

step "Read the Heavy Silk manual and make Heavy Silk Bandages." when skill "First Aid" < 210
  label: prof_first-aid210
  note: First Aid target 210.

step "Read the Mageweave manual and make Mageweave Bandages." when skill "First Aid" < 225
  label: prof_first-aid225
  note: First Aid target 225.

step "Reach level 35 before the Artisan quest." when skill "First Aid" >= 225 and skill "First Aid" < 226 and level < 35
  label: prof_levelfirst-aid

step "ACCEPT [Triage] from Doctor Gregory Victor." when skill "First Aid" >= 225 and skill "First Aid" < 226 and level >= 35 and quest 6622 is not active and quest 6622 is not completed
  label: prof_accept6622
  goto "Arathi Highlands" 73.41 36.89 radius=20 optional
  accept 6622

step "Save 15 patients before six die." when quest 6622 is active and quest 6622 is not complete
  label: prof_finish6622
  goto "Arathi Highlands" 73.41 36.89 radius=20 optional
  complete 6622
  note: Use Triage Bandages. Treat critically injured first, badly injured next, then injured. Select your next patient during the cast.

step "TURN IN [Triage] to Doctor Gregory Victor." when quest 6622 is active and quest 6622 is complete
  label: prof_turnin6622
  goto "Arathi Highlands" 73.41 36.89 radius=20 optional
  turnin 6622

step "Stay with the doctor and make Mageweave Bandages." when skill "First Aid" < 240
  label: prof_first-aid240
  note: First Aid target 240.

step "Learn Heavy Mageweave Bandage from the doctor and craft it." when skill "First Aid" < 260
  label: prof_first-aid260
  note: First Aid target 260.

step "Train Runecloth Bandage with the doctor. At 275 you can use the Major Healing Potion manual instead." when skill "First Aid" < 290
  label: prof_first-aid290
  note: First Aid target 290.

step "Train Heavy Runecloth Bandage with the doctor and craft it." when skill "First Aid" < 300
  label: prof_first-aid300
  note: First Aid target 300.

step "Check First Aid in your skill list."
  label: prof_end
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Horde leveling guide from the guide list.
]])
