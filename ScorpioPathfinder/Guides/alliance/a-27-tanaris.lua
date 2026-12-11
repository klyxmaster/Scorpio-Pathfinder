ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 95296 "Shipping and Handling"
  quest 94893 "Delivering Closure"
  quest 95383 "Shipping and Handling"
  quest 95312 "Coming to Collect"
  quest 95321 "Tazzik's Dues"
  quest 95472 "Consolation Prize"
  quest 3022 "Handle With Care"
  quest 2864 "Tran'rek"
  quest 623 "Akiris by the Bundle"
  quest 1114 "Delivery to the Gnomes"
  quest 1186 "The Eighteenth Pilot"
  quest 351 "Find OOX-17/TN!"
  quest 2874 "Deliver to MacKinley"
  quest 2882 "Cuergo's Gold"
  quest 2876 "Ship Schedules"
  quest 82 "Noxious Lair Investigation"
  quest 626 "Cortello's Riddle"
  quest 625 "Cortello's Riddle"
  quest 1258 "... and Bugs"
  quest 93443 "Lost Shipping Crate"
  quest 94841 "Lost Shipping Crate"
  quest 95144 "Overseas Delivery"
  quest 95219 "From Port to Port"
  quest 95294 "Smuggler's Bargain"
  quest 97530 "Dunemaul Dues"
  quest 97536 "Gnomish Garbage"
  quest 98166 "Your First Horse"
  quest 98233 "Sword in the Slime"
  zone 2548 "Riverglades"
  zone 1453 "Stormwind City"
  zone 1441 "Thousand Needles"
  zone 1445 "Dustwallow Marsh"
  zone 1432 "Loch Modan"
  zone 1446 "Tanaris"
  zone 1437 "Wetlands"
  quest 992 "Gadgetzan Water Survey"
  quest 1690 "Wastewander Justice"
  quest 1691 "More Wastewander Justice"
  quest 1707 "Water Pouch Bounty"
  quest 2781 "WANTED: Caliph Scorpidsting"
  quest 2872 "Stoley's Debt"
  quest 2873 "Stoley's Shipment"
  quest 2875 "WANTED: Andre Firebeard"
  quest 3520 "Screecher Spirits"
  quest 8365 "Pirate Hats Ahoy!"
  quest 8366 "Southsea Shakedown"

guide a-27-tanaris
title: Chapter 27: Tanaris, Visit 1 (42-45)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 42-45
version: 17
next: a-27a-shendralas
next-classic: a-28-feralas

step "TURN IN [Delivering Closure] to Abigail Lawson in Cathedral Square." when game is forever and quest 94893 is active
  label: spf27_94893_turnin
  goto "Stormwind City" 50.1 51.6 radius=20 optional
  turnin 94893
  note: Deliver the Riverglades package from Chapter 26a before flying to Menethil Harbor.

step "FLY Stormwind to Menethil Harbor." when zone is "Stormwind City"
  label: spf27_fly_sw_menethil
  goto "Stormwind City" 66.3 62.1 radius=20 when game is classic
  goto "Stormwind City" 70.8 72.5 radius=20 when game is forever
  fly "Menethil Harbor"

step "FLY Thelsamar  to  Menethil Harbor (Loch Modan 33.9, 51.0)." when zone is "Loch Modan"
  label: book1298
  goto "Loch Modan" 33.9 51.0 radius=20 optional
  fly "Menethil Harbor"

step "Go to the Theramore boat at Menethil Harbor." when zone is "Wetlands"
  label: book1299
  goto "Wetlands" 5.0 63.5 radius=20

step "Ride the boat to Theramore. Get off at the docks." when zone is "Wetlands"
  label: theramore_cross
  enter "Dustwallow Marsh"

step "TURN IN [Akiris by the Bundle] to Privateer Groy." when quest 623 is active
  label: spf27_623_turnin
  goto "Dustwallow Marsh" 68.84 53.22 radius=20 optional
  note: Groy walks along the Theramore docks.
  turnin 623

step "Learn the Theramore flight path from Baldruc." when game is forever and zone is "Dustwallow Marsh" and taxi "Theramore" is not known
  label: f27_baldruc
  goto "Dustwallow Marsh" 67.5 51.3 radius=20 optional
  taxi "Theramore"

step "ACCEPT [Your First Horse] from Gregor MacVince." when game is forever and level >= 40 and quest 98166 is not active and quest 98166 is not completed and zone is "Dustwallow Marsh" and race is human and quest 97171 is not active and quest 97171 is not completed and quest 99326 is not active and quest 99326 is not completed
  label: f27_get98166
  goto "Dustwallow Marsh" 65.19 51.50 radius=20 optional
  accept 98166
  note: One first horse per character. If Gregor has no offer, choose Next.

step "Inspect the Pinto beside Gregor." when game is forever and quest 98166 is active and quest 98166 is not complete
  label: f27_horse1
  goto "Dustwallow Marsh" 65.20 51.80 radius=20 optional
  complete 98166 objective=1
  > Inspect the Pinto.
  note: Select the horse by name. The Pinto and Chestnut Mare share a map marker.

step "Inspect the Brown Horse beside Gregor." when game is forever and quest 98166 is active and quest 98166 is not complete
  label: f27_horse2
  goto "Dustwallow Marsh" 65.20 51.40 radius=20 optional
  complete 98166 objective=2
  > Inspect the Brown Horse.

step "Inspect the Chestnut Mare beside Gregor." when game is forever and quest 98166 is active and quest 98166 is not complete
  label: f27_horse3
  goto "Dustwallow Marsh" 65.20 51.80 radius=20 optional
  complete 98166 objective=3
  > Inspect the Chestnut Mare.

step "TURN IN [Your First Horse] to Gregor MacVince." when game is forever and quest 98166 is active and quest 98166 is complete
  label: f27_return98166
  goto "Dustwallow Marsh" 65.19 51.50 radius=20 optional
  turnin 98166
  note: Choose the bridle you want before finishing.

step "TURN IN [... and Bugs] to Morgan Stern in Theramore." when quest 1258 is active
  label: book1299a
  goto "Dustwallow Marsh" 66.3 45.5 radius=20 optional
  turnin 1258

step "ACCEPT [Sword in the Slime] from Guard Jameson." when game is forever and level >= 36 and quest 98233 is not active and quest 98233 is not completed and zone is "Dustwallow Marsh"
  label: f27_get98233
  goto "Dustwallow Marsh" 65.60 45.40 radius=20 optional
  accept 98233
  note: SKIP [Elrick, Paladin of the Silver Hand] at the inn. Paladin class quest.

step "Cross the bay and take the gap west of Theramore." when game is forever and quest 98233 is active and quest 98233 is not complete
  label: f27_ooze_gap
  goto "Dustwallow Marsh" 55 51 radius=20
  note: Head south from the gap toward the wreck.

step "Recover Jameson's Training Sword." when game is forever and quest 98233 is active and quest 98233 is not complete
  label: f27_sword
  goto "Dustwallow Marsh" 53.47 53.00 radius=20 optional
  complete 98233 objective=1
  > Loot 1 Jameson's Training Sword.
  note: Hunt Corrosive Swamp Oozes around the wreck until the sword drops.

step "Retrace the gap and cross east to Theramore." when game is forever and quest 98233 is active and quest 98233 is complete
  label: f27_ooze_back
  requires: f27_ooze_gap
  goto "Dustwallow Marsh" 55 51 radius=20

step "TURN IN [Sword in the Slime] to Guard Jameson." when game is forever and quest 98233 is active and quest 98233 is complete
  label: f27_return98233
  goto "Dustwallow Marsh" 65.60 45.40 radius=20 optional
  turnin 98233

step "TURN IN [Cortello's Riddle] at Musty Scroll. [small detour west of the south road]" when quest 625 is active
  label: book1300
  goto "Dustwallow Marsh" 31.1 66.1 radius=20 optional
  turnin 625

step "ACCEPT [Cortello's Riddle] from the Musty Scroll; carry to the Hinterlands." when quest 625 is completed and quest 626 is not completed and quest 626 is not active
  label: book1301
  goto "Dustwallow Marsh" 31.1 66.1 radius=20 optional
  accept 626

step "GO TO the Mirage Raceway in the Shimmering Flats on the way to Tanaris." when (quest 1112 is completed and quest 1114 is not completed) or (quest 1183 is completed and quest 1186 is not completed)
  label: spf27_flats_arrive
  goto "Thousand Needles" 77.79 77.27 radius=20
  note: Follow the route described in the next step as far as the Shimmering Flats. The raceway goblins and gnomes have quick talk quests.

step "ACCEPT [Delivery to the Gnomes] from Kravel Koalbeard." when quest 1112 is completed and quest 1114 is not completed and quest 1114 is not active
  label: spf27_1114_accept
  goto "Thousand Needles" 77.79 77.27 radius=20 optional
  accept 1114

step "TURN IN [Delivery to the Gnomes] to Fizzle Brassbolts." when quest 1114 is active
  label: spf27_1114_turnin
  goto "Thousand Needles" 78.06 77.12 radius=20 optional
  turnin 1114

step "ACCEPT [The Eighteenth Pilot] from Pozzik." when quest 1183 is completed and quest 1186 is not completed and quest 1186 is not active
  label: spf27_1186_accept
  goto "Thousand Needles" 80.18 75.88 radius=20 optional
  accept 1186

step "TURN IN [The Eighteenth Pilot] to Razzeric." when quest 1186 is active
  label: spf27_1186_turnin
  goto "Thousand Needles" 80.33 76.09 radius=20 optional
  turnin 1186
  note: Skip Razzeric's Tweaking; its Seaforium Booster is back in Dustwallow Marsh.

step "GO TO Gadgetzan via the Barrens and Thousand Needles; take the south road through Shimmering Flats."
  label: book1302
  goto "Tanaris" 52.0 28.0 radius=20
  note: Dustwallow has no direct land crossing into Tanaris. Use the road west toward the Barrens and down the Great Lift; avoid Horde guards, or use available Alliance flights.

step "TAKE FP Bera Stonehammer, Gadgetzan (51.0, 29.3)."
  label: book1303
  goto "Tanaris" 51.0 29.3 radius=20 optional
  taxi "Gadgetzan"

step "SET HEARTH Make Gadgetzan your home with Innkeeper Fizzgrimble (52.5, 27.9)."
  label: book1304
  goto "Tanaris" 52.5 27.9 radius=20 optional
  hearth set="Gadgetzan"
  note: Keep Gadgetzan as your home through the next chapter.

step "ACCEPT [Overseas Delivery] from Innkeeper Fizzgrimble." when game is forever and level >= 36 and quest 95144 is not active and quest 95144 is not completed
  label: f27_get95144
  goto "Tanaris" 52.51 27.91 radius=20 optional
  accept 95144
  note: Keep the crate sealed for Friz. If the offer is unavailable after Riverglades, choose Next.

step "TURN IN [Tran'rek] to Tran'rek." when quest 2864 is active
  label: spf27_2864_turnin
  goto "Tanaris" 51.57 26.76 radius=20 optional
  turnin 2864
  note: Leave [Thistleshrub Valley] for the Chapter 31 desert circuit.

step "ACCEPT [Handle With Care] from Curgle Cranklehop. Carry the crate to Rut'theran Village (Chapter 29 Darnassus trip)." when level >= 42 and quest 3022 is not completed and quest 3022 is not active
  label: spf27_3022_accept
  goto "Tanaris" 52.35 26.91 radius=20 optional
  accept 3022

step "ACCEPT [Gnomish Garbage] from Jhordy Lapforge." when game is forever and level >= 40 and quest 97536 is not active and quest 97536 is not completed
  label: f27_get97536
  goto "Tanaris" 52.30 26.89 radius=20 optional
  accept 97536
  note: Keep the crate for the east road after the water survey.

step "TURN IN [Gnomish Garbage] to Jhordy Lapforge." when game is forever and quest 97536 is active and quest 97536 is complete
  label: f27_return97536_early
  goto "Tanaris" 52.30 26.89 radius=20 optional
  turnin 97536

step "ACCEPT [Wastewander Justice] from Chief Engineer Bilgewhizzle." when quest 1690 is not completed and quest 1690 is not active
  label: book1305
  goto "Tanaris" 52.5 28.5 radius=20 optional
  accept 1690

step "ACCEPT [Water Pouch Bounty] from Spigot Operator Luglunket." when quest 1707 is not completed and quest 1707 is not active
  label: book1306
  goto "Tanaris" 52.5 28.4 radius=20 optional
  accept 1707

step "TURN IN [Coming to Collect] to Fizbuz Mithril." when game is forever and quest 95312 is active
  label: spf27_95312_turnin_first
  goto "Tanaris" 51.6 27.8 radius=20 optional
  turnin 95312

step "ACCEPT [Tazzik's Dues] from Fizbuz Mithril." when game is forever and level >= 36 and quest 95312 is completed and quest 95321 is not completed and quest 95321 is not active
  label: spf27_95321_accept_first
  goto "Tanaris" 51.6 27.8 radius=20 optional
  accept 95321
  note: Tazzik is at Steamwheedle Port; you confront him on your port visit later in this chapter.

step "ACCEPT [WANTED: Caliph Scorpidsting] from Wanted Poster." when quest 2781 is not completed and quest 2781 is not active
  label: book1307
  goto "Tanaris" 51.8 27.0 radius=20 optional
  accept 2781
  note: On Forever, SKIP [Field of Honor: Week 1] and [Field of Honor: Week 2] if offered. Both are PvP.

step "ACCEPT [Gadgetzan Water Survey] from Senior Surveyor Fizzledowser." when quest 992 is not completed and quest 992 is not active
  label: book1308
  goto "Tanaris" 50.2 27.5 radius=20 optional
  accept 992

step "OBTAIN 1 Tapped Dowsing Widget for [Gadgetzan Water Survey]. Use the widget beside the pool." when quest 992 is active and quest 992 is not complete
  label: book1311
  goto "Tanaris" 39 29 radius=20 optional
  note: Use the provided Untapped Dowsing Widget by the pool at (39,29); be ready for spawned insects. Do this west of Gadgetzan before the east-side circuit.
  use 8584
  complete 992 when quest 992 is active

step "TURN IN [Gadgetzan Water Survey] to Senior Surveyor Fizzledowser." when quest 992 is active
  label: book1322
  goto "Tanaris" 50.2 27.5 radius=20 optional
  turnin 992

step "ACCEPT [Noxious Lair Investigation] from Senior Surveyor Fizzledowser. [HOLD  -  Chapter 31]" when (quest 82 is not completed and quest 82 is not active) and quest 992 is completed
  label: book1323
  optional
  goto "Tanaris" 50.2 27.5 radius=20 optional
  accept 82

step "Use the Crate of Radioactive Refuse east of Gadgetzan." when game is forever and quest 97536 is active and quest 97536 is not complete
  label: f27_refuse
  goto "Tanaris" 56 29 radius=20 optional
  use 278194
  complete 97536 objective=1
  > Discard 5 pieces of Experimental Refuse.
  note: Move to clear sand between uses. Stay away from town and other piles. Continue east toward the Wastewander camps.

step "Kill Wastewander bandits and thieves. Loot water pouches as you go." when (quest 1690 is active)
  label: grouped_book1309
  goto "Tanaris" 63.6 31.4 radius=20 optional when quest 1690 is active
  complete 1690 objective=1 when quest 1690 is active
  complete 1690 objective=2 when quest 1690 is active
  > Kill 10 Wastewander Bandits.
  > Kill 10 Wastewander Thieves.

step "Go to the Powderfuse ship at the end of the Steamwheedle pier." when game is forever and (quest 95294 is active or quest 95294 is completed) and quest 95296 is not active and quest 95296 is not completed and quest 95383 is not active and quest 95383 is not completed and quest 95312 is not active and quest 95312 is not completed and quest 95321 is not active and quest 95321 is not completed and quest 95472 is not active and quest 95472 is not completed and zone is "Tanaris"
  label: friz_early_pier
  goto "Tanaris" 68.6 23.0 radius=20
  note: Keep your hearthstone set to Gadgetzan.

step "Board the ship and ride to Powderfuse Port." when game is forever
  label: friz_early_sail
  requires: friz_early_pier
  enter "Riverglades"
  note: Wait for the ship to dock before leaving it.

step "Leave the ship at Powderfuse Port." when game is forever and (quest 95294 is active or quest 95294 is completed) and quest 95296 is not active and quest 95296 is not completed and quest 95383 is not active and quest 95383 is not completed and quest 95312 is not active and quest 95312 is not completed and quest 95321 is not active and quest 95321 is not completed and quest 95472 is not active and quest 95472 is not completed and zone is "Riverglades"
  label: friz_early_land
  goto "Riverglades" 80.6 54.6 radius=20
  note: Walk west along the pier toward Friz.

step "TURN IN [Smuggler's Bargain] to Friz Frazzlespark." when game is forever and quest 95294 is active and zone is "Riverglades"
  label: f27_return95294
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95294
  note: Pick up [Shipping and Handling] before leaving Friz.

step "ACCEPT [Shipping and Handling] from Friz Frazzlespark." when game is forever and level >= 36 and quest 95296 is not active and quest 95296 is not completed and zone is "Riverglades" and quest 95294 is completed
  label: f27_get95296
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95296
  note: Keep the stash and 10 silver for Steamwheedle customs.

step "TURN IN [Overseas Delivery] to Friz Frazzlespark." when game is forever and quest 95144 is active and zone is "Riverglades"
  label: f27_return95144_early
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95144

step "TURN IN [Lost Shipping Crate] to Friz Frazzlespark." when game is forever and quest 93443 is active and zone is "Riverglades"
  label: f27_return93443_early
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 93443

step "TURN IN [Lost Shipping Crate] to Friz Frazzlespark." when game is forever and quest 94841 is active and zone is "Riverglades"
  label: f27_return94841_early
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 94841

step "TURN IN [Consolation Prize] to Friz Frazzlespark." when game is forever and quest 95472 is active and zone is "Riverglades"
  label: f27_return95472_early
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95472

step "ACCEPT [From Port to Port] from Friz Frazzlespark." when game is forever and level >= 40 and quest 95219 is not active and quest 95219 is not completed and zone is "Riverglades"
  label: f27_get95219_early
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95219
  note: Keep the cask for Feathermoon in Chapter 28. Choose Next if unavailable.

step "Return to the Steamwheedle ship at Powderfuse Port." when game is forever and zone is "Riverglades"
  label: friz_early_return
  goto "Riverglades" 80.6 54.6 radius=20
  note: SKIP [I Know a Guy]. Its Booty Bay branch is outside this trip. SKIP [Smuggler's Paradise] if offered here. Its inland circuit belongs to Chapter 26a.

step "Ride the return ship to Steamwheedle Port." when game is forever
  label: friz_early_cross
  requires: friz_early_return
  enter "Tanaris"
  note: Get off at the Tanaris pier. Do not reset your hearthstone.

step "RIDE north-east to Steamwheedle Port and TURN IN [Shipping and Handling] to Wharfmaster Steamfizzle." when game is forever and quest 95296 is active
  label: spf27_95296_turnin
  goto "Tanaris" 67.4 23.0 radius=20 optional
  turnin 95296
  note: Bring Friz's Secret Stash and 10 silver for customs. Speak to the wharfmaster at the pier.

step "ACCEPT [Shipping and Handling] (part 2) from Wharfmaster Steamfizzle." when game is forever and level >= 36 and quest 95296 is completed and quest 95383 is not completed and quest 95383 is not active
  label: spf27_95383_accept
  goto "Tanaris" 67.4 23.0 radius=20 optional
  accept 95383

step "TURN IN [Shipping and Handling] (part 2) to Tazzik on the dock." when game is forever and quest 95383 is active
  label: spf27_95383_turnin
  goto "Tanaris" 67.4 23.8 radius=15 optional
  turnin 95383

step "ACCEPT [Coming to Collect] from Tazzik." when game is forever and level >= 36 and quest 95383 is completed and quest 95312 is not completed and quest 95312 is not active
  label: spf27_95312_accept
  goto "Tanaris" 67.4 23.8 radius=15 optional
  accept 95312
  note: Fizbuz Mithril is in Gadgetzan; you hand it in with [Wastewander Justice].

step "ACCEPT [WANTED: Andre Firebeard] from Wanted Poster." when game is forever and zone is "Tanaris" and quest 95312 is active and quest 2875 is not completed and quest 2875 is not active
  label: book1325_early
  goto "Tanaris" 66.8 22.3 radius=20 optional
  accept 2875

step "TURN IN [Stoley's Debt] to Stoley." when game is forever and zone is "Tanaris" and quest 95312 is active and quest 2872 is active
  label: book1326_early
  goto "Tanaris" 67.1 24.0 radius=20 optional
  turnin 2872

step "ACCEPT [Stoley's Shipment] from Stoley." when game is forever and zone is "Tanaris" and quest 95312 is active and (quest 2873 is not completed and quest 2873 is not active) and quest 2872 is completed
  label: book1327_early
  goto "Tanaris" 67.1 24.0 radius=20 optional
  note: Stoley may offer the shipment directly; check him even if Stoley's Debt was not carried.
  accept 2873

step "ACCEPT [Screecher Spirits] from Yeh'kinya. Hold  -  the screechers are in Feralas (Chapter 28)." when game is forever and zone is "Tanaris" and quest 95312 is active and quest 3520 is not completed and quest 3520 is not active
  label: book1328_early
  goto "Tanaris" 67.0 22.4 radius=20 optional
  note: Use the bramble on 3 dead Feralas screechers and talk to the spirits. Return to Yeh'kinya on the next Tanaris visit.
  accept 3520

step "ACCEPT [Pirate Hats Ahoy!] from Haughty Modiste." when game is forever and zone is "Tanaris" and quest 95312 is active and quest 8365 is not completed and quest 8365 is not active
  label: book1329_early
  goto "Tanaris" 66.6 22.3 radius=20 optional
  accept 8365

step "ACCEPT [Southsea Shakedown] from Security Chief Bilgewhizzle." when game is forever and zone is "Tanaris" and quest 95312 is active and quest 8366 is not completed and quest 8366 is not active
  label: book1330_early
  goto "Tanaris" 67.1 23.9 radius=20 optional
  accept 8366

step "TURN IN [Water Pouch Bounty] if you already have five pouches." when quest 1707 is active and quest 1707 is complete
  label: water_early
  goto "Tanaris" 52.5 28.4 radius=20 optional
  turnin 1707

step "TURN IN [Wastewander Justice] to Chief Engineer Bilgewhizzle." when quest 1690 is active
  label: book1312
  goto "Tanaris" 52.5 28.5 radius=20 optional
  turnin 1690

step "ACCEPT [More Wastewander Justice] from Chief Engineer Bilgewhizzle." when (quest 1691 is not completed and quest 1691 is not active) and quest 1690 is completed
  label: book1313
  goto "Tanaris" 52.5 28.5 radius=20 optional
  accept 1691

step "TURN IN [Gnomish Garbage] to Jhordy Lapforge." when game is forever and quest 97536 is active and quest 97536 is complete
  label: f27_return97536
  goto "Tanaris" 52.30 26.89 radius=20 optional
  turnin 97536

step "TURN IN [Coming to Collect] to Fizbuz Mithril." when game is forever and quest 95312 is active
  label: spf27_95312_turnin
  goto "Tanaris" 51.6 27.8 radius=20 optional
  turnin 95312

step "ACCEPT [Tazzik's Dues] from Fizbuz Mithril." when game is forever and level >= 36 and quest 95312 is completed and quest 95321 is not completed and quest 95321 is not active
  label: spf27_95321_accept
  goto "Tanaris" 51.6 27.8 radius=20 optional
  accept 95321
  note: Tazzik is at Steamwheedle Port; you confront him on your port visit later in this chapter.

step "More Wastewander Justice and nearby quests" when (quest 1691 is active) or (quest 1707 is active) or (quest 2781 is active)
  label: grouped_book1314
  goto "Tanaris" 62.0 37.4 radius=20 optional when quest 1691 is active
  complete 1691 objective=1 when quest 1691 is active
  complete 1691 objective=2 when quest 1691 is active
  complete 1691 objective=3 when quest 1691 is active
  > Kill 8 Wastewander Rogue.
  > Kill 6 Wastewander Assassin.
  > Kill 10 Wastewander Shadow Mage.
  goto "Tanaris" 62.0 37.3 radius=20 optional when quest 1691 is active
  goto "Tanaris" 62.1 36.9 radius=20 optional when quest 1691 is active
  goto "Tanaris" 62.1 36.9 radius=20 optional when quest 1707 is active
  complete 1707 when quest 1707 is active
  > KILL Wastewander Shadow Mage / Wastewander Assassin / Wastewander Rogue until you have 5 Wastewander Water Pouch
  goto "Tanaris" 61.8 38.2 radius=20 optional when quest 2781 is active
  complete 2781 when quest 2781 is active
  > KILL Caliph Scorpidsting until you have 1 Caliph Scorpidsting's Head

step "TURN IN [More Wastewander Justice] to Chief Engineer Bilgewhizzle." when quest 1691 is active
  label: book1319
  goto "Tanaris" 52.5 28.5 radius=20 optional
  turnin 1691

step "TURN IN [WANTED: Caliph Scorpidsting] to Chief Engineer Bilgewhizzle." when quest 2781 is active
  label: book1321
  goto "Tanaris" 52.5 28.5 radius=20 optional
  turnin 2781

step "TURN IN [Water Pouch Bounty] to Spigot Operator Luglunket." when quest 1707 is active
  label: book1320
  goto "Tanaris" 52.5 28.4 radius=20 optional
  turnin 1707

step "GO TO East to Steamwheedle Port (67.0, 23.0)."
  label: book1324
  goto "Tanaris" 67.0 23.0 radius=20

step "CONFRONT Tazzik on the dock for [Tazzik's Dues]." when game is forever and quest 95321 is active and quest 95321 is not complete
  label: spf27_95321_obj
  goto "Tanaris" 67.4 23.8 radius=15 optional
  complete 95321 objective=1
  > Talk to Tazzik (objective "Tazzik confronted").

step "TURN IN [Tazzik's Dues] to Tazzik." when game is forever and quest 95321 is active and quest 95321 is complete
  label: spf27_95321_turnin
  goto "Tanaris" 67.4 23.8 radius=15 optional
  turnin 95321

step "ACCEPT [Consolation Prize] from Tazzik." when game is forever and level >= 36 and quest 95472 is not active and quest 95472 is not completed and quest 95321 is completed
  label: f27_get95472
  goto "Tanaris" 67.4 23.8 radius=20 optional
  accept 95472
  note: Finish all pirate work first. Then take the shirt and any other deliveries to Powderfuse together.

step "ACCEPT [WANTED: Andre Firebeard] from Wanted Poster." when quest 2875 is not completed and quest 2875 is not active
  label: book1325
  goto "Tanaris" 66.8 22.3 radius=20 optional
  accept 2875

step "TURN IN [Stoley's Debt] to Stoley." when quest 2872 is active
  label: book1326
  goto "Tanaris" 67.1 24.0 radius=20 optional
  turnin 2872

step "ACCEPT [Stoley's Shipment] from Stoley." when (quest 2873 is not completed and quest 2873 is not active) and quest 2872 is completed
  label: book1327
  goto "Tanaris" 67.1 24.0 radius=20 optional
  note: Stoley may offer the shipment directly; check him even if Stoley's Debt was not carried.
  accept 2873

step "ACCEPT [Screecher Spirits] from Yeh'kinya. Hold  -  the screechers are in Feralas (Chapter 28)." when quest 3520 is not completed and quest 3520 is not active
  label: book1328
  goto "Tanaris" 67.0 22.4 radius=20 optional
  note: Use the bramble on 3 dead Feralas screechers and talk to the spirits. Return to Yeh'kinya on the next Tanaris visit.
  accept 3520

step "ACCEPT [Pirate Hats Ahoy!] from Haughty Modiste." when quest 8365 is not completed and quest 8365 is not active
  label: book1329
  goto "Tanaris" 66.6 22.3 radius=20 optional
  accept 8365

step "ACCEPT [Southsea Shakedown] from Security Chief Bilgewhizzle." when quest 8366 is not completed and quest 8366 is not active
  label: book1330
  goto "Tanaris" 67.1 23.9 radius=20 optional
  accept 8366

step "Follow the beach south to the Lost Rigger Cove tunnel."
  label: cove_approach
  goto "Tanaris" 68.5 41.4 radius=20
  note: Ride through the tunnel and follow the beach into the pirate camp. Return through this same tunnel.

step "Southsea Shakedown and nearby quests" when (quest 8366 is active) or (quest 8365 is active) or (quest 2875 is active) or (quest 2873 is active)
  label: grouped_book1331
  goto "Tanaris" 72.9 45.9 radius=20 optional when quest 8366 is active
  complete 8366 objective=1 when quest 8366 is active
  complete 8366 objective=2 when quest 8366 is active
  complete 8366 objective=3 when quest 8366 is active
  complete 8366 objective=4 when quest 8366 is active
  > Kill 10 Southsea Pirate.
  > Kill 10 Southsea Freebooter.
  > Kill 10 Southsea Dock Worker.
  > Kill 10 Southsea Swashbuckler.
  goto "Tanaris" 74.1 47.7 radius=20 optional when quest 8366 is active
  goto "Tanaris" 74.7 46.0 radius=20 optional when quest 8366 is active
  goto "Tanaris" 72.9 45.9 radius=20 optional when quest 8365 is active
  complete 8365 when quest 8365 is active
  > KILL Southsea Freebooter / Southsea Pirate / Southsea Swashbuckler until you have 20 Southsea Pirate Hat
  goto "Tanaris" 73.4 47.1 radius=20 optional when quest 2875 is active
  complete 2875 when quest 2875 is active
  > KILL Andre Firebeard until you have 1 Firebeard's Head
  goto "Tanaris" 72.2 46.8 radius=20 optional when quest 2873 is active
  complete 2873 when quest 2873 is active
  > Loot Stolen Cargo upstairs in the two-story building.

step "Open Pirate's Footlockers until you find the Ship Schedule." when quest 2876 is not active and quest 2876 is not completed and item 9250 < 1
  label: loot_schedule
  goto "Tanaris" 73 46 radius=20 optional
  collect 9250 count=1

step "ACCEPT [Ship Schedules] from the Ship Schedule." when quest 2876 is not completed and quest 2876 is not active
  label: book1338
  goto "Tanaris" 73.0 46.0 radius=20 optional
  use 9250
  accept 2876

step "Open Pirate's Footlockers for all three map fragments. Combine them into Cuergo's Treasure Map." when quest 2882 is not active and quest 2882 is not completed and item 9245 < 1
  label: loot_map
  goto "Tanaris" 73 46 radius=20 optional
  collect 9245 count=1

step "ACCEPT [Cuergo's Gold] from the assembled treasure map. Carry for the southern Tanaris circuit in Chapter 31." when quest 2882 is not completed and quest 2882 is not active
  label: book1338a
  goto "Tanaris" 73 46 radius=20 optional
  use 9245
  accept 2882

step "GRIND suitable Tanaris mobs for the OOX-17/TN Distress Beacon if not obtained during the pirate circuit." when level >= 43 and quest 351 is not active and quest 351 is not completed and item 8623 < 1
  label: book1344a
  goto "Tanaris" 73 46 radius=20 optional
  collect 8623 count=1

step "ACCEPT [Find OOX-17/TN!] by using the beacon; carry to the robot on the southern Tanaris circuit of Chapter 31." when level >= 43 and quest 351 is not completed and quest 351 is not active
  label: book1344b
  use 8623
  accept 351

step "TURN IN [WANTED: Andre Firebeard] to Security Chief Bilgewhizzle." when quest 2875 is active
  label: book1339
  goto "Tanaris" 67.1 23.9 radius=20 optional
  turnin 2875

step "TURN IN [Dunemaul Dues] to Security Chief Bilgewhizzle." when game is forever and quest 97530 is active and quest 97530 is complete
  label: f27_return97530
  goto "Tanaris" 67.06 23.89 radius=20 optional
  turnin 97530

step "Check Security Chief Bilgewhizzle for [Dunemaul Dues]." when game is forever and level >= 40 and quest 2875 is completed and quest 97530 is not active and quest 97530 is not completed
  label: f27_dues_offer
  goto "Tanaris" 67.06 23.89 radius=20 optional
  note: If offered, accept manually for the Chapter 31 ogre circuit. Choose Next if unavailable or short on space. Chapter 31 checks again.

step "TURN IN [Southsea Shakedown] to Security Chief Bilgewhizzle." when quest 8366 is active
  label: book1340
  goto "Tanaris" 67.1 23.9 radius=20 optional
  turnin 8366

step "TURN IN [Ship Schedules] to Security Chief Bilgewhizzle." when quest 2876 is active
  label: book1344
  goto "Tanaris" 67.1 23.9 radius=20 optional
  turnin 2876

step "TURN IN [Pirate Hats Ahoy!] to Haughty Modiste." when quest 8365 is active
  label: book1341
  goto "Tanaris" 66.6 22.3 radius=20 optional
  turnin 8365

step "TURN IN [Stoley's Shipment] to Stoley." when quest 2873 is active
  label: book1342
  goto "Tanaris" 67.1 24.0 radius=20 optional
  turnin 2873

step "ACCEPT [Deliver to MacKinley] from Stoley; carry to Booty Bay for the next visit." when (quest 2874 is not completed and quest 2874 is not active) and quest 2873 is completed
  label: book1343
  goto "Tanaris" 67.1 24.0 radius=20 optional
  accept 2874

step "Go to the Powderfuse ship at the end of the Steamwheedle pier." when game is forever and (quest 95144 is active or quest 95472 is active or quest 93443 is active or quest 94841 is active) and zone is "Tanaris"
  label: friz_final_pier
  goto "Tanaris" 68.6 23.0 radius=20
  note: Keep your hearthstone set to Gadgetzan.

step "Board the ship and ride to Powderfuse Port." when game is forever
  label: friz_final_sail
  requires: friz_final_pier
  enter "Riverglades"
  note: Wait for the ship to dock before leaving it.

step "Leave the ship at Powderfuse Port." when game is forever and (quest 95144 is active or quest 95472 is active or quest 93443 is active or quest 94841 is active) and zone is "Riverglades"
  label: friz_final_land
  goto "Riverglades" 80.6 54.6 radius=20
  note: Walk west along the pier toward Friz.

step "TURN IN [Overseas Delivery] to Friz Frazzlespark." when game is forever and quest 95144 is active and zone is "Riverglades"
  label: f27_return95144_final
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95144

step "TURN IN [Lost Shipping Crate] to Friz Frazzlespark." when game is forever and quest 93443 is active and zone is "Riverglades"
  label: f27_return93443_final
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 93443

step "TURN IN [Lost Shipping Crate] to Friz Frazzlespark." when game is forever and quest 94841 is active and zone is "Riverglades"
  label: f27_return94841_final
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 94841

step "TURN IN [Consolation Prize] to Friz Frazzlespark." when game is forever and quest 95472 is active and zone is "Riverglades"
  label: f27_return95472_final
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95472

step "ACCEPT [From Port to Port] from Friz Frazzlespark." when game is forever and level >= 40 and quest 95219 is not active and quest 95219 is not completed and zone is "Riverglades"
  label: f27_get95219_final
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95219
  note: Keep the cask for Feathermoon in Chapter 28. Choose Next if unavailable.

step "Return to the Steamwheedle ship at Powderfuse Port." when game is forever and zone is "Riverglades"
  label: friz_final_return
  goto "Riverglades" 80.6 54.6 radius=20
  note: SKIP [I Know a Guy]. Its Booty Bay branch is outside this trip. SKIP [Smuggler's Paradise] if offered here. Its inland circuit belongs to Chapter 26a.

step "Ride the return ship to Steamwheedle Port." when game is forever
  label: friz_final_cross
  requires: friz_final_return
  enter "Tanaris"
  note: Get off at the Tanaris pier. Do not reset your hearthstone.

step "Return to Gadgetzan. Hearth if ready, or ride west from the port."
  label: book1345
  goto "Tanaris" 52.5 27.9 radius=35
  note: Keep Gadgetzan as home. Forever continues to Chapter 27a. Classic continues to Chapter 28. If below 43, collect the OOX-17/TN beacon in Chapter 31.
]])
