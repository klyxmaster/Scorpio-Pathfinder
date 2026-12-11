ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97973 "Camping 101: Tailoring"
  quest 96057 "Camping 101: Tailoring"
  quest 97925 "Camping 101: Tailoring"
  quest 97950 "Camping 101: Tailoring"

guide a-tailoring
title: Tailoring (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "Tailoring • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Spirit.

step "Train Tailoring with Taleen Shimmerthread in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Tailoring" < 1
  label: prof_skytailoring
  goto "Zephras Isle" 44.9 44.2 radius=20 optional
  note: Follow your Alliance Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: Tailoring] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "Tailoring" >= 1 and quest 97973 is not active and quest 97973 is not completed
  label: prof_accept97973
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 97973
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 Tailoring for Camping 101." when quest 97973 is active and quest 97973 is not complete
  label: prof_finish97973
  complete 97973
  note: Turn Linen Cloth into bolts.

step "TURN IN [Camping 101: Tailoring] to Taleen Shimmerthread in Shen'dar Village." when quest 97973 is active and quest 97973 is complete
  label: prof_turnin97973
  goto "Zephras Isle" 44.9 44.2 radius=20 optional
  turnin 97973

step "Learn Apprentice Tailoring from a local trainer." when skill "Tailoring" < 1 and zone is not "Zephras Isle"
  label: prof_learntailoring
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Tailoring] from Eric Brighthammer." when zone is "Dun Morogh" and race is not skyborne and quest 96608 is completed and level >= 4 and skill "Tailoring" >= 1 and quest 96057 is not active and quest 96057 is not completed
  label: prof_accept96057
  optional
  goto "Dun Morogh" 46.7 53.9 radius=20 optional
  accept 96057
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Tailoring to 20 for Camping 101." when quest 96057 is active and quest 96057 is not complete
  label: prof_finish96057
  complete 96057
  note: Turn Linen Cloth into bolts.

step "TURN IN [Camping 101: Tailoring] to Uthrar Threx." when quest 96057 is active and quest 96057 is complete
  label: prof_turnin96057
  turnin 96057
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Tailoring] from Sam Sarsaparilla." when zone is "Elwynn Forest" and race is not skyborne and quest 95998 is completed and level >= 4 and skill "Tailoring" >= 1 and quest 97925 is not active and quest 97925 is not completed
  label: prof_accept97925
  optional
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 97925
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Tailoring to 20 for Camping 101." when quest 97925 is active and quest 97925 is not complete
  label: prof_finish97925
  complete 97925
  note: Turn Linen Cloth into bolts.

step "TURN IN [Camping 101: Tailoring] to Eldrin." when quest 97925 is active and quest 97925 is complete
  label: prof_turnin97925
  turnin 97925
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Tailoring] from Lyreena Duskblade." when zone is "Teldrassil" and race is not skyborne and quest 96606 is completed and level >= 4 and skill "Tailoring" >= 1 and quest 97950 is not active and quest 97950 is not completed
  label: prof_accept97950
  optional
  goto "Teldrassil" 57.6 56.6 radius=20 optional
  accept 97950
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Tailoring to 20 for Camping 101." when quest 97950 is active and quest 97950 is not complete
  label: prof_finish97950
  complete 97950
  note: Turn Linen Cloth into bolts.

step "TURN IN [Camping 101: Tailoring] to Trianna." when quest 97950 is active and quest 97950 is complete
  label: prof_turnin97950
  turnin 97950
  note: Use the quest marker for the trainer.

step "Make Bolt of Linen Cloth." when skill "Tailoring" < 30
  label: prof_tailoring30
  note: Tailoring target 30. Craft in small batches and stop at the target.

step "Make Linen Belt." when skill "Tailoring" < 55
  label: prof_tailoring55
  note: Tailoring target 55. Craft in small batches and stop at the target.

step "Train Journeyman Tailoring with Sellandus in Stormwind." when skill "Tailoring" >= 55 and skill "Tailoring" < 76
  label: prof_tailoringJourneyman
  note: Plan for character level 10. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Bolt of Woolen Cloth." when skill "Tailoring" < 80
  label: prof_tailoring80
  note: Tailoring target 80. Craft in small batches and stop at the target.

step "Make Woolen Cape." when skill "Tailoring" < 95
  label: prof_tailoring95
  note: Tailoring target 95. Craft in small batches and stop at the target.

step "Make Double-stitched Woolen Shoulders." when skill "Tailoring" < 100
  label: prof_tailoring100
  note: Tailoring target 100. Craft in small batches and stop at the target.

step "Make Bolt of Silk Cloth." when skill "Tailoring" < 120
  label: prof_tailoring120
  note: Tailoring target 120. Craft in small batches and stop at the target.

step "Make Azure Silk Hood." when skill "Tailoring" < 125
  label: prof_tailoring125
  note: Tailoring target 125. Craft in small batches and stop at the target.

step "Make Small Silk Pack." when skill "Tailoring" < 140
  label: prof_tailoring140
  note: Tailoring target 140. Craft in small batches and stop at the target.

step "Train Expert Tailoring with Georgio Bolero." when skill "Tailoring" >= 140 and skill "Tailoring" < 151
  label: prof_tailoringExpert
  goto "Stormwind City" 53.08 81.35 radius=20 optional
  note: Plan for character level 20. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Bolt of Mageweave." when skill "Tailoring" < 150
  label: prof_tailoring150
  note: Tailoring target 150. Craft in small batches and stop at the target.

step "Make Crimson Silk Vest." when skill "Tailoring" < 171
  label: prof_tailoring171
  note: Tailoring target 171. Craft in small batches and stop at the target.

step "Make Crimson Silk Pantaloons." when skill "Tailoring" < 185
  label: prof_tailoring185
  note: Tailoring target 185. Craft in small batches and stop at the target.

step "Make Black Mageweave Leggings. Buy Rune Thread before leaving town." when skill "Tailoring" < 200
  label: prof_tailoring200
  note: Tailoring target 200. Craft in small batches and stop at the target.

step "Train Artisan Tailoring with Timothy Worthington." when skill "Tailoring" >= 200 and skill "Tailoring" < 226
  label: prof_tailoringArtisan
  goto "Dustwallow Marsh" 66.18 51.81 radius=20 optional
  note: Plan for character level 35. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Black Mageweave Shoulders." when skill "Tailoring" < 205
  label: prof_tailoring205
  note: Tailoring target 205. Craft in small batches and stop at the target.

step "Make Bolt of Runecloth." when skill "Tailoring" < 215
  label: prof_tailoring215
  note: Tailoring target 215. Craft in small batches and stop at the target.

step "Make Runecloth Belt." when skill "Tailoring" < 240
  label: prof_tailoring240
  note: Tailoring target 240. Craft in small batches and stop at the target.

step "Make Runecloth Gloves. Check Qia in Everlook for the pattern." when skill "Tailoring" < 250
  label: prof_tailoring250
  note: Tailoring target 250. Craft in small batches and stop at the target.

step "Make Runecloth Cuffs or Runecloth Gloves followed by Runecloth Shoulders." when skill "Tailoring" < 280
  label: prof_tailoring280
  note: Tailoring target 280. Craft in small batches and stop at the target.

step "Make Runecloth Shoulders. Obtain the pattern before buying cloth." when skill "Tailoring" < 300
  label: prof_tailoring300
  note: Tailoring target 300. Craft in small batches and stop at the target.

step "Check Tailoring in your skill list."
  label: prof_end
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Alliance leveling guide from the guide list.
]])
