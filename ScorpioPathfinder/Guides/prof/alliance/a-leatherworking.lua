ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97969 "Camping 101: Leatherworking"
  quest 96031 "Camping 101: Leatherworking"
  quest 97922 "Camping 101: Leatherworking"
  quest 97946 "Camping 101: Leatherworking"

guide a-leatherworking
title: Leatherworking (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "Leatherworking • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Rested XP. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. A new rank must be trained before crossing its cap. Keep intermediate crafting components for later recipes. If starting mid-route, make or buy missing components and required tools or rods.

step "Train Leatherworking with Indari Sunseam in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Leatherworking" < 1
  label: prof_skyleatherworking
  goto "Zephras Isle" 44.6 44.6 radius=20 optional
  note: Follow your Alliance Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: Leatherworking] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "Leatherworking" >= 1 and quest 97969 is not active and quest 97969 is not completed
  label: prof_accept97969
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 97969
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 Leatherworking for Camping 101." when quest 97969 is active and quest 97969 is not complete
  label: prof_finish97969
  complete 97969
  note: Convert scraps into Light Leather or make Light Armor Kits.

step "TURN IN [Camping 101: Leatherworking] to Indari Sunseam in Shen'dar Village." when quest 97969 is active and quest 97969 is complete
  label: prof_turnin97969
  goto "Zephras Isle" 44.6 44.6 radius=20 optional
  turnin 97969

step "Learn Apprentice Leatherworking from a local trainer." when skill "Leatherworking" < 1 and zone is not "Zephras Isle"
  label: prof_learnleatherworking
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Leatherworking] from Eric Brighthammer." when zone is "Dun Morogh" and race is not skyborne and quest 96608 is completed and level >= 4 and skill "Leatherworking" >= 1 and quest 96031 is not active and quest 96031 is not completed
  label: prof_accept96031
  optional
  goto "Dun Morogh" 46.7 53.9 radius=20 optional
  accept 96031
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Leatherworking to 20 for Camping 101." when quest 96031 is active and quest 96031 is not complete
  label: prof_finish96031
  complete 96031
  note: Convert scraps into Light Leather or make Light Armor Kits.

step "TURN IN [Camping 101: Leatherworking] to Gretta Finespindle." when quest 96031 is active and quest 96031 is complete
  label: prof_turnin96031
  goto "Ironforge" 38.81 32.85 radius=20 optional
  turnin 96031
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Leatherworking] from Sam Sarsaparilla." when zone is "Elwynn Forest" and race is not skyborne and quest 95998 is completed and level >= 4 and skill "Leatherworking" >= 1 and quest 97922 is not active and quest 97922 is not completed
  label: prof_accept97922
  optional
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 97922
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Leatherworking to 20 for Camping 101." when quest 97922 is active and quest 97922 is not complete
  label: prof_finish97922
  complete 97922
  note: Convert scraps into Light Leather or make Light Armor Kits.

step "TURN IN [Camping 101: Leatherworking] to Adele Fielder." when quest 97922 is active and quest 97922 is complete
  label: prof_turnin97922
  goto "Elwynn Forest" 46.39 62.04 radius=20 optional
  turnin 97922
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Leatherworking] from Lyreena Duskblade." when zone is "Teldrassil" and race is not skyborne and quest 96606 is completed and level >= 4 and skill "Leatherworking" >= 1 and quest 97946 is not active and quest 97946 is not completed
  label: prof_accept97946
  optional
  goto "Teldrassil" 57.6 56.6 radius=20 optional
  accept 97946
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Leatherworking to 20 for Camping 101." when quest 97946 is active and quest 97946 is not complete
  label: prof_finish97946
  complete 97946
  note: Convert scraps into Light Leather or make Light Armor Kits.

step "TURN IN [Camping 101: Leatherworking] to Nadyia Maneweaver." when quest 97946 is active and quest 97946 is complete
  label: prof_turnin97946
  goto "Teldrassil" 41.88 49.44 radius=20 optional
  turnin 97946
  note: Use the quest marker for the trainer.

step "Make Light Leather from scraps or Light Armor Kit." when skill "Leatherworking" < 30
  label: prof_leatherworking30
  note: Per craft: 3 Ruined Leather Scraps. Planning crafts: 35 for this band (estimate). Craft in small batches; stop at 30. Light Leather conversion; Light Armor Kit uses 1 Light Leather if needed. Keep about 282 Light Leather for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Cured Light Hide or Light Armor Kit." when skill "Leatherworking" < 40
  label: prof_leatherworking40
  note: Per craft: 1 Light Hide + 1 Salt. Planning crafts: 10 for this band (estimate). Craft in small batches; stop at 40. Make Cured Light Hide for the pants later. Retain 10; if no hides, use Light Armor Kit (1 Light Leather) and make gloves to 80. Keep about 10 Cured Light Hide for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Embossed Leather Gloves." when skill "Leatherworking" < 70
  label: prof_leatherworking70
  note: Per craft: 3 Light Leather + 2 Coarse Thread. Planning crafts: 30 for this band (estimate). Craft in small batches; stop at 70. Save surplus leather before visiting the next trainer.

step "Train Journeyman Leatherworking with Simon Tanner in Stormwind." when skill "Leatherworking" >= 70 and skill "Leatherworking" < 76
  label: prof_leatherworkingJourneyman
  goto "Stormwind City" 71.67 63.01 radius=20 optional
  note: Requires skill 50 and character level 10. Confirm the new cap is 150 before advancing. If not eligible, pause here.

step "Make Embossed Leather Pants." when skill "Leatherworking" < 80
  label: prof_leatherworking80
  note: Per craft: 1 Cured Light Hide + 6 Light Leather + 2 Coarse Thread. Planning crafts: 10 for this band (estimate). Craft in small batches; stop at 80. If short of hides, continue Embossed Leather Gloves (3 Light Leather + 2 Coarse Thread) to 80.

step "Make Cured Medium Hide. Keep the hides." when skill "Leatherworking" < 95
  label: prof_leatherworking95
  note: Per craft: 1 Medium Hide + 1 Salt. Planning crafts: 20 for this band (estimate). Craft in small batches; stop at 95. Keep 20 cured hides. Keep about 20 Cured Medium Hide for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Fine Leather Belt. Save the belts." when skill "Leatherworking" < 105
  label: prof_leatherworking105
  note: Per craft: 6 Light Leather + 2 Coarse Thread. Planning crafts: 22 for this band (estimate). Craft in small batches; stop at 105. Retain 20 belts. Keep about 20 Fine Leather Belt for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Dark Leather Belt." when skill "Leatherworking" < 125
  label: prof_leatherworking125
  note: Per craft: 1 Fine Leather Belt + 1 Cured Medium Hide + 2 Fine Thread + 1 Gray Dye. Planning crafts: 20 for this band (estimate). Craft in small batches; stop at 125.

step "Make Heavy Leather." when skill "Leatherworking" < 130
  label: prof_leatherworking130
  note: Per craft: 5 Medium Leather. Planning crafts: 8 for this band (estimate). Craft in small batches; stop at 130. Keep about 400 Heavy Leather for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Cured Heavy Hide. Save the hides." when skill "Leatherworking" < 143
  label: prof_leatherworking143
  note: Per craft: 1 Heavy Hide + 3 Salt. Planning crafts: 25 for this band (estimate). Craft in small batches; stop at 143. Save cured hides. Keep about 15 Cured Heavy Hide for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Hillman's Leather Gloves." when skill "Leatherworking" < 150
  label: prof_leatherworking150
  note: Per craft: 14 Medium Leather + 4 Fine Thread. Planning crafts: 8 for this band (estimate). Craft in small batches; stop at 150.

step "Train Expert Leatherworking with Telonis." when skill "Leatherworking" >= 150 and skill "Leatherworking" < 151
  label: prof_leatherworkingExpert
  goto "Darnassus" 64.43 21.54 radius=20 optional
  note: Requires skill 125 and character level 20. Confirm the new cap is 225 before advancing. If not eligible, pause here.

step "Optional: buy Pattern: Barbaric Leggings if Heavy Hides are scarce." when zone is "Ashenvale" and skill "Leatherworking" >= 145 and skill "Leatherworking" < 165
  label: prof_alt_leatherworkingleggings
  optional
  goto "Ashenvale" 34.79 49.84 radius=20 optional
  note: Per craft: 10 Heavy Leather + 1 Moss Agate + 2 Fine Thread. Use this instead of Barbaric Shoulders if needed.

step "Make Barbaric Shoulders." when skill "Leatherworking" < 165
  label: prof_leatherworking165
  note: Per craft: 8 Heavy Leather + 1 Cured Heavy Hide + 2 Fine Thread. Planning crafts: 15 for this band (estimate). Craft in small batches; stop at 165. No Cured Heavy Hide? Pattern: Barbaric Leggings from Lardan (Ashenvale, Alliance) or Jandia (Thousand Needles, Horde); 10 Heavy Leather + 1 Moss Agate + 2 Fine Thread per craft.

step "Make Barbaric Harness. Bring Iron Buckles." when skill "Leatherworking" < 185
  label: prof_leatherworking185
  note: Per craft: 14 Heavy Leather + 2 Fine Thread + 1 Iron Buckle. Planning crafts: 20 for this band (estimate). Craft in small batches; stop at 185. Alternative 165-175 Guardian Gloves: 4 Heavy Leather + 1 Cured Heavy Hide + 1 Silken Thread. Guardian Gloves can continue all the way to 185 if you have enough Cured Heavy Hide; skip buying Iron Buckles then.

step "Make Nightscape Headband." when skill "Leatherworking" < 205
  label: prof_leatherworking205
  note: Per craft: 5 Thick Leather + 2 Silken Thread. Planning crafts: 22 for this band (estimate). Craft in small batches; stop at 205.

step "Train Artisan Leatherworking with Drakk Stonehand." when skill "Leatherworking" >= 205 and skill "Leatherworking" < 226
  label: prof_leatherworkingArtisan
  goto "The Hinterlands" 13.39 43.48 radius=20 optional
  note: Requires skill 200 and character level 35. Confirm the new cap is 300 before advancing. If not eligible, pause here.

step "Make Nightscape Pants." when skill "Leatherworking" < 235
  label: prof_leatherworking235
  note: Per craft: 14 Thick Leather + 4 Silken Thread. Planning crafts: 36 for this band (estimate). Craft in small batches; stop at 235. Learn from Artisan trainer before crafting past 225. Learn Nightscape Pants at the Artisan trainer before leaving.

step "Buy Pattern: Wicked Leather Gauntlets from Leonard Porter." when skill "Leatherworking" >= 235 and skill "Leatherworking" < 265
  label: prof_buy_leatherworking265
  optional
  goto "Western Plaguelands" 43.09 84.30 radius=20 optional
  note: Bind on pickup. Skip if you have Blue Suede Shoes pattern from the Auction House.

step "Make Wicked Leather Gauntlets or Blue Suede Shoes. Obtain the pattern first." when skill "Leatherworking" < 265
  label: prof_leatherworking265
  note: Per craft: 8 Rugged Leather + 1 Black Dye + 1 Rune Thread. Planning crafts: 36 for this band (estimate). Craft in small batches; stop at 265. Wicked Leather Gauntlets; Blue Suede Shoes use Blue Dye instead if the drop pattern is available. Only use Blue Suede Shoes or Wicked Leather Gauntlets after learning the pattern.

step "Buy Pattern: Runic Leather Headband from Jase Farlane." when skill "Leatherworking" >= 265 and skill "Leatherworking" < 300
  label: prof_buy_leatherworking300
  optional
  goto "Eastern Plaguelands" 70.88 48.05 radius=20 optional
  note: Learn at 265; skip if already known.

step "Make Runic Leather Headband. Check Jase Farlane at Light's Hope Chapel for the pattern." when skill "Leatherworking" < 300
  label: prof_leatherworking300
  note: Per craft: 14 Rugged Leather + 10 Runecloth + 1 Rune Thread. Planning crafts: 49 for this band (estimate). Craft in small batches; stop at 300. Learn the Runic Leather Headband pattern first. Stock Rugged Leather, Runecloth and Rune Thread; alternate patterns may be cheaper, but check their requirements.

step "Leatherworking is at 300." when skill "Leatherworking" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Alliance leveling guide from the guide list.
]])
