ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97963 "Camping 101: Alchemy"
  quest 97899 "Camping 101: Alchemy"
  quest 97927 "Camping 101: Alchemy"
  quest 97951 "Camping 101: Alchemy"

guide h-alchemy
title: Alchemy (1-300)
group: Scorpio Professions
games: forever
faction: horde
levels: 1-300
version: 2

step "Alchemy • Horde • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Mana recovery. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. A new rank must be trained before crossing its cap. Keep intermediate crafting components for later recipes. If starting mid-route, make or buy missing components and required tools or rods.

step "Train Alchemy with Nyassa Swiftdraught in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Alchemy" < 1
  label: prof_skyalchemy
  goto "Zephras Isle" 43.7 43.5 radius=20 optional
  note: Follow your Horde Skyborne guide to Raan Wildwind for The Great Outdoors.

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

step "ACCEPT [Camping 101: Alchemy] from Brakk." when zone is "Durotar" and race is not skyborne and quest 96604 is completed and level >= 4 and skill "Alchemy" >= 1 and quest 97899 is not active and quest 97899 is not completed
  label: prof_accept97899
  optional
  goto "Durotar" 52 47.3 radius=20 optional
  accept 97899
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Alchemy to 20 for Camping 101." when quest 97899 is active and quest 97899 is not complete
  label: prof_finish97899
  complete 97899
  note: Make Elixir of Minor Force, then Elixir of Minor Defense.

step "TURN IN [Camping 101: Alchemy] to Whuut." when quest 97899 is active and quest 97899 is complete
  label: prof_turnin97899
  goto "Orgrimmar" 55.79 32.88 radius=20 optional
  turnin 97899
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Alchemy] from Kaga Wildhoof." when zone is "Mulgore" and race is not skyborne and quest 96605 is completed and level >= 4 and skill "Alchemy" >= 1 and quest 97927 is not active and quest 97927 is not completed
  label: prof_accept97927
  optional
  goto "Mulgore" 46.1 67.4 radius=20 optional
  accept 97927
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Alchemy to 20 for Camping 101." when quest 97927 is active and quest 97927 is not complete
  label: prof_finish97927
  complete 97927
  note: Make Elixir of Minor Force, then Elixir of Minor Defense.

step "TURN IN [Camping 101: Alchemy] to Kray." when quest 97927 is active and quest 97927 is complete
  label: prof_turnin97927
  goto "Thunder Bluff" 46.68 34.42 radius=20 optional
  turnin 97927
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Alchemy] from Eleanor Shackleton." when zone is "Tirisfal Glades" and race is not skyborne and quest 96607 is completed and level >= 4 and skill "Alchemy" >= 1 and quest 97951 is not active and quest 97951 is not completed
  label: prof_accept97951
  optional
  goto "Tirisfal Glades" 57.3 55.5 radius=20 optional
  accept 97951
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Alchemy to 20 for Camping 101." when quest 97951 is active and quest 97951 is not complete
  label: prof_finish97951
  complete 97951
  note: Make Elixir of Minor Force, then Elixir of Minor Defense.

step "TURN IN [Camping 101: Alchemy] to Carolai Anise." when quest 97951 is active and quest 97951 is complete
  label: prof_turnin97951
  goto "Tirisfal Glades" 59.43 52.18 radius=20 optional
  turnin 97951
  note: Use the quest marker for the trainer.

step "Use First Aid for standard healing potions. Keep your Alchemy oils for later recipes." when skill "Alchemy" < 300
  label: prof_potions

step "Make Elixir of Minor Force." when skill "Alchemy" < 11
  label: prof_alchemy11
  note: Per craft: 1 Silverleaf + 1 Empty Vial. Planning crafts: 10 for this band (estimate). Craft in small batches; stop at 11. The listed craft count is a lower bound; keep spare ingredients for yellow or green skill-ups.

step "Make Elixir of Minor Defense." when skill "Alchemy" < 56
  label: prof_alchemy56
  note: Per craft: 1 Silverleaf + 1 Peacebloom + 1 Empty Vial. Planning crafts: 45 for this band (estimate). Craft in small batches; stop at 56. The listed craft count is a lower bound; keep spare ingredients for yellow or green skill-ups.

step "Make Minor Mana Potion." when skill "Alchemy" < 70
  label: prof_alchemy70
  note: Per craft: 1 Mageroyal + 1 Peacebloom + 1 Empty Vial. Planning crafts: 15 for this band (estimate). Craft in small batches; stop at 70.

step "Train Journeyman Alchemy with Yelmak in Orgrimmar." when skill "Alchemy" >= 70 and skill "Alchemy" < 76
  label: prof_alchemyJourneyman
  goto "Orgrimmar" 56.84 33.02 radius=20 optional
  note: Requires skill 50 and character level 10. Confirm the new cap is 150 before advancing. If not eligible, pause here.

step "Make Elixir of Minor Fortitude." when skill "Alchemy" < 90
  label: prof_alchemy90
  note: Per craft: 2 Earthroot + 1 Peacebloom + 1 Empty Vial. Planning crafts: 23 for this band (estimate). Craft in small batches; stop at 90.

step "Make Elixir of Wisdom." when skill "Alchemy" < 120
  label: prof_alchemy120
  note: Per craft: 1 Mageroyal + 2 Briarthorn + 1 Empty Vial. Planning crafts: 30 for this band (estimate). Craft in small batches; stop at 120.

step "Make Lesser Mana Potion." when skill "Alchemy" < 130
  label: prof_alchemy130
  note: Per craft: 1 Mageroyal + 1 Stranglekelp + 1 Empty Vial. Planning crafts: 10 for this band (estimate). Craft in small batches; stop at 130.

step "Make Fire Oil. Save at least 32 oils." when skill "Alchemy" < 150
  label: prof_alchemy150
  note: Per craft: 2 Firefin Snapper + 1 Empty Vial. Planning crafts: 20 for this band (estimate). Craft in small batches; stop at 150. Makes 2 Fire Oil; reserve at least 32. Keep about 32 Fire Oil for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Train Expert Alchemy with Doctor Herbert Halsey." when skill "Alchemy" >= 150 and skill "Alchemy" < 151
  label: prof_alchemyExpert
  goto "Undercity" 47.78 73.32 radius=20 optional
  note: Requires skill 125 and character level 20. Confirm the new cap is 225 before advancing. If not eligible, pause here.

step "Make Elixir of Fire Power." when skill "Alchemy" < 166
  label: prof_alchemy166
  note: Per craft: 2 Fire Oil + 1 Kingsblood + 1 Leaded Vial. Planning crafts: 16 for this band (estimate). Craft in small batches; stop at 166. The listed craft count is a lower bound; keep spare ingredients for yellow or green skill-ups.

step "Make Mana Potion." when skill "Alchemy" < 195
  label: prof_alchemy195
  note: Per craft: 1 Stranglekelp + 1 Kingsblood + 1 Leaded Vial. Planning crafts: 35 for this band (estimate). Craft in small batches; stop at 195.

step "Buy Recipe: Nature Protection Potion from Alchemist Pestlezugg." when skill "Alchemy" >= 190 and skill "Alchemy" < 235
  label: prof_buy_alchemy200
  optional
  goto "Tanaris" 50.89 26.97 radius=20 optional
  note: Limited stock. Alternative vendor: Glyx Brewright in Booty Bay. Learn at 190; skip if already learned. Bind on pickup; buy on this alchemist. Current Forever listing shows Pestlezugg with unlimited stock; older snapshot had one.

step "Make Nature Protection Potion. Get the recipe from Alchemist Pestlezugg in Gadgetzan." when skill "Alchemy" < 200
  label: prof_alchemy200
  note: Per craft: 1 Liferoot + 1 Stranglekelp + 1 Leaded Vial. Planning crafts: part of 67 for this band (estimate). Craft in small batches; stop at 200. Budget about 67 crafts across 195-235, not 67 twice. Buy Recipe: Nature Protection Potion before crafting. Learn the limited-stock recipe first; Glyx Brewright in Booty Bay is an alternative to Gadgetzan, particularly below level 35.

step "Train Artisan Alchemy with Rogvar." when skill "Alchemy" >= 200 and skill "Alchemy" < 226
  label: prof_alchemyArtisan
  goto "Swamp of Sorrows" 48.52 55.83 radius=20 optional
  note: Requires skill 200 and character level 35. Confirm the new cap is 300 before advancing. If not eligible, pause here.

step "Make Nature Protection Potion." when skill "Alchemy" < 235
  label: prof_alchemy235
  note: Per craft: 1 Liferoot + 1 Stranglekelp + 1 Leaded Vial. Planning crafts: remainder of 67 for this band (estimate). Craft in small batches; stop at 235. Train Artisan before exceeding 225.

step "Make Elixir of Greater Intellect." when skill "Alchemy" < 240
  label: prof_alchemy240
  note: Per craft: 1 Blindweed + 1 Khadgar's Whisker + 1 Crystal Vial. Planning crafts: 5 for this band (estimate). Craft in small batches; stop at 240.

step "Make Elixir of Greater Agility." when skill "Alchemy" < 250
  label: prof_alchemy250
  note: Per craft: 1 Sungrass + 1 Goldthorn + 1 Crystal Vial. Planning crafts: 10 for this band (estimate). Craft in small batches; stop at 250.

step "Make Stonescale Oil. Keep it for Greater Defense." when skill "Alchemy" < 260
  label: prof_alchemy260
  note: Per craft: 1 Stonescale Eel + 1 Leaded Vial. Planning crafts: 47 for this band (estimate). Craft in small batches; stop at 260. Makes 2 Stonescale Oil; keep at least 88 oil for the final stage. Keep about 88 Stonescale Oil for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Elixir of Greater Agility." when skill "Alchemy" < 265
  label: prof_alchemy265
  note: Per craft: 1 Sungrass + 1 Goldthorn + 1 Crystal Vial. Planning crafts: 9 for this band (estimate). Craft in small batches; stop at 265. Learn the final recipe before spending your remaining materials.

step "Buy Recipe: Elixir of Superior Defense from Kor'geld." when skill "Alchemy" >= 265 and skill "Alchemy" < 300
  label: prof_buy_alchemy300
  optional
  goto "Orgrimmar" 56.05 34.10 radius=20 optional
  note: This item teaches Elixir of Greater Defense. Learn at 265; skip if already learned.

step "Make Elixir of Greater Defense. Budget two oils per elixir." when skill "Alchemy" < 300
  label: prof_alchemy300
  note: Per craft: 2 Stonescale Oil + 1 Sungrass + 1 Crystal Vial. Planning crafts: 44 for this band (estimate). Craft in small batches; stop at 300. Learn Recipe: Elixir of Superior Defense before crafting. Learn Recipe: Elixir of Superior Defense (teaches Greater Defense). Purchase the final recipe from Kor'geld in Orgrimmar.

step "Alchemy is at 300." when skill "Alchemy" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Horde leveling guide from the guide list.
]])
