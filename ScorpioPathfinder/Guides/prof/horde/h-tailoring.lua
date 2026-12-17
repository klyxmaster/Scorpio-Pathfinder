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
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Spirit. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. A new rank must be trained before crossing its cap. Keep intermediate crafting components for later recipes. If starting mid-route, make or buy missing components and required tools or rods.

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
  goto "Orgrimmar" 62.93 49.22 radius=20 optional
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
  goto "Thunder Bluff" 44.26 44.34 radius=20 optional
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
  goto "Tirisfal Glades" 52.59 55.51 radius=20 optional
  turnin 97961
  note: Use the quest marker for the trainer.

step "Make Bolt of Linen Cloth." when skill "Tailoring" < 30
  label: prof_tailoring30
  note: Per craft: 2 Linen Cloth. Planning crafts: 30 for this band (estimate). Craft in small batches; stop at 30. Keep about 28 Bolt of Linen Cloth for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Linen Belt." when skill "Tailoring" < 55
  label: prof_tailoring55
  note: Per craft: 1 Bolt of Linen Cloth + 1 Coarse Thread. Planning crafts: 28 for this band (estimate). Craft in small batches; stop at 55.

step "Train Journeyman Tailoring with Magar in Orgrimmar." when skill "Tailoring" >= 55 and skill "Tailoring" < 76
  label: prof_tailoringJourneyman
  goto "Orgrimmar" 63.65 49.90 radius=20 optional
  note: Requires skill 50 and character level 10. Confirm the new cap is 150 before advancing. If not eligible, pause here.

step "Make Bolt of Woolen Cloth." when skill "Tailoring" < 80
  label: prof_tailoring80
  note: Per craft: 3 Wool Cloth. Planning crafts: 37 for this band (estimate). Craft in small batches; stop at 80. Keep all 37 bolts. Keep about 37 Bolt of Woolen Cloth for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Woolen Cape." when skill "Tailoring" < 95
  label: prof_tailoring95
  note: Per craft: 1 Bolt of Woolen Cloth + 1 Fine Thread. Planning crafts: 22 for this band (estimate). Craft in small batches; stop at 95.

step "Make Double-stitched Woolen Shoulders." when skill "Tailoring" < 100
  label: prof_tailoring100
  note: Per craft: 3 Bolt of Woolen Cloth + 2 Fine Thread. Planning crafts: 5 for this band (estimate). Craft in small batches; stop at 100.

step "Make Bolt of Silk Cloth." when skill "Tailoring" < 120
  label: prof_tailoring120
  note: Per craft: 4 Silk Cloth. Planning crafts: 55 for this band (estimate). Craft in small batches; stop at 120. Extra bolts will be needed for later silk recipes. Keep about 203 Bolt of Silk Cloth for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Azure Silk Hood." when skill "Tailoring" < 125
  label: prof_tailoring125
  note: Per craft: 2 Bolt of Silk Cloth + 2 Blue Dye + 1 Fine Thread. Planning crafts: 5 for this band (estimate). Craft in small batches; stop at 125.

step "Make Small Silk Pack." when skill "Tailoring" < 140
  label: prof_tailoring140
  note: Per craft: 3 Bolt of Silk Cloth + 2 Heavy Leather + 3 Fine Thread. Planning crafts: 15 for this band (estimate). Craft in small batches; stop at 140. Buy or make extra Silk Bolts as needed; check the small pack recipe with the trainer.

step "Train Expert Tailoring with Josef Gregorian." when skill "Tailoring" >= 140 and skill "Tailoring" < 151
  label: prof_tailoringExpert
  goto "Undercity" 70.76 30.69 radius=20 optional
  note: Requires skill 125 and character level 20. Confirm the new cap is 225 before advancing. If not eligible, pause here.

step "Make Bolt of Mageweave." when skill "Tailoring" < 150
  label: prof_tailoring150
  note: Per craft: 5 Mageweave Cloth. Planning crafts: 23 for this band (estimate). Craft in small batches; stop at 150. Make extra as needed for leggings and shoulders. Keep about 59 Bolt of Mageweave for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Crimson Silk Vest." when skill "Tailoring" < 171
  label: prof_tailoring171
  note: Per craft: 4 Bolt of Silk Cloth + 2 Red Dye + 2 Fine Thread. Planning crafts: 21 for this band (estimate). Craft in small batches; stop at 171. The listed craft count is a lower bound; keep spare ingredients for yellow or green skill-ups.

step "Make Crimson Silk Pantaloons." when skill "Tailoring" < 185
  label: prof_tailoring185
  note: Per craft: 4 Bolt of Silk Cloth + 2 Red Dye + 2 Silken Thread. Planning crafts: 16 for this band (estimate). Craft in small batches; stop at 185.

step "Make Black Mageweave Leggings. Buy Rune Thread before leaving town." when skill "Tailoring" < 200
  label: prof_tailoring200
  note: Per craft: 2 Bolt of Mageweave + 3 Silken Thread. Planning crafts: 22 for this band (estimate). Craft in small batches; stop at 200.

step "Train Artisan Tailoring with Daryl Stack." when skill "Tailoring" >= 200 and skill "Tailoring" < 226
  label: prof_tailoringArtisan
  goto "Hillsbrad Foothills" 63.75 20.78 radius=20 optional
  note: Requires skill 200 and character level 35. Confirm the new cap is 300 before advancing. If not eligible, pause here.

step "Make Black Mageweave Shoulders." when skill "Tailoring" < 205
  label: prof_tailoring205
  note: Per craft: 3 Bolt of Mageweave + 2 Heavy Silken Thread. Planning crafts: 5 for this band (estimate). Craft in small batches; stop at 205.

step "Make Bolt of Runecloth." when skill "Tailoring" < 215
  label: prof_tailoring215
  note: Per craft: 5 Runecloth. Planning crafts: 23 for this band (estimate). Craft in small batches; stop at 215. Make more bolts as needed for all later cloth gear. Keep about 747 Bolt of Runecloth for later steps in a full 1–300 route; make or buy any shortfall even after this target is met. Train this recipe at the Artisan trainer (Timothy Worthington or Daryl Stack). If not offered, continue Black Mageweave Shoulders to 215 (3 Bolt of Mageweave + 2 Heavy Silken Thread per craft), and buy extra Runecloth bolts.

step "Make Runecloth Belt." when skill "Tailoring" < 240
  label: prof_tailoring240
  note: Per craft: 3 Bolt of Runecloth + 1 Rune Thread. Planning crafts: 34 for this band (estimate). Craft in small batches; stop at 240. Artisan cap must be 300 before exceeding 225.

step "Buy Pattern: Runecloth Gloves from Qia." when skill "Tailoring" >= 240 and skill "Tailoring" < 260
  label: prof_buy_tailoring250
  optional
  goto "Winterspring" 61.17 37.20 radius=20 optional
  note: Limited stock. Skip if known. This pattern is bind on pickup; buy with the actual tailor. If sold out, check the vendor again; Brightcloth Cloak is an alternate if the tradable pattern is available.

step "Make Runecloth Gloves. Check Qia in Everlook for the pattern." when skill "Tailoring" < 250
  label: prof_tailoring250
  note: Per craft: 4 Bolt of Runecloth + 4 Rugged Leather + 1 Rune Thread. Planning crafts: 11 for this band (estimate). Craft in small batches; stop at 250. Buy the pattern from Qia in Everlook; bring Rugged Leather as well as cloth.

step "Optional: ask Kal'tinzan about Threading a Solution." when level >= 54 and zone is "Mount Hyjal" and skill "Tailoring" >= 250 and skill "Tailoring" < 280
  label: prof_optional_tailoringcuffs
  optional
  goto "Mount Hyjal" 13.71 52.70 radius=20 optional
  note: Horde only. If offered after Blight No More and Final Death, turn in 6 Bolt of Runecloth for the bind-on-pickup Cuffs pattern. Otherwise skip; use Runecloth Gloves to 260 and acquire Runecloth Shoulders.

step "Choose a late Tailoring pattern before traveling." when skill "Tailoring" >= 250 and skill "Tailoring" < 280
  label: prof_buy_tailoring280
  optional
  note: Pexmit is a rare wandering recipe vendor in Dae'gun, Mount Hyjal. Pattern: Runecloth Cuffs is bind on pickup; do not assume he is at a single coordinate. If unavailable, use the tradable Runecloth Shoulders pattern and make Runecloth Gloves to 260.

step "Make Runecloth Cuffs or Runecloth Gloves followed by Runecloth Shoulders." when skill "Tailoring" < 280
  label: prof_tailoring280
  note: Per craft: 5 Bolt of Runecloth + 1 Ironweb Spider Silk + 1 Rune Thread. Planning crafts: 39 for this band (estimate). Craft in small batches; stop at 280. Runecloth Cuffs; alternative Gloves to 260, then Shoulders (7 Bolt of Runecloth + 2 Ironweb Spider Silk + 4 Rugged Leather + 1 Rune Thread). Runecloth Cuffs are an optional Forever pattern from Pexmit in Mount Hyjal; if unavailable, continue Gloves to 260, then use Shoulders. The Shoulders pattern is a world drop; check the Auction House. If neither Cuffs nor Shoulders is obtainable, stop buying materials until a usable pattern is secured. Runecloth Headband (learn 250, grey 295) or Frostweave Robe/Tunic (learn 255, grey 300) are alternate world-drop patterns; check availability and materials.

step "Make Runecloth Shoulders. Obtain the pattern before buying cloth." when skill "Tailoring" < 300
  label: prof_tailoring300
  note: Per craft: 7 Bolt of Runecloth + 2 Ironweb Spider Silk + 4 Rugged Leather + 1 Rune Thread. Planning crafts: 58 for this band (estimate). Craft in small batches; stop at 300. World-drop pattern. Alternative Wizardweave Turban: 6 Bolt of Runecloth + 4 Dream Dust + 1 Star Ruby + 1 Rune Thread. Obtain Pattern: Runecloth Shoulders before the final stretch; bring Runecloth Bolts, Ironweb Spider Silk, Rugged Leather and Rune Thread.

step "Tailoring is at 300." when skill "Tailoring" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Horde leveling guide from the guide list.
]])
