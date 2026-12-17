ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 98284 "Camping 101: Enchanting"
  quest 97901 "Camping 101: Enchanting"
  quest 97929 "Camping 101: Enchanting"
  quest 97953 "Camping 101: Enchanting"
  quest 96873 "A Pain in the Neck"

guide h-enchanting
title: Enchanting (1-300)
group: Scorpio Professions
games: forever
faction: horde
levels: 1-300
version: 2

step "Enchanting • Horde • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Armor, stats or resistances. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. A new rank must be trained before crossing its cap. Keep intermediate crafting components for later recipes. If starting mid-route, make or buy missing components and required tools or rods.

step "Train Enchanting with Nasalanna Windsinger in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Enchanting" < 1
  label: prof_skyenchanting
  goto "Zephras Isle" 43.2 43.1 radius=20 optional
  note: Follow your Horde Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: Enchanting] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "Enchanting" >= 1 and quest 98284 is not active and quest 98284 is not completed
  label: prof_accept98284
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 98284
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 Enchanting for Camping 101." when quest 98284 is active and quest 98284 is not complete
  label: prof_finish98284
  complete 98284
  note: Make a Runed Copper Rod, then use Motes of Magic for Enchant Bracer - Inferior Stamina.

step "TURN IN [Camping 101: Enchanting] to Nasalanna Windsinger in Shen'dar Village." when quest 98284 is active and quest 98284 is complete
  label: prof_turnin98284
  goto "Zephras Isle" 43.2 43.1 radius=20 optional
  turnin 98284

step "Learn Apprentice Enchanting from a local trainer." when skill "Enchanting" < 1 and zone is not "Zephras Isle"
  label: prof_learnenchanting
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Enchanting] from Brakk." when zone is "Durotar" and race is not skyborne and quest 96604 is completed and level >= 4 and skill "Enchanting" >= 1 and quest 97901 is not active and quest 97901 is not completed
  label: prof_accept97901
  optional
  goto "Durotar" 52 47.3 radius=20 optional
  accept 97901
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Enchanting to 20 for Camping 101." when quest 97901 is active and quest 97901 is not complete
  label: prof_finish97901
  complete 97901
  note: Make a Runed Copper Rod, then use Motes of Magic for Enchant Bracer - Inferior Stamina.

step "TURN IN [Camping 101: Enchanting] to Jhag." when quest 97901 is active and quest 97901 is complete
  label: prof_turnin97901
  goto "Orgrimmar" 53.47 38.53 radius=20 optional
  turnin 97901
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Enchanting] from Kaga Wildhoof." when zone is "Mulgore" and race is not skyborne and quest 96605 is completed and level >= 4 and skill "Enchanting" >= 1 and quest 97929 is not active and quest 97929 is not completed
  label: prof_accept97929
  optional
  goto "Mulgore" 46.1 67.4 radius=20 optional
  accept 97929
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Enchanting to 20 for Camping 101." when quest 97929 is active and quest 97929 is not complete
  label: prof_finish97929
  complete 97929
  note: Make a Runed Copper Rod, then use Motes of Magic for Enchant Bracer - Inferior Stamina.

step "TURN IN [Camping 101: Enchanting] to Mot Dawnstrider." when quest 97929 is active and quest 97929 is complete
  label: prof_turnin97929
  goto "Thunder Bluff" 44.61 38.49 radius=20 optional
  turnin 97929
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Enchanting] from Eleanor Shackleton." when zone is "Tirisfal Glades" and race is not skyborne and quest 96607 is completed and level >= 4 and skill "Enchanting" >= 1 and quest 97953 is not active and quest 97953 is not completed
  label: prof_accept97953
  optional
  goto "Tirisfal Glades" 57.3 55.5 radius=20 optional
  accept 97953
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Enchanting to 20 for Camping 101." when quest 97953 is active and quest 97953 is not complete
  label: prof_finish97953
  complete 97953
  note: Make a Runed Copper Rod, then use Motes of Magic for Enchant Bracer - Inferior Stamina.

step "TURN IN [Camping 101: Enchanting] to Vance Undergloom." when quest 97953 is active and quest 97953 is complete
  label: prof_turnin97953
  goto "Tirisfal Glades" 61.76 51.54 radius=20 optional
  turnin 97953
  note: Use the quest marker for the trainer.

step "ACCEPT [A Pain in the Neck] from Pa'zula in Sen'jin Village." when skill "Enchanting" >= 1 and zone is "Durotar" and quest 96873 is not active and quest 96873 is not completed
  label: prof_accept96873
  optional
  goto "Durotar" 56.6 73.7 radius=20 optional
  accept 96873
  note: Local Enchanting side quest. Skip if unavailable.

step "Collect 3 Luminous Residue." when quest 96873 is active and quest 96873 is not complete and item 247884 < 3
  label: prof_item247884
  collect 247884 count=3
  note: Hunt Echo Isles trolls and disenchant Hexed Pendants until you have three residue.

step "Check the residue count in your quest log." when quest 96873 is active and quest 96873 is not complete
  label: prof_finish96873
  complete 96873

step "TURN IN [A Pain in the Neck] to Pa'zula in Sen'jin Village." when quest 96873 is active and quest 96873 is complete
  label: prof_turnin96873
  goto "Durotar" 56.6 73.7 radius=20 optional
  turnin 96873

step "Use the Enchanting window to disenchant unwanted gear. Never use equipped gear." when skill "Enchanting" < 300
  label: prof_de

step "Make Runed Copper Rod. Buy a Copper Rod and Mote of Magic at enchanting supplies." when skill "Enchanting" < 2
  label: prof_enchanting2
  note: Per craft: 1 Copper Rod + 1 Mote of Magic. Planning crafts: 1 for this band (estimate). Craft in small batches; stop at 2. If needed, craft Mote of Magic from 1 Strange Dust for 3 motes.

step "Make Enchant Bracer - Inferior Stamina. Use Motes of Magic or disenchant spare greens." when skill "Enchanting" < 21
  label: prof_enchanting21
  note: Per craft: 1 Mote of Magic. Planning crafts: 19 for this band (estimate). Craft in small batches; stop at 21. The listed craft count is a lower bound; keep spare ingredients for yellow or green skill-ups.

step "Make Enchant Chest - Inferior Stamina. Reapply to a spare chest piece." when skill "Enchanting" < 70
  label: prof_enchanting70
  note: Per craft: 1 Strange Dust. Planning crafts: 49 for this band (estimate). Craft in small batches; stop at 70.

step "Train Journeyman Enchanting with Godan in Orgrimmar." when skill "Enchanting" >= 70 and skill "Enchanting" < 76
  label: prof_enchantingJourneyman
  goto "Orgrimmar" 53.90 38.65 radius=20 optional
  note: Requires skill 50 and character level 10. Confirm the new cap is 150 before advancing. If not eligible, pause here.

step "Make Enchant Chest - Inferior Stamina." when skill "Enchanting" < 85
  label: prof_enchanting85
  note: Per craft: 1 Strange Dust. Planning crafts: 21 for this band (estimate). Craft in small batches; stop at 85. Learn Journeyman first and keep enchanting the same spare item.

step "Make Enchant Bracer - Minor Stamina." when skill "Enchanting" < 100
  label: prof_enchanting100
  note: Per craft: 2 Strange Dust. Planning crafts: 15 for this band (estimate). Craft in small batches; stop at 100.

step "Make Enchant Cloak - Minor Protection." when skill "Enchanting" < 109
  label: prof_enchanting109
  note: Per craft: 2 Strange Dust. Planning crafts: 9 for this band (estimate). Craft in small batches; stop at 109.

step "Make Runed Silver Rod." when skill "Enchanting" < 110
  label: prof_enchanting110
  note: Per craft: 1 Silver Rod + 3 Strange Dust + 4 Lesser Magic Essence + 1 Shadowgem. Planning crafts: 1 for this band (estimate). Craft in small batches; stop at 110.

step "Make Enchant Cloak - Minor Protection." when skill "Enchanting" < 130
  label: prof_enchanting130
  note: Per craft: 2 Strange Dust. Planning crafts: 29 for this band (estimate). Craft in small batches; stop at 130. Continue on a spare cloak; avoid buying too much dust at once.

step "Buy Minor Mana Oil and Lesser Wizard Oil formulas from Kithas." when skill "Enchanting" >= 130 and skill "Enchanting" < 220
  label: prof_buy_enchanting150
  optional
  goto "Orgrimmar" 53.88 38.00 radius=20 optional
  note: Learn when eligible; both are required later. Skip if known.

step "Make Enchant Boots - Minor Stamina. Buy the Minor Mana Oil and Lesser Wizard Oil formulas before leaving." when skill "Enchanting" < 150
  label: prof_enchanting150
  note: Per craft: 4 Strange Dust. Planning crafts: 20 for this band (estimate). Craft in small batches; stop at 150. Buy the Minor Mana Oil and Lesser Wizard Oil formulas before leaving the supplier.

step "Train Expert Enchanting with Hgarth." when skill "Enchanting" >= 150 and skill "Enchanting" < 151
  label: prof_enchantingExpert
  goto "Stonetalon Mountains" 49.18 57.18 radius=20 optional
  note: Requires skill 125 and character level 20. Confirm the new cap is 225 before advancing. If not eligible, pause here.

step "Make Runed Golden Rod." when skill "Enchanting" < 151
  label: prof_enchanting151
  note: Per craft: 1 Golden Rod + 1 Iridescent Pearl + 1 Greater Astral Essence + 1 Soul Dust. Planning crafts: 1 for this band (estimate). Craft in small batches; stop at 151.

step "Make Minor Mana Oil." when skill "Enchanting" < 165
  label: prof_enchanting165
  note: Per craft: 1 Soul Dust + 2 Maple Seed + 1 Leaded Vial. Planning crafts: 16 for this band (estimate). Craft in small batches; stop at 165. Use the oil formula acquired earlier.

step "Make Enchant Boots - Lesser Agility." when skill "Enchanting" < 200
  label: prof_enchanting200
  note: Per craft: 1 Soul Dust. Planning crafts: 44 for this band (estimate). Craft in small batches; stop at 200.

step "Make Runed Truesilver Rod." when skill "Enchanting" < 201
  label: prof_enchanting201
  note: Per craft: 1 Truesilver Rod + 1 Black Pearl + 1 Greater Mystic Essence + 1 Vision Dust. Planning crafts: 1 for this band (estimate). Craft in small batches; stop at 201.

step "Make Lesser Wizard Oil." when skill "Enchanting" < 220
  label: prof_enchanting220
  note: Per craft: 1 Vision Dust + 2 Stranglethorn Seed + 1 Leaded Vial. Planning crafts: 25 for this band (estimate). Craft in small batches; stop at 220. Use the Lesser Wizard Oil formula.

step "Make Enchant Cloak - Greater Defense." when skill "Enchanting" < 225
  label: prof_enchanting225
  note: Per craft: 1 Vision Dust. Planning crafts: 5 for this band (estimate). Craft in small batches; stop at 225.

step "Artisan Enchanting requires Annora in Uldaman." when skill "Enchanting" >= 225 and skill "Enchanting" < 226
  label: prof_enchantingArtisan
  note: SKIP the dungeon solo. Pause at 225 until you can visit with a group. Bring Vision Dust for 225–250; learn Annora’s recipes while here. Minimum skill 200, character level 35; verify the new skill cap is 300 before manually advancing. Artisan training is inside Uldaman. Arrange a dungeon group or a safe higher-level clear; the rank requires no specialization. Character level 35 is the published rank requirement. If not eligible, pause before the old skill cap; do not buy the next band yet.

step "Make Enchant Gloves - Agility. Train with Annora before leaving Uldaman." when skill "Enchanting" < 250
  label: prof_enchanting250
  note: Per craft: 1 Vision Dust. Planning crafts: 37 for this band (estimate). Craft in small batches; stop at 250. Train the recipe with Annora in Uldaman; bring dust to finish this band with her. Before leaving Annora, learn this recipe and any needed high-tier training. Stay with Annora until 250 and train the recipes while there; buy enough Vision Dust before entering. If you resumed after 225 without this recipe, revisit Annora.

step "Buy Lesser Mana Oil and Wizard Oil formulas from Kania." when skill "Enchanting" >= 250 and skill "Enchanting" < 295
  label: prof_buy_enchanting270
  optional
  goto "Silithus" 51.98 39.71 radius=20 optional
  note: Kania is upstairs in the inn at Cenarion Hold. Skip known formulas.

step "Make Lesser Mana Oil. Check enchanting supplies for the formula." when skill "Enchanting" < 270
  label: prof_enchanting270
  note: Per craft: 1 Dream Dust + 1 Purple Lotus + 1 Crystal Vial. Planning crafts: 26 for this band (estimate). Craft in small batches; stop at 270. Buy the Lesser Mana Oil formula from Kania in Cenarion Hold, Silithus.

step "Buy Formula: Enchant Shield - Greater Stamina from Daniel Bartlett." when skill "Enchanting" >= 270 and skill "Enchanting" < 299
  label: prof_buy_enchanting275
  optional
  goto "Undercity" 64.05 37.37 radius=20 optional
  note: Bind on pickup; learn at 265. If out of stock, Lesser Mana Oil can reach 275, then Wizard Oil can reach 299. Skip if known.

step "Make Enchant Shield - Greater Stamina." when skill "Enchanting" < 275
  label: prof_enchanting275
  note: Per craft: 6 Dream Dust. Planning crafts: 5 for this band (estimate). Craft in small batches; stop at 275. Buy the Greater Stamina formula from Mythrin'dir in Darnassus or Daniel Bartlett in Undercity; bind on pickup. If this formula is unavailable, make Lesser Mana Oil to 275.

step "Make Wizard Oil. Buy the formula before using the last of your dust." when skill "Enchanting" < 295
  label: prof_enchanting295
  note: Per craft: 3 Illusion Dust + 2 Firebloom + 1 Crystal Vial. Planning crafts: 26 for this band (estimate). Craft in small batches; stop at 295. Buy Wizard Oil formula from Kania in Silithus; finish with Greater Stamina if Illusion Dust is costly.

step "Make Enchant Shield - Greater Stamina." when skill "Enchanting" < 299
  label: prof_enchanting299
  note: Per craft: 6 Dream Dust. Planning crafts: 8 for this band (estimate). Craft in small batches; stop at 299.

step "Buy Formula: Runed Arcanite Rod from Lorelae Wintersong." when skill "Enchanting" >= 295 and skill "Enchanting" < 300
  label: prof_buy_enchanting300
  optional
  goto "Moonglade" 48.29 40.13 radius=20 optional
  note: Learn at 290; skip if known.

step "Make Runed Arcanite Rod. Check Lorelae Wintersong in Moonglade for the formula." when skill "Enchanting" < 300
  label: prof_enchanting300
  note: Per craft: 1 Arcanite Rod + 1 Golden Pearl + 10 Illusion Dust + 4 Greater Eternal Essence + 4 Small Brilliant Shard + 2 Large Brilliant Shard. Planning crafts: 1 for this band (estimate). Craft in small batches; stop at 300. Learn the formula from Lorelae Wintersong first. Make one rod, not repeated copies. If you already made the rod or need only one skill point, Wizard Oil remains eligible to 300.

step "Enchanting is at 300." when skill "Enchanting" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Horde leveling guide from the guide list.
]])
