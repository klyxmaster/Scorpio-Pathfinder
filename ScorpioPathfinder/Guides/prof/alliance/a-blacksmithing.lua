ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97964 "Camping 101: Blacksmithing"
  quest 96044 "Camping 101: Blacksmithing"
  quest 97916 "Camping 101: Blacksmithing"
  quest 97939 "Camping 101: Blacksmithing"

guide a-blacksmithing
title: Blacksmithing (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "Blacksmithing • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Strength.

step "Train Blacksmithing with Aedi Thriceforged in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Blacksmithing" < 1
  label: prof_skyblacksmithing
  goto "Zephras Isle" 44.8 44.4 radius=20 optional
  note: Follow your Alliance Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: Blacksmithing] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "Blacksmithing" >= 1 and quest 97964 is not active and quest 97964 is not completed
  label: prof_accept97964
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 97964
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 Blacksmithing for Camping 101." when quest 97964 is active and quest 97964 is not complete
  label: prof_finish97964
  complete 97964
  note: Make Rough Sharpening Stones at an anvil.

step "TURN IN [Camping 101: Blacksmithing] to Aedi Thriceforged in Shen'dar Village." when quest 97964 is active and quest 97964 is complete
  label: prof_turnin97964
  goto "Zephras Isle" 44.8 44.4 radius=20 optional
  turnin 97964

step "Learn Apprentice Blacksmithing from a local trainer." when skill "Blacksmithing" < 1 and zone is not "Zephras Isle"
  label: prof_learnblacksmithing
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Blacksmithing] from Eric Brighthammer." when zone is "Dun Morogh" and race is not skyborne and quest 96608 is completed and level >= 4 and skill "Blacksmithing" >= 1 and quest 96044 is not active and quest 96044 is not completed
  label: prof_accept96044
  optional
  goto "Dun Morogh" 46.7 53.9 radius=20 optional
  accept 96044
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Blacksmithing to 20 for Camping 101." when quest 96044 is active and quest 96044 is not complete
  label: prof_finish96044
  complete 96044
  note: Make Rough Sharpening Stones at an anvil.

step "TURN IN [Camping 101: Blacksmithing] to Tognus Flintfire or Groum Stonebeard." when quest 96044 is active and quest 96044 is complete
  label: prof_turnin96044
  turnin 96044
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Blacksmithing] from Sam Sarsaparilla." when zone is "Elwynn Forest" and race is not skyborne and quest 95998 is completed and level >= 4 and skill "Blacksmithing" >= 1 and quest 97916 is not active and quest 97916 is not completed
  label: prof_accept97916
  optional
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 97916
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Blacksmithing to 20 for Camping 101." when quest 97916 is active and quest 97916 is not complete
  label: prof_finish97916
  complete 97916
  note: Make Rough Sharpening Stones at an anvil.

step "TURN IN [Camping 101: Blacksmithing] to Smith Argus." when quest 97916 is active and quest 97916 is complete
  label: prof_turnin97916
  turnin 97916
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Blacksmithing] from Lyreena Duskblade." when zone is "Teldrassil" and race is not skyborne and quest 96606 is completed and level >= 4 and skill "Blacksmithing" >= 1 and quest 97939 is not active and quest 97939 is not completed
  label: prof_accept97939
  optional
  goto "Teldrassil" 57.6 56.6 radius=20 optional
  accept 97939
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Blacksmithing to 20 for Camping 101." when quest 97939 is active and quest 97939 is not complete
  label: prof_finish97939
  complete 97939
  note: Make Rough Sharpening Stones at an anvil.

step "TURN IN [Camping 101: Blacksmithing] to Elisa Steelhand." when quest 97939 is active and quest 97939 is complete
  label: prof_turnin97939
  turnin 97939
  note: Use the quest marker for the trainer.

step "Make Rough Sharpening Stone." when skill "Blacksmithing" < 25
  label: prof_blacksmithing25
  note: Blacksmithing target 25. Craft in small batches and stop at the target.

step "Make Rough Grinding Stone. Keep grinding stones for gear." when skill "Blacksmithing" < 75
  label: prof_blacksmithing75
  note: Blacksmithing target 75. Craft in small batches and stop at the target.

step "Train Journeyman Blacksmithing with Rotgath Stonebeard in Ironforge." when skill "Blacksmithing" >= 75 and skill "Blacksmithing" < 76
  label: prof_blacksmithingJourneyman
  note: Plan for character level 10. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Coarse Grinding Stone." when skill "Blacksmithing" < 84
  label: prof_blacksmithing84
  note: Blacksmithing target 84. Craft in small batches and stop at the target.

step "Make Rough Bronze Leggings." when skill "Blacksmithing" < 95
  label: prof_blacksmithing95
  note: Blacksmithing target 95. Craft in small batches and stop at the target.

step "Make Patterned Bronze Bracers." when skill "Blacksmithing" < 100
  label: prof_blacksmithing100
  note: Blacksmithing target 100. Craft in small batches and stop at the target.

step "Make Heavy Grinding Stone." when skill "Blacksmithing" < 115
  label: prof_blacksmithing115
  note: Blacksmithing target 115. Craft in small batches and stop at the target.

step "Make Patterned Bronze Bracers." when skill "Blacksmithing" < 126
  label: prof_blacksmithing126
  note: Blacksmithing target 126. Craft in small batches and stop at the target.

step "Make Silvered Bronze Boots." when skill "Blacksmithing" < 136
  label: prof_blacksmithing136
  note: Blacksmithing target 136. Craft in small batches and stop at the target.

step "Make Silvered Bronze Gauntlets." when skill "Blacksmithing" < 140
  label: prof_blacksmithing140
  note: Blacksmithing target 140. Craft in small batches and stop at the target.

step "Train Expert Blacksmithing with Bengus Deepforge." when skill "Blacksmithing" >= 140 and skill "Blacksmithing" < 151
  label: prof_blacksmithingExpert
  goto "Ironforge" 52.55 41.46 radius=20 optional
  note: Plan for character level 20. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Green Iron Bracers." when skill "Blacksmithing" < 175
  label: prof_blacksmithing175
  note: Blacksmithing target 175. Craft in small batches and stop at the target.

step "Make Solid Grinding Stone." when skill "Blacksmithing" < 180
  label: prof_blacksmithing180
  note: Blacksmithing target 180. Craft in small batches and stop at the target.

step "Make Solid Sharpening Stone." when skill "Blacksmithing" < 185
  label: prof_blacksmithing185
  note: Blacksmithing target 185. Craft in small batches and stop at the target.

step "Make Golden Scale Bracers." when skill "Blacksmithing" < 195
  label: prof_blacksmithing195
  note: Blacksmithing target 195. Craft in small batches and stop at the target.

step "Make Mithril Plate Pants." when skill "Blacksmithing" < 210
  label: prof_blacksmithing210
  note: Blacksmithing target 210. Craft in small batches and stop at the target.

step "Train Artisan Blacksmithing with Brikk Keencraft." when skill "Blacksmithing" >= 210 and skill "Blacksmithing" < 226
  label: prof_blacksmithingArtisan
  goto "Stranglethorn Vale" 28.99 75.55 radius=20 optional
  note: Plan for character level 35. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Heavy Mithril Axe." when skill "Blacksmithing" < 215
  label: prof_blacksmithing215
  note: Blacksmithing target 215. Craft in small batches and stop at the target.

step "Make Mithril Coif." when skill "Blacksmithing" < 225
  label: prof_blacksmithing225
  note: Blacksmithing target 225. Craft in small batches and stop at the target.

step "Make Dense Sharpening Stone." when skill "Blacksmithing" < 235
  label: prof_blacksmithing235
  note: Blacksmithing target 235. Craft in small batches and stop at the target.

step "Make Big Black Mace." when skill "Blacksmithing" < 240
  label: prof_blacksmithing240
  note: Blacksmithing target 240. Craft in small batches and stop at the target.

step "Make Imperial Plate Belt. Check Derotain Mudsipper in Gadgetzan for Imperial Plate plans and bring extra thorium." when skill "Blacksmithing" < 245
  label: prof_blacksmithing245
  note: Blacksmithing target 245. Craft in small batches and stop at the target.

step "Make Imperial Plate Bracers." when skill "Blacksmithing" < 270
  label: prof_blacksmithing270
  note: Blacksmithing target 270. Craft in small batches and stop at the target.

step "Make Imperial Plate Boots." when skill "Blacksmithing" < 290
  label: prof_blacksmithing290
  note: Blacksmithing target 290. Craft in small batches and stop at the target.

step "Make Imperial Plate Leggings." when skill "Blacksmithing" < 300
  label: prof_blacksmithing300
  note: Blacksmithing target 300. Craft in small batches and stop at the target.

step "Check Blacksmithing in your skill list."
  label: prof_end
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Alliance leveling guide from the guide list.
]])
