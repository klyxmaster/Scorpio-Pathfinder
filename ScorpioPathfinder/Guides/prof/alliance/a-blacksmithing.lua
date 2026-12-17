ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97964 "Camping 101: Blacksmithing"
  quest 96044 "Camping 101: Blacksmithing"
  quest 97916 "Camping 101: Blacksmithing"
  quest 97939 "Camping 101: Blacksmithing"

guide a-blacksmithing
title: Blacksmithing (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "Blacksmithing • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • Strength. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. A new rank must be trained before crossing its cap. Keep intermediate crafting components for later recipes. If starting mid-route, make or buy missing components and required tools or rods.

step "Train Blacksmithing with Aedi Thriceforged in Shen'dar Village." when race is skyborne and zone is "Zephras Isle" and skill "Blacksmithing" < 1
  label: prof_skyblacksmithing
  goto "Zephras Isle" 44.8 44.4 radius=20 optional
  note: Follow your Alliance Skyborne guide to Raan Wildwind for The Great Outdoors.

step "ACCEPT [Camping 101: Blacksmithing] from Raan Wildwind." when race is skyborne and zone is "Zephras Isle" and level >= 4 and quest 96101 is completed and skill "Blacksmithing" >= 1 and quest 97964 is not active and quest 97964 is not completed
  label: prof_accept97964
  optional
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 97964
  note: Only take this if offered. Skip if your camp introduction was elsewhere.

step "Reach 20 Blacksmithing for Camping 101." when quest 97964 is active and quest 97964 is not complete
  label: prof_finish97964
  complete 97964
  note: Make Rough Sharpening Stones at an anvil.

step "TURN IN [Camping 101: Blacksmithing] to Aedi Thriceforged in Shen'dar Village." when quest 97964 is active and quest 97964 is complete
  label: prof_turnin97964
  goto "Zephras Isle" 44.8 44.4 radius=20 optional
  turnin 97964

step "Learn Apprentice Blacksmithing from a local trainer." when skill "Blacksmithing" < 1 and zone is not "Zephras Isle"
  label: prof_learnblacksmithing
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Blacksmithing] from Eric Brighthammer." when zone is "Dun Morogh" and race is not skyborne and quest 96608 is completed and level >= 4 and skill "Blacksmithing" >= 1 and quest 96044 is not active and quest 96044 is not completed
  label: prof_accept96044
  optional
  goto "Dun Morogh" 46.7 53.9 radius=20 optional
  accept 96044
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Blacksmithing to 20 for Camping 101." when quest 96044 is active and quest 96044 is not complete
  label: prof_finish96044
  complete 96044
  note: Make Rough Sharpening Stones at an anvil.

step "TURN IN [Camping 101: Blacksmithing] to Tognus Flintfire or Groum Stonebeard." when quest 96044 is active and quest 96044 is complete
  label: prof_turnin96044
  goto "Dun Morogh" 45.34 51.94 radius=20 optional
  turnin 96044
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Blacksmithing] from Sam Sarsaparilla." when zone is "Elwynn Forest" and race is not skyborne and quest 95998 is completed and level >= 4 and skill "Blacksmithing" >= 1 and quest 97916 is not active and quest 97916 is not completed
  label: prof_accept97916
  optional
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 97916
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Blacksmithing to 20 for Camping 101." when quest 97916 is active and quest 97916 is not complete
  label: prof_finish97916
  complete 97916
  note: Make Rough Sharpening Stones at an anvil.

step "TURN IN [Camping 101: Blacksmithing] to Smith Argus." when quest 97916 is active and quest 97916 is complete
  label: prof_turnin97916
  goto "Elwynn Forest" 41.70 65.54 radius=20 optional
  turnin 97916
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Blacksmithing] from Lyreena Duskblade." when zone is "Teldrassil" and race is not skyborne and quest 96606 is completed and level >= 4 and skill "Blacksmithing" >= 1 and quest 97939 is not active and quest 97939 is not completed
  label: prof_accept97939
  optional
  goto "Teldrassil" 57.6 56.6 radius=20 optional
  accept 97939
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Blacksmithing to 20 for Camping 101." when quest 97939 is active and quest 97939 is not complete
  label: prof_finish97939
  complete 97939
  note: Make Rough Sharpening Stones at an anvil.

step "TURN IN [Camping 101: Blacksmithing] to Elisa Steelhand." when quest 97939 is active and quest 97939 is complete
  label: prof_turnin97939
  goto "Darkshore" 38.11 41.06 radius=20 optional
  turnin 97939
  note: Use the quest marker for the trainer.

step "Make Rough Sharpening Stone." when skill "Blacksmithing" < 25
  label: prof_blacksmithing25
  note: Per craft: 1 Rough Stone. Planning crafts: 30 for this band (estimate). Craft in small batches; stop at 25.

step "Make Rough Grinding Stone. Keep grinding stones for gear." when skill "Blacksmithing" < 75
  label: prof_blacksmithing75
  note: Per craft: 2 Rough Stone. Planning crafts: 84 for this band (estimate). Craft in small batches; stop at 75.

step "Train Journeyman Blacksmithing with Rotgath Stonebeard in Ironforge." when skill "Blacksmithing" >= 75 and skill "Blacksmithing" < 76
  label: prof_blacksmithingJourneyman
  goto "Ironforge" 52.35 42.53 radius=20 optional
  note: Requires skill 50 and character level 10. Confirm the new cap is 150 before advancing. If not eligible, pause here.

step "Make Coarse Grinding Stone." when skill "Blacksmithing" < 84
  label: prof_blacksmithing84
  note: Per craft: 2 Coarse Stone. Planning crafts: 60 for this band (estimate). Craft in small batches; stop at 84. Keep the grinding stones for later gear. Do not discard when the skill target is reached. Forever hotfix: skill-ups remain possible through 89 (grey at 90). Keep about 60 Coarse Grinding Stone for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Rough Bronze Leggings." when skill "Blacksmithing" < 95
  label: prof_blacksmithing95
  note: Per craft: 6 Bronze Bar. Planning crafts: 11 for this band (estimate). Craft in small batches; stop at 95.

step "Make Patterned Bronze Bracers." when skill "Blacksmithing" < 100
  label: prof_blacksmithing100
  note: Per craft: 5 Bronze Bar + 2 Coarse Grinding Stone. Planning crafts: 5 for this band (estimate). Craft in small batches; stop at 100.

step "Make Heavy Grinding Stone." when skill "Blacksmithing" < 115
  label: prof_blacksmithing115
  note: Per craft: 3 Heavy Stone. Planning crafts: 30 for this band (estimate). Craft in small batches; stop at 115. Keep 30 Heavy Grinding Stone for bracers. Keep about 30 Heavy Grinding Stone for later steps in a full 1–300 route; make or buy any shortfall even after this target is met. If Heavy Grinding Stone is not taught locally, try the higher-rank trainer; Rough Bronze Leggings (6 Bronze Bar) can bridge to 115. Buy or make the grinding stones for later.

step "Make Patterned Bronze Bracers." when skill "Blacksmithing" < 126
  label: prof_blacksmithing126
  note: Per craft: 5 Bronze Bar + 2 Coarse Grinding Stone. Planning crafts: 11 for this band (estimate). Craft in small batches; stop at 126. The listed craft count is a lower bound; keep spare ingredients for yellow or green skill-ups.

step "Make Silvered Bronze Boots." when skill "Blacksmithing" < 136
  label: prof_blacksmithing136
  note: Per craft: 6 Bronze Bar + 1 Silver Bar + 2 Coarse Grinding Stone. Planning crafts: 10 for this band (estimate). Craft in small batches; stop at 136. The listed craft count is a lower bound; keep spare ingredients for yellow or green skill-ups.

step "Make Silvered Bronze Gauntlets." when skill "Blacksmithing" < 140
  label: prof_blacksmithing140
  note: Per craft: 8 Bronze Bar + 1 Silver Bar + 2 Coarse Grinding Stone. Planning crafts: 4 for this band (estimate). Craft in small batches; stop at 140.

step "Train Expert Blacksmithing with Bengus Deepforge." when skill "Blacksmithing" >= 140 and skill "Blacksmithing" < 151
  label: prof_blacksmithingExpert
  goto "Ironforge" 52.55 41.46 radius=20 optional
  note: Requires skill 125 and character level 20. Confirm the new cap is 225 before advancing. If not eligible, pause here.

step "Make Green Iron Bracers." when skill "Blacksmithing" < 175
  label: prof_blacksmithing175
  note: Per craft: 6 Iron Bar + 1 Green Dye. Planning crafts: 40 for this band (estimate). Craft in small batches; stop at 175.

step "Make Solid Grinding Stone." when skill "Blacksmithing" < 180
  label: prof_blacksmithing180
  note: Per craft: 4 Solid Stone. Planning crafts: 8 for this band (estimate). Craft in small batches; stop at 180. Keep about 15 Solid Grinding Stone for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Solid Sharpening Stone." when skill "Blacksmithing" < 185
  label: prof_blacksmithing185
  note: Per craft: 1 Solid Stone. Planning crafts: 28 for this band (estimate). Craft in small batches; stop at 185. Use extra Solid Stone; avoid buying large batches after this turns green.

step "Make Golden Scale Bracers." when skill "Blacksmithing" < 195
  label: prof_blacksmithing195
  note: Per craft: 5 Steel Bar + 2 Heavy Grinding Stone. Planning crafts: 15 for this band (estimate). Craft in small batches; stop at 195.

step "Make Mithril Plate Pants." when skill "Blacksmithing" < 210
  label: prof_blacksmithing210
  note: Per craft: 12 Mithril Bar. Planning crafts: 17 for this band (estimate). Craft in small batches; stop at 210.

step "Train Artisan Blacksmithing with Brikk Keencraft." when skill "Blacksmithing" >= 210 and skill "Blacksmithing" < 226
  label: prof_blacksmithingArtisan
  goto "Stranglethorn Vale" 28.99 75.55 radius=20 optional
  note: Requires skill 200 and character level 35. Confirm the new cap is 300 before advancing. If not eligible, pause here.

step "Make Heavy Mithril Axe." when skill "Blacksmithing" < 215
  label: prof_blacksmithing215
  note: Per craft: 12 Mithril Bar + 2 Citrine + 1 Solid Grinding Stone + 4 Heavy Leather. Planning crafts: 6 for this band (estimate). Craft in small batches; stop at 215.

step "Make Mithril Coif." when skill "Blacksmithing" < 225
  label: prof_blacksmithing225
  note: Per craft: 10 Mithril Bar + 6 Mageweave Cloth. Planning crafts: 10 for this band (estimate). Craft in small batches; stop at 225. Learn Mithril Coif from Brikk Keencraft while training Artisan. If unavailable, Steel Plate Helm (14 Steel Bar + 1 Solid Grinding Stone) or a known Mithril Spurs pattern (4 Mithril Bar + 3 Solid Grinding Stone) can reach 225.

step "Make Dense Sharpening Stone." when skill "Blacksmithing" < 235
  label: prof_blacksmithing235
  note: Per craft: 1 Dense Stone. Planning crafts: 16 for this band (estimate). Craft in small batches; stop at 235. Learn this from Brikk at 225 (observed in current Forever trainer records). If unavailable, use Plans: Thorium Belt (12 Thorium Bar + 4 Red Power Crystal, learn 225); or extend already learned Mithril Coif to 235.

step "Make Big Black Mace." when skill "Blacksmithing" < 240
  label: prof_blacksmithing240
  note: Per craft: 16 Mithril Bar + 1 Black Pearl + 4 Shadowgem + 1 Solid Grinding Stone + 2 Thick Leather. Planning crafts: 9 for this band (estimate). Craft in small batches; stop at 240. Heavy Mithril Boots alternative: 14 Mithril Bar + 4 Thick Leather per craft. If short of black pearls, continue known Thorium Belt from 225 or Mithril Coif until 240.

step "Optional: buy Ebon Shiv or Ornate Thorium Handaxe plans from Magnus Frostwake." when item 13544 >= 1 and skill "Blacksmithing" >= 230 and skill "Blacksmithing" < 275
  label: prof_alt_blacksmithingmagnus
  optional
  goto "Western Plaguelands" 68.02 77.52 radius=20 optional
  note: Equip Spectral Essence to see the ghost. Ebon Shiv learns at 230; handaxe at 250. Skip if other plans are already known.

step "Acquire Plans: Radiant Belt or Plans: Thorium Bracers." when skill "Blacksmithing" >= 235 and skill "Blacksmithing" < 255
  label: prof_buy_blacksmithing255
  optional
  note: World-drop plans are tradable. Buy on the Auction House before buying bars. Radiant Belt can be learned at 235, Thorium Bracers at 230. If unavailable, check the vendor plans in your capital or wait until you can acquire a plan that gives skill up to 255. Do not try to obtain Imperial Plate plans at this skill.

step "Make Radiant Belt or Thorium Bracers." when skill "Blacksmithing" < 255
  label: prof_blacksmithing255
  note: Radiant Belt: 10 Thorium Bar + 2 Heart of Fire per craft; about 15 crafts from 240 to 255. Thorium Bracers alternative: 12 Thorium Bar + 4 Blue Power Crystal per craft, with random skill gains after 250. Stop at 255. If the world-drop plans are unavailable and you already have Spectral Essence from Scholomance, Magnus Frostwake sells Ebon Shiv plans (learn 230, 12 Mithril Bar + 6 Truesilver Bar + 2 Star Ruby + 1 Solid Grinding Stone + 2 Thick Leather) and Ornate Thorium Handaxe plans (learn 250). Do not plan on seeing the ghost without the trinket.

step "Acquire Plans: Thorium Boots or use an eligible Radiant pattern." when skill "Blacksmithing" >= 255 and skill "Blacksmithing" < 275
  label: prof_buy_blacksmithing265
  optional
  note: Thorium Boots are a tradable world-drop pattern learned at 255. Radiant Belt can still give points through 265 if you have not acquired the Boots.

step "Make Thorium Boots or continue an eligible Radiant recipe." when skill "Blacksmithing" < 265
  label: prof_blacksmithing265
  note: Thorium Boots: 20 Thorium Bar + 8 Rugged Leather + 4 Green Power Crystal per craft, about 10 crafts from 255. Radiant Belt: 10 Thorium Bar + 2 Heart of Fire, yellow after 255. Stop at 265. Radiant Belt remains eligible to 265; if you own Thorium Belt, it can reach 265 as well. Confirm pattern availability before purchasing Thorium.

step "Optional: obtain Imperial Plate plans from Derotain Mudsipper." when level >= 50 and skill "Blacksmithing" >= 265 and skill "Blacksmithing" < 300
  label: prof_imperialplans
  optional
  goto "Tanaris" 51.38 28.67 radius=20 optional
  note: Only use the Imperial Plate alternative if you want these plans. Accept and turn in A Blue Light Bargain (7652) first. Then Imperial Plate Bracer (7655, 20 Thorium Bar), Boots (7654, 40 Thorium Bar), Leggings (7658, 60 Thorium Bar). Confirm quantities in the quest log. Learn the reward plans; skip this trip if using Thorium Boots and Thorium Leggings.

step "Make Thorium Boots to 275." when skill "Blacksmithing" < 275
  label: prof_blacksmithing275
  note: Per craft: 20 Thorium Bar + 8 Rugged Leather + 4 Green Power Crystal. About 10 crafts from 265. If you learned Imperial Plate Bracers, each uses 20 Thorium Bar + 1 Star Ruby; expect additional crafts when yellow.

step "Acquire Plans: Thorium Leggings." when skill "Blacksmithing" >= 275 and skill "Blacksmithing" < 300
  label: prof_buy_blacksmithing300
  optional
  note: World-drop plan; learn at 275. If unavailable, use a learned Imperial Plate Boots and Leggings or Radiant Boots and Leggings combination as described in the next step.

step "Make Thorium Leggings or the eligible Imperial Plate alternatives." when skill "Blacksmithing" < 300
  label: prof_blacksmithing300
  note: Thorium Leggings: 26 Thorium Bar + 4 Red Power Crystal per craft. Budget about 27-32 from 275; stop at 300. Imperial Plate Boots until 290: 34 Thorium Bar + 1 Star Ruby + 1 Aquamarine. Imperial Plate Leggings from 290: 44 Thorium Bar + 2 Star Ruby. Radiant Boots until 290: 14 Thorium Bar + 4 Heart of Fire; Radiant Leggings from 290: 20 Thorium Bar + 4 Heart of Fire. Check learned patterns before buying materials.

step "Blacksmithing is at 300." when skill "Blacksmithing" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Alliance leveling guide from the guide list.
]])
