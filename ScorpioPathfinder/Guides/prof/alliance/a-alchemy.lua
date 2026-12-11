ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97963 "Camping 101: Alchemy"
  quest 96045 "Camping 101: Alchemy"
  quest 97915 "Camping 101: Alchemy"
  quest 97938 "Camping 101: Alchemy"

guide a-alchemy
title: Alchemy (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "Alchemy • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Mana recovery.

step "Train Alchemy with Nyassa Swiftdraught in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Alchemy" < 1
  label: prof_skyalchemy
  goto "Zephras Isle" 43.7 43.5 radius=20 optional
  note: Follow your Alliance Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: Alchemy] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "Alchemy" >= 1 and quest 97963 is not active and quest 97963 is not completed
  label: prof_accept97963
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 97963
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 Alchemy for Camping 101." when quest 97963 is active and quest 97963 is not complete
  label: prof_finish97963
  complete 97963
  note: Make Elixir of Minor Force, then Elixir of Minor Defense.

step "TURN IN [Camping 101: Alchemy] to Nyassa Swiftdraught in Shen'dar Village." when quest 97963 is active and quest 97963 is complete
  label: prof_turnin97963
  goto "Zephras Isle" 43.7 43.5 radius=20 optional
  turnin 97963

step "Learn Apprentice Alchemy from a local trainer." when skill "Alchemy" < 1 and zone is not "Zephras Isle"
  label: prof_learnalchemy
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Alchemy] from Vosur Brakthel." when zone is "Ironforge" and race is not skyborne and quest 96608 is completed and level >= 4 and skill "Alchemy" >= 1 and quest 96045 is not active and quest 96045 is not completed
  label: prof_accept96045
  optional
  goto "Ironforge" 66.3 55.7 radius=20 optional
  accept 96045
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Alchemy to 20 for Camping 101." when quest 96045 is active and quest 96045 is not complete
  label: prof_finish96045
  complete 96045
  note: Make Elixir of Minor Force, then Elixir of Minor Defense.

step "TURN IN [Camping 101: Alchemy] to Vosur Brakthel." when quest 96045 is active and quest 96045 is complete
  label: prof_turnin96045
  goto "Ironforge" 66.3 55.7 radius=20 optional
  turnin 96045
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Alchemy] from Sam Sarsaparilla." when zone is "Elwynn Forest" and race is not skyborne and quest 95998 is completed and level >= 4 and skill "Alchemy" >= 1 and quest 97915 is not active and quest 97915 is not completed
  label: prof_accept97915
  optional
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 97915
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Alchemy to 20 for Camping 101." when quest 97915 is active and quest 97915 is not complete
  label: prof_finish97915
  complete 97915
  note: Make Elixir of Minor Force, then Elixir of Minor Defense.

step "TURN IN [Camping 101: Alchemy] to Alchemist Mallory." when quest 97915 is active and quest 97915 is complete
  label: prof_turnin97915
  turnin 97915
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Alchemy] from Lyreena Duskblade." when zone is "Teldrassil" and race is not skyborne and quest 96606 is completed and level >= 4 and skill "Alchemy" >= 1 and quest 97938 is not active and quest 97938 is not completed
  label: prof_accept97938
  optional
  goto "Teldrassil" 57.6 56.6 radius=20 optional
  accept 97938
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Alchemy to 20 for Camping 101." when quest 97938 is active and quest 97938 is not complete
  label: prof_finish97938
  complete 97938
  note: Make Elixir of Minor Force, then Elixir of Minor Defense.

step "TURN IN [Camping 101: Alchemy] to Cyndra Kindwhisper." when quest 97938 is active and quest 97938 is complete
  label: prof_turnin97938
  turnin 97938
  note: Use the quest marker for the trainer.

step "Use First Aid for standard healing potions. Keep your Alchemy oils for later recipes." when skill "Alchemy" < 300
  label: prof_potions

step "Make Elixir of Minor Force." when skill "Alchemy" < 11
  label: prof_alchemy11
  note: Alchemy target 11. Craft in small batches and stop at the target.

step "Make Elixir of Minor Defense." when skill "Alchemy" < 56
  label: prof_alchemy56
  note: Alchemy target 56. Craft in small batches and stop at the target.

step "Make Minor Mana Potion." when skill "Alchemy" < 70
  label: prof_alchemy70
  note: Alchemy target 70. Craft in small batches and stop at the target.

step "Train Journeyman Alchemy with Lilyssia Nightbreeze in Stormwind." when skill "Alchemy" >= 70 and skill "Alchemy" < 76
  label: prof_alchemyJourneyman
  note: Plan for character level 10. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Elixir of Minor Fortitude." when skill "Alchemy" < 90
  label: prof_alchemy90
  note: Alchemy target 90. Craft in small batches and stop at the target.

step "Make Elixir of Wisdom." when skill "Alchemy" < 120
  label: prof_alchemy120
  note: Alchemy target 120. Craft in small batches and stop at the target.

step "Make Lesser Mana Potion." when skill "Alchemy" < 130
  label: prof_alchemy130
  note: Alchemy target 130. Craft in small batches and stop at the target.

step "Make Fire Oil. Save at least 32 oils." when skill "Alchemy" < 150
  label: prof_alchemy150
  note: Alchemy target 150. Craft in small batches and stop at the target.

step "Train Expert Alchemy with Ainethil." when skill "Alchemy" >= 150 and skill "Alchemy" < 151
  label: prof_alchemyExpert
  goto "Darnassus" 54.88 24.02 radius=20 optional
  note: Plan for character level 20. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Elixir of Fire Power." when skill "Alchemy" < 166
  label: prof_alchemy166
  note: Alchemy target 166. Craft in small batches and stop at the target.

step "Make Mana Potion." when skill "Alchemy" < 195
  label: prof_alchemy195
  note: Alchemy target 195. Craft in small batches and stop at the target.

step "Make Nature Protection Potion. Get the recipe from Alchemist Pestlezugg in Gadgetzan." when skill "Alchemy" < 200
  label: prof_alchemy200
  note: Alchemy target 200. Craft in small batches and stop at the target.

step "Train Artisan Alchemy with Kylanna Windwhisper." when skill "Alchemy" >= 200 and skill "Alchemy" < 226
  label: prof_alchemyArtisan
  goto "Feralas" 32.62 43.78 radius=20 optional
  note: Plan for character level 35. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Nature Protection Potion." when skill "Alchemy" < 235
  label: prof_alchemy235
  note: Alchemy target 235. Craft in small batches and stop at the target.

step "Make Elixir of Greater Intellect." when skill "Alchemy" < 240
  label: prof_alchemy240
  note: Alchemy target 240. Craft in small batches and stop at the target.

step "Make Elixir of Greater Agility." when skill "Alchemy" < 250
  label: prof_alchemy250
  note: Alchemy target 250. Craft in small batches and stop at the target.

step "Make Stonescale Oil. Keep it for Greater Defense." when skill "Alchemy" < 260
  label: prof_alchemy260
  note: Alchemy target 260. Craft in small batches and stop at the target.

step "Make Elixir of Greater Agility." when skill "Alchemy" < 265
  label: prof_alchemy265
  note: Alchemy target 265. Craft in small batches and stop at the target.

step "Make Elixir of Greater Defense. Budget two oils per elixir." when skill "Alchemy" < 300
  label: prof_alchemy300
  note: Alchemy target 300. Craft in small batches and stop at the target.

step "Check Alchemy in your skill list."
  label: prof_end
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Alliance leveling guide from the guide list.
]])
