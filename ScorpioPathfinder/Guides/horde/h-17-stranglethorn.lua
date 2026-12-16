ScorpioPathfinder.LoadBundled([[
format 2
names
  item 4098 "Carefully Folded Note"
  item 4600 "Cherry Grog"
  quest 79242 "No Honor Among Thieves"
  quest 79236 "Cherry for Your Thoughts?"
  quest 79235 "On the Lam"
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

  quest 95748 "The Gurubashi Legends of Old"
  quest 97453 "Weed Whacked"
  quest 188 "Tiger Mastery"
  quest 189 "Bloodscalp Ears"
  quest 192 "Panther Mastery"
  quest 195 "Raptor Mastery"
  quest 213 "Hostile Takeover"
  quest 568 "The Defense of Grom'gol"
  quest 569 "The Defense of Grom'gol"
  quest 570 "Mok'thardin's Enchantment"
  quest 572 "Mok'thardin's Enchantment"
  quest 575 "Supply and Demand"
  quest 581 "Hunt for Yenniku"
  quest 582 "Headhunting"
  quest 583 "Welcome to the Jungle"
  quest 596 "Bloody Bone Necklaces"
  quest 605 "Singing Blue Shards"
  quest 638 "Trollbane"
  quest 1181 "Goblin Sponsorship"
  quest 1182 "Goblin Sponsorship"
  quest 1183 "Goblin Sponsorship"
  item 216616 "Compound Cage Key"
  item 216617 "Kurzen Fighter's Uniform"
  quest 97047 "The Cook in the Cage"
  quest 97048 "Returning to Port"

  quest 95773 "Enemies in the Water"

  quest 1422 "Threat From the Sea"

  quest 1426 "Threat From the Sea"

  quest 1427 "Threat From the Sea"

  quest 1428 "Continued Threat"

  quest 698 "Lack of Surplus"

  quest 699 "Lack of Surplus"

  quest 1373 "Ongeku"

  quest 1430 "Fresh Meat"

guide h-17-stranglethorn
title: Chapter 17: Stranglethorn Vale, Visit 2 (40-44)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 40-44
version: 25
next: h-17a-shendralas
next-classic: h-18-tanaris
next-forever: h-17a-shendralas

step "FLY Kargath to Booty Bay using known flight paths; collect all Booty Bay quests before the northern circuit."
  label: book0001
  goto "Badlands" 3.9 47.4 radius=20 optional
  fly "Booty Bay"

step "Buy one Cherry Grog from Nixxrax Fillamug at the downstairs bar." when game is forever and ((quest 79235 is active) or (quest 79235 is completed and quest 79236 is not active)) and quest 79236 is not completed
  label: cp29_h17_spf13_first_grog
  optional
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  collect 4600 count=1
  note: Keep one bottle in your bags for Tokal upstairs. If you are short on coin, choose Next and keep the errand for a later inn visit.

step "TURN IN [On the Lam] to Tokal upstairs." when game is forever and quest 79235 is active
  label: cp29_h17_spf13_first_tokal
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  turnin 79235
  note: Take the tavern stairs to the same level as Krazek.

step "ACCEPT [Cherry for Your Thoughts?] from Tokal." when game is forever and level >= 30 and quest 79236 is not active and quest 79236 is not completed and quest 79235 is completed
  label: cp29_h17_spf13_first_cherry
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  accept 79236

step "Get one Cherry Grog for Tokal if your bags are empty." when game is forever and quest 79236 is active and quest 79236 is not complete
  label: cp29_h17_spf13_first_refill
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  complete 79236 objective=1
  note: Nixxrax sells it one floor down. If short on coin, choose Next and keep the errand for a later inn visit.

step "TURN IN [Cherry for Your Thoughts?] to Tokal upstairs." when game is forever and quest 79236 is active and quest 79236 is complete
  label: cp29_h17_spf13_first_reward
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  turnin 79236

step "ACCEPT [No Honor Among Thieves] from Tokal." when game is forever and level >= 30 and quest 79242 is not active and quest 79242 is not completed and quest 79236 is completed
  label: cp29_h17_spf13_first_arathi
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  accept 79242
  note: Keep this for the eastern Arathi coast. At the hideout, speak to Illari herself even if you already have her key.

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
  note: SKIP [Stoley's Debt] until the final Booty Bay visit before Tanaris.

step "ACCEPT [Akiris by the Bundle] from Privateer Bloads." when quest 617 is not completed and quest 617 is not active and level >= 38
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
  note: SKIP the next [The Bloodsail Buccaneers] until the southern Wild Shore circuit after the northern return.

step "KILL Elder Mistvale Gorillas for 5 Mistvale Giblets and Aged Gorilla Sinew for Mok'thardin if carried." when (quest 606 is active and quest 606 is not complete) or (quest 571 is active and quest 571 is not complete)
  label: book0062
  goto "Stranglethorn Vale" 32.9 64.9 radius=20 optional
  complete 606 when quest 606 is active
  > KILL Elder Mistvale Gorilla until you have 5 Mistvale Giblets.
  complete 571 when quest 571 is active
  > KILL Elder Mistvale Gorilla until you have 1 Aged Gorilla Sinew.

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

step "ACCEPT [Hostile Takeover] from Kebok." when level >= 31 and quest 213 is not completed and quest 213 is not active
  label: cp77_recover_book0064
  goto "Stranglethorn Vale" 27 77.1 radius=20 optional
  accept 213

step "ACCEPT [Goblin Sponsorship] from Baron Revilgaz." when quest 1182 is not completed and quest 1182 is not active and quest 1181 is completed
  label: cp77_recover_book0068
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  accept 1182

step "FLY Booty Bay to Grom'gol after collecting Mistvale giblets and the gorilla sinew."
  label: book0048
  goto "Stranglethorn Vale" 26.8 77 radius=20 optional
  fly "Grom'gol"

step "ACCEPT [The Defense of Grom'gol] from Commander Aggro'gosh." when level >= 33 and quest 568 is not completed and quest 568 is not active
  label: cp77_recover_book0006
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  accept 568

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when level >= 33 and quest 570 is not completed and quest 570 is not active
  label: cp77_recover_book0007
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 570

step "ACCEPT [Weed Whacked] from Gemmil." when level >= 33 and game is forever and quest 97453 is not completed and quest 97453 is not active
  label: cp77_recover_forever97453accept
  goto "Stranglethorn Vale" 32.8 28.4 radius=20 optional
  accept 97453

step "KILL 6 Carnivorous Weeds just east of Grom'gol for [Weed Whacked]." when game is forever and quest 97453 is active and quest 97453 is not complete
  label: cp77_recover_forever97453complete
  goto "Stranglethorn Vale" 33.6 27.6 radius=20 optional
  complete 97453

step "TURN IN [Weed Whacked] to Nerrist." when game is forever and quest 97453 is active and quest 97453 is complete
  label: cp77_recover_forever97453turnin
  goto "Stranglethorn Vale" 32.7 29.2 radius=20 optional
  turnin 97453

step "ACCEPT [Headhunting] from Nimboya." when level >= 32 and quest 582 is not completed and quest 582 is not active and quest 581 is completed
  label: cp77_recover_book0015
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  accept 582

step "ACCEPT [Trollbane] from Nimboya. [carry to Zengu, Hammerfall  -  Chapter 15]" when level >= 32 and quest 638 is not completed and quest 638 is not active
  label: cp77_recover_book0008
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  accept 638

step "Swim to the northern outer reef and LOOT 10 Brinescale Tridents from Brinescale Skirmishers." when game is forever and level >= 34 and quest 95773 is active and quest 95773 is not complete
  label: cp77_recover_forever95773complete
  goto "Stranglethorn Vale" 23.4 20.2 radius=25 optional
  goto "Stranglethorn Vale" 22.0 21.6 radius=25 optional
  complete 95773 objective=1
  > LOOT 10 Brinescale Tridents from Brinescale Skirmishers.
  note: Stay northwest of the reef; avoid elite Saltscale murlocs and surface regularly.

step "TURN IN [Enemies in the Water] to Commander Aggro'gosh." when game is forever and quest 95773 is active and quest 95773 is complete
  label: cp77_recover_forever95773turnin
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  turnin 95773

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

step "TURN IN [The Troll Witchdoctor] to Kin'weelay." when quest 1240 is active
  label: book0015
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  turnin 1240
  note: SKIP [The Offense of Grom'gol] while solo. It requires a group at the ogre mound.

step "ACCEPT [Locating the Lost City] from Kin'weelay." when game is forever and quest 95748 is completed and quest 95770 is not active and quest 95770 is not completed
  label: cp61_95770_accept
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  accept 95770

step "Find the Drowned City entrance underwater at the Vile Reef." when game is forever and quest 95770 is active and quest 95770 is not complete
  label: cp61_95770_complete
  goto "Stranglethorn Vale" 21.8 27.6 radius=20 optional
  complete 95770
  note: Swim west from Grom'gol; dive to the cavern entrance, then surface. Do not enter the dungeon. Approach from open water west of the reef and avoid the elite murlocs.

step "TURN IN [Locating the Lost City] to Kin'weelay." when game is forever and quest 95770 is active and quest 95770 is complete
  label: cp61_95770_turn
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  turnin 95770
  note: SKIP [The Drowned City]: dungeon follow-up.

step "ACCEPT [Split Bone Necklace] from Kin'weelay." when quest 598 is not completed and quest 598 is not active and quest 596 is completed
  label: book0017
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  accept 598

step "ACCEPT [Marg Speaks] from Bubbling Cauldron. [carry to Nazeer, Brackenwall  -  Chapter 18]" when quest 1261 is not completed and quest 1261 is not active and quest 1240 is completed
  label: book0016
  optional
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

step "The Defense of Grom'gol and nearby quests" when (quest 568 is active and quest 568 is not complete) or (level >= 31 and quest 195 is active and quest 195 is not complete)
  label: cp77_recover_grouped_book0011
  goto "Stranglethorn Vale" 36.2 23.3 radius=20 optional when quest 568 is active and quest 568 is not complete
  complete 568 when quest 568 is active and quest 568 is not complete
  > KILL 15 Lashtail Raptor
  goto "Stranglethorn Vale" 36.2 23.3 radius=20 optional when level >= 31 and quest 195 is active and quest 195 is not complete
  complete 195 when level >= 31 and quest 195 is active and quest 195 is not complete
  > KILL 10 Lashtail Raptor

step "Collect Tumbled Crystals from Venture Co. Geologists along the eastern shore." when quest 213 is active and quest 213 is not complete
  label: cp77_recover_goblincrystals
  goto "Stranglethorn Vale" 46.3 21.4 radius=20 optional when quest 213 is active
  complete 213 when quest 213 is active
  > KILL Venture Co. Geologist until you have 8 Tumbled Crystal


step "LOOT 1 Fuel Regulator Blueprints from Cozzle's Footlocker around (43.3, 20.3) for [Goblin Sponsorship]." when level >= 33 and quest 1182 is active and quest 1182 is not complete
  label: cp77_recover_book0073
  goto "Stranglethorn Vale" 43.3 20.3 radius=20 optional
  note: Loot Cozzle's key, then open the footlocker.
  complete 1182 when quest 1182 is active

step "TURN IN [Raptor Mastery] to Hemet Nesingwary." when (quest 195 is active) and quest 195 is complete
  label: cp77_recover_book0048
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 195

step "ACCEPT [Raptor Mastery] from Hemet Nesingwary." when quest 196 is not completed and quest 196 is not active and quest 195 is completed
  label: book0018
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  accept 196

step "ACCEPT [The Green Hills of Stranglethorn] from Barnil Stonepot." when quest 338 is not completed and quest 338 is not active and quest 583 is completed and ((item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1) or (item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1) or (item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1) or (item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1) or quest 339 is completed or quest 340 is completed or quest 341 is completed or quest 342 is completed)
  label: book0019
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 338

step "KILL Sin'Dall around (32.2, 17.4) until you have 1 Paw of Sin'Dall for [Tiger Mastery]." when level >= 33 and quest 188 is active and quest 188 is not complete
  label: cp77_recover_book0053
  goto "Stranglethorn Vale" 32.2 17.4 radius=20 optional
  complete 188
  > KILL Sin'Dall until you have 1 Paw of Sin'Dall

step "TURN IN [Tiger Mastery] to Ajeck Rouack." when (quest 188 is active) and quest 188 is complete
  label: cp77_recover_book0054
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  turnin 188

step "ACCEPT [The Cook in the Cage] from Wendel Mathers in the cage." when level >= 33 and game is forever and level >= 30 and quest 97047 is not active and quest 97047 is not completed
  label: cp77_recover_get97047
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  accept 97047
  note: Take the key and uniform during this cave expedition.

step "Enter the Kurzen cave. Clear the entrance first." when game is forever and quest 97047 is active and quest 97047 is not complete
  label: cp77_recover_kurzenIn
  goto "Stranglethorn Vale" 45.45 8.43 radius=20

step "Follow the tunnel toward the Headshrinkers." when game is forever and quest 97047 is active and quest 97047 is not complete
  label: cp77_recover_kurzenFork
  goto "Stranglethorn Vale" 46.70 7.00 radius=20

step "Loot a Compound Cage Key from a Kurzen Elite or Subchief." when game is forever and quest 97047 is active and quest 97047 is not complete
  label: cp77_recover_loot216616
  goto "Stranglethorn Vale" 47.33 6.57 radius=20 optional
  collect 216616 count=1 for=97047
  note: Pull one at a time. Avoid Colonel Kurzen.

step "Follow the tunnel east toward the supply crates." when game is forever and quest 97047 is active and quest 97047 is not complete
  label: cp77_recover_kurzenDeep
  goto "Stranglethorn Vale" 47.93 6.79 radius=20

step "Loot a Kurzen Fighter's Uniform from the Kurzen Supply Crate." when game is forever and quest 97047 is active and quest 97047 is not complete
  label: cp77_recover_loot216617
  goto "Stranglethorn Vale" 49.60 7.80 radius=20 optional
  collect 216617 count=1 for=97047
  complete 97047

step "Retrace the tunnel west." when game is forever and quest 97047 is active
  label: cp77_recover_kurzenBack
  requires: cp77_recover_kurzenDeep
  goto "Stranglethorn Vale" 47.93 6.79 radius=20

step "Follow the incline back to the entrance passage." when game is forever and quest 97047 is active
  label: cp77_recover_kurzenOut
  requires: cp77_recover_kurzenIn
  goto "Stranglethorn Vale" 46.70 7.00 radius=20

step "Exit the cave toward the cages." when game is forever and quest 97047 is active
  label: cp77_recover_kurzenExit
  requires: cp77_recover_kurzenIn
  goto "Stranglethorn Vale" 45.45 8.43 radius=20

step "TURN IN [The Cook in the Cage] to Wendel Mathers." when game is forever and quest 97047 is active and quest 97047 is complete
  label: cp77_recover_give97047
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  turnin 97047
  note: Take [Returning to Port] before you leave the cage.

step "ACCEPT [Returning to Port] from Wendel Mathers." when game is forever and level >= 30 and quest 97048 is not active and quest 97048 is not completed and quest 97047 is completed
  label: cp77_recover_get97048
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  accept 97048
  note: Report to Captain Aransas on the return to Booty Bay.

step "KILL Bloodscalp Headhunter around (22.5, 10.6) until you have 20 Shrunken Head for [Headhunting]." when quest 582 is active
  label: cp77_recover_book0030
  goto "Stranglethorn Vale" 22.5 10.6 radius=20 optional
  complete 582
  > KILL Bloodscalp Headhunter until you have 20 Shrunken Head

step "Panther Mastery and nearby quests" when level >= 33 and ((quest 192 is active) or (quest 570 is active))
  label: cp77_recover_grouped_book0046
  goto "Stranglethorn Vale" 48.1 24.2 radius=20 optional when quest 192 is active
  complete 192 when quest 192 is active
  > KILL 10 Shadowmaw Panther
  goto "Stranglethorn Vale" 48.1 24.2 radius=20 optional when quest 570 is active
  complete 570 objective=1 when quest 570 is active
  > KILL Shadowmaw Panther until you have 8 Shadowmaw Claw
  complete 570 objective=2 when quest 570 is active
  > KILL Stranglethorn Tigress until you have 1 Pristine Tigress Fang
  note: KILL Shadowmaw Panther until you have 8 Shadowmaw Claw; KILL Stranglethorn Tigress until you have 1 Pristine Tigress Fang.

step "TURN IN [Panther Mastery] to Sir S. J. Erlgadin." when (quest 192 is active) and quest 192 is complete
  label: cp77_recover_book0047
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  turnin 192

step "TURN IN [Headhunting] to Nimboya." when (quest 582 is active) and quest 582 is complete
  label: cp77_recover_book0055
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  turnin 582

step "ACCEPT [Bloodscalp Clan Heads] from Nimboya." when quest 584 is not completed and quest 584 is not active and quest 582 is completed
  label: cp77_retry584
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  accept 584

step "Complete Bloodscalp Clan Heads" when (quest 584 is active)
  label: grouped_book0009
  goto "Stranglethorn Vale" 23.4 8.1 radius=20 optional when quest 584 is active
  complete 584 objective=1 when quest 584 is active
  > KILL Gan'zulah until you have 1 Gan'zulah's Head.
  complete 584 objective=2 when quest 584 is active
  > KILL Nezzliok the Dire until you have 1 Nezzliok's Head.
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

step "TURN IN [The Defense of Grom'gol] to Commander Aggro'gosh." when (quest 568 is active) and quest 568 is complete
  label: cp77_recover_book0017
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  turnin 568

step "ACCEPT [The Defense of Grom'gol] from Commander Aggro'gosh." when quest 569 is not completed and quest 569 is not active and quest 568 is completed
  label: cp77_recover_book0018
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  accept 569

step "TURN IN [Mok'thardin's Enchantment] to Far Seer Mok'thardin." when (quest 570 is active) and quest 570 is complete
  label: cp77_recover_book0019
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  turnin 570

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when quest 572 is not completed and quest 572 is not active and quest 570 is completed
  label: cp77_recover_book0020
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 572

step "SAVE all Green Hills pages during every Stranglethorn objective; collect missing pages by trade when convenient."
  label: book0029
  complete-with: next

step "The Defense of Grom'gol and nearby quests" when level >= 35 and ((quest 569 is active) or (quest 572 is active) or (quest 196 is active))
  label: cp77_recover_grouped_book0031
  goto "Stranglethorn Vale" 37.1 30.8 radius=20 optional when quest 569 is active
  complete 569 objective=1 when quest 569 is active
  > KILL 10 Mosh'Ogg Brute
  complete 569 objective=2 when quest 569 is active
  > KILL 5 Mosh'Ogg Witch Doctor
  note: KILL 10 Mosh'Ogg Brute; KILL 5 Mosh'Ogg Witch Doctor.
  goto "Stranglethorn Vale" 33.9 38.7 radius=20 optional when quest 572 is active
  complete 572 when quest 572 is active
  > KILL Jungle Stalker until you have 10 Jungle Stalker Feather
  goto "Stranglethorn Vale" 33.9 38.7 radius=20 optional when quest 196 is active
  complete 196 when quest 196 is active
  > KILL 10 Jungle Stalker.

step "TURN IN [The Defense of Grom'gol] to Commander Aggro'gosh." when (quest 569 is active) and quest 569 is complete
  label: cp77_recover_book0056
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  turnin 569

step "TURN IN [Mok'thardin's Enchantment] to Far Seer Mok'thardin." when (quest 572 is active) and quest 572 is complete
  label: cp77_recover_book0057
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  turnin 572

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when quest 571 is not completed and quest 571 is not active and quest 572 is completed
  label: cp77_recover_book0058
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 571

step "KILL Elder Mistvale Gorillas for Aged Gorilla Sinew for Mok'thardin." when level >= 36 and quest 571 is active and quest 571 is not complete
  label: cp77_late571_hunt
  goto "Stranglethorn Vale" 32.9 64.9 radius=20 optional
  complete 571 when quest 571 is active
  > KILL Elder Mistvale Gorilla until you have 1 Aged Gorilla Sinew.

step "TURN IN [Mok'thardin's Enchantment] to Far Seer Mok'thardin. [IF CARRIED]" when (quest 571 is active) and quest 571 is complete
  label: cp77_late571_turn
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  turnin 571

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when quest 573 is not completed and quest 573 is not active and quest 571 is completed
  label: cp77_late573_accept
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 573

step "KILL Snapjaw Crocolisk around (39.3, 29.9) until you have 5 Snapjaw Crocolisk Skin for [Some Assembly Required]." when quest 577 is active
  label: book0066
  goto "Stranglethorn Vale" 39.3 29.9 radius=20 optional
  complete 577
  > KILL Snapjaw Crocolisk until you have 5 Snapjaw Crocolisk Skin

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
  > KILL 8 Skullsplitter Hunter.
  complete 586 objective=2 when quest 586 is active
  > KILL Ana'thek the Cruel until you have 1 Broken Armor of Ana'thek.
  complete 586 objective=3 when quest 586 is active
  > KILL 6 Skullsplitter Headhunter.
  complete 586 objective=4 when quest 586 is active
  > KILL 4 Skullsplitter Berserker.
  goto "Stranglethorn Vale" 44.3 45 radius=20 optional when quest 586 is active
  goto "Stranglethorn Vale" 46.9 43.7 radius=20 optional when quest 586 is active
  goto "Stranglethorn Vale" 46.8 44.2 radius=20 optional when quest 586 is active
  goto "Stranglethorn Vale" 46.8 44.2 radius=20 optional when quest 598 is active
  complete 598 when quest 598 is active
  > KILL Skullsplitter Berserker / Skullsplitter Scout / Skullsplitter Beastmaster until you have 25 Split Bone Necklace
  goto "Stranglethorn Vale" 45.5 42 radius=20 optional when quest 209 is active
  complete 209 when quest 209 is active
  > KILL Skullsplitter Scouts while collecting both tusks and necklaces. Finish any required Hunter or other named kills first; stop when both collection objectives are complete.
  > KILL Skullsplitter Hunter / Skullsplitter Witch Doctor / Skullsplitter Scout until you have 18 Skullsplitter Tusk
  goto "Stranglethorn Vale" 41 43 radius=20 optional when quest 600 is active
  complete 600 when quest 600 is active
  > KILL Venture Co. Strip Miner until you have 10 Singing Blue Crystal.

step "Hunt Skullsplitter Mystics for both Forever quest-starting items." when game is forever and level >= 32 and ((quest 95384 is not active and quest 95384 is not completed and item 213127 < 1) or (level >= 35 and quest 95385 is not active and quest 95385 is not completed and item 217161 < 1))
  label: find95384
  optional
  goto "Stranglethorn Vale" 45.92 38.00 radius=20 optional
  collect 213127 count=1 when quest 95384 is not active and quest 95384 is not completed
  > Collect Partial Mystical Notes.
  collect 217161 count=1 when level >= 35 and quest 95385 is not active and quest 95385 is not completed
  > Collect Torn Mystical Scroll.
  note: Also search 45.00, 38.06 and 47.55, 39.33. Loot tusks and fetishes as you go.

step "KILL 10 Jungle Stalkers if Raptor Mastery is still active." when quest 196 is active and quest 196 is not complete
  label: book0028
  goto "Stranglethorn Vale" 28.7 45.1 radius=20 optional
  complete 196

step "TURN IN [Raptor Mastery] to Hemet Nesingwary." when (quest 196 is active) and quest 196 is complete
  label: book0030
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 196
  note: SKIP [Raptor Mastery] final stage: elite Tethis.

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

step "USE the item in your bags to ACCEPT [Partial Mystical Notes]." when (game is forever and level >= 32 and quest 95384 is not active and quest 95384 is not completed) and item 213127 >= 1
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

step "Voodoo Dues and nearby quests" when (quest 609 is active) or (quest 621 is active)
  label: grouped_book0077
  goto "Stranglethorn Vale" 35.3 51.3 radius=20 optional when quest 609 is active
  complete 609 objective=1 when quest 609 is active
  > KILL Maury \"Club Foot\" Wilkins until you have 1 Maury's Clubbed Foot.
  complete 609 objective=2 when quest 609 is active
  > KILL Jon-Jon the Crow until you have 1 Jon-Jon's Golden Spyglass.
  complete 609 objective=3 when quest 609 is active
  > KILL Chucky \"Ten Thumbs\" until you have 1 Chucky's Huge Ring.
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

step "TURN IN [The Singing Crystals] to Kin'weelay." when (quest 589 is active) and quest 589 is complete
  label: book0047
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  turnin 589

step "TURN IN [Mok'thardin's Enchantment] to Far Seer Mok'thardin." when (quest 573 is active) and quest 573 is complete
  label: book0011
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  turnin 573

step "ACCEPT [Grim Message] from Nimboya." when quest 2932 is not completed and quest 2932 is not active
  label: book0005
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  accept 2932

step "FLY from Grom'gol to Booty Bay for all southern turn-ins."
  label: mokflight
  goto "Stranglethorn Vale" 32.5 29.3 radius=20 optional
  fly "Booty Bay"

step "TURN IN [The Big Payback] to Caravaneer Ruzzgot." when ((quest 95326 is active) and game is forever) and quest 95326 is complete
  label: spf17_95326_turnin
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  turnin 95326

step "ACCEPT [All's Well That Ends Well] from Caravaneer Ruzzgot." when game is forever and quest 95326 is completed and quest 95327 is not active and quest 95327 is not completed
  label: cp32_allwell_accept
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  accept 95327
  note: Deliver to Friz in Chapter 20 during the Kargath visit.

step "TURN IN [Partial Mystical Notes] to Dudd Fizzlescroll on the lower level." when game is forever and quest 95384 is active
  label: give95384
  goto "Stranglethorn Vale" 28.3 76.3 radius=20 optional
  turnin 95384

step "TURN IN [Torn Mystical Scroll] to Dudd Fizzlescroll on the lower level." when game is forever and quest 95385 is active
  label: give95385
  goto "Stranglethorn Vale" 28.3 76.3 radius=20 optional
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

step "TURN IN [Hostile Takeover] to Kebok." when (quest 213 is active) and quest 213 is complete
  label: cp77_recover_book0077
  goto "Stranglethorn Vale" 27 77.1 radius=20 optional
  turnin 213

step "TURN IN [Goblin Sponsorship] to Baron Revilgaz." when (quest 1182 is active) and quest 1182 is complete
  label: cp77_recover_book0078
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  turnin 1182

step "ACCEPT [Goblin Sponsorship] from Baron Revilgaz. [carry to Pozzik, Shimmering Flats  -  Chapter 19]" when quest 1183 is not completed and quest 1183 is not active and quest 1182 is completed
  label: cp77_recover_book0079
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  accept 1183

step "TURN IN [Returning to Port] to Captain Aransas." when game is forever and quest 97048 is active
  label: cp77_recover_give97048
  goto "Stranglethorn Vale" 27.60 76.60 radius=20 optional
  turnin 97048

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

step "ACCEPT [Akiris by the Bundle] from Privateer Bloads." when quest 617 is not completed and quest 617 is not active and level >= 38
  label: cp32_book0053
  goto "Stranglethorn Vale" 26.8 76.4 radius=20 optional
  accept 617

step "Recover Akiris reeds if the quest became available after the northern circuit." when quest 617 is active and quest 617 is not complete
  label: cp32_akiris_recovery
  goto "Stranglethorn Vale" 26.2 62 radius=20 optional
  complete 617

step "TURN IN [Akiris by the Bundle] to Privateer Bloads." when (quest 617 is active) and quest 617 is complete
  label: cp32_book0081
  goto "Stranglethorn Vale" 26.8 76.4 radius=20 optional
  turnin 617

step "ACCEPT [The Bloodsail Buccaneers] from Fleet Master Seahorn. [CAREFUL  -  level 43]" when quest 604 is not completed and quest 604 is not active and quest 599 is completed and level >= 37
  label: cp32_book0072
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

step "Search Half-Buried Bottles for the Carefully Folded Note." when level >= 45 and quest 594 is not completed and quest 594 is not active and item 4098 < 1
  label: cp32_594_find
  optional
  goto "Stranglethorn Vale" 36.3 70.6 radius=20 optional when game is forever
  goto "Stranglethorn Vale" 35.07 72.90 radius=20 optional when game is not forever
  collect 4098 count=1
  note: Search the nearby beach bottles; continue if the note does not drop. Its rescue follow-up requires an elite fight.

step "USE Carefully Folded Note to ACCEPT [Message in a Bottle]." when level >= 45 and quest 594 is not completed and quest 594 is not active and item 4098 >= 1
  label: spf17_594_accept
  use 4098
  accept 594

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
  note: SKIP [The Bloodsail Buccaneers] captain follow-up: dangerous crowded ships; manually accepted content remains optional.

step "TURN IN [Up to Snuff] to Deeg." when (quest 587 is active) and quest 587 is complete
  label: book0095
  goto "Stranglethorn Vale" 26.9 77.3 radius=20 optional
  turnin 587

step "TURN IN [Keep An Eye Out] to Dizzy One-Eye." when (quest 576 is active) and quest 576 is complete
  label: book0096
  goto "Stranglethorn Vale" 28.6 75.9 radius=20 optional
  turnin 576

step "Complete The Bloodsail Buccaneers" when (quest 608 is active)
  label: grouped_book0091
  optional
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

step "ACCEPT [Tran'rek] from Krazek." when level >= 40 and quest 2864 is not completed and quest 2864 is not active
  label: spf17_2864_accept
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  accept 2864
  > Top floor inside the building.

step "ACCEPT [Stoley's Debt] from \"Sea Wolf\" MacKinley. [carry to Stoley, Steamwheedle Port  -  Chapter 18]" when quest 2872 is not completed and quest 2872 is not active and level >= 40
  label: book0097
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  accept 2872

step "FLY Booty Bay to Stonard via known flight paths for Cortello's Riddle or the deferred coastal quests, then return to Booty Bay for the Ratchet boat." when quest 624 is active or (level >= 35 and quest 698 is not completed) or (level >= 37 and quest 698 is completed and quest 699 is not completed) or (level >= 39 and (quest 1430 is not completed or (quest 699 is completed and quest 1426 is not completed))) or (level >= 40 and quest 1427 is completed and quest 1428 is not completed) or (level >= 33 and quest 1373 is active and quest 1373 is not complete)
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

step "ACCEPT [Lack of Surplus] from Dar." when zone is "Swamp of Sorrows" and (level >= 35 and quest 698 is not completed and quest 698 is not active)
  label: cp79_coast_book0085
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  accept 698

step "ACCEPT [Fresh Meat] from Dar." when zone is "Swamp of Sorrows" and (level >= 39 and quest 1430 is not completed and quest 1430 is not active)
  label: cp79_coast_book0086
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  accept 1430

step "KILL Ongeku for the Draenethyst Shard if still carried." when zone is "Swamp of Sorrows" and (level >= 33 and quest 1373 is active and quest 1373 is not complete)
  label: cp79_ongeku_recover
  goto "Swamp of Sorrows" 63 23 radius=20 optional
  complete 1373
  > KILL Ongeku until you have 1 Draenethyst Shard.
  note: Carry the shard to Desolace.

step "KILL Sawtooth Crocolisk around (Swamp of Sorrows 48.0, 41.2) until you have 8 Unprepared Sawtooth Flank for [Lack of Surplus]." when zone is "Swamp of Sorrows" and (quest 698 is active and quest 698 is not complete)
  label: cp79_coast_book0097
  goto "Swamp of Sorrows" 48 41.2 radius=20 optional
  complete 698
  > KILL Sawtooth Crocolisk until you have 8 Unprepared Sawtooth Flank

step "KILL Monstrous Crawler around (Swamp of Sorrows 91.4, 19.7) until you have 10 Monstrous Crawler Leg for [Fresh Meat]." when zone is "Swamp of Sorrows" and (level >= 39 and quest 1430 is active and quest 1430 is not complete)
  label: cp79_coast_book0090
  goto "Swamp of Sorrows" 91.4 19.7 radius=20 optional
  complete 1430
  > KILL Monstrous Crawler until you have 10 Monstrous Crawler Leg

step "TURN IN [Lack of Surplus] to Tok'Kar." when zone is "Swamp of Sorrows" and ((quest 698 is active) and quest 698 is complete)
  label: cp79_coast_book0098
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  turnin 698

step "ACCEPT [Lack of Surplus] from Tok'Kar." when zone is "Swamp of Sorrows" and (quest 699 is not completed and quest 699 is not active and quest 698 is completed)
  label: cp79_coast_book0099
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  accept 699

step "KILL Sawtooth Snapper around (Swamp of Sorrows 86.1, 59.9) until you have 6 Sawtooth Snapper Claw for [Lack of Surplus]." when zone is "Swamp of Sorrows" and (level >= 37 and quest 699 is active and quest 699 is not complete)
  label: cp79_coast_book0100
  goto "Swamp of Sorrows" 86.1 59.9 radius=20 optional
  complete 699
  > KILL Sawtooth Snapper until you have 6 Sawtooth Snapper Claw

step "TURN IN [Lack of Surplus] to Tok'Kar." when zone is "Swamp of Sorrows" and ((quest 699 is active) and quest 699 is complete)
  label: cp79_coast_book0101
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  turnin 699

step "ACCEPT [Threat From the Sea] from Tok'Kar." when zone is "Swamp of Sorrows" and (quest 1422 is not completed and quest 1422 is not active and quest 699 is completed)
  label: cp79_coast_spf15_1422_accept
  goto "Swamp of Sorrows" 81.32 80.97 radius=20 optional
  accept 1422

step "TURN IN [Threat From the Sea] to Katar." when zone is "Swamp of Sorrows" and (quest 1422 is active)
  label: cp79_coast_spf15_1422_turnin
  goto "Swamp of Sorrows" 83.75 80.42 radius=20 optional
  turnin 1422

step "ACCEPT [Threat From the Sea] from Katar." when zone is "Swamp of Sorrows" and (quest 1426 is not completed and quest 1426 is not active and quest 1422 is completed)
  label: cp79_coast_spf15_1426_accept
  goto "Swamp of Sorrows" 83.75 80.42 radius=20 optional
  accept 1426

step "Threat From the Sea: coastal murlocs" when zone is "Swamp of Sorrows" and (level >= 39 and quest 1426 is active and quest 1426 is not complete)
  label: cp79_coast_spf15_1426_obj1
  goto "Swamp of Sorrows" 85.20 82.20 radius=20 optional
  complete 1426 objective=1
  > KILL 10 Marsh Murloc for [Threat From the Sea].
  goto "Swamp of Sorrows" 86.40 83.00 radius=20 optional
  complete 1426 objective=2
  > KILL 10 Marsh Inkspewer for [Threat From the Sea].
  goto "Swamp of Sorrows" 86.00 80.20 radius=20 optional
  complete 1426 objective=3
  > KILL 10 Marsh Flesheater for [Threat From the Sea].

step "TURN IN [Threat From the Sea] to Katar." when zone is "Swamp of Sorrows" and ((quest 1426 is active) and quest 1426 is complete)
  label: cp79_coast_spf15_1426_turnin
  goto "Swamp of Sorrows" 83.76 80.43 radius=20 optional
  turnin 1426

step "ACCEPT [Threat From the Sea] from Katar." when zone is "Swamp of Sorrows" and (quest 1427 is not completed and quest 1427 is not active and quest 1426 is completed)
  label: cp79_coast_spf15_1427_accept
  goto "Swamp of Sorrows" 83.76 80.43 radius=20 optional
  accept 1427

step "TURN IN [Threat From the Sea] to Tok'Kar." when zone is "Swamp of Sorrows" and (quest 1427 is active)
  label: cp79_coast_spf15_1427_turnin
  goto "Swamp of Sorrows" 81.31 80.97 radius=20 optional
  turnin 1427

step "ACCEPT [Continued Threat] from Katar." when zone is "Swamp of Sorrows" and (quest 1428 is not completed and quest 1428 is not active and quest 1427 is completed)
  label: cp79_coast_spf15_1428_accept
  goto "Swamp of Sorrows" 83.76 80.41 radius=20 optional
  accept 1428

step "Continued Threat: murlocs on Misty Reed Strand" when zone is "Swamp of Sorrows" and (level >= 40 and quest 1428 is active and quest 1428 is not complete)
  label: cp79_coast_spf15_1428_obj1
  goto "Swamp of Sorrows" 88.19 80.18 radius=20 optional when game is forever
  goto "Swamp of Sorrows" 66.37 76.54 radius=20 optional when game is classic
  complete 1428 objective=1
  > KILL 10 Marsh Inkspewer for [Continued Threat].
  goto "Swamp of Sorrows" 66.44 83.11 radius=20 optional when game is forever
  goto "Swamp of Sorrows" 66.37 76.54 radius=20 optional when game is classic
  complete 1428 objective=2
  > KILL 10 Marsh Flesheater for [Continued Threat].
  goto "Swamp of Sorrows" 94.9 60.1 radius=20 optional when game is forever
  goto "Swamp of Sorrows" 66.37 76.54 radius=20 optional when game is classic
  complete 1428 objective=3
  > KILL 10 Marsh Oracle for [Continued Threat].
  note: Forever: stay on the outdoor shoreline and the eastern edge of the western huts; avoid Swamp Talker. Classic: use the cave coordinates.

step "TURN IN [Continued Threat] to Katar." when zone is "Swamp of Sorrows" and ((quest 1428 is active) and quest 1428 is complete)
  label: cp79_coast_spf15_1428_turnin
  goto "Swamp of Sorrows" 83.75 80.42 radius=20 optional
  turnin 1428

step "TURN IN [Fresh Meat] to Dar." when zone is "Swamp of Sorrows" and ((quest 1430 is active) and quest 1430 is complete)
  label: cp79_coast_book0102
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  turnin 1430

step "FLY Stonard to Booty Bay; next chapter begins at the boat." when zone is "Swamp of Sorrows"
  label: returnbb
  goto "Swamp of Sorrows" 46 54 radius=20 optional
  fly "Booty Bay"

step "ACCEPT [Whiskey Slim's Lost Grog] from Whiskey Slim inside the inn for the Hinterlands shore." when level >= 40 and quest 580 is not active and quest 580 is not completed
  label: cp90_late_grog
  goto "Stranglethorn Vale" 27.14 77.45 radius=20 optional
  accept 580

step "ACCEPT [Tran'rek] from Krazek." when level >= 40 and quest 2864 is not completed and quest 2864 is not active
  label: cp86_late_2864
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  accept 2864
  > Top floor inside the building.

step "ACCEPT [Stoley's Debt] from Sea Wolf MacKinley." when level >= 40 and quest 2872 is not completed and quest 2872 is not active
  label: cp86_late_2872
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  accept 2872
  note: Carry to Steamwheedle Port.

]])
