ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 95753 "Challenge of the Desert Wolf"
  quest 97540 "Oasis"
  quest 2741 "The Super Egg-O-Matic"
  quest 98096 "Sisters In Duty"
  quest 727 "To Ironforge for Yagyin's Digest"
  quest 1360 "Reclaimed Treasures"
  quest 1122 "Report Back to Fizzlebub"
  quest 1121 "Get the Goblins Drunk"
  quest 1120 "Get the Gnomes Drunk"
  quest 1119 "Zanzil's Mixture and a Fool's Stout"
  quest 1118 "Back to Booty Bay"
  quest 1044 "Answered Questions"
  quest 4510 "Calm Before the Storm"
  quest 1467 "Reagents for Reclaimers Inc."
  quest 3702 "The Smoldering Ruins of Thaurissan"
  quest 3701 "The Smoldering Ruins of Thaurissan"
  quest 3791 "The Mystery of Morrowgrain"
  quest 3788 "Jonespyre's Request"
  quest 3787 "Jonespyre's Request"
  quest 3785 "Morrowgrain Research"
  quest 3781 "Morrowgrain Research"
  quest 3764 "Un'Goro Soil"
  quest 3763 "Assisting Arch Druid Staghelm"
  quest 1194 "Rizzle's Schematics"
  quest 1190 "Keeping Pace"
  quest 1137 "News for Fizzle"
  quest 7808 "A Donation of Silk"
  quest 7807 "A Donation of Wool"
  quest 1180 "Goblin Sponsorship"
  quest 1178 "Goblin Sponsorship"
  quest 1114 "Delivery to the Gnomes"
  quest 1112 "Parts for Kravel"
  quest 1111 "Wharfmaster Dizzywig"
  quest 3661 "Favored of Elune?"
  quest 978 "Moontouched Wildkin"
  quest 3445 "The Sunken Temple"
  quest 2941 "The Borrower"
  quest 10 "The Scrimshank Redemption"
  quest 82 "Noxious Lair Investigation"
  quest 110 "Insect Part Analysis"
  quest 113 "Insect Part Analysis"
  quest 162 "Rise of the Silithid"
  quest 351 "Find OOX-17/TN!"
  quest 974 "Finding the Source"
  quest 980 "The New Springs"
  quest 992 "Gadgetzan Water Survey"
  quest 1560 "Tooga's Quest"
  quest 2605 "The Thirsty Goblin"
  quest 2606 "In Good Taste"
  quest 2641 "Sprinkle's Secret Ingredient"
  quest 2882 "Cuergo's Gold"
  quest 3161 "Gahz'ridian"
  quest 3362 "Thistleshrub Valley"
  quest 3368 "Suntara Stones"
  quest 3371 "Dwarven Justice"
  quest 3520 "Screecher Spirits"
  quest 3844 "It's a Secret to Everybody"
  quest 3845 "It's a Secret to Everybody"
  quest 3881 "Expedition Salvation"
  quest 3882 "Roll the Bones"
  quest 3883 "Alien Ecology"
  quest 3884 "Williden's Journal"
  quest 3908 "It's a Secret to Everybody"
  quest 4141 "Muigin and Larion"
  quest 4142 "A Visit to Gregan"
  quest 4243 "Chasing A-Me 01"
  quest 4244 "Chasing A-Me 01"
  quest 4245 "Chasing A-Me 01"
  quest 4284 "Crystals of Power"
  quest 4285 "The Northern Pylon"
  quest 4287 "The Eastern Pylon"
  quest 4288 "The Western Pylon"
  quest 4289 "The Apes of Un'Goro"
  quest 4290 "The Fare of Lar'korwi"
  quest 4291 "The Scent of Lar'korwi"
  quest 4292 "The Bait for Lar'korwi"
  quest 4301 "The Mighty U'cha"
  quest 4321 "Making Sense of It"
  quest 4450 "Ledger from Tanaris"
  quest 4491 "A Little Help From My Friends"
  quest 4492 "Lost!"
  quest 4493 "March of the Silithid"
  quest 4496 "Bungle in the Jungle"
  quest 4501 "Beware of Pterrordax"
  quest 4502 "Volcanic Activity"
  quest 4503 "Shizzle's Flyer"
  quest 4504 "Super Sticky"
  quest 4507 "Pawn Captures Queen"
  quest 4508 "Calm Before the Storm"
  quest 4512 "A Little Slime Goes a Long Way"
  quest 5150 "Dadanga is Hungry!"
  quest 5863 "The Dunemaul Compound"
  quest 7804 "A Donation of Mageweave"
  quest 7809 "A Donation of Mageweave"
  quest 87492 "Uncanny Crystal"
  quest 87494 "Microcrystal Contamination"
  quest 92020 "Hol'anyee's Big Book of Big Lizards"
  quest 97530 "Dunemaul Dues"
  quest 97536 "Gnomish Garbage"
  quest 98233 "Sword in the Slime"
  zone 1413 "The Barrens"
  zone 1438 "Teldrassil"
  zone 1444 "Feralas"
  zone 1439 "Darkshore"
  zone 1457 "Darnassus"
  zone 1445 "Dustwallow Marsh"
  zone 1455 "Ironforge"
  zone 1427 "Searing Gorge"
  zone 1446 "Tanaris"
  zone 1441 "Thousand Needles"
  zone 1449 "Un'Goro Crater"
  zone 1437 "Wetlands"

guide a-31-tanaris-ungoro
title: Chapter 31: Tanaris, Visit 2 to Un'Goro Crater (47-52)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 47-52
version: 17
next: a-32-felwood

step "Reach level 48 before moving on." when level < 48 and zone is "Searing Gorge" and quest 4512 is not active and quest 4512 is not completed
  label: jars_level
  goto "Searing Gorge" 43.2 34.2 radius=20 optional
  grind 48
  note: Finish nearby Gorge quests or hunt Dark Iron dwarves. Laris offers his Felwood jars at 48.

step "Go to Lanie Reed at Thorium Point." when zone is "Searing Gorge"
  label: book1493_fp
  goto "Searing Gorge" 37.9 30.8 radius=20

step "FLY to Ironforge."
  label: book1493
  requires: book1493_fp
  fly "Ironforge" when zone is not "Ironforge"
  enter "Ironforge"

step "TURN IN [Reclaimed Treasures] to Krom Stoutarm in the Hall of Explorers." when quest 1360 is active and quest 1360 is complete
  label: spf31_1360_turnin
  goto "Ironforge" 74.19 9.39 radius=20 optional
  turnin 1360

step "TURN IN [To Ironforge for Yagyin's Digest] to Gerrig Bonegrip in the Forlorn Cavern." when quest 727 is active
  label: spf31_727_turnin
  goto "Ironforge" 50.83 5.62 radius=20 optional
  turnin 727
  note: SKIP [The Star, the Hand and the Heart] if Gerrig offers it. Its three items come from elite bosses.

step "Buy one Mithril Casing at the Auction House if available." when zone is "Ironforge" and quest 4244 is not active and quest 4244 is not completed and item 10561 < 1
  label: book1499a
  optional
  goto "Ironforge" 24 74 radius=20 optional
  collect 10561 count=1
  note: An engineer can make one. If none is available, choose Next. You can still find A-Me 01.

step "TURN IN [Reagents for Reclaimers Inc.] to Roetten Stonehammer." when quest 1467 is active
  label: spf15_roetten
  goto "Ironforge" 69.93 21.28 radius=20 optional
  turnin 1467

step "ACCEPT [The Smoldering Ruins of Thaurissan] from Royal Historian Archesonus." when zone is "Ironforge" and level >= 50 and quest 3702 is not active and quest 3702 is not completed
  label: a31_historian_start
  goto "Ironforge" 38.38 55.3 radius=20 optional
  accept 3702

step "Speak with Archesonus again and listen to the history of Thaurissan." when zone is "Ironforge" and quest 3702 is active and quest 3702 is not complete
  label: a31_historian_listen
  goto "Ironforge" 38.38 55.3 radius=20 optional
  complete 3702 objective=1
  > Listen to the full history.

step "TURN IN [The Smoldering Ruins of Thaurissan] to Royal Historian Archesonus." when zone is "Ironforge" and quest 3702 is complete and quest 3702 is active
  label: a31_historian_turn
  goto "Ironforge" 38.38 55.3 radius=20 optional
  turnin 3702

step "ACCEPT [The Smoldering Ruins of Thaurissan] from Royal Historian Archesonus." when zone is "Ironforge" and quest 3702 is completed and level >= 50 and quest 3701 is not active and quest 3701 is not completed
  label: a31_historian_relic_pick
  goto "Ironforge" 38.38 55.3 radius=20 optional
  accept 3701
  note: Hold this for the Ruins of Thaurissan.

step "ACCEPT [A Donation of Mageweave] from Mistina Steelshield." when quest 7804 is not active and quest 7804 is not completed and item 4338 >= 60
  label: book1495
  optional
  goto "Ironforge" 43.2 31.6 radius=20 optional
  accept 7804
  note: Optional reputation trade. Save 60 more Mageweave for the other quartermaster if wanted.

step "TURN IN [A Donation of Mageweave] to Mistina Steelshield." when quest 7804 is active and item 4338 >= 60
  label: book1496
  goto "Ironforge" 43.2 31.6 radius=20 optional
  turnin 7804

step "TURN IN [Suntara Stones] to Curator Thorius." when quest 3368 is active
  label: book1494
  goto "Ironforge" 71.8 16.1 radius=20 optional
  turnin 3368

step "ACCEPT [Dwarven Justice] from Curator Thorius." when quest 3371 is not active and quest 3371 is not completed and quest 3368 is completed
  label: justice
  optional
  goto "Ironforge" 71.8 16.1 radius=20 optional
  accept 3371
  note: Optional return to the Slag Pit after your Ironforge errands. Choose Next to sail sooner.

step "ACCEPT [A Little Slime Goes a Long Way] from Laris Geardawdle." when quest 4512 is not active and quest 4512 is not completed and level >= 48
  label: book1499
  goto "Ironforge" 75.8 23.4 radius=20 optional
  accept 4512
  note: Keep the unopened container for Felwood in Chapter 32. Laris takes the filled jars in Chapter 37.

step "ACCEPT [A Donation of Wool] from Bubulo Acerbus." when level >= 12 and zone is "Ironforge" and item 2592 >= 60 and quest 7807 is not active and quest 7807 is not completed
  label: local_cloth_7807accept
  optional
  goto "Ironforge" 74.11 48.19 radius=20 optional
  accept 7807

step "TURN IN [A Donation of Wool] to Bubulo Acerbus." when level >= 12 and zone is "Ironforge" and item 2592 >= 60 and quest 7807 is active
  label: local_cloth_7807turnin
  optional
  goto "Ironforge" 74.11 48.19 radius=20 optional
  turnin 7807

step "ACCEPT [A Donation of Silk] from Bubulo Acerbus." when level >= 26 and zone is "Ironforge" and item 4306 >= 60 and quest 7808 is not active and quest 7808 is not completed
  label: local_cloth_7808accept
  optional
  goto "Ironforge" 74.11 48.19 radius=20 optional
  accept 7808

step "TURN IN [A Donation of Silk] to Bubulo Acerbus." when level >= 26 and zone is "Ironforge" and item 4306 >= 60 and quest 7808 is active
  label: local_cloth_7808turnin
  optional
  goto "Ironforge" 74.11 48.19 radius=20 optional
  turnin 7808

step "ACCEPT [A Donation of Mageweave] from Bubulo Acerbus." when quest 7809 is not active and quest 7809 is not completed and item 4338 >= 60
  label: book1497
  optional
  goto "Ironforge" 74.1 48.2 radius=20 optional
  accept 7809
  note: Optional reputation trade. Save 60 more Mageweave for the other quartermaster if wanted.

step "TURN IN [A Donation of Mageweave] to Bubulo Acerbus." when quest 7809 is active and item 4338 >= 60
  label: book1498
  goto "Ironforge" 74.1 48.2 radius=20 optional
  turnin 7809

step "Go to Gryth Thurden for the Searing Gorge flight." when zone is "Ironforge" and quest 3371 is active
  label: slag_fp
  goto "Ironforge" 55.5 47.7 radius=20

step "FLY to Thorium Point."
  label: slag
  requires: slag_fp
  fly "Thorium Point" when zone is not "Searing Gorge"
  enter "Searing Gorge"

step "Follow the paths down to the Slag Pit platforms." when quest 3371 is active
  label: slag_rim
  goto "Searing Gorge" 48 41 radius=20
  note: Follow the ramps. Stay above the pit floor.

step "Use the upper tunnel off the platform." when quest 3371 is active
  label: slag_in
  goto "Searing Gorge" 49 44 radius=20
  note: Enter the mine before the end of the platform. Follow the underground passage north.

step "TURN IN [Dwarven Justice] to the Dying Archaeologist." when quest 3371 is active
  label: arch
  goto "Searing Gorge" 41.2 25.6 radius=20 optional
  turnin 3371
  note: Look underground. SKIP [Release Them]. It is marked elite.

step "Retrace the passage to the upper platform." when zone is "Searing Gorge" and quest 3371 is completed
  label: slag_out
  goto "Searing Gorge" 49 44 radius=20
  note: Take the ramps back to the rim and ride to Thorium Point.

step "Return to Lanie Reed at Thorium Point." when zone is "Searing Gorge" and quest 3371 is completed
  label: iron_return_fp
  goto "Searing Gorge" 37.9 30.8 radius=20

step "FLY to Ironforge."
  label: iron_return
  requires: iron_return_fp
  fly "Ironforge" when zone is not "Ironforge"
  enter "Ironforge"

step "Go to Gryth Thurden in Ironforge." when zone is "Ironforge"
  label: book1500_fp
  goto "Ironforge" 55.5 47.7 radius=20

step "FLY to Menethil Harbor."
  label: book1500
  requires: book1500_fp
  fly "Menethil Harbor" when zone is not "Wetlands"
  enter "Wetlands"

step "Go to the southern pier at Menethil Harbor." when zone is "Wetlands"
  label: book1501
  goto "Wetlands" 5 63.5 radius=20
  note: Check for the Theramore boat. The other pier serves Auberdine.

step "Take the boat to Theramore and step ashore."
  label: theramore
  requires: book1501
  enter "Dustwallow Marsh"

step "ACCEPT [Sword in the Slime] from Guard Jameson." when game is forever and quest 98233 is not active and quest 98233 is not completed and level >= 36
  label: forever98233accept
  goto "Dustwallow Marsh" 65.5 45.4 radius=20 optional
  accept 98233

step "Cross the bay and take the gap in the hills." when (game is forever and quest 98233 is active and quest 98233 is not complete) or (quest 4450 is active and quest 4450 is not complete and item 11724 < 1)
  label: wreck_pass
  goto "Dustwallow Marsh" 55 51 radius=20
  note: Turn south toward the wreckage.

step "Open the Damaged Crate at Beezil's Wreck." when quest 4450 is active and quest 4450 is not complete
  label: book1501a
  goto "Dustwallow Marsh" 54.1 55.8 radius=20 optional
  complete 4450 objective=3
  > Loot the Overdue Package.
  note: Keep it with the ledger and 20 Solid Crystal Leg Shafts. Jarquia's sword comes in Chapter 34.

step "Hunt Corrosive Swamp Oozes west of the wreck." when game is forever and quest 98233 is active and quest 98233 is not complete
  label: forever98233objective
  goto "Dustwallow Marsh" 45.2 58.4 radius=20 optional
  complete 98233
  > Loot Jameson's Training Sword.
  note: Return through the gap at 55, 51 and cross back to Theramore.

step "TURN IN [Sword in the Slime] to Guard Jameson." when game is forever and quest 98233 is active and quest 98233 is complete
  label: forever98233turnin
  goto "Dustwallow Marsh" 65.5 45.4 radius=20 optional
  turnin 98233

step "Learn the Theramore flight path from Baldruc." when taxi "Theramore" is not known
  label: theramore_fp
  goto "Dustwallow Marsh" 67.5 51.3 radius=20 optional
  taxi "Theramore"

step "Go to Baldruc at the Theramore flight point." when zone is "Dustwallow Marsh"
  label: book1502_fp
  goto "Dustwallow Marsh" 67.5 51.3 radius=20

step "FLY to Gadgetzan."
  label: book1502
  requires: book1502_fp
  fly "Gadgetzan" when zone is not "Tanaris"
  enter "Tanaris"
  note: If Gadgetzan is unknown, connect through the nearest known southern flight point and follow the road south through the Shimmering Flats.

step "Learn the Gadgetzan flight path from Bera Stonehammer." when taxi "Gadgetzan" is not known
  label: tan_fp
  goto "Tanaris" 51.01 29.34 radius=20 optional
  taxi "Gadgetzan"

step "TURN IN [The Super Egg-O-Matic] at the machine in central Gadgetzan if carrying a Hippogryph Egg." when item 8564 >= 1 and quest 2741 is not completed
  label: cp64_egg_turn
  goto "Tanaris" 52.4 27 radius=20 optional
  optional
  turnin 2741
  note: Accept and immediately reward if an accept dialog appears. No separate trip to Feralas required.

step "Set your hearthstone with Innkeeper Fizzgrimble."
  label: book1503
  > SKIP [Troll Temper]. Its trolls are inside Zul'Farrak. when level >= 40 and quest 3042 is available
  > SKIP [A Good Head On Your Shoulders] if Trenton offers it. It is a blacksmithing assignment. when level >= 40 and skill "Blacksmithing" >= 210 and (quest 2760 is completed or quest 2764 is completed) and quest 2771 is available and (game is forever or class in ("warrior", "paladin"))
  > SKIP [The World At Your Feet] if Trenton offers it. It is a blacksmithing assignment. when level >= 40 and skill "Blacksmithing" >= 210 and (quest 2760 is completed or quest 2764 is completed) and quest 2772 is available
  > SKIP [The Mithril Kid] if Trenton offers it. It is a blacksmithing assignment. when level >= 40 and skill "Blacksmithing" >= 210 and (quest 2760 is completed or quest 2764 is completed) and quest 2773 is available
  > SKIP [Did You Lose This?]. It finishes Trenton's blacksmithing chain. when level >= 40 and skill "Blacksmithing" >= 210 and quest 2771 is completed and quest 2772 is completed and quest 2773 is completed and quest 3321 is available
  > SKIP [A Blue Light Bargain] if offered. Derotain teaches blacksmithing plans. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is available
  > SKIP [Imperial Plate Belt] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7653 is available
  > SKIP [Imperial Plate Boots] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7654 is available
  > SKIP [Imperial Plate Bracer] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7655 is available
  > SKIP [Imperial Plate Chest] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7656 is available
  > SKIP [Imperial Plate Helm] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7657 is available
  > SKIP [Imperial Plate Leggings] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7658 is available
  > SKIP [Imperial Plate Shoulders] if offered. It awards a blacksmithing plan. when level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7659 is available
  > SKIP [Fire Plume Forged] if Krinkle offers it. The dungeon key costs two Thorium Bars and ends with elite Araj. when level >= 55 and quest 5538 is completed and quest 5801 is available and quest 5803 is available
  goto "Tanaris" 52.51 27.91 radius=20 optional
  hearth set="Gadgetzan"
  note: Save your hearth for the southern desert. On Forever, SKIP [Overseas Delivery] unless returning to Riverglades. Chapter 26a covered that port.

step "ACCEPT [The Thirsty Goblin] from Marin Noggenfogger." when level >= 44 and quest 2605 is not active and quest 2605 is not completed
  label: book1509
  goto "Tanaris" 51.81 28.66 radius=20 optional
  accept 2605

step "TURN IN [The Thirsty Goblin] to Marin Noggenfogger." when quest 2605 is active and quest 2605 is complete
  label: spf11_marin_ready
  goto "Tanaris" 51.81 28.66 radius=20 optional
  turnin 2605

step "ACCEPT [In Good Taste] from Marin Noggenfogger." when quest 2606 is not active and quest 2606 is not completed and quest 2605 is completed
  label: spf11_marin_follow
  goto "Tanaris" 51.81 28.66 radius=20 optional
  accept 2606

step "ACCEPT [The Dunemaul Compound] from Andi Lynn." when quest 5863 is not active and quest 5863 is not completed
  label: book1507
  goto "Tanaris" 52.82 27.4 radius=20 optional
  accept 5863

step "TURN IN [The Borrower] to Curgle Cranklehop." when quest 2941 is active and quest 2941 is complete
  label: qc_return_2941
  goto "Tanaris" 52.4 26.9 radius=20 optional
  turnin 2941
  note: SKIP [The Super Snapper FX] on this solo route because Gammerita is elite.

step "ACCEPT [Gnomish Garbage] from Jhordy Lapforge." when game is forever and quest 97536 is not active and quest 97536 is not completed and level >= 40
  label: garbage
  goto "Tanaris" 52.3 26.89 radius=20 optional
  accept 97536

step "ACCEPT [Thistleshrub Valley] from Tran'rek." when quest 3362 is not active and quest 3362 is not completed
  label: book1508
  goto "Tanaris" 51.57 26.76 radius=20 optional
  accept 3362

step "ACCEPT [Super Sticky] from Tran'rek." when quest 4504 is not active and quest 4504 is not completed and level >= 48
  label: book1511
  goto "Tanaris" 51.57 26.76 radius=20 optional
  accept 4504
  note: Save bag space for 12 Super Sticky Tar from the crater.

step "TURN IN [In Good Taste] to Sprinkle." when quest 2606 is complete
  label: spf11_sprinkle_ready
  goto "Tanaris" 51.06 26.87 radius=20 optional
  turnin 2606

step "ACCEPT [Sprinkle's Secret Ingredient] from Sprinkle." when quest 2641 is not active and quest 2641 is not completed and quest 2606 is completed
  label: spf11_sprinkle_follow
  goto "Tanaris" 51.06 26.87 radius=20 optional
  accept 2641
  note: Save this for the underwater Violet Tragan in the Hinterlands during Chapter 37.

step "TURN IN [Noxious Lair Investigation] to Alchemist Pestlezugg." when quest 82 is active and quest 82 is complete
  label: nox_early
  goto "Tanaris" 50.89 26.96 radius=20 optional
  turnin 82

step "ACCEPT [Gadgetzan Water Survey] from Senior Surveyor Fizzledowser." when quest 992 is not active and quest 992 is not completed and quest 82 is not active and quest 82 is not completed and quest 10 is not active and quest 10 is not completed
  label: water
  goto "Tanaris" 50.21 27.48 radius=20 optional
  accept 992
  note: Catch up on the Chapter 27 survey if still needed.

step "Use the Untapped Dowsing Widget at Sandsorrow Watch." when quest 992 is active and quest 992 is not complete
  label: pool
  goto "Tanaris" 38 29 radius=20 optional
  use 8584
  complete 992
  > Collect a Tapped Dowsing Widget.
  note: Clear the edge before using the widget. Move away from the pool after the sample.

step "TURN IN [Gadgetzan Water Survey] to Senior Surveyor Fizzledowser." when quest 992 is active and quest 992 is complete
  label: water_end
  goto "Tanaris" 50.21 27.48 radius=20 optional
  turnin 992

step "ACCEPT [Noxious Lair Investigation] from Senior Surveyor Fizzledowser." when quest 82 is not active and quest 82 is not completed and quest 992 is completed
  label: centipaar
  goto "Tanaris" 50.21 27.48 radius=20 optional
  accept 82

step "ACCEPT [The Scrimshank Redemption] from Senior Surveyor Fizzledowser." when quest 10 is not active and quest 10 is not completed and quest 82 is completed
  label: scrim_early
  goto "Tanaris" 50.21 27.48 radius=20 optional
  accept 10

step "Use the Crate of Radioactive Refuse in open desert." when game is forever and quest 97536 is active and quest 97536 is not complete
  label: dump
  goto "Tanaris" 56 29 radius=20 optional
  use 278194
  complete 97536
  > Discard 5 pieces of Experimental Refuse.
  note: Travel east from town. Move to clear sand between uses, away from other piles.

step "TURN IN [Screecher Spirits] to Yeh'kinya." when quest 3520 is active and quest 3520 is complete
  label: book1512
  goto "Tanaris" 66.99 22.36 radius=20 optional
  turnin 3520
  note: SKIP [The Prophecy of Mosh'aru]. It requires Zul'Farrak.

step "ACCEPT [Dunemaul Dues] from Security Chief Bilgewhizzle." when game is forever and quest 97530 is not active and quest 97530 is not completed and level >= 40
  label: dues
  goto "Tanaris" 67.06 23.89 radius=20 optional
  accept 97530
  note: Loot the Dunemaul ogres while working for Andi Lynn.

step "ACCEPT [Challenge of the Desert Wolf] from the Odd Totem if offered." when game is forever and quest 95753 is not active and quest 95753 is not completed
  label: cp81_desert_wolf_accept
  goto "Tanaris" 43.0 41.3 radius=20 optional
  optional
  accept 95753

step "Reach the Old Totem for [Challenge of the Desert Wolf]." when game is forever and quest 95753 is active and quest 95753 is not complete
  label: cp81_desert_wolf_complete
  goto "Tanaris" 45.7 37.7 radius=20 optional
  complete 95753

step "TURN IN [Challenge of the Desert Wolf] at the totem indicated by the quest." when game is forever and quest 95753 is active and quest 95753 is complete
  label: cp81_desert_wolf_turnin
  note: Check the Old Totem first; if the quest directs you back to the Odd Totem, return to 43.0, 41.3.
  turnin 95753

step "TURN IN [The Sunken Temple] to Marvon Rivetseeker." when quest 3445 is active and quest 3445 is complete
  label: qc_return_3445
  goto "Tanaris" 52.71 45.92 radius=20 optional
  turnin 3445
  note: SKIP [The Stone Circle] on this visit. It requires a return trip to Ratchet.

step "ACCEPT [Gahz'ridian] from Marvon Rivetseeker." when quest 3161 is not active and quest 3161 is not completed
  label: book1506
  goto "Tanaris" 52.71 45.92 radius=20 optional
  accept 3161
  note: Equip the Gahz'ridian Detector and watch the minimap for buried ornaments. Keep your usual helm.

step "Hunt Fire Rocs on the way west from Marvon." when quest 1452 is active and item 6257 < 3
  label: a31_roc_gizzards
  goto "Tanaris" 47.83 46.7 radius=20 optional
  collect 6257 count=3 for=1452
  > Loot 3 Roc Gizzards.

step "Hunt Centipaar insects around the Noxious Lair." when quest 82 is active and quest 82 is not complete
  label: book1504a
  goto "Tanaris" 34 46 radius=20 optional
  complete 82
  > Loot 5 Centipaar Insect Parts.
  note: Stay on the surface. The surveying gear is in a different hive.

step "Clear the Dunemaul Compound outside the cave." when quest 5863 is active and quest 5863 is not complete
  label: grouped_book1515
  goto "Tanaris" 40 54.4 radius=20 optional
  complete 5863 objective=1
  > Kill 10 Dunemaul Brutes.
  complete 5863 objective=2
  > Kill 10 Dunemaul Enforcers.
  note: Loot every ogre for the bangle on Forever. Keep any OOX-17/TN Distress Beacon.

step "Approach the cave in the south of the compound." when quest 5863 is active and quest 5863 is not complete
  label: ogre_in
  goto "Tanaris" 40.8 56.9 radius=20

step "Enter the cave and defeat Gor'marok the Ravager." when quest 5863 is active and quest 5863 is not complete
  label: ogre_chief
  goto "Tanaris" 41.5 57.81 radius=20 optional
  complete 5863 objective=3
  > Kill Gor'marok the Ravager.
  note: Pull the guards first and return by the same opening.

step "Leave the cave through the compound entrance." when quest 5863 is complete
  label: ogre_out
  requires: ogre_in
  goto "Tanaris" 40.8 56.9 radius=20

step "Finish searching the Dunemaul ogres." when game is forever and quest 97530 is active and quest 97530 is not complete
  label: bangle
  goto "Tanaris" 40.6 54 radius=20 optional
  complete 97530
  > Loot the Brilliantly Polished Bangle.
  note: Brutes, Enforcers, Warlocks, Ogre Mages and ordinary Dunemaul Ogres can drop it.

step "Dig up Gahz'ridian in Southmoon Ruins." when quest 3161 is active and quest 3161 is not complete
  label: book1514
  goto "Tanaris" 45.6 66.8 radius=20 optional
  complete 3161 objective=1
  > Gather 30 Gahz'ridian Ornaments.
  note: Equip the detector and check the sand piles. Continue east to Eastmoon Ruins for more.

step "Sweep south through Thistleshrub Valley." when quest 3362 is active and quest 3362 is not complete
  label: grouped_book1522
  goto "Tanaris" 29.1 65.5 radius=20 optional
  complete 3362 objective=1
  > Kill 8 Gnarled Thistleshrubs.
  complete 3362 objective=2
  > Kill 8 Thistleshrub Rootshapers.
  note: Loot Dew Collectors for Marin as you pass.

step "Hunt Thistleshrub Dew Collectors." when quest 2605 is active and quest 2605 is not complete
  label: dew
  goto "Tanaris" 29.2 65.9 radius=20 optional
  complete 2605
  > Loot a Laden Dew Gland.

step "ACCEPT [Tooga's Quest] from Tooga." when level >= 40 and quest 1560 is not active and quest 1560 is not completed
  label: book1528
  optional
  goto "Tanaris" 31.8 74.15 radius=20 optional
  accept 1560
  note: Optional timed follower. Start only when ready to walk directly to Torta. Choose Next if Tooga is away.

step "Lead Tooga northeast around the west side of the ogre camp." when quest 1560 is active and quest 1560 is not complete
  label: tooga_path
  goto "Tanaris" 36.7 49.8 radius=20
  note: Keep him close, stay outside the walls and avoid unnecessary fights.

step "Bring Tooga to Torta at Steamwheedle Port." when quest 1560 is active and quest 1560 is not complete
  label: a31_tooga_reunion
  goto "Tanaris" 66.58 25.67 radius=20 optional
  complete 1560
  > Wait with the turtles until the escort receives credit.
  note: Keep Tooga close on the road past Gadgetzan. If the timer expires, abandon the failed quest.

step "TURN IN [Tooga's Quest] to Torta." when quest 1560 is active and quest 1560 is complete
  label: book1528a
  goto "Tanaris" 66.58 25.67 radius=20 optional
  turnin 1560

step "ACCEPT [Oasis] from Tooga beside Torta." when game is forever and quest 1560 is completed and quest 97540 is not active and quest 97540 is not completed
  label: cp77_oasis_accept
  optional
  goto "Tanaris" 66.58 25.67 radius=20 optional
  accept 97540

step "TURN IN [Oasis] at Tooga's reunion spot." when game is forever and quest 97540 is active and quest 97540 is complete
  label: cp77_oasis_turnin
  goto "Tanaris" 66.58 25.67 radius=20 optional
  turnin 97540

step "TURN IN [Dunemaul Dues] to Security Chief Bilgewhizzle." when game is forever and quest 97530 is active and quest 97530 is complete
  label: dues_end
  goto "Tanaris" 67.06 23.89 radius=20 optional
  turnin 97530

step "TURN IN [Gnomish Garbage] to Jhordy Lapforge." when game is forever and quest 97536 is active and quest 97536 is complete
  label: trash_end
  goto "Tanaris" 52.3 26.89 radius=20 optional
  turnin 97536

step "TURN IN [The Dunemaul Compound] to Andi Lynn." when quest 5863 is active and quest 5863 is complete
  label: book1537
  goto "Tanaris" 52.82 27.4 radius=20 optional
  turnin 5863

step "TURN IN [Thistleshrub Valley] to Tran'rek." when quest 3362 is active and quest 3362 is complete
  label: book1538
  goto "Tanaris" 51.57 26.76 radius=20 optional
  turnin 3362

step "TURN IN [Noxious Lair Investigation] to Alchemist Pestlezugg." when quest 82 is active and quest 82 is complete
  label: book1504
  goto "Tanaris" 50.89 26.96 radius=20 optional
  turnin 82

step "ACCEPT [The Scrimshank Redemption] from Senior Surveyor Fizzledowser." when quest 10 is not active and quest 10 is not completed and quest 82 is completed
  label: book1505
  goto "Tanaris" 50.21 27.48 radius=20 optional
  accept 10

step "TURN IN [The Thirsty Goblin] to Marin Noggenfogger." when quest 2605 is active and quest 2605 is complete
  label: book1539
  goto "Tanaris" 51.81 28.66 radius=20 optional
  turnin 2605

step "ACCEPT [In Good Taste] from Marin Noggenfogger." when quest 2606 is not active and quest 2606 is not completed and quest 2605 is completed
  label: book1539a
  goto "Tanaris" 51.81 28.66 radius=20 optional
  accept 2606

step "TURN IN [In Good Taste] to Sprinkle." when quest 2606 is complete
  label: book1539b
  goto "Tanaris" 51.06 26.87 radius=20 optional
  turnin 2606

step "ACCEPT [Sprinkle's Secret Ingredient] from Sprinkle." when quest 2641 is not active and quest 2641 is not completed and quest 2606 is completed
  label: book1539h
  goto "Tanaris" 51.06 26.87 radius=20 optional
  accept 2641
  note: Save this for the underwater Violet Tragan in the Hinterlands during Chapter 37.

step "TURN IN [Gahz'ridian] to Marvon Rivetseeker." when quest 3161 is active and quest 3161 is complete
  label: book1536
  goto "Tanaris" 52.71 45.92 radius=20 optional
  turnin 3161
  note: Put your normal helm back on. Ride south toward the Gaping Chasm.

step "Enter the Gaping Chasm by the lower ramp." when quest 10 is active and quest 10 is not complete
  label: gap_in
  goto "Tanaris" 55.8 69.05 radius=20
  note: Take the lower passage into the hive. The gear is underground.

step "Search the northwest corner of the square chamber." when quest 10 is active and quest 10 is not complete
  label: book1513
  goto "Tanaris" 55.96 71.17 radius=20 optional
  complete 10
  > Loot Scrimshank's Surveying Gear.
  note: Look for a small device against the wall. Use the lower tunnel to leave.

step "Retrace the lower passage and climb to the surface." when quest 10 is complete
  label: gap_out
  goto "Tanaris" 55.8 69.05 radius=20

step "Hunt for the OOX-17/TN Distress Beacon." when quest 351 is not active and quest 351 is not completed and item 8623 < 1
  label: book1518
  goto "Tanaris" 56.7 67.1 radius=20 optional
  collect 8623 count=1
  note: Hunt Hazzali insects or nearby ogres until the beacon drops. Check your bags before starting.

step "ACCEPT [Find OOX-17/TN!] from the OOX-17/TN Distress Beacon." when quest 351 is not active and quest 351 is not completed and item 8623 >= 1
  label: book1519
  use 8623
  accept 351

step "TURN IN [Find OOX-17/TN!] to Homing Robot OOX-17/TN." when quest 351 is active
  label: book1520
  goto "Tanaris" 60.23 64.72 radius=20 optional
  turnin 351
  note: SKIP [Rescue OOX-17/TN!]. The long escort has multiple ambushes. Chapter 34 handles the reward if you already finished it.

step "Optional trip to Cuergo's beach. Use the Inconspicuous Landmark." when quest 2882 is active and quest 2882 is not complete
  label: beach
  optional
  goto "Tanaris" 55.56 92.28 radius=20 optional
  complete 2882
  > Loot Cuergo's Key from a pirate.
  note: Swim south around the cliffs from 63, 63. Look for the pole near 53, 93. Pull back as the pirates appear. Choose Next to skip the ambush.

step "TURN IN [Cuergo's Gold] to Cuergo's Treasure." when quest 2882 is active and quest 2882 is complete
  label: book1514a
  goto "Tanaris" 55.56 92.28 radius=20 optional
  turnin 2882
  note: Open the chest beside the landmark before leaving the beach.

step "Hearth to Gadgetzan from the southern beach." when zone is "Tanaris" and quest 2882 is completed
  label: book1529
  requires: beach
  goto "Tanaris" 50.21 27.48 radius=20
  note: If the hearth is unavailable, swim back north and ride to Gadgetzan. This step completes when you arrive, whether you hearth or travel.

step "TURN IN [The Scrimshank Redemption] to Senior Surveyor Fizzledowser." when quest 10 is active and quest 10 is complete
  label: book1530
  goto "Tanaris" 50.21 27.48 radius=20 optional
  turnin 10

step "ACCEPT [Insect Part Analysis] from Senior Surveyor Fizzledowser." when quest 110 is not active and quest 110 is not completed and quest 10 is completed
  label: book1531
  goto "Tanaris" 50.21 27.48 radius=20 optional
  accept 110

step "TURN IN [Insect Part Analysis] to Alchemist Pestlezugg." when quest 110 is active
  label: book1532
  goto "Tanaris" 50.89 26.96 radius=20 optional
  turnin 110

step "ACCEPT [Insect Part Analysis] from Alchemist Pestlezugg." when quest 113 is not active and quest 113 is not completed and quest 110 is completed
  label: book1533
  goto "Tanaris" 50.89 26.96 radius=20 optional
  accept 113

step "TURN IN [Insect Part Analysis] to Senior Surveyor Fizzledowser." when quest 113 is active
  label: book1534
  goto "Tanaris" 50.21 27.48 radius=20 optional
  turnin 113

step "ACCEPT [Rise of the Silithid] from Senior Surveyor Fizzledowser." when quest 162 is not active and quest 162 is not completed and quest 113 is completed
  label: book1535
  goto "Tanaris" 50.21 27.48 radius=20 optional
  accept 162

step "Reach level 50 before moving on." when level < 50 and (quest 162 is active or (quest 4493 is not active and quest 4493 is not completed))
  label: temple_level
  goto "Tanaris" 40 54.4 radius=20 optional
  grind 50
  note: Finish desert quests or hunt Dunemaul ogres. Gracina's return assignment and Bungle in the Jungle require level 50.

step "ACCEPT [Super Sticky] from Tran'rek." when quest 4504 is not active and quest 4504 is not completed and level >= 48
  label: tar_late
  goto "Tanaris" 51.57 26.76 radius=20 optional
  accept 4504
  note: Take this before descending into the crater.

step "Go to Bera Stonehammer in Gadgetzan." when quest 162 is active or (quest 162 is completed and quest 4493 is not active and quest 4493 is not completed and level >= 50)
  label: book1539c_fp
  goto "Tanaris" 51.01 29.34 radius=20

step "FLY to Rut'theran Village."
  label: book1539c
  requires: book1539c_fp
  fly "Rut'theran Village" when zone is not "Teldrassil"
  enter "Teldrassil"
  note: Connect through Auberdine if needed. The village is on Teldrassil.

step "TURN IN [Favored of Elune?] to Erelas Ambersky." when zone is "Teldrassil" and quest 3661 is complete and quest 3661 is active
  label: a31a_feathers
  goto "Teldrassil" 55.5 92.04 radius=20 optional
  turnin 3661

step "ACCEPT [Moontouched Wildkin] from Erelas Ambersky." when zone is "Teldrassil" and level >= 52 and quest 3661 is completed and quest 978 is not active and quest 978 is not completed
  label: a31a_snow
  goto "Teldrassil" 55.5 92.04 radius=20 optional
  accept 978

step "Take the pink portal to Darnassus." when zone is "Teldrassil" and (quest 162 is active or (quest 162 is completed and quest 4493 is not active and quest 4493 is not completed and level >= 50))
  label: book1539c_portal
  goto "Teldrassil" 55.9 89.6 radius=20
  note: Follow the causeway to the Temple of the Moon after crossing.
  enter "Darnassus"

step "TURN IN [Rise of the Silithid] to Gracina Spiritmight." when quest 162 is active
  label: book1539d
  goto "Darnassus" 41.8 85.6 radius=20 optional
  turnin 162

step "ACCEPT [March of the Silithid] from Gracina Spiritmight." when quest 4493 is not active and quest 4493 is not completed and quest 162 is completed and level >= 50
  label: book1539e
  goto "Darnassus" 41.8 85.6 radius=20 optional
  accept 4493
  note: Deliver the report before entering Un'Goro.

step "ACCEPT [Assisting Arch Druid Staghelm] from Innkeeper Saelienne." when zone is "Darnassus" and quest 3764 is not completed and quest 3764 is not active and level >= 47 and quest 3763 is not completed and quest 3789 is not completed and quest 3790 is not completed and quest 3789 is not active and quest 3790 is not active and quest 3763 is not active and quest 3763 is not completed
  label: a31_staghelm_call
  goto "Darnassus" 67.4 15.63 radius=20 optional
  accept 3763

step "TURN IN [Assisting Arch Druid Staghelm] to Arch Druid Fandral Staghelm." when zone is "Darnassus" and quest 3763 is active
  label: a31_staghelm_t
  goto "Darnassus" 34.81 9.26 radius=20 optional
  turnin 3763

step "ACCEPT [Un'Goro Soil] from Arch Druid Fandral Staghelm." when zone is "Darnassus" and level >= 47 and quest 3764 is not active and quest 3764 is not completed
  label: a31_soil_a
  goto "Darnassus" 34.81 9.26 radius=20 optional
  accept 3764

step "TURN IN [Un'Goro Soil] to Jenal." when zone is "Darnassus" and item 11018 >= 20 and quest 3764 is active
  label: a31_soil_early
  goto "Darnassus" 31.5 8.26 radius=20 optional
  turnin 3764

step "Use the pink portal back to the village." when zone is "Darnassus"
  label: book1539f
  goto "Darnassus" 30 41 radius=20
  note: Return to Vesprystus by the docks.
  enter "Teldrassil"

step "Go to Vesprystus for the Ratchet flight." when ((zone is "Darnassus" or zone is "Teldrassil") and quest 4502 is not active and quest 4502 is not completed and level >= 49) or ((zone is "Darnassus" or zone is "Teldrassil") and (quest 1111 is active or quest 1178 is active or (quest 1118 is active and taxi "Ratchet" is known)))
  label: rat_in_fp
  goto "Teldrassil" 58.4 94 radius=20

step "FLY to Ratchet."
  label: rat_in
  requires: rat_in_fp
  fly "Ratchet" when zone is not "The Barrens"
  enter "The Barrens"
  note: Use a connecting flight if needed. If Ratchet is unknown, choose Next and fly to Gadgetzan instead.

step "Return to Vesprystus for Gadgetzan." when zone is "Darnassus" or zone is "Teldrassil"
  label: tan_direct_fp
  goto "Teldrassil" 58.4 94 radius=20

step "FLY to Gadgetzan."
  label: tan_direct
  requires: tan_direct_fp
  fly "Gadgetzan" when zone is not "Tanaris"
  enter "Tanaris"

step "Go to Bera for the Ratchet flight." when (zone is "Tanaris" and quest 4502 is not active and quest 4502 is not completed and level >= 49 and taxi "Ratchet" is known) or (zone is "Tanaris" and (quest 1111 is active or quest 1178 is active or (quest 1118 is active and taxi "Ratchet" is known)))
  label: rat_extra_fp
  goto "Tanaris" 51.01 29.34 radius=20

step "FLY to Ratchet."
  label: rat_extra
  requires: rat_extra_fp
  fly "Ratchet" when zone is not "The Barrens"
  enter "The Barrens"

step "ACCEPT [Volcanic Activity] from Liv Rizzlefix." when quest 4502 is not active and quest 4502 is not completed and level >= 49 and zone is "The Barrens"
  label: ash
  goto "The Barrens" 62.5 38.7 radius=20 optional
  accept 4502
  note: Gather the ash when climbing Fire Plume Ridge.

step "TURN IN [Wharfmaster Dizzywig] to Wharfmaster Dizzywig." when zone is "The Barrens" and quest 1111 is active
  label: a31_dizzywig
  goto "The Barrens" 63.35 38.45 radius=20 optional
  turnin 1111

step "ACCEPT [Parts for Kravel] from Wharfmaster Dizzywig." when zone is "The Barrens" and quest 1111 is completed and quest 1112 is not active and quest 1112 is not completed
  label: a31_kravel
  goto "The Barrens" 63.35 38.45 radius=20 optional
  accept 1112

step "TURN IN [Goblin Sponsorship] to Gazlowe." when zone is "The Barrens" and quest 1178 is active
  label: a31_gazlowe
  goto "The Barrens" 62.68 36.23 radius=20 optional
  turnin 1178

step "ACCEPT [Goblin Sponsorship] from Gazlowe." when zone is "The Barrens" and quest 1178 is completed and quest 1180 is not active and quest 1180 is not completed
  label: a31_lozgil
  goto "The Barrens" 62.68 36.23 radius=20 optional
  accept 1180

step "Take the Ratchet ship to Crank Fizzlebub in Booty Bay." when zone is "The Barrens" and (quest 1118 is active or quest 1118 is completed and quest 621 is completed and quest 1119 is not active and quest 1119 is not completed)
  label: spf16_crank_ship
  goto "The Barrens" 63.35 38.45 radius=20

step "Disembark in Booty Bay and head up to the Salty Sailor Tavern."
  label: spf16_crank_cross
  requires: spf16_crank_ship
  enter "Stranglethorn Vale"

step "TURN IN [Back to Booty Bay] to Crank Fizzlebub." when zone is "Stranglethorn Vale" and quest 1118 is active
  label: spf16_t1118
  goto "Stranglethorn Vale" 27.12 77.21 radius=20 optional
  turnin 1118

step "ACCEPT [Zanzil's Mixture and a Fool's Stout] from Crank Fizzlebub." when zone is "Stranglethorn Vale" and level >= 35 and quest 1118 is completed and quest 621 is completed and quest 1119 is not active and quest 1119 is not completed
  label: spf16_a1119
  goto "Stranglethorn Vale" 27.12 77.21 radius=20 optional
  accept 1119
  note: The two-hour delivery starts now. Return directly by ship and flight.

step "Return to the lower Booty Bay dock for Ratchet."
  label: spf16_crank_dock
  requires: spf16_crank_ship
  goto "Stranglethorn Vale" 26.0 73.3 radius=20

step "Stay aboard until Ratchet and walk back up to Bragok."
  label: spf16_crank_back
  requires: spf16_crank_ship
  enter "The Barrens"

step "Return to Bragok in Ratchet." when zone is "The Barrens"
  label: rat_out_fp
  goto "The Barrens" 63.1 37.2 radius=20

step "FLY to Gadgetzan."
  label: rat_out
  requires: rat_out_fp
  fly "Gadgetzan" when zone is not "Tanaris"
  enter "Tanaris"

step "TURN IN [March of the Silithid] to Alchemist Pestlezugg." when quest 4493 is active
  label: book1539g
  goto "Tanaris" 50.89 26.96 radius=20 optional
  turnin 4493

step "ACCEPT [Bungle in the Jungle] from Alchemist Pestlezugg." when quest 4496 is not active and quest 4496 is not completed and quest 4493 is completed and level >= 50
  label: book1510
  goto "Tanaris" 50.89 26.96 radius=20 optional
  accept 4496
  note: Keep 5 Un'Goro Soil from dirt piles or creature drops.

step "Head north through the pass to Mirage Raceway." when (((quest 1112 is active and zone is "Tanaris") or (zone is "Tanaris" and quest 1137 is active)) or zone is "Tanaris" and quest 1119 is active)
  label: a31_salt_pass
  goto "Tanaris" 51.1 24.5 radius=20
  enter "Thousand Needles"

step "TURN IN [News for Fizzle] to Fizzle Brassbolts." when zone is "Thousand Needles" and quest 1137 is active
  label: a31_fizzle_back
  goto "Thousand Needles" 78.06 77.12 radius=20 optional
  turnin 1137

step "ACCEPT [Keeping Pace] from Pozzik." when quest 1137 is completed and zone is "Thousand Needles" and level >= 29 and quest 1190 is not active and quest 1190 is not completed
  label: a31_pozzik_plans
  goto "Thousand Needles" 80.19 75.88 radius=20 optional
  accept 1190

step "Ask Zamek to distract Rizzle." when quest 1190 is active
  label: a31_zamek
  goto "Thousand Needles" 79.81 77.02 radius=20 optional
  gossip 4709
  note: Speak to Zamek by the goblin camp. Choose his distraction dialogue and follow as Rizzle leaves the plans unattended.

step "TURN IN [Keeping Pace] to Rizzle's Unguarded Plans." when quest 1190 is active and quest 1190 is active
  label: a31_rizzle
  goto "Thousand Needles" 77.21 77.4 radius=20 optional
  turnin 1190

step "ACCEPT [Rizzle's Schematics] from Rizzle's Unguarded Plans." when quest 1190 is completed and zone is "Thousand Needles" and quest 1194 is not active and quest 1194 is not completed
  label: a31_schematics
  goto "Thousand Needles" 77.21 77.4 radius=20 optional
  accept 1194

step "TURN IN [Rizzle's Schematics] to Pozzik." when zone is "Thousand Needles" and quest 1194 is active
  label: a31_schematics_back
  goto "Thousand Needles" 80.19 75.88 radius=20 optional
  turnin 1194
  note: SKIP [Indurium Ore]. This repeatable requests ore from Uldaman.

step "TURN IN [Parts for Kravel] to Kravel Koalbeard." when quest 1112 is active
  label: a31_parts_turn
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  turnin 1112

step "ACCEPT [Delivery to the Gnomes] from Kravel Koalbeard." when quest 1112 is completed and zone is "Thousand Needles" and quest 1114 is not active and quest 1114 is not completed
  label: a31_gnomes
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  accept 1114

step "TURN IN [Delivery to the Gnomes] to Fizzle Brassbolts." when zone is "Thousand Needles" and quest 1114 is active
  label: a31_gnomes_turn
  goto "Thousand Needles" 78.06 77.12 radius=20 optional
  turnin 1114

step "TURN IN [Zanzil's Mixture and a Fool's Stout] to Kravel Koalbeard." when quest 1119 is active and (zone is "Thousand Needles")
  label: spf16_race_book1346
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  turnin 1119
  note: If the timed delivery expired, abandon the failed quest. Both team choices require this turn-in.

step "Choose one team at Kravel Koalbeard." when quest 1120 is not active and quest 1120 is not completed and quest 1119 is completed and quest 1121 is not active and quest 1121 is not completed and level >= 35 and (zone is "Thousand Needles")
  label: spf16_race_book1347
  optional
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  note: Manually accept [Get the Gnomes Drunk] OR [Get the Goblins Drunk]. The other team locks out.

step "TURN IN [Get the Gnomes Drunk] to the Gnome Pit Boss." when quest 1120 is active and (zone is "Thousand Needles")
  label: spf16_race_book1349
  goto "Thousand Needles" 77.6 76.9 radius=20 optional
  turnin 1120

step "TURN IN [Get the Goblins Drunk] to the Goblin Pit Boss." when quest 1121 is active and (zone is "Thousand Needles")
  label: spf16_race_book1350
  goto "Thousand Needles" 79.9 76.7 radius=20 optional
  turnin 1121

step "ACCEPT [Report Back to Fizzlebub] from Kravel Koalbeard." when (quest 1122 is not active and quest 1122 is not completed and (quest 1120 is completed or quest 1121 is completed)) and level >= 35 and (zone is "Thousand Needles")
  label: spf16_race_book1350a
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  accept 1122
  note: Keep the report for the Chapter 34 Booty Bay stop.

step "Take the southern road back through Gadgetzan." when zone is "Thousand Needles"
  label: a31_salt_return
  goto "Thousand Needles" 74.2 93.6 radius=20
  enter "Tanaris"

step "Ride southwest to the pass into Un'Goro." when zone is "Tanaris"
  label: crater_pass
  goto "Tanaris" 27 56 radius=20
  note: Stay north of Thistleshrub Valley. Follow the descending trail instead of dropping from the rim.

step "Save Un'Goro Soil from loose dirt mounds while crossing the crater." when quest 3764 is not completed and level >= 47 and item 11018 < 20
  label: a31_soil_sticky
  sticky: on
  complete-with: a31_soil_finish
  collect 11018 count=20
  note: Also loot soil from beasts you already need. Keep 20 for Jenal. If you grow Morrowgrain, keep spare soil.

step "Descend the switchbacks to Torwa Pathfinder."
  label: book1540
  goto "Un'Goro Crater" 71.63 75.96 radius=20
  note: Leave 12 quest slots free for camp. Gather 7 crystals of each color. Keep 5 soil and 15 Bloodpetal Sprouts. Avoid patrolling Devilsaurs.

step "ACCEPT [The Apes of Un'Goro] from Torwa Pathfinder." when quest 4289 is not active and quest 4289 is not completed and level >= 47
  label: book1555
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  accept 4289

step "ACCEPT [The Fare of Lar'korwi] from Torwa Pathfinder." when quest 4290 is not active and quest 4290 is not completed and level >= 48
  label: book1573
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  accept 4290
  note: SKIP [Bloodpetal Poison] if offered. It is a druid quest.

step "ACCEPT [Uncanny Crystal] from Torwa Pathfinder." when game is forever and quest 87492 is not active and quest 87492 is not completed and level >= 50
  label: uncanny
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  accept 87492

step "Search the small island below Torwa." when game is forever and quest 87492 is active and quest 87492 is not complete
  label: blue
  goto "Un'Goro Crater" 66.28 75.2 radius=20 optional
  complete 87492
  > Loot the Damaged Blue Crystal.
  note: This quest crystal is separate from the ordinary blue Power Crystals.

step "ACCEPT [It's a Secret to Everybody] from the Wrecked Raft." when quest 3844 is not active and quest 3844 is not completed and level >= 47
  label: book1525
  goto "Un'Goro Crater" 63.02 68.6 radius=20 optional
  accept 3844

step "TURN IN [It's a Secret to Everybody] to the Small Pack." when quest 3844 is active
  label: book1526
  goto "Un'Goro Crater" 63.11 69.06 radius=20 optional
  turnin 3844
  note: Dive just beside the raft. Look on the bottom of the pond.

step "ACCEPT [It's a Secret to Everybody] from the Small Pack." when quest 3845 is not active and quest 3845 is not completed and quest 3844 is completed
  label: book1527
  goto "Un'Goro Crater" 63.11 69.06 radius=20 optional
  accept 3845

step "Open the Small Pack and keep all three items." when quest 3845 is active and quest 3845 is not complete and item 11107 >= 1
  label: open_pack
  use 11107
  complete 3845 objective=1
  > Keep the Large Compass.
  complete 3845 objective=2
  > Keep the Curled Map Parchment.
  complete 3845 objective=3
  > Keep the Lion-headed Key.

step "Search the Fresh Threshadon Carcass by the river." when quest 4290 is active and quest 4290 is not complete
  label: book1577
  goto "Un'Goro Crater" 68.74 56.71 radius=20 optional
  complete 4290
  > Loot a Piece of Threshadon Carcass.
  note: Loot ravasaurs on the way south. Watch for the journal and a crystal-covered scale.

step "Hunt for A Mangled Journal." when quest 3884 is not active and quest 3884 is not completed and item 11116 < 1
  label: book1578
  goto "Un'Goro Crater" 64 63 radius=20 optional
  collect 11116 count=1
  note: Hunt ravasaurs along the eastern river until the journal drops.

step "ACCEPT [Williden's Journal] from A Mangled Journal." when quest 3884 is not active and quest 3884 is not completed and item 11116 >= 1
  label: book1579
  use 11116
  accept 3884

step "Hunt for the Crystal Infused Scale." when game is forever and quest 87494 is not active and quest 87494 is not completed and item 280459 < 1
  label: scale_hunt
  goto "Un'Goro Crater" 64 63 radius=20 optional
  collect 280459 count=1
  note: Hunt Ravasaurs and Ravasaur Runners. Elder Diemetradons can also drop the scale.

step "ACCEPT [Microcrystal Contamination] from the Crystal Infused Scale." when game is forever and quest 87494 is not active and quest 87494 is not completed and item 280459 >= 1
  label: scale_start
  use 280459
  accept 87494

step "TURN IN [Microcrystal Contamination] to Torwa Pathfinder." when game is forever and quest 87494 is active
  label: scale_return
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  turnin 87494

step "TURN IN [Uncanny Crystal] to Torwa Pathfinder." when game is forever and quest 87492 is active and quest 87492 is complete
  label: crystal_return
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  turnin 87492

step "TURN IN [The Fare of Lar'korwi] to Torwa Pathfinder." when quest 4290 is active and quest 4290 is complete
  label: book1580
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  turnin 4290

step "ACCEPT [The Scent of Lar'korwi] from Torwa Pathfinder." when quest 4291 is not active and quest 4291 is not completed and quest 4290 is completed
  label: book1581
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  accept 4291

step "Step on a ravasaur nest to lure a Lar'korwi Mate." when quest 4291 is active and quest 4291 is not complete
  label: book1582
  goto "Un'Goro Crater" 66.4 66.8 radius=20 optional
  complete 4291
  > Loot 2 Ravasaur Pheromone Glands.
  note: Try the next nest at 66.3, 63.9 or 71.4, 60. Clear nearby ravasaurs before stepping on the eggs.

step "TURN IN [The Scent of Lar'korwi] to Torwa Pathfinder." when quest 4291 is active and quest 4291 is complete
  label: book1583
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  turnin 4291

step "ACCEPT [The Bait for Lar'korwi] from Torwa Pathfinder." when quest 4292 is not active and quest 4292 is not completed and quest 4291 is completed
  label: book1584
  optional
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  accept 4292
  note: Save Torwa's Pouch for the eastern pylon visit. Lar'korwi is level 56.

step "Follow the river north, collecting crystals on both banks." when quest 4289 is active and quest 4289 is not complete
  label: river
  goto "Un'Goro Crater" 68.74 56.71 radius=20
  note: Keep following the eastern side of the crater toward Fungal Rock. Avoid the central volcano for now.

step "Pass the abandoned camp on the way to Fungal Rock." when quest 4289 is active and quest 4289 is not complete
  label: east_camp
  goto "Un'Goro Crater" 68.54 36.54 radius=20
  note: Return for the food crate after meeting Williden.

step "Hunt apes outside Fungal Rock." when quest 4289 is active and quest 4289 is not complete
  label: book1574
  goto "Un'Goro Crater" 60.4 16.7 radius=20 optional
  complete 4289 objective=1
  > Loot 2 Un'Goro Gorilla Pelts.
  complete 4289 objective=2
  > Loot 2 Un'Goro Stomper Pelts.
  complete 4289 objective=3
  > Loot 2 Un'Goro Thunderer Pelts.
  note: Check the cave mouth near 63.8, 16.5 for Thunderers. Save the deeper cave for A-Me and U'cha.

step "Follow the northern wall west toward Marshal's Refuge."
  label: north_edge
  goto "Un'Goro Crater" 55.3 10.1 radius=20
  note: Collect crystals as you ride. Leave the pylon until J.D. Collie gives you the quest.

step "ACCEPT [Chasing A-Me 01] from Karna Remtravel." when quest 4243 is not active and quest 4243 is not completed and level >= 48
  label: book1552
  goto "Un'Goro Crater" 46.38 13.44 radius=20 optional
  accept 4243
  note: Karna is below the camp. Visit A-Me on the return from Torwa.

step "Learn the Marshal's Refuge flight path from Gryfe." when taxi "Marshal's Refuge" is not known
  label: book1541
  goto "Un'Goro Crater" 45.23 5.83 radius=20 optional
  taxi "Marshal's Refuge"

step "TURN IN [It's a Secret to Everybody] to Linken." when quest 3845 is active
  label: book1553
  goto "Un'Goro Crater" 44.66 8.1 radius=20 optional
  turnin 3845
  note: Open the Small Pack if you still have it.

step "ACCEPT [It's a Secret to Everybody] from Linken." when quest 3908 is not active and quest 3908 is not completed and quest 3845 is completed
  label: book1554
  goto "Un'Goro Crater" 44.66 8.1 radius=20 optional
  accept 3908
  note: Carry the sword to Donova Snowden in Winterspring, Chapter 33.

step "TURN IN [Williden's Journal] to Williden Marshal." when quest 3884 is active
  label: book1597
  goto "Un'Goro Crater" 43.95 7.14 radius=20 optional
  turnin 3884

step "ACCEPT [Expedition Salvation] from Williden Marshal." when quest 3881 is not active and quest 3881 is not completed and level >= 48
  label: book1543
  goto "Un'Goro Crater" 43.95 7.14 radius=20 optional
  accept 3881
  note: You need a crate from the eastern camp and equipment from the southwestern camp.

step "Enter the cave behind Marshal's Refuge." when quest 4284 is not active and quest 4284 is not completed
  label: collie_in
  goto "Un'Goro Crater" 43.7 7.2 radius=20
  note: Follow the passage north to J.D. Collie.

step "ACCEPT [Crystals of Power] from J.D. Collie." when quest 4284 is not active and quest 4284 is not completed and level >= 47
  label: book1551
  goto "Un'Goro Crater" 41.92 2.7 radius=20 optional
  accept 4284
  note: Collect crystals before the main loop so all three pylons count on the first visit.

step "Finish gathering crystals near the northern crater wall." when quest 4284 is active and quest 4284 is not complete
  label: book1590
  goto "Un'Goro Crater" 49.2 21.9 radius=20 optional
  complete 4284 objective=1
  > Gather 7 Red Power Crystals.
  complete 4284 objective=2
  > Gather 7 Yellow Power Crystals.
  complete 4284 objective=3
  > Gather 7 Green Power Crystals.
  complete 4284 objective=4
  > Gather 7 Blue Power Crystals.
  note: Leave the cave through camp. Search around the tar pits and outer wall, then return through the cave behind Gryfe.

step "TURN IN [Crystals of Power] to J.D. Collie." when quest 4284 is active and quest 4284 is complete
  label: book1601
  goto "Un'Goro Crater" 41.92 2.7 radius=20 optional
  turnin 4284

step "ACCEPT [The Northern Pylon] from J.D. Collie." when quest 4285 is not active and quest 4285 is not completed and quest 4284 is completed
  label: book1602
  goto "Un'Goro Crater" 41.92 2.7 radius=20 optional
  accept 4285
  note: Take all three pylon quests before leaving the cave.

step "ACCEPT [The Eastern Pylon] from J.D. Collie." when quest 4287 is not active and quest 4287 is not completed and quest 4284 is completed
  label: book1603
  goto "Un'Goro Crater" 41.92 2.7 radius=20 optional
  accept 4287

step "ACCEPT [The Western Pylon] from J.D. Collie." when quest 4288 is not active and quest 4288 is not completed and quest 4284 is completed
  label: book1604
  goto "Un'Goro Crater" 41.92 2.7 radius=20 optional
  accept 4288

step "Retrace the passage south into camp." when quest 4285 is active or quest 4287 is active or quest 4288 is active
  label: collie_out
  goto "Un'Goro Crater" 43.7 7.2 radius=20

step "ACCEPT [Alien Ecology] from Hol'anyee Marshal." when quest 3883 is not active and quest 3883 is not completed and level >= 48
  label: book1546
  goto "Un'Goro Crater" 43.89 7.24 radius=20 optional
  accept 3883
  note: Keep the Scraping Vial for the southern hive.

step "ACCEPT [Hol'anyee's Big Book of Big Lizards] from Hol'anyee Marshal." when game is forever and quest 92020 is not active and quest 92020 is not completed and level >= 55
  label: hyjal_book
  optional
  goto "Un'Goro Crater" 43.89 7.24 radius=20 optional
  accept 92020
  note: Optional. Deliver the book to Tiala Whitemane on Hyjal Summit during Chapter 36a.

step "ACCEPT [Roll the Bones] from Spark Nilminer." when quest 3882 is not active and quest 3882 is not completed and level >= 49
  label: book1544
  goto "Un'Goro Crater" 43.5 7.42 radius=20 optional
  accept 3882

step "ACCEPT [Lost!] from Spraggle Frock." when quest 4492 is not active and quest 4492 is not completed and level >= 50
  label: book1547
  goto "Un'Goro Crater" 43.62 8.5 radius=20 optional
  accept 4492
  note: Save Ringo for the last trip back to camp.

step "ACCEPT [Beware of Pterrordax] from the Beware of Pterrordax sign." when quest 4501 is not active and quest 4501 is not completed and level >= 49
  label: book1548
  goto "Un'Goro Crater" 43.52 8.45 radius=20 optional
  accept 4501
  note: The sign is beside Spraggle. Regular and Frenzied Pterrordax count separately.

step "ACCEPT [Muigin and Larion] from Muigin." when quest 4141 is not active and quest 4141 is not completed and level >= 47
  label: book1542
  goto "Un'Goro Crater" 42.94 9.64 radius=20 optional
  accept 4141

step "ACCEPT [Shizzle's Flyer] from Shizzle." when quest 4503 is not active and quest 4503 is not completed and level >= 49
  label: book1545
  goto "Un'Goro Crater" 44.23 11.59 radius=20 optional
  accept 4503
  note: Loot both kinds of Pterrordax for scales. Save room for bones and Diemetradon scales.

step "Hunt Tar Beasts, Tar Lords and Tar Lurkers at the tar pits." when quest 4504 is active and quest 4504 is not complete
  label: book1557
  goto "Un'Goro Crater" 49.2 21.9 radius=20 optional
  complete 4504
  > Loot 12 Super Sticky Tar.
  note: Circle the pools rather than running through the tar.

step "Examine the Northern Crystal Pylon." when quest 4285 is active and quest 4285 is not complete
  label: book1605
  goto "Un'Goro Crater" 56.52 12.54 radius=20 optional
  complete 4285
  > Record the northern pylon reading.
  note: Follow the rising trail along the crater wall. Interact with the pylon and check the quest log before leaving.

step "Hunt regular Pterrordax on the northern ledges." when quest 4501 is active and quest 4501 is not complete
  label: book1563
  goto "Un'Goro Crater" 56.3 11.5 radius=20 optional
  complete 4501 objective=1
  > Kill 10 Pterrordax.
  note: Loot webbed scales. Check the ledge at 50.1, 10.2 as you head west. Fledglings do not count.

step "Hunt Frenzied Pterrordax and collect scales along the western rim." when (quest 4501 is active and quest 4501 is not complete) or (quest 4503 is active and quest 4503 is not complete)
  label: book1565
  goto "Un'Goro Crater" 36.3 40.3 radius=20 optional
  complete 4501 objective=2 when quest 4501 is active and quest 4501 is not complete
  > Kill 15 Frenzied Pterrordax.
  complete 4503 objective=2 when quest 4503 is active and quest 4503 is not complete
  > Loot 8 Webbed Pterrordax Scales.
  note: Use the slopes along the wall and watch for Devilsaurs.

step "Reach level 51 before moving on." when level < 51 and quest 974 is not active and quest 974 is not completed
  label: krakle_level
  goto "Un'Goro Crater" 36.3 40.3 radius=20 optional
  grind 51
  note: Krakle offers Finding the Source at 51. Finish the nearby hunts or clear single Frenzied Pterrordax.

step "ACCEPT [Finding the Source] from Krakle." when quest 974 is not active and quest 974 is not completed and level >= 51
  label: book1566
  goto "Un'Goro Crater" 30.93 50.44 radius=20 optional
  accept 974
  note: Keep Krakle's Thermometer. Only the hottest vent gives credit.

step "Approach Fire Plume Ridge from the west." when (quest 974 is active and quest 974 is not complete) or (quest 4502 is active and quest 4502 is not complete)
  label: ridge_west
  goto "Un'Goro Crater" 45.48 48.53 radius=20
  note: Follow the rising path around the cone. Hunt fire elementals as you climb.

step "Use Krakle's Thermometer at the summit lava pool." when quest 974 is active and quest 974 is not complete
  label: book1567
  goto "Un'Goro Crater" 49.69 45.64 radius=20 optional
  use 12472
  complete 974 objective=1
  > Find the hottest area of Fire Plume Ridge.
  note: The lower vents do not count. Avoid the elite near the summit cave.

step "Finish the fire elemental hunt on the ridge." when quest 4502 is active and quest 4502 is not complete
  label: ash_hunt
  goto "Un'Goro Crater" 48.06 53.3 radius=20 optional
  complete 4502
  > Loot 9 Un'Goro Ash.
  note: Stay on the slopes and avoid the lava.

step "Descend the western trail to the crater floor." when quest 974 is complete
  label: ridge_exit
  goto "Un'Goro Crater" 45.48 48.53 radius=20
  note: Follow the path west to Golakka Hot Springs.

step "TURN IN [Finding the Source] to Krakle." when quest 974 is active and quest 974 is complete
  label: book1591
  goto "Un'Goro Crater" 30.93 50.44 radius=20 optional
  turnin 974

step "ACCEPT [The New Springs] from Krakle." when quest 980 is not active and quest 980 is not completed and quest 974 is completed and level >= 51
  label: book1592
  goto "Un'Goro Crater" 30.93 50.44 radius=20 optional
  accept 980
  note: Deliver this to Donova Snowden with Linken's sword in Chapter 33.

step "Examine the Western Crystal Pylon." when quest 4288 is active and quest 4288 is not complete
  label: book1610
  goto "Un'Goro Crater" 23.86 59.19 radius=20 optional
  complete 4288
  > Record the western pylon reading.
  note: Follow the outer wall southwest from Golakka Hot Springs. Interact with the pylon and check the quest log before leaving.

step "Search the southwestern bone fields." when quest 3882 is active and quest 3882 is not complete
  label: book1569
  goto "Un'Goro Crater" 33.1 73.4 radius=20 optional
  complete 3882
  > Loot 8 Dinosaur Bones.
  note: Check loose bones and loot the dinosaurs you kill. Keep away from Devilsaurs.

step "Search the ruined camp southwest of the volcano." when quest 3881 is active and quest 3881 is not complete
  label: book1568
  goto "Un'Goro Crater" 38.45 66.06 radius=20 optional
  complete 3881 objective=2
  > Loot the Research Equipment.
  note: Look among the abandoned camp supplies.

step "Hunt Diemetradons along the southern flats." when quest 4503 is active and quest 4503 is not complete
  label: book1570
  goto "Un'Goro Crater" 48.2 65.1 radius=20 optional
  complete 4503 objective=1
  > Loot 8 Webbed Diemetradon Scales.
  note: Young and Elder Diemetradons also drop the scales.

step "Finish gathering soil before entering the hive." when quest 4496 is active and quest 4496 is not complete
  label: book1572
  goto "Un'Goro Crater" 49 76.2 radius=20 optional
  complete 4496 objective=2
  > Collect 5 Un'Goro Soil.
  note: Check dirt piles or loot crater creatures. Keep the soil for Pestlezugg.

step "Hunt Gorishi insects at the southern hive." when quest 4496 is active and quest 4496 is not complete
  label: book1571
  goto "Un'Goro Crater" 49 76.2 radius=20 optional
  complete 4496 objective=1
  > Loot a Gorishi Scent Gland.
  note: Check Workers, Wasps and Reavers on the way to the entrance.

step "Enter the hive beneath the giant insect spines." when quest 3883 is active and quest 3883 is not complete
  label: hive_entry
  goto "Un'Goro Crater" 50 78.6 radius=20
  note: Clear the entrance before descending.

step "Descend to the first tunnel junction." when quest 3883 is active and quest 3883 is not complete
  label: hive_fork
  goto "Un'Goro Crater" 50.3 79.5 radius=20

step "At the fork, stay left toward the hatchery." when quest 3883 is active and quest 3883 is not complete
  label: larvae
  goto "Un'Goro Crater" 50 81.1 radius=20
  note: Look for larvae hanging from the ceiling.

step "Use the Scraping Vial on the mound in the hatchery." when quest 3883 is active and quest 3883 is not complete
  label: book1571a
  goto "Un'Goro Crater" 49.5 82.8 radius=20 optional
  use 11132
  complete 3883
  > Collect a Hive Wall Sample.
  note: Clear the chamber before using the vial. Stand on the central mound.

step "Retrace the tunnel to the first fork." when quest 3883 is complete
  label: hive_back
  goto "Un'Goro Crater" 50.3 79.5 radius=20

step "Follow the slope up to daylight." when quest 3883 is complete
  label: hive_exit
  goto "Un'Goro Crater" 50 78.6 radius=20
  note: Stay on the tunnel floor until you are outside.

step "TURN IN [The Apes of Un'Goro] to Torwa Pathfinder." when quest 4289 is active and quest 4289 is complete
  label: book1587
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  turnin 4289

step "ACCEPT [The Mighty U'cha] from Torwa Pathfinder." when quest 4301 is not active and quest 4301 is not completed and quest 4289 is completed and level >= 50
  label: ucha
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  accept 4301
  note: Hunt the red ape during the return visit to Fungal Rock.

step "Approach the eastern ledge from the river." when (quest 4287 is active and quest 4287 is not complete) or (quest 4292 is active and quest 4292 is not complete)
  label: east_shelf
  goto "Un'Goro Crater" 71.4 60 radius=20
  note: Follow the base of the eastern wall to the rising path. Stay on the shelf for the bait rock.

step "Examine the Eastern Crystal Pylon." when quest 4287 is active and quest 4287 is not complete
  label: book1609
  goto "Un'Goro Crater" 77.16 49.98 radius=20 optional
  complete 4287
  > Record the eastern pylon reading.
  note: Climb the trail to the eastern shelf. Interact with the pylon and check the quest log before leaving.

step "Open Torwa's Pouch at the flat rock." when quest 4292 is active and quest 4292 is not complete
  label: book1585
  goto "Un'Goro Crater" 79.92 49.91 radius=20 optional
  use 11568 when item 11568 >= 1
  use 11569 when item 11569 >= 1
  use 11570 when item 11570 >= 1
  complete 4292
  > Loot Lar'korwi's Head.
  note: Place the Preserved Threshadon Meat first, then apply the Pheromone Mixture to the meat. Clear the ledge before summoning.

step "Hunt Bloodpetal plants near the tar pits." when quest 4141 is active and quest 4141 is not complete
  label: book1556
  goto "Un'Goro Crater" 58.9 37.1 radius=20 optional
  complete 4141
  > Loot 15 Bloodpetals.
  note: Descend the eastern trail. Kill Lashers and Threshers. The sprouts for Dadanga are separate ground objects.

step "Search the abandoned camp on the eastern river." when quest 3881 is active and quest 3881 is not complete
  label: book1568a
  goto "Un'Goro Crater" 68.54 36.54 radius=20 optional
  complete 3881 objective=1
  > Loot the Crate of Foodstuffs.
  note: Check the boxes at the abandoned camp by the river.

step "Enter Fungal Rock through the northern cave mouth." when (quest 4301 is active and quest 4301 is not complete) or quest 4243 is active or quest 4244 is active
  label: fungal_in
  goto "Un'Goro Crater" 63.8 16.5 radius=20
  note: Clear toward the first junction. The right branch leads to A-Me 01.

step "Follow the passage to the fork inside Fungal Rock." when quest 4301 is active and quest 4301 is not complete
  label: fungal_fork
  goto "Un'Goro Crater" 65.6 14.7 radius=20
  note: Look for the passage leading farther up the cave.

step "Find the large red ape in the upper chamber." when quest 4301 is active and quest 4301 is not complete
  label: red_ape
  goto "Un'Goro Crater" 68.14 12.56 radius=20 optional
  complete 4301
  > Loot U'cha's Pelt.
  note: Clear the other gorillas first. Retrace the tunnel to the junction for A-Me.

step "TURN IN [Chasing A-Me 01] to A-Me 01." when quest 4243 is active
  label: book1558
  goto "Un'Goro Crater" 67.66 16.76 radius=20 optional
  turnin 4243
  note: Take the right branch from the entrance. If you lack a Mithril Casing, SKIP [Chasing A-Me 01] until you have one.

step "ACCEPT [Chasing A-Me 01] from A-Me 01." when quest 4244 is not active and quest 4244 is not completed and quest 4243 is completed and item 10561 >= 1
  label: book1559
  goto "Un'Goro Crater" 67.66 16.76 radius=20 optional
  accept 4244
  note: Give her the casing now.

step "TURN IN [Chasing A-Me 01] to A-Me 01." when quest 4244 is active and item 10561 >= 1
  label: book1561
  goto "Un'Goro Crater" 67.66 16.76 radius=20 optional
  turnin 4244
  note: SKIP the final [Chasing A-Me 01] if solo. The escort can pull the entire passage.

step "Retrace the passage to the cave entrance." when quest 4301 is complete or quest 4243 is completed or quest 4245 is active
  label: fungal_out
  goto "Un'Goro Crater" 63.8 16.5 radius=20
  note: Use the same exit on the north wall of the crater.

step "TURN IN [Chasing A-Me 01] to Karna Remtravel." when quest 4245 is active and quest 4245 is complete
  label: book1606
  goto "Un'Goro Crater" 46.38 13.44 radius=20 optional
  turnin 4245

step "TURN IN [The Mighty U'cha] to Torwa Pathfinder." when quest 4301 is active and quest 4301 is complete
  label: ucha_end
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  turnin 4301

step "TURN IN [The Bait for Lar'korwi] to Torwa Pathfinder." when quest 4292 is active and quest 4292 is complete
  label: book1586
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  turnin 4292

step "Follow the river toward the east slope of Fire Plume Ridge." when quest 4492 is active
  label: ringo_approach
  goto "Un'Goro Crater" 54.01 47.61 radius=20
  note: Look for the small cave on the slope below the summit.

step "TURN IN [Lost!] to Ringo." when quest 4492 is active
  label: book1588
  goto "Un'Goro Crater" 51.9 49.84 radius=20 optional
  turnin 4492
  note: Finish other errands before taking Ringo back to camp.

step "ACCEPT [A Little Help From My Friends] from Ringo." when quest 4491 is not active and quest 4491 is not completed and quest 4492 is completed
  label: book1589
  optional
  goto "Un'Goro Crater" 51.9 49.84 radius=20 optional
  accept 4491
  note: Optional follower. Go straight to Spraggle. Target Ringo and use the canteen when he faints.

step "Lead Ringo back out of the cave." when quest 4491 is active and quest 4491 is not complete
  label: ringo_out
  goto "Un'Goro Crater" 54.01 47.61 radius=20
  use 11804
  note: Keep Ringo close and use the canteen only when he collapses.

step "Lead Ringo north past the tar pits." when quest 4491 is active and quest 4491 is not complete
  label: ringo_north
  goto "Un'Goro Crater" 49.2 21.9 radius=20
  use 11804
  note: Go around the pools. Stop if Ringo falls behind.

step "Bring Ringo up the ramp to Spraggle at Marshal's Refuge." when quest 4491 is active and quest 4491 is not complete
  label: a31_ringo_reunion
  goto "Un'Goro Crater" 43.62 8.5 radius=20 optional
  use 11804
  complete 4491
  > Stay for the reunion until the quest receives credit.
  note: Target Ringo and use Spraggle's Canteen if he faints. If you lose him and the quest fails, abandon it and restart at the cave.

step "TURN IN [A Little Help From My Friends] to Spraggle Frock." when quest 4491 is active and quest 4491 is complete
  label: book1593
  goto "Un'Goro Crater" 43.62 8.5 radius=20 optional
  turnin 4491

step "TURN IN [Beware of Pterrordax] to Spraggle Frock." when quest 4501 is active and quest 4501 is complete
  label: book1600
  goto "Un'Goro Crater" 43.62 8.5 radius=20 optional
  turnin 4501

step "TURN IN [Shizzle's Flyer] to Shizzle." when quest 4503 is active and quest 4503 is complete
  label: book1599
  goto "Un'Goro Crater" 44.23 11.59 radius=20 optional
  turnin 4503

step "TURN IN [Muigin and Larion] to Muigin." when quest 4141 is active and quest 4141 is complete
  label: book1594
  goto "Un'Goro Crater" 42.94 9.64 radius=20 optional
  turnin 4141

step "ACCEPT [A Visit to Gregan] from Muigin." when quest 4142 is not active and quest 4142 is not completed and quest 4141 is completed
  label: book1595
  optional
  goto "Un'Goro Crater" 42.94 9.64 radius=20 optional
  accept 4142
  note: Optional flight to Feralas before returning to Gadgetzan.

step "TURN IN [Roll the Bones] to Spark Nilminer." when quest 3882 is active and quest 3882 is complete
  label: book1598
  goto "Un'Goro Crater" 43.5 7.42 radius=20 optional
  turnin 3882

step "TURN IN [Alien Ecology] to Hol'anyee Marshal." when quest 3883 is active and quest 3883 is complete
  label: book1608
  goto "Un'Goro Crater" 43.89 7.24 radius=20 optional
  turnin 3883

step "TURN IN [Expedition Salvation] to Williden Marshal." when quest 3881 is active and quest 3881 is complete
  label: book1596
  goto "Un'Goro Crater" 43.95 7.14 radius=20 optional
  turnin 3881

step "ACCEPT [Dadanga is Hungry!] from Dadanga." when quest 5150 is not active and quest 5150 is not completed and item 11315 >= 15
  label: dad
  optional
  goto "Un'Goro Crater" 43.63 7.17 radius=20 optional
  accept 5150
  note: Trade the 15 Bloodpetal Sprouts for a reward. SKIP repeat batches unless you have extra sprouts.

step "TURN IN [Dadanga is Hungry!] to Dadanga." when quest 5150 is active and item 11315 >= 15
  label: dad_end
  goto "Un'Goro Crater" 43.63 7.17 radius=20 optional
  turnin 5150

step "Enter the cave behind Marshal's Refuge." when quest 4285 is complete or quest 4287 is complete or quest 4288 is complete or quest 4321 is active
  label: pylon_cave
  goto "Un'Goro Crater" 43.7 7.2 radius=20
  note: Follow the passage north to J.D. Collie.

step "TURN IN [The Northern Pylon] to J.D. Collie." when quest 4285 is active and quest 4285 is complete
  label: book1607
  goto "Un'Goro Crater" 41.92 2.7 radius=20 optional
  turnin 4285

step "TURN IN [The Eastern Pylon] to J.D. Collie." when quest 4287 is active and quest 4287 is complete
  label: book1611
  goto "Un'Goro Crater" 41.92 2.7 radius=20 optional
  turnin 4287

step "TURN IN [The Western Pylon] to J.D. Collie." when quest 4288 is active and quest 4288 is complete
  label: book1612
  goto "Un'Goro Crater" 41.92 2.7 radius=20 optional
  turnin 4288

step "ACCEPT [Making Sense of It] from J.D. Collie." when quest 4321 is not active and quest 4321 is not completed and quest 4285 is completed and quest 4287 is completed and quest 4288 is completed
  label: book1549
  goto "Un'Goro Crater" 41.92 2.7 radius=20 optional
  accept 4321
  note: SKIP the repeatable crystal exchanges unless you want consumables.

step "TURN IN [Making Sense of It] to J.D. Collie." when quest 4321 is active
  label: book1550
  goto "Un'Goro Crater" 41.92 2.7 radius=20 optional
  turnin 4321

step "Retrace the passage south into camp." when zone is "Un'Goro Crater"
  label: camp_exit
  goto "Un'Goro Crater" 43.7 7.2 radius=20

step "Finish collecting 20 soil samples for Jenal before leaving the crater." when zone is "Un'Goro Crater" and level >= 47 and quest 3764 is not completed and item 11018 < 20
  label: a31_soil_finish
  collect 11018 count=20
  note: Search the dirt piles along the crater floor and loot nearby ordinary dinosaurs.

step "Go to Gryfe for the Feralas flight." when zone is "Un'Goro Crater" and (quest 4142 is active or (quest 1452 is active and (item 6258 < 3 or item 6259 < 3)))
  label: gregan_fly_fp
  goto "Un'Goro Crater" 45.23 5.83 radius=20

step "FLY to Feathermoon Stronghold."
  label: gregan_fly
  requires: gregan_fly_fp
  fly "Feathermoon Stronghold" when zone is not "Feralas"
  enter "Feralas"

step "Board the eastbound ferry at the Feathermoon pier." when (quest 4142 is active or (quest 1452 is active and (item 6258 < 3 or item 6259 < 3)))
  label: a31_feather_board
  requires: gregan_fly
  goto "Feralas" 31.0 39.5 radius=20

step "Take the ferry east to the mainland."
  label: gregan_dock
  requires: a31_feather_board
  goto "Feralas" 44.6 43.4 radius=20
  note: Ride north on the road after disembarking.

step "Follow the mainland trail north." when (quest 4142 is active or (quest 1452 is active and (item 6258 < 3 or item 6259 < 3)))
  label: a31_north_trail_1
  goto "Feralas" 46.5 38 radius=20

step "Keep to the lower trail around the ridge." when (quest 4142 is active or (quest 1452 is active and (item 6258 < 3 or item 6259 < 3)))
  label: a31_north_trail_2
  goto "Feralas" 47.5 36.2 radius=20

step "Follow the inland trail to the fork." when (quest 4142 is active or (quest 1452 is active and (item 6258 < 3 or item 6259 < 3)))
  label: a31_north_trail_3
  goto "Feralas" 48.3 34.1 radius=20
  note: SKIP [To the Top] if offered. It is repeatable transport.

step "TURN IN [A Visit to Gregan] to Gregan Brewspewer." when quest 4142 is active
  label: gregan
  goto "Feralas" 45.1 25.6 radius=20 optional
  turnin 4142
  note: SKIP [Haze of Evil]. It requires the Sunken Temple dungeon.

step "Hunt Ironfur Patriarchs near Gregan at the Twin Colossals." when quest 1452 is active and item 6258 < 3
  label: a31_ironfur_livers
  goto "Feralas" 46.48 26.01 radius=20 optional
  collect 6258 count=3 for=1452
  > Loot 3 Ironfur Livers.
  note: Kill and loot Groddoc Thunderers on the same sweep if you still need their livers.

step "Finish the Groddoc Thunderers near Gregan." when quest 1452 is active and item 6259 < 3
  label: a31_groddoc_livers
  goto "Feralas" 43.83 25.33 radius=20 optional
  collect 6259 count=3 for=1452
  > Loot 3 Groddoc Livers.

step "Return to the dock and board the ferry west." when zone is "Feralas" and subzone is not "Feathermoon Stronghold" and subzone is not "Sardor Isle"
  label: gregan_back
  goto "Feralas" 44.6 43.4 radius=20

step "Disembark at Feathermoon Stronghold."
  label: a31_feather_return
  requires: gregan_back
  goto "Feralas" 31.0 39.5 radius=20

step "Go to the flight master for Ratchet." when zone is "Un'Goro Crater" and quest 4502 is complete
  label: refuge_ash_fp
  goto "Un'Goro Crater" 45.23 5.83 radius=20

step "FLY to Ratchet."
  label: refuge_ash
  requires: refuge_ash_fp
  fly "Ratchet" when zone is not "The Barrens"
  enter "The Barrens"

step "ACCEPT [Jonespyre's Request] from Innkeeper Shyria." when zone is "Feralas" and quest 3781 is completed and quest 3791 is not active and quest 3791 is not completed and quest 3787 is not active and quest 3787 is not completed and quest 3788 is not active and quest 3788 is not completed
  label: a31c_jones
  goto "Feralas" 30.97 43.49 radius=20 optional
  accept 3788

step "TURN IN [Jonespyre's Request] to Quintis Jonespyre." when zone is "Feralas" and quest 3787 is active
  label: a31c_jones_sw
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3787

step "TURN IN [Jonespyre's Request] to Quintis Jonespyre." when zone is "Feralas" and quest 3788 is active
  label: a31c_jones_t
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3788

step "ACCEPT [The Mystery of Morrowgrain] from Quintis Jonespyre." when zone is "Feralas" and quest 3781 is completed and item 11040 >= 10 and quest 3791 is not active and quest 3791 is not completed
  label: a31c_morrowgrain
  optional
  goto "Feralas" 32.45 43.79 radius=20 optional
  accept 3791

step "TURN IN [The Mystery of Morrowgrain] to Quintis Jonespyre." when zone is "Feralas" and item 11040 >= 10 and quest 3791 is active
  label: a31c_grain_t
  optional
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3791

step "Go to the flight master for Ratchet." when zone is "Feralas" and quest 4502 is complete
  label: feather_ash_fp
  goto "Feralas" 30.2 43.2 radius=20

step "FLY to Ratchet."
  label: feather_ash
  requires: feather_ash_fp
  fly "Ratchet" when zone is not "The Barrens"
  enter "The Barrens"

step "TURN IN [Volcanic Activity] to Liv Rizzlefix." when quest 4502 is active and quest 4502 is complete
  label: ash_end
  goto "The Barrens" 62.5 38.7 radius=20 optional
  turnin 4502

step "Go to the flight master for Gadgetzan." when zone is "Un'Goro Crater"
  label: book1613_fp
  goto "Un'Goro Crater" 45.23 5.83 radius=20

step "FLY to Gadgetzan."
  label: book1613
  requires: book1613_fp
  fly "Gadgetzan" when zone is not "Tanaris"
  enter "Tanaris"

step "Go to the flight master for Gadgetzan." when zone is "Feralas"
  label: feather_tan_fp
  goto "Feralas" 30.2 43.2 radius=20

step "FLY to Gadgetzan."
  label: feather_tan
  requires: feather_tan_fp
  fly "Gadgetzan" when zone is not "Tanaris"
  enter "Tanaris"

step "Go to the flight master for Gadgetzan." when zone is "The Barrens"
  label: rat_tan_fp
  goto "The Barrens" 63.1 37.2 radius=20

step "FLY to Gadgetzan."
  label: rat_tan
  requires: rat_tan_fp
  fly "Gadgetzan" when zone is not "Tanaris"
  enter "Tanaris"

step "TURN IN [Bungle in the Jungle] to Alchemist Pestlezugg." when quest 4496 is active and quest 4496 is complete
  label: book1614
  goto "Tanaris" 50.89 26.96 radius=20 optional
  turnin 4496
  note: SKIP [Pawn Captures Queen] when solo. Summoning the queen triggers repeated waves of guards.

step "TURN IN [Pawn Captures Queen] to Alchemist Pestlezugg." when quest 4507 is active and quest 4507 is complete
  label: queen_return
  goto "Tanaris" 50.89 26.96 radius=20 optional
  turnin 4507

step "ACCEPT [Calm Before the Storm] from Alchemist Pestlezugg." when quest 4508 is not active and quest 4508 is not completed and quest 4507 is completed
  label: calm
  optional
  goto "Tanaris" 50.89 26.96 radius=20 optional
  accept 4508
  note: Optional delivery for players who have already defeated the queen.

step "TURN IN [Super Sticky] to Tran'rek." when quest 4504 is active and quest 4504 is complete
  label: book1615
  goto "Tanaris" 51.57 26.76 radius=20 optional
  turnin 4504

step "Go to Bera Stonehammer in Gadgetzan." when (quest 4508 is active and (zone is "Tanaris" or zone is "Teldrassil")) or (zone is "Tanaris" and level >= 47 and quest 3781 is not completed and item 11018 >= 20)
  label: calm_flight_fp
  goto "Tanaris" 51.01 29.34 radius=20

step "FLY to Rut'theran Village."
  label: calm_flight
  requires: calm_flight_fp
  fly "Rut'theran Village" when zone is not "Teldrassil"
  enter "Teldrassil"
  note: Connect through Auberdine if needed. The village is on Teldrassil.

step "TURN IN [Favored of Elune?] to Erelas Ambersky." when zone is "Teldrassil" and quest 3661 is complete and quest 3661 is active
  label: a31b_feathers
  goto "Teldrassil" 55.5 92.04 radius=20 optional
  turnin 3661

step "ACCEPT [Moontouched Wildkin] from Erelas Ambersky." when zone is "Teldrassil" and level >= 52 and quest 3661 is completed and quest 978 is not active and quest 978 is not completed
  label: a31b_snow
  goto "Teldrassil" 55.5 92.04 radius=20 optional
  accept 978

step "Take the pink portal to Darnassus." when (zone is "Teldrassil" and (quest 4508 is active and (zone is "Tanaris" or zone is "Teldrassil"))) or (zone is "Teldrassil" and level >= 47 and quest 3781 is not completed and item 11018 >= 20)
  label: calm_flight_portal
  goto "Teldrassil" 55.9 89.6 radius=20
  note: Follow the causeway to the Temple of the Moon after crossing.
  enter "Darnassus"

step "TURN IN [Calm Before the Storm] to Gracina Spiritmight." when quest 4508 is active
  label: calm_end
  goto "Darnassus" 41.8 85.6 radius=20 optional
  turnin 4508
  note: Look on the upper level of the Temple of the Moon.

step "ACCEPT [Calm Before the Storm] from Gracina Spiritmight." when quest 4508 is completed and level >= 50 and quest 4510 is not active and quest 4510 is not completed
  label: spf15_voucher
  goto "Darnassus" 41.85 85.63 radius=20 optional
  accept 4510

step "ACCEPT [Sisters In Duty] from Sentinel Dalia Sunblade." when game is forever and zone is "Darnassus" and level >= 45 and quest 98067 is completed and quest 98096 is not active and quest 98096 is not completed
  label: spf16_a98096
  goto "Darnassus" 39.67 89.53 radius=20 optional
  accept 98096

step "TURN IN [Calm Before the Storm] to Idriana." when quest 4510 is active
  label: spf15_idriana
  goto "Darnassus" 39.39 42.41 radius=20 optional
  turnin 4510
  note: Cross to the bank at the Temple Gardens and give Idriana the voucher.

step "ACCEPT [Un'Goro Soil] from Arch Druid Fandral Staghelm." when zone is "Darnassus" and level >= 47 and quest 3764 is not active and quest 3764 is not completed
  label: a31b_soil_accept
  goto "Darnassus" 34.81 9.26 radius=20 optional
  accept 3764

step "TURN IN [Un'Goro Soil] to Jenal." when zone is "Darnassus" and item 11018 >= 20 and quest 3764 is active
  label: a31b_soil_turn
  goto "Darnassus" 31.5 8.26 radius=20 optional
  turnin 3764

step "ACCEPT [Morrowgrain Research] from Arch Druid Fandral Staghelm." when zone is "Darnassus" and quest 3764 is completed and quest 3781 is not active and quest 3781 is not completed
  label: a31b_pouch_voucher
  goto "Darnassus" 34.81 9.26 radius=20 optional
  accept 3781

step "TURN IN [Morrowgrain Research] to Mathrengyl Bearwalker." when zone is "Darnassus" and quest 3781 is active
  label: a31b_voucher_turn
  goto "Darnassus" 35.37 8.4 radius=20 optional
  turnin 3781

step "ACCEPT [Morrowgrain Research] from Mathrengyl Bearwalker." when zone is "Darnassus" and quest 3781 is completed and quest 3785 is not active and quest 3785 is not completed
  label: a31b_pouch
  optional
  goto "Darnassus" 35.37 8.4 radius=20 optional
  accept 3785
  note: Optional. Keep the pouch in your bags. Use it with two spare soil and one Packet of Tharlendris Seeds, then open the casing. It can yield ordinary herbs instead of Morrowgrain. Continue the route while it cools down.

step "TURN IN [Morrowgrain Research] to Mathrengyl Bearwalker." when zone is "Darnassus" and item 11040 >= 10 and quest 3785 is active
  label: a31b_pouch_turn
  optional
  goto "Darnassus" 35.37 8.4 radius=20 optional
  turnin 3785

step "TURN IN [Answered Questions] to Thyn'tel Bladeweaver." when zone is "Darnassus" and quest 1044 is active
  label: spf16_t1044
  goto "Darnassus" 61.78 39.15 radius=20 optional
  turnin 1044

step "Use the portal back to Rut'theran Village." when zone is "Darnassus"
  label: calm_portal
  goto "Darnassus" 30 41 radius=20
  enter "Teldrassil"

step "Return to Vesprystus for the Gadgetzan flight." when zone is "Darnassus" or zone is "Teldrassil"
  label: calm_back_fp
  goto "Teldrassil" 58.4 94 radius=20

step "FLY to Gadgetzan."
  label: calm_back
  requires: calm_back_fp
  fly "Gadgetzan" when zone is not "Tanaris"
  enter "Tanaris"

step "Meet Bera Stonehammer for the trip to Astranaar."
  label: chapter32
  goto "Tanaris" 51.01 29.34 radius=20
  note: Chapter 32 starts here. Keep Laris's jars. Save Linken's sword and Krakle's introduction for Winterspring.
]])
