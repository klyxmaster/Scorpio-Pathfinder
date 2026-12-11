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
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Intellect.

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
  turnin 97957
  note: Use the quest marker for the trainer.

step "Track Peacebloom and Silverleaf near starter roads or on Zephras Isle." when skill "Herbalism" < 70
  label: prof_herbalism70
  note: Herbalism target 70. Move on once the skill target is met.

step "Train Journeyman Herbalism with Jandi." when skill "Herbalism" >= 70 and skill "Herbalism" < 76
  label: prof_herbalismJourneyman
  goto "Orgrimmar" 55.62 39.46 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Gather Briarthorn and Mageroyal in Silverpine Forest." when skill "Herbalism" < 115
  label: prof_herbalism115
  note: Herbalism target 115. Move on once the skill target is met.

step "Follow the Hillsbrad hills for Bruiseweed." when skill "Herbalism" < 125
  label: prof_herbalism125
  note: Herbalism target 125. Move on once the skill target is met.

step "Train Expert Herbalism with Jandi." when skill "Herbalism" >= 125 and skill "Herbalism" < 151
  label: prof_herbalismExpert
  goto "Orgrimmar" 55.62 39.46 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Check Hillsbrad for Kingsblood and rivers for Liferoot." when skill "Herbalism" < 170
  label: prof_herbalism170
  note: Herbalism target 170. Move on once the skill target is met.

step "Gather Goldthorn on Arathi rises and Fadeleaf among trees." when skill "Herbalism" < 200
  label: prof_herbalism200
  note: Herbalism target 200. Move on once the skill target is met.

step "Train Artisan Herbalism with Jandi." when skill "Herbalism" >= 200 and skill "Herbalism" < 226
  label: prof_herbalismArtisan
  goto "Orgrimmar" 55.62 39.46 radius=20 optional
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
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Horde leveling guide from the guide list.
]])
