ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 595 "The Bloodsail Buccaneers"
  quest 597 "The Bloodsail Buccaneers"
  quest 599 "The Bloodsail Buccaneers"
  quest 189 "Bloodscalp Ears"
  item 6948 "Hearthstone"
  item 6091 "Crate of Power Stones"
  quest 98190 "A Friend of the Family"
  quest 98156 "Packaged Pristine Pelts"
  quest 5762 "Hemet Nesingwary"
  quest 1116 "Dream Dust in the Swamp"
  quest 1448 "In Search of The Temple"
  quest 1078 "Retrieval for Mauren"
  quest 1044 "Answered Questions"
  quest 1043 "The Scythe of Elune"
  quest 1042 "The Carevin Family"
  quest 1041 "The Caravan Road"
  quest 94929 "Deliver the Second Shipment"
  quest 6141 "Brother Anton"
  quest 1395 "Supplies for Nethergarde"
  quest 1364 "Mazen's Behest"
  quest 1363 "Mazen's Behest"
  quest 1477 "Vital Supplies"
  item 4600 "Cherry Grog"
  quest 79235 "On the Lam"
  quest 79236 "Cherry for Your Thoughts?"
  quest 79242 "No Honor Among Thieves"
  quest 196 "Raptor Mastery"
  quest 608 "The Bloodsail Buccaneers"
  quest 604 "The Bloodsail Buccaneers"
  quest 1373 "Ongeku"
  quest 1258 "... and Bugs"
  quest 1392 "Noboru the Cudgel"
  quest 625 "Cortello's Riddle"
  quest 624 "Cortello's Riddle"
  quest 93430 "Taking the Bait Back"
  quest 97420 "Reduce, Reuse, Reconcile"
  quest 198 "Supplies to Private Thorsen"
  quest 201 "Investigate the Camp"
  quest 205 "Troll Witchery"
  quest 207 "Kurzen's Mystery"
  quest 330 "Patrol Schedules"
  quest 331 "Report to Doren"
  quest 338 "The Green Hills of Stranglethorn"
  quest 339 "Chapter I"
  quest 340 "Chapter II"
  quest 341 "Chapter III"
  quest 342 "Chapter IV"
  quest 574 "Special Forces"
  quest 576 "Keep An Eye Out"
  quest 580 "Whiskey Slim's Lost Grog"
  quest 602 "Magical Analysis"
  quest 617 "Akiris by the Bundle"
  quest 622 "Return to Corporal Kaleb"
  quest 623 "Akiris by the Bundle"
  quest 627 "Favor for Krazek"
  quest 1423 "The Lost Supplies"
  quest 93429 "Blood of My Blood"
  quest 93443 "Lost Shipping Crate"
  quest 93464 "The Visiting Mage"
  quest 93585 "This Light of Mine"
  quest 95384 "Partial Mystical Notes"
  quest 95385 "Torn Mystical Scroll"
  quest 95786 "An Acquaintance in Southshore"
  quest 97047 "The Cook in the Cage"
  quest 97048 "Returning to Port"
  quest 97328 "Anything of Value"
  quest 97329 "Where's the Key?"
  quest 97331 "Zimmix's Great Escape"
  quest 97332 "Twice Misplaced Trust"
  quest 98463 "Talk of the Town"
  zone 1430 "Deadwind Pass"
  zone 1431 "Duskwood"
  zone 1419 "Blasted Lands"
  zone 1434 "Stranglethorn Vale"
  zone 1435 "Swamp of Sorrows"
  quest 209 "Skullsplitter Tusks"
  quest 577 "Some Assembly Required"
  quest 587 "Up to Snuff"
  quest 600 "Venture Company Mining"
  quest 601 "Water Elementals"
  quest 609 "Voodoo Dues"
  quest 621 "Zanzil's Secret"
  quest 1119 "Zanzil's Mixture and a Fool's Stout"
  quest 1389 "Draenethyst Crystals"
  quest 1393 "Galen's Escape"
  quest 1396 "Encroaching Wildlife"
  quest 1398 "Driftwood"
  quest 1421 "The Lost Caravan"
  quest 1425 "Deliver the Shipment"
  quest 2872 "Stoley's Debt"
  item 4056 "Cortello's Riddle"
  item 213127 "Partial Mystical Notes"
  item 217161 "Torn Mystical Scroll"
  item 6172 "Lost Supplies"
  item 6196 "Noboru's Cudgel"
  item 216616 "Compound Cage Key"
  item 216617 "Kurzen Fighter's Uniform"
  item 277986 "Drum of Crude Oil"
  item 277953 "Stolen Shipment"
  item 277957 "Primitive Key"
  item 258530 "Lucky Lure"
  item 6190 "Draenethyst Shard"

guide a-25-stranglethorn-swamp
title: Chapter 25: Stranglethorn Vale, Visit 3 to Swamp of Sorrows (39-42)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 39-42
version: 19
next: a-26-loch-modan-badlands

step "Start at the Booty Bay inn."
  label: book1194
  goto "Stranglethorn Vale" 27.0 77.3 radius=20
  note: Take any Green Hills pages and finished chapters out of the bank for Barnil. Save room for the ship scroll and quest drops. Free up quest slots. Save [Whiskey Slim's Lost Grog] for the final inn stop at level 40.

step "Confirm Booty Bay as your home with Innkeeper Skindle."
  label: book1196
  goto "Stranglethorn Vale" 27.0 77.3 radius=20 optional
  hearth set="Booty Bay"
  note: If already bound here, keep your hearthstone ready for the return.

step "TURN IN [Talk of the Town] to Nixxrax Fillamug." when game is forever and quest 98463 is active
  label: give98463
  goto "Stranglethorn Vale" 27.04 77.2 radius=20 optional
  turnin 98463

step "Buy one Cherry Grog from Nixxrax Fillamug at the downstairs bar." when game is forever and ((quest 79235 is active) or (quest 79235 is completed and quest 79236 is not active)) and quest 79236 is not completed
  label: spf13_rejoin_grog
  optional
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  collect 4600 count=1
  note: Keep one bottle in your bags for Tokal upstairs. If you are short on coin, choose Next and keep the errand for a later inn visit.

step "Buy a Cherry Grog for your active tavern errand." when game is forever and quest 79236 is active and quest 79236 is not complete
  label: spf13_rejoin_carried
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  complete 79236 objective=1
  note: Use the downstairs bar. A bottle in the bank must be withdrawn or replaced.

step "TURN IN [On the Lam] to Tokal upstairs." when game is forever and quest 79235 is active
  label: spf13_rejoin_tokal
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  turnin 79235
  note: Take the tavern stairs to the same level as Krazek.

step "ACCEPT [Cherry for Your Thoughts?] from Tokal." when game is forever and level >= 30 and quest 79236 is not active and quest 79236 is not completed and quest 79235 is completed
  label: spf13_rejoin_cherry
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  accept 79236

step "Get one Cherry Grog for Tokal if your bags are empty." when game is forever and quest 79236 is active and quest 79236 is not complete
  label: spf13_rejoin_refill
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  complete 79236 objective=1
  note: Nixxrax sells it one floor down. If short on coin, choose Next and keep the errand for a later inn visit.

step "TURN IN [Cherry for Your Thoughts?] to Tokal upstairs." when game is forever and quest 79236 is active and quest 79236 is complete
  label: spf13_rejoin_reward
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  turnin 79236

step "ACCEPT [No Honor Among Thieves] from Tokal." when game is forever and level >= 30 and quest 79242 is not active and quest 79242 is not completed and quest 79236 is completed
  label: spf13_rejoin_arathi
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  accept 79242
  note: Keep this for the eastern Arathi coast. At the hideout, speak to Illari herself even if you already have her key.

step "TURN IN [Anything of Value] to Wharfmaster Lozgil." when game is forever and quest 97328 is active and quest 97328 is complete
  label: wharf97328early
  goto "Stranglethorn Vale" 26.35 73.56 radius=20 optional
  turnin 97328

step "TURN IN [Zimmix's Great Escape] to Wharfmaster Lozgil." when game is forever and quest 97331 is active and quest 97331 is complete
  label: wharf97331early
  goto "Stranglethorn Vale" 26.35 73.56 radius=20 optional
  turnin 97331

step "ACCEPT [Twice Misplaced Trust] from Wharfmaster Lozgil." when game is forever and level >= 36 and quest 97328 is completed and quest 97331 is completed and quest 97332 is available and quest 97332 is not active and quest 97332 is not completed
  label: cp12_97332_early
  goto "Stranglethorn Vale" 26.4 73.5 radius=20 optional
  accept 97332
  note: Deliver to Wharfmaster Whizzbuzz during Chapter 26a in Powderfuse Port.

step "ACCEPT [Supplies to Private Thorsen] from Krazek." when level >= 30 and quest 198 is not active and quest 198 is not completed
  label: get198
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  accept 198
  note: If you cannot see the quest, check whether you already delivered the supplies.

step "ACCEPT [Investigate the Camp] from Krazek." when level >= 28 and quest 201 is not active and quest 201 is not completed
  label: get201
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  accept 201
  note: SKIP [Favor for Krazek] unless you have four Lesser Bloodstone Ore. The ore comes from Arathi.

step "ACCEPT [Favor for Krazek] from Krazek." when quest 627 is not active and quest 627 is not completed and quest 210 is completed and item 4278 >= 4
  label: get627
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  accept 627

step "TURN IN [Favor for Krazek] to Krazek." when quest 627 is active and quest 627 is complete
  label: give627
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  turnin 627

step "ACCEPT [Return to Corporal Kaleb] from Krazek." when quest 622 is not active and quest 622 is not completed and quest 627 is completed
  label: get622
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  accept 622

step "ACCEPT [Water Elementals] from Baron Revilgaz." when quest 601 is not active and quest 601 is not completed and quest 578 is completed
  label: get601
  goto "Stranglethorn Vale" 27.23 76.87 radius=20 optional
  accept 601

step "ACCEPT [Skullsplitter Tusks] from Kebok." when level >= 37 and quest 209 is not active and quest 209 is not completed and quest 189 is completed
  label: book1214
  goto "Stranglethorn Vale" 27.0 77.1 radius=20 optional
  accept 209

step "ACCEPT [Venture Company Mining] from Crank Fizzlebub." when quest 600 is not active and quest 600 is not completed and quest 605 is completed
  label: get600
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  accept 600

step "ACCEPT [Some Assembly Required] from Drizzlik." when quest 577 is not active and quest 577 is not completed and quest 575 is completed
  label: get577
  goto "Stranglethorn Vale" 28.3 77.6 radius=20 optional
  accept 577

step "ACCEPT [Stoley's Debt] from Sea Wolf MacKinley." when level >= 40 and quest 2872 is not active and quest 2872 is not completed
  label: book1197
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  accept 2872
  note: Deliver to Stoley in Steamwheedle Port during Chapter 27. If short on space, come back after the northern loop.

step "Leave Booty Bay through the tunnel and follow the main road north."
  label: cp128_inland_road1
  goto "Stranglethorn Vale" 28.0 74.0 radius=20

step "Stay on the road north through the southern jungle."
  label: cp128_inland_road2
  goto "Stranglethorn Vale" 33.5 52.0 radius=20

step "Keep east of the Horde settlement and continue toward Nesingwary."
  label: cp128_inland_road3
  goto "Stranglethorn Vale" 37.0 30.4 radius=20

step "TURN IN [Hemet Nesingwary] to Hemet Nesingwary if carrying Kravel's Crate." when quest 5762 is active
  label: cp62_5762_turnin
  optional
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 5762

step "ACCEPT [Raptor Mastery] from Hemet Nesingwary." when quest 196 is not active and quest 196 is not completed and quest 195 is completed
  label: get196
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  accept 196
  note: Chapter 24 normally gives you this hunt. Keep west of Grom'gol on the return.

step "ACCEPT [The Green Hills of Stranglethorn] from Barnil Stonepot." when level >= 30 and quest 583 is completed and quest 338 is not active and quest 338 is not completed and ((item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1) or (item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1) or (item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1) or (item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1))
  label: a25_pages_early_parent
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 338
  note: Bring your loose pages from the bank. Barnil binds each full set into a chapter. Keep the bound chapters for him.

step "ACCEPT [Chapter I] from Barnil Stonepot." when quest 338 is active and quest 339 is not active and quest 339 is not completed and item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1
  label: a25_pages_early_339
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 339

step "TURN IN [Chapter I] to Barnil Stonepot." when quest 339 is active and quest 339 is complete
  label: a25_pages_early_give339
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 339

step "ACCEPT [Chapter II] from Barnil Stonepot." when quest 338 is active and quest 340 is not active and quest 340 is not completed and item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1
  label: a25_pages_early_340
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 340

step "TURN IN [Chapter II] to Barnil Stonepot." when quest 340 is active and quest 340 is complete
  label: a25_pages_early_give340
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 340

step "ACCEPT [Chapter III] from Barnil Stonepot." when quest 338 is active and quest 341 is not active and quest 341 is not completed and item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1
  label: a25_pages_early_341
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 341

step "TURN IN [Chapter III] to Barnil Stonepot." when quest 341 is active and quest 341 is complete
  label: a25_pages_early_give341
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 341

step "ACCEPT [Chapter IV] from Barnil Stonepot." when quest 338 is active and quest 342 is not active and quest 342 is not completed and item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1
  label: a25_pages_early_342
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 342

step "TURN IN [Chapter IV] to Barnil Stonepot." when quest 342 is active and quest 342 is complete
  label: a25_pages_early_give342
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 342

step "TURN IN [The Green Hills of Stranglethorn] to Barnil Stonepot." when quest 338 is active and quest 338 is complete
  label: a25_pages_early_give338
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 338

step "Loot 5 Snapjaw Crocolisk Skins along the river." when quest 577 is active and quest 577 is not complete
  label: book1217
  goto "Stranglethorn Vale" 40.9 19.7 radius=20 optional
  complete 577

step "Kill 10 Jungle Stalkers west of the road." when quest 196 is active and quest 196 is not complete
  label: book1216
  goto "Stranglethorn Vale" 28.7 45.1 radius=20 optional
  complete 196
  note: Fight single normal Jungle Stalkers and avoid grouped pulls; keep clear of Grom'gol. Cross back to the main road before heading east to the mine.

step "Loot 10 Singing Blue Crystals from Venture Co. miners and surveyors." when quest 600 is active and quest 600 is not complete
  label: grouped_book1213
  goto "Stranglethorn Vale" 41.6 43.7 radius=20 optional
  complete 600
  note: Hunt single normal Strip Miners. Loot every miner; save the Skullsplitter quest for the tablets circuit.

step "ACCEPT [Reduce, Reuse, Reconcile] from Gnaz Blunderflame on the bluff." when game is forever and level >= 31 and quest 97420 is not active and quest 97420 is not completed
  label: forever97420accept
  goto "Stranglethorn Vale" 50.98 35.21 radius=20 optional
  accept 97420
  note: Follow the slope up to the workshop. Return after the northern loop.

step "Kill Venture Co. Mechanics at Lake Nazferiti for 4 Drums of Crude Oil." when game is forever and quest 97420 is active and quest 97420 is not complete
  label: forever97420objective
  goto "Stranglethorn Vale" 43.04 19.31 radius=20 optional
  collect 277986 count=4 for=97420
  note: Work west along the lake toward the Snapjaw Crocolisks.

step "TURN IN [Supplies to Private Thorsen] to Private Thorsen." when quest 198 is active
  label: give198
  goto "Stranglethorn Vale" 37.98 3.41 radius=20 optional
  turnin 198
  note: Wait for him to return from patrol if needed.

step "TURN IN [Return to Corporal Kaleb] to Corporal Kaleb." when quest 622 is active
  label: give622
  goto "Stranglethorn Vale" 37.74 3.30 radius=20 optional
  turnin 622

step "ACCEPT [Patrol Schedules] from Lieutenant Doren." when level >= 30 and quest 330 is not active and quest 330 is not completed and quest 329 is completed
  label: get330
  goto "Stranglethorn Vale" 38.04 3.01 radius=20 optional
  accept 330

step "TURN IN [Patrol Schedules] to Corporal Sethman." when quest 330 is active
  label: give330
  goto "Stranglethorn Vale" 37.66 3.39 radius=20 optional
  turnin 330

step "ACCEPT [Report to Doren] from Corporal Sethman." when level >= 30 and quest 331 is not active and quest 331 is not completed and quest 330 is completed
  label: get331
  goto "Stranglethorn Vale" 37.66 3.39 radius=20 optional
  accept 331

step "TURN IN [Report to Doren] to Lieutenant Doren." when quest 331 is active
  label: give331
  goto "Stranglethorn Vale" 38.04 3.01 radius=20 optional
  turnin 331

step "ACCEPT [Kurzen's Mystery] from Brother Nimetz." when quest 207 is not active and quest 207 is not completed and quest 204 is completed
  label: get207
  goto "Stranglethorn Vale" 37.83 3.56 radius=20 optional
  accept 207
  note: SKIP [The Vile Reef] if offered. Elite murlocs guard the reef. Approach the tablet from open water.

step "ACCEPT [Special Forces] from Sergeant Yohwa." when quest 574 is not active and quest 574 is not completed and quest 203 is completed and quest 204 is completed
  label: get574
  goto "Stranglethorn Vale" 38.02 3.33 radius=20 optional
  accept 574
  note: Finish [The Second Rebellion] and [Bad Medicine] first.

step "ACCEPT [Lost Shipping Crate] from the Lost Shipping Crate at Rebel Camp." when game is forever and level >= 36 and quest 93443 is not active and quest 93443 is not completed and quest 94841 is not active and quest 94841 is not completed
  label: get93443
  goto "Stranglethorn Vale" 38.00 3.01 radius=20 optional
  accept 93443
  note: Check your bags for the starter if looting the crate does not open the quest. Carry to Friz in Chapter 26a. Use only one shipping crate route. If the object is missing, advance manually.

step "ACCEPT [The Cook in the Cage] from Wendel Mathers in the cage." when game is forever and level >= 30 and quest 97047 is not active and quest 97047 is not completed
  label: get97047
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  accept 97047
  note: Take the key and uniform in the same cave run as [Special Forces].

step "Enter the Kurzen cave. Clear Commandos on the way in." when (quest 574 is active and quest 574 is not complete) or (game is forever and quest 97047 is active and quest 97047 is not complete)
  label: kurzenIn
  goto "Stranglethorn Vale" 45.45 8.43 radius=20

step "Follow the tunnel toward the Headshrinkers." when (quest 574 is active and quest 574 is not complete) or (game is forever and quest 97047 is active and quest 97047 is not complete)
  label: kurzenFork
  goto "Stranglethorn Vale" 46.70 7.00 radius=20

step "Kill 6 Kurzen Headshrinkers. Clear nearby Commandos too." when quest 574 is active and quest 574 is not complete
  label: heads
  goto "Stranglethorn Vale" 46.95 7.27 radius=20 optional
  complete 574 objective=2

step "Loot a Compound Cage Key from a Kurzen Elite or Subchief." when game is forever and quest 97047 is active and quest 97047 is not complete
  label: loot216616
  goto "Stranglethorn Vale" 47.33 6.57 radius=20 optional
  collect 216616 count=1 for=97047
  note: Pull one at a time. Avoid Colonel Kurzen.

step "Follow the tunnel east toward the supply crates." when game is forever and quest 97047 is active and quest 97047 is not complete
  label: kurzenDeep
  goto "Stranglethorn Vale" 47.93 6.79 radius=20

step "Loot a Kurzen Fighter's Uniform from the Kurzen Supply Crate." when game is forever and quest 97047 is active and quest 97047 is not complete
  label: loot216617
  goto "Stranglethorn Vale" 49.60 7.80 radius=20 optional
  collect 216617 count=1 for=97047

step "Retrace the tunnel west." when game is forever and quest 97047 is active
  label: kurzenBack
  requires: kurzenIn
  goto "Stranglethorn Vale" 47.93 6.79 radius=20

step "Follow the incline back to the entrance passage." when (quest 574 is active) or (game is forever and quest 97047 is active)
  label: kurzenOut
  requires: kurzenIn
  goto "Stranglethorn Vale" 46.70 7.00 radius=20

step "Finish killing 10 Kurzen Commandos on the way out." when quest 574 is active and quest 574 is not complete
  label: commandos
  goto "Stranglethorn Vale" 45.91 8.68 radius=20 optional
  complete 574 objective=1

step "Exit the cave toward the cages." when (quest 574 is active) or (game is forever and quest 97047 is active)
  label: kurzenExit
  requires: kurzenIn
  goto "Stranglethorn Vale" 45.45 8.43 radius=20

step "TURN IN [The Cook in the Cage] to Wendel Mathers." when game is forever and quest 97047 is active and quest 97047 is complete
  label: give97047
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  turnin 97047

step "ACCEPT [Returning to Port] from Wendel Mathers." when game is forever and level >= 30 and quest 97048 is not active and quest 97048 is not completed and quest 97047 is completed
  label: get97048
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  accept 97048
  note: Report to Captain Aransas on the return to Booty Bay.

step "TURN IN [Special Forces] to Lieutenant Doren." when quest 574 is active and quest 574 is complete
  label: give574
  goto "Stranglethorn Vale" 38.04 3.01 radius=20 optional
  turnin 574
  note: SKIP [Colonel Kurzen]. Elite group fight.

step "Walk into the hunters' camp until you get exploration credit." when quest 201 is active and quest 201 is not complete
  label: do201
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  complete 201

step "TURN IN [Raptor Mastery] to Hemet Nesingwary." when quest 196 is active and quest 196 is complete
  label: book1219
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 196
  note: SKIP [Raptor Mastery] for Tethis and [Panther Mastery] for Bhag'thera. Both are elite hunts. SKIP [Big Game Hunter] for the same reason. Have Barnil bind complete page sets and give him all four finished chapters.

step "ACCEPT [The Green Hills of Stranglethorn] from Barnil Stonepot." when level >= 30 and quest 583 is completed and quest 338 is not active and quest 338 is not completed and ((item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1) or (item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1) or (item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1) or (item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1) or quest 339 is completed or quest 340 is completed or quest 341 is completed or quest 342 is completed)
  label: a25_pages_late_parent
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 338
  note: Bring your loose pages from the bank. Barnil binds each full set into a chapter. Keep the bound chapters for him.

step "ACCEPT [Chapter I] from Barnil Stonepot." when quest 338 is active and quest 339 is not active and quest 339 is not completed and item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1
  label: a25_pages_late_339
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 339

step "TURN IN [Chapter I] to Barnil Stonepot." when quest 339 is active and quest 339 is complete
  label: give339
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 339

step "ACCEPT [Chapter II] from Barnil Stonepot." when quest 338 is active and quest 340 is not active and quest 340 is not completed and item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1
  label: a25_pages_late_340
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 340

step "TURN IN [Chapter II] to Barnil Stonepot." when quest 340 is active and quest 340 is complete
  label: give340
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 340

step "ACCEPT [Chapter III] from Barnil Stonepot." when quest 338 is active and quest 341 is not active and quest 341 is not completed and item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1
  label: a25_pages_late_341
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 341

step "TURN IN [Chapter III] to Barnil Stonepot." when quest 341 is active and quest 341 is complete
  label: give341
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 341

step "ACCEPT [Chapter IV] from Barnil Stonepot." when quest 338 is active and quest 342 is not active and quest 342 is not completed and item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1
  label: a25_pages_late_342
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 342

step "TURN IN [Chapter IV] to Barnil Stonepot." when quest 342 is active and quest 342 is complete
  label: give342
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 342

step "TURN IN [The Green Hills of Stranglethorn] to Barnil Stonepot." when quest 338 is active and quest 338 is complete
  label: give338
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 338

step "ACCEPT [Anything of Value] from Thoroughly Scavenged Supplies." when game is forever and quest 97329 is completed and level >= 30 and quest 97328 is not active and quest 97328 is not completed
  label: get97328
  goto "Stranglethorn Vale" 31.62 12.93 radius=20 optional
  accept 97328
  note: If the wreckage is unavailable, check again on the return.

step "Read Moon Over the Vale and take the rubbing." when quest 207 is active and quest 207 is not complete
  label: loot2005
  goto "Stranglethorn Vale" 29.48 19.14 radius=20 optional
  collect 2005 count=1 for=207

step "Read Gri'lek the Wanderer underwater at Vile Reef and take the rubbing." when quest 207 is active and quest 207 is not complete
  label: loot2006
  goto "Stranglethorn Vale" 24.76 22.85 radius=20 optional
  collect 2006 count=1 for=207

step "Loot 6 Water Elemental Bracers from Lesser Water Elementals." when quest 601 is active and quest 601 is not complete
  label: book1218
  goto "Stranglethorn Vale" 20.9 23.3 radius=20 optional
  complete 601

step "Open the crates in Zul'Kunda for 8 Stolen Shipments." when game is forever and quest 97328 is active and quest 97328 is not complete
  label: loot277953
  goto "Stranglethorn Vale" 24.98 13.05 radius=20 optional
  collect 277953 count=8 for=97328
  note: Check 25.24, 12.85 and 23.10, 12.50 while reading the tablets.

step "ACCEPT [Where's the Key?] from Zimmix Sputterspark." when game is forever and level >= 30 and quest 97329 is not active and quest 97329 is not completed
  label: get97329
  goto "Stranglethorn Vale" 23.46 12.79 radius=20 optional
  accept 97329
  note: The wreckage quest comes after the key on this catch-up route.

step "Read Fall of Gurubashi and take the rubbing." when quest 207 is active and quest 207 is not complete
  label: loot2007
  goto "Stranglethorn Vale" 22.95 12.02 radius=20 optional
  collect 2007 count=1 for=207

step "Kill Bloodscalp trolls for the Primitive Key." when game is forever and quest 97329 is active and quest 97329 is not complete
  label: loot277957
  goto "Stranglethorn Vale" 25.00 11.40 radius=20 optional
  collect 277957 count=1 for=97329

step "Read The Emperor's Tomb and take the rubbing." when quest 207 is active and quest 207 is not complete
  label: loot2008
  goto "Stranglethorn Vale" 24.70 8.93 radius=20 optional
  collect 2008 count=1 for=207

step "TURN IN [Where's the Key?] to Zimmix Sputterspark." when game is forever and quest 97329 is active and quest 97329 is complete
  label: give97329
  goto "Stranglethorn Vale" 23.46 12.79 radius=20 optional
  turnin 97329

step "SKIP [Zimmix's Great Escape] solo if the ambushes are unsafe." when game is forever and quest 97329 is completed and quest 97331 is not active and quest 97331 is not completed
  label: zimmixOffer
  optional
  goto "Stranglethorn Vale" 23.46 12.79 radius=20 optional
  note: For the Wharfmaster follow-up, clear the path first and accept manually. Stay with Zimmix.

step "Follow Zimmix out of the ruins. Defend him until you receive credit." when game is forever and quest 97331 is active and quest 97331 is not complete
  label: do97331
  optional
  complete 97331
  note: Follow the goblin once he moves.

step "ACCEPT [Anything of Value] from Thoroughly Scavenged Supplies." when game is forever and level >= 30 and quest 97328 is not active and quest 97328 is not completed and quest 97329 is completed
  label: wreckRetry
  goto "Stranglethorn Vale" 31.62 12.93 radius=20 optional
  accept 97328
  note: If the wreckage has no quest after the key, continue to Rebel Camp.

step "Open the crates in Zul'Kunda for 8 Stolen Shipments." when game is forever and quest 97328 is active and quest 97328 is not complete
  label: shipRetry
  goto "Stranglethorn Vale" 24.98 13.05 radius=20 optional
  collect 277953 count=8 for=97328
  note: Check 25.24, 12.85 and 23.10, 12.50 for extra shipments.

step "TURN IN [Kurzen's Mystery] to Brother Nimetz." when quest 207 is active and quest 207 is complete
  label: give207
  goto "Stranglethorn Vale" 37.83 3.56 radius=20 optional
  turnin 207
  note: Turn in the four legends before heading to the Skullsplitters.

step "ACCEPT [Troll Witchery] from Brother Nimetz." when quest 205 is not active and quest 205 is not completed and quest 207 is completed
  label: get205
  goto "Stranglethorn Vale" 37.83 3.56 radius=20 optional
  accept 205
  note: Pick this up before the Skullsplitter grind.

step "Hunt Skullsplitter Mystics for both quest-starting items." when (game is forever and level >= 35 and quest 95384 is not active and quest 95384 is not completed and item 213127 < 1) or (game is forever and level >= 35 and quest 95385 is not active and quest 95385 is not completed and item 217161 < 1)
  label: find95384
  > Collect Partial Mystical Notes. when game is forever and level >= 35 and quest 95384 is not active and quest 95384 is not completed and item 213127 < 1
  goto "Stranglethorn Vale" 45.92 38.00 radius=20 optional when game is forever and level >= 35 and quest 95384 is not active and quest 95384 is not completed and item 213127 < 1
  collect 213127 count=1 when game is forever and level >= 35 and quest 95384 is not active and quest 95384 is not completed and item 213127 < 1
  note: Check your bags first. Also search 45.00, 38.06 and 47.55, 39.33. Loot tusks and fetishes as you go.
  > Collect Torn Mystical Scroll. when game is forever and level >= 35 and quest 95385 is not active and quest 95385 is not completed and item 217161 < 1
  goto "Stranglethorn Vale" 45.92 38.00 radius=20 optional when game is forever and level >= 35 and quest 95385 is not active and quest 95385 is not completed and item 217161 < 1
  collect 217161 count=1 when game is forever and level >= 35 and quest 95385 is not active and quest 95385 is not completed and item 217161 < 1
  note: Check your bags first. Also search 45.00, 38.06 and 47.55, 39.33. Loot tusks and fetishes as you go.

step "USE the item in your bags to ACCEPT [Partial Mystical Notes]." when game is forever and level >= 35 and quest 95384 is not active and quest 95384 is not completed and item 213127 >= 1
  label: start95384
  use 213127
  accept 95384

step "USE the item in your bags to ACCEPT [Torn Mystical Scroll]." when game is forever and level >= 35 and quest 95385 is not active and quest 95385 is not completed and item 217161 >= 1
  label: start95385
  use 217161
  accept 95385

step "Loot 4 Skullsplitter Fetishes from Mystics and Witch Doctors." when quest 205 is active and quest 205 is not complete
  label: do205
  goto "Stranglethorn Vale" 45.92 38.00 radius=20 optional
  complete 205

step "Finish gathering 18 Skullsplitter Tusks from nearby trolls." when quest 209 is active and quest 209 is not complete
  label: do209
  goto "Stranglethorn Vale" 45.50 37.20 radius=20 optional
  complete 209
  note: Finish with normal Skullsplitter Warriors; loot the earlier Mystics for tusks as well.

step "TURN IN [Reduce, Reuse, Reconcile] to Gnaz Blunderflame." when game is forever and quest 97420 is active and quest 97420 is complete
  label: forever97420turnin
  goto "Stranglethorn Vale" 50.98 35.21 radius=20 optional
  turnin 97420

step "TURN IN [Troll Witchery] to Brother Nimetz." when quest 205 is active and quest 205 is complete
  label: give205
  goto "Stranglethorn Vale" 37.83 3.56 radius=20 optional
  turnin 205
  note: SKIP [Mai'Zoth]. Elite ogre cave.

step "ACCEPT [An Acquaintance in Southshore] from Brother Nimetz." when game is forever and level >= 30 and quest 95786 is not active and quest 95786 is not completed and quest 205 is completed
  label: get95786
  goto "Stranglethorn Vale" 37.83 3.56 radius=20 optional
  accept 95786
  note: Hand the report to Loremaster Dibbs in Southshore at 50.6, 57.1 during Chapter 29. Turn it in manually.

step "Hearth to Booty Bay."
  label: book1220
  goto "Stranglethorn Vale" 27.0 77.3 radius=20
  use 6948
  note: If unavailable, travel back by road and advance this step at the inn. If your home changed, do not use the stone. This step completes when you arrive, whether you hearth or travel.

step "Return to the Booty Bay inn."
  label: bayReturn
  goto "Stranglethorn Vale" 27.0 77.3 radius=20
  note: If still below 40, return to Whiskey Slim and MacKinley at 40 for the Hinterlands and Tanaris deliveries.

step "TURN IN [Investigate the Camp] to Krazek." when quest 201 is active and quest 201 is complete
  label: give201
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  turnin 201

step "TURN IN [Venture Company Mining] to Crank Fizzlebub." when quest 600 is active and quest 600 is complete
  label: book1223
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  turnin 600

step "TURN IN [Skullsplitter Tusks] to Kebok." when quest 209 is active and quest 209 is complete
  label: book1224
  goto "Stranglethorn Vale" 27.0 77.1 radius=20 optional
  turnin 209

step "ACCEPT [Whiskey Slim's Lost Grog] from Whiskey Slim." when level >= 40 and quest 580 is not active and quest 580 is not completed
  label: get580
  goto "Stranglethorn Vale" 27.14 77.45 radius=20 optional
  accept 580
  note: Collect the bottles on the Hinterlands coast in Chapter 29. Return to Whiskey Slim on the Chapter 34 Booty Bay stop.

step "TURN IN [Water Elementals] to Baron Revilgaz." when quest 601 is active and quest 601 is complete
  label: book1226
  goto "Stranglethorn Vale" 27.23 76.87 radius=20 optional
  turnin 601
  note: The follow-up takes you to Dalaran in Alterac.

step "ACCEPT [Magical Analysis] from Baron Revilgaz." when quest 602 is not active and quest 602 is not completed and quest 601 is completed
  label: get602
  optional
  goto "Stranglethorn Vale" 27.23 76.87 radius=20 optional
  accept 602
  note: Carry the bracers for the Dalaran visit in Chapter 29.

step "ACCEPT [Stoley's Debt] from Sea Wolf MacKinley." when level >= 40 and quest 2872 is not active and quest 2872 is not completed
  label: stoleyReturn
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  accept 2872
  note: Carry to Steamwheedle Port in Chapter 27.

step "TURN IN [Some Assembly Required] to Drizzlik." when quest 577 is active and quest 577 is complete
  label: book1225
  goto "Stranglethorn Vale" 28.3 77.6 radius=20 optional
  turnin 577
  note: SKIP [Excelsior]. Elite crocolisk hunt.

step "TURN IN [Partial Mystical Notes] to Dudd Fizzlescroll on the lower level." when game is forever and quest 95384 is active
  label: give95384
  goto "Stranglethorn Vale" 28.20 76.20 radius=20 optional
  turnin 95384

step "TURN IN [Torn Mystical Scroll] to Dudd Fizzlescroll on the lower level." when game is forever and quest 95385 is active
  label: give95385
  goto "Stranglethorn Vale" 28.20 76.20 radius=20 optional
  turnin 95385

step "TURN IN [Returning to Port] to Captain Aransas." when game is forever and quest 97048 is active
  label: give97048
  goto "Stranglethorn Vale" 27.60 76.60 radius=20 optional
  turnin 97048

step "TURN IN [Anything of Value] to Wharfmaster Lozgil." when game is forever and quest 97328 is active and quest 97328 is complete
  label: wharf97328return
  goto "Stranglethorn Vale" 26.35 73.56 radius=20 optional
  turnin 97328

step "TURN IN [Zimmix's Great Escape] to Wharfmaster Lozgil." when game is forever and quest 97331 is active and quest 97331 is complete
  label: wharf97331return
  goto "Stranglethorn Vale" 26.35 73.56 radius=20 optional
  turnin 97331

step "ACCEPT [Twice Misplaced Trust] from Wharfmaster Lozgil." when game is forever and level >= 36 and quest 97328 is completed and quest 97331 is completed and quest 97332 is available and quest 97332 is not active and quest 97332 is not completed
  label: cp12_97332_return
  goto "Stranglethorn Vale" 26.4 73.5 radius=20 optional
  accept 97332
  note: Deliver to Wharfmaster Whizzbuzz during Chapter 26a in Powderfuse Port.

step "Reach level 37 only if the inland quest circuit still leaves a shortfall." when level < 37
  label: cp128_level37_after_inland
  goto "Stranglethorn Vale" 34.40 62.52 radius=20 optional
  grind 37
  note: Only if still below 37 after the inland quest turn-ins. Hunt single normal Elder Mistvale Gorillas; return through the tunnel to Crazz. This is a fallback, not mandatory if already level 37.

step "ACCEPT [The Bloodsail Buccaneers] from First Mate Crazz." when level >= 37 and quest 595 is not active and quest 595 is not completed
  label: cp128_book1147late
  goto "Stranglethorn Vale" 28.1 76.2 radius=20 optional
  accept 595

step "TURN IN [The Bloodsail Buccaneers] to the Bloodsail Correspondence at the cove." when quest 595 is active
  label: cp128_book1151late
  goto "Stranglethorn Vale" 27.28 69.52 radius=20 optional
  turnin 595

step "ACCEPT [The Bloodsail Buccaneers] from the Bloodsail Correspondence." when level >= 37 and quest 597 is not active and quest 597 is not completed and quest 595 is completed
  label: cp128_book1152late
  goto "Stranglethorn Vale" 27.28 69.52 radius=20 optional
  accept 597

step "TURN IN [The Bloodsail Buccaneers] to First Mate Crazz." when quest 597 is active
  label: cp128_book1184
  goto "Stranglethorn Vale" 28.1 76.2 radius=20 optional
  turnin 597

step "ACCEPT [The Bloodsail Buccaneers] from First Mate Crazz." when (quest 599 is not completed and quest 599 is not active) and quest 597 is completed and level >= 37
  label: cp128_book1185
  goto "Stranglethorn Vale" 28.1 76.2 radius=20 optional
  accept 599

step "TURN IN [The Bloodsail Buccaneers] to Fleet Master Seahorn." when quest 599 is active
  label: cp128_book1186
  goto "Stranglethorn Vale" 27.2 77.0 radius=20 optional
  turnin 599

step "ACCEPT [The Bloodsail Buccaneers] from Fleet Master Seahorn." when (quest 604 is not completed and quest 604 is not active) and quest 599 is completed and level >= 37
  label: cp128_book1187
  goto "Stranglethorn Vale" 27.2 77.0 radius=20 optional
  accept 604
  note: Chapter 25 starts the beach objectives. Save the captains for a separate decision.

step "ACCEPT [Up to Snuff] from Deeg." when level >= 37 and quest 587 is not active and quest 587 is not completed and quest 595 is completed
  label: get587
  goto "Stranglethorn Vale" 26.9 77.3 radius=20 optional
  accept 587

step "ACCEPT [The Bloodsail Buccaneers] from Fleet Master Seahorn." when level >= 37 and quest 604 is not active and quest 604 is not completed and quest 599 is completed
  label: get604
  goto "Stranglethorn Vale" 27.2 77.0 radius=20 optional
  accept 604

step "ACCEPT [Keep An Eye Out] from Dizzy One-Eye at the tunnel." when level >= 37 and quest 576 is not active and quest 576 is not completed and quest 595 is completed
  label: get576
  goto "Stranglethorn Vale" 28.59 75.90 radius=20 optional
  accept 576

step "Kill 10 Bloodsail Swashbucklers. Loot every pirate for Snuff and the eye." when quest 604 is active and quest 604 is not complete
  label: book1198
  goto "Stranglethorn Vale" 29.2 82.9 radius=20 optional
  complete 604 objective=1
  note: Check the tables and tents as you clear each camp.

step "Loot the Bloodsail Charts from the beach camp." when quest 604 is active and quest 604 is not complete
  label: book1199
  goto "Stranglethorn Vale" 27.73 83.10 radius=20 optional
  collect 3920 count=1 for=604
  note: Check the other camps at 26.96, 82.50 and 29.59, 80.84 if missing.

step "Loot the Bloodsail Orders from the beach camp." when quest 604 is active and quest 604 is not complete
  label: book1200
  goto "Stranglethorn Vale" 27.73 83.10 radius=20 optional
  collect 3921 count=1 for=604
  note: Check the other camps at 26.96, 82.50 and 29.59, 80.84 if missing.

step "Finish both Bloodsail pirate collections." when (quest 587 is active and quest 587 is not complete) or (quest 576 is active and quest 576 is not complete)
  label: book1201
  > Collect 15 Snuff. when quest 587 is active and quest 587 is not complete
  goto "Stranglethorn Vale" 27.73 83.10 radius=20 optional when quest 587 is active and quest 587 is not complete
  complete 587 when quest 587 is active and quest 587 is not complete
  > Collect Dizzy's Eye. when quest 576 is active and quest 576 is not complete
  goto "Stranglethorn Vale" 27.73 83.10 radius=20 optional when quest 576 is active and quest 576 is not complete
  complete 576 when quest 576 is active and quest 576 is not complete

step "TURN IN [Keep An Eye Out] to Dizzy One-Eye." when quest 576 is active and quest 576 is complete
  label: give576
  goto "Stranglethorn Vale" 28.59 75.90 radius=20 optional
  turnin 576

step "TURN IN [The Bloodsail Buccaneers] to Fleet Master Seahorn." when quest 604 is active and quest 604 is complete
  label: book1202
  goto "Stranglethorn Vale" 27.2 77.0 radius=20 optional
  turnin 604

step "SKIP the three captains unless you can handle level 45 pirates." when quest 604 is completed and quest 608 is not active and quest 608 is not completed
  label: book1203
  optional
  goto "Stranglethorn Vale" 27.2 77.0 radius=20 optional
  note: [The Bloodsail Buccaneers] is optional here. Accept manually for the ship circuit. The scroll is separate.

step "TURN IN [Up to Snuff] to Deeg." when quest 587 is active and quest 587 is complete
  label: book1227
  goto "Stranglethorn Vale" 26.9 77.3 radius=20 optional
  turnin 587

step "Find Cortello's Riddle on the floor aboard a Bloodsail ship." when level >= 35 and quest 624 is not active and quest 624 is not completed and item 4056 < 1
  label: book1206a
  optional
  goto "Stranglethorn Vale" 29.19 88.60 radius=20 optional
  collect 4056 count=1
  note: Optional: skip if the ship crews are unsafe. Check below deck and in the cabin. Try the middle ship at 30.64, 90.17 then the east ship at 33.39, 88.17. If doing the captains, clear each as you search west to east. Avoid them if unsafe. SKIP the elite [Message in a Bottle] rescue on Jaguero Isle.

step "USE the item in your bags to ACCEPT [Cortello's Riddle]." when level >= 35 and quest 624 is not active and quest 624 is not completed and item 4056 >= 1
  label: book1206b
  use 4056
  accept 624

step "Defeat Captain Keelhaul aboard his ship." when quest 608 is active and quest 608 is not complete
  label: book1205
  optional
  goto "Stranglethorn Vale" 29.25 88.33 radius=20 optional
  complete 608 objective=2

step "Defeat Fleet Master Firallon aboard his ship." when quest 608 is active and quest 608 is not complete
  label: book1206
  optional
  goto "Stranglethorn Vale" 30.58 90.63 radius=20 optional
  complete 608 objective=3

step "Defeat Captain Stillwater aboard his ship." when quest 608 is active and quest 608 is not complete
  label: book1204
  optional
  goto "Stranglethorn Vale" 32.87 88.20 radius=20 optional
  complete 608 objective=1

step "TURN IN [The Bloodsail Buccaneers] to Fleet Master Seahorn." when quest 608 is active and quest 608 is complete
  label: book1207
  goto "Stranglethorn Vale" 27.2 77.0 radius=20 optional
  turnin 608

step "ACCEPT [Zanzil's Secret] from Crank Fizzlebub." when level >= 35 and quest 621 is not active and quest 621 is not completed
  label: book1195
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  accept 621
  note: SKIP [Stranglethorn Fever] at Fin Fizracket if offered. The summon triggers several waves.

step "ACCEPT [Voodoo Dues] from Sea Wolf MacKinley." when quest 609 is not active and quest 609 is not completed and quest 607 is completed
  label: get609
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  accept 609

step "ACCEPT [Skullsplitter Tusks] from Kebok." when level >= 37 and quest 209 is not active and quest 209 is not completed and quest 189 is completed
  label: cp128_tusks_accept
  goto "Stranglethorn Vale" 27.0 77.1 radius=20 optional
  accept 209

step "Leave Booty Bay through the tunnel for the Skullsplitter camps." when quest 209 is active and quest 209 is not complete
  label: cp128_tusks_road
  goto "Stranglethorn Vale" 28.59 75.90 radius=20
  note: Follow the northbound main road. Stay clear of the Horde settlement at Grom'gol.

step "Follow the main road past the southern jungle." when quest 209 is active and quest 209 is not complete
  label: cp128_tusks_roadmid
  goto "Stranglethorn Vale" 33.5 52.0 radius=20

step "Follow the southern main road north past Mistvale." when quest 209 is active and quest 209 is not complete
  label: cp128_tusks_road2
  goto "Stranglethorn Vale" 39.0 42.0 radius=20
  note: Keep on the main road and avoid Grom'gol.

step "Finish gathering 18 Skullsplitter Tusks from nearby trolls." when quest 209 is active and quest 209 is not complete
  label: cp128_tusks_hunt
  goto "Stranglethorn Vale" 45.50 37.20 radius=20 optional
  complete 209
  note: Hunt normal Skullsplitter Warriors or Mystics singly, avoiding the higher-level witch doctors and named elites. Continue south toward the Zanzil ruins afterward.

step "Kill Jon-Jon the Crow for Jon-Jon's Golden Spyglass." when quest 609 is active and quest 609 is not complete
  label: loot3925
  goto "Stranglethorn Vale" 34.92 51.84 radius=20 optional
  collect 3925 count=1 for=609
  note: Loot Zanzil's Mixture from the undead as you clear the ruins.

step "Kill Maury Club Foot Wilkins for Maury's Clubbed Foot." when quest 609 is active and quest 609 is not complete
  label: loot3924
  goto "Stranglethorn Vale" 35.25 51.26 radius=20 optional
  collect 3924 count=1 for=609
  note: Loot Zanzil's Mixture from the undead as you clear the ruins.

step "Kill Chucky Ten Thumbs for Chucky's Huge Ring." when quest 609 is active and quest 609 is not complete
  label: grouped_book1212
  goto "Stranglethorn Vale" 40.00 58.24 radius=20 optional
  collect 3926 count=1 for=609
  note: Loot Zanzil's Mixture from the undead as you clear the ruins.

step "Finish collecting 12 Zanzil's Mixture from Zanzil's followers." when quest 621 is active and quest 621 is not complete
  label: do621
  goto "Stranglethorn Vale" 40.00 58.24 radius=20 optional
  complete 621

step "TURN IN [Skullsplitter Tusks] to Kebok." when quest 209 is active and quest 209 is complete
  label: cp128_tusks_turnin
  goto "Stranglethorn Vale" 27.0 77.1 radius=20 optional
  turnin 209

step "TURN IN [Voodoo Dues] to Sea Wolf MacKinley." when quest 609 is active and quest 609 is complete
  label: book1222
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  turnin 609
  note: SKIP [Cracking Maury's Foot]. The key comes from elite ogres.

step "TURN IN [Zanzil's Secret] to Crank Fizzlebub." when quest 621 is active and quest 621 is complete
  label: book1221
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  turnin 621

step "Leave [Zanzil's Mixture and a Fool's Stout] for the direct delivery trip in Chapter 31." when quest 621 is completed and quest 1119 is not active and quest 1119 is not completed
  label: book1209
  optional
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  note: The two-hour timer can run out during the next chapters. Take it only for a direct trip to Kravel in the Shimmering Flats.

step "ACCEPT [Akiris by the Bundle] from Privateer Bloads." when level >= 38 and quest 617 is not active and quest 617 is not completed and quest 623 is not active and quest 623 is not completed
  label: get617
  goto "Stranglethorn Vale" 26.76 76.38 radius=20 optional
  accept 617
  note: Collect the reeds after the pirate ships and Zanzil ruins.

step "Kill Naga Explorers along the northwest shore for 10 Bundles of Akiris Reed." when quest 617 is active and quest 617 is not complete
  label: do617
  goto "Stranglethorn Vale" 27.94 61.57 radius=20 optional
  complete 617
  note: Stay clear of Mok'rash. SKIP [The Monogrammed Sash] from this elite giant.

step "TURN IN [Akiris by the Bundle] to Privateer Bloads." when quest 617 is active and quest 617 is complete
  label: give617
  goto "Stranglethorn Vale" 26.76 76.38 radius=20 optional
  turnin 617

step "ACCEPT [Akiris by the Bundle] from Privateer Bloads." when level >= 38 and quest 623 is not active and quest 623 is not completed and quest 617 is completed
  label: get623
  goto "Stranglethorn Vale" 26.76 76.38 radius=20 optional
  accept 623
  note: Carry the bundle to Privateer Groy in Theramore, Chapter 27.

step "Continue to the Swamp quests; collect Akiris reeds on the later Booty Bay stop." when level < 38 and quest 617 is not active and quest 617 is not completed and quest 623 is not active and quest 623 is not completed
  label: cp12_reeds38_after_quests
  note: Do not grind here. Chapter 27 recovers the reed quest before sailing to Theramore if you could not accept it yet.

step "ACCEPT [Akiris by the Bundle] from Privateer Bloads." when level >= 38 and quest 617 is not active and quest 617 is not completed and quest 623 is not active and quest 623 is not completed
  label: cp12_reeds_pickup
  goto "Stranglethorn Vale" 26.76 76.38 radius=20 optional
  accept 617
  note: Collect the reeds after the pirate ships and Zanzil ruins.

step "Kill Naga Explorers along the northwest shore for 10 Bundles of Akiris Reed." when quest 617 is active and quest 617 is not complete
  label: cp12_reeds_hunt
  goto "Stranglethorn Vale" 27.94 61.57 radius=20 optional
  complete 617
  note: Stay clear of Mok'rash. SKIP [The Monogrammed Sash] from this elite giant.

step "TURN IN [Akiris by the Bundle] to Privateer Bloads." when quest 617 is active and quest 617 is complete
  label: cp12_reeds_turnin
  goto "Stranglethorn Vale" 26.76 76.38 radius=20 optional
  turnin 617

step "ACCEPT [Akiris by the Bundle] from Privateer Bloads." when level >= 38 and quest 623 is not active and quest 623 is not completed and quest 617 is completed
  label: cp12_reeds_delivery_pickup
  goto "Stranglethorn Vale" 26.76 76.38 radius=20 optional
  accept 623
  note: Carry the bundle to Privateer Groy in Theramore, Chapter 27.

step "ACCEPT [Whiskey Slim's Lost Grog] from Whiskey Slim." when level >= 40 and quest 580 is not active and quest 580 is not completed
  label: cp128_get580
  goto "Stranglethorn Vale" 27.14 77.45 radius=20 optional
  accept 580
  note: Collect the bottles on the Hinterlands coast in Chapter 29. Return to Whiskey Slim on the Chapter 34 Booty Bay stop.

step "ACCEPT [Stoley's Debt] from Sea Wolf MacKinley." when level >= 40 and quest 2872 is not active and quest 2872 is not completed
  label: cp128_stoleyReturn
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  accept 2872
  note: Carry to Steamwheedle Port in Chapter 27.

step "Go up to the Alliance flight master above the inn."
  label: taxiBay
  goto "Stranglethorn Vale" 27.5 77.8 radius=20

step "Speak to Gyll for the Mage Quarter visit." when zone is "Stranglethorn Vale" and ((level >= 38 and quest 1448 is not active and quest 1448 is not completed) or (level >= 37 and quest 1363 is not active and quest 1363 is not completed and quest 1364 is not active and quest 1364 is not completed) or quest 1363 is active or (quest 1363 is completed and quest 1364 is not active and quest 1364 is not completed) or (level >= 40 and quest 1477 is not active and quest 1477 is not completed and quest 1395 is not active and quest 1395 is not completed))
  label: spf14_sw_origin
  goto "Stranglethorn Vale" 27.5 77.8 radius=20

step "Fly to Stormwind for the Darkshire and Nethergarde deliveries."
  label: spf14_sw_fly
  requires: spf14_sw_origin
  fly "Stormwind City" when zone is not "Stormwind City"
  enter "Stormwind City"

step "ACCEPT [Vital Supplies] from High Sorcerer Andromath." when zone is "Stormwind City" and level >= 40 and quest 1477 is not active and quest 1477 is not completed and quest 1395 is not active and quest 1395 is not completed
  label: spf14_25_1477
  goto "Stormwind City" 48.71 87.64 radius=20 optional when game is forever
  goto "Stormwind City" 37.5 81.7 radius=20 optional when game is classic
  accept 1477
  note: Climb the Mage Quarter tower and pass through the portal into the Sanctum. Speak to Sorigal the next time you visit Darkshire.

step "ACCEPT [Mazen's Behest] from Mazen Mac’Nadir." when zone is "Stormwind City" and level >= 37 and quest 1363 is not active and quest 1363 is not completed and quest 1364 is not active and quest 1364 is not completed
  label: spf14_25_1363
  goto "Stormwind City" 51.79 74.26 radius=20 optional when game is forever
  goto "Stormwind City" 41.5 64.4 radius=20 optional when game is classic
  accept 1363
  note: Find him inside the academy by the Mage Quarter canal.

step "TURN IN [Mazen's Behest] to Acolyte Dellis." when zone is "Stormwind City" and quest 1363 is active
  label: spf14_25_dellis
  goto "Stormwind City" 51.39 73.83 radius=20 optional when game is forever
  goto "Stormwind City" 41.0 63.8 radius=20 optional when game is classic
  turnin 1363

step "TURN IN [Retrieval for Mauren] to Collin Mauren." when zone is "Stormwind City" and quest 1078 is active and quest 1078 is complete
  label: spf16_t1078
  goto "Stormwind City" 53.03 86.65 radius=20 optional when game is forever
  goto "Stormwind City" 43.1 80.4 radius=20 optional when game is classic
  turnin 1078

step "TURN IN [Packaged Pristine Pelts] to Kimberly Grant." when game is forever and zone is "Stormwind City" and quest 98156 is active
  label: cp11_98156_early
  goto "Stormwind City" 37.8 64.8 radius=20 optional
  turnin 98156
  note: Check the quest marker for the exact doorway.

step "TURN IN [A Friend of the Family] to Highlord Bolvar Fordragon if still carrying the Menethil Statuette." when game is forever and zone is "Stormwind City" and quest 98190 is active
  label: cp48_98190_recovery
  goto "Stormwind City" 80.2 38.4 radius=20 optional
  turnin 98190
  note: Recovery for characters who accepted this in the later Wetlands visit.

step "ACCEPT [Brother Anton] from Brother Crowley." when zone is "Stormwind City" and level >= 34 and quest 6141 is not active and quest 6141 is not completed and quest 261 is not active and quest 261 is not completed and quest 1052 is not active and quest 1052 is not completed
  label: spf15_crowley
  goto "Stormwind City" 52.63 43.18 radius=20 optional when game is forever
  goto "Stormwind City" 42.6 24.2 radius=20 optional when game is classic
  accept 6141
  note: Look inside the Cathedral of Light. Anton is upstairs at the Nijel’s Point inn.

step "ACCEPT [Mazen's Behest] from Acolyte Dellis." when zone is "Stormwind City" and level >= 37 and quest 1363 is completed and quest 1364 is not active and quest 1364 is not completed
  label: spf14_25_1364
  goto "Stormwind City" 51.39 73.83 radius=20 optional when game is forever
  goto "Stormwind City" 41.0 63.8 radius=20 optional when game is classic
  accept 1364

step "ACCEPT [In Search of the Temple] from Brohann Caskbelly." when zone is "Stormwind City" and level >= 38 and quest 1448 is not active and quest 1448 is not completed
  label: cp13_1448_accept
  goto "Stormwind City" 64.33 20.63 radius=20 optional when game is classic
  goto "Stormwind City" 69.46 40.42 radius=20 optional when game is forever
  accept 1448
  note: The objective is exterior discovery, not a dungeon clear. Deliver on the Chapter 27 Stormwind visit.

step "Fly to Darkshire."
  label: book1228
  goto "Stormwind City" 70.8 72.5 radius=20 optional when game is forever and zone is "Stormwind City"
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic and zone is "Stormwind City"
  fly "Darkshire" when zone is not "Duskwood"
  enter "Duskwood"
  note: If the flight is unavailable, take the north road to Duskwood and continue east to Darkshire.

step "Arrive in Duskwood."
  label: darkshireLand
  enter "Duskwood"

step "TURN IN [Vital Supplies] to Watchmaster Sorigal." when zone is "Duskwood" and quest 1477 is active
  label: spf14_25_sorigal
  goto "Duskwood" 75.77 46.16 radius=20 optional
  turnin 1477
  note: Leave [Supplies for Nethergarde] for the direct delivery in Chapter 34. Its crate expires during long stops.

step "TURN IN [The Caravan Road] to Clerk Daltry." when quest 1041 is active
  label: spf16_t1041
  goto "Duskwood" 72.53 46.88 radius=20 optional
  turnin 1041

step "ACCEPT [The Carevin Family] from Clerk Daltry." when level >= 25 and quest 1041 is completed and quest 1042 is not active and quest 1042 is not completed
  label: spf16_a1042
  goto "Duskwood" 72.53 46.88 radius=20 optional
  accept 1042

step "TURN IN [The Carevin Family] to Jonathan Carevin." when quest 1042 is active
  label: spf16_t1042
  goto "Duskwood" 75.33 49.02 radius=20 optional
  turnin 1042

step "ACCEPT [The Scythe of Elune] from Jonathan Carevin." when level >= 25 and quest 1042 is completed and quest 1043 is not active and quest 1043 is not completed
  label: spf16_a1043
  goto "Duskwood" 75.33 49.02 radius=20 optional
  accept 1043

step "Follow the south road to the approach to Roland’s Doom." when quest 1043 is active and quest 1043 is not complete
  label: spf16_scythe_mouth
  goto "Duskwood" 73.0 74.0 radius=20
  note: Leave Darkshire by the south road. Follow the quarry track to the mine tunnel.

step "Follow the mine tunnel down to the Mound of Dirt." when quest 1043 is active and quest 1043 is not complete
  label: spf16_scythe_mound
  goto "Duskwood" 73.67 79.08 radius=20 optional
  complete 1043 objective=1
  > Search the Mound of Dirt at the back of the mine.

step "Retrace the tunnel to daylight and return north to Darkshire." when quest 1043 is active and quest 1043 is complete
  label: spf16_scythe_exit
  goto "Duskwood" 73.0 74.0 radius=20

step "TURN IN [The Scythe of Elune] to Jonathan Carevin." when quest 1043 is active and quest 1043 is complete
  label: spf16_t1043
  goto "Duskwood" 75.33 49.02 radius=20 optional
  turnin 1043

step "ACCEPT [Answered Questions] from Jonathan Carevin." when level >= 25 and quest 1043 is completed and quest 1044 is not active and quest 1044 is not completed
  label: spf16_a1044
  goto "Duskwood" 75.33 49.02 radius=20 optional
  accept 1044

step "Follow the road east out of Darkshire into Deadwind Pass."
  label: deadwind
  enter "Deadwind Pass"
  note: Stay on the main road through the pass.

step "Cross the bridge and take the eastern road into the Swamp of Sorrows."
  label: swampEntry
  enter "Swamp of Sorrows"
  note: Avoid the southern road to Karazhan.

step "Keep east along the road toward Watcher Biggs."
  label: book1229
  goto "Swamp of Sorrows" 5.0 60.0 radius=20
  note: Look for Scattered Crates near Lost Ones. Keep a bundle of Lost Supplies for Nethergarde.

step "Gather Dream Dust from whelps in the western swamp." when quest 1116 is active and quest 1116 is not complete
  label: spf16_dreamdust
  goto "Swamp of Sorrows" 13.91 59.36 radius=20 optional
  complete 1116 objective=1
  > Loot 10 Specks of Dream Dust from Dreaming and Adolescent Whelps.
  note: Sweep south along the western foothills toward 15.28, 66.58. Return to the road for Watcher Biggs.

step "ACCEPT [Encroaching Wildlife] from Watcher Biggs." when quest 1396 is not active and quest 1396 is not completed
  label: book1230
  goto "Swamp of Sorrows" 26.70 59.80 radius=20 optional
  accept 1396
  note: Kill Sorrow Spinners, Swamp Jaguars and Young Sawtooth Crocolisks on sight. Watch for Scattered Crates along the way.

step "Recover Khadgar’s essays in Misty Valley." when quest 1364 is active and quest 1364 is not complete
  label: spf14_25_essays
  waypoint "Swamp of Sorrows" 23.16 49.05 radius=20
  waypoint "Swamp of Sorrows" 22.07 49.05 radius=20
  waypoint "Swamp of Sorrows" 20.25 46.32 radius=20
  waypoint "Swamp of Sorrows" 19.53 45.78 radius=20
  waypoint "Swamp of Sorrows" 16.98 41.96 radius=20
  waypoint "Swamp of Sorrows" 16.26 41.96 radius=20
  goto "Swamp of Sorrows" 15.76 40.78 radius=20 optional
  complete 1364
  note: Work northwest from Biggs, killing his wildlife along the way. Loot Swampwalkers, Swampwalker Elders and Tangled Horrors until the essays drop.

step "TURN IN [Cortello's Riddle] to A Soggy Scroll beneath the bridge." when quest 624 is active
  label: book1232
  goto "Swamp of Sorrows" 22.87 48.19 radius=20 optional
  turnin 624

step "ACCEPT [Cortello's Riddle] from A Soggy Scroll beneath the bridge." when quest 625 is not active and quest 625 is not completed and quest 624 is completed
  label: book1233
  goto "Swamp of Sorrows" 22.87 48.19 radius=20 optional
  accept 625
  note: Carry the riddle to the Musty Scroll in Dustwallow Marsh during Chapter 27.
  > SKIP [This Light of Mine] (ambush escort). If accepted manually, stay with Father Tuttle to the Harborage. when game is forever and quest 93585 is not active and quest 93585 is not completed

step "Protect Father Tuttle all the way to the Harborage." when game is forever and quest 93585 is active and quest 93585 is not complete
  label: do93585
  optional
  goto "Swamp of Sorrows" 26.00 31.40 radius=20 optional
  complete 93585

step "TURN IN [This Light of Mine] to Magtoor." when game is forever and quest 93585 is active and quest 93585 is complete
  label: give93585
  goto "Swamp of Sorrows" 26.00 31.40 radius=20 optional
  turnin 93585

step "ACCEPT [Draenethyst Crystals] from Magtoor." when quest 1389 is not active and quest 1389 is not completed
  label: book1231
  goto "Swamp of Sorrows" 26.00 31.40 radius=20 optional
  accept 1389

step "ACCEPT [Blood of My Blood] from Karana at the Harborage." when game is forever and level >= 30 and quest 93429 is not active and quest 93429 is not completed
  label: get93429
  goto "Swamp of Sorrows" 24.72 32.64 radius=20 optional
  accept 93429
  note: Look near Magtoor if Karana has moved.

step "ACCEPT [Taking the Bait Back] from Pelluk." when game is forever and level >= 30 and quest 93430 is not active and quest 93430 is not completed
  label: forever93430accept
  goto "Swamp of Sorrows" 26.51 30.35 radius=20 optional
  accept 93430

step "Finish killing 8 Young Sawtooth Crocolisks." when quest 1396 is active and quest 1396 is not complete
  label: book1234
  goto "Swamp of Sorrows" 29.8 37.3 radius=20 optional
  complete 1396 objective="Young Sawtooth Crocolisk"

step "Finish killing 10 Swamp Jaguars." when quest 1396 is active and quest 1396 is not complete
  label: book1236
  goto "Swamp of Sorrows" 37.4 35.7 radius=20 optional
  complete 1396 objective="Swamp Jaguar"

step "Finish killing 10 Sorrow Spinners." when quest 1396 is active and quest 1396 is not complete
  label: book1235
  goto "Swamp of Sorrows" 27.0 47.7 radius=20 optional
  complete 1396 objective="Sorrow Spinner"

step "TURN IN [Encroaching Wildlife] to Watcher Biggs." when quest 1396 is active and quest 1396 is complete
  label: book1237
  goto "Swamp of Sorrows" 26.70 59.80 radius=20 optional
  turnin 1396

step "ACCEPT [The Lost Caravan] from Watcher Biggs." when quest 1421 is not active and quest 1421 is not completed and quest 1396 is completed
  label: book1238
  goto "Swamp of Sorrows" 26.70 59.80 radius=20 optional
  accept 1421

step "Head northeast into the marsh. Keep north of Stonard."
  label: marshNorth
  goto "Swamp of Sorrows" 37.09 36.16 radius=20
  note: Loot a Scattered Crate for Lost Supplies if you see one. Watch for Noboru on patrol.

step "Follow the water east toward the Lost One camps."
  label: marshEast
  goto "Swamp of Sorrows" 54.39 30.59 radius=20
  note: Loot crystals and kill Lost Ones as you approach.

step "Loot Lost Supplies from a Scattered Crate." when level >= 30 and quest 1423 is not active and quest 1423 is not completed
  label: find1423
  goto "Swamp of Sorrows" 60.01 21.72 radius=20 optional
  collect 6172 count=1
  note: Check 62.27, 22.50 or 64.89, 20.44 as well. Keep one for Quartermaster Lungertz.

step "USE the item in your bags to ACCEPT [The Lost Supplies]." when level >= 30 and quest 1423 is not active and quest 1423 is not completed
  label: start1423
  use 6172
  accept 1423

step "Kill Ongeku by the cauldron and loot the Draenethyst Shard." when quest 1373 is active and quest 1373 is not complete
  label: book1239a
  goto "Swamp of Sorrows" 65.07 21.97 radius=20 optional
  collect 6190 count=1 for=1373
  complete 1373 when game is forever
  note: Carry it to Uthek in Desolace during Chapter 27a.

step "Complete the Fallow Sanctuary crystal and Lost One objectives." when (quest 1389 is active and quest 1389 is not complete) or (game is forever and quest 93429 is active and quest 93429 is not complete)
  label: book1242
  > Gather 6 Draenethyst Crystals. when quest 1389 is active and quest 1389 is not complete
  goto "Swamp of Sorrows" 64.76 22.70 radius=20 optional when quest 1389 is active and quest 1389 is not complete
  complete 1389 when quest 1389 is active and quest 1389 is not complete
  note: Check the approach at 60.17, 22.18 and 62.31, 23.57 for more crystals.
  > Kill 10 Lost Ones. when game is forever and quest 93429 is active and quest 93429 is not complete
  goto "Swamp of Sorrows" 64.76 22.70 radius=20 optional when game is forever and quest 93429 is active and quest 93429 is not complete
  complete 93429 when game is forever and quest 93429 is active and quest 93429 is not complete
  note: Hunters, Seers, Muckdwellers and Riftseekers count.
  > SKIP [Galen's Escape] (ambush escort). If accepted manually, clear the camp first. when quest 1393 is not active and quest 1393 is not completed

step "Loot the Mages' Reagents from the Caravan Chest." when quest 1421 is active and quest 1421 is not complete
  label: book1239
  goto "Swamp of Sorrows" 64.46 18.30 radius=20 optional
  complete 1421

step "Stay with Galen until his escape is complete." when quest 1393 is active and quest 1393 is not complete
  label: do1393
  optional
  goto "Swamp of Sorrows" 47.81 39.76 radius=20 optional
  complete 1393
  note: Follow Galen. The pin marks his strongbox after the escort.

step "TURN IN [Galen's Escape] to Galen's Strongbox." when quest 1393 is active and quest 1393 is complete
  label: book1241
  goto "Swamp of Sorrows" 47.81 39.76 radius=20 optional
  turnin 1393

step "Kill Lost One Fishermen along the westbound stream until the Lucky Lure drops." when game is forever and quest 93430 is active and quest 93430 is not complete
  label: forever93430objective
  goto "Swamp of Sorrows" 59.95 28.19 radius=20 optional
  collect 258530 count=1 for=93430
  note: Work west through 56.58, 30.73 and 50.59, 32.33 to 44.03, 31.34. Watch for Noboru.

step "Find Noboru the Cudgel and loot his cudgel." when level >= 29 and quest 1392 is not active and quest 1392 is not completed
  label: book1243
  goto "Swamp of Sorrows" 55.70 34.37 radius=20 optional
  collect 6196 count=1
  note: Patrols with two guards north of Stonard. Check toward 48, 41 and wait for his patrol if needed.

step "USE the item in your bags to ACCEPT [Noboru the Cudgel]." when level >= 29 and quest 1392 is not active and quest 1392 is not completed
  label: book1244
  use 6196
  accept 1392

step "TURN IN [Taking the Bait Back] to Pelluk." when game is forever and quest 93430 is active and quest 93430 is complete
  label: forever93430turnin
  goto "Swamp of Sorrows" 26.51 30.35 radius=20 optional
  turnin 93430

step "TURN IN [Draenethyst Crystals] to Magtoor." when quest 1389 is active and quest 1389 is complete
  label: book1247
  goto "Swamp of Sorrows" 26.00 31.40 radius=20 optional
  turnin 1389

step "ACCEPT [The Visiting Mage] from Magtoor." when game is forever and level >= 30 and quest 93464 is not active and quest 93464 is not completed and quest 1389 is completed
  label: get93464
  goto "Swamp of Sorrows" 26.00 31.40 radius=20 optional
  accept 93464
  note: Carry to Azore Aldamort in Desolace during Chapter 27a.

step "TURN IN [Noboru the Cudgel] to Magtoor." when quest 1392 is active
  label: book1248
  goto "Swamp of Sorrows" 26.00 31.40 radius=20 optional
  turnin 1392

step "TURN IN [Blood of My Blood] to Karana." when game is forever and quest 93429 is active and quest 93429 is complete
  label: give93429
  goto "Swamp of Sorrows" 24.72 32.64 radius=20 optional
  turnin 93429

step "TURN IN [The Lost Caravan] to Watcher Biggs." when quest 1421 is active and quest 1421 is complete
  label: book1245
  goto "Swamp of Sorrows" 26.70 59.80 radius=20 optional
  turnin 1421

step "ACCEPT [Driftwood] from Watcher Biggs." when quest 1398 is not active and quest 1398 is not completed and quest 1421 is completed
  label: book1246
  goto "Swamp of Sorrows" 26.70 59.80 radius=20 optional
  accept 1398

step "Head north of the Stonard guards." when (quest 1398 is active and quest 1398 is not complete) or (quest 1258 is active and quest 1258 is not complete) or (quest 1448 is active and quest 1448 is not complete)
  label: strand0
  goto "Swamp of Sorrows" 43.29 33.26 radius=20

step "Follow the stream east along the north side of the lake." when (quest 1398 is active and quest 1398 is not complete) or (quest 1258 is active and quest 1258 is not complete) or (quest 1448 is active and quest 1448 is not complete)
  label: strand1
  goto "Swamp of Sorrows" 59.95 28.19 radius=20

step "Swim to the outer temple ruins for discovery credit." when quest 1448 is active and quest 1448 is not complete
  label: a25_brohann_lake
  goto "Swamp of Sorrows" 66.1 45.9 radius=20 optional
  complete 1448 objective=1
  > Locate the Temple of Atal'Hakkar.
  note: From the north bank swim to the outside of the ruin. Return to the north bank after the quest updates.

step "Keep north of the temple lake and avoid dragonkin." when (quest 1398 is active and quest 1398 is not complete) or (quest 1258 is active and quest 1258 is not complete)
  label: strand2
  goto "Swamp of Sorrows" 75.0 24.0 radius=20

step "Follow Misty Reed Strand south. Gather driftwood and crawler legs as you go." when (quest 1398 is active and quest 1398 is not complete) or (quest 1258 is active and quest 1258 is not complete)
  label: strand3
  goto "Swamp of Sorrows" 90.0 34.0 radius=20

step "Gather 8 pieces of Sundried Driftwood along the beach." when quest 1398 is active and quest 1398 is not complete
  label: grouped_book1249
  goto "Swamp of Sorrows" 91.9 69.1 radius=20 optional
  complete 1398
  note: Kill crawlers while gathering if carrying [... and Bugs].

step "Finish collecting 12 Pristine Crawler Legs from Silt Crawlers and Monstrous Crawlers." when quest 1258 is active and quest 1258 is not complete
  label: do1258
  goto "Swamp of Sorrows" 91.9 69.1 radius=20 optional
  complete 1258
  note: Deliver to Morgan Stern in Theramore during Chapter 27.

step "Return north along the beach." when (quest 1398 is active and quest 1398 is complete) or (quest 1258 is active and quest 1258 is complete and quest 1398 is not completed)
  label: strandBack0
  requires: strand0
  goto "Swamp of Sorrows" 90.0 34.0 radius=20

step "Turn west above the temple lake." when (quest 1398 is active and quest 1398 is complete) or (quest 1258 is active and quest 1258 is complete and quest 1398 is not completed)
  label: strandBack1
  requires: strand0
  goto "Swamp of Sorrows" 75.0 24.0 radius=20

step "Follow the stream back toward the Harborage." when (quest 1398 is active and quest 1398 is complete) or (quest 1258 is active and quest 1258 is complete and quest 1398 is not completed) or (quest 1448 is active and quest 1448 is complete)
  label: strandBack2
  requires: strand0
  goto "Swamp of Sorrows" 59.95 28.19 radius=20

step "Stay north of Stonard before turning southwest to Biggs." when (quest 1398 is active and quest 1398 is complete) or (quest 1258 is active and quest 1258 is complete and quest 1398 is not completed) or (quest 1448 is active and quest 1448 is complete)
  label: strandBack3
  requires: strand0
  goto "Swamp of Sorrows" 43.29 33.26 radius=20

step "TURN IN [Driftwood] to Watcher Biggs." when quest 1398 is active and quest 1398 is complete
  label: book1250
  goto "Swamp of Sorrows" 26.70 59.80 radius=20 optional
  turnin 1398

step "ACCEPT [Deliver the Shipment] from Watcher Biggs." when quest 1425 is not active and quest 1425 is not completed and quest 1398 is completed
  label: book1251
  goto "Swamp of Sorrows" 26.70 59.80 radius=20 optional
  accept 1425
  note: Also listed as [Deliver the First Shipment] on Forever.

step "ACCEPT [Deliver the Second Shipment] from Watcher Biggs." when game is forever and quest 1398 is completed and level >= 36 and quest 94929 is not active and quest 94929 is not completed
  label: spf15_second_shipment
  goto "Swamp of Sorrows" 26.75 59.81 radius=20 optional
  accept 94929
  note: Keep the Riverglades shipment for Demar Brant. The first shipment goes to Nethergarde.

step "Follow the southern road through the pass into the Blasted Lands."
  label: southRoad
  enter "Blasted Lands"
  note: Keep west of Stonard and turn south at the Blasted Lands junction.

step "Take the eastern fork and enter Nethergarde Keep."
  label: book1252
  goto "Blasted Lands" 66.0 22.0 radius=20

step "TURN IN [Supplies for Nethergarde] to Quartermaster Lungertz if the crate is still valid." when quest 1395 is active and item 6091 >= 1
  label: cp13_1395_carried
  goto "Blasted Lands" 66.5 21.4 radius=20 optional
  turnin 1395
  note: The timed delivery takes priority over other keep transactions. Chapter 34 retains the planned direct pickup if not yet completed.

step "TURN IN [The Lost Supplies] to Quartermaster Lungertz." when quest 1423 is active
  label: give1423
  goto "Blasted Lands" 66.5 21.4 radius=20 optional
  turnin 1423

step "TURN IN [Mazen's Behest] to Watcher Mahar Ba." when quest 1364 is active and quest 1364 is complete
  label: spf14_25_mahar
  goto "Blasted Lands" 67.65 19.18 radius=20 optional
  turnin 1364

step "TURN IN [Deliver the Shipment] to Quartermaster Lungertz in the keep." when quest 1425 is active
  label: book1254
  goto "Blasted Lands" 66.5 21.4 radius=20 optional
  turnin 1425

step "Learn the Nethergarde Keep flight path from Alexandra Constantine."
  label: book1253
  goto "Blasted Lands" 65.5 24.3 radius=20 optional
  taxi "Nethergarde Keep"

step "Stay at Alexandra for the Chapter 26 flight to Ironforge."
  label: handoff25
  goto "Blasted Lands" 65.5 24.3 radius=20
]])
