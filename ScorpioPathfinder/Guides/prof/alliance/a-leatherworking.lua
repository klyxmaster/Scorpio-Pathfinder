ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97969 "Camping 101: Leatherworking"
  quest 96031 "Camping 101: Leatherworking"
  quest 97922 "Camping 101: Leatherworking"
  quest 97946 "Camping 101: Leatherworking"

guide a-leatherworking
title: Leatherworking (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "Leatherworking • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Rested XP.

step "Train Leatherworking with Indari Sunseam in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Leatherworking" < 1
  label: prof_skyleatherworking
  goto "Zephras Isle" 44.6 44.6 radius=20 optional
  note: Follow your Alliance Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: Leatherworking] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "Leatherworking" >= 1 and quest 97969 is not active and quest 97969 is not completed
  label: prof_accept97969
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 97969
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 Leatherworking for Camping 101." when quest 97969 is active and quest 97969 is not complete
  label: prof_finish97969
  complete 97969
  note: Convert scraps into Light Leather or make Light Armor Kits.

step "TURN IN [Camping 101: Leatherworking] to Indari Sunseam in Shen'dar Village." when quest 97969 is active and quest 97969 is complete
  label: prof_turnin97969
  goto "Zephras Isle" 44.6 44.6 radius=20 optional
  turnin 97969

step "Learn Apprentice Leatherworking from a local trainer." when skill "Leatherworking" < 1 and zone is not "Zephras Isle"
  label: prof_learnleatherworking
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Leatherworking] from Eric Brighthammer." when zone is "Dun Morogh" and race is not skyborne and quest 96608 is completed and level >= 4 and skill "Leatherworking" >= 1 and quest 96031 is not active and quest 96031 is not completed
  label: prof_accept96031
  optional
  goto "Dun Morogh" 46.7 53.9 radius=20 optional
  accept 96031
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Leatherworking to 20 for Camping 101." when quest 96031 is active and quest 96031 is not complete
  label: prof_finish96031
  complete 96031
  note: Convert scraps into Light Leather or make Light Armor Kits.

step "TURN IN [Camping 101: Leatherworking] to Gretta Finespindle." when quest 96031 is active and quest 96031 is complete
  label: prof_turnin96031
  turnin 96031
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Leatherworking] from Sam Sarsaparilla." when zone is "Elwynn Forest" and race is not skyborne and quest 95998 is completed and level >= 4 and skill "Leatherworking" >= 1 and quest 97922 is not active and quest 97922 is not completed
  label: prof_accept97922
  optional
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 97922
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Leatherworking to 20 for Camping 101." when quest 97922 is active and quest 97922 is not complete
  label: prof_finish97922
  complete 97922
  note: Convert scraps into Light Leather or make Light Armor Kits.

step "TURN IN [Camping 101: Leatherworking] to Adele Fielder." when quest 97922 is active and quest 97922 is complete
  label: prof_turnin97922
  turnin 97922
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Leatherworking] from Lyreena Duskblade." when zone is "Teldrassil" and race is not skyborne and quest 96606 is completed and level >= 4 and skill "Leatherworking" >= 1 and quest 97946 is not active and quest 97946 is not completed
  label: prof_accept97946
  optional
  goto "Teldrassil" 57.6 56.6 radius=20 optional
  accept 97946
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Leatherworking to 20 for Camping 101." when quest 97946 is active and quest 97946 is not complete
  label: prof_finish97946
  complete 97946
  note: Convert scraps into Light Leather or make Light Armor Kits.

step "TURN IN [Camping 101: Leatherworking] to Nadyia Maneweaver." when quest 97946 is active and quest 97946 is complete
  label: prof_turnin97946
  turnin 97946
  note: Use the quest marker for the trainer.

step "Make Light Leather from scraps or Light Armor Kit." when skill "Leatherworking" < 30
  label: prof_leatherworking30
  note: Leatherworking target 30. Craft in small batches and stop at the target.

step "Make Light Armor Kit." when skill "Leatherworking" < 40
  label: prof_leatherworking40
  note: Leatherworking target 40. Craft in small batches and stop at the target.

step "Make Embossed Leather Gloves." when skill "Leatherworking" < 70
  label: prof_leatherworking70
  note: Leatherworking target 70. Craft in small batches and stop at the target.

step "Train Journeyman Leatherworking with Simon Tanner in Stormwind." when skill "Leatherworking" >= 70 and skill "Leatherworking" < 76
  label: prof_leatherworkingJourneyman
  note: Plan for character level 10. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Embossed Leather Pants." when skill "Leatherworking" < 80
  label: prof_leatherworking80
  note: Leatherworking target 80. Craft in small batches and stop at the target.

step "Make Cured Medium Hide. Keep the hides." when skill "Leatherworking" < 95
  label: prof_leatherworking95
  note: Leatherworking target 95. Craft in small batches and stop at the target.

step "Make Fine Leather Belt. Save the belts." when skill "Leatherworking" < 105
  label: prof_leatherworking105
  note: Leatherworking target 105. Craft in small batches and stop at the target.

step "Make Dark Leather Belt." when skill "Leatherworking" < 125
  label: prof_leatherworking125
  note: Leatherworking target 125. Craft in small batches and stop at the target.

step "Make Heavy Leather." when skill "Leatherworking" < 130
  label: prof_leatherworking130
  note: Leatherworking target 130. Craft in small batches and stop at the target.

step "Make Cured Heavy Hide. Save the hides." when skill "Leatherworking" < 143
  label: prof_leatherworking143
  note: Leatherworking target 143. Craft in small batches and stop at the target.

step "Make Hillman's Leather Gloves." when skill "Leatherworking" < 150
  label: prof_leatherworking150
  note: Leatherworking target 150. Craft in small batches and stop at the target.

step "Train Expert Leatherworking with Telonis." when skill "Leatherworking" >= 150 and skill "Leatherworking" < 151
  label: prof_leatherworkingExpert
  goto "Darnassus" 64.43 21.54 radius=20 optional
  note: Plan for character level 20. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Barbaric Shoulders." when skill "Leatherworking" < 165
  label: prof_leatherworking165
  note: Leatherworking target 165. Craft in small batches and stop at the target.

step "Make Barbaric Harness. Bring Iron Buckles." when skill "Leatherworking" < 185
  label: prof_leatherworking185
  note: Leatherworking target 185. Craft in small batches and stop at the target.

step "Make Nightscape Headband." when skill "Leatherworking" < 205
  label: prof_leatherworking205
  note: Leatherworking target 205. Craft in small batches and stop at the target.

step "Train Artisan Leatherworking with Drakk Stonehand." when skill "Leatherworking" >= 205 and skill "Leatherworking" < 226
  label: prof_leatherworkingArtisan
  goto "The Hinterlands" 13.39 43.48 radius=20 optional
  note: Plan for character level 35. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Nightscape Pants." when skill "Leatherworking" < 235
  label: prof_leatherworking235
  note: Leatherworking target 235. Craft in small batches and stop at the target.

step "Make Blue Suede Shoes or Wicked Leather Gauntlets. Secure the pattern first." when skill "Leatherworking" < 265
  label: prof_leatherworking265
  note: Leatherworking target 265. Craft in small batches and stop at the target.

step "Make Runic Leather Headband. Check Jase Farlane at Light's Hope Chapel for the pattern." when skill "Leatherworking" < 300
  label: prof_leatherworking300
  note: Leatherworking target 300. Craft in small batches and stop at the target.

step "Check Leatherworking in your skill list."
  label: prof_end
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Alliance leveling guide from the guide list.
]])
