ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 78830 "Terror of the Desert Skies"
  quest 3451 "Signal for Pickup"
  quest 3450 "An Easy Pickup"
  quest 3449 "Arcane Runes"
  quest 3448 "Passing the Burden"
  quest 97617 "Safety Checks"
  quest 98824 "Prehistoric Prism"
  quest 1467 "Reagents for Reclaimers Inc."
  quest 1137 "News for Fizzle"
  quest 1108 "Indurium"
  quest 1106 "Martek the Exiled"
  quest 2418 "Power Stones"
  quest 1360 "Reclaimed Treasures"
  quest 709 "Solution to Doom"
  quest 727 "To Ironforge for Yagyin's Digest"
  quest 95799 "Findings for the Explorer's League"
  quest 554 "Stormpike's Deciphering"
  quest 7722 "What the Flux?"
  quest 4450 "Ledger from Tanaris"
  quest 4449 "Caught!"
  quest 3368 "Suntara Stones"
  quest 3367 "Suntara Stones"
  zone 1432 "Loch Modan"
  zone 1425 "The Hinterlands"
  zone 1418 "Badlands"
  zone 1455 "Ironforge"
  zone 1427 "Searing Gorge"
  quest 3441 "Divine Retribution"
  quest 3442 "The Flawless Flame"
  quest 3443 "Forging the Shaft"
  quest 4451 "The Key to Freedom"
  quest 7723 "Curse These Fat Fingers"
  quest 7724 "Fiery Menace!"
  quest 7727 "Incendosaurs? Whateverosaur is More Like It"
  quest 7728 "STOLEN: Smithing Tuyere and Lookout's Spyglass"
  quest 7729 "JOB OPPORTUNITY: Culling the Competition"

guide a-30-searing-gorge
title: Chapter 30: Searing Gorge (44-47)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 44-47
version: 14
next: a-31-tanaris-ungoro

step "Meet Guthrum Thunderfist at Aerie Peak." when zone is "The Hinterlands"
  label: book1453_fp
  goto "The Hinterlands" 11.1 46.2 radius=20

step "FLY to Ironforge."
  label: book1453
  requires: book1453_fp
  fly "Ironforge" when zone is not "Ironforge"
  enter "Ironforge"
  note: Bring 15 Silk Cloth from Ironforge for Caught!

step "TURN IN [Stormpike's Deciphering] to Prospector Stormpike." when quest 554 is active
  label: qc_return_554
  goto "Ironforge" 74.6 11.7 radius=20 optional
  turnin 554

step "Reclaimed Treasures is an optional Uldaman dungeon quest." when quest 1360 is active and quest 1360 is not complete
  label: spf30_1360_accept
  optional
  note: Skip the dungeon on the solo route. If independently completed, turn in on the next Ironforge visit.

step "TURN IN [Findings for the Explorer's League] to Historian Karnik." when game is forever and quest 95799 is active and quest 95799 is complete
  label: qc_return_95799
  goto "Ironforge" 77.3 11.6 radius=20 optional
  turnin 95799

step "TURN IN [Reagents for Reclaimers Inc.] to Roetten Stonehammer." when quest 1467 is active
  label: spf15_roetten
  goto "Ironforge" 69.93 21.28 radius=20 optional
  turnin 1467

step "TURN IN [Prehistoric Prism] to High Explorer Magellas." when game is forever and quest 98824 is complete and quest 98824 is active
  label: spf15_prism_magellas
  goto "Ironforge" 69.93 18.53 radius=20 optional
  turnin 98824
  note: Enter the Hall of Explorers at the northeast side of Ironforge.

step "ACCEPT [Passing the Burden] from Historian Karnik." when zone is "Ironforge" and level >= 45 and quest 3448 is not active and quest 3448 is not completed
  label: spf16_a3448
  goto "Ironforge" 77.52 11.8 radius=20 optional
  accept 3448

step "TURN IN [Passing the Burden] to Tymor." when quest 3448 is active
  label: spf16_t3448
  goto "Ironforge" 30.98 4.79 radius=20 optional
  turnin 3448

step "ACCEPT [Arcane Runes] from Tymor." when level >= 45 and quest 3448 is completed and quest 3449 is not active and quest 3449 is not completed
  label: spf16_a3449
  goto "Ironforge" 30.98 4.79 radius=20 optional
  accept 3449
  note: Keep Tymor’s Drawing Kit for the four rune stones in Azshara.

step "ACCEPT [An Easy Pickup] from Tymor." when level >= 45 and quest 3448 is completed and quest 3450 is not active and quest 3450 is not completed
  label: spf16_a3450
  goto "Ironforge" 30.98 4.79 radius=20 optional
  accept 3450

step "TURN IN [An Easy Pickup] to Xiggs Fuselighter." when quest 3450 is active
  label: spf16_t3450
  goto "Ironforge" 70.88 94.53 radius=20 optional
  turnin 3450

step "ACCEPT [Signal for Pickup] from Xiggs Fuselighter." when level >= 45 and quest 3450 is completed and quest 3451 is not active and quest 3451 is not completed
  label: spf16_a3451
  goto "Ironforge" 70.88 94.53 radius=20 optional
  accept 3451

step "TURN IN [Signal for Pickup] to Xiggs Fuselighter." when quest 3451 is active
  label: spf16_t3451
  goto "Ironforge" 70.88 94.53 radius=20 optional
  turnin 3451
  note: Keep the Standard Issue Flare Gun with the Drawing Kit.

step "Pack 15 Silk Cloth for the Wooden Outhouse." when zone is "Ironforge" and quest 4449 is not active and quest 4449 is not completed and item 4306 < 15
  label: silk
  optional
  goto "Ironforge" 24 74 radius=20 optional
  collect 4306 count=15
  note: Check your bank first. If you cannot buy enough, choose Next and loot the rest at Grimesilt.

step "Meet Gryth Thurden for Thorium Point." when (zone is "Ironforge" and taxi "Thorium Point" is known) and quest 1106 is not active and quest 1108 is not active and quest 2418 is not active and quest 709 is not active and (game is classic or ((quest 97617 is not active or quest 97617 is not complete) and (quest 78830 is not active or quest 78830 is complete))) and (quest 1108 is not completed or quest 1137 is active or quest 1137 is completed)
  label: direct_fp
  goto "Ironforge" 55.5 47.7 radius=20

step "FLY to Thorium Point."
  label: direct
  requires: direct_fp
  fly "Thorium Point" when zone is not "Searing Gorge"
  enter "Searing Gorge"
  note: Follow the northern rim east after landing, then turn south toward Grimesilt.

step "Meet Gryth Thurden for Thelsamar." when zone is "Ironforge"
  label: book1455_fp
  goto "Ironforge" 55.5 47.7 radius=20

step "FLY to Thelsamar."
  label: book1455
  requires: book1455_fp
  fly "Thelsamar" when zone is not "Loch Modan"
  enter "Loch Modan"
  note: If Thelsamar is unknown, take the road east from Dun Morogh through the South Gate Pass.

step "Ride south from Thelsamar toward the Badlands." when zone is "Loch Modan"
  label: loch
  goto "Loch Modan" 46 78 radius=20
  note: Take the southern road. The western gate into Searing Gorge normally needs a key.

step "Follow the road into the Badlands." when zone is "Loch Modan"
  label: bad_in
  goto "Badlands" 47 10 radius=20
  note: Continue south of the ruins, then head west across the valley.

step "Reclaimed Treasures is an optional Uldaman dungeon quest." when quest 1360 is active and quest 1360 is not complete
  label: spf30_1360_entry
  optional
  note: Skip the dungeon on the solo route. If independently completed, turn in on the next Ironforge visit.

step "Reclaimed Treasures is an optional Uldaman dungeon quest." when quest 1360 is active and quest 1360 is not complete
  label: spf30_1360_mid
  optional
  note: Skip the dungeon on the solo route. If independently completed, turn in on the next Ironforge visit.

step "Reclaimed Treasures is an optional Uldaman dungeon quest." when quest 1360 is active and quest 1360 is not complete
  label: spf30_1360_chest
  optional
  note: Skip the dungeon on the solo route. If independently completed, turn in on the next Ironforge visit.

step "Reclaimed Treasures is an optional Uldaman dungeon quest." when quest 1360 is active and quest 1360 is not complete
  label: spf30_1360_north
  optional
  note: Skip the dungeon on the solo route. If independently completed, turn in on the next Ironforge visit.

step "Reclaimed Treasures is an optional Uldaman dungeon quest." when quest 1360 is active and quest 1360 is not complete
  label: spf30_1360_out
  optional
  note: Skip the dungeon on the solo route. If independently completed, turn in on the next Ironforge visit.

step "TURN IN [Safety Checks] to Dorgaron." when game is forever and quest 97617 is complete and quest 97617 is active
  label: spf15_safety_turn
  goto "Badlands" 54.63 12.87 radius=20 optional
  turnin 97617

step "TURN IN [Martek the Exiled] to Martek the Exiled." when zone is "Badlands" and quest 1106 is active
  label: a30_martek_turn
  goto "Badlands" 42.22 52.7 radius=20 optional
  turnin 1106

step "TURN IN [Power Stones] to Rigglefuzz." when quest 2418 is active and quest 2418 is complete
  label: spf30_2418_turnin
  goto "Badlands" 42.5 52.8 radius=20 optional
  turnin 2418
  note: Rigglefuzz stands beside Martek.

step "ACCEPT [Indurium] from Martek the Exiled." when quest 1106 is completed and level >= 28 and zone is "Badlands" and quest 1108 is not active and quest 1108 is not completed
  label: a30_indurium
  goto "Badlands" 42.22 52.7 radius=20 optional
  accept 1108

step "Hunt Stonevault troggs at Agmond's End." when (quest 1108 is active and quest 1108 is not complete)
  label: a30_flakes
  goto "Badlands" 50.7 68.85 radius=20 optional
  complete 1108 objective=1
  > Loot 10 Indurium Flakes from the outdoor troggs.

step "TURN IN [Solution to Doom] to Theldurin the Lost." when quest 709 is active and quest 709 is complete
  label: spf30_709_turnin
  goto "Badlands" 51.6 76.8 radius=20 optional
  turnin 709
  note: Theldurin camps just south of Agmond's End.

step "ACCEPT [To Ironforge for Yagyin's Digest] from Theldurin the Lost." when quest 709 is completed and quest 727 is not completed and quest 727 is not active
  label: spf30_727_accept
  goto "Badlands" 51.6 76.8 radius=20 optional
  accept 727
  note: Deliver this to Gerrig Bonegrip when Chapter 31 flies to Ironforge.

step "TURN IN [Indurium] to Martek the Exiled." when quest 1108 is complete and quest 1108 is active
  label: a30_flakes_back
  goto "Badlands" 42.22 52.7 radius=20 optional
  turnin 1108

step "ACCEPT [News for Fizzle] from Martek the Exiled." when quest 1108 is completed and level >= 28 and zone is "Badlands" and quest 1137 is not active and quest 1137 is not completed
  label: a30_news
  goto "Badlands" 42.22 52.7 radius=20 optional
  accept 1137

step "Cross the valley westward, south of Kargath." when zone is "Badlands"
  label: bad_mid
  goto "Badlands" 24 51 radius=20
  note: Stay clear of the Horde guards. Pass north of the ogres.

step "Use the Empty Bait Cage on a small critter." when game is forever and quest 78830 is active and quest 78830 is not complete and item 211293 < 1 and item 211273 < 1
  label: spf17_bait
  use 211272
  collect 211273 count=1
  note: Target a critter such as a rabbit, rat or snake. Keep the trapped critter for the Large Nest.

step "Bait the Large Nest and recover Gharrik’s Crimson Trophy Quill." when game is forever and quest 78830 is active and quest 78830 is not complete
  label: spf17_gharrik
  goto "Badlands" 22.2 68.2 radius=20 optional
  complete 78830 objective=1
  note: Use the trapped critter at the nest. Defeat Gharrik and loot the quill. Hold it for the next northern Stranglethorn visit.

step "Find the mountain trail south of Kargath." when zone is "Badlands"
  label: book1456
  goto "Badlands" 6 60 radius=20
  note: Turn west into the narrow pass and follow the bends through the mountains.

step "Follow the pass into Searing Gorge." when zone is "Badlands"
  label: east_gate
  goto "Searing Gorge" 69 54 radius=20
  note: Stay on the trail until you reach the open hillside above Grimesilt.

step "ACCEPT [The Key to Freedom] from the Grimesilt Outhouse Key." when quest 4451 is not active and quest 4451 is not completed and item 11818 >= 1
  label: old_key
  use 11818
  accept 4451
  note: Check your keyring if the key is missing from your bags.

step "TURN IN [The Key to Freedom] to the Wooden Outhouse." when quest 4451 is active
  label: early_key
  goto "Searing Gorge" 65.6 62.2 radius=20 optional
  turnin 4451

step "ACCEPT [Caught!] from the Wooden Outhouse." when quest 4449 is not active and quest 4449 is not completed and level >= 43
  label: book1467a
  goto "Searing Gorge" 65.6 62.2 radius=20 optional
  accept 4449
  note: The outhouse is above the dig. Save Dorius for the return trip so you can follow him north without stopping.

step "Clear the Grimesilt Dig Site below the outhouse." when quest 4449 is active and quest 4449 is not complete
  label: book1467b
  goto "Searing Gorge" 63.9 61 radius=20 optional
  complete 4449 objective=1
  > Kill 8 Dark Iron Geologists.
  note: Loot their cloth. Stay near the dig and leave Dorius here for now.

step "Finish gathering Silk Cloth for the outhouse." when quest 4449 is active and quest 4449 is not complete
  label: cloth
  goto "Searing Gorge" 63.9 61 radius=20 optional
  complete 4449 objective=2
  > Collect 15 Silk Cloth.
  note: Loot the dwarves until you have the full stack in your bags.

step "TURN IN [Caught!] to the Wooden Outhouse." when quest 4449 is active and quest 4449 is complete
  label: book1467c
  goto "Searing Gorge" 65.6 62.2 radius=20 optional
  turnin 4449

step "ACCEPT [Ledger from Tanaris] from the Wooden Outhouse." when quest 4450 is not active and quest 4450 is not completed and quest 4449 is completed
  label: book1467d
  goto "Searing Gorge" 65.6 62.2 radius=20 optional
  accept 4450
  note: Only the ledger and leg shafts are local. Keep both for the later chapters.

step "Pick up the book on the ground by the outhouse." when quest 4450 is active and quest 4450 is not complete
  label: book1467e
  goto "Searing Gorge" 65.5 62.2 radius=20 optional
  complete 4450 objective=1
  > Loot Goodsteel Ledger.

step "Hunt Glassweb Spiders in the southeastern hills." when quest 4450 is active and quest 4450 is not complete
  label: book1467f
  goto "Searing Gorge" 60.58 68.75 radius=20 optional
  complete 4450 objective=2
  > Loot 20 Solid Crystal Leg Shafts.
  note: Sweep through 62.43, 71.03 and 64.01, 67.98 as needed, then take the road north. Chapter 31 gets the package, Chapter 34 the sword and Chapter 37 handles the turn-in.

step "Ride west along the northern rim toward Thorium Point."
  label: rim
  goto "Searing Gorge" 50.9 38.7 radius=20
  note: Stay above the Cauldron. Take the uphill road to the camp.

step "Learn the Thorium Point flight path from Lanie Reed." when taxi "Thorium Point" is not known
  label: book1457
  goto "Searing Gorge" 37.9 30.8 radius=20 optional
  taxi "Thorium Point"

step "ACCEPT [STOLEN: Smithing Tuyere and Lookout's Spyglass] from the notice board." when quest 7728 is not active and quest 7728 is not completed and level >= 45
  label: book1458
  goto "Searing Gorge" 37.6 26.5 radius=20 optional
  accept 7728
  note: SKIP [WANTED: Overseer Maltorius]. The overseer is elite.

step "ACCEPT [JOB OPPORTUNITY: Culling the Competition] from the notice board." when quest 7729 is not active and quest 7729 is not completed and level >= 45
  label: book1459
  goto "Searing Gorge" 37.6 26.5 radius=20 optional
  accept 7729
  note: Keep the Grimesilt Outhouse Key if it drops from the dwarves.

step "ACCEPT [Curse These Fat Fingers] from Hansel Heavyhands." when quest 7723 is not active and quest 7723 is not completed and level >= 45
  label: book1460
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  accept 7723

step "ACCEPT [Fiery Menace!] from Hansel Heavyhands." when quest 7724 is not active and quest 7724 is not completed and level >= 45
  label: book1461
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  accept 7724

step "ACCEPT [Incendosaurs? Whateverosaur is More Like It] from Hansel Heavyhands." when quest 7727 is not active and quest 7727 is not completed and level >= 45
  label: book1462
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  accept 7727

step "ACCEPT [What the Flux?] from Master Smith Burninate." when quest 7722 is not active and quest 7722 is not completed and level >= 45
  label: book1463
  optional
  goto "Searing Gorge" 38.8 28.5 radius=20 optional
  accept 7722
  note: Optional. The plans are next to elite guards. Choose Next if you cannot reach them safely.

step "ACCEPT [Divine Retribution] from Velarok Windblade." when quest 3441 is not active and quest 3441 is not completed and game is forever
  label: book1464
  goto "Searing Gorge" 39.1 39 radius=20 optional
  accept 3441

step "ACCEPT [Divine Retribution] from Kalaran Windblade." when quest 3441 is not active and quest 3441 is not completed and game is classic
  label: book1464_classic
  goto "Searing Gorge" 39.1 39 radius=20 optional
  accept 3441

step "Ask Windblade about his mission and listen to his story." when quest 3441 is active and quest 3441 is not complete
  label: a30_windblade_story
  goto "Searing Gorge" 39.1 39 radius=20 optional
  complete 3441
  note: Speak to Windblade again and follow the dialogue until the quest is ready to turn in.

step "TURN IN [Divine Retribution] to Velarok Windblade." when quest 3441 is active and game is forever and quest 3441 is complete
  label: book1465
  goto "Searing Gorge" 39.1 39 radius=20 optional
  turnin 3441

step "TURN IN [Divine Retribution] to Kalaran Windblade." when quest 3441 is active and game is classic and quest 3441 is complete
  label: book1465_classic
  goto "Searing Gorge" 39.1 39 radius=20 optional
  turnin 3441

step "ACCEPT [The Flawless Flame] from Velarok Windblade." when quest 3442 is not active and quest 3442 is not completed and game is forever and quest 3441 is completed
  label: book1466
  goto "Searing Gorge" 39.1 39 radius=20 optional
  accept 3442

step "ACCEPT [The Flawless Flame] from Kalaran Windblade." when quest 3442 is not active and quest 3442 is not completed and game is classic and quest 3441 is completed
  label: book1466_classic
  goto "Searing Gorge" 39.1 39 radius=20 optional
  accept 3442

step "Hunt along the upper rim east of Windblade." when (quest 3442 is active and quest 3442 is not complete) or (quest 7723 is active and quest 7723 is not complete)
  label: grouped_book1476
  goto "Searing Gorge" 42.5 38.6 radius=20 optional
  complete 3442 objective=1 when quest 3442 is active and quest 3442 is not complete
  > Loot 4 Hearts of Flame from fire elementals.
  complete 3442 objective=2 when quest 3442 is active and quest 3442 is not complete
  > Loot 4 Golem Oil from golems or Magma Elementals.
  complete 7723 when quest 7723 is active and quest 7723 is not complete
  > Kill 20 Heavy War Golems.
  note: Circle between 35, 40 and 48, 39. Magma Elementals can supply both drops. Only Heavy War Golems count for Hansel.

step "TURN IN [The Flawless Flame] to Velarok Windblade." when quest 3442 is active and game is forever and quest 3442 is complete
  label: book1489
  goto "Searing Gorge" 39.1 39 radius=20 optional
  turnin 3442

step "TURN IN [The Flawless Flame] to Kalaran Windblade." when quest 3442 is active and game is classic and quest 3442 is complete
  label: book1489_classic
  goto "Searing Gorge" 39.1 39 radius=20 optional
  turnin 3442

step "ACCEPT [Forging the Shaft] from Velarok Windblade." when quest 3443 is not active and quest 3443 is not completed and game is forever and quest 3442 is completed
  label: book1490
  goto "Searing Gorge" 39.1 39 radius=20 optional
  accept 3443

step "ACCEPT [Forging the Shaft] from Kalaran Windblade." when quest 3443 is not active and quest 3443 is not completed and game is classic and quest 3442 is completed
  label: book1490_classic
  goto "Searing Gorge" 39.1 39 radius=20 optional
  accept 3443

step "Only if still below 45, finish the remaining XP before Thorium Point." when level < 45
  label: book1457a
  goto "Searing Gorge" 43.1 43.9 radius=20 optional
  grind 45
  note: Fallback only after the Windblade quest rewards. The notice board and Hansel require 45. Earlier route XP still needs further improvement if you reach this step.

step "ACCEPT [STOLEN: Smithing Tuyere and Lookout's Spyglass] from the notice board." when quest 7728 is not active and quest 7728 is not completed and level >= 45
  label: cp16_late_book1458
  goto "Searing Gorge" 37.6 26.5 radius=20 optional
  accept 7728
  note: SKIP [WANTED: Overseer Maltorius]. The overseer is elite.

step "ACCEPT [JOB OPPORTUNITY: Culling the Competition] from the notice board." when quest 7729 is not active and quest 7729 is not completed and level >= 45
  label: cp16_late_book1459
  goto "Searing Gorge" 37.6 26.5 radius=20 optional
  accept 7729
  note: Keep the Grimesilt Outhouse Key if it drops from the dwarves.

step "ACCEPT [Curse These Fat Fingers] from Hansel Heavyhands." when quest 7723 is not active and quest 7723 is not completed and level >= 45
  label: cp16_late_book1460
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  accept 7723

step "ACCEPT [Fiery Menace!] from Hansel Heavyhands." when quest 7724 is not active and quest 7724 is not completed and level >= 45
  label: cp16_late_book1461
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  accept 7724

step "ACCEPT [Incendosaurs? Whateverosaur is More Like It] from Hansel Heavyhands." when quest 7727 is not active and quest 7727 is not completed and level >= 45
  label: cp16_late_book1462
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  accept 7727

step "ACCEPT [What the Flux?] from Master Smith Burninate." when quest 7722 is not active and quest 7722 is not completed and level >= 45
  label: cp16_late_book1463
  optional
  goto "Searing Gorge" 38.8 28.5 radius=20 optional
  accept 7722
  note: Optional. The plans are next to elite guards. Choose Next if you cannot reach them safely.

step "Finish Hansel's golem hunt if you accepted it after Windblade." when quest 7723 is active and quest 7723 is not complete
  label: cp16_late_golems
  goto "Searing Gorge" 43.1 43.9 radius=20 optional
  complete 7723
  > Kill 20 Heavy War Golems.
  note: Use the upper rim, then head west toward the lava spiders.

step "Clear the western lava pools south of Firewatch Ridge." when quest 7724 is active and quest 7724 is not complete
  label: book1480
  goto "Searing Gorge" 28.1 44.8 radius=20 optional
  complete 7724
  > Kill 20 Searing Lava Spiders.
  note: Stay below the ridge. SKIP [Prayer to Elune]. The prayer drops from elite Twilight cultists. Continue south to 28, 55 for more spiders. SKIP [The Burning Beast]. The Weathered Etching is at the back of the Firewatch Ridge cave, behind elite Twilight guards.

step "Search the western watch positions." when quest 7728 is active and quest 7728 is not complete
  label: spyglass
  goto "Searing Gorge" 32.8 55.1 radius=20 optional
  complete 7728 objective=2
  > Loot the Lookout's Spyglass from Dark Iron Lookouts.
  note: Also check the towers near 33.7, 51.8. Keep the outhouse key.

step "Hunt the Dark Iron Steamsmiths by the forges." when quest 7728 is active and quest 7728 is not complete
  label: grouped_book1474
  goto "Searing Gorge" 39.9 50.1 radius=20 optional
  complete 7728 objective=1
  > Loot the Smithing Tuyere.
  note: Check both sides of the forges. Steamsmiths can also drop the key and daggers.

step "Approach the Slag Pit from the north rim." when (quest 7729 is active and quest 7729 is not complete) or (quest 3443 is active and quest 3443 is not complete) or (quest 7722 is active and quest 7722 is not complete) or (quest 7727 is active and quest 7727 is not complete)
  label: pit_rim
  goto "Searing Gorge" 47 44 radius=20
  note: Find the wooden platforms below. Follow the ramps down one level. Do not drop to the lava floor.

step "Enter the mine from the upper platform." when (quest 7729 is active and quest 7729 is not complete) or (quest 3443 is active and quest 3443 is not complete) or (quest 7722 is active and quest 7722 is not complete) or (quest 7727 is active and quest 7727 is not complete)
  label: pit_in
  goto "Searing Gorge" 49 44 radius=20
  note: Cross the bridge and take the Quarry Gate on your left. Follow the upper passage toward the work crews.

step "Clear the upper galleries and loot every dwarf." when (quest 7729 is active and quest 7729 is not complete) or (quest 3443 is active and quest 3443 is not complete)
  label: grouped_book1468
  goto "Searing Gorge" 43.2 34.2 radius=20 optional
  complete 7729 objective=1 when quest 7729 is active and quest 7729 is not complete
  > Kill 15 Dark Iron Taskmasters.
  complete 7729 objective=2 when quest 7729 is active and quest 7729 is not complete
  > Kill 15 Dark Iron Slavers.
  complete 3443 when quest 3443 is active and quest 3443 is not complete
  > Loot 8 Thorium Plated Daggers.
  note: Work the platforms near 44, 35 and 44, 31. Stay away from Overseer Maltorius. Watch for the outhouse key.

step "Look for the plans beside Overseer Maltorius." when quest 7722 is active and quest 7722 is not complete
  label: book1473
  optional
  goto "Searing Gorge" 40.4 35.7 radius=20 optional
  complete 7722
  > Loot Secret Plans: Fiery Flux.
  note: Stay on the upper level. Choose Next if the elite group is guarding the plans. Do not fight them solo.

step "Hunt for the Grimesilt Outhouse Key." when quest 4451 is not active and quest 4451 is not completed and item 11818 < 1
  label: book1470
  requires: pit_in
  optional
  goto "Searing Gorge" 44.5 31 radius=20 optional
  collect 11818 count=1
  note: Check the keyring first. Check for a key from the existing hunt; choose Next if it did not drop.

step "ACCEPT [The Key to Freedom] from the Grimesilt Outhouse Key." when quest 4451 is not active and quest 4451 is not completed and item 11818 >= 1
  label: book1471
  use 11818
  accept 4451

step "Return east through the mine toward the lava tunnels." when quest 7727 is active and quest 7727 is not complete
  label: pit_east
  goto "Searing Gorge" 49.9 39 radius=20
  note: Take the iron bridge opposite the overseer's alcove. Follow the ramp to the lower floor, then head east. Avoid the lava.

step "Follow the lower tunnel north beside the lava." when quest 7727 is active and quest 7727 is not complete
  label: pit_bend
  goto "Searing Gorge" 51.2 33.7 radius=20
  note: Kill Incendosaurs along the passage. Stay on solid ground.

step "Clear the lower lava caverns." when quest 7727 is active and quest 7727 is not complete
  label: book1479
  goto "Searing Gorge" 47.4 24.6 radius=20 optional
  complete 7727
  > Kill 20 Incendosaurs.
  note: Work between the bend and the northern pools. These creatures are underground.

step "Follow the lava tunnel south to the bend." when quest 7727 is complete
  label: pit_back
  requires: pit_bend
  goto "Searing Gorge" 51.2 33.7 radius=20

step "Climb the ramp back to the upper passage." when quest 7727 is complete
  label: pit_ramp
  requires: pit_east
  goto "Searing Gorge" 49.9 39 radius=20

step "Retrace the passage to the platform outside."
  label: pit_out
  requires: pit_in
  goto "Searing Gorge" 49 44 radius=20
  note: Take the wooden ramps up to the rim. Stay on the eastern side for Grimesilt.

step "TURN IN [Forging the Shaft] to Velarok Windblade." when quest 3443 is active and game is forever and quest 3443 is complete
  label: book1492
  goto "Searing Gorge" 39.1 39 radius=20 optional
  turnin 3443
  note: SKIP [The Flame's Casing]. The next item comes from elite Twilight cultists.

step "TURN IN [Forging the Shaft] to Kalaran Windblade." when quest 3443 is active and game is classic and quest 3443 is complete
  label: book1492_classic
  goto "Searing Gorge" 39.1 39 radius=20 optional
  turnin 3443
  note: SKIP [The Flame's Casing]. The next item comes from elite Twilight cultists.

step "Follow the rim east toward Grimesilt." when quest 4451 is active or quest 3367 is active or (level >= 43 and quest 4449 is not completed) or (quest 4449 is completed and quest 4450 is not completed and quest 4450 is not active)
  label: dig_back
  goto "Searing Gorge" 53.3 58.4 radius=20
  note: Stay above the pit and follow the open ground east. SKIP [Suntara Stones] at Dorius in the dig. His scripted escort has multiple ambushes.

step "TURN IN [The Key to Freedom] to the Wooden Outhouse." when quest 4451 is active
  label: book1472
  goto "Searing Gorge" 65.6 62.2 radius=20 optional
  turnin 4451

step "ACCEPT [Caught!] from the Wooden Outhouse." when quest 4449 is not active and quest 4449 is not completed and level >= 43
  label: cp16_recovery_book1467a
  requires: dig_back
  goto "Searing Gorge" 65.6 62.2 radius=20 optional
  accept 4449
  note: The outhouse is above the dig. Save Dorius for the return trip so you can follow him north without stopping.

step "Clear the Grimesilt Dig Site below the outhouse." when quest 4449 is active and quest 4449 is not complete
  label: cp16_recovery_book1467b
  requires: dig_back
  goto "Searing Gorge" 63.9 61 radius=20 optional
  complete 4449 objective=1
  > Kill 8 Dark Iron Geologists.
  note: Loot their cloth. Stay near the dig and leave Dorius here for now.

step "Finish gathering Silk Cloth for the outhouse." when quest 4449 is active and quest 4449 is not complete
  label: cp16_recovery_cloth
  requires: dig_back
  goto "Searing Gorge" 63.9 61 radius=20 optional
  complete 4449 objective=2
  > Collect 15 Silk Cloth.
  note: Loot the dwarves until you have the full stack in your bags.

step "TURN IN [Caught!] to the Wooden Outhouse." when quest 4449 is active and quest 4449 is complete
  label: cp16_recovery_book1467c
  requires: dig_back
  goto "Searing Gorge" 65.6 62.2 radius=20 optional
  turnin 4449

step "ACCEPT [Ledger from Tanaris] from the Wooden Outhouse." when quest 4450 is not active and quest 4450 is not completed and quest 4449 is completed
  label: cp16_recovery_book1467d
  requires: dig_back
  goto "Searing Gorge" 65.6 62.2 radius=20 optional
  accept 4450
  note: Only the ledger and leg shafts are local. Keep both for the later chapters.

step "Pick up the book on the ground by the outhouse." when quest 4450 is active and quest 4450 is not complete
  label: cp16_recovery_book1467e
  requires: cp16_recovery_book1467d
  goto "Searing Gorge" 65.5 62.2 radius=20 optional
  complete 4450 objective=1
  > Loot Goodsteel Ledger.

step "Hunt Glassweb Spiders in the southeastern hills." when quest 4450 is active and quest 4450 is not complete
  label: cp16_recovery_book1467f
  requires: cp16_recovery_book1467d
  goto "Searing Gorge" 60.58 68.75 radius=20 optional
  complete 4450 objective=2
  > Loot 20 Solid Crystal Leg Shafts.
  note: Sweep through 62.43, 71.03 and 64.01, 67.98 as needed, then take the road north. Chapter 31 gets the package, Chapter 34 the sword and Chapter 37 handles the turn-in.

step "Follow Dorius through the dig to the pass." when quest 3367 is active and quest 3367 is not complete
  label: book1467
  optional
  goto "Searing Gorge" 74.4 19.3 radius=20 optional
  complete 3367
  > Stay with Dorius until the ambush at the pass ends.
  note: Keep pace with him through the attackers. At the pass, wait for the scripted shot and the Singed Letter.

step "TURN IN [Suntara Stones] to the Singed Letter." when quest 3367 is active and quest 3367 is complete
  label: book1481
  goto "Searing Gorge" 74.4 19.3 radius=20 optional
  turnin 3367
  note: Click the letter where Dorius fell, then pick up its delivery to Ironforge.

step "ACCEPT [Suntara Stones] from the Singed Letter." when quest 3368 is not active and quest 3368 is not completed and quest 3367 is completed
  label: book1482
  goto "Searing Gorge" 74.4 19.3 radius=20 optional
  accept 3368
  note: Carry the letter to Curator Thorius in Ironforge in Chapter 31.

step "Ride southwest from the gate toward the northern rim." when quest 3368 is active
  label: gate_return
  requires: dig_back
  goto "Searing Gorge" 66 34.5 radius=20
  note: Pass south of the hills. Continue west above the Cauldron.

step "Ride north past the Glassweb Spiders." when quest 3367 is not active and quest 3367 is not completed and quest 3368 is not active and quest 3368 is not completed
  label: dig_north
  requires: dig_back
  goto "Searing Gorge" 65.6 48.2 radius=20
  note: Follow the eastern rim north, then turn west toward Thorium Point.

step "Take the uphill road back to Thorium Point."
  label: point_return
  requires: dig_back
  goto "Searing Gorge" 50.9 38.7 radius=20
  note: Stay on the rim and climb to the camp above the pit.

step "TURN IN [JOB OPPORTUNITY: Culling the Competition] to Taskmaster Scrange." when quest 7729 is active and quest 7729 is complete
  label: book1483
  goto "Searing Gorge" 39 27.5 radius=20 optional
  turnin 7729

step "TURN IN [STOLEN: Smithing Tuyere and Lookout's Spyglass] to Taskmaster Scrange." when quest 7728 is active and quest 7728 is complete
  label: book1484
  goto "Searing Gorge" 39 27.5 radius=20 optional
  turnin 7728

step "TURN IN [Curse These Fat Fingers] to Hansel Heavyhands." when quest 7723 is active and quest 7723 is complete
  label: book1485
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  turnin 7723

step "TURN IN [Fiery Menace!] to Hansel Heavyhands." when quest 7724 is active and quest 7724 is complete
  label: book1486
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  turnin 7724

step "TURN IN [Incendosaurs? Whateverosaur is More Like It] to Hansel Heavyhands." when quest 7727 is active and quest 7727 is complete
  label: book1487
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  turnin 7727

step "TURN IN [What the Flux?] to Master Smith Burninate." when quest 7722 is active and quest 7722 is complete
  label: book1488
  goto "Searing Gorge" 38.8 28.5 radius=20 optional
  turnin 7722
  note: SKIP [Restoring Fiery Flux Supplies via Kingsblood], [Restoring Fiery Flux Supplies via Iron], [Restoring Fiery Flux Supplies via Heavy Leather] and [Gaining Acceptance]. These are reputation trades.

step "Meet Lanie Reed at the Thorium Point flight platform."
  label: handoff
  goto "Searing Gorge" 37.9 30.8 radius=20
  note: Chapter 31 starts here. Keep your ledger, leg shafts and any Singed Letter. Wait for the next guide before flying.
]])
