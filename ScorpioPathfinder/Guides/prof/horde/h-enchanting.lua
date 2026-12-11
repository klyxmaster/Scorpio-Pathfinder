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
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Armor, stats or resistances.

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
  note: Enchanting target 2. Craft in small batches and stop at the target.

step "Make Enchant Bracer - Inferior Stamina. Use Motes of Magic or disenchant spare greens." when skill "Enchanting" < 21
  label: prof_enchanting21
  note: Enchanting target 21. Craft in small batches and stop at the target.

step "Make Enchant Chest - Inferior Stamina. Reapply to a spare chest piece." when skill "Enchanting" < 70
  label: prof_enchanting70
  note: Enchanting target 70. Craft in small batches and stop at the target.

step "Train Journeyman Enchanting with Godan in Orgrimmar." when skill "Enchanting" >= 70 and skill "Enchanting" < 76
  label: prof_enchantingJourneyman
  note: Plan for character level 10. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Enchant Chest - Inferior Stamina." when skill "Enchanting" < 85
  label: prof_enchanting85
  note: Enchanting target 85. Craft in small batches and stop at the target.

step "Make Enchant Bracer - Minor Stamina." when skill "Enchanting" < 100
  label: prof_enchanting100
  note: Enchanting target 100. Craft in small batches and stop at the target.

step "Make Enchant Cloak - Minor Protection." when skill "Enchanting" < 109
  label: prof_enchanting109
  note: Enchanting target 109. Craft in small batches and stop at the target.

step "Make Runed Silver Rod." when skill "Enchanting" < 110
  label: prof_enchanting110
  note: Enchanting target 110. Craft in small batches and stop at the target.

step "Make Enchant Cloak - Minor Protection." when skill "Enchanting" < 130
  label: prof_enchanting130
  note: Enchanting target 130. Craft in small batches and stop at the target.

step "Make Enchant Boots - Minor Stamina. Buy the Minor Mana Oil and Lesser Wizard Oil formulas before leaving." when skill "Enchanting" < 150
  label: prof_enchanting150
  note: Enchanting target 150. Craft in small batches and stop at the target.

step "Train Expert Enchanting with Hgarth." when skill "Enchanting" >= 150 and skill "Enchanting" < 151
  label: prof_enchantingExpert
  goto "Stonetalon Mountains" 49.18 57.18 radius=20 optional
  note: Plan for character level 20. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Runed Golden Rod." when skill "Enchanting" < 151
  label: prof_enchanting151
  note: Enchanting target 151. Craft in small batches and stop at the target.

step "Make Minor Mana Oil." when skill "Enchanting" < 165
  label: prof_enchanting165
  note: Enchanting target 165. Craft in small batches and stop at the target.

step "Make Enchant Boots - Lesser Agility." when skill "Enchanting" < 200
  label: prof_enchanting200
  note: Enchanting target 200. Craft in small batches and stop at the target.

step "Make Runed Truesilver Rod." when skill "Enchanting" < 201
  label: prof_enchanting201
  note: Enchanting target 201. Craft in small batches and stop at the target.

step "Make Lesser Wizard Oil." when skill "Enchanting" < 220
  label: prof_enchanting220
  note: Enchanting target 220. Craft in small batches and stop at the target.

step "Make Enchant Cloak - Greater Defense." when skill "Enchanting" < 225
  label: prof_enchanting225
  note: Enchanting target 225. Craft in small batches and stop at the target.

step "Artisan Enchanting requires Annora in Uldaman." when skill "Enchanting" >= 225 and skill "Enchanting" < 226
  label: prof_enchantingArtisan
  note: SKIP the dungeon solo. Pause at 225 until you can visit with a group. Bring materials through 250 and train the recipes before leaving.

step "Make Enchant Gloves - Agility. Train with Annora before leaving Uldaman." when skill "Enchanting" < 250
  label: prof_enchanting250
  note: Enchanting target 250. Craft in small batches and stop at the target.

step "Make Lesser Mana Oil. Check enchanting supplies for the formula." when skill "Enchanting" < 270
  label: prof_enchanting270
  note: Enchanting target 270. Craft in small batches and stop at the target.

step "Make Enchant Shield - Greater Stamina." when skill "Enchanting" < 275
  label: prof_enchanting275
  note: Enchanting target 275. Craft in small batches and stop at the target.

step "Make Wizard Oil. Buy the formula before using the last of your dust." when skill "Enchanting" < 295
  label: prof_enchanting295
  note: Enchanting target 295. Craft in small batches and stop at the target.

step "Make Enchant Shield - Greater Stamina." when skill "Enchanting" < 299
  label: prof_enchanting299
  note: Enchanting target 299. Craft in small batches and stop at the target.

step "Make Runed Arcanite Rod. Check Lorelae Wintersong in Moonglade for the formula." when skill "Enchanting" < 300
  label: prof_enchanting300
  note: Enchanting target 300. Craft in small batches and stop at the target.

step "Check Enchanting in your skill list."
  label: prof_end
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Horde leveling guide from the guide list.
]])
