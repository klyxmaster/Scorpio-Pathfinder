ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 334 "Package for Thurman"
  quest 333 "Harlan Needs a Resupply"
  quest 332 "Wine Shop Advert"
  quest 399 "Humble Beginnings"
  quest 76 "The Jasperlode Mine"
  quest 62 "The Fargodeep Mine"
  item 1274 "Hops"
  item 814 "Flask of Oil"
  item 1972 "Westfall Deed"
  quest 152 "The Coast Isn't Clear"
  quest 117 "Thunderbrew"
  quest 184 "Furlbrow's Deed"
  zone 1429 "Elwynn Forest"
  zone 1453 "Stormwind City"
  zone 1436 "Westfall"
  quest 9 "The Killing Fields"
  quest 11 "Riverpaw Gnoll Bounty"
  quest 12 "The People's Militia"
  quest 13 "The People's Militia"
  quest 14 "The People's Militia"
  quest 22 "Goretusk Liver Pie"
  quest 64 "The Forgotten Heirloom"
  quest 102 "Patrolling Westfall"
  quest 103 "Keeper of the Flame"
  quest 109 "Report to Gryan Stoutmantle"
  quest 151 "Poor Old Blanchy"
  quest 153 "Red Leather Bandanas"
  quest 36 "Westfall Stew"
  quest 38 "Westfall Stew"
  quest 65 "The Defias Brotherhood"
  quest 6181 "A Swift Message"
  quest 6281 "Continue to Stormwind"
  quest 6261 "Dungar Longdrink"
  quest 6285 "Return to Lewis"
  quest 92742 "Testing the Wells"
  quest 92744 "Murloc Gills"
  quest 92909 "Harvesting the Harvesters"
  quest 123 "The Collector"
  item 1307 "Gold Pickup Schedule"
  quest 93928 "Of Mice and Milk"
  item 254545 "Well Water Sample Kit"
  item 1357 "Captain Sander's Treasure Map"
  item 4358 "Rough Dynamite"
  quest 136 "Captain Sander's Hidden Treasure"
  quest 138 "Captain Sander's Hidden Treasure"
  quest 139 "Captain Sander's Hidden Treasure"
  quest 140 "Captain Sander's Hidden Treasure"
  quest 98021 "Journey to Sentinel Hill"
  quest 91738 "An Apple Treat"
  item 247824 "Thunder Applejack"
  quest 92745 "The State of the Mines"
  quest 92747 "Moonbrook Espionage"
  quest 92748 "Explosive Consultation"
  quest 92749 "A Dynamite Plan"
  quest 92750 "Detonation at a Distance"
  quest 92751 "Detonation at a Distance"
  quest 92752 "Explosive Consultation"
  quest 104 "The Coastal Menace"
  quest 79008 "... and that note you found"
  quest 79192 "Stepping Stones"
  quest 92109 "My First Alchemy Set"
  quest 92110 "My First Real Potion"

guide a-05-westfall
title: Chapter 05: Westfall (12-16)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 12-16
version: 24
next: a-06-redridge

step "TAKE FP Stormwind City from Dungar Longdrink." when zone is "Stormwind City"
  label: spf05_stormwind_fp
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 optional when game is forever
  taxi "Stormwind City"

step "ACCEPT [Wine Shop Advert] from Renato Gallina." when zone is "Stormwind City" and quest 332 is not active and quest 332 is not completed
  label: a05_city332a
  goto "Stormwind City" 63.77 73.61 radius=20 optional when game is forever
  goto "Stormwind City" 57 63.5 radius=20 optional when game is classic
  accept 332

step "ACCEPT [Harlan Needs a Resupply] from Harlan Bagley." when zone is "Stormwind City" and quest 333 is not active and quest 333 is not completed
  label: a05_city333a
  goto "Stormwind City" 62.33 67.96 radius=20 optional when game is forever
  goto "Stormwind City" 55.1 56.2 radius=20 optional when game is classic
  accept 333

step "TURN IN [Harlan Needs a Resupply] to Rema Schneider." when zone is "Stormwind City" and quest 333 is active
  label: a05_city333t
  goto "Stormwind City" 58.1 67.48 radius=20 optional when game is forever
  goto "Stormwind City" 49.7 55.6 radius=20 optional when game is classic
  turnin 333

step "ACCEPT [Package for Thurman] from Rema Schneider." when zone is "Stormwind City" and quest 334 is not active and quest 334 is not completed
  label: a05_city334a
  goto "Stormwind City" 58.1 67.48 radius=20 optional when game is forever
  goto "Stormwind City" 49.7 55.6 radius=20 optional when game is classic
  accept 334

step "TURN IN [Wine Shop Advert] to Suzetta Gallina." when zone is "Stormwind City" and quest 332 is active
  label: a05_city332t
  goto "Stormwind City" 60.28 76.76 radius=20 optional when game is forever
  goto "Stormwind City" 52.5 67.6 radius=20 optional when game is classic
  turnin 332

step "TURN IN [Package for Thurman] to Thurman Schneider." when zone is "Stormwind City" and quest 334 is active
  label: a05_city334t
  goto "Stormwind City" 52.6 83.41 radius=20 optional when game is forever
  goto "Stormwind City" 42.5 76.2 radius=20 optional when game is classic
  turnin 334

step "ACCEPT [Humble Beginnings] from Baros Alexston." when level >= 10 and zone is "Stormwind City" and quest 399 is not active and quest 399 is not completed
  label: a05_compass_pick
  goto "Stormwind City" 57.75 47.84 radius=20 optional when game is forever
  goto "Stormwind City" 49.2 30.3 radius=20 optional when game is classic
  accept 399

step "Follow the city streets to the Valley of Heroes." when zone is "Stormwind City"
  label: spf05_stormwind_gate
  goto "Stormwind City" 63.0 73.0 radius=20 when game is classic
  goto "Stormwind City" 69.2 82.4 radius=20 when game is forever
  note: Keep to the streets and bridges toward the main city entrance.

step "Leave Stormwind through the main gate into Elwynn Forest." when zone is "Stormwind City"
  label: spf05_stormwind_exit
  enter "Elwynn Forest"
  note: Cross the bridge through the Valley of Heroes and continue down the entrance road.

step "Follow the entrance road away from Stormwind." when zone is "Elwynn Forest"
  label: spf05_elwynn_entrance
  goto "Elwynn Forest" 32.1 49.3 radius=20
  note: Follow the main road toward Goldshire.

step "Follow the road south from Stormwind to Goldshire."
  label: spf05_goldshire_road
  goto "Elwynn Forest" 42.1 65.9 radius=20
  note: Stay on the main road to Goldshire. Do not cross hills.

step "ACCEPT [The Fargodeep Mine] from Marshal Dughan." when level >= 4 and quest 62 is not active and quest 62 is not completed
  label: a05_dughan_fargodeep
  goto "Elwynn Forest" 42.11 65.93 radius=20 optional
  accept 62

step "Enter Fargodeep by the lower tunnel." when (quest 62 is active and quest 62 is not complete)
  label: a05_fargo_mouth
  goto "Elwynn Forest" 38.97 82.33 radius=20

step "EXPLORE Fargodeep Mine for [The Fargodeep Mine]." when (quest 62 is active and quest 62 is not complete)
  label: a05_fargo_credit
  goto "Elwynn Forest" 39.61 80.21 radius=20 optional
  note: Walk in from the lower entrance; credit triggers a short way inside.
  complete 62

step "LEAVE Fargodeep Mine by the lower entrance." when quest 62 is active and subzone is "Fargodeep Mine"
  label: a05_fargo_exit
  goto "Elwynn Forest" 38.97 82.33 radius=20
  note: Return to Marshal Dughan in Goldshire by the farm road.

step "TURN IN [The Fargodeep Mine] to Marshal Dughan." when quest 62 is complete and quest 62 is active
  label: a05_fargo_return
  goto "Elwynn Forest" 42.11 65.93 radius=20 optional
  turnin 62

step "ACCEPT [The Jasperlode Mine] from Marshal Dughan." when level >= 4 and quest 62 is completed and quest 76 is not active and quest 76 is not completed
  label: a05_jasper_pick
  goto "Elwynn Forest" 42.11 65.93 radius=20 optional
  accept 76

step "Follow the east road and turn north to the Jasperlode entrance." when (quest 76 is active and quest 76 is not complete)
  label: a05_jasper_mouth
  goto "Elwynn Forest" 61.71 53.87 radius=20

step "EXPLORE Jasperlode Mine for [The Jasperlode Mine]." when (quest 76 is active and quest 76 is not complete)
  label: a05_jasper_credit
  goto "Elwynn Forest" 60.38 49.68 radius=20 optional
  complete 76
  > Walk into the mine until the exploration credit appears

step "LEAVE Jasperlode Mine the way you came in." when quest 76 is active and subzone is "Jasperlode Mine"
  label: a05_jasper_exit
  goto "Elwynn Forest" 61.74 53.88 radius=20

step "TURN IN [The Jasperlode Mine] to Marshal Dughan." when quest 76 is complete and quest 76 is active
  label: a05_jasper_return
  goto "Elwynn Forest" 42.11 65.93 radius=20 optional
  turnin 76

step "GRIND Elwynn Defias [HUMAN ONLY] until Westfall Deed drops if you have not already looted it." when race is human and quest 184 is not completed and quest 184 is not active and item 1972 < 1
  label: book0203a
  goto "Elwynn Forest" 30.7 64.9 radius=20 optional
  collect 1972 for=184
  note: This quest-starting item drops from Elwynn Defias, including the Defias casters. Follow the westbound road out of Goldshire, then use the farm track north toward Mirror Lake Orchard. Stay near the orchard buildings. Kill and loot until the deed drops. Ideally obtain it during the Elwynn route. If it is already in your bags or quest 184 is active or completed, do not make a return trip or repeat the grind.

step "ACCEPT [Furlbrow's Deed] using the Westfall Deed." when quest 184 is not completed and quest 184 is not active and item 1972 >= 1
  label: book0204
  use 1972
  accept 184

step "Follow the westbound road past Westbrook Garrison."
  label: spf05_westbrook_road
  goto "Elwynn Forest" 24.2 74.4 radius=20
  note: Keep to the road toward the river bridge.

step "ACCEPT [Report to Gryan Stoutmantle] from Deputy Rainer." when quest 109 is not completed and quest 109 is not active
  label: spf05_rainer_report
  goto "Elwynn Forest" 24.3 74.5 radius=20 optional
  accept 109

step "ACCEPT [Riverpaw Gnoll Bounty] from Deputy Rainer." when (quest 11 is not completed and quest 11 is not active) and quest 239 is completed
  label: spf05_rainer_bounty
  goto "Elwynn Forest" 24.3 74.5 radius=20 optional
  accept 11

step "KILL Riverpaw Gnolls for the required quest items." when (quest 11 is active and quest 11 is not complete) or (quest 123 is not completed and quest 123 is not active and item 1307 < 1)
  label: spf05_rainer_gnolls
  goto "Elwynn Forest" 25.0 86.0 radius=20 optional
  complete 11 objective=1 count=8 when quest 11 is active
  > LOOT 8 Painted Gnoll Armbands.
  collect 1307 count=1 for=123 when quest 123 is not completed and quest 123 is not active
  > LOOT Gold Pickup Schedule.
  note: Hunt Riverpaw Runts and Outrunners around Forest's Edge.

step "ACCEPT [The Collector] using the Gold Pickup Schedule." when quest 123 is not completed and quest 123 is not active and item 1307 >= 1
  label: spf05_collector_accept
  use 1307
  accept 123
  note: Hold this quest for Chapter 06.

step "TURN IN [Riverpaw Gnoll Bounty] to Deputy Rainer." when quest 11 is active and quest 11 is complete
  label: spf05_rainer_bounty_turnin
  goto "Elwynn Forest" 24.3 74.5 radius=20 optional
  turnin 11

step "ACCEPT [An Apple Treat] from Sergeant De Vries if you are carrying Thunder Applejack." when game is forever and level >= 7 and item 247824 >= 1 and quest 91738 is not completed and quest 91738 is not active
  label: cp40_apple_westbrook
  goto "Elwynn Forest" 24.1 73.2 radius=20 optional
  accept 91738

step "TURN IN [An Apple Treat] to Sergeant De Vries." when game is forever and quest 91738 is active and quest 91738 is complete
  label: cp40_apple_westbrook_turn
  goto "Elwynn Forest" 24.1 73.2 radius=20 optional
  turnin 91738

step "Follow the road southwest from Westbrook Garrison toward the Westfall bridge."
  label: book0203
  goto "Elwynn Forest" 20.5 80.0 radius=20
  note: Stormwind to Westfall entrance, farms and Sentinel Hill.

step "Cross the bridge into Westfall."
  label: spf05_enter_westfall
  enter "Westfall"
  note: Continue on the road to the Furlbrows at Jansen Stead.

step "TURN IN [Furlbrow's Deed] to Farmer Furlbrow." when quest 184 is active
  label: book0205
  goto "Westfall" 60.0 19.4 radius=20 optional
  turnin 184

step "ACCEPT [The Forgotten Heirloom] from Farmer Furlbrow." when quest 64 is not completed and quest 64 is not active
  label: book0208
  goto "Westfall" 60.0 19.4 radius=20 optional
  accept 64

step "ACCEPT [Report to Gryan Stoutmantle] from Farmer Furlbrow if not already received." when quest 109 is not completed and quest 109 is not active
  label: spf05_report_pickup
  goto "Westfall" 60.0 19.4 radius=20 optional
  accept 109

step "ACCEPT [Westfall Stew] from Verna Furlbrow." when quest 36 is not completed and quest 36 is not active
  label: book0206
  goto "Westfall" 59.9 19.4 radius=20 optional
  accept 36

step "ACCEPT [Poor Old Blanchy] from Verna Furlbrow." when quest 151 is not completed and quest 151 is not active
  label: book0207
  goto "Westfall" 59.9 19.4 radius=20 optional
  accept 151

step "TURN IN [Westfall Stew] to Salma Saldean." when quest 36 is active
  label: book0209
  goto "Westfall" 56.4 30.5 radius=20 optional
  turnin 36

step "ACCEPT [Westfall Stew] from Salma Saldean." when (quest 38 is not completed and quest 38 is not active) and quest 36 is completed
  label: book0210
  goto "Westfall" 56.4 30.5 radius=20 optional
  accept 38

step "ACCEPT [Goretusk Liver Pie] from Salma Saldean." when quest 22 is not completed and quest 22 is not active
  label: book0211
  goto "Westfall" 56.4 30.5 radius=20 optional
  accept 22

step "ACCEPT [The Killing Fields] from Farmer Saldean." when quest 9 is not completed and quest 9 is not active
  label: book0212
  goto "Westfall" 56.0 31.2 radius=20 optional
  accept 9

step "ACCEPT [Harvesting the Harvesters] from Ozwin Ironsprocket" when game is forever and quest 92909 is not completed and quest 92909 is not active and quest 92910 is not active and quest 92910 is not completed and quest 92911 is not active and quest 92911 is not completed and (item 255155 < 1 or skill "Engineering" < 1)
  label: foreverHarvestAccept
  goto "Westfall" 51.52 32.31 radius=20 optional
  accept 92909
  note: Ozwin is west of the farmhouse. Engineers with an Assembly should use the Engineering guide for the alternative chain.

step "TAKE FP Thor, Sentinel Hill (56.6, 52.6)."
  label: book0218
  goto "Westfall" 56.6 52.6 radius=20 optional
  taxi "Sentinel Hill"

step "TURN IN [Report to Gryan Stoutmantle] to Gryan Stoutmantle." when quest 109 is active
  label: book0213
  goto "Westfall" 56.3 47.5 radius=20 optional
  turnin 109

step "TURN IN [Journey to Sentinel Hill] to Gryan Stoutmantle." when game is forever and quest 98021 is active
  label: spf05_98021_turn
  goto "Westfall" 56.3 47.5 radius=20 optional
  turnin 98021

step "ACCEPT [The People's Militia] from Gryan Stoutmantle." when quest 12 is not completed and quest 12 is not active
  label: book0214
  goto "Westfall" 56.3 47.5 radius=20 optional
  accept 12

step "ACCEPT [Patrolling Westfall] from Captain Danuvin." when quest 102 is not completed and quest 102 is not active
  label: book0215
  goto "Westfall" 56.4 47.6 radius=20 optional
  accept 102

step "ACCEPT [A Swift Message] from Quartermaster Lewis. [HUMAN ONLY]" when race is human and quest 6181 is not completed and quest 6181 is not active
  label: book0217
  goto "Westfall" 57.0 47.2 radius=20 optional
  accept 6181

step "TURN IN [A Swift Message] to Thor. [HUMAN ONLY]" when race is human and quest 6181 is active
  label: book0219
  goto "Westfall" 56.6 52.6 radius=20 optional
  turnin 6181

step "ACCEPT [Continue to Stormwind] from Thor. Carry to Stormwind. [HUMAN ONLY]" when (race is human and quest 6281 is not completed and quest 6281 is not active) and quest 6181 is completed
  label: book0220
  goto "Westfall" 56.6 52.6 radius=20 optional
  accept 6281

step "ACCEPT [Red Leather Bandanas] from Scout Galiaan." when quest 153 is not completed and quest 153 is not active
  label: book0216
  goto "Westfall" 54.0 53.0 radius=20 optional
  accept 153

step "SET HEARTH at Sentinel Hill."
  label: spf05_hearth
  goto "Westfall" 52.84 53.69 radius=20 optional
  hearth set="Sentinel Hill"
  note: Speak with Innkeeper Heather and verify the Hearthstone tooltip says Sentinel Hill before using it.

step "ACCEPT [Testing the Wells] from Alba Fairmoon" when game is forever and quest 92742 is not completed and quest 92742 is not active
  label: foreverWellsAccept
  goto "Westfall" 52.48 52.95 radius=20 optional
  accept 92742

step "ACCEPT [Murloc Gills] from Alba Fairmoon" when game is forever and quest 92744 is not completed and quest 92744 is not active
  label: foreverGillsAccept
  optional
  goto "Westfall" 52.48 52.95 radius=20 optional
  accept 92744
  note: If Alba does not yet offer this quest, advance; there is a second pickup immediately after the well turn-in. This does not make the required gill grind optional.

step "ACCEPT [Of Mice and Milk] from Mouse." when game is forever and level >= 15 and quest 93928 is not completed and quest 93928 is not active
  label: spf93928_accept
  optional
  goto "Westfall" 51.82 53.94 radius=20 optional
  accept 93928
  note: Look for the small white mouse on the hillside near the inn. Accept for future completion. This is a potentially unfinished Forever Easter egg quest. Hold for Chapter 17 and attempt to turn it in to Hemet Nesingwary. We may abandon this quest later if it remains incomplete or unavailable. If the mouse does not offer the quest, continue.

step "Complete The People's Militia and collect Defias bandanas." when (quest 12 is active and quest 12 is not complete) or (quest 153 is active and quest 153 is not complete)
  label: grouped_book0221
  goto "Westfall" 48.85 46.57 radius=20 optional
  complete 12 objective=1 when quest 12 is active
  > KILL 15 Defias Trappers.
  complete 12 objective=2 when quest 12 is active
  > KILL 15 Defias Smugglers.
  complete 153 when quest 153 is active
  > LOOT 15 Red Leather Bandanas.
  note: Central farms, northwestern gnolls, northern shore, Jansen Stead, Saldean's Farm, Sentinel Hill. Work north through the camps at (48.19, 38.62) and (41.22, 40.61). Kill boars and vultures along the way for remaining Stew and Liver Pie ingredients.

step "USE Well Water Sample Kit at the Molsen Farm well." when game is forever and quest 92742 is active and quest 92742 is not complete
  label: spf05_molsen_well
  goto "Westfall" 46.06 38.16 radius=20 optional
  use 254545
  complete 92742 objective=2
  > Collect Molsen Farm Water Sample. Stand beside the well.

step "LOOT 8 Gnoll Paws for [Patrolling Westfall]." when quest 102 is active and quest 102 is not complete
  label: book0231
  goto "Westfall" 43.68 16.73 radius=20 optional
  goto "Westfall" 51.79 15.15 radius=20 optional
  complete 102
  > LOOT 8 Gnoll Paws.
  note: Kill Riverpaw Gnolls, Scouts and Shamans. Start at the western northern camps; work east only as needed, then head down to the northern shore. Avoid fighting several casters together.

step "Complete the northern Longshore murloc collections." when (quest 38 is active and quest 38 is not complete) or (game is forever and quest 92744 is active and quest 92744 is not complete) or (quest 136 is not completed and quest 136 is not active and item 1357 < 1)
  label: book0232
  goto "Westfall" 44.36 9.63 radius=20 optional
  goto "Westfall" 54.37 9.28 radius=20 optional
  complete 38 objective="Murloc Eye" when quest 38 is active
  > LOOT 3 Murloc Eyes.
  complete 92744 when game is forever and quest 92744 is active
  > LOOT 7 Longshore Murloc Gills.
  collect 1357 count=1 when quest 136 is not completed and quest 136 is not active
  > LOOT Captain Sander's Treasure Map.
  note: Kill and loot the same Murloc Coastrunners and Raiders until all applicable objectives are finished. Keep grinding here if the map is the last missing item. Start the map immediately after collecting it; no second trip just for the map.

step "ACCEPT [Captain Sander's Hidden Treasure] using the map." when quest 136 is not completed and quest 136 is not active and item 1357 >= 1
  label: spf05_sander_accept
  use 1357
  accept 136
  note: Complete the four treasure clues during the upcoming western quarry and Jangolode loop, after the Sentinel Hill turn-ins.

step "LOOT Furlbrow's Pocket Watch for [The Forgotten Heirloom]." when quest 64 is active and quest 64 is not complete
  label: grouped_book0227
  goto "Westfall" 49.3 19.3 radius=20 optional
  complete 64
  > LOOT Furlbrow's Pocket Watch from the wardrobe inside the farmhouse.
  note: Follow the farm track west from Jansen Stead to Furlbrow's Pumpkin Farm. Avoid pulling multiple Defias.

step "LOOT 8 Handful of Oats from Sack of Oats around the northern farms for [Poor Old Blanchy]." when quest 151 is active and quest 151 is not complete
  label: book0226
  goto "Westfall" 51.70 19.30 radius=20 optional
  goto "Westfall" 56.60 18.40 radius=20 optional
  complete 151
  > LOOT all 8 Handfuls of Oats from Sack of Oats.
  note: Collect sacks beside the farm buildings as you work east toward the Furlbrows. Check (48.40, 20.10), (51.70, 19.30), (56.60, 18.40), and (59.10, 19.00). Wait for sacks to respawn if necessary. Finish all 8 before returning.

step "USE Well Water Sample Kit at Jansen Stead" when game is forever and quest 92742 is active and quest 92742 is not complete
  label: foreverJansenWell
  goto "Westfall" 56.62 18.62 radius=20 optional
  use 254545
  complete 92742 objective=1
  > Collect Jansen Stead water sample
  note: Stand beside the well and use the Quest Item Button.

step "TURN IN [The Forgotten Heirloom] to Farmer Furlbrow." when (quest 64 is active) and quest 64 is complete
  label: book0234
  goto "Westfall" 60.0 19.4 radius=20 optional
  turnin 64

step "TURN IN [Poor Old Blanchy] to Verna Furlbrow." when (quest 151 is active) and quest 151 is complete
  label: book0233
  goto "Westfall" 59.9 19.4 radius=20 optional
  turnin 151

step "Complete the Saldean's Farm collection circuit." when (quest 9 is active and quest 9 is not complete) or (quest 22 is active and quest 22 is not complete) or (quest 38 is active and quest 38 is not complete) or (game is forever and quest 92909 is active and quest 92909 is not complete) or (quest 117 is not completed and item 1274 < 5) or (quest 103 is not completed and item 814 < 5)
  label: spf05_saldean_collections
  goto "Westfall" 53.98 32.33 radius=20 optional
  complete 9 when quest 9 is active
  > KILL 20 Harvest Watchers.
  complete 92909 objective=1 when game is forever and quest 92909 is active
  > LOOT 14 Golem Isosprings.
  complete 92909 objective=2 when game is forever and quest 92909 is active
  > LOOT 5 Harvester Gyrostabilizers.
  complete 38 objective="Okra" when quest 38 is active
  > LOOT 3 Okra.
  collect 1274 count=5 for=117 when quest 117 is not completed
  > LOOT 5 Hops for Thunderbrew.
  collect 814 count=5 for=103 when quest 103 is not completed
  > LOOT 5 Flasks of Oil for Keeper of the Flame.
  goto "Westfall" 53.51 39.61 radius=20 optional
  complete 22 when quest 22 is active
  > LOOT 8 Goretusk Livers.
  complete 38 objective="Goretusk Snout" when quest 38 is active
  > LOOT 3 Goretusk Snouts.
  complete 38 objective="Stringy Vulture Meat" when quest 38 is active
  > LOOT 3 Stringy Vulture Meat.
  note: Kill harvest machines in the fields, and hunt boars and vultures nearby. Save Hops and Oil for later. Finish all required mob drops before leaving.

step "Finish remaining Goretusk and Vulture collections in the northern fields." when (quest 22 is active and quest 22 is not complete) or (quest 38 is active and quest 38 is not complete)
  label: book0228
  goto "Westfall" 52.2 21.0 radius=20 optional
  goto "Westfall" 50.7 24.3 radius=20 optional
  complete 22 when quest 22 is active
  > LOOT 8 Goretusk Livers.
  complete 38 objective="Goretusk Snout" when quest 38 is active
  > LOOT 3 Goretusk Snouts.
  complete 38 objective="Stringy Vulture Meat" when quest 38 is active
  > LOOT 3 Stringy Vulture Meat.
  note: Hunt both animals in the same fields. Avoid Vultros, the level 26 rare. If only eyes remain, the objectives above are already satisfied; proceed to the gnolls and coast.

step "TURN IN [Goretusk Liver Pie] to Salma Saldean." when quest 22 is active and quest 22 is complete
  label: book0235
  goto "Westfall" 56.4 30.5 radius=20 optional
  turnin 22

step "TURN IN [Westfall Stew] to Salma Saldean." when quest 38 is active and quest 38 is complete
  label: book0236
  goto "Westfall" 56.4 30.5 radius=20 optional
  turnin 38

step "TURN IN [The Killing Fields] to Farmer Saldean." when quest 9 is active and quest 9 is complete
  label: book0237
  goto "Westfall" 56.0 31.2 radius=20 optional
  turnin 9

step "TURN IN [Harvesting the Harvesters] to Ozwin Ironsprocket" when game is forever and quest 92909 is active and quest 92909 is complete
  label: foreverHarvestTurn
  goto "Westfall" 51.52 32.31 radius=20 optional
  turnin 92909
  note: Ozwin is inside the building west of the Saldean farmhouse.

step "Finish collecting Red Leather Bandanas before returning to Sentinel Hill." when quest 153 is active and quest 153 is not complete
  label: spf05_bandanas_finish_north
  goto "Westfall" 41.1 41.8 radius=20 optional
  complete 153
  > LOOT 15 Red Leather Bandanas from Defias Smugglers and Trappers.
  note: Reference route: finish the bandanas in the fields west of Sentinel Hill before returning to Scout Galiaan. Skip this step automatically if already complete.

step "TURN IN [The People's Militia] to Gryan Stoutmantle." when quest 12 is active and quest 12 is complete
  label: book0238
  goto "Westfall" 56.3 47.5 radius=20 optional
  turnin 12

step "ACCEPT [The Defias Brotherhood] from Gryan Stoutmantle. Carry to Lakeshire." when level >= 14 and quest 12 is completed and quest 65 is not completed and quest 65 is not active
  label: spf05_defias_early
  goto "Westfall" 56.3 47.5 radius=20 optional
  accept 65

step "ACCEPT [The People's Militia] from Gryan Stoutmantle." when (quest 13 is not completed and quest 13 is not active) and quest 12 is completed
  label: book0239
  goto "Westfall" 56.3 47.5 radius=20 optional
  accept 13

step "TURN IN [Patrolling Westfall] to Captain Danuvin." when quest 102 is active and quest 102 is complete
  label: book0240
  goto "Westfall" 56.4 47.6 radius=20 optional
  turnin 102

step "TURN IN [Red Leather Bandanas] to Scout Galiaan." when quest 153 is active and quest 153 is complete
  label: spf05_bandanas_early
  goto "Westfall" 54.0 53.0 radius=20 optional
  turnin 153

step "TURN IN [Testing the Wells] to Alba Fairmoon" when game is forever and quest 92742 is active and quest 92742 is complete
  label: foreverWellsTurn
  goto "Westfall" 52.48 52.95 radius=20 optional
  turnin 92742

step "ACCEPT [Murloc Gills] from Alba Fairmoon if newly unlocked." when game is forever and quest 92744 is not completed and quest 92744 is not active and quest 92742 is completed
  label: spf05_gills_followup
  goto "Westfall" 52.48 52.95 radius=20 optional
  accept 92744

step "Finish Longshore Murloc Gills if the quest unlocked after the well turn-in." when game is forever and quest 92744 is active and quest 92744 is not complete
  label: grouped_foreverWestfallCoast
  goto "Westfall" 25.8 47.6 radius=20 optional
  complete 92744 when quest 92744 is active
  > Collect 7 Longshore Murloc Gills
  note: Only needed if Alba did not offer Gills before the north loop. Follow the road west through the farms toward Longshore. Kill and loot Murloc Hunters until all gills drop, then return to Alba. The mines quest unlocks only after these turn-ins.

step "TURN IN [Murloc Gills] to Alba Fairmoon" when game is forever and quest 92744 is active and quest 92744 is complete
  label: foreverGillsTurn
  goto "Westfall" 52.48 52.95 radius=20 optional
  turnin 92744

step "ACCEPT [The State of the Mines] from Alba Fairmoon." when game is forever and quest 92745 is not completed and quest 92745 is not active and quest 92744 is completed and quest 92742 is completed
  label: spf05_mines_accept
  goto "Westfall" 52.48 52.95 radius=20 optional
  accept 92745

step "Follow the farm tracks west to Alexston Farmstead." when (quest 399 is active and quest 399 is not complete) or (quest 13 is active and quest 13 is not complete) or (quest 136 is active) or (game is forever and quest 92745 is active and quest 92745 is not complete) or (game is forever and level >= 14 and quest 79008 is not completed and quest 79008 is not active)
  label: spf05_mines_molsen
  goto "Westfall" 37.42 50.67 radius=20
  note: Alexston, Gold Coast Quarry, Longshore shipwreck, barrel, northern mine and island. Take the paths through the farms rather than walking off cliffs.

step "Open the chest in the ruined Alexston farmhouse and take the compass." when (quest 399 is active and quest 399 is not complete)
  label: a05_compass_house
  goto "Westfall" 36.31 54.57 radius=20 optional
  complete 399 objective=1

step "ACCEPT [... and that note you found] from Burned-Out Remains." when game is forever and level >= 14 and quest 79008 is not completed and quest 79008 is not active
  label: spf05_sleeping_bag_pickup
  goto "Westfall" 37.42 50.67 radius=20 optional
  accept 79008
  note: Click the remains beside the wrecked cart at Alexston Farmstead. Carry the note to the southern Barrens in Chapter 12.

step "Complete The People's Militia near Alexston Farmstead." when quest 13 is active and quest 13 is not complete
  label: spf05_militia_alexston
  goto "Westfall" 36.31 54.57 radius=20 optional
  complete 13 objective=1
  > Kill 15 Defias Pillagers.
  complete 13 objective=2
  > Kill 15 Defias Looters.
  note: Hunt the Defias around the ruined farm and quarry approach. Pull singly and use corners to interrupt Fireballs. Finish both objectives before leaving this circuit.

step "Follow the approach toward Gold Coast Quarry." when (quest 136 is active) or (game is forever and quest 92745 is active and quest 92745 is not complete)
  label: spf05_mines_quarry_path2
  goto "Westfall" 31.0 45.0 radius=20
  note: Follow the track down into the quarry.

step "KILL 6 Riverpaw Miners at Gold Coast Quarry." when game is forever and quest 92745 is active and quest 92745 is not complete
  label: spf05_mines_miners
  goto "Westfall" 29.8 48.1 radius=20 optional
  complete 92745 objective="Riverpaw Miner"
  > KILL 6 Riverpaw Miners.
  note: Additional miners near (29.6, 48.4). Do this before leaving for the nearby beach.

step "TURN IN [Captain Sander's Hidden Treasure] at Captain's Footlocker." when quest 136 is active
  label: spf05_sander_footlocker_turn
  goto "Westfall" 25.91 47.75 radius=20 optional
  turnin 136
  note: Follow the quarry approach to the beach. Look for the partly buried footlocker near the rusty anchor and shipwreck. Clear nearby murlocs singly.

step "ACCEPT [Captain Sander's Hidden Treasure] from Captain's Footlocker." when quest 136 is completed and quest 138 is not completed and quest 138 is not active
  label: spf05_sander_footlocker_accept
  goto "Westfall" 25.91 47.75 radius=20 optional
  accept 138
  note: Click the same footlocker again and accept its follow-up before leaving. The clue is provided when accepted.

step "Return inland toward Alexston Farmstead." when quest 138 is active
  label: spf05_sander_quarry_return
  goto "Westfall" 37.42 50.67 radius=20
  note: Head south along the shore until you can climb inland. Follow the terrain around the southern side of Gold Coast Quarry toward Alexston Farmstead. Do not enter the mine.

step "TURN IN [Captain Sander's Hidden Treasure] at Broken Barrel." when quest 138 is active
  label: spf05_sander_barrel_turn
  goto "Westfall" 40.52 47.79 radius=20 optional
  turnin 138
  note: Find the named Broken Barrel beside the wooden fence and ruined stone chimney northeast of Alexston Farmstead.

step "ACCEPT [Captain Sander's Hidden Treasure] from Broken Barrel." when quest 138 is completed and quest 139 is not completed and quest 139 is not active
  label: spf05_sander_barrel_accept
  goto "Westfall" 40.52 47.79 radius=20 optional
  accept 139
  note: Click the same barrel again and accept its follow-up before leaving. The clue is provided when accepted.

step "Follow the farm tracks north toward Molsen Farm." when (quest 139 is active) or (game is forever and quest 92745 is active and quest 92745 is not complete)
  label: spf05_mines_quarry_path
  goto "Westfall" 44.79 35.43 radius=20
  note: Follow the farm roads north, then toward the northern mine.

step "Follow the northern farm trail toward Jangolode Mine." when game is forever and quest 92745 is active and quest 92745 is not complete
  label: spf05_jangolode_approach
  goto "Westfall" 44.6 23.4 radius=20
  note: Use the mine's outside approach, not the cliffs.

step "KILL 4 Kobold Diggers at Jangolode Mine." when game is forever and quest 92745 is active and quest 92745 is not complete
  label: spf05_mines_diggers
  goto "Westfall" 44.6 23.4 radius=20 optional
  complete 92745 objective="Kobold Digger"
  > KILL 4 Kobold Diggers.
  note: Hunt near the entrance and excavation area. Additional spawns near (45.3, 20.0) and (46.0, 18.6). Pull singly; avoid deep tunnels.

step "TURN IN [Captain Sander's Hidden Treasure] at Old Jug." when quest 139 is active
  label: spf05_sander_jug_turn
  goto "Westfall" 40.63 17.03 radius=20 optional
  turnin 139
  note: If inside Jangolode Mine, retrace the tunnels to the entrance (44.60, 24.60). Travel outside toward the lone windmill northwest of the mine. The Old Jug is beside the woodpile. Do not enter the mine to search for the treasure.

step "ACCEPT [Captain Sander's Hidden Treasure] from Old Jug." when quest 139 is completed and quest 140 is not completed and quest 140 is not active
  label: spf05_sander_jug_accept
  goto "Westfall" 40.63 17.03 radius=20 optional
  accept 140
  note: Click the same jug again and accept the final clue before leaving.

step "Follow the slope west from the windmill and swim to the island ramp." when quest 140 is active
  label: spf05_sander_island_ramp
  goto "Westfall" 26.67 17.77 radius=20
  note: Walk down to the shore using an accessible slope; do not jump off a cliff. Swim west to the larger offshore island and use its ramp.

step "TURN IN [Captain Sander's Hidden Treasure] at Locked Chest." when quest 140 is active
  label: spf05_sander_chest_turn
  goto "Westfall" 25.99 16.95 radius=20 optional
  turnin 140
  note: Find the chest beside the small hut. Open Captain Sander's Locker if awarded in Forever. If your Hearthstone is ready and bound to Sentinel Hill, use it after the turn-in. Otherwise retrace the island ramp (26.67, 17.77), swim east to the mainland near the windmill (40.63, 17.03), follow the mine approach (44.6, 23.4) and Molsen farm track (44.79, 35.43), then follow the main road south to Sentinel Hill.

step "HEARTH to Sentinel Hill." when quest 140 is completed and subzone is "Longshore"
  label: spf05_sander_hearth
  optional
  goto "Westfall" 52.48 52.95 radius=20
  use 6948
  note: Verify your Hearthstone is bound to Sentinel Hill before using it. If unavailable, return via the mainland roads. This step completes when you arrive, whether you hearth or travel.

step "TURN IN [The People's Militia] to Gryan Stoutmantle." when (quest 13 is active) and quest 13 is complete
  label: book0248
  goto "Westfall" 56.3 47.5 radius=20 optional
  turnin 13

step "ACCEPT [The People's Militia] from Gryan Stoutmantle. [CAREFUL - level 17]" when (quest 14 is not completed and quest 14 is not active) and quest 13 is completed
  label: book0249
  goto "Westfall" 56.3 47.5 radius=20 optional
  accept 14

step "TURN IN [The State of the Mines] to Alba Fairmoon." when (game is forever and quest 92745 is active) and quest 92745 is complete
  label: spf05_mines_turn
  goto "Westfall" 52.48 52.95 radius=20 optional
  turnin 92745

step "ACCEPT [Moonbrook Espionage] from Alba Fairmoon." when game is forever and quest 92747 is not completed and quest 92747 is not active and quest 92745 is completed
  label: spf05_moonbrook_accept
  goto "Westfall" 52.48 52.95 radius=20 optional
  accept 92747

step "Follow the road south toward Moonbrook." when (quest 13 is active and quest 13 is not complete) or (game is forever and quest 92747 is active and quest 92747 is not complete)
  label: spf05_moonbrook_road
  goto "Westfall" 45.73 65.02 radius=20
  note: Use the town entrance road, not the cliffs.

step "Complete The People's Militia" when (quest 13 is active and quest 13 is not complete) or (game is forever and quest 92747 is active and quest 92747 is not complete)
  label: grouped_book0241
  goto "Westfall" 43.5 68.8 radius=20 optional when quest 13 is active
  complete 13 objective=1 when quest 13 is active
  > Kill 15 Defias Pillagers.
  complete 13 objective=2 when quest 13 is active
  > Kill 15 Defias Looters.
  goto "Westfall" 42.5 68.7 radius=20 optional when game is forever and quest 92747 is active
  complete 92747 when game is forever and quest 92747 is active
  > LOOT 8 Suspicious Industrial Supplies from clickable Suspicious Crates.
  note: Search around (42.5, 68.7), (43.1, 68.8), and (41.8, 67.3), including building interiors. Stay above ground. Moonbrook for the second militia quest. Pull Pillagers around corners to interrupt their Fireballs. SKIP [My First Alchemy Set] and [My First Real Potion]: alchemy-related chain, handled separately.

step "TURN IN [The People's Militia] to Gryan Stoutmantle." when (quest 13 is active) and quest 13 is complete
  label: book0248_recovery
  goto "Westfall" 56.3 47.5 radius=20 optional
  turnin 13

step "ACCEPT [The People's Militia] from Gryan Stoutmantle. [CAREFUL - level 17]" when (quest 14 is not completed and quest 14 is not active) and quest 13 is completed
  label: book0249_recovery
  goto "Westfall" 56.3 47.5 radius=20 optional
  accept 14

step "TURN IN [Moonbrook Espionage] to Alba Fairmoon." when (game is forever and quest 92747 is active) and quest 92747 is complete
  label: spf05_moonbrook_turn
  goto "Westfall" 52.48 52.95 radius=20 optional
  turnin 92747

step "ACCEPT [Explosive Consultation] from Alba Fairmoon." when game is forever and quest 92748 is not completed and quest 92748 is not active and quest 92747 is completed
  label: spf05_explosive_accept
  goto "Westfall" 52.48 52.95 radius=20 optional
  accept 92748

step "Follow the road south into the Dagger Hills." when (quest 14 is active and quest 14 is not complete) or (quest 153 is active and quest 153 is not complete) or (quest 117 is not completed) or (quest 103 is not completed) or (quest 152 is not completed and quest 152 is not active) or (level >= 15 and quest 104 is not completed and quest 104 is not active)
  label: spf05_dagger_road
  goto "Westfall" 52.87 71.29 radius=20

step "Continue uphill along the Dagger Hills trail." when (quest 14 is active and quest 14 is not complete) or (quest 153 is active and quest 153 is not complete) or (quest 117 is not completed) or (quest 103 is not completed) or (quest 152 is not completed and quest 152 is not active) or (level >= 15 and quest 104 is not completed and quest 104 is not active)
  label: spf05_dagger_path
  goto "Westfall" 49.6 77.19 radius=20

step "The People's Militia and nearby quests" when (quest 14 is active and quest 14 is not complete) or (quest 153 is active and quest 153 is not complete)
  label: grouped_book0250
  goto "Westfall" 50.8 77.3 radius=20 optional when quest 14 is active
  complete 14 objective=1 when quest 14 is active
  > KILL 15 Defias Highwayman.
  goto "Westfall" 50.0 76.7 radius=20 optional when quest 14 is active
  complete 14 objective=2 when quest 14 is active
  > KILL 5 Defias Pathstalker.
  goto "Westfall" 49.7 78.4 radius=20 optional when quest 14 is active
  complete 14 objective=3 when quest 14 is active
  > KILL 5 Defias Knuckleduster.
  note: Dagger Hills militia kills, then Thunderbrew and lighthouse deliveries in one southern trip.
  goto "Westfall" 50.8 77.3 radius=20 optional when quest 153 is active
  complete 153 when quest 153 is active
  > KILL Defias Highwayman / Defias Knuckleduster / Defias Pathstalker until you have 15 Red Leather Bandana

step "ACCEPT [Thunderbrew] from Grimbooze Thunderbrew." when quest 117 is not completed and quest 117 is not active
  label: book0243
  goto "Westfall" 44.6 80.3 radius=20 optional
  accept 117

step "TURN IN [Thunderbrew] to Grimbooze Thunderbrew. Save the Keg of Thunderbrew for Dry Times in Redridge; do not drink it." when quest 117 is active and quest 117 is complete
  label: book0254
  goto "Westfall" 44.6 80.3 radius=20 optional
  turnin 117
  note: Thunderbrew is repeatable. Do not accept it again. Save the Keg of Thunderbrew for Dry Times in Redridge Mountains. Do not drink or sell it.

step "ACCEPT [Of Mice and Milk] from Mouse." when game is forever and level >= 15 and quest 93928 is not completed and quest 93928 is not active
  label: cp03_mouse_south
  optional
  goto "Westfall" 35.91 76.59 radius=20 optional
  accept 93928
  note: Recovery if level 15 was reached after the first Sentinel Hill visit. Look for Mouse at Demont's Place; carry the quest to Hemet Nesingwary in Chapter 17. If the NPC is absent, continue. Cookie requirement remains to be confirmed.

step "ACCEPT [Keeper of the Flame] from Captain Grayson." when quest 103 is not completed and quest 103 is not active
  label: book0244
  goto "Westfall" 30.0 86.0 radius=20 optional
  accept 103

step "TURN IN [Keeper of the Flame] to Captain Grayson." when quest 103 is active and quest 103 is complete
  label: book0255
  goto "Westfall" 30.0 86.0 radius=20 optional
  turnin 103

step "ACCEPT [The Coast Isn't Clear] from Captain Grayson. [HOLD - level 19; completed in Chapter 7]" when quest 152 is not completed and quest 152 is not active
  label: book0245
  goto "Westfall" 30.0 86.0 radius=20 optional
  accept 152

step "ACCEPT [The Coastal Menace] from Captain Grayson. HOLD for Chapter 7." when level >= 15 and quest 104 is not completed and quest 104 is not active
  label: spf05_coastal_menace_accept
  goto "Westfall" 30.0 86.0 radius=20 optional
  accept 104
  note: Old Murk-Eye is level 20. Do not attempt him while underleveled; schedule his kill and turn-in with Chapter 7 coastal quests.

step "Return along the southern road by Dagger Hills." when (quest 14 is active) or (quest 153 is active)
  label: spf05_lighthouse_return
  goto "Westfall" 44.6 80.3 radius=20
  note: Leave the lighthouse by the same approach, skirt the coastal cliffs and follow the accessible path past Thunderbrew.

step "TURN IN [Red Leather Bandanas] to Scout Galiaan." when (quest 153 is active) and quest 153 is complete
  label: book0257
  goto "Westfall" 54.0 53.0 radius=20 optional
  turnin 153

step "TURN IN [The People's Militia] to Gryan Stoutmantle." when (quest 14 is active) and quest 14 is complete
  label: book0256
  goto "Westfall" 56.3 47.5 radius=20 optional
  turnin 14

step "ACCEPT [The Defias Brotherhood] from Gryan Stoutmantle. Carry to Lakeshire (Redridge)." when level >= 14 and quest 65 is not completed and quest 65 is not active
  label: book0258
  goto "Westfall" 56.3 47.5 radius=20 optional
  accept 65

step "FLY Sentinel Hill to Stormwind (Thor) (56.6, 52.6)."
  label: book0259
  goto "Westfall" 56.6 52.6 radius=20 optional
  fly "Stormwind"
  note: | Stormwind deliveries.

step "Arrive in Stormwind before starting city deliveries."
  label: spf05_arrive_sw
  enter "Stormwind City"
  note: Keep your remaining Westfall quests for our next visit.

step "TURN IN [Continue to Stormwind] to Osric Strang. [HUMAN ONLY]" when race is human and quest 6281 is active
  label: book0260
  goto "Stormwind City" 74.3 47.2 radius=20 optional when game is classic
  goto "Stormwind City" 77.1 61.2 radius=20 optional when game is forever
  turnin 6281

step "ACCEPT [Dungar Longdrink] from Osric Strang. [HUMAN ONLY]" when (race is human and quest 6261 is not completed and quest 6261 is not active) and quest 6281 is completed
  label: book0261
  goto "Stormwind City" 74.3 47.2 radius=20 optional when game is classic
  goto "Stormwind City" 77.1 61.2 radius=20 optional when game is forever
  accept 6261

step "TURN IN [Humble Beginnings] to Baros Alexston." when quest 399 is complete and quest 399 is active
  label: a05_compass_return
  goto "Stormwind City" 57.75 47.84 radius=20 optional when game is forever
  goto "Stormwind City" 49.2 30.3 radius=20 optional when game is classic
  turnin 399

step "TURN IN [Dungar Longdrink] to Dungar Longdrink. [HUMAN ONLY]" when race is human and quest 6261 is active
  label: book0262
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 optional when game is forever
  turnin 6261

step "ACCEPT [Return to Lewis] from Dungar Longdrink. Hold for the next Sentinel Hill visit (Chapter 7). [HUMAN ONLY]" when (race is human and quest 6285 is not completed and quest 6285 is not active) and quest 6261 is completed
  label: book0263
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 optional when game is forever
  accept 6285

step "Continue from Stormwind to Chapter 06, Redridge."
  label: spf05_handoff
  enter "Stormwind City"
  note: Westfall is complete for now. Keep your remaining Westfall quests for Chapter 7. Save the Keg of Thunderbrew for Dry Times in Redridge.
]])
