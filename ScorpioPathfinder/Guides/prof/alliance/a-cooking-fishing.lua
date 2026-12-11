ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97967 "Camping 101: Fishing"
  quest 96050 "Camping 101: Fishing"
  quest 97920 "Camping 101: Fishing"
  quest 97943 "Camping 101: Fishing"
  quest 96646 "Camping 101: Cooking"
  quest 96626 "Camping 101: Cooking"
  quest 96629 "Camping 101: Cooking"
  quest 96634 "Camping 101: Cooking"
  quest 6607 "Nat Pagle, Angler Extreme"
  quest 6610 "Clamlette Surprise"

guide a-cooking-fishing
title: Cooking & Fishing (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "Cooking Fishing • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Fish Bowl and lures, Stamina food.

step "Train Fishing with Fenn Fairweather in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Fishing" < 1
  label: prof_skyfishing
  goto "Zephras Isle" 45.1 48.4 radius=20 optional
  note: Follow your Alliance Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: Fishing] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "Fishing" >= 1 and quest 97967 is not active and quest 97967 is not completed
  label: prof_accept97967
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 97967
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 Fishing for Camping 101." when quest 97967 is active and quest 97967 is not complete
  label: prof_finish97967
  complete 97967
  note: Equip a pole and fish the village lake. Keep the fish.

step "TURN IN [Camping 101: Fishing] to Fenn Fairweather in Shen'dar Village." when quest 97967 is active and quest 97967 is complete
  label: prof_turnin97967
  goto "Zephras Isle" 45.1 48.4 radius=20 optional
  turnin 97967

step "Learn Apprentice Fishing from a local trainer." when skill "Fishing" < 1 and zone is not "Zephras Isle"
  label: prof_learnfishing
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Fishing] from Eric Brighthammer." when zone is "Dun Morogh" and race is not skyborne and quest 96608 is completed and level >= 4 and skill "Fishing" >= 1 and quest 96050 is not active and quest 96050 is not completed
  label: prof_accept96050
  optional
  goto "Dun Morogh" 46.7 53.9 radius=20 optional
  accept 96050
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Fishing to 20 for Camping 101." when quest 96050 is active and quest 96050 is not complete
  label: prof_finish96050
  complete 96050
  note: Equip a pole and fish the village lake. Keep the fish.

step "TURN IN [Camping 101: Fishing] to Paxton Ganter." when quest 96050 is active and quest 96050 is complete
  label: prof_turnin96050
  turnin 96050
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Fishing] from Sam Sarsaparilla." when zone is "Elwynn Forest" and race is not skyborne and quest 95998 is completed and level >= 4 and skill "Fishing" >= 1 and quest 97920 is not active and quest 97920 is not completed
  label: prof_accept97920
  optional
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 97920
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Fishing to 20 for Camping 101." when quest 97920 is active and quest 97920 is not complete
  label: prof_finish97920
  complete 97920
  note: Equip a pole and fish the village lake. Keep the fish.

step "TURN IN [Camping 101: Fishing] to Lee Brown." when quest 97920 is active and quest 97920 is complete
  label: prof_turnin97920
  turnin 97920
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Fishing] from Lyreena Duskblade." when zone is "Teldrassil" and race is not skyborne and quest 96606 is completed and level >= 4 and skill "Fishing" >= 1 and quest 97943 is not active and quest 97943 is not completed
  label: prof_accept97943
  optional
  goto "Teldrassil" 57.6 56.6 radius=20 optional
  accept 97943
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Fishing to 20 for Camping 101." when quest 97943 is active and quest 97943 is not complete
  label: prof_finish97943
  complete 97943
  note: Equip a pole and fish the village lake. Keep the fish.

step "TURN IN [Camping 101: Fishing] to Astaia." when quest 97943 is active and quest 97943 is complete
  label: prof_turnin97943
  turnin 97943
  note: Use the quest marker for the trainer.

step "Train Cooking with Zerril Softbreeze in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Cooking" < 1
  label: prof_skycooking
  goto "Zephras Isle" 43.9 43.9 radius=20 optional
  note: Follow your Alliance Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: Cooking] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and quest 96646 is not active and quest 96646 is not completed
  label: prof_accept96646
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 96646
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Learn Cooking from Zerril Softbreeze." when quest 96646 is active and quest 96646 is not complete
  label: prof_finish96646
  goto "Zephras Isle" 43.9 43.9 radius=20 optional
  complete 96646
  note: Ask Zerril to train Cooking before the hand-in.

step "TURN IN [Camping 101: Cooking] to Zerril Softbreeze in Shen'dar Village." when quest 96646 is active and quest 96646 is complete
  label: prof_turnin96646
  goto "Zephras Isle" 43.9 43.9 radius=20 optional
  turnin 96646

step "Learn Apprentice Cooking from a local trainer." when skill "Cooking" < 1 and zone is not "Zephras Isle"
  label: prof_learncooking
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Cooking] from Sam Sarsaparilla." when zone is "Elwynn Forest" and race is not skyborne and quest 95998 is completed and level >= 4 and quest 96626 is not active and quest 96626 is not completed
  label: prof_accept96626
  optional
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 96626
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Learn Cooking from Tomas." when quest 96626 is active and quest 96626 is not complete
  label: prof_finish96626
  complete 96626
  note: Use the local cooking trainer.

step "TURN IN [Camping 101: Cooking] to Tomas." when quest 96626 is active and quest 96626 is complete
  label: prof_turnin96626
  turnin 96626
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Cooking] from Eric Brighthammer." when zone is "Dun Morogh" and race is not skyborne and quest 96608 is completed and level >= 4 and quest 96629 is not active and quest 96629 is not completed
  label: prof_accept96629
  optional
  goto "Dun Morogh" 46.7 53.9 radius=20 optional
  accept 96629
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Learn Cooking from Gremlock Pilsnor." when quest 96629 is active and quest 96629 is not complete
  label: prof_finish96629
  complete 96629
  note: Use the local cooking trainer.

step "TURN IN [Camping 101: Cooking] to Gremlock Pilsnor." when quest 96629 is active and quest 96629 is complete
  label: prof_turnin96629
  turnin 96629
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Cooking] from Lyreena Duskblade." when zone is "Teldrassil" and race is not skyborne and quest 96606 is completed and level >= 4 and quest 96634 is not active and quest 96634 is not completed
  label: prof_accept96634
  optional
  goto "Teldrassil" 57.6 56.6 radius=20 optional
  accept 96634
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Learn Cooking from Zarrin." when quest 96634 is active and quest 96634 is not complete
  label: prof_finish96634
  complete 96634
  note: Use the local cooking trainer.

step "TURN IN [Camping 101: Cooking] to Zarrin." when quest 96634 is active and quest 96634 is complete
  label: prof_turnin96634
  turnin 96634
  note: Use the quest marker for the trainer.

step "Equip a pole and lure. Fish the village lake on Zephras Isle or starter-zone freshwater. Keep Smallfish and Mud Snapper." when skill "Fishing" < 75
  label: prof_fishing75
  note: Fishing target 75.

step "Train Journeyman Fishing with Arnold Leland." when skill "Fishing" >= 50 and skill "Fishing" < 76
  label: prof_fishingJourneyman
  goto "Stormwind City" 54.99 69.65 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Cook Brilliant Smallfish. Get the recipe from Tharynn Bouden in Goldshire." when skill "Cooking" < 50
  label: prof_cooking50
  note: Cooking target 50. If short on fish, catch or buy the missing ingredients.

step "Train Journeyman Cooking with Stephen Ryback." when skill "Cooking" >= 50 and skill "Cooking" < 76
  label: prof_cookingJourneyman
  goto "Stormwind City" 78.17 53.10 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Fish inland in Loch Modan. Save Mud Snapper and Catfish." when skill "Fishing" < 150
  label: prof_fishing150
  note: Fishing target 150.

step "Buy and read Expert Fishing - The Bass and You from Old Man Heming." when skill "Fishing" >= 125 and skill "Fishing" < 151
  label: prof_fishingExpert
  goto "Stranglethorn Vale" 27.42 77.16 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Cook Longjaw Mud Snapper. Buy the recipe with the first one." when skill "Cooking" < 100
  label: prof_cooking100
  note: Cooking target 100. If short on fish, catch or buy the missing ingredients.

step "Cook Bristle Whisker Catfish. Check Lindea Rabonne in Southshore for the recipe." when skill "Cooking" < 150
  label: prof_cooking150
  note: Cooking target 150. If short on fish, catch or buy the missing ingredients.

step "Buy and read Expert Cookbook from Shandrina." when skill "Cooking" >= 125 and skill "Cooking" < 151
  label: prof_cookingExpert
  goto "Ashenvale" 49.48 67.09 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Fish off the Dustwallow coast near Nat Pagle. Use a lure if fish escape." when skill "Fishing" < 225
  label: prof_fishing225
  note: Fishing target 225.

step "Reach level 35 before the Artisan quest." when skill "Fishing" >= 225 and skill "Fishing" < 226 and level < 35
  label: prof_levelfishing

step "ACCEPT [Nat Pagle, Angler Extreme] from Nat Pagle." when skill "Fishing" >= 225 and skill "Fishing" < 226 and level >= 35 and quest 6607 is not active and quest 6607 is not completed
  label: prof_accept6607
  goto "Dustwallow Marsh" 58.55 60.21 radius=20 optional
  accept 6607

step "Collect 1 Feralas Ahi." when quest 6607 is active and quest 6607 is not complete and item 16967 < 1
  label: prof_item16967
  goto "Feralas" 62.38 52.50 radius=20 optional
  collect 16967 count=1
  note: Fish at Verdantis River. Check the subzone and renew your lure.

step "Collect 1 Sar'theris Striker." when quest 6607 is active and quest 6607 is not complete and item 16968 < 1
  label: prof_item16968
  goto "Desolace" 38.96 22.70 radius=20 optional
  collect 16968 count=1
  note: Fish at Sar'theris Strand. Check the subzone and renew your lure.

step "Collect 1 Savage Coast Blue Sailfin." when quest 6607 is active and quest 6607 is not complete and item 16969 < 1
  label: prof_item16969
  goto "Stranglethorn Vale" 24.58 65.80 radius=20 optional
  collect 16969 count=1
  note: Fish at Savage Coast. Check the subzone and renew your lure.

step "Collect 1 Misty Reed Mahi Mahi." when quest 6607 is active and quest 6607 is not complete and item 16970 < 1
  label: prof_item16970
  goto "Swamp of Sorrows" 90.45 73.47 radius=20 optional
  collect 16970 count=1
  note: Fish at Misty Reed Strand. Check the subzone and renew your lure.

step "Check the quest objectives before returning." when quest 6607 is active and quest 6607 is not complete
  label: prof_finish6607
  complete 6607

step "TURN IN [Nat Pagle, Angler Extreme] to Nat Pagle." when quest 6607 is active and quest 6607 is complete
  label: prof_turnin6607
  goto "Dustwallow Marsh" 58.55 60.21 radius=20 optional
  turnin 6607

step "Train Goblin Deviled Clams. Use Tangy Clam Meat and Hot Spices." when skill "Cooking" < 175
  label: prof_cooking175
  note: Cooking target 175. If short on fish, catch or buy the missing ingredients.

step "Cook Mithril Head Trout. Buy the recipe from Kelsey Yance in Booty Bay." when skill "Cooking" < 225
  label: prof_cooking225
  note: Cooking target 225. If short on fish, catch or buy the missing ingredients.

step "Reach level 35 before the Artisan quest." when skill "Cooking" >= 225 and skill "Cooking" < 226 and level < 35
  label: prof_levelcooking

step "Bring 20 Alterac Swiss to Gadgetzan." when skill "Cooking" >= 225 and skill "Cooking" < 226 and quest 6610 is not completed and quest 6610 is not active and item 8932 < 20
  label: prof_swiss
  collect 8932 count=20
  note: Check a cheese vendor before traveling. Keep 12 Giant Eggs and 10 Zesty Clam Meat.

step "ACCEPT [Clamlette Surprise] from Dirge Quikcleave." when skill "Cooking" >= 225 and skill "Cooking" < 226 and level >= 35 and quest 6610 is not active and quest 6610 is not completed
  label: prof_accept6610
  goto "Tanaris" 52.63 28.11 radius=20 optional
  accept 6610

step "Collect 12 Giant Eggs." when quest 6610 is active and quest 6610 is not complete and item 12207 < 12
  label: prof_item12207
  collect 12207 count=12
  note: Hunt rocs in Tanaris.

step "Collect 10 Zesty Clam Meat." when quest 6610 is active and quest 6610 is not complete and item 7974 < 10
  label: prof_item7974
  collect 7974 count=10
  note: Open clams from the east coast.

step "Collect 20 Alterac Swiss." when quest 6610 is active and quest 6610 is not complete and item 8932 < 20
  label: prof_item8932
  collect 8932 count=20
  note: Check cheese vendors or trade.

step "Check the quest objectives before returning." when quest 6610 is active and quest 6610 is not complete
  label: prof_finish6610
  complete 6610

step "TURN IN [Clamlette Surprise] to Dirge Quikcleave." when quest 6610 is active and quest 6610 is complete
  label: prof_turnin6610
  goto "Tanaris" 52.63 28.11 radius=20 optional
  turnin 6610

step "Fish the Verdantis River in Feralas. Keep Redgill and fish at night for Nightfin Snapper." when skill "Fishing" < 300
  label: prof_fishing300
  note: Fishing target 300.

step "Cook Filet of Redgill. Get the recipe from Kelsey Yance in Booty Bay." when skill "Cooking" < 285
  label: prof_cooking285
  note: Cooking target 285. If short on fish, catch or buy the missing ingredients.

step "Make Nightfin Soup with Raw Nightfin Snapper and Refreshing Spring Water. Gikkix sells the recipe at Steamwheedle Port." when skill "Cooking" < 300
  label: prof_cooking300
  note: Cooking target 300. If short on fish, catch or buy the missing ingredients.

step "Check Cooking Fishing in your skill list."
  label: prof_end
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Alliance leveling guide from the guide list.
]])
