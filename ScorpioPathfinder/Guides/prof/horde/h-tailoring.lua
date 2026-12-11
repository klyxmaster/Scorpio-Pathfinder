ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97972 "Camping 101: Tailoring"
  quest 96102 "Camping 101: Tailoring"
  quest 97937 "Camping 101: Tailoring"
  quest 97961 "Camping 101: Tailoring"

guide h-tailoring
title: Tailoring (1-300)
group: Scorpio Professions
games: forever
faction: horde
levels: 1-300
version: 2

step "Tailoring • Horde • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Spirit.

step "Train Tailoring with Taleen Shimmerthread in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Tailoring" < 1
  label: prof_skytailoring
  goto "Zephras Isle" 44.9 44.2 radius=20 optional
  note: Follow your Horde Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: Tailoring] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "Tailoring" >= 1 and quest 97972 is not active and quest 97972 is not completed
  label: prof_accept97972
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 97972
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 Tailoring for Camping 101." when quest 97972 is active and quest 97972 is not complete
  label: prof_finish97972
  complete 97972
  note: Turn Linen Cloth into bolts.

step "TURN IN [Camping 101: Tailoring] to Taleen Shimmerthread in Shen'dar Village." when quest 97972 is active and quest 97972 is complete
  label: prof_turnin97972
  goto "Zephras Isle" 44.9 44.2 radius=20 optional
  turnin 97972

step "Learn Apprentice Tailoring from a local trainer." when skill "Tailoring" < 1 and zone is not "Zephras Isle"
  label: prof_learntailoring
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Tailoring] from Brakk." when zone is "Durotar" and race is not skyborne and quest 96604 is completed and level >= 4 and skill "Tailoring" >= 1 and quest 96102 is not active and quest 96102 is not completed
  label: prof_accept96102
  optional
  goto "Durotar" 52 47.3 radius=20 optional
  accept 96102
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Tailoring to 20 for Camping 101." when quest 96102 is active and quest 96102 is not complete
  label: prof_finish96102
  complete 96102
  note: Turn Linen Cloth into bolts.

step "TURN IN [Camping 101: Tailoring] to Snang." when quest 96102 is active and quest 96102 is complete
  label: prof_turnin96102
  turnin 96102
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Tailoring] from Kaga Wildhoof." when zone is "Mulgore" and race is not skyborne and quest 96605 is completed and level >= 4 and skill "Tailoring" >= 1 and quest 97937 is not active and quest 97937 is not completed
  label: prof_accept97937
  optional
  goto "Mulgore" 46.1 67.4 radius=20 optional
  accept 97937
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Tailoring to 20 for Camping 101." when quest 97937 is active and quest 97937 is not complete
  label: prof_finish97937
  complete 97937
  note: Turn Linen Cloth into bolts.

step "TURN IN [Camping 101: Tailoring] to Vhan." when quest 97937 is active and quest 97937 is complete
  label: prof_turnin97937
  turnin 97937
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Tailoring] from Eleanor Shackleton." when zone is "Tirisfal Glades" and race is not skyborne and quest 96607 is completed and level >= 4 and skill "Tailoring" >= 1 and quest 97961 is not active and quest 97961 is not completed
  label: prof_accept97961
  optional
  goto "Tirisfal Glades" 57.3 55.5 radius=20 optional
  accept 97961
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Tailoring to 20 for Camping 101." when quest 97961 is active and quest 97961 is not complete
  label: prof_finish97961
  complete 97961
  note: Turn Linen Cloth into bolts.

step "TURN IN [Camping 101: Tailoring] to Bowen Brisboise." when quest 97961 is active and quest 97961 is complete
  label: prof_turnin97961
  turnin 97961
  note: Use the quest marker for the trainer.

step "Make Bolt of Linen Cloth." when skill "Tailoring" < 30
  label: prof_tailoring30
  note: Tailoring target 30. Craft in small batches and stop at the target.

step "Make Linen Belt." when skill "Tailoring" < 55
  label: prof_tailoring55
  note: Tailoring target 55. Craft in small batches and stop at the target.

step "Train Journeyman Tailoring with Magar in Orgrimmar." when skill "Tailoring" >= 55 and skill "Tailoring" < 76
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

step "Train Expert Tailoring with Josef Gregorian." when skill "Tailoring" >= 140 and skill "Tailoring" < 151
  label: prof_tailoringExpert
  goto "Undercity" 70.76 30.69 radius=20 optional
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

step "Train Artisan Tailoring with Daryl Stack." when skill "Tailoring" >= 200 and skill "Tailoring" < 226
  label: prof_tailoringArtisan
  goto "Hillsbrad Foothills" 63.75 20.78 radius=20 optional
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
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Horde leveling guide from the guide list.
]])
