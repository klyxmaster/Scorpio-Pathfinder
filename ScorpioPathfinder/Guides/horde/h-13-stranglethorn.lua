ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 79007 "... and that note you found"
  quest 79192 "Stepping Stones"
  zone 1436 "Westfall"
  quest 95770 "Locating the Lost City"
  quest 342 "Chapter IV"
  quest 341 "Chapter III"
  quest 340 "Chapter II"
  quest 339 "Chapter I"
  item 4600 "Cherry Grog"
  quest 635 "Crystal in the Mountains"
  item 4614 "Pendant of Myzrael"
  quest 79242 "No Honor Among Thieves"
  quest 79236 "Cherry for Your Thoughts?"
  quest 79235 "On the Lam"
  quest 95748 "The Gurubashi Legends of Old"
  quest 629 "The Vile Reef"
  quest 201 "Investigate the Camp"
  quest 97332 "Twice Misplaced Trust"
  quest 97331 "Zimmix's Great Escape"
  quest 95773 "Enemies in the Water"
  quest 97453 "Weed Whacked"
  quest 5762 "Hemet Nesingwary Jr."
  zone 1413 "The Barrens"
  zone 1411 "Durotar"
  zone 1434 "Stranglethorn Vale"
  zone 1443 "Desolace"
  quest 185 "Tiger Mastery"
  quest 186 "Tiger Mastery"
  quest 187 "Tiger Mastery"
  quest 188 "Tiger Mastery"
  quest 189 "Bloodscalp Ears"
  quest 190 "Panther Mastery"
  quest 191 "Panther Mastery"
  quest 192 "Panther Mastery"
  quest 194 "Raptor Mastery"
  quest 195 "Raptor Mastery"
  quest 196 "Raptor Mastery"
  quest 213 "Hostile Takeover"
  quest 338 "The Green Hills of Stranglethorn"
  quest 568 "The Defense of Grom'gol"
  quest 569 "The Defense of Grom'gol"
  quest 570 "Mok'thardin's Enchantment"
  quest 571 "Mok'thardin's Enchantment"
  quest 572 "Mok'thardin's Enchantment"
  quest 575 "Supply and Demand"
  quest 581 "Hunt for Yenniku"
  quest 582 "Headhunting"
  quest 583 "Welcome to the Jungle"
  quest 596 "Bloody Bone Necklaces"
  quest 605 "Singing Blue Shards"
  quest 638 "Trollbane"
  quest 1178 "Goblin Sponsorship"
  quest 1180 "Goblin Sponsorship"
  quest 1181 "Goblin Sponsorship"
  quest 1182 "Goblin Sponsorship"
  quest 1183 "Goblin Sponsorship"
  quest 5763 "Hunting in Stranglethorn"
  quest 6571 "Warsong Supplies"
  quest 97329 "Where's the Key?"
  item 216616 "Compound Cage Key"
  item 216617 "Kurzen Fighter's Uniform"
  item 277953 "Stolen Shipment"
  quest 95141 "Report to Rog'mar"
  quest 97047 "The Cook in the Cage"
  quest 97048 "Returning to Port"
  quest 97328 "Anything of Value"

guide h-13-stranglethorn
title: Chapter 13: Stranglethorn Vale, Visit 1 (34-38)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 34-38
version: 19
next: h-14-dustwallow

step "FLY Shadowprey to Ratchet via known flight points and take the boat to Booty Bay to collect northern Stranglethorn quests before going north"
  label: book0001
  goto "Desolace" 21.6 74 radius=20 optional
  fly "Ratchet"

step "TURN IN [Goblin Sponsorship] to Gazlowe before boarding the boat." when quest 1178 is active
  label: cp78_sponsor_ratchet_turn
  goto "The Barrens" 62.7 36.2 radius=20 optional
  turnin 1178

step "ACCEPT [Goblin Sponsorship] from Gazlowe." when quest 1178 is completed and quest 1180 is not active and quest 1180 is not completed
  label: cp78_sponsor_ratchet_accept
  goto "The Barrens" 62.7 36.2 radius=20 optional
  accept 1180

step "TAKE the Ratchet boat to Booty Bay"
  label: book0002
  goto "The Barrens" 63.1 38.7 radius=20

step "Remain aboard until Booty Bay."
  label: arrival13
  enter "Stranglethorn Vale"

step "TAKE FP Gringer, Booty Bay (26.8, 77.0)."
  label: book0060
  goto "Stranglethorn Vale" 26.8 77 radius=20 optional
  taxi "Booty Bay"

step "ACCEPT [Supply and Demand] from Drizzlik." when quest 575 is not completed and quest 575 is not active
  label: book0061
  goto "Stranglethorn Vale" 28.3 77.6 radius=20 optional
  accept 575

step "Buy one Cherry Grog from Nixxrax Fillamug at the downstairs bar." when game is forever and ((quest 79235 is active) or (quest 79235 is completed and quest 79236 is not active)) and quest 79236 is not completed
  label: cp29_spf13_first_grog
  optional
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  collect 4600 count=1
  note: Keep one bottle in your bags for Tokal upstairs. If you are short on coin, choose Next and keep the errand for a later inn visit.

step "TURN IN [On the Lam] to Tokal upstairs." when game is forever and quest 79235 is active
  label: cp29_spf13_first_tokal
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  turnin 79235
  note: Take the tavern stairs to the same level as Krazek.

step "ACCEPT [Cherry for Your Thoughts?] from Tokal." when game is forever and level >= 30 and quest 79236 is not active and quest 79236 is not completed and quest 79235 is completed
  label: cp29_spf13_first_cherry
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  accept 79236

step "Get one Cherry Grog for Tokal if your bags are empty." when game is forever and quest 79236 is active and quest 79236 is not complete
  label: cp29_spf13_first_refill
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  complete 79236 objective=1
  note: Nixxrax sells it one floor down. If short on coin, choose Next and keep the errand for a later inn visit.

step "TURN IN [Cherry for Your Thoughts?] to Tokal upstairs." when game is forever and quest 79236 is active and quest 79236 is complete
  label: cp29_spf13_first_reward
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  turnin 79236

step "ACCEPT [No Honor Among Thieves] from Tokal." when game is forever and level >= 30 and quest 79242 is not active and quest 79242 is not completed and quest 79236 is completed
  label: cp29_spf13_first_arathi
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  accept 79242
  note: Keep this for the eastern Arathi coast. At the hideout, speak to Illari herself even if you already have her key.

step "ACCEPT [Singing Blue Shards] from Crank Fizzlebub." when quest 605 is not completed and quest 605 is not active
  label: book0062
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  accept 605

step "ACCEPT [Bloodscalp Ears] from Kebok." when quest 189 is not completed and quest 189 is not active
  label: book0063
  goto "Stranglethorn Vale" 27 77.1 radius=20 optional
  accept 189

step "ACCEPT [Hostile Takeover] from Kebok." when level >= 31 and quest 213 is not completed and quest 213 is not active
  label: book0064
  goto "Stranglethorn Vale" 27 77.1 radius=20 optional
  accept 213

step "ACCEPT [Investigate the Camp] from Krazek." when level >= 28 and quest 201 is not active and quest 201 is not completed
  label: cp60_201_accept
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  accept 201

step "TURN IN [Goblin Sponsorship] to Wharfmaster Lozgil." when quest 1180 is active
  label: book0065
  goto "Stranglethorn Vale" 26.3 73.6 radius=20 optional
  turnin 1180

step "ACCEPT [Goblin Sponsorship] from Wharfmaster Lozgil." when quest 1181 is not completed and quest 1181 is not active and quest 1180 is completed
  label: book0066
  goto "Stranglethorn Vale" 26.3 73.6 radius=20 optional
  accept 1181

step "SPEAK with Wharfmaster Lozgil for the Warsong Axe Shipment while Warsong Supplies is active" when quest 6571 is active
  label: axe
  goto "Stranglethorn Vale" 26.3 73.6 radius=20 optional
  complete 6571 objective=2
  > Obtain Warsong Axe Shipment from Wharfmaster Lozgil.

step "TURN IN [Goblin Sponsorship] to Baron Revilgaz." when quest 1181 is active
  label: book0067
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  turnin 1181

step "ACCEPT [Goblin Sponsorship] from Baron Revilgaz." when quest 1182 is not completed and quest 1182 is not active and quest 1181 is completed
  label: book0068
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  accept 1182

step "FLY Booty Bay to Grom'gol" when taxi "Grom'gol" is known
  label: north
  goto "Stranglethorn Vale" 26.8 77 radius=20 optional
  fly "Grom'gol"

step "Follow the main road north to Grom'gol if the flight path is unknown." when taxi "Grom'gol" is not known
  label: walknorth
  goto "Stranglethorn Vale" 32.5 29.3 radius=20

step "TAKE FP Thysta, Grom'gol (32.5, 29.3)."
  label: book0003
  goto "Stranglethorn Vale" 32.5 29.3 radius=20 optional
  taxi "Grom'gol"

step "ACCEPT [Hunt for Yenniku] from Nimboya." when quest 581 is not completed and quest 581 is not active
  label: book0004
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  accept 581
  note: SKIP [Trollbane] until the final Nimboya visit, before leaving for Arathi.

step "ACCEPT [Bloody Bone Necklaces] from Kin'weelay." when quest 596 is not completed and quest 596 is not active
  label: book0005
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  accept 596

step "ACCEPT [The Vile Reef] from Kin'weelay." when level >= 30 and quest 629 is not active and quest 629 is not completed
  label: cp61_629_accept
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  accept 629

step "ACCEPT [The Gurubashi Legends of Old] from Kin'weelay." when game is forever and quest 629 is completed and quest 95748 is not active and quest 95748 is not completed
  label: cp61_95748_early
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  accept 95748

step "ACCEPT [The Defense of Grom'gol] from Commander Aggro'gosh." when level >= 33 and quest 568 is not completed and quest 568 is not active
  label: book0006
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  accept 568

step "ACCEPT [Enemies in the Water] from Commander Aggro'gosh." when game is forever and quest 95748 is completed and quest 95773 is not completed and quest 95773 is not active
  label: forever95773accept
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  accept 95773
  note: Requires the Gurubashi tablet hand-in. Skip the Drowned City dungeon follow-up.

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when level >= 33 and quest 570 is not completed and quest 570 is not active
  label: book0007
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 570

step "ACCEPT [Weed Whacked] from Gemmil." when level >= 33 and game is forever and quest 97453 is not completed and quest 97453 is not active
  label: forever97453accept
  goto "Stranglethorn Vale" 32.8 28.4 radius=20 optional
  accept 97453

step "KILL 6 Carnivorous Weeds just east of Grom'gol for [Weed Whacked]." when game is forever and quest 97453 is active and quest 97453 is not complete
  label: forever97453complete
  goto "Stranglethorn Vale" 33.6 27.6 radius=20 optional
  complete 97453

step "TURN IN [Weed Whacked] to Nerrist." when game is forever and quest 97453 is active and quest 97453 is complete
  label: forever97453turnin
  goto "Stranglethorn Vale" 32.7 29.2 radius=20 optional
  turnin 97453

step "ACCEPT [Welcome to the Jungle] from Barnil Stonepot." when quest 583 is not completed and quest 583 is not active
  label: book0021
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 583

step "Walk into the hunters' camp until you get exploration credit." when quest 201 is active and quest 201 is not complete
  label: cp60_201_complete
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  complete 201

step "Leave Grom'gol by the west shore and swim north toward Westfall." when game is forever and (quest 79007 is active or (quest 79007 is completed and quest 79192 is not active and quest 79192 is not completed))
  label: cp112_bag_swim_start
  goto "Stranglethorn Vale" 30.5 29.3 radius=20
  note: Stay in coastal water, not deep ocean. Swim north along the shoreline past the northern zone boundary; avoid land guards.


step "Reach the ruined Alexston Farmstead from the Westfall coast." when game is forever and (quest 79007 is active or (quest 79007 is completed and quest 79192 is not active and quest 79192 is not completed))
  label: cp112_bag_westfall
  goto "Westfall" 37.41 50.7 radius=20
  note: Leave the water west of the farm, approach the ruined cart from the west. Do not go through Sentinel Hill or Moonbrook.


step "TURN IN [... and that note you found]." when game is forever and quest 79007 is active
  label: cp112_bag_note_reward
  goto "Westfall" 37.41 50.7 radius=20 optional
  turnin 79007
  note: Click the Burned-Out Remains near the cart.


step "ACCEPT [Stepping Stones]." when game is forever and level >= 14 and quest 79192 is not active and quest 79192 is not completed and quest 79007 is completed
  label: cp112_bag_stepping
  goto "Westfall" 37.43 50.85 radius=20 optional
  accept 79192
  note: Click the Nailed Plank beside the remains.


step "Return by the same coast to Grom'gol." when game is forever and quest 79192 is active
  label: cp112_bag_swim_return
  goto "Stranglethorn Vale" 30.5 29.3 radius=20
  note: Swim south, staying in coastal water. Return to the camp, then resume the northern Stranglethorn circuit.

step "TURN IN [Hemet Nesingwary Jr.] to Hemet Nesingwary Jr." when quest 5762 is active
  label: spf13_5762_turnin
  goto "Stranglethorn Vale" 35.66 10.81 radius=20 optional
  turnin 5762

step "TURN IN [Hunting in Stranglethorn] to Hemet Nesingwary. [IF CARRIED]" when quest 5763 is active
  label: book0022
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 5763

step "TURN IN [Welcome to the Jungle] to Hemet Nesingwary." when quest 583 is active
  label: book0023
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 583

step "ACCEPT [The Green Hills of Stranglethorn] from Barnil Stonepot" when quest 338 is not completed and quest 338 is not active and quest 583 is completed and ((item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1) or (item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1) or (item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1) or (item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1) or quest 339 is completed or quest 340 is completed or quest 341 is completed or quest 342 is completed)
  label: greenhills
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 338

step "SAVE all Green Hills of Stranglethorn pages from humanoids around the zone; complete the chapter quests as pages accumulate. Retain missing-page chapters for the return visit." when quest 338 is active
  label: pages

step "ACCEPT [Tiger Mastery] from Ajeck Rouack." when quest 185 is not completed and quest 185 is not active and quest 583 is completed
  label: book0024
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  accept 185

step "ACCEPT [Panther Mastery] from Sir S. J. Erlgadin." when quest 190 is not completed and quest 190 is not active and quest 583 is completed
  label: book0025
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  accept 190

step "ACCEPT [Raptor Mastery] from Hemet Nesingwary." when quest 194 is not completed and quest 194 is not active and quest 583 is completed
  label: book0026
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  accept 194

step "Tiger Mastery and nearby quests" when (quest 185 is active) or (quest 190 is active) or (quest 575 is active) or (quest 605 is active)
  label: grouped_book0027
  goto "Stranglethorn Vale" 35.5 12 radius=20 optional when quest 185 is active
  complete 185 when quest 185 is active
  > KILL 10 Young Stranglethorn Tiger
  goto "Stranglethorn Vale" 40.3 11.2 radius=20 optional when quest 190 is active
  complete 190 when quest 190 is active
  > KILL 10 Young Panther
  goto "Stranglethorn Vale" 37.3 10.9 radius=20 optional when quest 575 is active
  complete 575 when quest 575 is active
  > KILL River Crocolisk until you have 2 Large River Crocolisk Skin
  goto "Stranglethorn Vale" 34.3 6.1 radius=20 optional when quest 605 is active
  complete 605 when quest 605 is active
  > KILL Stone Maw Basilisk until you have 10 Singing Crystal Shard

step "ACCEPT [Anything of Value] from Thoroughly Scavenged Supplies." when game is forever and level >= 30 and quest 97328 is not active and quest 97328 is not completed
  label: get97328
  goto "Stranglethorn Vale" 31.62 12.93 radius=20 optional
  accept 97328
  note: Check the wreckage before entering the ruins. If there is no offer, use Next and retry after the key.

step "ACCEPT [Where's the Key?] from Zimmix Sputterspark." when game is forever and level >= 30 and quest 97329 is not completed and quest 97329 is not active
  label: forever97329accept
  goto "Stranglethorn Vale" 23.5 12.8 radius=20 optional
  accept 97329

step "Open the crates in Zul'Kunda for 8 Stolen Shipments." when game is forever and quest 97328 is active and quest 97328 is not complete
  label: loot277953
  goto "Stranglethorn Vale" 24.25 12.24 radius=20 optional
  collect 277953 count=8 for=97328
  complete 97328
  note: Collect the shipments while hunting for the Primitive Key; stay on the southern and eastern edges.

step "COMPLETE [Where's the Key?]: Primitive Key. Collect 1 Primitive Key from Bloodscalp Beastmasters and Scouts." when game is forever and quest 97329 is active
  label: forever97329complete
  goto "Stranglethorn Vale" 26.27 13.39 radius=20 optional
  complete 97329

step "TURN IN [Where's the Key?] to Zimmix Sputterspark." when (game is forever and quest 97329 is active) and quest 97329 is complete
  label: forever97329turnin
  goto "Stranglethorn Vale" 23.5 12.8 radius=20 optional
  turnin 97329

step "SKIP [Zimmix's Great Escape] on the solo route. Goblin escort with ambushes." when game is forever and quest 97329 is completed and quest 97331 is not completed and quest 97331 is not active
  label: forever97331accept
  goto "Stranglethorn Vale" 23.5 12.8 radius=20 optional
  note: Accept manually only if you choose this detour.

step "Follow Zimmix out of the ruins. Defend him until you receive credit." when game is forever and quest 97331 is active and quest 97331 is not complete
  label: do97331
  optional
  complete 97331
  note: Follow the goblin once he moves.

step "ACCEPT [Anything of Value] from Thoroughly Scavenged Supplies." when game is forever and level >= 30 and quest 97328 is not active and quest 97328 is not completed and quest 97329 is completed
  label: wreckRetry
  goto "Stranglethorn Vale" 31.62 12.93 radius=20 optional
  accept 97328
  note: If the wreckage has no quest after the key, continue to the hunters' camp.

step "Open the crates in Zul'Kunda for 8 Stolen Shipments." when game is forever and quest 97328 is active and quest 97328 is not complete
  label: shipRetry
  goto "Stranglethorn Vale" 24.98 13.05 radius=20 optional
  collect 277953 count=8 for=97328
  complete 97328
  note: Check 25.24, 12.85 and 23.10, 12.50 for extra shipments.

step "Raptor Mastery and nearby quests" when (quest 194 is active)
  label: grouped_book0029
  goto "Stranglethorn Vale" 25.8 16.1 radius=20 optional when quest 194 is active
  complete 194 when quest 194 is active
  > KILL 10 Stranglethorn Raptor

step "Hunt for Yenniku and nearby quests" when (quest 581 is active) or (quest 596 is active) or (quest 189 is active)
  label: grouped_book0009
  goto "Stranglethorn Vale" 31.3 18.1 radius=20 optional when quest 581 is active
  complete 581 when quest 581 is active
  > KILL Bloodscalp Warrior until you have 9 Bloodscalp Tusk
  goto "Stranglethorn Vale" 31.3 18.1 radius=20 optional when quest 596 is active
  complete 596 when quest 596 is active
  > KILL Bloodscalp Warrior until you have 25 Bloody Bone Necklace
  goto "Stranglethorn Vale" 31.3 18.1 radius=20 optional when quest 189 is active
  complete 189 when quest 189 is active
  > KILL Bloodscalp Warrior until you have 15 Bloodscalp Ear

step "ACCEPT [Chapter I] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 339 is not completed and quest 339 is not active and item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1
  label: cp29_pages1_book0031
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 339
  optional

step "TURN IN [Chapter I] to Barnil Stonepot. [IF YOU HAVE PAGES 1, 4, 6, 8]" when quest 339 is active and quest 339 is complete
  label: cp29_pages1_book0032
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 339
  optional

step "ACCEPT [Chapter II] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 340 is not completed and quest 340 is not active and item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1
  label: cp29_pages1_book0033
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 340
  optional

step "TURN IN [Chapter II] to Barnil Stonepot. [IF YOU HAVE PAGES 10, 11, 14, 16]" when quest 340 is active and quest 340 is complete
  label: cp29_pages1_book0034
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 340
  optional

step "ACCEPT [Chapter III] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 341 is not completed and quest 341 is not active and item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1
  label: cp29_pages1_book0035
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 341
  optional

step "TURN IN [Chapter III] to Barnil Stonepot. [IF YOU HAVE PAGES 18, 20, 21, 24]" when quest 341 is active and quest 341 is complete
  label: cp29_pages1_book0036
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 341
  optional

step "ACCEPT [Chapter IV] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 342 is not completed and quest 342 is not active and item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1
  label: cp29_pages1_book0037
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 342
  optional

step "TURN IN [Chapter IV] to Barnil Stonepot. [IF YOU HAVE PAGES 25, 26, 27]" when quest 342 is active and quest 342 is complete
  label: cp29_pages1_book0038
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 342
  optional

step "TURN IN [The Green Hills of Stranglethorn] to Barnil Stonepot." when quest 338 is active and quest 338 is complete
  label: cp29_pages1_spf17_338_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 338
  note: Ready once all four chapters are handed in. Otherwise keep collecting pages; Barnil takes them any time you pass Nesingwary's camp.

step "TURN IN [Tiger Mastery] to Ajeck Rouack." when (quest 185 is active) and quest 185 is complete
  label: book0034
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  turnin 185

step "ACCEPT [Tiger Mastery] from Ajeck Rouack." when quest 186 is not completed and quest 186 is not active and quest 185 is completed
  label: book0037
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  accept 186

step "TURN IN [Panther Mastery] to Sir S. J. Erlgadin." when (quest 190 is active) and quest 190 is complete
  label: book0035
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  turnin 190

step "ACCEPT [Panther Mastery] from Sir S. J. Erlgadin." when quest 191 is not completed and quest 191 is not active and quest 190 is completed
  label: book0038
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  accept 191

step "TURN IN [Raptor Mastery] to Hemet Nesingwary." when (quest 194 is active) and quest 194 is complete
  label: book0036
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 194

step "ACCEPT [Raptor Mastery] from Hemet Nesingwary." when quest 195 is not completed and quest 195 is not active and quest 194 is completed
  label: book0039
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  accept 195

step "Tiger Mastery and nearby quests" when (quest 186 is active) or (quest 191 is active)
  label: grouped_book0040
  goto "Stranglethorn Vale" 29.9 12 radius=20 optional when quest 186 is active
  complete 186 when quest 186 is active
  > KILL 10 Stranglethorn Tiger
  goto "Stranglethorn Vale" 29.4 13.1 radius=20 optional when quest 191 is active
  complete 191 when quest 191 is active
  > KILL 10 Panther

step "ACCEPT [Chapter I] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 339 is not completed and quest 339 is not active and item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1
  label: cp29_pages2_book0031
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 339
  optional

step "TURN IN [Chapter I] to Barnil Stonepot. [IF YOU HAVE PAGES 1, 4, 6, 8]" when quest 339 is active and quest 339 is complete
  label: cp29_pages2_book0032
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 339
  optional

step "ACCEPT [Chapter II] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 340 is not completed and quest 340 is not active and item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1
  label: cp29_pages2_book0033
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 340
  optional

step "TURN IN [Chapter II] to Barnil Stonepot. [IF YOU HAVE PAGES 10, 11, 14, 16]" when quest 340 is active and quest 340 is complete
  label: cp29_pages2_book0034
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 340
  optional

step "ACCEPT [Chapter III] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 341 is not completed and quest 341 is not active and item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1
  label: cp29_pages2_book0035
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 341
  optional

step "TURN IN [Chapter III] to Barnil Stonepot. [IF YOU HAVE PAGES 18, 20, 21, 24]" when quest 341 is active and quest 341 is complete
  label: cp29_pages2_book0036
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 341
  optional

step "ACCEPT [Chapter IV] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 342 is not completed and quest 342 is not active and item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1
  label: cp29_pages2_book0037
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 342
  optional

step "TURN IN [Chapter IV] to Barnil Stonepot. [IF YOU HAVE PAGES 25, 26, 27]" when quest 342 is active and quest 342 is complete
  label: cp29_pages2_book0038
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 342
  optional

step "TURN IN [The Green Hills of Stranglethorn] to Barnil Stonepot." when quest 338 is active and quest 338 is complete
  label: cp29_pages2_spf17_338_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 338
  note: Ready once all four chapters are handed in. Otherwise keep collecting pages; Barnil takes them any time you pass Nesingwary's camp.

step "TURN IN [Tiger Mastery] to Ajeck Rouack." when (quest 186 is active) and quest 186 is complete
  label: book0043
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  turnin 186

step "ACCEPT [Tiger Mastery] from Ajeck Rouack." when quest 187 is not completed and quest 187 is not active and quest 186 is completed
  label: book0049
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  accept 187

step "TURN IN [Panther Mastery] to Sir S. J. Erlgadin." when (quest 191 is active) and quest 191 is complete
  label: book0044
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  turnin 191

step "ACCEPT [Panther Mastery] from Sir S. J. Erlgadin." when quest 192 is not completed and quest 192 is not active and quest 191 is completed
  label: book0045
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  accept 192

step "ACCEPT [The Cook in the Cage] from Wendel Mathers in the cage." when level >= 33 and game is forever and level >= 30 and quest 97047 is not active and quest 97047 is not completed
  label: get97047
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  accept 97047
  note: Take the key and uniform during this cave expedition.

step "Enter the Kurzen cave. Clear the entrance first." when game is forever and quest 97047 is active and quest 97047 is not complete
  label: kurzenIn
  goto "Stranglethorn Vale" 45.45 8.43 radius=20

step "Follow the tunnel toward the Headshrinkers." when game is forever and quest 97047 is active and quest 97047 is not complete
  label: kurzenFork
  goto "Stranglethorn Vale" 46.70 7.00 radius=20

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
  complete 97047

step "Retrace the tunnel west." when game is forever and quest 97047 is active
  label: kurzenBack
  requires: kurzenDeep
  goto "Stranglethorn Vale" 47.93 6.79 radius=20

step "Follow the incline back to the entrance passage." when game is forever and quest 97047 is active
  label: kurzenOut
  requires: kurzenIn
  goto "Stranglethorn Vale" 46.70 7.00 radius=20

step "Exit the cave toward the cages." when game is forever and quest 97047 is active
  label: kurzenExit
  requires: kurzenIn
  goto "Stranglethorn Vale" 45.45 8.43 radius=20

step "TURN IN [The Cook in the Cage] to Wendel Mathers." when game is forever and quest 97047 is active and quest 97047 is complete
  label: give97047
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  turnin 97047
  note: Take [Returning to Port] before you leave the cage.

step "ACCEPT [Returning to Port] from Wendel Mathers." when game is forever and level >= 30 and quest 97048 is not active and quest 97048 is not completed and quest 97047 is completed
  label: get97048
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  accept 97048
  note: Report to Captain Aransas on the return to Booty Bay.

step "KILL 10 Elder Stranglethorn Tiger around (33.4, 18.5) for [Tiger Mastery]." when quest 187 is active
  label: book0050
  goto "Stranglethorn Vale" 33.4 18.5 radius=20 optional
  complete 187
  > KILL 10 Elder Stranglethorn Tiger

step "TURN IN [Tiger Mastery] to Ajeck Rouack." when (quest 187 is active) and quest 187 is complete
  label: book0051
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  turnin 187

step "ACCEPT [Tiger Mastery] from Ajeck Rouack." when quest 188 is not completed and quest 188 is not active and quest 187 is completed
  label: book0052
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  accept 188

step "KILL Sin'Dall around (32.2, 17.4) until you have 1 Paw of Sin'Dall for [Tiger Mastery]." when level >= 33 and quest 188 is active and quest 188 is not complete
  label: book0053
  goto "Stranglethorn Vale" 32.2 17.4 radius=20 optional
  complete 188
  > KILL Sin'Dall until you have 1 Paw of Sin'Dall

step "TURN IN [Tiger Mastery] to Ajeck Rouack." when (quest 188 is active) and quest 188 is complete
  label: book0054
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  turnin 188

step "ACCEPT [The Defense of Grom'gol] from Commander Aggro'gosh." when level >= 33 and quest 568 is not completed and quest 568 is not active
  label: cp77_retry_book0006
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  accept 568

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when level >= 33 and quest 570 is not completed and quest 570 is not active
  label: cp77_retry_book0007
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 570

step "ACCEPT [Weed Whacked] from Gemmil." when level >= 33 and game is forever and quest 97453 is not completed and quest 97453 is not active
  label: cp77_retry_forever97453accept
  goto "Stranglethorn Vale" 32.8 28.4 radius=20 optional
  accept 97453

step "KILL 6 Carnivorous Weeds just east of Grom'gol for [Weed Whacked]." when game is forever and quest 97453 is active and quest 97453 is not complete
  label: cp77_retry_forever97453complete
  goto "Stranglethorn Vale" 33.6 27.6 radius=20 optional
  complete 97453

step "TURN IN [Weed Whacked] to Nerrist." when game is forever and quest 97453 is active and quest 97453 is complete
  label: cp77_retry_forever97453turnin
  goto "Stranglethorn Vale" 32.7 29.2 radius=20 optional
  turnin 97453

step "The Defense of Grom'gol and nearby quests" when (quest 568 is active) or (level >= 31 and quest 195 is active)
  label: grouped_book0011
  goto "Stranglethorn Vale" 36.2 23.3 radius=20 optional when quest 568 is active
  complete 568 when quest 568 is active
  > KILL 15 Lashtail Raptor
  goto "Stranglethorn Vale" 36.2 23.3 radius=20 optional when level >= 31 and quest 195 is active
  complete 195 when level >= 31 and quest 195 is active
  > KILL 10 Lashtail Raptor

step "Swim to the northern outer reef and LOOT 10 Brinescale Tridents from Brinescale Skirmishers." when game is forever and level >= 34 and quest 95773 is active and quest 95773 is not complete
  label: forever95773complete
  goto "Stranglethorn Vale" 23.4 20.2 radius=25 optional
  goto "Stranglethorn Vale" 22.0 21.6 radius=25 optional
  complete 95773 objective=1
  > LOOT 10 Brinescale Tridents from Brinescale Skirmishers.
  note: Stay on the outer northern and western edge; avoid the elite Saltscale murlocs further south-east.

step "Collect the Tablet Shard at the outer western edge of the Vile Reef." when quest 629 is active and quest 629 is not complete
  label: cp61_629_collect
  goto "Stranglethorn Vale" 24.2 22.4 radius=20 optional
  goto "Stranglethorn Vale" 23.5 22.5 radius=20 optional
  collect 4094 count=1 for=629
  complete 629
  note: Swim from open water; stay west of the eastern ruins, Gazban and elite murlocs. Surface for air. Use the outer reef approach only; do not swim through the elite camp.

step "If the Pendant of Myzrael dropped during the troll hunts, use it to ACCEPT [Crystal in the Mountains]" when level >= 30 and item 4614 >= 1 and quest 635 is not active and quest 635 is not completed
  label: cp29_myzrael_pick
  use 4614
  accept 635
  note: Carry to Arathi in Chapter 15. Do not hunt separately for the rare pendant.

step "TURN IN [Hunt for Yenniku] to Nimboya." when (quest 581 is active) and quest 581 is complete
  label: book0014
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  turnin 581

step "ACCEPT [Headhunting] from Nimboya." when level >= 32 and quest 582 is not completed and quest 582 is not active and quest 581 is completed
  label: book0015
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  accept 582

step "TURN IN [Bloody Bone Necklaces] to Kin'weelay." when (quest 596 is active) and quest 596 is complete
  label: book0016
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  turnin 596

step "TURN IN [The Vile Reef] to Kin'weelay." when quest 629 is active and quest 629 is complete
  label: cp61_629_turn
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  turnin 629

step "ACCEPT [The Gurubashi Legends of Old] from Kin'weelay." when game is forever and quest 629 is completed and quest 95748 is not active and quest 95748 is not completed
  label: cp61_95748_accept
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  accept 95748

step "ACCEPT [The Defense of Grom'gol] from Commander Aggro'gosh." when level >= 33 and quest 568 is not completed and quest 568 is not active
  label: cp77_late568
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  accept 568

step "The Defense of Grom'gol and nearby quests" when quest 568 is active and quest 568 is not complete
  label: cp77_late568_hunt
  goto "Stranglethorn Vale" 36.2 23.3 radius=20 optional when quest 568 is active
  complete 568 when quest 568 is active
  > KILL 15 Lashtail Raptor

step "TURN IN [The Defense of Grom'gol] to Commander Aggro'gosh." when (quest 568 is active) and quest 568 is complete
  label: book0017
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  turnin 568

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when level >= 33 and quest 570 is not completed and quest 570 is not active
  label: cp77_late570
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 570

step "ACCEPT [The Defense of Grom'gol] from Commander Aggro'gosh." when quest 569 is not completed and quest 569 is not active and quest 568 is completed
  label: book0018
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  accept 569

step "TURN IN [Enemies in the Water] to Commander Aggro'gosh." when game is forever and quest 95773 is active and quest 95773 is complete
  label: forever95773turnin
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  turnin 95773

step "ACCEPT [Report to Rog'mar] from Commander Aggro'gosh." when game is forever and level >= 36 and quest 95141 is not active and quest 95141 is not completed
  label: get95141
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  accept 95141
  note: Deliver at Rog’mar in Chapter 16a. If unavailable, continue.

step "KILL Bloodscalp Headhunter around (22.5, 10.6) until you have 20 Shrunken Head for [Headhunting]." when quest 582 is active
  label: book0030
  goto "Stranglethorn Vale" 22.5 10.6 radius=20 optional
  complete 582
  > KILL Bloodscalp Headhunter until you have 20 Shrunken Head

step "Collect the Fall of Gurubashi tablet on the southern edge of Zul'Kunda." when game is forever and quest 95748 is active and quest 95748 is not complete
  label: cp61_95748_collect
  goto "Stranglethorn Vale" 22.89 12.06 radius=20 optional
  collect 2007 count=1 for=95748
  complete 95748
  note: Use the supplied hide and charcoal as directed by the quest. Stay clear of the deeper temple.

step "Panther Mastery and nearby quests" when level >= 33 and ((quest 192 is active) or (quest 570 is active))
  label: grouped_book0046
  goto "Stranglethorn Vale" 48.1 24.2 radius=20 optional when quest 192 is active
  complete 192 when quest 192 is active
  > KILL 10 Shadowmaw Panther
  goto "Stranglethorn Vale" 48.1 24.2 radius=20 optional when quest 570 is active
  complete 570 objective=1 when quest 570 is active
  > KILL Shadowmaw Panther until you have 8 Shadowmaw Claw.
  complete 570 objective=2 when quest 570 is active
  > KILL Stranglethorn Tigress until you have 1 Pristine Tigress Fang.

step "Collect Tumbled Crystals from Venture Co. Geologists along the eastern shore." when quest 213 is active and quest 213 is not complete
  label: goblincrystals
  goto "Stranglethorn Vale" 46.3 21.4 radius=20 optional when quest 213 is active
  complete 213 when quest 213 is active
  > KILL Venture Co. Geologist until you have 8 Tumbled Crystal


step "LOOT 1 Fuel Regulator Blueprints from Cozzle's Footlocker around (43.3, 20.3) for [Goblin Sponsorship]." when level >= 33 and quest 1182 is active and quest 1182 is not complete
  label: book0073
  goto "Stranglethorn Vale" 43.3 20.3 radius=20 optional
  note: Loot Cozzle's key, then open the footlocker.
  complete 1182 when quest 1182 is active

step "If the Pendant of Myzrael dropped during the troll hunts, use it to ACCEPT [Crystal in the Mountains]" when level >= 30 and item 4614 >= 1 and quest 635 is not active and quest 635 is not completed
  label: cp29_east_cp29_myzrael_pick
  use 4614
  accept 635
  note: Carry to Arathi in Chapter 15. Do not hunt separately for the rare pendant.

step "ACCEPT [Chapter I] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 339 is not completed and quest 339 is not active and item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1
  label: cp29_pages3_book0031
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 339
  optional

step "TURN IN [Chapter I] to Barnil Stonepot. [IF YOU HAVE PAGES 1, 4, 6, 8]" when quest 339 is active and quest 339 is complete
  label: cp29_pages3_book0032
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 339
  optional

step "ACCEPT [Chapter II] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 340 is not completed and quest 340 is not active and item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1
  label: cp29_pages3_book0033
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 340
  optional

step "TURN IN [Chapter II] to Barnil Stonepot. [IF YOU HAVE PAGES 10, 11, 14, 16]" when quest 340 is active and quest 340 is complete
  label: cp29_pages3_book0034
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 340
  optional

step "ACCEPT [Chapter III] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 341 is not completed and quest 341 is not active and item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1
  label: cp29_pages3_book0035
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 341
  optional

step "TURN IN [Chapter III] to Barnil Stonepot. [IF YOU HAVE PAGES 18, 20, 21, 24]" when quest 341 is active and quest 341 is complete
  label: cp29_pages3_book0036
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 341
  optional

step "ACCEPT [Chapter IV] from Barnil Stonepot. [IF YOU HAVE THE PAGES]" when quest 338 is active and quest 342 is not completed and quest 342 is not active and item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1
  label: cp29_pages3_book0037
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 342
  optional

step "TURN IN [Chapter IV] to Barnil Stonepot. [IF YOU HAVE PAGES 25, 26, 27]" when quest 342 is active and quest 342 is complete
  label: cp29_pages3_book0038
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 342
  optional

step "TURN IN [The Green Hills of Stranglethorn] to Barnil Stonepot." when quest 338 is active and quest 338 is complete
  label: cp29_pages3_spf17_338_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 338
  note: Ready once all four chapters are handed in. Otherwise keep collecting pages; Barnil takes them any time you pass Nesingwary's camp.

step "TURN IN [Panther Mastery] to Sir S. J. Erlgadin." when (quest 192 is active) and quest 192 is complete
  label: book0047
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  turnin 192

step "TURN IN [Raptor Mastery] to Hemet Nesingwary." when (quest 195 is active) and quest 195 is complete
  label: book0048
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 195

step "ACCEPT [Raptor Mastery] from Hemet Nesingwary" when quest 195 is completed and quest 196 is not completed and quest 196 is not active
  label: raptor3
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  accept 196

step "TURN IN [Mok'thardin's Enchantment] to Far Seer Mok'thardin." when (quest 570 is active) and quest 570 is complete
  label: book0019
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  turnin 570

step "TURN IN [The Gurubashi Legends of Old] to Kin'weelay." when game is forever and quest 95748 is active and quest 95748 is complete
  label: cp61_95748_turn
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  turnin 95748

step "ACCEPT [Locating the Lost City] from Kin'weelay." when game is forever and level >= 30 and quest 95748 is completed and quest 95770 is not active and quest 95770 is not completed
  label: cp87_lostcity_accept
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  accept 95770
  note: Discovery only; do not enter the dungeon.

step "ACCEPT [Enemies in the Water] from Commander Aggro'gosh." when game is forever and quest 95748 is completed and level >= 30 and quest 95773 is not completed and quest 95773 is not active
  label: cp86_95773_accept
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  accept 95773

step "LOOT 10 Brinescale Tridents from Brinescale Skirmishers on the outer reef." when game is forever and level >= 34 and quest 95773 is active and quest 95773 is not complete
  label: cp86_95773_hunt
  goto "Stranglethorn Vale" 23.4 20.2 radius=25 optional
  goto "Stranglethorn Vale" 22.0 21.6 radius=25 optional
  complete 95773 objective=1
  > LOOT 10 Brinescale Tridents from Brinescale Skirmishers.
  note: Swim from open water; stay northwest of the reef and avoid the elite Saltscale murlocs. Surface regularly.

step "TURN IN [Enemies in the Water] to Commander Aggro'gosh." when game is forever and quest 95773 is active and quest 95773 is complete
  label: cp86_95773_turn
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  turnin 95773

step "ACCEPT [Report to Rog'mar] from Commander Aggro'gosh." when game is forever and level >= 36 and quest 95141 is not active and quest 95141 is not completed
  label: cp86_report_rogmar
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  accept 95141
  note: Carry to Rog'mar in Chapter 16a.

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when quest 572 is not completed and quest 572 is not active and quest 570 is completed
  label: book0020
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 572

step "TURN IN [Headhunting] to Nimboya." when (quest 582 is active) and quest 582 is complete
  label: book0055
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  turnin 582

step "ACCEPT [Trollbane] from Nimboya. [carry to Zengu, Hammerfall  -  Chapter 15]" when level >= 32 and quest 638 is not completed and quest 638 is not active
  label: book0008
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  accept 638

step "If the Pendant of Myzrael dropped during the troll hunts, use it to ACCEPT [Crystal in the Mountains]" when level >= 30 and item 4614 >= 1 and quest 635 is not active and quest 635 is not completed
  label: cp29_late_cp29_myzrael_pick
  use 4614
  accept 635
  note: Carry to Arathi in Chapter 15. Do not hunt separately for the rare pendant.

step "The Defense of Grom'gol and nearby quests" when (level >= 33 and quest 569 is active) or (level >= 36 and (quest 572 is active or quest 196 is active))
  label: grouped_book0031
  goto "Stranglethorn Vale" 37.1 30.8 radius=20 optional when level >= 33 and quest 569 is active
  complete 569 objective=1 when level >= 33 and quest 569 is active
  > KILL 10 Mosh'Ogg Brute.
  complete 569 objective=2 when level >= 33 and quest 569 is active
  > KILL 5 Mosh'Ogg Witch Doctor.
  goto "Stranglethorn Vale" 33.9 38.7 radius=20 optional when level >= 36 and quest 572 is active
  complete 572 when level >= 36 and quest 572 is active
  > KILL Jungle Stalker until you have 10 Jungle Stalker Feather
  goto "Stranglethorn Vale" 33.9 38.7 radius=20 optional when level >= 36 and quest 196 is active
  complete 196 when level >= 36 and quest 196 is active
  > KILL 10 Jungle Stalkers while collecting their feathers for Mok'thardin

step "TURN IN [The Defense of Grom'gol] to Commander Aggro'gosh." when (quest 569 is active) and quest 569 is complete
  label: book0056
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  turnin 569

step "TURN IN [Mok'thardin's Enchantment] to Far Seer Mok'thardin." when (quest 572 is active) and quest 572 is complete
  label: book0057
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  turnin 572

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when quest 571 is not completed and quest 571 is not active and quest 572 is completed
  label: book0058
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 571

step "RETURN to Grom'gol and fly to Booty Bay for turn-ins"
  label: book0059
  goto "Stranglethorn Vale" 32.5 29.3 radius=20 optional
  fly "Booty Bay"
  note: Carry completed Raptor Mastery to the next Nesingwary visit in Chapter 17.

step "TURN IN [Supply and Demand] to Drizzlik." when (quest 575 is active) and quest 575 is complete
  label: book0074
  goto "Stranglethorn Vale" 28.3 77.6 radius=20 optional
  turnin 575

step "Buy one Cherry Grog from Nixxrax Fillamug at the downstairs bar." when game is forever and ((quest 79235 is active) or (quest 79235 is completed and quest 79236 is not active)) and quest 79236 is not completed
  label: cp29_retry_spf13_first_grog
  optional
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  collect 4600 count=1
  note: Keep one bottle in your bags for Tokal upstairs. If you are short on coin, choose Next and keep the errand for a later inn visit.

step "TURN IN [On the Lam] to Tokal upstairs." when game is forever and quest 79235 is active
  label: cp29_retry_spf13_first_tokal
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  turnin 79235
  note: Take the tavern stairs to the same level as Krazek.

step "ACCEPT [Cherry for Your Thoughts?] from Tokal." when game is forever and level >= 30 and quest 79236 is not active and quest 79236 is not completed and quest 79235 is completed
  label: cp29_retry_spf13_first_cherry
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  accept 79236

step "Get one Cherry Grog for Tokal if your bags are empty." when game is forever and quest 79236 is active and quest 79236 is not complete
  label: cp29_retry_spf13_first_refill
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  complete 79236 objective=1
  note: Nixxrax sells it one floor down. If short on coin, choose Next and keep the errand for a later inn visit.

step "TURN IN [Cherry for Your Thoughts?] to Tokal upstairs." when game is forever and quest 79236 is active and quest 79236 is complete
  label: cp29_retry_spf13_first_reward
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  turnin 79236

step "ACCEPT [No Honor Among Thieves] from Tokal." when game is forever and level >= 30 and quest 79242 is not active and quest 79242 is not completed and quest 79236 is completed
  label: cp29_retry_spf13_first_arathi
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  accept 79242
  note: Keep this for the eastern Arathi coast. At the hideout, speak to Illari herself even if you already have her key.

step "TURN IN [Singing Blue Shards] to Crank Fizzlebub." when (quest 605 is active) and quest 605 is complete
  label: book0075
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  turnin 605

step "TURN IN [Bloodscalp Ears] to Kebok." when (quest 189 is active) and quest 189 is complete
  label: book0076
  goto "Stranglethorn Vale" 27 77.1 radius=20 optional
  turnin 189

step "ACCEPT [Hostile Takeover] from Kebok." when level >= 31 and quest 213 is not completed and quest 213 is not active
  label: cp77_retry213
  goto "Stranglethorn Vale" 27 77.1 radius=20 optional
  accept 213

step "TURN IN [Hostile Takeover] to Kebok." when (quest 213 is active) and quest 213 is complete
  label: book0077
  goto "Stranglethorn Vale" 27 77.1 radius=20 optional
  turnin 213

step "TURN IN [Investigate the Camp] to Krazek." when quest 201 is active and quest 201 is complete
  label: cp60_201_turnin
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  turnin 201

step "TURN IN [Goblin Sponsorship] to Baron Revilgaz." when (quest 1182 is active) and quest 1182 is complete
  label: book0078
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  turnin 1182

step "ACCEPT [Goblin Sponsorship] from Baron Revilgaz. [carry to Pozzik, Shimmering Flats  -  Chapter 19]" when quest 1183 is not completed and quest 1183 is not active and quest 1182 is completed
  label: book0079
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  accept 1183

step "TURN IN [Returning to Port] to Captain Aransas." when game is forever and quest 97048 is active
  label: give97048
  goto "Stranglethorn Vale" 27.60 76.60 radius=20 optional
  turnin 97048

step "TURN IN [Anything of Value] to Wharfmaster Lozgil." when game is forever and quest 97328 is active and quest 97328 is complete
  label: wharf97328return
  goto "Stranglethorn Vale" 26.35 73.56 radius=20 optional
  turnin 97328

step "TURN IN [Zimmix's Great Escape] to Wharfmaster Lozgil." when (game is forever and quest 97331 is active) and quest 97331 is complete
  label: forever97331turnin
  goto "Stranglethorn Vale" 26.3 73.6 radius=20 optional
  turnin 97331

step "ACCEPT [Twice Misplaced Trust] from Wharfmaster Lozgil. [carry to Wharfmaster Whizzbuzz, Riverglades  -  Chapter 16a]" when (game is forever and quest 97331 is completed and quest 97332 is not completed and quest 97332 is not active) and quest 97328 is completed and level >= 36
  label: forever97332accept
  goto "Stranglethorn Vale" 26.3 73.6 radius=20 optional
  accept 97332
  note: Carry to Chapter 16a if offered. This branch requires the optional escort.

]])
