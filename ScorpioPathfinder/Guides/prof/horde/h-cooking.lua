ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 96646 "Camping 101: Cooking"
  quest 96655 "Camping 101: Cooking"
  quest 96658 "Camping 101: Cooking"
  quest 96661 "Camping 101: Cooking"
  quest 6610 "Clamlette Surprise"

guide h-cooking
title: Cooking (1-300)
group: Scorpio Professions
games: forever
faction: horde
levels: 1-300
version: 2

step "Cooking • Horde • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Stamina food.

step "Train Cooking with Zerril Softbreeze in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Cooking" < 1
  label: prof_skycooking
  goto "Zephras Isle" 43.9 43.9 radius=20 optional
  note: Follow your Horde Skyborne guide to Raan Wildwind for The Great Outdoors.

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

step "ACCEPT [Camping 101: Cooking] from Brakk." when zone is "Durotar" and race is not skyborne and quest 96604 is completed and level >= 4 and quest 96655 is not active and quest 96655 is not completed
  label: prof_accept96655
  optional
  goto "Durotar" 52 47.3 radius=20 optional
  accept 96655
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Learn Cooking from Cook Torka." when quest 96655 is active and quest 96655 is not complete
  label: prof_finish96655
  complete 96655
  note: Use the local cooking trainer.

step "TURN IN [Camping 101: Cooking] to Cook Torka." when quest 96655 is active and quest 96655 is complete
  label: prof_turnin96655
  turnin 96655
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Cooking] from Eleanor Shackleton." when zone is "Tirisfal Glades" and race is not skyborne and quest 96607 is completed and level >= 4 and quest 96658 is not active and quest 96658 is not completed
  label: prof_accept96658
  optional
  goto "Tirisfal Glades" 57.3 55.5 radius=20 optional
  accept 96658
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Learn Cooking from William Pickman." when quest 96658 is active and quest 96658 is not complete
  label: prof_finish96658
  complete 96658
  note: Use the local cooking trainer.

step "TURN IN [Camping 101: Cooking] to William Pickman." when quest 96658 is active and quest 96658 is complete
  label: prof_turnin96658
  turnin 96658
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Cooking] from Kaga Wildhoof." when zone is "Mulgore" and race is not skyborne and quest 96605 is completed and level >= 4 and quest 96661 is not active and quest 96661 is not completed
  label: prof_accept96661
  optional
  goto "Mulgore" 46.1 67.4 radius=20 optional
  accept 96661
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Learn Cooking from Pyall Silentstride." when quest 96661 is active and quest 96661 is not complete
  label: prof_finish96661
  complete 96661
  note: Use the local cooking trainer.

step "TURN IN [Camping 101: Cooking] to Pyall Silentstride." when quest 96661 is active and quest 96661 is complete
  label: prof_turnin96661
  turnin 96661
  note: Use the quest marker for the trainer.

step "Cook Brilliant Smallfish. Get the recipe from Harn Longcast in Mulgore." when skill "Cooking" < 50
  label: prof_cooking50
  note: Cooking target 50. If short on fish, catch or buy the missing ingredients.

step "Train Journeyman Cooking with Zamja." when skill "Cooking" >= 50 and skill "Cooking" < 76
  label: prof_cookingJourneyman
  goto "Orgrimmar" 57.40 53.96 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

step "Cook Longjaw Mud Snapper. Buy the recipe with the first one." when skill "Cooking" < 100
  label: prof_cooking100
  note: Cooking target 100. If short on fish, catch or buy the missing ingredients.

step "Cook Bristle Whisker Catfish. Check Derak Nightfall in Tarren Mill for the recipe." when skill "Cooking" < 150
  label: prof_cooking150
  note: Cooking target 150. If short on fish, catch or buy the missing ingredients.

step "Buy and read Expert Cookbook from Wulan." when skill "Cooking" >= 125 and skill "Cooking" < 151
  label: prof_cookingExpert
  goto "Desolace" 26.17 69.65 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained.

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

step "Cook Filet of Redgill. Get the recipe from Kelsey Yance in Booty Bay." when skill "Cooking" < 285
  label: prof_cooking285
  note: Cooking target 285. If short on fish, catch or buy the missing ingredients.

step "Make Nightfin Soup with Raw Nightfin Snapper and Refreshing Spring Water. Gikkix sells the recipe at Steamwheedle Port." when skill "Cooking" < 300
  label: prof_cooking300
  note: Cooking target 300. If short on fish, catch or buy the missing ingredients.

step "Check Cooking in your skill list."
  label: prof_end
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Horde leveling guide from the guide list.
]])
