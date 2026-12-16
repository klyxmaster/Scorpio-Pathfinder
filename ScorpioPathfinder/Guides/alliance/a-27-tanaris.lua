ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 580 "Whiskey Slim's Lost Grog"
  quest 95295 "I Know a Guy"
  quest 1189 "Safety First"
  quest 1188 "Safety First"
  quest 1187 "Razzeric's Tweaking"
  quest 5762 "Hemet Nesingwary"
  quest 78830 "Terror of the Desert Skies"
  quest 1448 "In Search of The Temple"
  quest 78823 "Terror of the Desert Skies"
  quest 1449 "To The Hinterlands"
  quest 1183 "Goblin Sponsorship"
  quest 1118 "Back to Booty Bay"
  quest 1117 "Rumors for Kravel"
  quest 1078 "Retrieval for Mauren"
  quest 1179 "The Brassbolts Brothers"
  quest 6141 "Brother Anton"
  quest 1395 "Supplies for Nethergarde"
  quest 1364 "Mazen's Behest"
  quest 1363 "Mazen's Behest"
  quest 1477 "Vital Supplies"
  item 277198 "Gatehouse Shipment"
  quest 97222 "Gatehouse Goods"
  quest 97220 "Philmor's Favor"
  quest 1878 "Water Pouch Bounty"
  quest 98231 "Active Ingredient"
  quest 98215 "Dragon Scales, Post Burnt Tails"
  quest 98205 "Whelps are the Worst!"
  quest 1178 "Goblin Sponsorship"
  quest 1176 "Load Lightening"
  quest 1175 "A Bump in the Road"
  quest 1111 "Wharfmaster Dizzywig"
  quest 1110 "Rocket Car Parts"
  quest 1106 "Martek the Exiled"
  quest 1105 "Hardened Shells"
  quest 1104 "Salt Flat Venom"
  quest 95296 "Shipping and Handling"
  quest 94893 "Delivering Closure"
  quest 95383 "Shipping and Handling"
  quest 95312 "Coming to Collect"
  quest 95321 "Tazzik's Dues"
  quest 95472 "Consolation Prize"
  quest 3022 "Handle With Care"
  quest 2864 "Tran'rek"
  quest 617 "Akiris by the Bundle"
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
  zone 1434 "Stranglethorn Vale"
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
version: 29
next: a-27a-shendralas
next-classic: a-28-feralas

step "Go to Thorgrum at Thelsamar for Stormwind." when ((zone is "Loch Modan" and ((quest 1448 is active and quest 1448 is complete) or (quest 1448 is completed and quest 1449 is not completed and quest 1449 is not active))) or game is forever and quest 78823 is active and zone is "Loch Modan")
  label: a27_brohann_from_loch
  goto "Loch Modan" 33.9 51.0 radius=20

step "Fly to Stormwind City."
  label: a27_brohann_fly
  requires: a27_brohann_from_loch
  fly "Stormwind City" when zone is not "Stormwind City"
  enter "Stormwind City"

step "TURN IN [Delivering Closure] to Abigail Lawson in Cathedral Square." when game is forever and quest 94893 is active
  label: spf27_94893_turnin
  goto "Stormwind City" 50.1 51.6 radius=20 optional
  turnin 94893
  note: Deliver the Riverglades package from Chapter 26a before flying to Menethil Harbor.

step "TURN IN [In Search of the Temple] to Brohann Caskbelly." when zone is "Stormwind City" and (quest 1448 is active and quest 1448 is complete)
  label: a27_brohann_search
  goto "Stormwind City" 64.33 20.63 radius=20 optional when game is classic
  goto "Stormwind City" 69.46 40.42 radius=20 optional when game is forever
  turnin 1448
  note: Brohann is inside the tavern in the Dwarven District.

step "ACCEPT [To The Hinterlands] from Brohann Caskbelly." when zone is "Stormwind City" and level >= 38 and (quest 1448 is completed and quest 1449 is not completed and quest 1449 is not active)
  label: a27_brohann_next
  goto "Stormwind City" 64.33 20.63 radius=20 optional when game is classic
  goto "Stormwind City" 69.46 40.42 radius=20 optional when game is forever
  accept 1449
  note: Keep this for Falstad at Aerie Peak in Chapter 29.

step "TURN IN [Retrieval for Mauren] to Collin Mauren." when zone is "Stormwind City" and quest 1078 is active and quest 1078 is complete
  label: spf16_t1078
  goto "Stormwind City" 53.03 86.65 radius=20 optional when game is forever
  goto "Stormwind City" 43.1 80.4 radius=20 optional when game is classic
  turnin 1078

step "ACCEPT [Brother Anton] from Brother Crowley." when zone is "Stormwind City" and level >= 34 and quest 6141 is not active and quest 6141 is not completed and quest 261 is not active and quest 261 is not completed and quest 1052 is not active and quest 1052 is not completed
  label: spf15_crowley
  goto "Stormwind City" 52.63 43.18 radius=20 optional when game is forever
  goto "Stormwind City" 42.6 24.2 radius=20 optional when game is classic
  accept 6141
  note: Look inside the Cathedral of Light. Anton is upstairs at the Nijel’s Point inn.

step "ACCEPT [Vital Supplies] from High Sorcerer Andromath." when zone is "Stormwind City" and level >= 40 and quest 1477 is not active and quest 1477 is not completed and quest 1395 is not active and quest 1395 is not completed
  label: spf14_27_1477
  goto "Stormwind City" 48.71 87.64 radius=20 optional when game is forever
  goto "Stormwind City" 37.5 81.7 radius=20 optional when game is classic
  accept 1477
  note: Climb the Mage Quarter tower and pass through the portal into the Sanctum. Speak to Sorigal the next time you visit Darkshire.

step "ACCEPT [Mazen's Behest] from Mazen Mac’Nadir." when zone is "Stormwind City" and level >= 37 and quest 1363 is not active and quest 1363 is not completed and quest 1364 is not active and quest 1364 is not completed
  label: spf14_27_1363
  goto "Stormwind City" 51.79 74.26 radius=20 optional when game is forever
  goto "Stormwind City" 41.5 64.4 radius=20 optional when game is classic
  accept 1363
  note: Find him inside the academy by the Mage Quarter canal.

step "TURN IN [Mazen's Behest] to Acolyte Dellis." when zone is "Stormwind City" and quest 1363 is active
  label: spf14_27_dellis
  goto "Stormwind City" 51.39 73.83 radius=20 optional when game is forever
  goto "Stormwind City" 41.0 63.8 radius=20 optional when game is classic
  turnin 1363

step "ACCEPT [Mazen's Behest] from Acolyte Dellis." when zone is "Stormwind City" and level >= 37 and quest 1363 is completed and quest 1364 is not active and quest 1364 is not completed
  label: spf14_27_1364
  goto "Stormwind City" 51.39 73.83 radius=20 optional when game is forever
  goto "Stormwind City" 41.0 63.8 radius=20 optional when game is classic
  accept 1364

step "TURN IN [Philmor's Favor] to Elaine Trias." when game is forever and zone is "Stormwind City" and quest 97220 is active
  label: a27_philmor_elaine
  goto "Stormwind City" 66.56 73.35 radius=20 optional
  turnin 97220

step "ACCEPT [Gatehouse Goods] from Elaine Trias." when game is forever and zone is "Stormwind City" and quest 97220 is completed and level >= 9 and quest 97222 is not active and quest 97222 is not completed
  label: a27_philmor_goods
  goto "Stormwind City" 66.56 73.35 radius=20 optional
  accept 97222

step "Carry the shipment upstairs to the Gatehouse Door." when game is forever and zone is "Stormwind City" and quest 97222 is active and quest 97222 is not complete
  label: a27_philmor_door
  goto "Stormwind City" 66.42 74.61 radius=20 optional
  use 277198
  complete 97222 objective=1
  > Leave the shipment outside the upstairs door.

step "TURN IN [Gatehouse Goods] to Elaine Trias." when game is forever and zone is "Stormwind City" and quest 97222 is complete and quest 97222 is active
  label: a27_philmor_done
  goto "Stormwind City" 66.56 73.35 radius=20 optional
  turnin 97222
  note: Go back downstairs to Elaine.

step "Speak to Dungar in Stormwind for the flight to Darkshire." when game is forever and quest 78823 is active and zone is "Stormwind City"
  label: spf17_draw_fp
  goto "Stormwind City" 70.8 72.5 radius=20

step "Fly to Darkshire."
  label: spf17_draw_fp_land
  requires: spf17_draw_fp
  fly "Darkshire" when zone is not "Duskwood"
  enter "Duskwood"

step "Follow the western road from Darkshire, then turn south for Stranglethorn." when game is forever and quest 78823 is active and zone is "Duskwood"
  label: spf17_draw_road
  waypoint "Duskwood" 74.54 46.53 radius=20
  waypoint "Duskwood" 74.23 47.92 radius=20
  waypoint "Duskwood" 73.92 48.38 radius=20
  waypoint "Duskwood" 73.61 49.77 radius=20
  waypoint "Duskwood" 73.61 51.16 radius=20
  waypoint "Duskwood" 69.6 56.71 radius=20
  waypoint "Duskwood" 69.29 56.71 radius=20
  waypoint "Duskwood" 67.13 59.95 radius=20
  waypoint "Duskwood" 62.5 60.88 radius=20
  waypoint "Duskwood" 56.33 67.36 radius=20
  waypoint "Duskwood" 52.62 69.68 radius=20
  waypoint "Duskwood" 51.08 71.06 radius=20
  waypoint "Duskwood" 46.45 78.01 radius=20
  waypoint "Duskwood" 45.52 79.86 radius=20
  goto "Duskwood" 43.98 87.27 radius=20

step "Follow the road into northern Stranglethorn Vale."
  label: spf17_draw_jungle
  requires: spf17_draw_road
  enter "Stranglethorn Vale"

step "Follow the path toward Rebel Camp and cross to Nesingwary’s expedition." when game is forever and quest 78823 is active and zone is "Stranglethorn Vale"
  label: spf17_draw_camp
  waypoint "Stranglethorn Vale" 39.44 3.57 radius=20
  waypoint "Stranglethorn Vale" 38.92 2.2 radius=20
  waypoint "Stranglethorn Vale" 38.13 1.03 radius=20
  waypoint "Stranglethorn Vale" 38.26 0.83 radius=20
  waypoint "Stranglethorn Vale" 38.13 0.64 radius=20
  waypoint "Stranglethorn Vale" 36.83 1.03 radius=20
  waypoint "Stranglethorn Vale" 35.78 2.79 radius=20
  waypoint "Stranglethorn Vale" 36.17 3.38 radius=20
  waypoint "Stranglethorn Vale" 36.3 4.36 radius=20
  waypoint "Stranglethorn Vale" 37.35 6.32 radius=20
  waypoint "Stranglethorn Vale" 37.61 6.51 radius=20
  waypoint "Stranglethorn Vale" 38.26 6.32 radius=20
  waypoint "Stranglethorn Vale" 38.39 6.51 radius=20
  waypoint "Stranglethorn Vale" 38.52 6.71 radius=20
  waypoint "Stranglethorn Vale" 38.79 7.49 radius=20
  waypoint "Stranglethorn Vale" 38.65 7.88 radius=20
  waypoint "Stranglethorn Vale" 38.13 8.86 radius=20
  goto "Stranglethorn Vale" 35.78 10.63 radius=20

step "TURN IN [Terror of the Desert Skies] to Hemet Nesingwary." when game is forever and quest 78823 is active
  label: spf17_t78823
  goto "Stranglethorn Vale" 35.66 10.81 radius=20 optional
  turnin 78823

step "ACCEPT [Terror of the Desert Skies] from Hemet Nesingwary." when game is forever and level >= 26 and quest 78823 is completed and quest 78830 is not active and quest 78830 is not completed
  label: spf17_a78830
  goto "Stranglethorn Vale" 35.66 10.81 radius=20 optional
  accept 78830
  note: Use the Empty Bait Cage on a critter before reaching the nest in the Badlands. Keep the Trapped Critter.

step "Return north along the trail and cross into Duskwood." when game is forever and quest 78830 is active
  label: spf17_draw_north
  requires: spf17_draw_road
  enter "Duskwood"

step "Return by road to Felicia Maline in Darkshire." when game is forever and quest 78830 is active
  label: spf17_draw_home
  requires: spf17_draw_road
  waypoint "Duskwood" 43.98 88.19 radius=20
  waypoint "Duskwood" 45.22 80.79 radius=20
  waypoint "Duskwood" 45.52 79.86 radius=20
  waypoint "Duskwood" 48.3 75.23 radius=20
  waypoint "Duskwood" 51.39 70.6 radius=20
  waypoint "Duskwood" 52.31 70.14 radius=20
  waypoint "Duskwood" 52.62 69.68 radius=20
  waypoint "Duskwood" 58.49 65.05 radius=20
  waypoint "Duskwood" 63.43 60.42 radius=20
  waypoint "Duskwood" 68.36 58.1 radius=20
  waypoint "Duskwood" 69.29 56.71 radius=20
  waypoint "Duskwood" 72.69 52.55 radius=20
  waypoint "Duskwood" 73.3 51.62 radius=20
  waypoint "Duskwood" 73.61 51.16 radius=20
  waypoint "Duskwood" 73.61 49.31 radius=20
  waypoint "Duskwood" 73.92 48.84 radius=20
  waypoint "Duskwood" 74.23 47.45 radius=20
  goto "Duskwood" 74.23 46.99 radius=20

step "Speak with Felicia at the Darkshire flight point." when game is forever and quest 78830 is active
  label: spf17_draw_felicia
  requires: spf17_draw_home
  goto "Duskwood" 77.5 44.3 radius=20

step "Fly to Stormwind City."
  label: spf17_draw_city
  requires: spf17_draw_felicia
  fly "Stormwind City" when zone is not "Stormwind City"
  enter "Stormwind City"

step "Meet Dungar for the deferred Booty Bay reed quest." when zone is "Stormwind City" and level >= 38 and quest 623 is not active and quest 623 is not completed
  label: cp129_reed_sw
  goto "Stormwind City" 66.3 62.1 radius=20 when game is classic
  goto "Stormwind City" 70.8 72.5 radius=20 when game is forever

step "Fly from Stormwind to Booty Bay."
  label: cp129_reed_sw_fly
  requires: cp129_reed_sw
  fly "Booty Bay" when zone is not "Stranglethorn Vale"
  enter "Stranglethorn Vale"

step "Meet Thorgrum for Booty Bay." when zone is "Loch Modan" and level >= 38 and quest 623 is not active and quest 623 is not completed
  label: cp129_reed_loch
  goto "Loch Modan" 33.9 51.0 radius=20

step "Fly from Thelsamar to Booty Bay."
  label: cp129_reed_loch_fly
  requires: cp129_reed_loch
  fly "Booty Bay" when zone is not "Stranglethorn Vale"
  enter "Stranglethorn Vale"

step "ACCEPT [Akiris by the Bundle] from Privateer Bloads." when zone is "Stranglethorn Vale" and level >= 38 and quest 623 is not active and quest 623 is not completed and quest 617 is not active and quest 617 is not completed
  label: cp129_reed_accept
  goto "Stranglethorn Vale" 26.76 76.38 radius=20 optional
  accept 617

step "Follow the road out of Booty Bay." when zone is "Stranglethorn Vale" and quest 617 is active and quest 617 is not complete
  label: cp129_reed_exit
  goto "Stranglethorn Vale" 28.59 75.90 radius=20

step "Follow the main road north." when zone is "Stranglethorn Vale" and quest 617 is active and quest 617 is not complete
  label: cp129_reed_road
  goto "Stranglethorn Vale" 28.0 74.0 radius=20

step "Follow the main road north toward Mistvale." when zone is "Stranglethorn Vale" and quest 617 is active and quest 617 is not complete
  label: cp129_reed_north
  goto "Stranglethorn Vale" 34.40 62.52 radius=20

step "Kill Naga Explorers and loot 10 Bundles of Akiris Reed." when zone is "Stranglethorn Vale" and quest 617 is active and quest 617 is not complete
  label: cp129_reed_hunt
  goto "Stranglethorn Vale" 27.94 61.57 radius=20 optional
  complete 617
  note: Leave the road westward only along accessible ground. Do not jump from the cliffs. Stay clear of elite Mok'rash.

step "Return to the main road near Mistvale." when zone is "Stranglethorn Vale" and quest 617 is active and quest 617 is complete
  label: cp129_reed_back1
  requires: cp129_reed_north
  goto "Stranglethorn Vale" 34.40 62.52 radius=20

step "Follow the road south toward Booty Bay."
  label: cp129_reed_back2
  requires: cp129_reed_back1
  goto "Stranglethorn Vale" 28.0 74.0 radius=20

step "Enter Booty Bay through the tunnel."
  label: cp129_reed_back3
  requires: cp129_reed_back2
  goto "Stranglethorn Vale" 28.59 75.90 radius=20

step "TURN IN [Akiris by the Bundle] to Privateer Bloads." when zone is "Stranglethorn Vale" and quest 617 is active and quest 617 is complete
  label: cp129_reed_turnin
  goto "Stranglethorn Vale" 26.76 76.38 radius=20 optional
  turnin 617

step "ACCEPT [Akiris by the Bundle] from Privateer Bloads." when zone is "Stranglethorn Vale" and level >= 38 and quest 623 is not active and quest 623 is not completed and quest 617 is completed
  label: cp129_reed_delivery
  goto "Stranglethorn Vale" 26.76 76.38 radius=20 optional
  accept 623

step "ACCEPT [Whiskey Slim's Lost Grog] from Whiskey Slim." when game is forever and zone is "Stranglethorn Vale" and level >= 40 and quest 580 is not active and quest 580 is not completed
  label: cp145_grog_pick
  goto "Stranglethorn Vale" 27.14 77.45 radius=20 optional
  accept 580
  note: Pick up the bottles during the planned Hinterlands shoreline circuit and hand them in during Chapter 34.

step "ACCEPT [Stoley's Debt] from Sea Wolf MacKinley." when game is forever and zone is "Stranglethorn Vale" and level >= 40 and quest 2872 is not active and quest 2872 is not completed and quest 2873 is not completed
  label: cp145_stoley_pick
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  accept 2872
  note: Hand the letter to Stoley in Steamwheedle Port before the pirate hunt.

step "Go to Gyll for Menethil Harbor." when zone is "Stranglethorn Vale"
  label: cp129_reed_depart
  goto "Stranglethorn Vale" 27.5 77.8 radius=20

step "Fly to Menethil Harbor."
  label: cp129_reed_depart_fly
  requires: cp129_reed_depart
  fly "Menethil Harbor" when zone is not "Wetlands"
  enter "Wetlands"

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

step "ACCEPT [Whelps are the Worst!] from Drazzit Dripvalve." when game is forever and level >= 39 and zone is "Dustwallow Marsh" and quest 98205 is not active and quest 98205 is not completed
  label: a27_bog_a98205
  goto "Dustwallow Marsh" 41.01 75.73 radius=20 optional
  accept 98205
  note: Take the southwest road from Theramore to the goblin settlement.

step "ACCEPT [Dragon Scales, Post Burnt Tails] from Drazzit Dripvalve." when game is forever and level >= 39 and zone is "Dustwallow Marsh" and quest 98215 is not active and quest 98215 is not completed
  label: a27_bog_a98215
  goto "Dustwallow Marsh" 41.01 75.73 radius=20 optional
  accept 98215

step "ACCEPT [Active Ingredient] from Gizzix Grimegurgle." when game is forever and level >= 39 and zone is "Dustwallow Marsh" and quest 98231 is not active and quest 98231 is not completed
  label: a27_bog_a98231
  goto "Dustwallow Marsh" 40.97 75.68 radius=20 optional
  accept 98231

step "Sweep the Wyrmbog for Wyrmtail, hatchlings, whelps, and shed scales." when game is forever and ((quest 98205 is active and quest 98205 is not complete) or (quest 98215 is active and quest 98215 is not complete) or (quest 98231 is active and quest 98231 is not complete))
  label: a27_bog_sweep
  goto "Dustwallow Marsh" 46 81.35 radius=20 optional when quest 98231 is active
  complete 98231 objective=1 when quest 98231 is active
  > Gather 10 Wyrmtail from the marsh plants.
  goto "Dustwallow Marsh" 42.6 79.88 radius=20 optional when quest 98205 is active or quest 98215 is active
  complete 98205 objective=1 when quest 98205 is active
  > Kill 8 Searing Hatchlings.
  complete 98205 objective=2 when quest 98205 is active
  > Kill 8 Searing Whelps.
  complete 98215 objective=1 when quest 98215 is active
  > Loot 20 Shed Dark Dragonscales from the dragonkin.
  note: Work west toward Mudsprocket. Gather the plants as you clear the dragonkin.

step "TURN IN [Whelps are the Worst!] to Drazzit Dripvalve." when game is forever and quest 98205 is complete and quest 98205 is active
  label: a27_bog_t98205
  goto "Dustwallow Marsh" 41.01 75.73 radius=20 optional
  turnin 98205

step "TURN IN [Dragon Scales, Post Burnt Tails] to Drazzit Dripvalve." when game is forever and quest 98215 is complete and quest 98215 is active
  label: a27_bog_t98215
  goto "Dustwallow Marsh" 41.01 75.73 radius=20 optional
  turnin 98215

step "TURN IN [Active Ingredient] to Gizzix Grimegurgle." when game is forever and quest 98231 is complete and quest 98231 is active
  label: a27_bog_t98231
  goto "Dustwallow Marsh" 40.97 75.68 radius=20 optional
  turnin 98231

step "TURN IN [Cortello's Riddle] at Musty Scroll. [small detour west of the south road]" when quest 625 is active
  label: book1300
  goto "Dustwallow Marsh" 31.1 66.1 radius=20 optional
  turnin 625

step "ACCEPT [Cortello's Riddle] from the Musty Scroll; carry to the Hinterlands." when quest 625 is completed and quest 626 is not completed and quest 626 is not active
  label: book1301
  goto "Dustwallow Marsh" 31.1 66.1 radius=20 optional
  accept 626

step "Take the western road out of Dustwallow and turn south through the Barrens." when zone is "Dustwallow Marsh"
  label: a27_barrens_exit
  enter "The Barrens"
  note: Follow the road to the Gold Road. Keep clear of Horde guards.

step "Descend the Great Lift into Thousand Needles." when zone is "The Barrens"
  label: a27_great_lift
  enter "Thousand Needles"
  note: Ride the lift from the southern Gold Road. Wait for the platform to stop before stepping off.

step "Follow the canyon floor east below the mesas." when zone is "Thousand Needles"
  label: a27_floor
  goto "Thousand Needles" 46.3 40.9 radius=20

step "Follow the canyon road into the salt flats." when zone is "Thousand Needles"
  label: a27_flats_mouth
  goto "Thousand Needles" 67 63 radius=20

step "Follow the canyon road east to Mirage Raceway."
  label: spf27_flats_arrive
  goto "Thousand Needles" 77.79 77.27 radius=20
  note: Stay on the canyon floor below Freewind Post. The gnomes and goblins on the flats are neutral.

step "ACCEPT [Hemet Nesingwary] from Kravel Koalbeard if offered." when quest 5762 is not active and quest 5762 is not completed
  label: cp62_5762_accept
  optional
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  accept 5762
  note: Carry Kravel's Crate to the next scheduled hunters' camp visit. Do not make a separate trip.

step "ACCEPT [Rocket Car Parts] from Kravel Koalbeard." when level >= 28 and quest 1110 is not active and quest 1110 is not completed
  label: a27_q1110
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  accept 1110

step "ACCEPT [Wharfmaster Dizzywig] from Kravel Koalbeard." when level >= 30 and quest 1111 is not active and quest 1111 is not completed
  label: a27_q1111
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  accept 1111

step "TURN IN [Rumors for Kravel] to Kravel Koalbeard." when quest 1117 is active
  label: spf16_t1117
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  turnin 1117

step "ACCEPT [Back to Booty Bay] from Kravel Koalbeard." when level >= 35 and quest 1117 is completed and quest 1118 is not active and quest 1118 is not completed
  label: spf16_a1118
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  accept 1118

step "ACCEPT [Delivery to the Gnomes] from Kravel Koalbeard." when quest 1112 is completed and quest 1114 is not completed and quest 1114 is not active
  label: spf27_1114_accept
  goto "Thousand Needles" 77.79 77.27 radius=20 optional
  accept 1114

step "TURN IN [Delivery to the Gnomes] to Fizzle Brassbolts." when quest 1114 is active
  label: spf27_1114_turnin
  goto "Thousand Needles" 78.06 77.12 radius=20 optional
  turnin 1114

step "ACCEPT [Salt Flat Venom] from Fizzle Brassbolts." when level >= 28 and quest 1104 is not active and quest 1104 is not completed
  label: a27_q1104
  goto "Thousand Needles" 78.06 77.12 radius=20 optional
  accept 1104

step "TURN IN [The Brassbolts Brothers] to Wizzle Brassbolts." when quest 1179 is active
  label: spf15_wizzle
  goto "Thousand Needles" 78.14 77.12 radius=20 optional
  turnin 1179

step "ACCEPT [Hardened Shells] from Wizzle Brassbolts." when level >= 28 and quest 1105 is not active and quest 1105 is not completed
  label: a27_q1105
  goto "Thousand Needles" 78.14 77.12 radius=20 optional
  accept 1105

step "ACCEPT [Load Lightening] from Pozzik." when level >= 29 and quest 1176 is not active and quest 1176 is not completed
  label: a27_q1176
  goto "Thousand Needles" 80.19 75.88 radius=20 optional
  accept 1176

step "TURN IN [Goblin Sponsorship] to Pozzik." when quest 1183 is active
  label: spf16_t1183
  goto "Thousand Needles" 80.19 75.88 radius=20 optional
  turnin 1183

step "ACCEPT [The Eighteenth Pilot] from Pozzik." when quest 1183 is completed and quest 1186 is not completed and quest 1186 is not active
  label: spf27_1186_accept
  goto "Thousand Needles" 80.18 75.88 radius=20 optional
  accept 1186

step "TURN IN [The Eighteenth Pilot] to Razzeric." when quest 1186 is active
  label: spf27_1186_turnin
  goto "Thousand Needles" 80.33 76.09 radius=20 optional
  turnin 1186
  note: The booster is at Beezil's Wreck on the planned Chapter 31 Dustwallow visit.

step "ACCEPT [Razzeric's Tweaking] from Razzeric." when level >= 29 and quest 1186 is completed and quest 1187 is not active and quest 1187 is not completed
  label: cp14_1187_accept
  goto "Thousand Needles" 80.33 76.09 radius=20 optional
  accept 1187
  note: Collect the booster at Beezil's Wreck in Chapter 31, then return via the raceway.

step "ACCEPT [A Bump in the Road] from Trackmaster Zherin." when level >= 28 and quest 1175 is not active and quest 1175 is not completed
  label: a27_q1175
  goto "Thousand Needles" 81.63 77.94 radius=20 optional
  accept 1175

step "Sweep the northern flats for rubble, scorpids, vultures, tortoises and basilisks." when (quest 1110 is active and quest 1110 is not complete) or (quest 1175 is active and quest 1175 is not complete) or (quest 1104 is active and quest 1104 is not complete) or (quest 1105 is active and quest 1105 is not complete) or (quest 1176 is active and quest 1176 is not complete)
  label: a27_flats_north
  goto "Thousand Needles" 71.67 62.2 radius=20 optional when quest 1110 is active
  complete 1110 objective=1 when quest 1110 is active
  > Gather 30 Rocket Car Parts from the loose rubble.
  goto "Thousand Needles" 74.18 60.72 radius=20 optional when quest 1175 is active
  complete 1175 objective=1 when quest 1175 is active
  > Defeat 10 Saltstone Basilisks.
  goto "Thousand Needles" 76.63 59.43 radius=20 optional when quest 1104 is active
  complete 1104 objective=1 when quest 1104 is active
  > Loot 6 Salty Scorpid Venom from scorpids.
  goto "Thousand Needles" 81.3 57.84 radius=20 optional when quest 1105 is active
  complete 1105 objective=1 when quest 1105 is active
  > Loot 9 Hardened Tortoise Shells from Sparkleshells.
  goto "Thousand Needles" 78.06 63.35 radius=20 optional when quest 1176 is active
  complete 1176 objective=1 when quest 1176 is active
  > Loot 10 Hollow Vulture Bones from the scavengers.

step "Finish the Saltstone packs south of the track." when (quest 1175 is active and quest 1175 is not complete)
  label: a27_flats_south
  goto "Thousand Needles" 78 87.29 radius=20 optional when quest 1175 is active
  complete 1175 objective=2 when quest 1175 is active
  > Defeat 10 Saltstone Crystalhides.
  goto "Thousand Needles" 78.42 87.31 radius=20 optional when quest 1175 is active
  complete 1175 objective=3 when quest 1175 is active
  > Defeat 6 Saltstone Gazers.

step "TURN IN [A Bump in the Road] to Trackmaster Zherin." when quest 1175 is complete and quest 1175 is active
  label: a27_q1175_back
  goto "Thousand Needles" 81.63 77.94 radius=20 optional
  turnin 1175

step "TURN IN [Load Lightening] to Pozzik." when quest 1176 is complete and quest 1176 is active
  label: a27_q1176_back
  goto "Thousand Needles" 80.19 75.88 radius=20 optional
  turnin 1176

step "ACCEPT [Goblin Sponsorship] from Pozzik." when quest 1176 is completed and quest 1178 is not active and quest 1178 is not completed
  label: a27_gazlowe
  goto "Thousand Needles" 80.19 75.88 radius=20 optional
  accept 1178

step "TURN IN [Hardened Shells] to Wizzle Brassbolts." when quest 1105 is complete and quest 1105 is active
  label: a27_q1105_back
  goto "Thousand Needles" 78.14 77.12 radius=20 optional
  turnin 1105
  note: SKIP [Encrusted Tail Fins] if Wizzle offers it. It is a group quest at the Vile Reef.

step "TURN IN [Salt Flat Venom] to Fizzle Brassbolts." when quest 1104 is complete and quest 1104 is active
  label: a27_q1104_back
  goto "Thousand Needles" 78.06 77.12 radius=20 optional
  turnin 1104

step "ACCEPT [Martek the Exiled] from Fizzle Brassbolts." when quest 1104 is completed and quest 1105 is completed and quest 1106 is not active and quest 1106 is not completed
  label: a27_martek
  goto "Thousand Needles" 78.06 77.12 radius=20 optional
  accept 1106

step "TURN IN [Rocket Car Parts] to Kravel Koalbeard." when quest 1110 is complete and quest 1110 is active
  label: a27_q1110_back
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  turnin 1110

step "Leave the flats by the southern road to Gadgetzan." when zone is "Thousand Needles"
  label: a27_tanaris_pass
  goto "Thousand Needles" 74.2 93.6 radius=20

step "Follow the road into Gadgetzan."
  label: book1302
  goto "Tanaris" 52.0 28.0 radius=20
  note: Cross the pass and continue south into Gadgetzan.

step "TAKE FP Bera Stonehammer, Gadgetzan (51.0, 29.3)."
  label: book1303
  goto "Tanaris" 51.0 29.3 radius=20 optional
  taxi "Gadgetzan"

step "SET HEARTH Make Gadgetzan your home with Innkeeper Fizzgrimble (52.5, 27.9)."
  label: book1304
  > SKIP [Troll Temper]. Its trolls are inside Zul'Farrak. when level >= 40 and quest 3042 is available
  > Marin's [The Thirsty Goblin] is scheduled for the Thistleshrub Valley hunt in Chapter 31. when level >= 44 and quest 2605 is available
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
  note: Leave [Thistleshrub Valley] for the Chapter 31 desert circuit. SKIP [Scarab Shells] if Tran'rek offers it. The shells are in Zul'Farrak.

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

step "TURN IN [Coming to Collect] to Fizbuz Mithril." when game is forever and quest 95312 is active and quest 95312 is complete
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

step "BOAT Board the ship and ride to Powderfuse Port." when game is forever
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

step "TURN IN [Consolation Prize] to Friz Frazzlespark." when game is forever and quest 95472 is active and quest 95472 is complete and zone is "Riverglades"
  label: f27_return95472_early
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95472

step "ACCEPT [From Port to Port] from Friz Frazzlespark." when game is forever and level >= 40 and quest 95219 is not active and quest 95219 is not completed and zone is "Riverglades"
  label: f27_get95219_early
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95219
  note: Keep the cask for Feathermoon in Chapter 28. Choose Next if unavailable.

step "ACCEPT [I Know a Guy] from Friz Frazzlespark." when game is forever and zone is "Riverglades" and level >= 36 and quest 95294 is completed and quest 95295 is not active and quest 95295 is not completed
  label: cp14_95295_friz_early_return
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95295
  note: Carry for the existing Chapter 34 Booty Bay circuit.

step "Return to the Steamwheedle ship at Powderfuse Port." when game is forever and zone is "Riverglades"
  label: friz_early_return
  goto "Riverglades" 80.6 54.6 radius=20
  note: SKIP [Smuggler's Paradise] if offered here. Its inland circuit belongs to Chapter 26a.

step "BOAT Ride the return ship to Steamwheedle Port." when game is forever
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
  note: Deliver Stoley's Debt first on this route; the shipment is then available.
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

step "ACCEPT [Water Pouch Bounty] from Spigot Operator Luglunket." when level >= 40 and quest 1707 is completed and item 8483 >= 5 and quest 1878 is not active and quest 1878 is not completed
  label: a27_spare_pouches_early
  optional
  goto "Tanaris" 52.49 28.45 radius=20 optional
  accept 1878
  note: Use five spare Wastewander Water Pouches from the bandit hunts.

step "TURN IN [Water Pouch Bounty] to Spigot Operator Luglunket." when quest 1878 is complete and quest 1878 is active
  label: a27_spare_turn_early
  optional
  goto "Tanaris" 52.49 28.45 radius=20 optional
  turnin 1878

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

step "ACCEPT [Water Pouch Bounty] from Spigot Operator Luglunket." when level >= 40 and quest 1707 is completed and item 8483 >= 5 and quest 1878 is not active and quest 1878 is not completed
  label: a27_spare_pouches_late
  optional
  goto "Tanaris" 52.49 28.45 radius=20 optional
  accept 1878
  note: Use five spare Wastewander Water Pouches from the bandit hunts.

step "TURN IN [Water Pouch Bounty] to Spigot Operator Luglunket." when quest 1878 is complete and quest 1878 is active
  label: a27_spare_turn_late
  optional
  goto "Tanaris" 52.49 28.45 radius=20 optional
  turnin 1878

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
  note: Collect the shipment in the pirate building during the existing hunt.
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
  note: Open pirate footlockers while hunting. Accept Ship Schedules if you find a schedule; do not make a dedicated search for this optional drop-started quest.

step "ACCEPT [Ship Schedules] from the Ship Schedule." when quest 2876 is not completed and quest 2876 is not active and item 9250 >= 1
  label: book1338
  goto "Tanaris" 73.0 46.0 radius=20 optional
  use 9250
  accept 2876

step "Open Pirate's Footlockers for all three map fragments. Combine them into Cuergo's Treasure Map." when quest 2882 is not active and quest 2882 is not completed and item 9245 < 1
  label: loot_map
  optional
  goto "Tanaris" 73 46 radius=20 optional
  collect 9245 count=1

step "ACCEPT [Cuergo's Gold] from the assembled treasure map. Carry for the southern Tanaris circuit in Chapter 31." when quest 2882 is not completed and quest 2882 is not active and item 9245 >= 1
  label: book1338a
  optional
  goto "Tanaris" 73 46 radius=20 optional
  use 9245
  accept 2882

step "Keep the OOX-17/TN Distress Beacon if it drops during your normal objectives." when level >= 43 and quest 351 is not active and quest 351 is not completed and item 8623 < 1
  label: book1344a
  optional
  note: Do not hunt solely for this random drop.

step "ACCEPT [Find OOX-17/TN!] by using the beacon; carry to the robot on the southern Tanaris circuit of Chapter 31." when level >= 43 and quest 351 is not completed and quest 351 is not active and item 8623 >= 1
  label: book1344b
  use 8623
  accept 351

step "Leave Lost Rigger Cove through the same beach tunnel."
  label: cp14_cove_return
  requires: cove_approach
  goto "Tanaris" 68.5 41.4 radius=20

step "TURN IN [WANTED: Andre Firebeard] to Security Chief Bilgewhizzle." when quest 2875 is active
  label: book1339
  goto "Tanaris" 67.1 23.9 radius=20 optional
  turnin 2875

step "TURN IN [Dunemaul Dues] to Security Chief Bilgewhizzle." when game is forever and quest 97530 is active and quest 97530 is complete
  label: f27_return97530
  goto "Tanaris" 67.06 23.89 radius=20 optional
  turnin 97530

step "ACCEPT [Dunemaul Dues] from Security Chief Bilgewhizzle." when game is forever and level >= 40 and quest 2875 is completed and quest 97530 is not active and quest 97530 is not completed
  label: f27_dues_offer
  goto "Tanaris" 67.06 23.89 radius=20 optional
  accept 97530
  note: Carry for the Chapter 31 ogre circuit. Chapter 31 checks again.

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

step "BOAT Board the ship and ride to Powderfuse Port." when game is forever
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

step "ACCEPT [I Know a Guy] from Friz Frazzlespark." when game is forever and zone is "Riverglades" and level >= 36 and quest 95294 is completed and quest 95295 is not active and quest 95295 is not completed
  label: cp14_95295_friz_final_return
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95295
  note: Carry for the existing Chapter 34 Booty Bay circuit.

step "Return to the Steamwheedle ship at Powderfuse Port." when game is forever and zone is "Riverglades"
  label: friz_final_return
  goto "Riverglades" 80.6 54.6 radius=20
  note: SKIP [Smuggler's Paradise] if offered here. Its inland circuit belongs to Chapter 26a.

step "BOAT Ride the return ship to Steamwheedle Port." when game is forever
  label: friz_final_cross
  requires: friz_final_return
  enter "Tanaris"
  note: Get off at the Tanaris pier. Do not reset your hearthstone.

step "Return to Gadgetzan. Hearth if ready, or ride west from the port."
  label: book1345
  goto "Tanaris" 52.5 27.9 radius=35
  note: Keep Gadgetzan as home. Forever continues to Chapter 27a. Classic continues to Chapter 28. If below 43, collect the OOX-17/TN beacon in Chapter 31.
]])
