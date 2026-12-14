ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1426 "Dun Morogh"
  zone 1455 "Ironforge"
  zone 1432 "Loch Modan"
  zone 1453 "Stormwind City"
  quest 224 "In Defense of the King's Lands"
  quest 237 "In Defense of the King's Lands"
  quest 291 "The Reports"
  quest 267 "The Trogg Threat"
  quest 307 "Filthy Paws"
  quest 353 "Stormpike's Delivery"
  quest 414 "Stout to Kadrell"
  quest 416 "Rat Catching"
  quest 418 "Thelsamar Blood Sausages"
  quest 1338 "Stormpike's Order"
  quest 1339 "Mountaineer Stormpike's Task"
  quest 2039 "Find Bingles"
  quest 6661 "Deeprun Rat Roundup"
  quest 6662 "Me Brother, Nipsy"
  quest 86667 "Snowbound"
  quest 86614 "Silver of the Waves"
  quest 436 "Ironband's Excavation"
  item 17117 "Rat Catcher's Flute"
  item 279380 "Ceramic Jar"
  item 279379 "Jar of Snow"
  quest 95041 "Data Hoarders"

guide a-04-loch-modan
title: Chapter 04: Loch Modan, Visit 1 (12-13)
group: Scorpio Leveling
games: classic, forever
faction: alliance
races: human
levels: 12-13
version: 16
next: a-05-westfall

step "ACCEPT [In Defense of the King's Lands] from Mountaineer Cobbleflint at the southern guard tower." when game is classic and (quest 224 is not completed and quest 224 is not active)
  label: cp09_classic_book0180
  goto "Loch Modan" 22.1 73.1 radius=20 optional
  note: At the southern guard tower in Valley of Kings.
  accept 224

step "ACCEPT [The Trogg Threat] from Captain Rugelfuss." when game is classic and (quest 267 is not completed and quest 267 is not active)
  label: cp09_classic_book0181
  goto "Loch Modan" 23.2 73.7 radius=20 optional
  accept 267

step "Follow the path into Stonesplinter Valley." when game is classic and ((quest 224 is active and quest 224 is not complete) or (quest 267 is active and quest 267 is not complete))
  label: cp09_classic_spf04_trogg_entry
  goto "Loch Modan" 30.57 69.69 radius=20
  note: SKIP [Banner of the Fallen] for now. Chapter 8 returns for the stronger waves.

step "Complete [In Defense of the King's Lands] and [The Trogg Threat]." when game is classic and ((quest 224 is active and quest 224 is not complete) or (quest 267 is active and quest 267 is not complete))
  label: cp09_classic_grouped_book0182
  goto "Loch Modan" 32.5 74.8 radius=20 optional
  complete 224 objective=1 when quest 224 is active
  > KILL 10 Stonesplinter Trogg.
  complete 224 objective=2 when quest 224 is active
  > KILL 10 Stonesplinter Scout.
  complete 267 when quest 267 is active
  > LOOT 8 Trogg Stone Tooth from Stonesplinter troggs. Continue killing until all 8 drop.
  note: Collect sausage ingredients from nearby wildlife if the quest is active.

step "Return to the path out of Stonesplinter Valley." when game is classic and ((quest 224 is active and quest 224 is complete) or (quest 267 is active and quest 267 is complete))
  label: cp09_classic_spf04_trogg_exit
  goto "Loch Modan" 30.57 69.69 radius=20

step "TURN IN [In Defense of the King's Lands] to Mountaineer Cobbleflint." when game is classic and (quest 224 is active and quest 224 is complete)
  label: cp09_classic_book0185
  goto "Loch Modan" 22.1 73.1 radius=20 optional
  turnin 224

step "TURN IN [The Trogg Threat] to Captain Rugelfuss." when game is classic and (quest 267 is active and quest 267 is complete)
  label: cp09_classic_book0186
  goto "Loch Modan" 23.2 73.7 radius=20 optional
  turnin 267

step "ACCEPT [In Defense of the King's Lands] from Mountaineer Gravelgaw." when game is classic and (quest 224 is completed and quest 237 is not completed and quest 237 is not active)
  label: cp09_classic_spf237_accept
  goto "Loch Modan" 23.52 76.37 radius=20 optional
  accept 237
  > Hold for Chapter 08, Loch Modan (Second Visit).

step "Follow the road north toward Thelsamar."
  label: spf04_return_town01
  goto "Loch Modan" 28.27 65.68 radius=20

step "Stay on the main road north toward Thelsamar."
  label: spf04_arrival_road
  goto "Loch Modan" 31.1 57.4 radius=20
  note: Follow the road uphill toward the town, not through the hills.

step "Continue along the road to Thelsamar."
  label: spf04_return_town02
  goto "Loch Modan" 33.9 51.0 radius=20

step "TAKE FP Thelsamar from Thorgrum Borrelson."
  label: book0177
  goto "Loch Modan" 33.9 51.0 radius=20 optional
  taxi "Thelsamar"

step "TURN IN [Stout to Kadrell] to Mountaineer Kadrell." when quest 414 is active
  label: book0174
  goto "Loch Modan" 32.7 49.7 radius=20 optional
  turnin 414
  note: Kadrell patrols through Thelsamar. Also check near (34.9, 47.0).

step "ACCEPT [Rat Catching] from Mountaineer Kadrell." when quest 416 is not completed and quest 416 is not active
  label: book0175
  goto "Loch Modan" 32.7 49.7 radius=20 optional
  accept 416

step "ACCEPT [Mountaineer Stormpike's Task] from Mountaineer Kadrell." when quest 1339 is not completed and quest 1339 is not active and quest 1338 is not active and quest 1338 is not completed
  label: book0176
  goto "Loch Modan" 32.7 49.7 radius=20 optional
  accept 1339

step "SET HEARTH at Stoutlager Inn."
  label: book0178
  goto "Loch Modan" 35.5 48.4 radius=20 optional
  hearth set
  note: Speak to Innkeeper Hearthstove inside Stoutlager Inn. Confirm the new home. Check your Hearthstone tooltip before leaving; it must return you to Thelsamar, NOT Kharanos or Thunderbrew Distillery.

step "ACCEPT [Thelsamar Blood Sausages] from Vidra Hearthstove." when quest 418 is not completed and quest 418 is not active
  label: book0179
  goto "Loch Modan" 34.8 49.3 radius=20 optional
  accept 418

step "TURN IN [Thelsamar Blood Sausages] to Vidra Hearthstove." when quest 418 is active and quest 418 is complete
  label: spf04_early418_turnin
  goto "Loch Modan" 34.8 49.3 radius=20 optional
  turnin 418

step "ACCEPT [Snowbound] from Grenhild Darktalon." when game is forever and quest 86667 is not completed and quest 86667 is not active
  label: spf04_snowbound_pickup
  goto "Loch Modan" 36.5 48.3 radius=20 optional
  accept 86667

step "ACCEPT [Ironband's Excavation] from Jern Hornhelm." when level >= 13 and quest 436 is not completed and quest 436 is not active
  label: spf04_436_accept
  goto "Loch Modan" 37.2 47.4 radius=20 optional
  accept 436
  note: Jern is downstairs. Keep this quest for Chapter 08, when the eastern excavation, Farstrider Lodge and Bingles circuits are grouped.

step "Head to the main road outside Thelsamar." when game is forever and ((quest 224 is not completed) or (quest 267 is not completed) or (game is forever and quest 86667 is active and quest 86667 is not complete))
  label: spf04_snowbound_path01
  goto "Loch Modan" 32.9 49.5 radius=20
  note: Look for the stone walls and wooden signpost.

step "Follow the main road south." when game is forever and ((quest 224 is not completed) or (quest 267 is not completed) or (game is forever and quest 86667 is active and quest 86667 is not complete))
  label: spf04_snowbound_path02
  goto "Loch Modan" 31.1 57.4 radius=20
  note: Stay on the road. Kill boars, bears and spiders for Thelsamar Blood Sausages along the way.

step "Continue southwest toward the South Gate Pass trail." when game is forever and ((quest 224 is not completed) or (quest 267 is not completed) or (game is forever and quest 86667 is active and quest 86667 is not complete))
  label: spf04_snowbound_path
  goto "Loch Modan" 28.4 64.2 radius=20
  note: Follow the road toward the western trail. Do not attempt to cross the mountains.

step "Follow the bend in the road toward South Gate Pass." when game is forever and quest 86667 is active and quest 86667 is not complete
  label: spf04_snowbound_bend
  goto "Loch Modan" 26.8 66.4 radius=20
  note: Follow the trail between the mountains; do not climb the rock face.

step "Collect snow for [Snowbound]." when game is forever and quest 86667 is active and quest 86667 is not complete
  label: spf04_snowbound_collect
  goto "Loch Modan" 19.6 63.1 radius=20 optional
  use 279380
  complete 86667
  > Follow the western trail to the tunnel mouth. Use the Ceramic Jar on the Loch Modan side of South Gate Pass. Do not enter the tunnel.

step "Follow the trail back to the main road after gathering snow." when game is forever and quest 86667 is active and quest 86667 is complete and ((quest 224 is not completed) or (quest 267 is not completed))
  label: spf04_snowbound_backtrail
  goto "Loch Modan" 26.8 66.4 radius=20
  note: Retrace the same accessible trail before traveling to the Valley of Kings guard tower.

step "ACCEPT [In Defense of the King's Lands] from Mountaineer Cobbleflint at the southern guard tower." when game is forever and (quest 224 is not completed and quest 224 is not active)
  label: book0180
  goto "Loch Modan" 22.1 73.1 radius=20 optional
  note: At the southern guard tower in Valley of Kings.
  accept 224

step "ACCEPT [The Trogg Threat] from Captain Rugelfuss." when game is forever and (quest 267 is not completed and quest 267 is not active)
  label: book0181
  goto "Loch Modan" 23.2 73.7 radius=20 optional
  accept 267

step "Follow the path into Stonesplinter Valley." when game is forever and ((quest 224 is active and quest 224 is not complete) or (quest 267 is active and quest 267 is not complete))
  label: spf04_trogg_entry
  goto "Loch Modan" 30.57 69.69 radius=20
  note: SKIP [Banner of the Fallen] for now. Chapter 8 returns for the stronger waves.

step "Complete [In Defense of the King's Lands] and [The Trogg Threat]." when game is forever and ((quest 224 is active and quest 224 is not complete) or (quest 267 is active and quest 267 is not complete))
  label: grouped_book0182
  goto "Loch Modan" 32.5 74.8 radius=20 optional
  complete 224 objective=1 when quest 224 is active
  > KILL 10 Stonesplinter Trogg.
  complete 224 objective=2 when quest 224 is active
  > KILL 10 Stonesplinter Scout.
  complete 267 when quest 267 is active
  > LOOT 8 Trogg Stone Tooth from Stonesplinter troggs. Continue killing until all 8 drop.
  note: Collect sausage ingredients from nearby wildlife if the quest is active.

step "Return to the path out of Stonesplinter Valley." when game is forever and ((quest 224 is active and quest 224 is complete) or (quest 267 is active and quest 267 is complete))
  label: spf04_trogg_exit
  goto "Loch Modan" 30.57 69.69 radius=20

step "TURN IN [In Defense of the King's Lands] to Mountaineer Cobbleflint." when game is forever and (quest 224 is active and quest 224 is complete)
  label: book0185
  goto "Loch Modan" 22.1 73.1 radius=20 optional
  turnin 224

step "TURN IN [The Trogg Threat] to Captain Rugelfuss." when game is forever and (quest 267 is active and quest 267 is complete)
  label: book0186
  goto "Loch Modan" 23.2 73.7 radius=20 optional
  turnin 267

step "ACCEPT [In Defense of the King's Lands] from Mountaineer Gravelgaw." when game is forever and (quest 224 is completed and quest 237 is not completed and quest 237 is not active)
  label: spf237_accept
  goto "Loch Modan" 23.52 76.37 radius=20 optional
  accept 237
  > Hold for Chapter 08, Loch Modan (Second Visit).

step "Follow the road north after the southern quest circuit." when game is forever
  label: spf04_south_exit
  goto "Loch Modan" 28.27 65.68 radius=20
  note: Stay on the road and hunt boars, bears and spiders for any remaining sausage ingredients.

step "Follow the main road north toward Thelsamar." when game is forever
  label: spf04_south_return_road
  goto "Loch Modan" 31.1 57.4 radius=20
  note: Keep hunting boars, bears and spiders if Thelsamar Blood Sausages is active.

step "Continue north through Thelsamar." when game is forever
  label: spf04_south_return_town
  goto "Loch Modan" 33.9 51.0 radius=20
  note: Silver of the Waves is scheduled with the lake and island objectives in Chapter 08. If already accepted, turn it in on the northern return. Turn in any completed Rat Catching objectives before heading north.

step "TURN IN [Rat Catching] to Mountaineer Kadrell (patrols the road near Thelsamar; 32.7, 49.7)." when game is forever and (quest 416 is active and quest 416 is complete)
  label: cp09_mid416_turnin
  goto "Loch Modan" 32.7 49.7 radius=20 optional
  turnin 416

step "TURN IN [Thelsamar Blood Sausages] to Vidra Hearthstove." when quest 418 is active and quest 418 is complete and quest 307 is not completed
  label: spf04_mid418_turnin
  goto "Loch Modan" 34.8 49.3 radius=20 optional
  turnin 418

step "Join the road leading north out of Thelsamar." when (quest 353 is active) or (quest 1339 is active) or (quest 1338 is not completed and quest 1338 is not active) or (quest 307 is not completed) or (quest 416 is active and quest 416 is not complete) or (game is forever and quest 86667 is active and quest 86667 is complete)
  label: spf04_north_road
  goto "Loch Modan" 32.9 49.5 radius=20
  note: Follow the main road north from the stone walls and signpost, not a straight line over the hills. Kill tunnel rats for Rat Catching as you pass their camps.

step "Hunt tunnel rats west of the road as you head north." when quest 416 is active and quest 416 is not complete
  label: spf04_north_camp01
  goto "Loch Modan" 26.99 43.26 radius=20
  note: Kill Tunnel Rat Scouts, Vermin and Foragers along the accessible woodland trails. Loot ears and gather remaining sausage ingredients. Continue to the next camp; finish the full ear count with the mine objectives.

step "Continue north through the next tunnel rat camp." when quest 416 is active and quest 416 is not complete
  label: spf04_north_camp02
  goto "Loch Modan" 24.77 30.34 radius=20
  note: Kill and loot tunnel rats encountered here. Keep hunting boars, bears and spiders for Thelsamar Blood Sausages if needed.

step "Follow the main road north toward Algaz Station." when (quest 353 is active) or (quest 1339 is active) or (quest 1338 is not completed and quest 1338 is not active) or (quest 307 is not completed) or (quest 416 is active and quest 416 is not complete) or (game is forever and quest 86667 is active and quest 86667 is complete)
  label: spf04_north_approach
  goto "Loch Modan" 27.7 25.1 radius=20
  note: Stay on the main road. Hunt tunnel rats near (26.99, 43.26) and (25.0, 30.4) while traveling to Algaz Station.

step "TURN IN [Stormpike's Delivery] to Mountaineer Stormpike." when quest 353 is active
  label: book0191
  goto "Loch Modan" 24.8 18.4 radius=20 optional
  turnin 353

step "TURN IN [Mountaineer Stormpike's Task] to Mountaineer Stormpike." when quest 1339 is active
  label: book0192
  goto "Loch Modan" 24.8 18.4 radius=20 optional
  turnin 1339

step "ACCEPT [Filthy Paws] from Mountaineer Stormpike. [CAREFUL - level 15 quest; pull kobolds singly from the mine mouth]" when quest 307 is not completed and quest 307 is not active
  label: book0194
  goto "Loch Modan" 24.8 18.4 radius=20 optional
  accept 307

step "ACCEPT [Stormpike's Order] from Mountaineer Stormpike. Carry to Stormwind (Furen Longbeard)." when quest 1338 is not completed and quest 1338 is not active
  label: book0193
  goto "Loch Modan" 24.8 18.4 radius=20 optional
  accept 1338

step "Enter Silver Stream Mine." when (quest 307 is active and quest 307 is not complete) or (quest 416 is active and quest 416 is not complete)
  label: spf04_mine_entry
  goto "Loch Modan" 35.48 18.86 radius=20
  note: Enter the mine mouth and clear kobolds as you proceed. Loot Tunnel Rat Ears while collecting Miners' Gear.

step "Complete [Filthy Paws] and [Rat Catching]." when (quest 307 is active and quest 307 is not complete) or (quest 416 is active and quest 416 is not complete)
  label: book0195
  goto "Loch Modan" 35.5 19.9 radius=20 optional when quest 307 is active and quest 307 is not complete
  goto "Loch Modan" 37.47 17.07 radius=20 optional when quest 416 is active and quest 416 is not complete
  complete 307 when quest 307 is active
  > LOOT 4 Miners' Gear from Miners' League Crates.
  complete 416 when quest 416 is active
  > KILL Tunnel Rats until you have 12 Tunnel Rat Ears.
  note: Crate locations: (35.5, 19.9), (36.4, 20.7), (35.3, 22.0), (35.9, 22.1), (34.9, 23.4), (35.7, 24.3). Follow the mine rails through accessible tunnels. Clear and loot nearby rats while collecting crates. Both objectives must be finished before advancing. Do not pull multiple kobolds at once.

step "Retrace the mine tunnels to the entrance." when (quest 307 is active and quest 307 is complete) or (quest 416 is active and quest 416 is complete)
  label: spf04_mine_exit
  goto "Loch Modan" 35.48 18.86 radius=20
  note: Follow the tunnels back outside. Loot ears from any remaining tunnel rats as you exit.

step "TURN IN [Snowbound] to Norric Lochthane." when game is forever and quest 86667 is active and quest 86667 is complete
  label: spf86667_turnin
  goto "Loch Modan" 41.8 19.0 radius=20 optional
  turnin 86667
  note: Hunt tunnel rats encountered on the way to Norric and around the mine approach at (37.47, 17.07) for Rat Catching.

step "Finish collecting any remaining Tunnel Rat Ears for [Rat Catching]." when quest 416 is active and quest 416 is not complete
  label: book0190
  goto "Loch Modan" 37.47 17.07 radius=20 optional
  complete 416
  > LOOT 12 Tunnel Rat Ears in total. Continue hunting until the quest is complete.
  note: Finish any remaining ears in the northern tunnel rat camps before returning to Algaz Station. If all 12 were collected during travel, the mine or Snowbound, this step is skipped.

step "TURN IN [Filthy Paws] to Mountaineer Stormpike." when quest 307 is active and quest 307 is complete
  label: book0196
  goto "Loch Modan" 24.8 18.4 radius=20 optional
  turnin 307

step "HEARTH to Thelsamar if ready." when subzone is not "Thelsamar" and subzone is not "Stoutlager Inn" and (quest 418 is not active or quest 418 is complete) and (quest 416 is not active or quest 416 is complete) and (game is classic or quest 86614 is not active)
  label: spf04_return_hearth
  optional
  goto "Loch Modan" 32.7 49.7 radius=40
  use 6948
  note: Use only if bound to Thelsamar / Stoutlager Inn. If on cooldown or bound elsewhere, skip and follow the road. This step completes when you arrive, whether you hearth or travel.

step "Leave Algaz Station and head south on the main road." when subzone is not "Thelsamar" and subzone is not "Stoutlager Inn"
  label: spf04_north_return_road01
  goto "Loch Modan" 27.7 25.1 radius=20
  note: Follow the main road south if you did not hearth. Finish remaining wildlife ingredients along the way.

step "Follow the southbound road toward the woodland." when subzone is not "Thelsamar" and subzone is not "Stoutlager Inn" and (quest 418 is not active or quest 418 is complete)
  label: spf04_north_return_road02
  goto "Loch Modan" 36.73 41.98 radius=20
  note: Follow the main road. Kill remaining boars, bears and spiders as you travel.

step "Complete [Thelsamar Blood Sausages]." when quest 418 is active and quest 418 is not complete
  label: grouped_book0187
  goto "Loch Modan" 32.42 29.97 radius=20 optional
  goto "Loch Modan" 32.3 33.7 radius=20 optional
  complete 418 objective=1
  > KILL Mountain Boars until you have 3 Boar Intestines.
  complete 418 objective=2
  > KILL Black Bears, Elder Black Bears or Grizzled Black Bears until you have 3 Bear Meat.
  complete 418 objective=3
  > KILL Forest Lurkers until you have 3 Spider Ichor.
  goto "Loch Modan" 33.8 38.6 radius=20 optional
  goto "Loch Modan" 37.28 36.91 radius=20 optional
  note: Finish all missing ingredients as you return south through the woodland. Stay on accessible trails; do not advance until all 9 ingredients are collected.

step "Head toward the lakeshore northeast of Thelsamar." when game is forever and quest 86614 is active and quest 86614 is complete
  label: spf04_silver_path
  goto "Loch Modan" 39.47 39.21 radius=20

step "TURN IN [Silver of the Waves] to Khara Deepwater." when game is forever and quest 86614 is active and quest 86614 is complete
  label: spf04_silver_turnin
  goto "Loch Modan" 39.47 39.21 radius=20 optional
  turnin 86614

step "Return to Thelsamar for the final turn-ins." when subzone is not "Thelsamar" and subzone is not "Stoutlager Inn"
  label: spf04_north_return
  goto "Loch Modan" 32.7 49.7 radius=40
  note: Return along the road into Thelsamar. If already in town after a verified Thelsamar hearth, proceed directly to the turn-ins. Never use a hearth bound to another town.

step "TURN IN [Rat Catching] to Mountaineer Kadrell (patrols the road near Thelsamar; 32.7, 49.7)." when quest 416 is active and quest 416 is complete
  label: book0198
  goto "Loch Modan" 32.7 49.7 radius=20 optional
  turnin 416

step "TURN IN [Thelsamar Blood Sausages] to Vidra Hearthstove." when quest 418 is active and quest 418 is complete
  label: book0197
  goto "Loch Modan" 34.8 49.3 radius=20 optional
  turnin 418

step "FLY Thelsamar to Ironforge (Thorgrum Borrelson) (33.9, 51.0)."
  label: book0199
  goto "Loch Modan" 33.9 51.0 radius=20 optional
  fly "Ironforge"

step "Arrive in Ironforge before starting the city errands."
  label: spf04_if_arrival
  enter "Ironforge"
  note: Wait until your gryphon has landed.

step "TURN IN [The Reports] to Senator Barin Redstone." when quest 291 is active and quest 291 is complete
  label: spf291_turnin
  goto "Ironforge" 39.5 57.5 radius=20 optional
  turnin 291

step "TURN IN [Data Hoarders] to Jemma Quikswitch." when game is forever and quest 95041 is active and quest 95041 is complete
  label: give95041
  goto "Ironforge" 67.7 44.1 radius=20 optional
  turnin 95041

step "ACCEPT [Find Bingles] from Gnoarn. Hold for the second Loch Modan visit (Chapter 08)." when quest 2039 is not completed and quest 2039 is not active
  label: book0200
  goto "Ironforge" 69.2 50.6 radius=20 optional
  accept 2039

step "Enter the Deeprun Tram from Tinker Town. Stay on the Ironforge platform for Monty."
  label: book0201
  goto "Ironforge" 76.5 51.2 radius=20 optional
  leave "Ironforge"

step "ACCEPT [Deeprun Rat Roundup] from Monty." when quest 6661 is not active and quest 6661 is not completed
  label: spf6661_accept
  accept 6661
  > Find Monty on the middle platform near the wall, on the Ironforge side of the tram.

step "USE the Rat Catcher's Flute to capture 5 Deeprun Rats." when quest 6661 is active and quest 6661 is not complete
  label: spf6661_collect
  use 17117
  complete 6661
  > Target the small grey rats on the Ironforge platform and use the flute until 5 are captured.

step "TURN IN [Deeprun Rat Roundup] to Monty." when quest 6661 is active and quest 6661 is complete
  label: spf6661_turnin
  turnin 6661

step "ACCEPT [Me Brother, Nipsy] from Monty." when quest 6661 is completed and quest 6662 is not completed and quest 6662 is not active
  label: spf6662_accept
  accept 6662

step "Ride the Deeprun Tram to Stormwind and TURN IN [Me Brother, Nipsy]." when quest 6662 is active
  label: spf6662_turnin
  turnin 6662
  note: Board the tram and ride to the Stormwind platform. Find Nipsy on the middle platform near the wall.

step "Leave the Deeprun Tram and enter Stormwind City."
  label: spf04_tram_exit
  enter "Stormwind City"
  note: If still on the Ironforge platform, board the Deeprun Tram and ride to the Stormwind platform. Then walk through the portal at the Stormwind end. Do not exit through the Ironforge portal.

step "TURN IN [Stormpike's Order] to Furen Longbeard." when quest 1338 is active
  label: book0202
  goto "Stormwind City" 58.1 16.5 radius=20 optional when game is classic
  goto "Stormwind City" 64.6 37.2 radius=20 optional when game is forever
  turnin 1338

step "TAKE FP Stormwind City from Dungar Longdrink."
  label: spf04_sw_handoff_fp
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 optional when game is forever
  taxi "Stormwind City"

step "Continue to Chapter 05 Westfall from Stormwind."
  label: spf04_handoff
  enter "Stormwind City"
  note: Carry any unfinished higher-level Loch Modan quests for the later visit.
]])
