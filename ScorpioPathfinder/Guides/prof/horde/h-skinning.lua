ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97971 "Camping 101: Skinning"
  quest 97908 "Camping 101: Skinning"
  quest 97936 "Camping 101: Skinning"
  quest 97960 "Camping 101: Skinning"

guide h-skinning
title: Skinning (1-300)
group: Scorpio Professions
games: forever
faction: horde
levels: 1-300
version: 2

step "Skinning • Horde • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Critical strike. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. A new rank must be trained before crossing its cap. Skinning skill needed: levels 1-10 need 1; levels 11-20 need 10 times (mob level minus 10); level 21+ needs 5 times mob level.

step "Choose Pelt Collecting for Beginners if you want Skinning." when race is skyborne and zone is "Zephras Isle" and quest 93552 is not completed and skill "Skinning" < 1
  label: prof_bookskinning
  goto "Zephras Isle" 43.4 24.0 radius=20 optional
  note: Use the reward from Harvesting Windstones in your Horde Skyborne starter. You can also train later.

step "Train Skinning with Mendalass Tattermend in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Skinning" < 1
  label: prof_skyskinning
  goto "Zephras Isle" 43.2 43.4 radius=20 optional
  note: Follow your Horde Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: Skinning] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "Skinning" >= 1 and quest 97971 is not active and quest 97971 is not completed
  label: prof_accept97971
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 97971
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 Skinning for Camping 101." when quest 97971 is active and quest 97971 is not complete
  label: prof_finish97971
  complete 97971
  note: Loot and skin low-level beasts.

step "TURN IN [Camping 101: Skinning] to Mendalass Tattermend in Shen'dar Village." when quest 97971 is active and quest 97971 is complete
  label: prof_turnin97971
  goto "Zephras Isle" 43.2 43.4 radius=20 optional
  turnin 97971

step "Learn Apprentice Skinning from a local trainer." when skill "Skinning" < 1 and zone is not "Zephras Isle"
  label: prof_learnskinning
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Skinning] from Brakk." when zone is "Durotar" and race is not skyborne and quest 96604 is completed and level >= 4 and skill "Skinning" >= 1 and quest 97908 is not active and quest 97908 is not completed
  label: prof_accept97908
  optional
  goto "Durotar" 52 47.3 radius=20 optional
  accept 97908
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Skinning to 20 for Camping 101." when quest 97908 is active and quest 97908 is not complete
  label: prof_finish97908
  complete 97908
  note: Loot and skin low-level beasts.

step "TURN IN [Camping 101: Skinning] to Thuwd." when quest 97908 is active and quest 97908 is complete
  label: prof_turnin97908
  goto "Orgrimmar" 63.35 45.39 radius=20 optional
  turnin 97908
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Skinning] from Kaga Wildhoof." when zone is "Mulgore" and race is not skyborne and quest 96605 is completed and level >= 4 and skill "Skinning" >= 1 and quest 97936 is not active and quest 97936 is not completed
  label: prof_accept97936
  optional
  goto "Mulgore" 46.1 67.4 radius=20 optional
  accept 97936
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Skinning to 20 for Camping 101." when quest 97936 is active and quest 97936 is not complete
  label: prof_finish97936
  complete 97936
  note: Loot and skin low-level beasts.

step "TURN IN [Camping 101: Skinning] to Yonn Deepcut." when quest 97936 is active and quest 97936 is complete
  label: prof_turnin97936
  goto "Mulgore" 44.98 61.40 radius=20 optional
  turnin 97936
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Skinning] from Eleanor Shackleton." when zone is "Tirisfal Glades" and race is not skyborne and quest 96607 is completed and level >= 4 and skill "Skinning" >= 1 and quest 97960 is not active and quest 97960 is not completed
  label: prof_accept97960
  optional
  goto "Tirisfal Glades" 57.3 55.5 radius=20 optional
  accept 97960
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Skinning to 20 for Camping 101." when quest 97960 is active and quest 97960 is not complete
  label: prof_finish97960
  complete 97960
  note: Loot and skin low-level beasts.

step "TURN IN [Camping 101: Skinning] to Rand Rhobart." when quest 97960 is active and quest 97960 is complete
  label: prof_turnin97960
  goto "Tirisfal Glades" 65.58 60.02 radius=20 optional
  turnin 97960
  note: Use the quest marker for the trainer.

step "Carry a skinning knife. Loot and skin starter beasts around your first village." when skill "Skinning" < 75
  label: prof_skinning75
  note: Skinning target 75. Move on once the skill target is met. Carry a skinning knife. Loot every beast before skinning; move to higher-level beasts only as skill permits.

step "Train Journeyman Skinning with Thuwd." when skill "Skinning" >= 75 and skill "Skinning" < 76
  label: prof_skinningJourneyman
  goto "Orgrimmar" 63.36 45.41 radius=20 optional
  note: Minimum skill 50. Check character-level eligibility at the trainer; confirm the new cap is 150 before advancing.

step "Check nearby Sunscale Scytheclaw spawn." when skill "Skinning" < 130
  label: prof_route_skinning130_1
  optional
  goto "The Barrens" 57.07 52.87 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Check nearby Sunscale Scytheclaw spawn." when skill "Skinning" < 130
  label: prof_route_skinning130_2
  optional
  goto "The Barrens" 57.06 53.00 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Skin raptors and other eligible beasts west of Northwatch Hold." when skill "Skinning" < 130
  label: prof_skinning130
  goto "The Barrens" 58.05 53.89 radius=20 optional
  note: Skinning target 130. Skin level 16-17 Sunscale Scytheclaws, Zhevra Chargers and Ornery Plainstriders; add level 18 at 80. Example Sunscale Scytheclaw spawn; approach safely and check level before skinning.

step "Train Expert Skinning with Dranh." when skill "Skinning" >= 130 and skill "Skinning" < 151
  label: prof_skinningExpert
  goto "The Barrens" 45.07 59.09 radius=20 optional
  note: Minimum skill 125. Check character-level eligibility at the trainer; confirm the new cap is 225 before advancing.

step "Check nearby Sunscale Scytheclaw spawn." when skill "Skinning" < 150
  label: prof_route_skinning150_1
  optional
  goto "The Barrens" 57.08 51.88 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Check nearby Sunscale Scytheclaw spawn." when skill "Skinning" < 150
  label: prof_route_skinning150_2
  optional
  goto "The Barrens" 57.14 52.01 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Skin raptors and other eligible beasts west of Northwatch Hold." when skill "Skinning" < 150
  label: prof_skinning150
  goto "The Barrens" 58.32 50.04 radius=20 optional
  note: Skinning target 150. Stay with level 16-18 raptors west of Northwatch Hold to 150; use eligible beasts and expect slower skill-ups near 150. Example Sunscale Scytheclaw spawn; approach safely and check level before skinning.

step "Check nearby Vicious Gray Bear spawn." when skill "Skinning" < 200
  label: prof_route_skinning200_1
  optional
  goto "Hillsbrad Foothills" 45.37 40.34 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Check nearby Vicious Gray Bear spawn." when skill "Skinning" < 200
  label: prof_route_skinning200_2
  optional
  goto "Hillsbrad Foothills" 44.58 38.58 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Start outside Hillsbrad’s Foothill Caverns. Skin yetis and nearby beasts." when skill "Skinning" < 200
  label: prof_skinning200
  goto "Hillsbrad Foothills" 46.53 38.77 radius=20 optional
  note: Skinning target 200. Move on once the skill target is met. Start with Vicious Gray Bears and Starving Mountain Lions. Move to level-appropriate Cave Yetis once eligible (level 32 needs 160). Example Vicious Gray Bear spawn; approach safely and check the level before skinning.

step "Train Artisan Skinning with Kulleg Stonehorn." when skill "Skinning" >= 200 and skill "Skinning" < 226
  label: prof_skinningArtisan
  goto "Feralas" 74.47 43.04 radius=20 optional
  note: Minimum skill 200. Check character-level eligibility at the trainer; confirm the new cap is 300 before advancing.

step "Check nearby Cave Yeti spawn." when skill "Skinning" < 225
  label: prof_route_skinning225_1
  optional
  goto "Hillsbrad Foothills" 43.58 29.81 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Check nearby Cave Yeti spawn." when skill "Skinning" < 225
  label: prof_route_skinning225_2
  optional
  goto "Hillsbrad Foothills" 45.33 31.19 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Continue on eligible yetis and beasts. Leave crowded caves." when skill "Skinning" < 225
  label: prof_skinning225
  goto "Hillsbrad Foothills" 43.94 31.02 radius=20 optional
  note: Skinning target 225. Move on once the skill target is met. Continue eligible cave or outdoor beasts; train Artisan before reaching 225. Example Cave Yeti spawn; approach safely and check the level before skinning.

step "Check nearby Feral Scar Yeti spawn." when skill "Skinning" < 250
  label: prof_route_skinning250_1
  optional
  goto "Feralas" 55.48 55.71 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Check nearby Feral Scar Yeti spawn." when skill "Skinning" < 250
  label: prof_route_skinning250_2
  optional
  goto "Feralas" 55.51 57.23 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Skin lower-level yetis and hippogryphs around Feral Scar Vale in Feralas." when skill "Skinning" < 250
  label: prof_skinning250
  goto "Feralas" 55.51 56.43 radius=20 optional
  note: Skinning target 250. Move on once the skill target is met. Choose ordinary Feral Scar Yetis or Frayfeather Hippogryphs. At skill 225, avoid level 46+ beasts until 230. Example Feral Scar Yeti spawn; approach safely and check the level before skinning.

step "Check nearby Ravasaur Runner spawn." when skill "Skinning" < 300
  label: prof_route_skinning300_1
  optional
  goto "Un'Goro Crater" 65.11 71.09 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Check nearby Ravasaur Runner spawn." when skill "Skinning" < 300
  label: prof_route_skinning300_2
  optional
  goto "Un'Goro Crater" 62.56 72.32 radius=20 optional
  note: Database sample only; skip if not present or unsafe. Use accessible paths.

step "Skin Un’Goro raptors. Move to higher-level beasts as your skill rises." when skill "Skinning" < 300
  label: prof_skinning300
  goto "Un'Goro Crater" 64.05 72.11 radius=20 optional
  note: Skinning target 300. Move on once the skill target is met. Start with Ravasaurs and Ravasaur Runners in eastern Un'Goro. Add higher-level Venomhide Ravasaurs from 255; avoid elite dinosaurs. Example Ravasaur Runner spawn; approach safely and check the level before skinning.

step "Skinning is at 300." when skill "Skinning" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Horde leveling guide from the guide list.
]])
