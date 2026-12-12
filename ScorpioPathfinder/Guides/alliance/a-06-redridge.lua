ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 93862 "Crate Return"
  quest 143 "Messenger to Westfall"
  quest 121 "Messenger to Stormwind"
  quest 132 "The Defias Brotherhood"
  quest 65 "The Defias Brotherhood"
  quest 120 "Messenger to Stormwind"
  quest 147 "Manhunt"
  quest 123 "The Collector"
  quest 98407 "Show of Force"
  zone 1429 "Elwynn Forest"
  zone 1433 "Redridge Mountains"
  zone 1453 "Stormwind City"
  quest 89 "The Everstill Bridge"
  quest 92 "Redridge Goulash"
  quest 118 "The Price of Shoes"
  quest 119 "Return to Verner"
  quest 122 "Underbelly Scales"
  quest 124 "A Baying of Gnolls"
  quest 125 "The Lost Tools"
  quest 129 "A Free Lunch"
  quest 130 "Visit the Herbalist"
  quest 131 "Delivering Daffodils"
  quest 244 "Encroaching Gnolls"
  quest 246 "Assessing the Threat"
  quest 3741 "Hilary's Necklace"

  quest 116 "Dry Times"
  quest 127 "Selling Fish"
  quest 150 "Murloc Poachers"
  quest 98386 "Alther's Mill"
  quest 98387 "Blackrock Blockade"
  quest 20 "Blackrock Menace"
  item 1307 "Gold Pickup Schedule"
  item 1262 "Keg of Thunderbrew"
  item 1939 "Skin of Sweet Rum"
  item 1941 "Cask of Merlot"
  item 1942 "Bottle of Moonshine"
  item 1468 "Murloc Fin"
  item 280911 "Spiked Collar"
  item 280841 "Stolen Weapon"
  item 280839 "Blackrock Supplies"
  quest 92748 "Explosive Consultation"
  quest 92749 "A Dynamite Plan"
  quest 92750 "Detonation at a Distance"
  quest 92751 "Detonation at a Distance"
  quest 92752 "Explosive Consultation"
  item 4358 "Rough Dynamite"
  item 280179 "Shipping Label"
  quest 98247 "Shipping Label"

guide a-06-redridge
title: Chapter 06: Redridge Mountains, Visit 1 (16-19)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 16-19
version: 12
next: a-07-westfall-stormwind

step "FLY Stormwind to Lakeshire if the flight path is known." when zone is "Stormwind City" and taxi "Lakeshire" is known and not (((quest 123 is active) or (quest 123 is not completed and item 1307 >= 1) or (quest 123 is completed and quest 147 is not completed)))
  label: spf06_initial_flight
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 optional when game is forever
  fly "Lakeshire"

step "Wait for the gryphon to land in Redridge." when taxi "Lakeshire" is known and not (((quest 123 is active) or (quest 123 is not completed and item 1307 >= 1) or (quest 123 is completed and quest 147 is not completed))) and zone is not "Redridge Mountains"
  label: spf06_initial_landing
  enter "Redridge Mountains"
  note: Wait for the flight to finish.

step "Leave Stormwind through the main gate." when zone is "Stormwind City" and (taxi "Lakeshire" is not known or (((quest 123 is active) or (quest 123 is not completed and item 1307 >= 1) or (quest 123 is completed and quest 147 is not completed))))
  label: spf06_leave_sw
  goto "Stormwind City" 63.0 73.0 radius=20 when game is classic
  goto "Stormwind City" 69.2 82.4 radius=20 when game is forever
  note: Follow the main avenue through the Valley of Heroes.

step "Follow the road south to Goldshire." when (taxi "Lakeshire" is not known or (((quest 123 is active) or (quest 123 is not completed and item 1307 >= 1) or (quest 123 is completed and quest 147 is not completed)))) and zone is not "Redridge Mountains"
  label: spf06_goldshire
  goto "Elwynn Forest" 42.1 65.9 radius=20
  note: Stay on the road from the city gates.

step "ACCEPT [The Collector] from the Gold Pickup Schedule if still in your bags." when quest 123 is not completed and quest 123 is not active and item 1307 >= 1
  label: spf06_collector_item
  use 1307
  accept 123

step "TURN IN [The Collector] to Marshal Dughan." when quest 123 is active
  label: book0264
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 123

step "ACCEPT [Manhunt] from Marshal Dughan." when quest 123 is completed and quest 147 is not completed and quest 147 is not active
  label: book0265
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  accept 147

step "KILL Morgan the Collector and loot The Collector's Ring." when quest 147 is active and quest 147 is not complete
  label: book0266
  goto "Elwynn Forest" 71.1 80.6 radius=20 optional
  complete 147
  > LOOT The Collector's Ring.
  note: Leave the east road toward Brackwell Pumpkin Patch. Enter the farmhouse and kill Morgan; clear nearby Defias singly. Return to the main eastbound road afterward.

step "Follow the east road past Guard Thomas at the bridge junction." when (taxi "Lakeshire" is not known or (((quest 123 is active) or (quest 123 is not completed and item 1307 >= 1) or (quest 123 is completed and quest 147 is not completed)))) and zone is not "Redridge Mountains"
  label: spf06_eastvale_road
  goto "Elwynn Forest" 74.0 72.3 radius=20
  note: Return to the main road if you visited Brackwell Pumpkin Patch. Continue east toward Redridge.

step "Follow the eastbound road to the Redridge border." when (taxi "Lakeshire" is not known or (((quest 123 is active) or (quest 123 is not completed and item 1307 >= 1) or (quest 123 is completed and quest 147 is not completed)))) and zone is not "Redridge Mountains"
  label: book0267
  goto "Elwynn Forest" 90.0 72.0 radius=20
  note: Stay on the road past the Eastvale area. Do not cut across the mountains.

step "Enter Redridge Mountains and follow the road to Three Corners." when (taxi "Lakeshire" is not known or (((quest 123 is active) or (quest 123 is not completed and item 1307 >= 1) or (quest 123 is completed and quest 147 is not completed))))
  label: spf06_three_corners
  goto "Redridge Mountains" 15.3 71.5 radius=20 when game is classic
  goto "Redridge Mountains" 10.37 71.26 radius=20 when game is forever
  note: Guard Parker stands at the fork. Take the northbound road afterward.

step "Use the Shipping Label from your filled Waylaid Crate." when game is forever and level >= 10 and quest 98247 is not active and quest 98247 is not completed and item 280179 >= 1
  label: label06
  use 280179
  accept 98247

step "TURN IN [Shipping Label] to Marcy Baker at Three Corners." when game is forever and quest 98247 is active
  label: give98247
  goto "Redridge Mountains" 8.6 71.8 radius=20 optional
  turnin 98247

step "Offer Marcy Baker any Notarized Shipping Container you already carry." when game is forever and item 262917 >= 1 and quest 93862 is not active and quest 93862 is not completed
  label: spf17_crate
  complete-with: next
  goto "Redridge Mountains" 9.71 70.86 radius=20 optional
  accept 93862

step "TURN IN [Crate Return] to Marcy Baker." when game is forever and quest 93862 is active and item 262917 >= 1
  label: spf17_crate_reward
  goto "Redridge Mountains" 9.71 70.86 radius=20 optional
  turnin 93862

step "ACCEPT [Encroaching Gnolls] from Guard Parker." when level >= 11 and quest 244 is not completed and quest 244 is not active
  label: book0268
  goto "Redridge Mountains" 15.3 71.5 radius=20 optional when game is classic
  goto "Redridge Mountains" 10.37 71.26 radius=20 optional when game is forever
  accept 244
  note: If you flew in and have not picked up this quest, follow the road south from Lakeshire to Three Corners; return north after accepting.

step "Follow the northbound road to the Lakeshire flight master." when quest 244 is active
  label: spf06_lakeshire_approach
  goto "Redridge Mountains" 30.6 59.4 radius=20 when game is classic
  goto "Redridge Mountains" 25.5 59.41 radius=20 when game is forever
  note: Stay on the road along the western end of Lake Everstill.

step "TAKE FP from Ariena Stormfeather at Lakeshire."
  label: book0271
  goto "Redridge Mountains" 30.6 59.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.5 59.41 radius=20 optional when game is forever
  taxi "Lakeshire"

step "TURN IN [Encroaching Gnolls] to Deputy Feldon." when quest 244 is active
  label: book0269
  goto "Redridge Mountains" 30.7 60.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.65 60.0 radius=20 optional when game is forever
  turnin 244

step "ACCEPT [Assessing the Threat] from Deputy Feldon." when quest 244 is completed and quest 246 is not completed and quest 246 is not active
  label: book0270
  goto "Redridge Mountains" 30.7 60.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.65 60.0 radius=20 optional when game is forever
  accept 246

step "ACCEPT [Show of Force] from Deputy Feldon." when game is forever and level >= 11 and quest 244 is completed and quest 98407 is not completed and quest 98407 is not active
  label: forever98407accept
  goto "Redridge Mountains" 25.65 60.0 radius=20 optional when game is forever
  accept 98407

step "ACCEPT [Hilary's Necklace] from Shawn." when quest 3741 is not completed and quest 3741 is not active
  label: book0279
  goto "Redridge Mountains" 29.3 53.6 radius=20 optional when game is classic
  goto "Redridge Mountains" 24.23 53.63 radius=20 optional when game is forever
  accept 3741

step "Cross the bridge into Lakeshire." when (quest 246 is active and quest 246 is not complete) or (quest 3741 is active and quest 3741 is not complete)
  label: spf06_bridge_north
  goto "Redridge Mountains" 32.1 48.6 radius=20 when game is classic
  goto "Redridge Mountains" 27.05 48.64 radius=20 when game is forever
  note: Take the bridge to the north bank; do not swim through the lake to reach town.

step "ACCEPT [The Lost Tools] from Foreman Oslow." when level >= 15 and quest 125 is not completed and quest 125 is not active
  label: book0278
  goto "Redridge Mountains" 32.1 48.6 radius=20 optional when game is classic
  goto "Redridge Mountains" 27.05 48.64 radius=20 optional when game is forever
  accept 125

step "ACCEPT [Blackrock Menace] from Marshal Marris." when level >= 18 and quest 20 is not completed and quest 20 is not active
  label: spf06_blackrock_accept_initial
  goto "Redridge Mountains" 33.5 49.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 28.42 48.97 radius=20 optional when game is forever
  accept 20

step "ACCEPT [Blackrock Blockade] from Marshal Marris." when game is forever and level >= 18 and quest 98387 is not completed and quest 98387 is not active
  label: forever98387accept_initial
  goto "Redridge Mountains" 28.42 48.97 radius=20 optional
  accept 98387
  note: SKIP [WANTED: Incinerator Gar'im] on the board. Elite group fight.

step "ACCEPT [The Price of Shoes] from Verner Osgood." when quest 118 is not completed and quest 118 is not active
  label: book0275
  goto "Redridge Mountains" 31.0 47.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.89 47.28 radius=20 optional when game is forever
  accept 118

step "ACCEPT [Messenger to Stormwind] from Magistrate Solomon." when level >= 14 and quest 120 is not completed and quest 120 is not active
  label: book0272
  goto "Redridge Mountains" 30.0 44.5 radius=20 optional when game is classic
  goto "Redridge Mountains" 24.9 44.45 radius=20 optional when game is forever
  accept 120

step "TURN IN [The Defias Brotherhood] to Wiley the Black upstairs in the inn." when quest 65 is active
  label: book0273
  goto "Redridge Mountains" 26.5 45.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 21.39 45.35 radius=20 optional when game is forever
  turnin 65

step "ACCEPT [The Defias Brotherhood] from Wiley the Black. Carry to Gryan in Westfall." when quest 65 is completed and quest 132 is not completed and quest 132 is not active
  label: book0274
  goto "Redridge Mountains" 26.5 45.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 21.39 45.35 radius=20 optional when game is forever
  accept 132

step "ACCEPT [A Free Lunch] from Darcy in the inn." when quest 129 is not completed and quest 129 is not active
  label: book0276
  goto "Redridge Mountains" 26.6 44.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 21.66 44.35 radius=20 optional when game is forever
  accept 129

step "SET HEARTH at the Lakeshire inn."
  label: spf06_hearth
  goto "Redridge Mountains" 27.0 44.8 radius=20 optional when game is classic
  goto "Redridge Mountains" 22.1 44.9 radius=20 optional when game is forever
  hearth set="Lakeshire"
  note: Verify your Hearthstone tooltip says Lakeshire before leaving.

step "ACCEPT [Dry Times] from Barkeep Daniels." when quest 116 is not completed and quest 116 is not active
  label: spf06_dry_accept
  goto "Redridge Mountains" 26.5 44.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 21.5 44.1 radius=20 optional when game is forever
  accept 116

step "ACCEPT [Selling Fish] from Dockmaster Baren." when level >= 16 and quest 127 is not completed and quest 127 is not active
  label: spf06_fish_accept
  goto "Redridge Mountains" 27.7 47.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 22.63 47.38 radius=20 optional when game is forever
  accept 127

step "ACCEPT [Murloc Poachers] from Dockmaster Baren." when level >= 20 and quest 150 is not completed and quest 150 is not active
  label: spf06_fins_accept
  goto "Redridge Mountains" 27.7 47.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 22.63 47.38 radius=20 optional when game is forever
  accept 150

step "ACCEPT [Redridge Goulash] from Chef Breanna." when level >= 15 and quest 92 is not completed and quest 92 is not active
  label: book0277
  goto "Redridge Mountains" 22.7 43.8 radius=20 optional when game is classic
  goto "Redridge Mountains" 17.8 43.9 radius=20 optional when game is forever
  accept 92

step "LOOT 5 Great Goretusk Snouts west of Lakeshire." when quest 92 is active and quest 92 is not complete
  label: book0283
  goto "Redridge Mountains" 16.0 49.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 11.6 49.6 radius=20 optional when game is forever
  complete 92 objective="Great Goretusk Snout" count=5
  > LOOT 5 Great Goretusk Snouts.
  note: Hunt Great Goretusks along the fields west of the town. Avoid the higher-level named boar Bellygrub for now.

step "Find Hilary's Necklace in the shallows." when quest 3741 is active and quest 3741 is not complete
  label: book0280
  goto "Redridge Mountains" 27.2 54.1 radius=20 optional when game is classic
  goto "Redridge Mountains" 23.25 53.36 radius=20 optional when game is forever
  goto "Redridge Mountains" 24.9 54.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 32.99 54.66 radius=20 optional when game is classic
  goto "Redridge Mountains" 19.2 54.6 radius=20 optional when game is forever
  goto "Redridge Mountains" 21.7 51.4 radius=20 optional when game is forever
  goto "Redridge Mountains" 28.8 55.4 radius=20 optional when game is forever
  goto "Redridge Mountains" 31.8 54.3 radius=20 optional when game is forever
  complete 3741
  > LOOT the necklace from Glinting Mud.
  note: Dive into the lake near the bridge. The mud is a brown mound on the lake bed; search the other marked spots if needed. Surface for air between dives. Classic additional mud: (24.9,54.4), (32.99,54.66). Forever additional mud: (14.4,51.8), (19.2,54.6), (21.7,51.4), (23.1,56.0), (28.8,55.4), (31.8,54.3).

step "Retrieve Oslow's Toolbox from the Sunken Chest." when quest 125 is active and quest 125 is not complete
  label: book0281
  goto "Redridge Mountains" 41.5 54.7 radius=20 optional when game is classic
  goto "Redridge Mountains" 36.5 54.7 radius=20 optional when game is forever
  complete 125
  > LOOT Oslow's Toolbox.
  note: Swim east along the lake. Dive to the chest on the lake bed, then surface and fight murlocs singly.

step "Complete the Lake Everstill murloc collections." when (quest 127 is active and quest 127 is not complete) or (quest 150 is active and quest 150 is not complete) or (quest 150 is not completed and item 1468 < 8)
  label: spf06_fish_hunt
  goto "Redridge Mountains" 41.9 49.6 radius=20 optional when game is classic
  goto "Redridge Mountains" 35.1 48.0 radius=20 optional when game is forever
  complete 127 when quest 127 is active
  > LOOT 10 Spotted Sunfish.
  complete 150 when quest 150 is active
  > LOOT 8 Murloc Fins.
  collect 1468 count=8 for=150 when quest 150 is not completed and quest 150 is not active
  > LOOT 8 Murloc Fins for a later quest.
  note: Hunt murlocs around the lake and eastern shallows. Stay away from elite lake creatures. Keep hunting until the required fish and fins are collected; save the fins until Dockmaster Baren requests them.

step "TURN IN [Hilary's Necklace] to Hilary." when quest 3741 is active
  label: book0287
  goto "Redridge Mountains" 29.2 53.6 radius=20 optional when game is classic
  goto "Redridge Mountains" 24.15 53.63 radius=20 optional when game is forever
  turnin 3741

step "TURN IN [The Lost Tools] to Foreman Oslow." when quest 125 is active
  label: book0288
  goto "Redridge Mountains" 32.1 48.6 radius=20 optional when game is classic
  goto "Redridge Mountains" 27.05 48.64 radius=20 optional when game is forever
  turnin 125

step "ACCEPT [The Everstill Bridge] from Foreman Oslow." when level >= 15 and quest 125 is completed and quest 89 is not completed and quest 89 is not active
  label: book0289
  goto "Redridge Mountains" 32.1 48.6 radius=20 optional when game is classic
  goto "Redridge Mountains" 27.05 48.64 radius=20 optional when game is forever
  accept 89

step "TURN IN [Selling Fish] to Dockmaster Baren." when quest 127 is active
  label: spf06_fish_turn
  goto "Redridge Mountains" 27.7 47.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 22.63 47.38 radius=20 optional when game is forever
  turnin 127

step "ACCEPT [Murloc Poachers] from Dockmaster Baren." when level >= 20 and quest 150 is not completed and quest 150 is not active
  label: spf06_fins_accept_later
  goto "Redridge Mountains" 27.7 47.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 22.63 47.38 radius=20 optional when game is forever
  accept 150

step "TURN IN [Murloc Poachers] to Dockmaster Baren." when quest 150 is active and quest 150 is complete
  label: spf06_fins_turn
  goto "Redridge Mountains" 27.7 47.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 22.63 47.38 radius=20 optional when game is forever
  turnin 150

step "Cross the bridge and follow the road south to Three Corners." when (quest 118 is active and quest 118 is not complete) or (quest 120 is active and quest 120 is not complete) or (quest 129 is active and quest 129 is not complete) or quest 118 is active or quest 120 is active or quest 129 is active or (game is forever and quest 92748 is active)
  label: spf06_road_south
  goto "Redridge Mountains" 15.3 71.5 radius=20 when game is classic
  goto "Redridge Mountains" 10.37 71.26 radius=20 when game is forever
  note: Pass the flight master and follow the road west to the fork.

step "TURN IN [A Free Lunch] to Guard Parker." when quest 129 is active
  label: book0290
  goto "Redridge Mountains" 15.3 71.5 radius=20 optional when game is classic
  goto "Redridge Mountains" 10.37 71.26 radius=20 optional when game is forever
  turnin 129

step "ACCEPT [Visit the Herbalist] from Guard Parker. Carry to Martie Jainrose." when quest 129 is completed and quest 130 is not completed and quest 130 is not active
  label: book0291
  goto "Redridge Mountains" 15.3 71.5 radius=20 optional when game is classic
  goto "Redridge Mountains" 10.37 71.26 radius=20 optional when game is forever
  accept 130

step "Follow the road west through the Elwynn border." when quest 118 is active or quest 120 is active or quest 147 is active or (quest 116 is active and item 1939 < 1) or (game is forever and quest 92748 is active)
  label: spf06_west_border
  goto "Elwynn Forest" 90.0 72.0 radius=20
  note: Take the west road at Three Corners, not the south road to Duskwood.

step "Follow the road west to the Guard Thomas junction." when quest 118 is active or quest 120 is active or quest 147 is active or (quest 116 is active and item 1939 < 1) or (game is forever and quest 92748 is active)
  label: spf06_eastvale_return
  goto "Elwynn Forest" 74.0 72.3 radius=20
  note: Continue west along the main road, not north into the logging camp.

step "Follow the main road west to Goldshire." when quest 118 is active or quest 120 is active or quest 147 is active or (quest 116 is active and item 1939 < 1) or (game is forever and quest 92748 is active)
  label: book0292
  goto "Elwynn Forest" 42.0 65.0 radius=20
  note: Stay on the road past Eastvale and the bridge.

step "TURN IN [The Price of Shoes] to Smith Argus." when quest 118 is active
  label: book0293
  goto "Elwynn Forest" 41.7 65.5 radius=20 optional
  turnin 118

step "ACCEPT [Return to Verner] from Smith Argus." when quest 118 is completed and quest 119 is not completed and quest 119 is not active
  label: book0295
  goto "Elwynn Forest" 41.7 65.5 radius=20 optional
  accept 119

step "TURN IN [Manhunt] to Marshal Dughan." when (quest 147 is active) and quest 147 is complete
  label: book0294
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 147

step "BUY a Skin of Sweet Rum for [Dry Times]." when quest 116 is active and item 1939 < 1
  label: spf06_buy_rum
  goto "Elwynn Forest" 44.0 65.7 radius=20 optional
  collect 1939 count=1 for=116
  > Buy 1 Skin of Sweet Rum from Barkeep Dobbins in the Lion's Pride Inn.

step "Follow the north road from Goldshire to Stormwind." when quest 120 is active or (quest 116 is active and item 1941 < 1) or (game is forever and quest 92748 is active)
  label: book0296
  goto "Elwynn Forest" 32.1 49.3 radius=20
  note: Stay on the road, then enter the city through the main gate.

step "Enter Stormwind City." when quest 120 is active or (quest 116 is active and item 1941 < 1) or (game is forever and quest 92748 is active)
  label: spf06_enter_sw
  enter "Stormwind City"

step "TURN IN [Messenger to Stormwind] to General Marcus Jonathan." when quest 120 is active
  label: book0297
  goto "Stormwind City" 64.0 75.3 radius=20 optional when game is classic
  goto "Stormwind City" 69.14 82.71 radius=20 optional when game is forever
  turnin 120

step "ACCEPT [Messenger to Stormwind] from General Marcus Jonathan." when quest 120 is completed and quest 121 is not completed and quest 121 is not active
  label: book0298
  goto "Stormwind City" 64.0 75.3 radius=20 optional when game is classic
  goto "Stormwind City" 69.14 82.71 radius=20 optional when game is forever
  accept 121

step "BUY a Cask of Merlot for [Dry Times]." when quest 116 is active and item 1941 < 1
  label: spf06_buy_merlot
  goto "Stormwind City" 52.2 67.8 radius=20 optional when game is classic
  goto "Stormwind City" 60.0 76.9 radius=20 optional when game is forever
  collect 1941 count=1 for=116
  > Buy 1 Cask of Merlot from Roberto Pupellyverbos at Gallina Winery.
  note: Keep the keg from Westfall and these purchases for the upcoming Darkshire trip.

step "TURN IN [Explosive Consultation] to Sprite Jumpsprocket in the Dwarven District." when game is forever and quest 92748 is active
  label: spf92748_turnin
  goto "Stormwind City" 61.8 30.8 radius=20 optional
  turnin 92748

step "ACCEPT [A Dynamite Plan] from Sprite Jumpsprocket." when game is forever and quest 92748 is completed and quest 92749 is not completed and quest 92749 is not active
  label: spf92749_accept
  goto "Stormwind City" 61.8 30.8 radius=20 optional
  accept 92749
  note: This quest needs 10 Rough Dynamite. It does not drop from enemies; it comes from Engineering, trading or the Auction House. If you cannot get it now, keep the quest and finish the chain on a later Stormwind visit.

step "BUY 10 Rough Dynamite at the Auction House if you can afford it." when game is forever and quest 92749 is active and item 4358 < 10
  label: spf92749_dynamite
  goto "Stormwind City" 61.0 71.0 radius=20 optional
  collect 4358 count=10 for=92749
  optional
  note: Engineers can craft it instead. Skip this step if the price is too high; the rest of this chain waits until you have all 10.

step "TURN IN [A Dynamite Plan] to Sprite Jumpsprocket." when game is forever and quest 92749 is active and item 4358 >= 10
  label: spf92749_turnin
  goto "Stormwind City" 61.8 30.8 radius=20 optional
  turnin 92749

step "ACCEPT [Detonation at a Distance] from Sprite Jumpsprocket." when game is forever and quest 92749 is completed and quest 92750 is not completed and quest 92750 is not active
  label: spf92750_accept
  goto "Stormwind City" 61.8 30.8 radius=20 optional
  accept 92750

step "TURN IN [Detonation at a Distance] to Jasper Fel at Stormwind Intelligence in Old Town." when game is forever and quest 92750 is active
  label: spf92750_turnin
  goto "Stormwind City" 80.0 70.0 radius=20 optional
  turnin 92750

step "ACCEPT [Detonation at a Distance] from Jasper Fel." when game is forever and quest 92750 is completed and quest 92751 is not completed and quest 92751 is not active
  label: spf92751_accept
  goto "Stormwind City" 80.0 70.0 radius=20 optional
  accept 92751

step "TURN IN [Detonation at a Distance] to Sprite Jumpsprocket in the Dwarven District." when game is forever and quest 92751 is active
  label: spf92751_turnin
  goto "Stormwind City" 61.8 30.8 radius=20 optional
  turnin 92751

step "ACCEPT [Explosive Consultation] from Sprite Jumpsprocket. Carry to Alba Fairmoon at Sentinel Hill." when game is forever and quest 92751 is completed and quest 92752 is not completed and quest 92752 is not active
  label: spf92752_accept
  goto "Stormwind City" 61.8 30.8 radius=20 optional
  accept 92752
  note: Chapter 07 takes you to Sentinel Hill, where you turn this in. Skip the follow-up, Destruction in Deadmines, because it is a dungeon quest.

step "TAKE FP in Stormwind if not already known." when zone is "Stormwind City"
  label: spf06_sw_fp
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 optional when game is forever
  taxi "Stormwind"

step "FLY Stormwind to Lakeshire." when zone is "Stormwind City"
  label: book0299
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 optional when game is forever
  fly "Lakeshire"

step "Arrive in Redridge Mountains before continuing."
  label: spf06_arrive_rr
  goto "Redridge Mountains" 30.6 59.4 radius=20 when game is classic
  goto "Redridge Mountains" 25.5 59.41 radius=20 when game is forever
  enter "Redridge Mountains"
  note: Wait until the gryphon has landed, then cross the bridge into town.

step "TURN IN [Messenger to Stormwind] to Magistrate Solomon." when quest 121 is active
  label: book0300
  goto "Redridge Mountains" 30.0 44.5 radius=20 optional when game is classic
  goto "Redridge Mountains" 24.9 44.45 radius=20 optional when game is forever
  turnin 121

step "ACCEPT [Messenger to Westfall] from Magistrate Solomon. Carry to Gryan." when quest 121 is completed and quest 143 is not completed and quest 143 is not active
  label: book0301
  goto "Redridge Mountains" 30.0 44.5 radius=20 optional when game is classic
  goto "Redridge Mountains" 24.9 44.45 radius=20 optional when game is forever
  accept 143

step "TURN IN [Return to Verner] to Verner Osgood." when quest 119 is active
  label: book0302
  goto "Redridge Mountains" 31.0 47.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.89 47.28 radius=20 optional when game is forever
  turnin 119

step "ACCEPT [Underbelly Scales] from Verner Osgood." when level >= 14 and quest 119 is completed and quest 122 is not completed and quest 122 is not active
  label: book0303
  goto "Redridge Mountains" 31.0 47.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.89 47.28 radius=20 optional when game is forever
  accept 122

step "ACCEPT [A Baying of Gnolls] from Verner Osgood." when level >= 15 and quest 119 is completed and quest 124 is not completed and quest 124 is not active
  label: book0304
  goto "Redridge Mountains" 31.0 47.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.89 47.28 radius=20 optional when game is forever
  accept 124

step "TURN IN [Visit the Herbalist] to Martie Jainrose." when quest 130 is active
  label: book0305
  goto "Redridge Mountains" 21.9 46.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 17.1 46.4 radius=20 optional when game is forever
  turnin 130

step "ACCEPT [Delivering Daffodils] from Martie Jainrose." when quest 130 is completed and quest 131 is not completed and quest 131 is not active
  label: book0306
  goto "Redridge Mountains" 21.9 46.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 17.1 46.4 radius=20 optional when game is forever
  accept 131

step "TURN IN [Delivering Daffodils] to Darcy." when quest 131 is active
  label: book0307
  goto "Redridge Mountains" 26.6 44.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 21.66 44.35 radius=20 optional when game is forever
  turnin 131

step "ACCEPT [Blackrock Menace] from Marshal Marris." when level >= 18 and quest 20 is not completed and quest 20 is not active
  label: spf06_blackrock_accept_early
  goto "Redridge Mountains" 33.5 49.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 28.42 48.97 radius=20 optional when game is forever
  accept 20

step "ACCEPT [Blackrock Blockade] from Marshal Marris." when game is forever and level >= 18 and quest 98387 is not completed and quest 98387 is not active
  label: forever98387accept_early
  goto "Redridge Mountains" 28.42 48.97 radius=20 optional
  accept 98387

step "Cross the bridge and take the road south toward Three Corners." when (quest 122 is active and quest 122 is not complete) or (quest 246 is active and quest 246 is not complete) or (game is forever and quest 98407 is active and quest 98407 is not complete) or (quest 92 is active and quest 92 is not complete) or (game is forever and quest 98387 is active and quest 98387 is not complete)
  label: spf06_south_bridge
  goto "Redridge Mountains" 30.6 59.4 radius=20 when game is classic
  goto "Redridge Mountains" 25.5 59.41 radius=20 when game is forever
  note: Follow the road from the north bank, across the bridge and past the flight master.

step "Hunt Tarantulas near Three Corners for Redridge Goulash." when quest 92 is active and quest 92 is not complete
  label: book0282
  goto "Redridge Mountains" 12.4 77.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 7.3 78.0 radius=20 optional when game is forever
  complete 92 objective="Crisp Spider Meat" count=5
  > LOOT 5 Crisp Spider Meats.
  note: Hunt the spiders in the southwest foothills around the road. Loot any remaining Goretusk Snouts along the way.

step "Complete the southern gnoll and whelp hunts." when (quest 122 is active and quest 122 is not complete) or (quest 246 is active and quest 246 is not complete) or (game is forever and quest 98407 is active and quest 98407 is not complete)
  label: grouped_book0313
  goto "Redridge Mountains" 30.8 82.1 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.99 81.81 radius=20 optional when game is forever
  goto "Redridge Mountains" 32.6 74.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 37.1 72.9 radius=20 optional when game is forever
  goto "Redridge Mountains" 28.5 67.1 radius=20 optional when game is forever
  complete 246 objective=1 when quest 246 is active
  > KILL 10 Redridge Mongrels.
  complete 246 objective=2 when quest 246 is active
  > KILL 6 Redridge Poachers.
  complete 98407 objective=1 when game is forever and quest 98407 is active
  > LOOT 5 Spiked Collars from Redridge Thrashers.
  complete 122 when quest 122 is active
  > LOOT 6 Underbelly Whelp Scales from Black Dragon Whelps.
  note: Enter the gnoll camps off Lakeridge Highway; loot collars while hunting Mongrels and Poachers. Whelps roam the southern shore and foothills. Hunt all four objectives together. Classic whelps near (32.6,74.4); Forever whelps near (28.5,67.1). Forever additional gnoll camps near (37.1,72.9). Stay away from elite creatures.

step "Finish any remaining Spiked Collars from Redridge Thrashers." when game is forever and quest 98407 is active and quest 98407 is not complete
  label: forever98407objective
  goto "Redridge Mountains" 25.77 81.67 radius=20 optional
  complete 98407 objective=1
  > LOOT 5 Spiked Collars in total.

step "Hunt Dire Condors along the southern highway." when quest 92 is active and quest 92 is not complete
  label: book0312
  goto "Redridge Mountains" 59.8 76.1 radius=20 optional when game is classic
  goto "Redridge Mountains" 54.2 77.2 radius=20 optional when game is forever
  complete 92 objective="Tough Condor Meat" count=5
  > LOOT 5 Tough Condor Meats.
  note: Stay on Lakeridge Highway and hunt condors in the adjacent fields. Collect any missing goretusk and spider meat while traveling. Do not enter Stonewatch.

step "Continue east along Lakeridge Highway toward Render's Valley." when game is forever and quest 98387 is active and quest 98387 is not complete
  label: spf06_blockade_approach_south
  goto "Redridge Mountains" 54.2 77.2 radius=20 when game is forever
  note: Follow Lakeridge Highway east, past the condor fields. Do not take the uphill road to Stonewatch Keep.

step "Collect supplies and stolen weapons in Render's Valley." when game is forever and quest 98387 is active and quest 98387 is not complete
  label: forever98387objective_south
  goto "Redridge Mountains" 69.9 77.5 radius=20 optional
  goto "Redridge Mountains" 71.2 77.4 radius=20 optional
  complete 98387 objective=2
  > LOOT 8 Stolen Weapons from weapon racks and loose weapons.
  complete 98387 objective=1
  > LOOT 10 Blackrock Supplies from crates, sacks and other supplies.
  complete 20 when quest 20 is active
  > LOOT 10 Battleworn Axes from nearby Blackrock orcs.
  note: Approach the outdoor camps from the highway. Look for weapon racks near (71.2,77.4) and supplies near (69.9,77.5). Clear non-elite orcs singly and wait for objects to respawn if necessary. No cave or keep entry is required. SKIP [WANTED: Incinerator Gar'im]. He is elite. Stay out of his camp.

step "Return west along Lakeridge Highway to the Lakeshire road." when quest 246 is active or (game is forever and quest 98407 is active) or quest 122 is active or quest 92 is active or (game is forever and quest 98387 is active)
  label: spf06_return_south
  goto "Redridge Mountains" 30.6 59.4 radius=20 when game is classic
  goto "Redridge Mountains" 25.5 59.41 radius=20 when game is forever
  note: Retrace the highway west, then turn north toward the flight master.

step "TURN IN [Assessing the Threat] to Deputy Feldon." when quest 246 is active
  label: book0286
  goto "Redridge Mountains" 30.7 60.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.65 60.0 radius=20 optional when game is forever
  turnin 246

step "TURN IN [Show of Force] to Deputy Feldon." when (game is forever and quest 98407 is active) and quest 98407 is complete
  label: forever98407turnin
  goto "Redridge Mountains" 25.65 60.0 radius=20 optional
  turnin 98407

step "TURN IN [Blackrock Blockade] to Marshal Marris." when (game is forever and quest 98387 is active) and quest 98387 is complete
  label: forever98387turnin_south
  goto "Redridge Mountains" 28.42 48.97 radius=20 optional
  turnin 98387

step "TURN IN [Blackrock Menace] to Marshal Marris." when quest 20 is active and quest 20 is complete
  label: spf06_blackrock_turn_south
  goto "Redridge Mountains" 33.5 49.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 28.42 48.97 radius=20 optional when game is forever
  turnin 20

step "TURN IN [Underbelly Scales] to Verner Osgood." when quest 122 is active
  label: book0315
  goto "Redridge Mountains" 31.0 47.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.89 47.28 radius=20 optional when game is forever
  turnin 122

step "TURN IN [Redridge Goulash] to Chef Breanna." when quest 92 is active
  label: book0317
  goto "Redridge Mountains" 22.7 43.8 radius=20 optional when game is classic
  goto "Redridge Mountains" 17.8 43.9 radius=20 optional when game is forever
  turnin 92

step "Take the road north out of Lakeshire into Redridge Canyons." when (quest 89 is active and quest 89 is not complete) or (quest 124 is active and quest 124 is not complete)
  label: spf06_canyons_road
  goto "Redridge Mountains" 31.9 41.2 radius=20 when game is classic
  goto "Redridge Mountains" 26.8 41.2 radius=20 when game is forever
  note: Go north from Lakeshire, following the path up to the open canyon rather than climbing the cliffs.

step "Follow the canyon path west toward the gnoll camps." when (quest 89 is active and quest 89 is not complete) or (quest 124 is active and quest 124 is not complete)
  label: book0308
  goto "Redridge Mountains" 23.1 36.3 radius=20 when game is classic
  goto "Redridge Mountains" 21.1 35.8 radius=20 when game is forever
  note: Clear the gnolls on the path and look for brutes and mystics in the nearby camps.

step "Complete the northern gnoll and bridge-material hunts." when (quest 89 is active and quest 89 is not complete) or (quest 124 is active and quest 124 is not complete)
  label: grouped_book0310
  goto "Redridge Mountains" 23.1 36.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 16.7 36.2 radius=20 optional when game is forever
  goto "Redridge Mountains" 29.1 26.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 33.9 31.7 radius=20 optional when game is forever
  goto "Redridge Mountains" 26.3 22.7 radius=20 optional when game is forever
  complete 124 objective="Redridge Brute" count=10 when quest 124 is active
  > KILL 10 Redridge Brutes.
  complete 124 objective="Redridge Mystic" count=8 when quest 124 is active
  > KILL 8 Redridge Mystics.
  complete 89 objective="Iron Pike" count=5 when quest 89 is active
  > LOOT 5 Iron Pikes.
  complete 89 objective="Iron Rivet" count=5 when quest 89 is active
  > LOOT 5 Iron Rivets.
  note: Hunt Brutes, Mystics and Bashers together. Search the northern camps if more are needed; finish both quests before returning. Classic additional camp (29.1,26.0); Forever additional camps (33.9,31.7) and (26.3,22.7).

step "Finish any remaining Redridge Mystics." when quest 124 is active and quest 124 is not complete
  label: book0309
  goto "Redridge Mountains" 29.1 26.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 26.3 22.7 radius=20 optional when game is forever
  complete 124 objective="Redridge Mystic" count=8
  > KILL 8 Redridge Mystics in total.

step "Retrace the canyon path toward Lakeshire." when quest 89 is active or quest 124 is active
  label: spf06_canyons_return
  goto "Redridge Mountains" 31.9 41.2 radius=20 when game is classic
  goto "Redridge Mountains" 26.8 41.2 radius=20 when game is forever
  note: Return south through the same canyon entrance.

step "TURN IN [A Baying of Gnolls] to Verner Osgood." when quest 124 is active
  label: book0314
  goto "Redridge Mountains" 31.0 47.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.89 47.28 radius=20 optional when game is forever
  turnin 124

step "TURN IN [The Everstill Bridge] to Foreman Oslow." when quest 89 is active
  label: book0316
  goto "Redridge Mountains" 32.1 48.6 radius=20 optional when game is classic
  goto "Redridge Mountains" 27.05 48.64 radius=20 optional when game is forever
  turnin 89

step "ACCEPT [Alther's Mill] from Foreman Oslow." when game is forever and level >= 15 and quest 89 is completed and quest 98386 is not completed and quest 98386 is not active
  label: forever98386accept
  goto "Redridge Mountains" 27.05 48.64 radius=20 optional
  accept 98386

step "ACCEPT [Blackrock Menace] from Marshal Marris." when level >= 18 and quest 20 is not completed and quest 20 is not active
  label: spf06_blackrock_accept
  goto "Redridge Mountains" 33.5 49.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 28.42 48.97 radius=20 optional when game is forever
  accept 20

step "ACCEPT [Blackrock Blockade] from Marshal Marris." when game is forever and level >= 18 and quest 98387 is not completed and quest 98387 is not active
  label: forever98387accept
  goto "Redridge Mountains" 28.42 48.97 radius=20 optional
  accept 98387

step "Complete [Alther's Mill] on the northeast side of Lake Everstill." when game is forever and quest 98386 is active and quest 98386 is not complete
  label: forever98386objective
  goto "Redridge Mountains" 48.7 41.2 radius=20 optional
  goto "Redridge Mountains" 48.6 41.3 radius=20 optional
  goto "Redridge Mountains" 46.0 42.1 radius=20 optional
  complete 98386 objective=1
  > KILL 12 Greater Tarantulas.
  complete 98386 objective=2
  > Destroy 6 Tarantula Eggs.
  note: Follow the north shore road east from Lakeshire toward the mill. Look for white egg clusters outside the buildings, including at (48.6,41.3) and (46.0,42.1). Clear spiders first; clicking eggs may attract more.

step "Complete the Blackrock Menace orc hunt." when quest 20 is active and quest 20 is not complete
  label: spf06_blackrock_hunt
  goto "Redridge Mountains" 59.5 42.6 radius=20 optional when game is classic
  goto "Redridge Mountains" 55.86 43.28 radius=20 optional when game is forever
  complete 20
  > LOOT 10 Battleworn Axes.
  note: Hunt non-elite Blackrock Grunts, Outrunners and Renegades along the eastern road. Avoid Stonewatch Keep, its elite guards and groups of casters. Pull singly and continue until all axes drop.

step "Return along the north shore road toward Lakeshire." when (game is forever and quest 98386 is active) or quest 20 is active
  label: spf06_east_return
  goto "Redridge Mountains" 32.1 48.6 radius=20 when game is classic
  goto "Redridge Mountains" 27.05 48.64 radius=20 when game is forever
  note: Retrace the north bank road west. Do not cut through Stonewatch.

step "TURN IN [Alther's Mill] to Foreman Oslow." when (game is forever and quest 98386 is active) and quest 98386 is complete
  label: forever98386turnin
  goto "Redridge Mountains" 27.05 48.64 radius=20 optional
  turnin 98386

step "TURN IN [Blackrock Menace] to Marshal Marris." when quest 20 is active
  label: spf06_blackrock_turn
  goto "Redridge Mountains" 33.5 49.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 28.42 48.97 radius=20 optional when game is forever
  turnin 20

step "Cross the bridge and follow the southern road toward Render's Valley." when game is forever and quest 98387 is active and quest 98387 is not complete
  label: spf06_blockade_approach
  goto "Redridge Mountains" 54.2 77.2 radius=20 when game is forever
  note: Follow Lakeridge Highway east, past the condor fields. Do not take the uphill road to Stonewatch Keep.

step "Collect supplies and stolen weapons in Render's Valley." when game is forever and quest 98387 is active and quest 98387 is not complete
  label: forever98387objective
  goto "Redridge Mountains" 69.9 77.5 radius=20 optional
  goto "Redridge Mountains" 71.2 77.4 radius=20 optional
  complete 98387 objective=2
  > LOOT 8 Stolen Weapons from weapon racks and loose weapons.
  complete 98387 objective=1
  > LOOT 10 Blackrock Supplies from crates, sacks and other supplies.
  note: Approach the outdoor camps from the highway. Look for weapon racks near (71.2,77.4) and supplies near (69.9,77.5). Clear non-elite orcs singly and wait for objects to respawn if necessary. No cave or keep entry is required. SKIP [WANTED: Incinerator Gar'im]. He is elite. Stay out of his camp.

step "Follow Lakeridge Highway west and return to Lakeshire." when game is forever and quest 98387 is active
  label: spf06_blockade_return
  goto "Redridge Mountains" 25.5 59.41 radius=20 when game is forever
  note: Backtrack along the southern road, turn north and cross the bridge.

step "TURN IN [Blackrock Blockade] to Marshal Marris." when (game is forever and quest 98387 is active) and quest 98387 is complete
  label: forever98387turnin
  goto "Redridge Mountains" 28.42 48.97 radius=20 optional
  turnin 98387

step "ACCEPT [Murloc Poachers] from Dockmaster Baren if now level 20." when level >= 20 and quest 150 is not completed and quest 150 is not active
  label: spf06_fins_final_accept
  goto "Redridge Mountains" 27.7 47.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 22.63 47.38 radius=20 optional when game is forever
  accept 150

step "Finish any missing Murloc Fins." when quest 150 is active and quest 150 is not complete
  label: spf06_fins_final_hunt
  goto "Redridge Mountains" 41.9 49.6 radius=20 optional when game is classic
  goto "Redridge Mountains" 35.1 48.0 radius=20 optional when game is forever
  complete 150
  > LOOT 8 Murloc Fins in total.
  note: Only hunt if the fins saved earlier were insufficient.

step "TURN IN [Murloc Poachers] to Dockmaster Baren." when quest 150 is active
  label: spf06_fins_final_turn
  goto "Redridge Mountains" 27.7 47.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 22.63 47.38 radius=20 optional when game is forever
  turnin 150

step "TURN IN [Dry Times] to Barkeep Daniels." when quest 116 is active and quest 116 is complete
  label: spf06_dry_early_turn
  goto "Redridge Mountains" 26.5 44.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 21.5 44.1 radius=20 optional when game is forever
  turnin 116

step "Chapter 06 complete. Continue to Chapter 07: Westfall & Stormwind Errands."
  label: spf06_handoff
  goto "Redridge Mountains" 30.6 59.4 radius=20 when game is classic
  goto "Redridge Mountains" 25.5 59.41 radius=20 when game is forever
  note: Take the next guide from Lakeshire. Carry The Defias Brotherhood and Messenger to Westfall for Gryan at Sentinel Hill, and Explosive Consultation for Alba Fairmoon if you have it (Forever). Keep any saved Murloc Fins for the later Redridge visit. Keep the keg, rum and merlot for Dry Times; buy the final bottle in Darkshire on your next trip.
]])
