ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97971 "Camping 101: Skinning"
  quest 96056 "Camping 101: Skinning"
  quest 97924 "Camping 101: Skinning"
  quest 97949 "Camping 101: Skinning"

guide a-skinning
title: Skinning (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "Skinning • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Critical strike.

step "Choose Pelt Collecting for Beginners if you want Skinning." when race is skyborne and zone is "Zephras Isle" and quest 93552 is not completed and skill "Skinning" < 1
  label: prof_bookskinning
  goto "Zephras Isle" 43.4 24.0 radius=20 optional
  note: Use the reward from Harvesting Windstones in your Alliance Skyborne starter. You can also train later.

step "Train Skinning with Mendalass Tattermend in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Skinning" < 1
  label: prof_skyskinning
  goto "Zephras Isle" 43.2 43.4 radius=20 optional
  note: Follow your Alliance Skyborne guide to Raan Wildwind for The Great Outdoors.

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

step "ACCEPT [Camping 101: Skinning] from Eric Brighthammer." when zone is "Dun Morogh" and race is not skyborne and quest 96608 is completed and level >= 4 and skill "Skinning" >= 1 and quest 96056 is not active and quest 96056 is not completed
  label: prof_accept96056
  optional
  goto "Dun Morogh" 46.7 53.9 radius=20 optional
  accept 96056
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Skinning to 20 for Camping 101." when quest 96056 is active and quest 96056 is not complete
  label: prof_finish96056
  complete 96056
  note: Loot and skin low-level beasts.

step "TURN IN [Camping 101: Skinning] to Balthus Stoneflayer." when quest 96056 is active and quest 96056 is complete
  label: prof_turnin96056
  turnin 96056
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Skinning] from Sam Sarsaparilla." when zone is "Elwynn Forest" and race is not skyborne and quest 95998 is completed and level >= 4 and skill "Skinning" >= 1 and quest 97924 is not active and quest 97924 is not completed
  label: prof_accept97924
  optional
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 97924
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Skinning to 20 for Camping 101." when quest 97924 is active and quest 97924 is not complete
  label: prof_finish97924
  complete 97924
  note: Loot and skin low-level beasts.

step "TURN IN [Camping 101: Skinning] to Helene Peltskinner." when quest 97924 is active and quest 97924 is complete
  label: prof_turnin97924
  turnin 97924
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Skinning] from Lyreena Duskblade." when zone is "Teldrassil" and race is not skyborne and quest 96606 is completed and level >= 4 and skill "Skinning" >= 1 and quest 97949 is not active and quest 97949 is not completed
  label: prof_accept97949
  optional
  goto "Teldrassil" 57.6 56.6 radius=20 optional
  accept 97949
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Skinning to 20 for Camping 101." when quest 97949 is active and quest 97949 is not complete
  label: prof_finish97949
  complete 97949
  note: Loot and skin low-level beasts.

step "TURN IN [Camping 101: Skinning] to Radnaal Maneweaver." when quest 97949 is active and quest 97949 is complete
  label: prof_turnin97949
  turnin 97949
  note: Use the quest marker for the trainer.

step "Carry a skinning knife. Loot and skin starter beasts around your first village." when skill "Skinning" < 75
  label: prof_skinning75
  note: Skinning target 75. Move on once the skill target is met.

step "Train Journeyman Skinning with Balthus Stoneflayer." when skill "Skinning" >= 75 and skill "Skinning" < 76
  label: prof_skinningJourneyman
  goto "Ironforge" 39.86 32.51 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Skin bears and boars in Loch Modan." when skill "Skinning" < 130
  label: prof_skinning130
  note: Skinning target 130. Move on once the skill target is met.

step "Train Expert Skinning with Balthus Stoneflayer." when skill "Skinning" >= 130 and skill "Skinning" < 151
  label: prof_skinningExpert
  goto "Ironforge" 39.86 32.51 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Skin Wetlands crocolisks." when skill "Skinning" < 150
  label: prof_skinning150
  note: Skinning target 150. Move on once the skill target is met.

step "Start outside Hillsbrad’s Foothill Caverns. Skin yetis and nearby beasts." when skill "Skinning" < 200
  label: prof_skinning200
  note: Skinning target 200. Move on once the skill target is met.

step "Train Artisan Skinning with Balthus Stoneflayer." when skill "Skinning" >= 200 and skill "Skinning" < 226
  label: prof_skinningArtisan
  goto "Ironforge" 39.86 32.51 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Continue on eligible yetis and beasts. Leave crowded caves." when skill "Skinning" < 225
  label: prof_skinning225
  note: Skinning target 225. Move on once the skill target is met.

step "Skin lower-level yetis and hippogryphs around Feral Scar Vale in Feralas." when skill "Skinning" < 250
  label: prof_skinning250
  note: Skinning target 250. Move on once the skill target is met.

step "Skin Un’Goro raptors. Move to higher-level beasts as your skill rises." when skill "Skinning" < 300
  label: prof_skinning300
  note: Skinning target 300. Move on once the skill target is met.

step "Check Skinning in your skill list."
  label: prof_end
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Alliance leveling guide from the guide list.
]])
