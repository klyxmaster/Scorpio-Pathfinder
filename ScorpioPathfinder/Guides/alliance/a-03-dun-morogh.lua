ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1097 "Elmore's Task"
  quest 403 "Guarded Thunderbrew Barrel"
  quest 312 "Tundra MacGrann's Stolen Stash"
  zone 1426 "Dun Morogh"
  zone 1455 "Ironforge"
  zone 1453 "Stormwind City"
  quest 61 "Shipment to Stormwind"
  quest 308 "Distracting Jarven"
  quest 310 "Bitter Rivals"
  quest 311 "Return to Marleth"
  quest 313 "The Grizzled Den"
  quest 315 "The Perfect Stout"
  quest 317 "Stocking Jetsteam"
  quest 318 "Evershine"
  quest 319 "A Favor for Evershine"
  quest 320 "Return to Bellowfiz"
  quest 353 "Stormpike's Delivery"
  quest 384 "Beer Basted Boar Ribs"
  quest 400 "Tools for Steelgrill"
  quest 412 "Operation Recombobulation"
  quest 413 "Shimmer Stout"
  quest 414 "Stout to Kadrell"
  quest 417 "A Pilot's Revenge"
  quest 419 "The Lost Pilot"
  quest 432 "Those Blasted Troggs!"
  quest 433 "The Public Servant"
  quest 5541 "Ammo for Rumbleshot"

  quest 96408 "A Visitor to Dun Morogh"
  quest 96392 "Farsen's Watch"
  quest 96390 "Nip 'Em in the Bud"
  quest 96391 "Underground Map"

  quest 98322 "Secure the Mountain"
  quest 98319 "Secure the Mountain"
  quest 98323 "Secure the Mountain"
  quest 98321 "Flintfire's Shipment"
  quest 98326 "Frosthowl"
  quest 99158 "Dawn in the Mountains"
  quest 99159 "Finding Warmth"
  quest 99160 "Rime's Wrath"
  quest 99161 "Rime's Wrath"
  quest 99162 "Treacherous Cold"
  quest 95212 "Never Saddle on Quality"
  quest 95213 "Stolen Blasting Powder"
  quest 95214 "Stolen Blasting Powder"
  quest 420 "Senir's Observations"
  quest 287 "Frostmane Hold"
  quest 291 "The Reports"
  item 268548 "Empty Powder Keg"
  item 274268 "Dark Iron Map"
  item 2686 "Thunder Ale"
  item 2894 "Rhapsody Malt"
  item 2840 "Copper Bar"
  item 267416 "Toughened Boar Hide"
  quest 95041 "Data Hoarders"
  quest 95217 "The Quarry's Smith"

guide a-03-dun-morogh
title: Chapter 03: Stormwind to Dun Morogh (10-12)
group: Scorpio Leveling
games: classic, forever
faction: alliance
races: human
levels: 10-12
version: 12
next: a-04-loch-modan

step "GO TO Stormwind City via the Elwynn road; enter through the main gate (Stormwind City 63.0, 73.0)." when race == human
  label: book0107
  goto "Stormwind City" 63.0 73.0 radius=20 optional when game is classic
  goto "Stormwind City" 69.2 82.4 radius=20 optional when game is forever
  enter "Stormwind City"
  note: Stormwind City errands

step "TURN IN [Shipment to Stormwind] to Morgan Pestle." when quest 61 is active
  label: book0108
  goto "Stormwind City" 56.2 64.6 radius=20 optional when game is classic
  goto "Stormwind City" 63.1 74.5 radius=20 optional when game is forever
  turnin 61

step "TAKE FP Stormwind City from Dungar Longdrink."
  label: book0109
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 optional when game is forever
  taxi "Stormwind City"

step "TURN IN [Elmore's Task] to Grimand Elmore." when quest 1097 is active
  label: spf03_1097_turnin
  goto "Stormwind City" 51.8 12.1 radius=20 optional when game is classic
  goto "Stormwind City" 59.7 34.0 radius=20 optional when game is forever
  turnin 1097

step "ACCEPT [Stormpike's Delivery] from Grimand Elmore. Carry this delivery to Loch Modan (1,050 XP; minimum level 9)." when quest 353 is not completed and quest 353 is not active
  label: book0110
  goto "Stormwind City" 51.8 12.1 radius=20 optional when game is classic
  goto "Stormwind City" 59.7 34.0 radius=20 optional when game is forever
  accept 353

step "TAKE TRAM Enter the Deeprun Tram in the Dwarven District and ride to Ironforge (Stormwind City 64.5, 7.5)."
  label: book0112
  goto "Stormwind City" 64.5 7.5 radius=20 optional when game is classic
  goto "Stormwind City" 69.4 30.4 radius=20 optional when game is forever
  enter "Ironforge"

step "TAKE FP from Gryth Thurden beside the Great Forge." when race == human
  label: book0113
  goto "Ironforge" 55.5 47.7 radius=20 optional
  taxi "Ironforge"

step "LEARN FP from Gryth Thurden beside the Great Forge." when race != human
  label: book0113_nonhuman
  goto "Ironforge" 55.5 47.7 radius=20 optional
  taxi "Ironforge"

step "ACCEPT [Data Hoarders] from Jemma Quikswitch." when game is forever and level >= 7 and quest 95041 is not active and quest 95041 is not completed
  label: get95041
  goto "Ironforge" 67.7 44.1 radius=20 optional
  accept 95041
  note: Collect cards outside Gnomeregan. Turn in when you return to Ironforge in Chapter 4.

step "EXIT Ironforge and follow the road toward Kharanos."
  label: book0114
  goto "Dun Morogh" 53.5 35.0 radius=20 optional
  enter "Dun Morogh"

step "ACCEPT [Operation Recombobulation] from Razzle Sprysprocket." when quest 412 is not completed and quest 412 is not active
  label: book0123
  goto "Dun Morogh" 45.8 49.4 radius=20 optional
  note: Kharanos and Steelgrill's Depot pickups
  accept 412

step "ACCEPT [Tools for Steelgrill] from Tharek Blackstone." when quest 400 is not completed and quest 400 is not active
  label: book0115
  goto "Dun Morogh" 46.0 51.7 radius=20 optional
  accept 400
  note: SKIP [Beer Basted Boar Ribs] at the Kharanos inn. It is a Cooking quest.

step "ACCEPT [Secure the Mountain] from Senir Whitebeard" when game is forever and quest 98322 is not active and quest 98322 is not completed and quest 420 is completed
  label: spf98322_accept
  goto "Dun Morogh" 46.77 53.81 radius=20 optional
  accept 98322

step "ACCEPT [Dawn in the Mountains] from Maxan Anvol or Tannok Frosthammer" when game is forever and quest 99158 is not active and quest 99158 is not completed
  label: spf99158_accept
  goto "Dun Morogh" 47.34 52.19 radius=20 optional
  accept 99158

step "SET HEARTH Make Kharanos your home with Innkeeper Belm (Thunderbrew Distillery) (47.4, 52.5)."
  label: book0116
  goto "Dun Morogh" 47.4 52.5 radius=20 optional
  hearth set="Thunderbrew Distillery"

step "BUY supplies from Innkeeper Belm: Thunder Ale and Rhapsody Malt if needed." when (quest 310 is not completed) or (quest 384 is active and quest 384 is not complete)
  label: book0117
  goto "Dun Morogh" 47.4 52.5 radius=20 optional
  collect 2686 count=1 when quest 310 is not completed
  collect 2894 count=1 when quest 384 is active and quest 384 is not complete

step "ACCEPT [Flintfire's Shipment] from Tognus Flintfire" when game is forever and quest 98321 is not active and quest 98321 is not completed
  label: spf98321_accept
  goto "Dun Morogh" 45.34 51.94 radius=20 optional
  accept 98321

step "ACCEPT [Ammo for Rumbleshot] from Loslor Rudge." when quest 5541 is not completed and quest 5541 is not active
  label: book0122
  goto "Dun Morogh" 50.1 49.4 radius=20 optional
  accept 5541

step "TURN IN [Tools for Steelgrill] to Beldin Steelgrill." when quest 400 is active
  label: book0119
  goto "Dun Morogh" 50.4 49.1 radius=20 optional
  turnin 400

step "ACCEPT [The Grizzled Den] from Pilot Stonegear." when quest 313 is not completed and quest 313 is not active
  label: book0121
  goto "Dun Morogh" 49.6 48.6 radius=20 optional
  accept 313

step "ACCEPT [Stocking Jetsteam] from Pilot Bellowfiz." when quest 317 is not completed and quest 317 is not active
  label: book0120
  goto "Dun Morogh" 49.4 48.4 radius=20 optional
  accept 317

step "Hunt and collect supplies south of Kharanos" when (quest 317 is active) or (quest 384 is active) or (quest 5541 is active)
  label: grouped_book0125
  goto "Dun Morogh" 45.0 54.0 radius=20 optional when quest 317 is active
  complete 317 objective=1 when quest 317 is active
  > KILL bears for 2 Thick Bear Fur
  complete 317 objective=2 when quest 317 is active
  > KILL boars for 4 Chunk of Boar Meat
  goto "Dun Morogh" 46.0 56.0 radius=20 optional when quest 384 is active
  complete 384 objective=1 when quest 384 is active
  > Collect 6 Crag Boar Ribs
  goto "Dun Morogh" 44.1 56.9 radius=20 optional when quest 5541 is active
  complete 5541 when quest 5541 is active
  > LOOT Rumbleshot's Ammo from the crate
  note: Hunt bears and boars while traveling southwest toward the ammo crate.

step "TURN IN [Secure the Mountain] to Mountaineer Gretchen." when game is forever and quest 98322 is active
  label: give98322
  goto "Dun Morogh" 44.10 57.07 radius=20 optional
  turnin 98322

step "ACCEPT [Secure the Mountain] from Mountaineer Gretchen" when game is forever and quest 98319 is not active and quest 98319 is not completed and quest 98322 is completed
  label: spf98319_accept
  goto "Dun Morogh" 44.10 57.07 radius=20 optional
  accept 98319

step "Explore the Grizzled Den and finish nearby quests" when (quest 313 is active and quest 313 is not complete) or (game is forever and quest 98319 is active and quest 98319 is not complete) or (game is forever and quest 98321 is active and quest 98321 is not complete)
  label: grouped_grizzled_den
  goto "Dun Morogh" 42.2 54.13 radius=20 optional
  complete 313 when quest 313 is active
  > KILL Wendigos for 8 Wendigo Manes
  goto "Dun Morogh" 43.03 49.62 radius=20 optional when game is forever and quest 98319 is active
  complete 98319 when game is forever and quest 98319 is active
  > Find Mountaineer Cornelius inside the cave
  goto "Dun Morogh" 42.2 54.13 radius=20 optional when game is forever and quest 98321 is active
  complete 98321 when game is forever and quest 98321 is active
  > LOOT 8 Flintfire's Shipments from crates inside the cave
  note: Collect shipments and kill Wendigos while exploring the cave. Exit by the same entrance.

step "TURN IN [Secure the Mountain] to Mountaineer Gretchen" when game is forever and quest 98319 is active and quest 98319 is complete
  label: spf98319_turnin
  goto "Dun Morogh" 44.10 57.07 radius=20 optional
  turnin 98319

step "ACCEPT [Secure the Mountain] from Mountaineer Gretchen" when game is forever and quest 98323 is not active and quest 98323 is not completed and quest 98319 is completed
  label: spf98323_accept
  goto "Dun Morogh" 44.10 57.07 radius=20 optional
  accept 98323

step "TURN IN [Ammo for Rumbleshot] to Hegnar Rumbleshot." when (quest 5541 is active) and quest 5541 is complete
  label: book0130
  goto "Dun Morogh" 40.7 65.1 radius=20 optional
  turnin 5541

step "TURN IN [The Grizzled Den] to Pilot Stonegear." when (quest 313 is active) and quest 313 is complete
  label: book0145
  goto "Dun Morogh" 49.6 48.6 radius=20 optional
  turnin 313

step "TURN IN [Stocking Jetsteam] to Pilot Bellowfiz." when (quest 317 is active) and quest 317 is complete
  label: book0128
  goto "Dun Morogh" 49.4 48.4 radius=20 optional
  turnin 317

step "ACCEPT [Evershine] from Pilot Bellowfiz." when (quest 318 is not completed and quest 318 is not active) and quest 317 is completed
  label: book0129
  goto "Dun Morogh" 49.4 48.4 radius=20 optional
  accept 318

step "TURN IN [Secure the Mountain] to Senir Whitebeard" when game is forever and quest 98323 is active and quest 98323 is complete
  label: spf98323_turnin
  goto "Dun Morogh" 46.77 53.81 radius=20 optional
  turnin 98323

step "ACCEPT [Frostmane Hold] from Senir Whitebeard" when quest 420 is completed and quest 287 is not completed and quest 287 is not active
  label: spf287_accept
  goto "Dun Morogh" 46.77 53.81 radius=20 optional
  accept 287

step "TURN IN [Flintfire's Shipment] to Tognus Flintfire" when game is forever and quest 98321 is active and quest 98321 is complete
  label: spf98321_turnin
  goto "Dun Morogh" 45.34 51.94 radius=20 optional
  turnin 98321

step "TURN IN [Beer Basted Boar Ribs] to Ragnar Thunderbrew." when (quest 384 is active) and quest 384 is complete
  label: book0147
  goto "Dun Morogh" 46.8 52.4 radius=20 optional
  turnin 384

step "Approach Chill Breeze Valley" when quest 312 is not completed
  label: tundra_path01
  goto "Dun Morogh" 43.52 56.65 radius=20

step "Follow the southern mountain approach" when quest 312 is not completed
  label: tundra_path02
  optional
  goto "Dun Morogh" 37.54 60.37 radius=20

step "Continue around the mountain" when quest 312 is not completed
  label: tundra_path03
  optional
  goto "Dun Morogh" 34.87 58.14 radius=20

step "Follow the mountain trail" when quest 312 is not completed
  label: tundra_path04
  optional
  goto "Dun Morogh" 34.74 56.54 radius=20

step "Continue climbing the mountain" when quest 312 is not completed
  label: tundra_path05
  optional
  goto "Dun Morogh" 36.70 52.13 radius=20

step "Follow the trail toward Tundra MacGrann" when quest 312 is not completed
  label: tundra_path06
  optional
  goto "Dun Morogh" 35.16 51.83 radius=20

step "ACCEPT [Tundra MacGrann's Stolen Stash] from Tundra MacGrann. " when quest 312 is not completed and quest 312 is not active
  label: book0132
  goto "Dun Morogh" 34.57 51.63 radius=20 optional
  note: Easy quest, wait outside until mob leaves, go in, get stash, then leave. No fighting required.
  accept 312

step "LOOT MacGrann's Dried Meats when the elite moves away." when quest 312 is active and quest 312 is not complete
  label: book0133
  optional
  goto "Dun Morogh" 38.5 53.9 radius=20 optional
  complete 312

step "TURN IN [Tundra MacGrann's Stolen Stash] to Tundra MacGrann. [OPTIONAL]" when (quest 312 is active) and quest 312 is complete
  label: book0134
  optional
  goto "Dun Morogh" 34.6 51.7 radius=20 optional
  turnin 312

step "TURN IN [Evershine] to Rejold Barleybrew." when quest 318 is active
  label: book0135
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  turnin 318

step "ACCEPT [A Favor for Evershine] from Rejold Barleybrew." when (quest 319 is not completed and quest 319 is not active) and quest 318 is completed
  label: book0136
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  accept 319

step "ACCEPT [The Perfect Stout] from Rejold Barleybrew." when quest 315 is not completed and quest 315 is not active
  label: book0137
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  accept 315

step "ACCEPT [Bitter Rivals] from Marleth Barleybrew. Carry back to Kharanos." when quest 310 is not completed and quest 310 is not active
  label: book0138
  goto "Dun Morogh" 30.2 45.5 radius=20 optional
  accept 310

step "ACCEPT [Frosthowl] from Gretta Ganter" when game is forever and quest 98326 is not active and quest 98326 is not completed
  label: spf98326_accept
  optional
  goto "Dun Morogh" 31.4 44.6 radius=20 optional
  accept 98326
  note: Optional named target; skip if unsafe.

step "Hunt wildlife and Leper Gnomes around Brewnall" when (quest 319 is active) or (quest 412 is active)
  label: grouped_book0143
  goto "Dun Morogh" 29.0 46.1 radius=20 optional when quest 319 is active
  complete 319 objective=1 when quest 319 is active
  > KILL 8 Snow Leopards
  complete 319 objective=2 when quest 319 is active
  > KILL 8 Elder Crag Boars
  complete 319 objective=3 when quest 319 is active
  > KILL 6 Ice Claw Bears
  goto "Dun Morogh" 26.0 40.4 radius=20 optional when quest 412 is active
  complete 412 objective=1 when quest 412 is active
  > Collect 8 Restabilization Cogs
  complete 412 objective=2 when quest 412 is active
  > Collect 8 Gyromechanic Gears
  goto "Dun Morogh" 33.7 42.7 radius=20 optional when quest 319 is active
  note: Continue killing required wildlife while traveling to and from the Leper Gnomes.

step "Search small Snowdrifts outside Gnomeregan for 7 Archival Data cards." when game is forever and quest 95041 is active and quest 95041 is not complete
  label: do95041
  goto "Dun Morogh" 26.34 40.81 radius=20 optional
  complete 95041
  note: Work the Leper Gnome area. Stay outside the instance.

step "TURN IN [A Favor for Evershine] to Rejold Barleybrew." when (quest 319 is active) and quest 319 is complete
  label: book0155
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  note: Turn in the completed wildlife quest and collect the follow-up before leaving Brewnall Village for Frostmane Hold.  
  turnin 319

step "ACCEPT [Return to Bellowfiz] from Rejold Barleybrew." when (quest 320 is not completed and quest 320 is not active) and quest 319 is completed
  label: book0156
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  accept 320

step "Explore Frostmane Hold and kill 5 Frostmane Headhunters" when quest 287 is active and quest 287 is not complete
  label: spf287_complete
  goto "Dun Morogh" 24.84 50.89 radius=20 optional
  complete 287 objective=1
  > Defeat five Frostmane Headhunters inside the hold.
  goto "Dun Morogh" 21.24 53.99 radius=20 optional
  complete 287 objective=2
  > Follow the cave passage until the exploration objective completes.
  note: Enter the cave and explore its interior while killing headhunters. Return through the same entrance.

step "LOOT 6 Shimmerweed from baskets and Frostmane Seers on Shimmer Ridge (41.6, 35.3); approach via the hill path near (38.0, 42.0) for [The Perfect Stout]." when quest 315 is active
  label: book0144
  goto "Dun Morogh" 41.6 35.3 radius=20 optional
  complete 315

step "TURN IN [Operation Recombobulation] to Razzle Sprysprocket." when (quest 412 is active) and quest 412 is complete
  label: book0146
  goto "Dun Morogh" 45.8 49.4 radius=20 optional
  note: Return to Kharanos via Shimmer Ridge.
  turnin 412

step "TURN IN [Frostmane Hold] to Senir Whitebeard" when quest 287 is active and quest 287 is complete
  label: spf287_turnin
  goto "Dun Morogh" 46.77 53.81 radius=20 optional
  turnin 287

step "ACCEPT [The Reports] from Senir Whitebeard" when quest 287 is completed and quest 291 is not active and quest 291 is not completed
  label: spf291_accept
  goto "Dun Morogh" 46.77 53.81 radius=20 optional
  accept 291
  note: Carry the report until the next scheduled Ironforge visit; no special return trip is required.

step "Buy one Thunder Ale from Innkeeper Belm if you need a replacement." when quest 310 is active and item 2686 < 1 and quest 308 is not completed
  label: spf17_cellar_ale
  goto "Dun Morogh" 47.4 52.5 radius=20 optional
  collect 2686 count=1
  note: Keep the ale for Jarven downstairs.

step "Check the guarded barrel downstairs on the way to Jarven." when quest 310 is active and quest 403 is not completed and quest 403 is not active
  label: book0148
  goto "Dun Morogh" 47.7 52.7 radius=20 optional
  accept 403
  complete-with: book0152
  note: If the barrel only warns you, give Jarven his Thunder Ale and use the barrel when he steps away.

step "TURN IN [Guarded Thunderbrew Barrel] at Guarded Thunder Ale Barrel." when quest 403 is active
  label: book0149
  goto "Dun Morogh" 47.7 52.7 radius=20 optional
  turnin 403

step "ACCEPT [Distracting Jarven] from Jarven Thunderbrew." when quest 310 is active and quest 308 is not completed and quest 308 is not active and (item 2686 >= 1)
  label: book0150
  goto "Dun Morogh" 47.6 52.7 radius=20 optional
  accept 308

step "TURN IN [Distracting Jarven] to Jarven Thunderbrew. Hand Jarven the Thunder Ale you bought." when quest 308 is active
  label: book0151
  goto "Dun Morogh" 47.6 52.7 radius=20 optional
  turnin 308

step "TURN IN [Bitter Rivals] at Unguarded Thunder Ale Barrel. Immediately use the barrel while Jarven is away." when quest 310 is active
  label: book0152
  goto "Dun Morogh" 47.7 52.7 radius=20 optional
  turnin 310

step "ACCEPT [Return to Marleth] from Unguarded Thunder Ale Barrel." when (quest 311 is not completed and quest 311 is not active) and quest 310 is completed
  label: book0153
  goto "Dun Morogh" 47.7 52.7 radius=20 optional
  accept 311

step "Travel west from Kharanos to the Grizzled Den entrance" when game is forever and quest 98326 is active and quest 98326 is not complete
  label: spf98326_path04
  optional
  goto "Dun Morogh" 42.43 54.19 radius=20
  note: Enter the Wendigo cave. Keep to the tunnel toward the frozen pond. Retrace it to the same entrance.

step "KILL Frosthowl and loot the Sack of Fish" when game is forever and quest 98326 is active and quest 98326 is not complete
  label: spf98326_complete
  optional
  goto "Dun Morogh" 39.8 48.7 radius=20 optional
  complete 98326
  note: Navigate to the frozen pond at the western end of the cave. Frosthowl is underground. Skip if unsafe.

step "Exit the Grizzled Den" when game is forever and quest 98326 is active and quest 98326 is complete
  label: spf98326_exit
  goto "Dun Morogh" 42.43 54.19 radius=20
  note: Retrace your route through the cave to the entrance.

step "TURN IN [Frosthowl] to Gretta Ganter at Brewnall Village." when game is forever and quest 98326 is active and quest 98326 is complete
  label: give98326
  goto "Dun Morogh" 31.4 44.6 radius=20 optional
  turnin 98326

step "TURN IN [The Perfect Stout] to Rejold Barleybrew." when (quest 315 is active) and quest 315 is complete
  label: book0154
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  turnin 315

step "ACCEPT [Shimmer Stout] from Rejold Barleybrew. Carry the Barrel of Shimmer Stout east." when (quest 413 is not completed and quest 413 is not active) and quest 315 is completed
  label: book0158
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  accept 413

step "TURN IN [Return to Marleth] to Marleth Barleybrew." when quest 311 is active
  label: book0157
  goto "Dun Morogh" 30.2 45.5 radius=20 optional
  turnin 311

step "HEARTH Hearth to Kharanos if ready; otherwise follow the road east to Steelgrill's Depot."
  label: book0159
  optional
  hearth
  use 6948
  note: Confirm your Hearthstone is bound to Thunderbrew Distillery (Kharanos); if not, return by road.

step "TURN IN [Return to Bellowfiz] to Pilot Bellowfiz." when quest 320 is active
  label: book0160
  goto "Dun Morogh" 49.4 48.4 radius=20 optional
  turnin 320

step "ACCEPT [A Visitor to Dun Morogh] from Beldin Steelgrill" when game is forever and quest 96408 is not completed and quest 96408 is not active
  label: spf96408_accept
  goto "Dun Morogh" 50.44 49.09 radius=20 optional
  accept 96408

step "TURN IN [Dawn in the Mountains] to Father Gavin" when game is forever and quest 99158 is active and quest 99158 is complete
  label: spf99158_turnin
  goto "Dun Morogh" 57.73 44.88 radius=20 optional
  turnin 99158

step "ACCEPT [Finding Warmth] from Father Gavin" when game is forever and quest 99159 is not active and quest 99159 is not completed
  label: spf99159_accept
  goto "Dun Morogh" 57.73 44.88 radius=20 optional
  accept 99159

step "Collect 14 Mostly Dry Firewood from fallen logs" when game is forever and quest 99159 is active and quest 99159 is not complete
  label: spf99159_complete
  goto "Dun Morogh" 55.19 47.26 radius=20 optional
  complete 99159
  note: Search nearby hills for fallen logs.

step "TURN IN [Finding Warmth] to Father Gavin" when game is forever and quest 99159 is active and quest 99159 is complete
  label: spf99159_turnin
  goto "Dun Morogh" 57.73 44.88 radius=20 optional
  turnin 99159

step "ACCEPT [Rime's Wrath] from Father Gavin" when game is forever and quest 99160 is not active and quest 99160 is not completed and quest 99159 is completed
  label: spf99160_accept
  goto "Dun Morogh" 57.73 44.88 radius=20 optional
  accept 99160

step "ACCEPT [Treacherous Cold] from Father Gavin" when game is forever and quest 99162 is not active and quest 99162 is not completed and quest 99159 is completed
  label: spf99162_accept
  goto "Dun Morogh" 57.73 44.88 radius=20 optional
  accept 99162

step "Collect missing rifles and defeat ice elementals" when game is forever and ((quest 99160 is active) or (quest 99162 is active))
  label: grouped_misty_pine
  goto "Dun Morogh" 52.11 44.04 radius=20 optional when quest 99162 is active
  complete 99162 objective=3 when quest 99162 is active
  > LOOT Coalbeard's Rifle (52.11, 44.04) beneath the fallen tree across the frozen river
  goto "Dun Morogh" 55.47 44.41 radius=20 optional when quest 99160 is active
  complete 99160 when quest 99160 is active
  > KILL 10 Minor Ice Elementals
  goto "Dun Morogh" 59.91 50.10 radius=20 optional when quest 99162 is active
  complete 99162 objective=2 when quest 99162 is active
  > LOOT Sunhammer's Rifle (59.91, 50.10) beside the cart on the path to Vagash's cave
  goto "Dun Morogh" 53.16 58.76 radius=20 optional when quest 99162 is active
  complete 99162 objective=1 when quest 99162 is active
  > LOOT Stoneanvil's Rifle (53.16, 58.76) beside the cart in the open valley
  note: Rifles are clickable ground objects, not mob drops. Click an objective to select its GPS location.

step "TURN IN [Rime's Wrath] to Father Gavin" when game is forever and quest 99160 is active and quest 99160 is complete
  label: spf99160_turnin
  goto "Dun Morogh" 57.73 44.88 radius=20 optional
  turnin 99160

step "TURN IN [Treacherous Cold] to Father Gavin" when game is forever and quest 99162 is active and quest 99162 is complete
  label: spf99162_turnin
  goto "Dun Morogh" 57.73 44.88 radius=20 optional
  turnin 99162

step "ACCEPT [Rime's Wrath] from Father Gavin" when game is forever and quest 99161 is not active and quest 99161 is not completed and quest 99160 is completed
  label: spf99161_accept
  optional
  goto "Dun Morogh" 57.73 44.88 radius=20 optional
  accept 99161

step "KILL Avala and loot Avala's Core" when game is forever and quest 99161 is active and quest 99161 is not complete
  label: spf99161_complete
  optional
  goto "Dun Morogh" 58.33 42.05 radius=20 optional
  complete 99161
  note: Skip if this named elemental is unsafe.

step "TURN IN [Rime's Wrath] to Father Gavin" when game is forever and quest 99161 is active and quest 99161 is complete
  label: spf99161_turnin
  optional
  goto "Dun Morogh" 57.73 44.88 radius=20 optional
  turnin 99161

step "ACCEPT [Never Saddle on Quality] from Rudra Amberstill" when game is forever and quest 95212 is not active and quest 95212 is not completed
  label: spf95212_accept
  goto "Dun Morogh" 63.08 49.85 radius=20 optional
  accept 95212
  note: SKIP [Protecting the Herd]. Vagash is elite.

step "Follow the path toward Earthseer Farsen" when game is forever and quest 96408 is active
  label: spf96408_path01
  optional
  goto "Dun Morogh" 63.45 59.50 radius=20

step "Follow the trail uphill to Earthseer Farsen" when game is forever and quest 96408 is active
  label: spf96408_path04
  optional
  goto "Dun Morogh" 64.83 58.24 radius=20

step "TURN IN [A Visitor to Dun Morogh] to Earthseer Farsen" when game is forever and quest 96408 is active and quest 96408 is complete
  label: spf96408_turnin
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  turnin 96408

step "ACCEPT [The Public Servant] from Senator Mehr Stonehallow." when quest 433 is not completed and quest 433 is not active
  label: book0162
  goto "Dun Morogh" 68.7 56.0 radius=20 optional
  note: Gol'Bolar Quarry; accept both quests before fighting.
  accept 433

step "ACCEPT [Those Blasted Troggs!] from Foreman Stonebrow." when quest 432 is not completed and quest 432 is not active
  label: book0161
  goto "Dun Morogh" 69.1 56.3 radius=20 optional
  accept 432
  note: SKIP [The Quarry's Smith] without 12 Copper Bars. No mining detour.

step "ACCEPT [The Quarry's Smith] from Frast Dokner." when game is forever and level >= 7 and quest 95217 is not active and quest 95217 is not completed and item 2840 >= 12
  label: get95217
  goto "Dun Morogh" 68.9 55.9 radius=20 optional
  accept 95217
  note: Keep twelve Copper Bars. Hunt Scarred Crag Boars near the quarry.

step "KILL Rockjaw Ambushers until the Empty Powder Keg drops." when game is forever and quest 95213 is not active and quest 95213 is not completed and item 268548 < 1
  label: spf95213_drop
  goto "Dun Morogh" 69.6 59.0 radius=20 optional
  collect 268548 count=1
  note: Keep grinding until the keg drops. Then use it and turn it in immediately.

step "USE the Empty Powder Keg to accept [Stolen Blasting Powder]." when game is forever and quest 95213 is not active and quest 95213 is not completed and item 268548 >= 1
  label: spf95213_accept
  use 268548
  accept 95213

step "TURN IN [Stolen Blasting Powder] to Quarrymaster Thesten" when game is forever and quest 95213 is active and quest 95213 is complete
  label: spf95213_turnin
  goto "Dun Morogh" 69.14 54.89 radius=20 optional
  turnin 95213

step "ACCEPT [Stolen Blasting Powder] from Quarrymaster Thesten" when game is forever and quest 95214 is not active and quest 95214 is not completed and quest 95213 is completed
  label: spf95214_accept
  goto "Dun Morogh" 69.14 54.89 radius=20 optional
  accept 95214

step "Gol'Bolar Quarry hunting" when (quest 432 is active) or (quest 433 is active) or (game is forever and quest 95214 is active)
  label: grouped_book0163
  goto "Dun Morogh" 70.6 55.0 radius=20 optional when quest 432 is active
  complete 432 when quest 432 is active
  > KILL 6 Rockjaw Skullthumper
  goto "Dun Morogh" 72.3 53.7 radius=20 optional when quest 433 is active
  complete 433 when quest 433 is active
  > KILL 10 Rockjaw Bonesnapper
  goto "Dun Morogh" 70.58 56.69 radius=20 optional when game is forever and quest 95214 is active
  complete 95214 when game is forever and quest 95214 is active
  > Collect 16 Stolen Blasting Powder from troggs

step "TURN IN [Stolen Blasting Powder] to Quarrymaster Thesten" when game is forever and quest 95214 is active and quest 95214 is complete
  label: spf95214_turnin
  goto "Dun Morogh" 69.14 54.89 radius=20 optional
  turnin 95214

step "TURN IN [Those Blasted Troggs!] to Foreman Stonebrow." when (quest 432 is active) and quest 432 is complete
  label: book0165
  goto "Dun Morogh" 69.1 56.3 radius=20 optional
  turnin 432

step "TURN IN [The Public Servant] to Senator Mehr Stonehallow." when (quest 433 is active) and quest 433 is complete
  label: book0166
  goto "Dun Morogh" 68.7 56.0 radius=20 optional
  turnin 433

step "Have twelve Copper Bars ready for Frast." when (quest 95217 is active and quest 95217 is not complete) and item 2840 < 12
  label: a03_quarry_copper
  collect 2840 count=12 for=95217
  note: Buy or trade for the bars if you do not smelt copper.

step "Loot 4 Toughened Boar Hides from Scarred Crag Boars." when game is forever and quest 95217 is active and quest 95217 is not complete
  label: do95217
  goto "Dun Morogh" 71.2 54.3 radius=20 optional
  complete 95217 objective=2
  > Loot four Toughened Boar Hides.

step "TURN IN [The Quarry's Smith] to Frast Dokner." when game is forever and quest 95217 is active and quest 95217 is complete
  label: give95217
  goto "Dun Morogh" 68.9 55.9 radius=20 optional
  turnin 95217

step "From the quarry take the west road before climbing to Farsen." when game is forever and quest 96408 is completed and quest 96392 is not completed
  label: quarryRoad03
  goto "Dun Morogh" 67.19 53.22 radius=20

step "Return to the mountain path toward Earthseer Farsen" when game is forever and quest 96408 is completed and quest 96392 is not completed
  label: spf96392_path01
  goto "Dun Morogh" 63.45 59.50 radius=20

step "Follow the upper bend of the path." when game is forever and quest 96408 is completed and quest 96392 is not completed
  label: quarryClimb03
  goto "Dun Morogh" 64.83 59.74 radius=20

step "Follow the trail uphill to Earthseer Farsen" when game is forever and quest 96408 is completed and quest 96392 is not completed
  label: spf96392_path02
  goto "Dun Morogh" 64.83 58.24 radius=20

step "ACCEPT [Farsen's Watch] from Earthseer Farsen" when game is forever and quest 96392 is not completed and quest 96392 is not active and quest 96408 is completed
  label: spf96392_accept
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  accept 96392

step "Ask Farsen to share his farsight" when game is forever and quest 96392 is active and quest 96392 is not complete
  label: spf96392_complete
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  complete 96392
  note: Talk to the earthseer on the mountain and choose the farsight dialogue.

step "TURN IN [Farsen's Watch] to Earthseer Farsen" when game is forever and quest 96392 is active and quest 96392 is complete
  label: spf96392_turnin
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  turnin 96392

step "ACCEPT [Nip 'Em in the Bud] from Earthseer Farsen" when game is forever and quest 96390 is not completed and quest 96390 is not active and quest 96392 is completed
  label: spf96390_accept
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  accept 96390

step "Hunt Dark Iron Spies and Elder Snow Leopards" when game is forever and ((quest 96390 is active) or (quest 95212 is active))
  label: spf96390_complete
  goto "Dun Morogh" 77.46 60.87 radius=20 optional when quest 96390 is active
  complete 96390 when quest 96390 is active
  > KILL 10 Dark Iron Spies
  collect 274268 count=1 when quest 96390 is active and quest 96391 is not active and quest 96391 is not completed
  > Collect Dark Iron Map from the spies
  goto "Dun Morogh" 75.24 56.91 radius=20 optional when quest 95212 is active
  complete 95212 when quest 95212 is active
  > KILL Elder Snow Leopards for 6 Pristine Leopard Pelts
  note: Continue killing Dark Iron Spies until the quest-starting map drops.

step "USE Dark Iron Map to accept [Underground Map]" when game is forever and quest 96391 is not active and quest 96391 is not completed and item 274268 >= 1
  label: spf96391_accept
  use 274268
  accept 96391

step "Return to Earthseer Farsen" when game is forever and quest 96390 is active and quest 96390 is complete
  label: spf96390_return_route
  goto "Dun Morogh" 76.99 58.16 radius=20
  > Follow the road (76.99, 58.16)
  goto "Dun Morogh" 67.19 53.22 radius=20
  > Continue along the road (67.19, 53.22)
  goto "Dun Morogh" 64.02 59.02 radius=20
  > Follow the mountain approach (64.02, 59.02)
  goto "Dun Morogh" 64.83 59.74 radius=20
  > Continue along the path (64.83, 59.74)
  goto "Dun Morogh" 64.83 58.24 radius=20
  > Follow the trail uphill (64.83, 58.24)

step "TURN IN [Nip 'Em in the Bud] to Earthseer Farsen" when game is forever and quest 96390 is active and quest 96390 is complete
  label: spf96390_turnin
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  turnin 96390

step "TURN IN [Underground Map] to Earthseer Farsen" when game is forever and quest 96391 is active and quest 96391 is complete
  label: spf96391_turnin
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  turnin 96391

step "TURN IN [Never Saddle on Quality] to Rudra Amberstill" when game is forever and quest 95212 is active and quest 95212 is complete
  label: spf95212_turnin
  goto "Dun Morogh" 63.08 49.85 radius=20 optional
  turnin 95212

step "ACCEPT [The Lost Pilot] from Pilot Hammerfoot." when quest 419 is not completed and quest 419 is not active
  label: book0167
  goto "Dun Morogh" 83.9 39.2 radius=20 optional
  accept 419

step "TURN IN [The Lost Pilot] at A Dwarven Corpse." when quest 419 is active
  label: book0168
  goto "Dun Morogh" 79.7 36.2 radius=20 optional
  turnin 419

step "ACCEPT [A Pilot's Revenge] from A Dwarven Corpse." when (quest 417 is not completed and quest 417 is not active) and quest 419 is completed
  label: book0169
  goto "Dun Morogh" 79.7 36.2 radius=20 optional
  accept 417

step "KILL Mangeclaw around (78.3, 37.8) until you have 1 Mangy Claw for [A Pilot's Revenge]." when quest 417 is active and quest 417 is not complete
  label: book0170
  goto "Dun Morogh" 78.3 37.8 radius=20 optional
  complete 417 objective="Mangy Claw"

step "TURN IN [A Pilot's Revenge] to Pilot Hammerfoot." when (quest 417 is active) and quest 417 is complete
  label: book0171
  goto "Dun Morogh" 83.9 39.2 radius=20 optional
  turnin 417

step "Travel from North Gate to South Gate Outpost"
  label: south_gate_route
  goto "Dun Morogh" 80.96 42.95 radius=20
  > Leave North Gate Pass (80.96, 42.95)
  goto "Dun Morogh" 79.06 51.55 radius=20
  > Follow the road south (79.06, 51.55)
  goto "Dun Morogh" 82.30 53.40 radius=20
  > Follow the road uphill (82.30, 53.40)

step "TURN IN [Shimmer Stout] to Mountaineer Barleybrew." when quest 413 is active
  label: book0172
  goto "Dun Morogh" 86.3 48.8 radius=20 optional
  turnin 413

step "ACCEPT [Stout to Kadrell] from Mountaineer Barleybrew." when (quest 414 is not completed and quest 414 is not active) and quest 413 is completed
  label: book0173
  goto "Dun Morogh" 86.3 48.8 radius=20 optional
  accept 414
  note: Enter Loch Modan through the South Gate tunnel.
]])
