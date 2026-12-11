ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97968 "Camping 101: Herbalism"
  quest 96055 "Camping 101: Herbalism"
  quest 97921 "Camping 101: Herbalism"
  quest 97944 "Camping 101: Herbalism"

guide a-herbalism
title: Herbalism (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "Herbalism • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Intellect.

step "Choose Wild Harvest if you want Herbalism." when race is skyborne and zone is "Zephras Isle" and quest 93552 is not completed and skill "Herbalism" < 1
  label: prof_bookherbalism
  goto "Zephras Isle" 43.4 24.0 radius=20 optional
  note: Use the reward from Harvesting Windstones in your Alliance Skyborne starter. You can also train later.

step "Train Herbalism with Halassa Fernbreeze in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Herbalism" < 1
  label: prof_skyherbalism
  goto "Zephras Isle" 43 43.5 radius=20 optional
  note: Follow your Alliance Skyborne guide to Raan Wildwind for The Great Outdoors. Island alternative for Herbalism • Syriel Nightrain in Valanaar.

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

step "ACCEPT [Camping 101: Herbalism] from Eric Brighthammer." when zone is "Dun Morogh" and race is not skyborne and quest 96608 is completed and level >= 4 and skill "Herbalism" >= 1 and quest 96055 is not active and quest 96055 is not completed
  label: prof_accept96055
  optional
  goto "Dun Morogh" 46.7 53.9 radius=20 optional
  accept 96055
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Herbalism to 20 for Camping 101." when quest 96055 is active and quest 96055 is not complete
  label: prof_finish96055
  complete 96055
  note: Track Peacebloom and Silverleaf on the grassy slopes.

step "TURN IN [Camping 101: Herbalism] to Reyna Stonebranch." when quest 96055 is active and quest 96055 is complete
  label: prof_turnin96055
  turnin 96055
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Herbalism] from Sam Sarsaparilla." when zone is "Elwynn Forest" and race is not skyborne and quest 95998 is completed and level >= 4 and skill "Herbalism" >= 1 and quest 97921 is not active and quest 97921 is not completed
  label: prof_accept97921
  optional
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 97921
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Herbalism to 20 for Camping 101." when quest 97921 is active and quest 97921 is not complete
  label: prof_finish97921
  complete 97921
  note: Track Peacebloom and Silverleaf on the grassy slopes.

step "TURN IN [Camping 101: Herbalism] to Herbalist Pomeroy." when quest 97921 is active and quest 97921 is complete
  label: prof_turnin97921
  turnin 97921
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Herbalism] from Lyreena Duskblade." when zone is "Teldrassil" and race is not skyborne and quest 96606 is completed and level >= 4 and skill "Herbalism" >= 1 and quest 97944 is not active and quest 97944 is not completed
  label: prof_accept97944
  optional
  goto "Teldrassil" 57.6 56.6 radius=20 optional
  accept 97944
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Herbalism to 20 for Camping 101." when quest 97944 is active and quest 97944 is not complete
  label: prof_finish97944
  complete 97944
  note: Track Peacebloom and Silverleaf on the grassy slopes.

step "TURN IN [Camping 101: Herbalism] to Malorne Bladeleaf." when quest 97944 is active and quest 97944 is complete
  label: prof_turnin97944
  turnin 97944
  note: Use the quest marker for the trainer.

step "Track Peacebloom and Silverleaf near starter roads or on Zephras Isle." when skill "Herbalism" < 70
  label: prof_herbalism70
  note: Herbalism target 70. Move on once the skill target is met.

step "Train Journeyman Herbalism with Tannysa." when skill "Herbalism" >= 70 and skill "Herbalism" < 76
  label: prof_herbalismJourneyman
  goto "Stormwind City" 54.29 84.10 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Gather Briarthorn and Mageroyal in Loch Modan." when skill "Herbalism" < 115
  label: prof_herbalism115
  goto "Loch Modan" 40.49 37.53 radius=20 optional
  note: Herbalism target 115. Move on once the skill target is met.

step "Follow the Hillsbrad hills for Bruiseweed." when skill "Herbalism" < 125
  label: prof_herbalism125
  note: Herbalism target 125. Move on once the skill target is met.

step "Train Expert Herbalism with Tannysa." when skill "Herbalism" >= 125 and skill "Herbalism" < 151
  label: prof_herbalismExpert
  goto "Stormwind City" 54.29 84.10 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Check Hillsbrad for Kingsblood and rivers for Liferoot." when skill "Herbalism" < 170
  label: prof_herbalism170
  note: Herbalism target 170. Move on once the skill target is met.

step "Gather Goldthorn on Arathi rises and Fadeleaf among trees." when skill "Herbalism" < 200
  label: prof_herbalism200
  note: Herbalism target 200. Move on once the skill target is met.

step "Train Artisan Herbalism with Tannysa." when skill "Herbalism" >= 200 and skill "Herbalism" < 226
  label: prof_herbalismArtisan
  goto "Stormwind City" 54.29 84.10 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Sweep Tanaris ruins for Purple Lotus and open sand for Firebloom." when skill "Herbalism" < 230
  label: prof_herbalism230
  note: Herbalism target 230. Move on once the skill target is met.

step "Gather Sungrass in the Hinterlands. Skip cave detours." when skill "Herbalism" < 270
  label: prof_herbalism270
  note: Herbalism target 270. Move on once the skill target is met.

step "Follow the Felwood road for Gromsblood, Dreamfoil and Plaguebloom." when skill "Herbalism" < 300
  label: prof_herbalism300
  note: Herbalism target 300. Move on once the skill target is met.

step "Check Herbalism in your skill list."
  label: prof_end
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Alliance leveling guide from the guide list.
]])
