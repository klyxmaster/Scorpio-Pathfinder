ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97965 "Camping 101: First Aid"
  quest 96047 "Camping 101: First Aid"
  quest 97919 "Camping 101: First Aid"
  quest 97942 "Camping 101: First Aid"
  quest 6624 "Triage"

guide a-first-aid
title: First Aid (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "First Aid • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Stamina. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. A new rank must be trained before crossing its cap. Keep intermediate crafting components for later recipes. If starting mid-route, make or buy missing components and required tools or rods.

step "Train First Aid with Naleeia Tattermend in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "First Aid" < 1
  label: prof_skyfirst-aid
  goto "Zephras Isle" 43.1 46.3 radius=20 optional
  note: Follow your Alliance Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: First Aid] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "First Aid" >= 1 and quest 97965 is not active and quest 97965 is not completed
  label: prof_accept97965
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 97965
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 First Aid for Camping 101." when quest 97965 is active and quest 97965 is not complete
  label: prof_finish97965
  complete 97965
  note: Make Linen Bandages.

step "TURN IN [Camping 101: First Aid] to Naleeia Tattermend in Shen'dar Village." when quest 97965 is active and quest 97965 is complete
  label: prof_turnin97965
  goto "Zephras Isle" 43.1 46.3 radius=20 optional
  turnin 97965

step "Learn Apprentice First Aid from a local trainer." when skill "First Aid" < 1 and zone is not "Zephras Isle"
  label: prof_learnfirst-aid
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: First Aid] from Eric Brighthammer." when zone is "Dun Morogh" and race is not skyborne and quest 96608 is completed and level >= 4 and skill "First Aid" >= 1 and quest 96047 is not active and quest 96047 is not completed
  label: prof_accept96047
  optional
  goto "Dun Morogh" 46.7 53.9 radius=20 optional
  accept 96047
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise First Aid to 20 for Camping 101." when quest 96047 is active and quest 96047 is not complete
  label: prof_finish96047
  complete 96047
  note: Make Linen Bandages.

step "TURN IN [Camping 101: First Aid] to Thamner Pol or Nissa Firestone." when quest 96047 is active and quest 96047 is complete
  label: prof_turnin96047
  goto "Dun Morogh" 47.17 52.61 radius=20 optional
  turnin 96047
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: First Aid] from Sam Sarsaparilla." when zone is "Elwynn Forest" and race is not skyborne and quest 95998 is completed and level >= 4 and skill "First Aid" >= 1 and quest 97919 is not active and quest 97919 is not completed
  label: prof_accept97919
  optional
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 97919
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise First Aid to 20 for Camping 101." when quest 97919 is active and quest 97919 is not complete
  label: prof_finish97919
  complete 97919
  note: Make Linen Bandages.

step "TURN IN [Camping 101: First Aid] to Priestess Josetta or Michelle Belle." when quest 97919 is active and quest 97919 is complete
  label: prof_turnin97919
  goto "Elwynn Forest" 43.39 65.55 radius=20 optional
  turnin 97919
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: First Aid] from Lyreena Duskblade." when zone is "Teldrassil" and race is not skyborne and quest 96606 is completed and level >= 4 and skill "First Aid" >= 1 and quest 97942 is not active and quest 97942 is not completed
  label: prof_accept97942
  optional
  goto "Teldrassil" 57.6 56.6 radius=20 optional
  accept 97942
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise First Aid to 20 for Camping 101." when quest 97942 is active and quest 97942 is not complete
  label: prof_finish97942
  complete 97942
  note: Make Linen Bandages.

step "TURN IN [Camping 101: First Aid] to Byancie." when quest 97942 is active and quest 97942 is complete
  label: prof_turnin97942
  goto "Teldrassil" 55.30 56.81 radius=20 optional
  turnin 97942
  note: Use the quest marker for the trainer.

step "Make Linen Bandages or Minor Healing Potions." when skill "First Aid" < 40
  label: prof_first-aid40
  note: Per craft: 1 Linen Cloth. Planning crafts: 50 for this band (estimate). Craft in small batches; stop at 40. Linen Bandage route. Minor Healing Potion alternate: 1 Empty Vial + 1 Mild Spices + 1 Peacebloom.

step "Make Heavy Linen Bandages." when skill "First Aid" < 75
  label: prof_first-aid75
  note: Per craft: 2 Linen Cloth. Planning crafts: 49 for this band (estimate). Craft in small batches; stop at 75.

step "Train Journeyman First Aid with Nissa Firestone." when skill "First Aid" >= 50 and skill "First Aid" < 76
  label: prof_first-aidJourneyman
  goto "Ironforge" 55.09 58.26 radius=20 optional
  note: Check the skill cap before buying more materials. Advance manually if trained. Minimum skill 50; verify the new skill cap is 150 before manually advancing. Check the next rank with the trainer or book before continuing; stop if the rank is not available.

step "Continue Heavy Linen Bandages." when skill "First Aid" < 80
  label: prof_first-aid80
  note: Per craft: 2 Linen Cloth. Planning crafts: 16 for this band (estimate). Craft in small batches; stop at 80.

step "Make Wool Bandages." when skill "First Aid" < 115
  label: prof_first-aid115
  note: Per craft: 1 Wool Cloth. Planning crafts: 55 for this band (estimate). Craft in small batches; stop at 115.

step "Make Heavy Wool Bandages or switch to Healing Potions at 125." when skill "First Aid" < 150
  label: prof_first-aid150
  note: Per craft: 2 Wool Cloth. Planning crafts: 54 for this band (estimate). Craft in small batches; stop at 150. Alternative at 125: Healing Potion, about 31 crafts, each 1 Bruiseweed + 1 Hot Spices + 1 Leaded Vial.

step "Buy and read Expert First Aid - Under Wraps from Deneb Walker." when skill "First Aid" >= 125 and skill "First Aid" < 225
  label: prof_first-aidExpert
  goto "Arathi Highlands" 26.97 58.83 radius=20 optional
  note: Also buy the Heavy Silk and Mageweave Bandage manuals while here. Minimum skill 125; verify the new skill cap is 225 before manually advancing. Check the next rank with the trainer or book before continuing; stop if the rank is not available. If Expert is already trained, buy only the two missing bandage manuals before leaving; no need to reread the rank book.

step "Make Silk Bandages." when skill "First Aid" < 180
  label: prof_first-aid180
  note: Per craft: 1 Silk Cloth. Planning crafts: 47 for this band (estimate). Craft in small batches; stop at 180.

step "Read the Heavy Silk manual and make Heavy Silk Bandages." when skill "First Aid" < 210
  label: prof_first-aid210
  note: Per craft: 2 Silk Cloth. Planning crafts: 47 for this band (estimate). Craft in small batches; stop at 210. Read the manual at its required skill before using more Silk Cloth.

step "Read the Mageweave manual and make Mageweave Bandages." when skill "First Aid" < 225
  label: prof_first-aid225
  note: Per craft: 1 Mageweave Cloth. Planning crafts: 19 for this band (estimate). Craft in small batches; stop at 225. Read the manual and stock Mageweave Cloth.

step "Reach level 35 before the Artisan quest." when skill "First Aid" >= 225 and skill "First Aid" < 226 and level < 35
  label: prof_levelfirst-aid

step "ACCEPT [Triage] from Doctor Gustaf VanHowzen." when skill "First Aid" >= 225 and skill "First Aid" < 226 and level >= 35 and quest 6624 is not active and quest 6624 is not completed
  label: prof_accept6624
  goto "Dustwallow Marsh" 67.76 48.97 radius=20 optional
  accept 6624

step "Save 15 patients before six die." when quest 6624 is active and quest 6624 is not complete
  label: prof_finish6624
  goto "Dustwallow Marsh" 67.76 48.97 radius=20 optional
  complete 6624
  note: Bring enough Mageweave Cloth and Runecloth for the remaining skills. Use Triage Bandages. Treat critically injured first, badly injured next, then injured. Select your next patient during the cast.

step "TURN IN [Triage] to Doctor Gustaf VanHowzen." when quest 6624 is active and quest 6624 is complete
  label: prof_turnin6624
  goto "Dustwallow Marsh" 67.76 48.97 radius=20 optional
  turnin 6624

step "Stay with the doctor and make Mageweave Bandages." when skill "First Aid" < 240
  label: prof_first-aid240
  note: Per craft: 1 Mageweave Cloth. Planning crafts: 29 for this band (estimate). Craft in small batches; stop at 240. Stay near the Artisan doctor until you have reached the next training threshold.

step "Learn Heavy Mageweave Bandage from the doctor and craft it." when skill "First Aid" < 260
  label: prof_first-aid260
  note: Per craft: 2 Mageweave Cloth. Planning crafts: 30 for this band (estimate). Craft in small batches; stop at 260. Learn Heavy Mageweave Bandage from the doctor at 240.

step "Train Runecloth Bandage with the doctor. At 275 you can use the Major Healing Potion manual instead." when skill "First Aid" < 290
  label: prof_first-aid290
  goto "Dustwallow Marsh" 67.76 48.96 radius=20 optional
  note: Per craft: 1 Runecloth. Planning crafts: 47 for this band (estimate). Craft in small batches; stop at 290. Learn Runecloth Bandage at 260; return to the doctor for Heavy Runecloth at 290. Optional Major Healing Potion per craft: 1 Crystal Vial + 3 Soothing Spices + 1 Golden Sansam. Manual from wandering Pexmit; do not depend on his availability.

step "Train Heavy Runecloth Bandage with the doctor and craft it." when skill "First Aid" < 300
  label: prof_first-aid300
  goto "Dustwallow Marsh" 67.76 48.96 radius=20 optional
  note: Per craft: 2 Runecloth. Planning crafts: 12 for this band (estimate). Craft in small batches; stop at 300. Learn Heavy Runecloth Bandage at 290 and craft in small batches.

step "First Aid is at 300." when skill "First Aid" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Alliance leveling guide from the guide list.
]])
