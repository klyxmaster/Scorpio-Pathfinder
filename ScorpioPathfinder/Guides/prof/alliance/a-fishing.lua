ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97967 "Camping 101: Fishing"
  quest 96050 "Camping 101: Fishing"
  quest 97920 "Camping 101: Fishing"
  quest 97943 "Camping 101: Fishing"
  quest 6607 "Nat Pagle, Angler Extreme"

guide a-fishing
title: Fishing (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "Fishing • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Fish Bowl and lures. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. A new rank must be trained before crossing its cap.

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
  goto "Dun Morogh" 35.47 40.22 radius=20 optional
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
  goto "Elwynn Forest" 47.61 62.32 radius=20 optional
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
  goto "Darnassus" 47.91 56.64 radius=20 optional
  turnin 97943
  note: Use the quest marker for the trainer.

step "Equip a pole and lure. Fish the village lake on Zephras Isle or starter-zone freshwater. Keep Smallfish and Mud Snapper." when skill "Fishing" < 75
  label: prof_fishing75
  note: Fishing target 75. Buy a pole and Shiny Baubles. Skill rises with successful catches. Use low-skill starter waters; save edible fish if also leveling Cooking.

step "Train Journeyman Fishing with Arnold Leland." when skill "Fishing" >= 50 and skill "Fishing" < 76
  label: prof_fishingJourneyman
  goto "Stormwind City" 54.99 69.65 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained. Minimum skill 50, character level 10; verify the new skill cap is 150 before manually advancing. Check book or trainer eligibility and new cap before travel; source tables disagree about low character-level restrictions.

step "Fish inland in Loch Modan. Save Mud Snapper and Catfish." when skill "Fishing" < 150
  label: prof_fishing150
  goto "Loch Modan" 52.74 41.48 radius=20 optional
  note: Fishing target 150. Fish in your capital or nearby freshwater if the recommended zone is inconvenient; successful catches matter, not the zone. Use Nightcrawlers if fish escape. GPS marks a fish pool in this water. Stand on the shore and cast in open water for ordinary fish.

step "Buy and read Expert Fishing - The Bass and You from Old Man Heming." when skill "Fishing" >= 125 and skill "Fishing" < 151
  label: prof_fishingExpert
  goto "Stranglethorn Vale" 27.42 77.16 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained. Minimum skill 125, character level 20; verify the new skill cap is 225 before manually advancing. Check book or trainer eligibility and new cap before travel; source tables disagree about low character-level restrictions.

step "Fish off the Dustwallow coast near Nat Pagle. Use a lure if fish escape." when skill "Fishing" < 225
  label: prof_fishing225
  goto "Dustwallow Marsh" 58.55 60.21 radius=20 optional
  note: Fishing target 225. Buy Bright Baubles from Old Man Heming while getting the Expert book. Fish near Nat Pagle to combine the trainer quest with this trip.

step "Reach level 35 before the Artisan quest." when skill "Fishing" >= 225 and skill "Fishing" < 226 and level < 35
  label: prof_levelfishing

step "ACCEPT [Nat Pagle, Angler Extreme] from Nat Pagle." when skill "Fishing" >= 225 and skill "Fishing" < 226 and level >= 35 and quest 6607 is not active and quest 6607 is not completed
  label: prof_accept6607
  goto "Dustwallow Marsh" 58.55 60.21 radius=20 optional
  accept 6607

step "Collect 1 Feralas Ahi." when quest 6607 is active and quest 6607 is not complete and item 16967 < 1
  label: prof_item16967
  goto "Feralas" 62.39 52.53 radius=20 optional
  collect 16967 count=1
  note: Cast in the Verdantis River subzone from the nearest shore. Bring a +75 lure at 225 skill.

step "Collect 1 Sar'theris Striker." when quest 6607 is active and quest 6607 is not complete and item 16968 < 1
  label: prof_item16968
  goto "Desolace" 26.07 75.61 radius=20 optional
  collect 16968 count=1
  note: Fish at Sar'theris Strand. Cast from the nearest shore in the named subzone; renew your lure.

step "Collect 1 Savage Coast Blue Sailfin." when quest 6607 is active and quest 6607 is not complete and item 16969 < 1
  label: prof_item16969
  goto "Stranglethorn Vale" 26.42 68.45 radius=20 optional
  collect 16969 count=1
  note: Fish at Savage Coast. Cast from the nearest shore in the named subzone; renew your lure.

step "Collect 1 Misty Reed Mahi Mahi." when quest 6607 is active and quest 6607 is not complete and item 16970 < 1
  label: prof_item16970
  goto "Swamp of Sorrows" 94.81 44.02 radius=20 optional
  collect 16970 count=1
  note: Fish at Misty Reed Strand. Cast from the nearest shore in the named subzone; renew your lure.

step "Check the quest objectives before returning." when quest 6607 is active and quest 6607 is not complete
  label: prof_finish6607
  complete 6607

step "TURN IN [Nat Pagle, Angler Extreme] to Nat Pagle." when quest 6607 is active and quest 6607 is complete
  label: prof_turnin6607
  goto "Dustwallow Marsh" 58.55 60.21 radius=20 optional
  turnin 6607

step "Continue fishing beside Nat Pagle until 300." when skill "Fishing" < 300
  label: prof_fishing300
  goto "Dustwallow Marsh" 58.55 60.21 radius=20 optional
  note: Fishing target 300. Stay at Nat Pagle’s island after turning in the Artisan quest; normal successful catches grant skill. No extra travel required. For different fish, use inland Feralas with a +75 lure; avoid Jademir Lake.

step "Fishing is at 300." when skill "Fishing" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Alliance leveling guide from the guide list.
]])
