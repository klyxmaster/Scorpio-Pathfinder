ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 580 "Whiskey Slim's Lost Grog"
  quest 95770 "Locating the Lost City"
  quest 2864 "Tran'rek"
  quest 594 "Message in a Bottle"
  zone 1435 "Swamp of Sorrows"
  zone 1418 "Badlands"
  zone 1434 "Stranglethorn Vale"
  quest 196 "Raptor Mastery"
  quest 197 "Raptor Mastery"
  quest 209 "Skullsplitter Tusks"
  quest 338 "The Green Hills of Stranglethorn"
  quest 339 "Chapter I"
  quest 340 "Chapter II"
  quest 341 "Chapter III"
  quest 342 "Chapter IV"
  quest 571 "Mok'thardin's Enchantment"
  quest 573 "Mok'thardin's Enchantment"
  quest 576 "Keep An Eye Out"
  quest 577 "Some Assembly Required"
  quest 584 "Bloodscalp Clan Heads"
  quest 585 "Speaking with Nezzliok"
  quest 586 "Speaking with Gan'zulah"
  quest 587 "Up to Snuff"
  quest 588 "The Fate of Yenniku"
  quest 589 "The Singing Crystals"
  quest 595 "The Bloodsail Buccaneers"
  quest 597 "The Bloodsail Buccaneers"
  quest 598 "Split Bone Necklace"
  quest 599 "The Bloodsail Buccaneers"
  quest 600 "Venture Company Mining"
  quest 604 "The Bloodsail Buccaneers"
  quest 606 "Scaring Shaky"
  quest 607 "Return to MacKinley"
  quest 608 "The Bloodsail Buccaneers"
  quest 609 "Voodoo Dues"
  quest 617 "Akiris by the Bundle"
  quest 621 "Zanzil's Secret"
  quest 624 "Cortello's Riddle"
  quest 625 "Cortello's Riddle"
  quest 669 "Sunken Treasure"
  quest 1240 "The Troll Witchdoctor"
  quest 1261 "Marg Speaks"
  quest 2872 "Stoley's Debt"
  quest 2932 "Grim Message"
  quest 95295 "I Know a Guy"
  quest 95322 "Get the Goods"
  quest 95325 "We've Been Robbed!"
  quest 95326 "The Big Payback"
  quest 95327 "All's Well That Ends Well"
  item 213127 "Partial Mystical Notes"
  item 217161 "Torn Mystical Scroll"
  item 4056 "Cortello's Riddle"
  quest 95384 "Partial Mystical Notes"
  quest 95385 "Torn Mystical Scroll"

guide h-17-stranglethorn
title: Chapter 17: Stranglethorn Vale, Visit 2 (40-44)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 40-44
version: 18
next: h-17a-shendralas
next-classic: h-18-tanaris
next-forever: h-17a-shendralas

step "FLY Kargath to Booty Bay using known flight paths; collect all Booty Bay quests before the northern circuit."
  label: book0001
  goto "Badlands" 3.9 47.4 radius=20 optional
  fly "Booty Bay"

step "ACCEPT [Tran'rek] from Krazek." when quest 2864 is not completed and quest 2864 is not active
  label: spf17_2864_accept
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  accept 2864
  > Top floor inside the building.

step "TURN IN [I Know a Guy] to Caravaneer Ruzzgot." when game is forever and quest 95295 is active
  label: spf17_95295_turnin
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  turnin 95295
  note: Carried from Riverglades (Chapter 16a).

step "ACCEPT [Get the Goods] from Caravaneer Ruzzgot." when game is forever and quest 95295 is completed and quest 95322 is not completed and quest 95322 is not active
  label: spf17_95322_accept
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  accept 95322
  note: Follow-up of [I Know a Guy]. The trunk is on the hill north of town; the guide takes you there with the Bloodsail Correspondence.

step "TURN IN [Sunken Treasure] to Fleet Master Seahorn. [IF CARRIED]" when quest 669 is active
  label: book0049
  goto "Stranglethorn Vale" 27.2 77 radius=20 optional
  turnin 669

step "ACCEPT [Some Assembly Required] from Drizzlik." when quest 577 is not completed and quest 577 is not active and quest 575 is completed
  label: book0050
  goto "Stranglethorn Vale" 28.3 77.6 radius=20 optional
  accept 577

step "ACCEPT [The Bloodsail Buccaneers] from First Mate Crazz." when quest 595 is not completed and quest 595 is not active
  label: book0051
  goto "Stranglethorn Vale" 28.1 76.2 radius=20 optional
  accept 595

step "ACCEPT [Scaring Shaky] from \"Sea Wolf\" MacKinley." when quest 606 is not completed and quest 606 is not active
  label: book0052
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  accept 606

step "ACCEPT [Akiris by the Bundle] from Privateer Bloads." when quest 617 is not completed and quest 617 is not active
  label: book0053
  goto "Stranglethorn Vale" 26.8 76.4 radius=20 optional
  accept 617

step "ACCEPT [Whiskey Slim's Lost Grog] from Whiskey Slim inside the inn." when level >= 40 and quest 580 is not active and quest 580 is not completed
  label: cp64_grog_accept
  goto "Stranglethorn Vale" 27.14 77.45 radius=20 optional
  optional
  accept 580
  note: Carry to the Hinterlands coast in Chapter 20; return during Chapter 24.

step "ACCEPT [Zanzil's Secret] from Crank Fizzlebub." when quest 621 is not completed and quest 621 is not active
  label: book0054
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  accept 621

step "ACCEPT [Venture Company Mining] from Crank Fizzlebub." when quest 600 is not completed and quest 600 is not active and quest 605 is completed
  label: book0056
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  accept 600

step "ACCEPT [Skullsplitter Tusks] from Kebok." when quest 209 is not completed and quest 209 is not active and quest 189 is completed
  label: book0055
  goto "Stranglethorn Vale" 27 77.1 radius=20 optional
  accept 209

step "TURN IN [The Bloodsail Buccaneers] at Bloodsail Correspondence." when quest 595 is active
  label: book0057
  goto "Stranglethorn Vale" 27.3 69.5 radius=20 optional
  turnin 595

step "ACCEPT [The Bloodsail Buccaneers] from Bloodsail Correspondence." when quest 597 is not completed and quest 597 is not active and quest 595 is completed
  label: book0060
  goto "Stranglethorn Vale" 27.3 69.5 radius=20 optional
  accept 597

step "EXAMINE the Bloodsail Trunk on the hill for [Get the Goods]." when (quest 95322 is active and quest 95322 is not complete) and game is forever
  label: spf17_95322_obj
  goto "Stranglethorn Vale" 29.9 71.1 radius=15
  complete 95322 objective=1
  note: The trunk is at 29.9, 71.1. Two pirates (about level 36) may attack when you open it.

step "TURN IN [Get the Goods] to Caravaneer Ruzzgot." when ((quest 95322 is active) and game is forever) and quest 95322 is complete
  label: spf17_95322_turnin
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  turnin 95322

step "ACCEPT [We've Been Robbed!] from Caravaneer Ruzzgot." when (quest 95322 is completed and quest 95325 is not completed and quest 95325 is not active) and game is forever
  label: spf17_95325_accept
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  accept 95325
  note: The Venture Co. Ledger is at Lake Nezferiti (42.7 18.5). The guide picks it up on the way from Grom'gol to Nesingwary.

step "TURN IN [The Bloodsail Buccaneers] to First Mate Crazz." when quest 597 is active
  label: book0069
  goto "Stranglethorn Vale" 28.1 76.2 radius=20 optional
  turnin 597

step "ACCEPT [The Bloodsail Buccaneers] from First Mate Crazz." when quest 599 is not completed and quest 599 is not active and quest 597 is completed
  label: book0070
  goto "Stranglethorn Vale" 28.1 76.2 radius=20 optional
  accept 599

step "TURN IN [The Bloodsail Buccaneers] to Fleet Master Seahorn." when quest 599 is active
  label: book0071
  goto "Stranglethorn Vale" 27.2 77 radius=20 optional
  turnin 599

step "ACCEPT [The Bloodsail Buccaneers] from Fleet Master Seahorn. [CAREFUL  -  level 43]" when quest 604 is not completed and quest 604 is not active and quest 599 is completed
  label: book0072
  goto "Stranglethorn Vale" 27.2 77 radius=20 optional
  accept 604

step "ACCEPT [Up to Snuff] from Deeg." when quest 587 is not completed and quest 587 is not active and quest 595 is completed
  label: book0058
  goto "Stranglethorn Vale" 26.9 77.3 radius=20 optional
  accept 587

step "ACCEPT [Keep An Eye Out] from Dizzy One-Eye." when quest 576 is not completed and quest 576 is not active and quest 595 is completed
  label: book0059
  goto "Stranglethorn Vale" 28.6 75.9 radius=20 optional
  accept 576

step "KILL Elder Mistvale Gorillas for 5 Mistvale Giblets and Aged Gorilla Sinew for Mok'thardin if carried." when (quest 606 is active and quest 606 is not complete) or (quest 571 is active and quest 571 is not complete)
  label: book0062
  goto "Stranglethorn Vale" 32.9 64.9 radius=20 optional
  complete 606 when quest 606 is active
  complete 571 when quest 571 is active

step "TURN IN [Scaring Shaky] to \"Shaky\" Phillipe." when (quest 606 is active) and quest 606 is complete
  label: book0073
  goto "Stranglethorn Vale" 26.9 73.6 radius=20 optional
  turnin 606

step "ACCEPT [Return to MacKinley] from \"Shaky\" Phillipe." when quest 607 is not completed and quest 607 is not active and quest 606 is completed
  label: book0074
  goto "Stranglethorn Vale" 26.9 73.6 radius=20 optional
  accept 607

step "TURN IN [Return to MacKinley] to \"Sea Wolf\" MacKinley." when quest 607 is active
  label: book0075
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  turnin 607

step "ACCEPT [Voodoo Dues] from \"Sea Wolf\" MacKinley." when quest 609 is not completed and quest 609 is not active and quest 607 is completed
  label: book0076
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  accept 609

step "FLY Booty Bay to Grom'gol after collecting Mistvale giblets and the gorilla sinew."
  label: book0048
  goto "Stranglethorn Vale" 26.8 77 radius=20 optional
  fly "Grom'gol"

step "TURN IN [Mok'thardin's Enchantment] to Far Seer Mok'thardin. [IF CARRIED]" when (quest 571 is active) and quest 571 is complete
  label: book0002
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  turnin 571

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when quest 573 is not completed and quest 573 is not active and quest 571 is completed
  label: book0003
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 573

step "ACCEPT [Bloodscalp Clan Heads] from Nimboya." when quest 584 is not completed and quest 584 is not active and quest 582 is completed
  label: book0004
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  accept 584

step "ACCEPT [Grim Message] from Nimboya." when quest 2932 is not completed and quest 2932 is not active
  label: book0005
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  accept 2932

step "TURN IN [The Troll Witchdoctor] to Kin'weelay." when quest 1240 is active
  label: book0015
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  turnin 1240
  note: SKIP [The Offense of Grom'gol] while solo. It requires a group at the ogre mound.

step "ACCEPT [Locating the Lost City] from Kin'weelay if offered." when game is forever and quest 95748 is completed and quest 95770 is not active and quest 95770 is not completed
  label: cp61_95770_accept
  optional
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  accept 95770

step "Find the Drowned City entrance underwater at the Vile Reef." when game is forever and quest 95770 is active and quest 95770 is not complete
  label: cp61_95770_complete
  goto "Stranglethorn Vale" 21.8 27.6 radius=20 optional
  complete 95770
  note: Swim west from Grom'gol; dive to the cavern entrance, then surface. Do not enter the dungeon. Avoid elite murlocs; skip the step if the approach is unsafe.
  optional

step "TURN IN [Locating the Lost City] to Kin'weelay." when game is forever and quest 95770 is active and quest 95770 is complete
  label: cp61_95770_turn
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  turnin 95770

step "SKIP [The Drowned City]: Dungeon." when game is forever and quest 95770 is completed
  label: cp61_95775_skip
  note: Continue the normal solo quest circuit.
  complete-with: next

step "ACCEPT [Split Bone Necklace] from Kin'weelay." when quest 598 is not completed and quest 598 is not active and quest 596 is completed
  label: book0017
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  accept 598

step "ACCEPT [Marg Speaks] from Bubbling Cauldron. [carry to Nazeer, Brackenwall  -  Chapter 18]" when quest 1261 is not completed and quest 1261 is not active and quest 1240 is completed
  label: book0016
  goto "Stranglethorn Vale" 32.2 27.6 radius=20 optional
  accept 1261

step "TURN IN [We've Been Robbed!] at the Venture Co. Ledger in the Venture camp at Lake Nezferiti." when (quest 95325 is active) and game is forever
  label: spf17_95325_turnin
  goto "Stranglethorn Vale" 42.7 18.5 radius=15 optional
  turnin 95325
  note: This short detour between Grom'gol and Nesingwary is the cheapest point in the chapter to reach the camp.

step "ACCEPT [The Big Payback] from the Venture Co. Ledger." when (quest 95325 is completed and quest 95326 is not completed and quest 95326 is not active) and game is forever
  label: spf17_95326_accept
  goto "Stranglethorn Vale" 42.7 18.5 radius=15 optional
  accept 95326

step "KILL the Venture Co. Agent for Ruzzgot's Shipment for [The Big Payback]." when (quest 95326 is active and quest 95326 is not complete) and game is forever
  label: spf17_95326_obj
  sticky
  goto "Stranglethorn Vale" 42.7 18.5 radius=25 optional
  complete 95326 objective=1
  note: The Venture Co. Agent is usually in the house by the ledger and respawns slowly. This step stays on screen: if he is not up, go on to Nesingwary and kill him when you pass the camp again (the crocolisks at 39.3 29.9 are about 500 yd south of it).

step "ACCEPT [Raptor Mastery] from Hemet Nesingwary." when quest 196 is not completed and quest 196 is not active and quest 195 is completed
  label: book0018
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  accept 196

step "ACCEPT [The Green Hills of Stranglethorn] from Barnil Stonepot." when quest 338 is not completed and quest 338 is not active and quest 583 is completed
  label: book0019
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 338

step "Complete Bloodscalp Clan Heads" when (quest 584 is active)
  label: grouped_book0009
  goto "Stranglethorn Vale" 23.4 8.1 radius=20 optional when quest 584 is active
  complete 584 objective=1 when quest 584 is active
  complete 584 objective=2 when quest 584 is active
  note: KILL Gan'zulah until you have 1 Gan'zulah's Head; KILL Nezzliok the Dire until you have 1 Nezzliok's Head.
  goto "Stranglethorn Vale" 23.5 9.5 radius=20 optional when quest 584 is active

step "TURN IN [Bloodscalp Clan Heads] at Bubbling Cauldron." when (quest 584 is active) and quest 584 is complete
  label: book0012
  goto "Stranglethorn Vale" 32.2 27.6 radius=20 optional
  turnin 584

step "ACCEPT [Speaking with Nezzliok] from Bubbling Cauldron." when quest 585 is not completed and quest 585 is not active and quest 584 is completed
  label: book0013
  goto "Stranglethorn Vale" 32.2 27.6 radius=20 optional
  accept 585

step "ACCEPT [Speaking with Gan'zulah] from Bubbling Cauldron." when quest 586 is not completed and quest 586 is not active and quest 584 is completed
  label: book0014
  goto "Stranglethorn Vale" 32.2 27.6 radius=20 optional
  accept 586

step "SAVE all Green Hills pages during every Stranglethorn objective; collect missing pages by trade when convenient."
  label: book0029
  complete-with: next

step "KILL Snapjaw Crocolisk around (39.3, 29.9) until you have 5 Snapjaw Crocolisk Skin for [Some Assembly Required]." when quest 577 is active
  label: book0066
  goto "Stranglethorn Vale" 39.3 29.9 radius=20 optional
  complete 577

step "LOOT 1 Balia'mah Trophy from Balia'mah Trophy Skulls around (46.1, 32.3) for [Speaking with Nezzliok]." when quest 585 is active
  label: book0020
  goto "Stranglethorn Vale" 46.1 32.3 radius=20 optional
  complete 585 objective=1

step "LOOT 1 Ziata'jai Trophy from Ziata'jai Trophy Skulls around (42.2, 36.1) for [Speaking with Nezzliok]." when quest 585 is active
  label: book0021
  goto "Stranglethorn Vale" 42.2 36.1 radius=20 optional
  complete 585 objective=2

step "LOOT 1 Zul'Mamwe Trophy from Zul'Mamwe Trophy Skulls around (47.6, 39.5) for [Speaking with Nezzliok]." when quest 585 is active
  label: book0022
  goto "Stranglethorn Vale" 47.6 39.5 radius=20 optional
  complete 585 objective=3

step "Speaking with Gan'zulah and nearby quests" when (quest 586 is active) or (quest 598 is active) or (quest 209 is active) or (quest 600 is active)
  label: grouped_book0023
  goto "Stranglethorn Vale" 45.5 42 radius=20 optional when quest 586 is active
  complete 586 objective=1 when quest 586 is active
  complete 586 objective=2 when quest 586 is active
  complete 586 objective=3 when quest 586 is active
  complete 586 objective=4 when quest 586 is active
  note: KILL 8 Skullsplitter Hunter; KILL Ana'thek the Cruel until you have 1 Broken Armor of Ana'thek; KILL 6 Skullsplitter Headhunter; KILL 4 Skullsplitter Berserker.
  goto "Stranglethorn Vale" 44.3 45 radius=20 optional when quest 586 is active
  goto "Stranglethorn Vale" 46.9 43.7 radius=20 optional when quest 586 is active
  goto "Stranglethorn Vale" 46.8 44.2 radius=20 optional when quest 586 is active
  goto "Stranglethorn Vale" 46.8 44.2 radius=20 optional when quest 598 is active
  complete 598 when quest 598 is active
  > KILL Skullsplitter Berserker / Skullsplitter Scout / Skullsplitter Beastmaster until you have 25 Split Bone Necklace
  goto "Stranglethorn Vale" 45.5 42 radius=20 optional when quest 209 is active
  complete 209 when quest 209 is active
  > KILL Skullsplitter Hunter / Skullsplitter Witch Doctor / Skullsplitter Scout until you have 18 Skullsplitter Tusk
  goto "Stranglethorn Vale" 41 43 radius=20 optional when quest 600 is active
  complete 600 when quest 600 is active
  > KILL Venture Co. miners for 10 Singing Blue Crystals near Crystalvein Mine

step "KILL 10 Jungle Stalkers if Raptor Mastery is still active." when quest 196 is active and quest 196 is not complete
  label: book0028
  goto "Stranglethorn Vale" 28.7 45.1 radius=20 optional
  complete 196

step "TURN IN [Raptor Mastery] to Hemet Nesingwary." when (quest 196 is active) and quest 196 is complete
  label: book0030
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 196

step "SKIP [Raptor Mastery] on the solo route. Elite Tethis." when quest 196 is completed and quest 197 is not completed and quest 197 is not active
  label: raptor197
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "Tethis is an elite; defer the final raptor stage unless safely soloable." when quest 197 is active
  label: raptor197note
  complete-with: next
  optional

step "ACCEPT [Chapter I] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 339 is not completed and quest 339 is not active and item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1
  label: book0031
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 339
  optional

step "TURN IN [Chapter I] to Barnil Stonepot. [IF YOU HAVE PAGES 1, 4, 6, 8]" when quest 339 is active and quest 339 is complete
  label: book0032
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 339
  optional

step "ACCEPT [Chapter II] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 340 is not completed and quest 340 is not active and item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1
  label: book0033
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 340
  optional

step "TURN IN [Chapter II] to Barnil Stonepot. [IF YOU HAVE PAGES 10, 11, 14, 16]" when quest 340 is active and quest 340 is complete
  label: book0034
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 340
  optional

step "ACCEPT [Chapter III] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 341 is not completed and quest 341 is not active and item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1
  label: book0035
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 341
  optional

step "TURN IN [Chapter III] to Barnil Stonepot. [IF YOU HAVE PAGES 18, 20, 21, 24]" when quest 341 is active and quest 341 is complete
  label: book0036
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 341
  optional

step "ACCEPT [Chapter IV] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 342 is not completed and quest 342 is not active and item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1
  label: book0037
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 342
  optional

step "TURN IN [Chapter IV] to Barnil Stonepot. [IF YOU HAVE PAGES 25, 26, 27]" when quest 342 is active and quest 342 is complete
  label: book0038
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 342
  optional

step "TURN IN [The Green Hills of Stranglethorn] to Barnil Stonepot." when quest 338 is active and quest 338 is complete
  label: spf17_338_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 338
  note: Ready once all four chapters are handed in. Otherwise keep collecting pages; Barnil takes them any time you pass Nesingwary's camp.

step "Save the missing pages for Barnil next time." when quest 338 is active and quest 338 is not complete
  label: book0039
  optional

step "TURN IN [Speaking with Nezzliok] at Bubbling Cauldron." when (quest 585 is active) and quest 585 is complete
  label: book0040
  goto "Stranglethorn Vale" 32.2 27.6 radius=20 optional
  turnin 585

step "TURN IN [Speaking with Gan'zulah] at Bubbling Cauldron." when (quest 586 is active) and quest 586 is complete
  label: book0041
  goto "Stranglethorn Vale" 32.2 27.6 radius=20 optional
  turnin 586

step "TURN IN [Split Bone Necklace] to Kin'weelay." when (quest 598 is active) and quest 598 is complete
  label: book0042
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  turnin 598

step "CARRY [Grim Message] to the Hinterlands, Chapter 20; do not turn in before completing the Witherbark village objective." when quest 2932 is active
  label: book0043
  complete-with: next

step "ACCEPT [The Fate of Yenniku] from Bubbling Cauldron." when quest 588 is not completed and quest 588 is not active and quest 585 is completed
  label: book0006
  goto "Stranglethorn Vale" 32.2 27.6 radius=20 optional
  accept 588

step "TURN IN [The Fate of Yenniku] to Kin'weelay." when quest 588 is active
  label: book0044
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  turnin 588

step "ACCEPT [The Singing Crystals] from Kin'weelay." when quest 589 is not completed and quest 589 is not active and quest 588 is completed
  label: book0045
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  accept 589

step "Hunt Skullsplitter Mystics for both Forever quest-starting items." when game is forever and level >= 35 and ((quest 95384 is not active and quest 95384 is not completed and item 213127 < 1) or (quest 95385 is not active and quest 95385 is not completed and item 217161 < 1))
  label: find95384
  goto "Stranglethorn Vale" 45.92 38.00 radius=20 optional
  collect 213127 count=1 when quest 95384 is not active and quest 95384 is not completed
  > Collect Partial Mystical Notes.
  collect 217161 count=1 when quest 95385 is not active and quest 95385 is not completed
  > Collect Torn Mystical Scroll.
  note: Also search 45.00, 38.06 and 47.55, 39.33. Loot tusks and fetishes as you go.

step "USE the item in your bags to ACCEPT [Partial Mystical Notes]." when (game is forever and level >= 35 and quest 95384 is not active and quest 95384 is not completed) and item 213127 >= 1
  label: start95384
  use 213127
  accept 95384

step "USE the item in your bags to ACCEPT [Torn Mystical Scroll]." when (game is forever and level >= 35 and quest 95385 is not active and quest 95385 is not completed) and item 217161 >= 1
  label: start95385
  use 217161
  accept 95385

step "KILL Ironjaw Basilisk around (43.1, 47.8) until you have 3 Pulsing Blue Shard for [The Singing Crystals]." when quest 589 is active
  label: book0046
  goto "Stranglethorn Vale" 43.1 47.8 radius=20 optional
  complete 589
  > KILL Ironjaw Basilisk until you have 3 Pulsing Blue Shard

step "TURN IN [The Singing Crystals] to Kin'weelay." when (quest 589 is active) and quest 589 is complete
  label: book0047
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  turnin 589

step "Voodoo Dues and nearby quests" when (quest 609 is active) or (quest 621 is active)
  label: grouped_book0077
  goto "Stranglethorn Vale" 35.3 51.3 radius=20 optional when quest 609 is active
  complete 609 objective=1 when quest 609 is active
  complete 609 objective=2 when quest 609 is active
  complete 609 objective=3 when quest 609 is active
  note: KILL Maury \"Club Foot\" Wilkins until you have 1 Maury's Clubbed Foot; KILL Jon-Jon the Crow until you have 1 Jon-Jon's Golden Spyglass; KILL Chucky \"Ten Thumbs\" until you have 1 Chucky's Huge Ring.
  goto "Stranglethorn Vale" 34.9 51.8 radius=20 optional when quest 609 is active
  goto "Stranglethorn Vale" 38.1 55.9 radius=20 optional when quest 621 is active
  complete 621 when quest 621 is active
  > KILL Zanzil Zombie / Zanzil Hunter / Zanzil Witch Doctor until you have 12 Zanzil's Mixture
  goto "Stranglethorn Vale" 40 58.2 radius=20 optional when quest 609 is active

step "Mok'thardin's Enchantment and nearby quests" when (quest 573 is active) or (quest 617 is active)
  label: grouped_book0007
  goto "Stranglethorn Vale" 26.2 62 radius=20 optional when quest 573 is active
  complete 573 objective=1 when quest 573 is active
  complete 573 objective=2 when quest 573 is active
  note: KILL 10 Naga Explorer; LOOT 1 Holy Spring Water from The Holy Spring.
  goto "Stranglethorn Vale" 29 61.9 radius=20 optional when quest 573 is active
  goto "Stranglethorn Vale" 26.2 62 radius=20 optional when quest 617 is active
  complete 617 when quest 617 is active
  > KILL Naga Explorer until you have 10 Akiris Reed

step "TURN IN [Mok'thardin's Enchantment] to Far Seer Mok'thardin." when (quest 573 is active) and quest 573 is complete
  label: book0011
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  turnin 573

step "FLY from Grom'gol to Booty Bay for all southern turn-ins."
  label: mokflight
  goto "Stranglethorn Vale" 32.5 29.3 radius=20 optional
  fly "Booty Bay"

step "TURN IN [The Big Payback] to Caravaneer Ruzzgot." when ((quest 95326 is active) and game is forever) and quest 95326 is complete
  label: spf17_95326_turnin
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  turnin 95326
  > SKIP [All's Well That Ends Well]: it goes back to Friz in the Riverglades, which this route does not revisit. Take it only if you plan to go back.

step "TURN IN [Partial Mystical Notes] to Dudd Fizzlescroll on the lower level." when game is forever and quest 95384 is active
  label: give95384
  goto "Stranglethorn Vale" 28.20 76.20 radius=20 optional
  turnin 95384

step "TURN IN [Torn Mystical Scroll] to Dudd Fizzlescroll on the lower level." when game is forever and quest 95385 is active
  label: give95385
  goto "Stranglethorn Vale" 28.20 76.20 radius=20 optional
  turnin 95385

step "TURN IN [Voodoo Dues] to \"Sea Wolf\" MacKinley." when (quest 609 is active) and quest 609 is complete
  label: book0080
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  turnin 609

step "TURN IN [Akiris by the Bundle] to Privateer Bloads." when (quest 617 is active) and quest 617 is complete
  label: book0081
  goto "Stranglethorn Vale" 26.8 76.4 radius=20 optional
  turnin 617

step "TURN IN [Zanzil's Secret] to Crank Fizzlebub." when (quest 621 is active) and quest 621 is complete
  label: book0082
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  turnin 621

step "TURN IN [Venture Company Mining] to Crank Fizzlebub." when (quest 600 is active) and quest 600 is complete
  label: book0083
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  turnin 600

step "TURN IN [Skullsplitter Tusks] to Kebok." when (quest 209 is active) and quest 209 is complete
  label: book0084
  goto "Stranglethorn Vale" 27 77.1 radius=20 optional
  turnin 209

step "TURN IN [Some Assembly Required] to Drizzlik." when (quest 577 is active) and quest 577 is complete
  label: book0085
  goto "Stranglethorn Vale" 28.3 77.6 radius=20 optional
  turnin 577

step "ACCEPT [Message in a Bottle] from a Half-Buried Bottle on the beach." when level >= 45 and quest 594 is not completed and quest 594 is not active
  label: spf17_594_accept
  note: Tiny green bottles sit along the beach north-east of Booty Bay. Click one to start the quest. Its follow-up (King Mukla) is elite, so skip it.
  goto "Stranglethorn Vale" 35.07 72.90 radius=20 optional
  accept 594
  > Tiny green bottles.
  > Next to the water along the beach.

step "TURN IN [Message in a Bottle] to Princess Poobah." when quest 594 is active
  label: spf17_594_turnin
  goto "Stranglethorn Vale" 38.53 80.58 radius=20 optional
  turnin 594
  > Wait if she's missing.
  > Careful, stealthed enemies.

step "Wild Shore: Bloodsail Buccaneers, Up to Snuff and Keep An Eye Out" when (quest 604 is active and quest 604 is not complete) or (quest 587 is active and quest 587 is not complete) or (quest 576 is active and quest 576 is not complete)
  label: grouped_book0086
  goto "Stranglethorn Vale" 32.98 77.25 radius=20 optional
  goto "Stranglethorn Vale" 29.2 82.9 radius=20 optional
  complete 604 objective=1 when quest 604 is active
  > Kill 10 Bloodsail Swashbucklers.
  complete 587 when quest 587 is active
  > Collect 15 Snuff.
  complete 576 when quest 576 is active
  > Collect Dizzy's Eye.
  goto "Stranglethorn Vale" 29.51 80.84 radius=20 optional when quest 604 is active
  complete 604 objective=2 when quest 604 is active
  > Collect the Bloodsail Charts.
  goto "Stranglethorn Vale" 27.70 83.00 radius=20 optional when quest 604 is active
  complete 604 objective=3 when quest 604 is active
  > Collect the Bloodsail Orders.
  note: Stay ashore. Search tents and the rowboat; the papers are not on the ships. Enemies here are level 41-43; pull carefully.

step "TURN IN [The Bloodsail Buccaneers] to Fleet Master Seahorn." when (quest 604 is active) and quest 604 is complete
  label: book0089
  goto "Stranglethorn Vale" 27.2 77 radius=20 optional
  turnin 604

step "TURN IN [Up to Snuff] to Deeg." when (quest 587 is active) and quest 587 is complete
  label: book0095
  goto "Stranglethorn Vale" 26.9 77.3 radius=20 optional
  turnin 587

step "TURN IN [Keep An Eye Out] to Dizzy One-Eye." when (quest 576 is active) and quest 576 is complete
  label: book0096
  goto "Stranglethorn Vale" 28.6 75.9 radius=20 optional
  turnin 576

step "SKIP [The Bloodsail Buccaneers] on the solo route. Dangerous captain fights inside crowded ships." when (quest 608 is not completed and quest 608 is not active) and quest 604 is completed
  label: book0090
  goto "Stranglethorn Vale" 27.2 77 radius=20 optional
  note: Accept manually only if you choose this detour.

step "Complete The Bloodsail Buccaneers" when (quest 608 is active)
  label: grouped_book0091
  goto "Stranglethorn Vale" 32.9 88.2 radius=20 optional when quest 608 is active
  complete 608 objective=1 when quest 608 is active
  complete 608 objective=2 when quest 608 is active
  complete 608 objective=3 when quest 608 is active
  note: KILL 1 Captain Stillwater; KILL 1 Captain Keelhaul; KILL 1 Fleet Master Firallon.
  goto "Stranglethorn Vale" 29.3 88.3 radius=20 optional when quest 608 is active
  goto "Stranglethorn Vale" 30.6 90.6 radius=20 optional when quest 608 is active

step "Find Cortello's Riddle on the floor aboard a Bloodsail ship." when level >= 35 and quest 624 is not active and quest 624 is not completed and item 4056 < 1
  label: book1206a
  optional
  goto "Stranglethorn Vale" 29.19 88.60 radius=20 optional
  collect 4056 count=1
  note: Check below deck and in the cabin. Try the middle ship at 30.64, 90.17 then the east ship at 33.39, 88.17. If doing the captains, clear each as you search west to east. Avoid them if unsafe. SKIP the elite [Message in a Bottle] rescue on Jaguero Isle.

step "Use Cortello's Riddle to start the chain." when (quest 624 is not completed and quest 624 is not active) and item 4056 >= 1
  label: cortello624
  use 4056
  accept 624

step "TURN IN [The Bloodsail Buccaneers] to Fleet Master Seahorn." when (quest 608 is active) and quest 608 is complete
  label: book0094
  goto "Stranglethorn Vale" 27.2 77 radius=20 optional
  turnin 608

step "ACCEPT [Stoley's Debt] from \"Sea Wolf\" MacKinley. [carry to Stoley, Steamwheedle Port  -  Chapter 18]" when quest 2872 is not completed and quest 2872 is not active
  label: book0097
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  accept 2872

step "FLY Booty Bay to Stonard via known flight paths for Cortello's Riddle, then return to Booty Bay for the Ratchet boat." when quest 624 is active
  label: cortelloFly
  goto "Stranglethorn Vale" 26.8 77 radius=20 optional
  fly "Stonard"

step "TURN IN [Cortello's Riddle] at the Soggy Scroll beneath the bridge." when quest 624 is active
  label: cortelloTurn
  goto "Swamp of Sorrows" 22.87 48.19 radius=20 optional
  turnin 624

step "ACCEPT [Cortello's Riddle] from Soggy Scroll" when quest 624 is completed and quest 625 is not completed and quest 625 is not active
  label: cortello625
  goto "Swamp of Sorrows" 22.87 48.19 radius=20 optional
  accept 625

step "FLY Stonard to Booty Bay; next chapter begins at the boat." when (quest 624 is completed) and zone is "Swamp of Sorrows"
  label: returnbb
  goto "Swamp of Sorrows" 46 54 radius=20 optional
  fly "Booty Bay"
]])
