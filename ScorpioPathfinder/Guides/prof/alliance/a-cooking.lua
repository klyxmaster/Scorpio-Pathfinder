ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 96646 "Camping 101: Cooking"
  quest 96626 "Camping 101: Cooking"
  quest 96629 "Camping 101: Cooking"
  quest 96634 "Camping 101: Cooking"
  quest 6610 "Clamlette Surprise"

guide a-cooking
title: Cooking (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "Cooking • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Stamina food. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. A new rank must be trained before crossing its cap. Fishing is not required; buy raw fish or use the listed alternatives.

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
  goto "Elwynn Forest" 44.37 65.99 radius=20 optional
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
  goto "Dun Morogh" 47.67 52.30 radius=20 optional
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
  goto "Teldrassil" 57.13 61.29 radius=20 optional
  turnin 96634
  note: Use the quest marker for the trainer.

step "Buy early fish recipes from Tharynn Bouden." when skill "Cooking" >= 1 and skill "Cooking" < 100
  label: prof_buy_cooking50
  optional
  goto "Elwynn Forest" 41.82 67.16 radius=20 optional
  note: Buy Brilliant Smallfish and Longjaw Mud Snapper recipes; skip if known.

step "Cook Brilliant Smallfish. Get the recipe from Tharynn Bouden in Goldshire." when skill "Cooking" < 50
  label: prof_cooking50
  note: Per craft: 1 Raw Brilliant Smallfish. Planning crafts: 55 for this band (estimate). Craft in small batches; stop at 50. If short on fish, catch or buy the missing ingredients. One raw smallfish per craft; buy or catch fish, and cook at a fire or stove.

step "Train Journeyman Cooking with Stephen Ryback." when skill "Cooking" >= 50 and skill "Cooking" < 76
  label: prof_cookingJourneyman
  goto "Stormwind City" 78.17 53.10 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained. Minimum skill 50; verify the new skill cap is 150 before manually advancing. Character level 10 is the published rank requirement. If not eligible, pause before the old skill cap; do not buy the next band yet.

step "Cook Longjaw Mud Snapper. Buy the recipe with the first one." when skill "Cooking" < 100
  label: prof_cooking100
  note: Per craft: 1 Raw Longjaw Mud Snapper. Planning crafts: 55 for this band (estimate). Craft in small batches; stop at 100. If short on fish, catch or buy the missing ingredients. If you resumed at 50 without a recipe, buy Longjaw Mud Snapper at the earlier vendor step.

step "Buy Recipe: Bristle Whisker Catfish from Lindea Rabonne." when skill "Cooking" >= 100 and skill "Cooking" < 150
  label: prof_buy_cooking150
  optional
  goto "Hillsbrad Foothills" 50.62 60.94 radius=20 optional
  note: Skip if known.

step "Cook Bristle Whisker Catfish. Check Lindea Rabonne in Southshore for the recipe." when skill "Cooking" < 150
  label: prof_cooking150
  note: Per craft: 1 Raw Bristle Whisker Catfish. Planning crafts: 53 for this band (estimate). Craft in small batches; stop at 150. If short on fish, catch or buy the missing ingredients. Use Raw Bristle Whisker Catfish; stop at 150 until Expert is learned.

step "Buy and read Expert Cookbook from Shandrina." when skill "Cooking" >= 125 and skill "Cooking" < 151
  label: prof_cookingExpert
  goto "Ashenvale" 49.48 67.09 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained. Minimum skill 125; verify the new skill cap is 225 before manually advancing. Character level 20 is the published rank requirement. If not eligible, pause before the old skill cap; do not buy the next band yet.

step "Learn and cook Goblin Deviled Clams." when skill "Cooking" < 175
  label: prof_cooking175
  note: Per craft: 1 Tangy Clam Meat + 1 Hot Spices. Planning crafts: 28 for this band (estimate). Craft in small batches; stop at 175. If short on fish, catch or buy the missing ingredients. Tangy Clam Meat and Hot Spices; learn the recipe from a Cooking trainer.

step "Buy Mithril Head Trout and Filet of Redgill recipes from Kelsey Yance." when skill "Cooking" >= 175 and skill "Cooking" < 285
  label: prof_buy_cooking225
  optional
  goto "Stranglethorn Vale" 28.24 74.34 radius=20 optional
  note: Skip if known. Save Redgill recipe for 225+.

step "Cook Mithril Headed Trout. Buy the recipe from Kelsey Yance in Booty Bay." when skill "Cooking" < 225
  label: prof_cooking225
  note: Per craft: 1 Raw Mithril Head Trout. Planning crafts: 55 for this band (estimate). Craft in small batches; stop at 225. Alternative Roast Raptor: 1 Raptor Flesh + 1 Hot Spices. If short on fish, catch or buy the missing ingredients.

step "Reach level 35 before the Artisan quest." when skill "Cooking" >= 225 and skill "Cooking" < 226 and level < 35
  label: prof_levelcooking

step "Bring 20 Alterac Swiss to Gadgetzan." when skill "Cooking" >= 225 and skill "Cooking" < 226 and quest 6610 is not completed and quest 6610 is not active and item 8932 < 20
  label: prof_swiss
  collect 8932 count=20
  note: Obtain all three ingredients before visiting Dirge if convenient: 20 Alterac Swiss, 12 Giant Eggs and 10 Zesty Clam Meat. Keep the cheese.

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
  note: Before leaving Tanaris, stop at Gikkix in Steamwheedle Port for the Nightfin Soup recipe and optional Spotted Yellowtail recipe.

step "Cook Filet of Redgill. Get the recipe from Kelsey Yance in Booty Bay." when skill "Cooking" < 285
  label: prof_cooking285
  note: Per craft: 1 Raw Redgill. Planning crafts: 72 for this band (estimate). Craft in small batches; stop at 285. If short on fish, catch or buy the missing ingredients. Use Raw Redgill or Raw Spotted Yellowtail if cheaper; buy both Yellowtail and Nightfin recipes from Gikkix while in Tanaris.

step "Buy Recipe: Nightfin Soup from Gikkix." when skill "Cooking" >= 250 and skill "Cooking" < 300
  label: prof_buy_cooking300
  optional
  goto "Tanaris" 66.65 22.08 radius=20 optional
  note: Skip if known or using another eligible recipe. Also buy Recipe: Spotted Yellowtail if needed (learn 225); either recipe can be bought when visiting Gadgetzan for Artisan.

step "Make Nightfin Soup with Raw Nightfin Snapper and Refreshing Spring Water. Gikkix sells the recipe at Steamwheedle Port." when skill "Cooking" < 300
  label: prof_cooking300
  note: Per craft: 1 Raw Nightfin Snapper + 1 Refreshing Spring Water. Planning crafts: 18 for this band (estimate). Craft in small batches; stop at 300. If short on fish, catch or buy the missing ingredients.

step "Cooking is at 300." when skill "Cooking" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Alliance leveling guide from the guide list.
]])
