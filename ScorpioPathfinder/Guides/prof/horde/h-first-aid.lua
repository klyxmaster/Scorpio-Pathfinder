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
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Stamina. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. A new rank must be trained before crossing its cap. Keep intermediate crafting components for later recipes. If starting mid-route, make or buy missing components and required tools or rods.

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
  goto "Durotar" 54.17 41.92 radius=20 optional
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
  goto "Mulgore" 46.09 63.96 radius=20 optional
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
  goto "Tirisfal Glades" 61.81 52.81 radius=20 optional
  turnin 97955
  note: Use the quest marker for the trainer.

step "Make Linen Bandages or Minor Healing Potions." when skill "First Aid" < 40
  label: prof_first-aid40
  note: Per craft: 1 Linen Cloth. Planning crafts: 50 for this band (estimate). Craft in small batches; stop at 40. Linen Bandage route. Minor Healing Potion alternate: 1 Empty Vial + 1 Mild Spices + 1 Peacebloom.

step "Make Heavy Linen Bandages." when skill "First Aid" < 75
  label: prof_first-aid75
  note: Per craft: 2 Linen Cloth. Planning crafts: 49 for this band (estimate). Craft in small batches; stop at 75.

step "Train Journeyman First Aid with Arnok." when skill "First Aid" >= 50 and skill "First Aid" < 76
  label: prof_first-aidJourneyman
  goto "Orgrimmar" 34.18 84.58 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained. Minimum skill 50; verify the new skill cap is 150 before manually advancing. Check the next rank with the trainer or book before continuing; stop if the rank is not available.

step "Continue Heavy Linen Bandages." when skill "First Aid" < 80
  label: prof_first-aid80
  note: Per craft: 2 Linen Cloth. Planning crafts: 16 for this band (estimate). Craft in small batches; stop at 80.

step "Make Wool Bandages." when skill "First Aid" < 115
  label: prof_first-aid115
  note: Per craft: 1 Wool Cloth. Planning crafts: 55 for this band (estimate). Craft in small batches; stop at 115.

step "Make Heavy Wool Bandages or switch to Healing Potions at 125." when skill "First Aid" < 150
  label: prof_first-aid150
  note: Per craft: 2 Wool Cloth. Planning crafts: 54 for this band (estimate). Craft in small batches; stop at 150. Alternative at 125: Healing Potion, about 31 crafts, each 1 Bruiseweed + 1 Hot Spices + 1 Leaded Vial.

step "Buy and read Expert First Aid - Under Wraps from Balai Lok'Wein." when skill "First Aid" >= 125 and skill "First Aid" < 225
  label: prof_first-aidExpert
  goto "Dustwallow Marsh" 36.49 30.36 radius=20 optional
  note: Also buy the Heavy Silk and Mageweave Bandage manuals while here. Minimum skill 125; verify the new skill cap is 225 before manually advancing. Check the next rank with the trainer or book before continuing; stop if the rank is not available. If Expert is already trained, buy only the two missing bandage manuals before leaving; no need to reread the rank book.

step "Make Silk Bandages." when skill "First Aid" < 180
  label: prof_first-aid180
  note: Per craft: 1 Silk Cloth. Planning crafts: 47 for this band (estimate). Craft in small batches; stop at 180.

step "Read the Heavy Silk manual and make Heavy Silk Bandages." when skill "First Aid" < 210
  label: prof_first-aid210
  note: Per craft: 2 Silk Cloth. Planning crafts: 47 for this band (estimate). Craft in small batches; stop at 210. Read the manual at its required skill before using more Silk Cloth.

step "Read the Mageweave manual and make Mageweave Bandages." when skill "First Aid" < 225
  label: prof_first-aid225
  note: Per craft: 1 Mageweave Cloth. Planning crafts: 19 for this band (estimate). Craft in small batches; stop at 225. Read the manual and stock Mageweave Cloth.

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
  note: Bring enough Mageweave Cloth and Runecloth for the remaining skills. Use Triage Bandages. Treat critically injured first, badly injured next, then injured. Select your next patient during the cast.

step "TURN IN [Triage] to Doctor Gregory Victor." when quest 6622 is active and quest 6622 is complete
  label: prof_turnin6622
  goto "Arathi Highlands" 73.41 36.89 radius=20 optional
  turnin 6622

step "Stay with the doctor and make Mageweave Bandages." when skill "First Aid" < 240
  label: prof_first-aid240
  note: Per craft: 1 Mageweave Cloth. Planning crafts: 29 for this band (estimate). Craft in small batches; stop at 240. Stay near the Artisan doctor until you have reached the next training threshold.

step "Learn Heavy Mageweave Bandage from the doctor and craft it." when skill "First Aid" < 260
  label: prof_first-aid260
  note: Per craft: 2 Mageweave Cloth. Planning crafts: 30 for this band (estimate). Craft in small batches; stop at 260. Learn Heavy Mageweave Bandage from the doctor at 240.

step "Train Runecloth Bandage with the doctor. At 275 you can use the Major Healing Potion manual instead." when skill "First Aid" < 290
  label: prof_first-aid290
  goto "Arathi Highlands" 73.39 36.89 radius=20 optional
  note: Per craft: 1 Runecloth. Planning crafts: 47 for this band (estimate). Craft in small batches; stop at 290. Learn Runecloth Bandage at 260; return to the doctor for Heavy Runecloth at 290. Optional Major Healing Potion per craft: 1 Crystal Vial + 3 Soothing Spices + 1 Golden Sansam. Manual from wandering Pexmit; do not depend on his availability.

step "Train Heavy Runecloth Bandage with the doctor and craft it." when skill "First Aid" < 300
  label: prof_first-aid300
  goto "Arathi Highlands" 73.39 36.89 radius=20 optional
  note: Per craft: 2 Runecloth. Planning crafts: 12 for this band (estimate). Craft in small batches; stop at 300. Learn Heavy Runecloth Bandage at 290 and craft in small batches.

step "First Aid is at 300." when skill "First Aid" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Horde leveling guide from the guide list.
]])
