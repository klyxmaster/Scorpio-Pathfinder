ScorpioPathfinder.LoadBundled([[
format 2
names
  item 16333 "Samuel's Remains"
  item 286176 "Executor's Motivator"
  quest 96656 "The Adventurer"
  quest 96607 "The Great Outdoors"
  quest 99144 "Seeking Refuge"
  quest 96895 "The Argent Emissary"
  quest 96897 "The Cult of the Damned"
  quest 96898 "Remnants of War"
  quest 96899 "Bandarion Keep"
  quest 96896 "A Righteous Cause"
  quest 98545 "Leonid's Letter"
  quest 99152 "As Above, So Below"
  quest 99153 "The One That Got Away"
  quest 95314 "That Shadowvale Green Elixir"
  quest 97891 "Prompt Potion Runner"
  item 275851 "Necrotic Crystal Fragment"
  item 286269 "Glowing Crystal Fragment"
  item 286259 "Faintly Glowing Bone"
  item 268801 "Bottle of Whispering Elixir"
  quest 97558 "Hides for the Forsaken"
  quest 99142 "Tomb Weed"
  quest 99134 "Discipline"
  quest 98389 "A Light in the Darkness"
  zone 1420 "Tirisfal Glades"
  zone 1458 "Undercity"
  zone 1413 "The Barrens"
  zone 1411 "Durotar"
  zone 1454 "Orgrimmar"
  quest 8 "A Rogue's Deal"
  quest 354 "Deaths in the Family"
  quest 355 "Speak with Sevren"
  quest 356 "Rear Guard Patrol"
  quest 357 "The Lich's Identity"
  quest 358 "Graverobbers"
  quest 359 "Forsaken Duties"
  quest 360 "Return to the Magistrate"
  quest 361 "A Letter Undelivered"
  quest 362 "The Haunted Mills"
  quest 363 "Rude Awakening"
  quest 364 "The Mindless Ones"
  quest 365 "Fields of Grief"
  quest 366 "Return the Book"
  quest 367 "A New Plague"
  quest 368 "A New Plague"
  quest 369 "A New Plague"
  quest 370 "At War With The Scarlet Crusade"
  quest 371 "At War With The Scarlet Crusade"
  quest 372 "At War With The Scarlet Crusade"
  quest 374 "Proof of Demise"
  quest 375 "The Chill of Death"
  quest 376 "The Damned"
  quest 380 "Night Web's Hollow"
  quest 381 "The Scarlet Crusade"
  quest 382 "The Red Messenger"
  quest 383 "Vital Intelligence"
  quest 398 "Wanted: Maggot Eye"
  quest 404 "A Putrid Task"
  quest 405 "The Prodigal Lich"
  quest 407 "Fields of Grief"
  quest 408 "The Family Crypt"
  quest 409 "Proving Allegiance"
  quest 411 "The Prodigal Lich Returns"
  quest 426 "The Mills Overrun"
  quest 427 "At War With The Scarlet Crusade"
  quest 445 "Delivery to Silverpine Forest"
  quest 492 "A New Plague"
  quest 590 "A Rogue's Deal"
  quest 3901 "Rattling the Rattlecages"
  quest 3902 "Scavenging Deathknell"
  quest 5481 "Gordo's Task"
  quest 5482 "Doom Weed"
  quest 6395 "Marla's Last Wish"
  quest 86784 "Sticks and Bones"
  quest 99141 "Patience"
  item 2837 "A Letter to Yvette"
  item 3080 "Candle of Beckoning"
  item 268812 "Whispering Horror Residue"
  quest 95328 "Whispering Horror Residue"

guide h-00-undead
title: Chapter 00: Undead: Tirisfal Glades (1-12)
group: Scorpio Starting
games: classic, forever
faction: horde
races: undead
levels: 1-12
version: 9
next: h-03-barrens

step "ACCEPT [Rude Awakening] from Undertaker Mordo" when quest 363 is not completed and quest 363 is not active
  label: undead001
  note: 01 | Deathknell: graveyard and village, target 1-3
  goto "Tirisfal Glades" 30.2 71.7 radius=20 optional
  accept 363

step "TURN IN [Rude Awakening] to Shadow Priest Sarvis" when quest 363 is active
  label: undead002
  goto "Tirisfal Glades" 30.8 66.2 radius=20 optional
  turnin 363

step "ACCEPT [The Mindless Ones] from Shadow Priest Sarvis" when quest 364 is not completed and quest 364 is not active
  label: undead003
  goto "Tirisfal Glades" 30.8 66.2 radius=20 optional
  accept 364

step "Deathknell zombies" when (quest 364 is active and quest 364 is not complete)
  label: grouped_undead004
  goto "Tirisfal Glades" 32.4 63.7 radius=45 optional when quest 364 is active and quest 364 is not complete
  complete 364 objective=1 when quest 364 is active
  > Kill 8 Mindless Zombies
  goto "Tirisfal Glades" 32.8 62.8 radius=45 optional when quest 364 is active and quest 364 is not complete
  complete 364 objective=2 when quest 364 is active
  > Kill 8 Wretched Zombies

step "TURN IN [The Mindless Ones] to Shadow Priest Sarvis" when (quest 364 is active) and quest 364 is complete
  label: undead006
  goto "Tirisfal Glades" 30.8 66.2 radius=20 optional
  turnin 364
  note: Accept A Difficult Path only as a Paladin; completion belongs in the separate class guide.

step "ACCEPT [Rattling the Rattlecages] from Shadow Priest Sarvis" when quest 364 is completed and quest 3901 is not completed and quest 3901 is not active
  label: undead007
  goto "Tirisfal Glades" 30.8 66.2 radius=20 optional
  accept 3901
  note: SKIP class introductions [Simple Scroll], [Encrypted Scroll], [Hallowed Scroll], [Glyphic Scroll], [Tainted Scroll], [A Difficult Path]. Use the separate class guide.

step "LEVEL CHECK: reach level 2 before continuing. Kill remaining low-level zombies near the village if needed." when level < 2
  label: undead008
  goto "Tirisfal Glades" 32.4 63.7 radius=20 optional
  grind 2

step "ACCEPT [The Damned] from Novice Elreth" when quest 376 is not completed and quest 376 is not active
  label: undead009
  goto "Tirisfal Glades" 30.9 66.1 radius=20 optional
  accept 376
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "Deathknell skeletons and wildlife" when (quest 3901 is active and quest 3901 is not complete) or (quest 376 is active and quest 376 is not complete)
  label: grouped_undead011
  goto "Tirisfal Glades" 33.1 61.6 radius=45 optional when quest 3901 is active and quest 3901 is not complete
  complete 3901 when quest 3901 is active
  > Kill 12 Rattlecage Skeletons
  goto "Tirisfal Glades" 30.9 62.5 radius=45 optional when quest 376 is active and quest 376 is not complete
  complete 376 objective=1 when quest 376 is active
  > Collect 6 Scavenger Paws
  goto "Tirisfal Glades" 35.4 61.4 radius=45 optional when quest 376 is active and quest 376 is not complete
  complete 376 objective=2 when quest 376 is active
  > Collect 6 Duskbat Wings
  note: Hunt skeletons, scavengers and bats together.

step "TURN IN [Rattling the Rattlecages] to Shadow Priest Sarvis" when (quest 3901 is active) and quest 3901 is complete
  label: undead014
  goto "Tirisfal Glades" 30.8 66.2 radius=20 optional
  turnin 3901

step "TURN IN [The Damned] to Novice Elreth" when (quest 376 is active) and quest 376 is complete
  label: undead015
  goto "Tirisfal Glades" 30.9 66.1 radius=20 optional
  turnin 376

step "LEVEL CHECK: reach level 3 before continuing. Finish nearby skeletons if necessary." when level < 3
  label: undead018
  goto "Tirisfal Glades" 33.1 61.6 radius=20 optional
  grind 3

step "ACCEPT [Marla's Last Wish] from Novice Elreth" when quest 376 is completed and quest 6395 is not completed and quest 6395 is not active
  label: undead019
  goto "Tirisfal Glades" 30.9 66.1 radius=20 optional
  accept 6395

step "ACCEPT [Scavenging Deathknell] from Deathguard Saltain" when quest 376 is completed and quest 3902 is not completed and quest 3902 is not active
  label: undead016
  goto "Tirisfal Glades" 31.6 65.6 radius=20 optional
  accept 3902

step "ACCEPT [Night Web's Hollow] from Executor Arren" when quest 376 is completed and quest 380 is not completed and quest 380 is not active
  label: undead017
  goto "Tirisfal Glades" 32.2 66.0 radius=20 optional
  accept 380

step "LOOT 6 Equipment Boxes from ruined buildings; collect Scavenged Goods for [Scavenging Deathknell]" when quest 3902 is active
  label: undead020
  goto "Tirisfal Glades" 32.8 64.0 radius=20 optional
  complete 3902

step "KILL Samuel Fipps and loot his remains at the ruined camp for [Marla's Last Wish]" when quest 6395 is active and quest 6395 is not complete and item 16333 < 1
  label: undead021
  goto "Tirisfal Glades" 36.6 61.6 radius=20 optional
  collect 16333 count=1

step "USE Samuel Fipps remains at Marla's Grave in the cemetery for [Marla's Last Wish]" when quest 6395 is active
  label: undead022
  goto "Tirisfal Glades" 31.2 65.1 radius=20 optional
  use 16333
  complete 6395

step "TURN IN [Marla's Last Wish] to Novice Elreth" when (quest 6395 is active) and quest 6395 is complete
  label: undead023
  goto "Tirisfal Glades" 30.9 66.1 radius=20 optional
  turnin 6395

step "TURN IN [Scavenging Deathknell] to Deathguard Saltain" when (quest 3902 is active) and quest 3902 is complete
  label: undead024
  goto "Tirisfal Glades" 31.6 65.6 radius=20 optional
  turnin 3902

step "ACCEPT [A Light in the Darkness] from Aramis Hammerhand" when game is forever and quest 376 is completed and quest 98389 is not completed and quest 98389 is not active
  label: forever98389accept
  goto "Tirisfal Glades" 32.1 66.0 radius=20 optional
  accept 98389
  note: If offered, rescue the victims during the spider circuit.

step "Night Web Hollow spiders" when (quest 380 is active and quest 380 is not complete)
  label: grouped_undead025
  goto "Tirisfal Glades" 28.3 57.4 radius=45 optional when quest 380 is active and quest 380 is not complete
  complete 380 objective=1 when quest 380 is active
  > Kill 10 Young Night Web Spiders
  goto "Tirisfal Glades" 24.8 59.7 radius=45 optional when quest 380 is active and quest 380 is not complete
  complete 380 objective=2 when quest 380 is active
  > Kill 8 Night Web Spiders
  note: Clear the approach before entering the hollow. Free webbed victims if you accepted A Light in the Darkness.

step "Free 6 webbed Forsaken" when game is forever and quest 98389 is active and quest 98389 is not complete
  label: forever98389complete
  goto "Tirisfal Glades" 25.6 59.3 radius=20 optional
  complete 98389

step "TURN IN [Night Web's Hollow] to Executor Arren" when (quest 380 is active) and quest 380 is complete
  label: undead027
  goto "Tirisfal Glades" 32.2 66.0 radius=20 optional
  turnin 380

step "ACCEPT [The Scarlet Crusade] from Executor Arren" when quest 380 is completed and quest 381 is not completed and quest 381 is not active
  label: undead028
  goto "Tirisfal Glades" 32.2 66.0 radius=20 optional
  accept 381

step "TURN IN [A Light in the Darkness] to Aramis Hammerhand" when game is forever and quest 98389 is active and quest 98389 is complete
  label: forever98389turn
  goto "Tirisfal Glades" 32.1 66.0 radius=20 optional
  turnin 98389
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "KILL Scarlet Converts and Initiates until you loot 12 Scarlet Armbands (80% database drop) for [The Scarlet Crusade]" when quest 381 is active
  label: undead030
  goto "Tirisfal Glades" 37.3 67.9 radius=20 optional
  complete 381

step "TURN IN [The Scarlet Crusade] to Executor Arren" when (quest 381 is active) and quest 381 is complete
  label: undead031
  goto "Tirisfal Glades" 32.2 66.0 radius=20 optional
  turnin 381

step "ACCEPT [The Red Messenger] from Executor Arren" when quest 381 is completed and quest 382 is not completed and quest 382 is not active
  label: undead032
  goto "Tirisfal Glades" 32.2 66.0 radius=20 optional
  accept 382

step "KILL Meven Korgal and loot Scarlet Crusade Documents; clear nearby guards individually for [The Red Messenger]" when quest 382 is active
  label: undead033
  goto "Tirisfal Glades" 36.5 68.8 radius=20 optional
  complete 382

step "TURN IN [The Red Messenger] to Executor Arren" when (quest 382 is active) and quest 382 is complete
  label: undead034
  goto "Tirisfal Glades" 32.2 66.0 radius=20 optional
  turnin 382

step "ACCEPT [The Adventurer] from Executor Arren." when game is forever and quest 96656 is not completed and quest 96656 is not active
  label: spf96656_accept
  goto "Tirisfal Glades" 32.15 66.01 radius=20 optional
  accept 96656
  > Deliver this to Eleanor Shackleton at the campfire just south of Brill.

step "ACCEPT [Vital Intelligence] from Executor Arren" when quest 382 is completed and quest 383 is not completed and quest 383 is not active
  label: undead035
  goto "Tirisfal Glades" 32.2 66.0 radius=20 optional
  accept 383

step "LEVEL CHECK: reach level 5 before continuing. Clear suitable Scarlet Converts and Initiates if short of level 5." when level < 5
  label: undead036
  goto "Tirisfal Glades" 37.3 67.9 radius=20 optional
  grind 5

step "FOLLOW the road out of Deathknell toward Brill; stop at Calvin Montague."
  label: undead037
  goto "Tirisfal Glades" 38.2 56.8 radius=20

step "ACCEPT [A Rogue's Deal] from Calvin Montague" when quest 8 is not completed and quest 8 is not active
  label: undead038
  goto "Tirisfal Glades" 38.2 56.8 radius=20 optional
  accept 8

step "ACCEPT [Fields of Grief] from Deathguard Simmer" when quest 365 is not completed and quest 365 is not active
  label: undead039
  goto "Tirisfal Glades" 40.9 54.2 radius=20 optional
  accept 365

step "ACCEPT [Gordo's Task] from Gordo" when quest 5481 is not completed and quest 5481 is not active
  label: undead040
  goto "Tirisfal Glades" 43.1 54.7 radius=20 optional
  accept 5481

step "LOOT 10 Tirisfal Pumpkins at Solliden Farmstead for [Fields of Grief]" when quest 365 is active
  label: undead041
  goto "Tirisfal Glades" 35.5 50.4 radius=20 optional
  complete 365

step "LOOT 3 Gloom Weed plants beside the road toward Brill for [Gordo's Task]" when quest 5481 is active
  label: undead042
  goto "Tirisfal Glades" 47.8 55.0 radius=20 optional
  complete 5481

step "TURN IN [Vital Intelligence] to Executor Zygand" when quest 383 is active
  label: undead043
  note: 03 | Brill: first pickup circuit, target 5-7
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  turnin 383

step "ACCEPT [At War With The Scarlet Crusade] from Executor Zygand" when quest 383 is completed and quest 427 is not completed and quest 427 is not active
  label: undead044
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  accept 427

step "ACCEPT [Patience] from Executor Zygand" when quest 383 is completed and game is forever and level >= 4 and quest 99141 is not completed and quest 99141 is not active
  label: forever99141accept
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  accept 99141

step "ACCEPT [Discipline] from Executor Zygand" when game is forever and quest 383 is completed and quest 99134 is not completed and quest 99134 is not active
  label: forever99134accept
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  accept 99134

step "TURN IN [Fields of Grief] to Apothecary Johaan" when (quest 365 is active) and quest 365 is complete
  label: undead045
  goto "Tirisfal Glades" 59.4 52.4 radius=20 optional
  turnin 365

step "ACCEPT [Fields of Grief] from Apothecary Johaan" when quest 365 is completed and quest 407 is not completed and quest 407 is not active
  label: undead046
  goto "Tirisfal Glades" 59.4 52.4 radius=20 optional
  accept 407

step "ACCEPT [A Putrid Task] from Deathguard Dillinger" when quest 404 is not completed and quest 404 is not active
  label: undead047
  goto "Tirisfal Glades" 58.2 51.4 radius=20 optional
  accept 404

step "TALK to Deathguard Dillinger and ask for Dillinger's Report" when game is forever and quest 99141 is active
  label: forever99141target1
  goto "Tirisfal Glades" 58.2 51.4 radius=20 optional
  complete 99141 objective="Dillinger"

step "ACCEPT [Sticks and Bones] from Deathguard Bartholomew" when game is forever and level >= 4 and quest 86784 is not completed and quest 86784 is not active
  label: forever86784accept
  goto "Tirisfal Glades" 58.5 51.4 radius=20 optional
  accept 86784

step "TURN IN [Gordo's Task] to Junior Apothecary Holland" when (quest 5481 is active) and quest 5481 is complete
  label: undead048
  goto "Tirisfal Glades" 57.4 48.8 radius=20 optional
  turnin 5481

step "ACCEPT [Doom Weed] from Junior Apothecary Holland" when quest 5481 is completed and quest 5482 is not completed and quest 5482 is not active
  label: undead049
  goto "Tirisfal Glades" 57.4 48.8 radius=20 optional
  accept 5482

step "ACCEPT [Graverobbers] from Magistrate Sevren" when quest 358 is not completed and quest 358 is not active
  label: undead050
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  accept 358

step "TURN IN [A Rogue's Deal] to Innkeeper Renee" when quest 8 is active
  label: undead051
  goto "Tirisfal Glades" 61.7 52.0 radius=20 optional
  turnin 8

step "SET HEARTH at the inn with Innkeeper Renee."
  label: undead052
  goto "Tirisfal Glades" 61.7 52.0 radius=20 optional
  hearth set="Brill"

step "TURN IN [Fields of Grief] to Captured Scarlet Zealot" when quest 407 is active
  label: undead053
  goto "Tirisfal Glades" 62.0 51.3 radius=20 optional
  turnin 407
  note: SKIP A New Plague and Wanted: Maggot Eye if still below level 6; pick them up after the western circuit rewards.

step "ACCEPT [A New Plague] from Apothecary Johaan" when level >= 6 and quest 367 is not completed and quest 367 is not active
  label: undead055
  goto "Tirisfal Glades" 59.4 52.4 radius=20 optional
  accept 367

step "ACCEPT [Wanted: Maggot Eye] from Wanted!" when level >= 6 and quest 398 is not completed and quest 398 is not active
  label: undead056
  goto "Tirisfal Glades" 60.7 51.5 radius=20 optional
  accept 398

step "Motivate 5 Deathguards around Brill" when game is forever and quest 99134 is active and quest 99134 is not complete
  label: forever99134complete
  goto "Tirisfal Glades" 59.4 55.0 radius=20 optional
  use 286176
  complete 99134
  note: Use the quest interaction on the guards; no extra trip to Deathknell needed.
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "Western Brill wildlife and branches" when (quest 367 is active and quest 367 is not complete) or (quest 404 is active and quest 404 is not complete) or (game is forever and quest 86784 is active and quest 86784 is not complete)
  label: grouped_undead058
  goto "Tirisfal Glades" 58.6 49.7 radius=45 optional when quest 367 is active and quest 367 is not complete
  complete 367 when quest 367 is active
  > Collect 5 Darkhound Blood from Decrepit Darkhounds
  goto "Tirisfal Glades" 53.2 53.7 radius=45 optional when quest 404 is active and quest 404 is not complete
  complete 404 when quest 404 is active
  > Collect 7 Putrid Claws from Rotting Dead or Ravaged Corpses
  goto "Tirisfal Glades" 55.39 55.54 radius=45 optional when game is forever and quest 86784 is active and quest 86784 is not complete
  complete 86784 when game is forever and quest 86784 is active
  > Collect 6 Dry Branches
  note: Hunt darkhounds and Rotting Dead while heading west. In Forever use the collection basket at tree clusters.

step "TURN IN [Sticks and Bones] to Eleanor Shackleton." when (game is forever and quest 86784 is active) and quest 86784 is complete
  label: forever86784turnin
  goto "Tirisfal Glades" 57.3 55.5 radius=20 optional
  turnin 86784

step "TURN IN [The Adventurer] to Eleanor Shackleton." when game is forever and quest 96656 is active
  label: spf96656_turnin
  goto "Tirisfal Glades" 57.27 55.49 radius=20 optional
  turnin 96656

step "ACCEPT [The Great Outdoors] from Eleanor Shackleton." when game is forever and quest 96656 is completed and quest 96607 is not completed and quest 96607 is not active
  label: spf96607_accept
  goto "Tirisfal Glades" 57.27 55.49 radius=20 optional
  accept 96607

step "Sit beside Eleanor's campfire until Boosted Rest is granted." when game is forever and quest 96607 is active and quest 96607 is not complete
  label: spf96607_complete
  goto "Tirisfal Glades" 57.27 55.49 radius=20 optional
  complete 96607
  > Listen to Eleanor's story, then type /sit near the campfire and wait about 1 minute for Boosted Rest

step "TURN IN [The Great Outdoors] to Eleanor Shackleton." when game is forever and quest 96607 is active and quest 96607 is complete
  label: spf96607_turnin
  goto "Tirisfal Glades" 57.27 55.49 radius=20 optional
  turnin 96607
  note: SKIP the Camping 101 lessons for Cooking, Herbalism and First Aid. Profession training.

step "Return west on the road to Calvin Montague; this is the return visit after delivering his letter."
  label: undead060
  goto "Tirisfal Glades" 38.2 56.8 radius=20

step "ACCEPT [A Rogue's Deal] from Calvin Montague" when quest 8 is completed and quest 590 is not completed and quest 590 is not active
  label: undead061
  goto "Tirisfal Glades" 38.2 56.8 radius=20 optional
  accept 590

step "DEFEAT Calvin Montague after starting the challenge for [A Rogue's Deal]" when quest 590 is active
  label: undead062
  goto "Tirisfal Glades" 38.2 56.8 radius=20 optional
  complete 590

step "TURN IN [A Rogue's Deal] to Calvin Montague" when quest 590 is active and quest 590 is complete
  label: undead063
  goto "Tirisfal Glades" 38.2 56.8 radius=20 optional
  turnin 590

step "TALK to Gordo for Gordo's Report; he patrols the road near Stillwater Pond" when game is forever and quest 99141 is active
  label: forever99141complete
  goto "Tirisfal Glades" 43 55 radius=20 optional
  complete 99141 objective="Gordo"

step "OPTIONAL ESCORT: ACCEPT [Seeking Refuge] from Bareth Dawnstone at the top of the Crusader's Outpost tower." when game is forever and quest 99144 is not completed and quest 99144 is not active
  label: spf99144_accept
  optional
  goto "Tirisfal Glades" 32.00 46.41 radius=20 optional
  accept 99144
  note: Escort quest. Wait for Bareth to respawn if he is missing.

step "OPTIONAL ESCORT: Escort Bareth Dawnstone out of Crusader's Outpost for [Seeking Refuge]." when game is forever and quest 99144 is active and quest 99144 is not complete
  label: spf99144_complete
  optional
  goto "Tirisfal Glades" 39.06 48.76 radius=20 optional
  complete 99144
  > Follow and protect Bareth until the escort completes

step "KILL 10 Scarlet Warriors at Solliden Farmstead for [At War With The Scarlet Crusade]" when quest 427 is active
  label: undead064
  goto "Tirisfal Glades" 32.1 47.7 radius=20 optional
  complete 427

step "HEARTH to Brill if ready; otherwise follow the road east."
  label: undead065
  goto "Tirisfal Glades" 61.7 52.0 radius=20

step "TURN IN [A Putrid Task] to Deathguard Dillinger" when (quest 404 is active) and quest 404 is complete
  label: undead066
  goto "Tirisfal Glades" 58.2 51.4 radius=20 optional
  turnin 404

step "TURN IN [Seeking Refuge] to Shari Stilwell." when game is forever and quest 99144 is active and quest 99144 is complete
  label: spf99144_turnin
  goto "Tirisfal Glades" 60.23 52.67 radius=20 optional
  turnin 99144

step "TURN IN [At War With The Scarlet Crusade] to Executor Zygand" when (quest 427 is active) and quest 427 is complete
  label: undead068
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  turnin 427

step "TURN IN [Discipline] to Executor Zygand" when game is forever and quest 99134 is active and quest 99134 is complete
  label: forever99134turn
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  turnin 99134

step "ACCEPT [At War With The Scarlet Crusade] from Executor Zygand" when quest 427 is completed and quest 370 is not completed and quest 370 is not active
  label: undead069
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  accept 370

step "ACCEPT [Proof of Demise] from Deathguard Burgess" when quest 427 is completed and quest 374 is not completed and quest 374 is not active
  label: undead070
  goto "Tirisfal Glades" 60.9 52.0 radius=20 optional
  accept 374

step "ACCEPT [The Argent Emissary] from Deathguard Terrence in Brill." when game is forever and level >= 10 and quest 96895 is not completed and quest 96895 is not active
  label: spf96895_accept
  goto "Tirisfal Glades" 61.50 53.50 radius=20 optional
  accept 96895
  > Deliver this to Hadric Harlson beside Deathguard Linnea's camp east of Brill.

step "LEVEL CHECK: reach level 6 before continuing. If still short after the Putrid Task and Scarlet Crusade rewards, finish safe Rotting Dead west of Brill before the level-6 pickups." when level < 6
  label: undead054
  goto "Tirisfal Glades" 53.2 53.7 radius=20 optional
  grind 6

step "ACCEPT [The Mills Overrun] from Deathguard Dillinger" when quest 404 is completed and quest 426 is not completed and quest 426 is not active
  label: undead067
  goto "Tirisfal Glades" 58.2 51.4 radius=20 optional
  accept 426


step "ACCEPT [A New Plague] from Apothecary Johaan if below level 6 on the first Brill visit." when level >= 6 and quest 367 is not completed and quest 367 is not active
  label: cp56_plague_recovery
  goto "Tirisfal Glades" 59.4 52.4 radius=20 optional
  accept 367

step "ACCEPT [Wanted: Maggot Eye] from the board if below level 6 on the first Brill visit." when level >= 6 and quest 398 is not completed and quest 398 is not active
  label: cp56_maggot_recovery
  goto "Tirisfal Glades" 60.7 51.5 radius=20 optional
  accept 398

step "Collect 5 Vials of Darkhound Blood from Decrepit Darkhounds north-west of Brill, only if still needed." when quest 367 is active and quest 367 is not complete
  label: cp56_plague_collection_recovery
  goto "Tirisfal Glades" 58.6 49.7 radius=45 optional
  complete 367
  > Collect 5 Darkhound Blood from Decrepit Darkhounds

step "TURN IN [A New Plague] to Apothecary Johaan" when (quest 367 is active) and quest 367 is complete
  label: undead071
  goto "Tirisfal Glades" 59.4 52.4 radius=20 optional
  turnin 367

step "ACCEPT [A New Plague] from Apothecary Johaan" when quest 367 is completed and quest 368 is not completed and quest 368 is not active
  label: undead072
  goto "Tirisfal Glades" 59.4 52.4 radius=20 optional
  accept 368

step "LEVEL CHECK: reach level 7 before continuing. Use remaining Rotting Dead or isolated darkhounds west of Brill if needed." when level < 7
  label: undead073
  goto "Tirisfal Glades" 53.2 53.7 radius=20 optional
  grind 7

step "ACCEPT [The Chill of Death] from Gretchen Dedmar" when quest 375 is not completed and quest 375 is not active
  label: undead074
  goto "Tirisfal Glades" 61.9 52.7 radius=20 optional
  accept 375

step "ACCEPT [The Haunted Mills] from Coleman Farthing" when quest 362 is not completed and quest 362 is not active
  label: undead076
  goto "Tirisfal Glades" 61.7 52.3 radius=20 optional
  accept 362

step "ACCEPT [Deaths in the Family] from Coleman Farthing" when quest 354 is not completed and quest 354 is not active
  label: undead075
  optional
  goto "Tirisfal Glades" 61.7 52.3 radius=20 optional
  accept 354
  note: Accept if offered alongside Haunted Mills. Some Forever records require the Haunted Mills turn-in first; the recovery below covers that case.

step "BUY 1 Coarse Thread for The Chill of Death" when quest 375 is active and quest 375 is not complete
  label: undead077
  goto "Tirisfal Glades" 61.7 52.0 radius=20 optional
  complete 375 objective=2

step "KILL Greater Duskbats west of Brill; collect 5 Duskbat Pelts for [The Chill of Death]" when quest 375 is active
  label: undead078
  note: 05 | Northern loop: Agamand Mills, Garren's Haunt and murlocs
  goto "Tirisfal Glades" 55.6 53.4 radius=20 optional
  complete 375 objective=1

step "Agamand Mills quests" when (quest 426 is active and quest 426 is not complete) or (quest 362 is active and quest 362 is not complete) or (quest 354 is active and quest 354 is not complete)
  label: grouped_undead079
  goto "Tirisfal Glades" 47.7 40.4 radius=45 optional when quest 426 is active and quest 426 is not complete
  complete 426 objective=1 when quest 426 is active
  > Collect 5 Notched Ribs
  goto "Tirisfal Glades" 47.3 40.8 radius=45 optional when quest 362 is active and quest 362 is not complete
  complete 362 when quest 362 is active
  > Loot Devlin's Remains
  goto "Tirisfal Glades" 49.7 36.3 radius=45 optional when quest 354 is active and quest 354 is not complete
  complete 354 objective="Nissa's Remains" when quest 354 is active
  > Loot Nissa's Remains
  goto "Tirisfal Glades" 47.1 35.0 radius=45 optional when quest 426 is active and quest 426 is not complete
  complete 426 objective=2 when quest 426 is active
  > Collect 3 Blackened Skulls
  goto "Tirisfal Glades" 44.0 33.6 radius=45 optional when quest 354 is active and quest 354 is not complete
  complete 354 objective="Thurman's Remains" when quest 354 is active
  > Loot Thurman's Remains
  goto "Tirisfal Glades" 46.7 29.3 radius=45 optional when quest 354 is active and quest 354 is not complete
  complete 354 objective="Gregor's Remains" when quest 354 is active
  > Loot Gregor's Remains
  note: Work through the mills. Keep A Letter to Yvette. Finish the drop before leaving.

step "Kill Agamand Mills undead until you loot A Letter to Yvette." when quest 361 is not active and quest 361 is not completed and item 2837 < 1
  label: yvetteHunt
  optional
  goto "Tirisfal Glades" 47.1 35 radius=20 optional
  collect 2837 count=1

step "Use A Letter to Yvette to ACCEPT [A Letter Undelivered]." when quest 361 is not active and quest 361 is not completed and item 2837 >= 1
  label: undead085
  use 2837
  accept 361

step "KILL Vile Fin Puddlejumpers or Minor Oracles on the coast; loot 5 Vile Fin Scales for [A New Plague]" when quest 368 is active
  label: undead086
  goto "Tirisfal Glades" 63.1 27.5 radius=20 optional
  complete 368

step "Garren's Haunt and northern graveyard" when (quest 358 is active and quest 358 is not complete) or (quest 398 is active and quest 398 is not complete) or (quest 5482 is active and quest 5482 is not complete)
  label: grouped_undead087
  goto "Tirisfal Glades" 58.7 33.6 radius=45 optional when quest 358 is active and quest 358 is not complete
  complete 358 objective=2 when quest 358 is active
  > Kill 5 Rot Hide Mongrels
  goto "Tirisfal Glades" 58.7 30.8 radius=45 optional when quest 398 is active and quest 398 is not complete
  complete 398 when quest 398 is active
  > Loot Maggot Eye's Paw
  goto "Tirisfal Glades" 56.6 40.2 radius=45 optional when quest 5482 is active and quest 5482 is not complete
  complete 5482 when quest 5482 is active
  > Collect 10 Doom Weed
  goto "Tirisfal Glades" 55.8 42.6 radius=45 optional when quest 358 is active and quest 358 is not complete
  complete 358 objective=1 when quest 358 is active
  > Kill 8 Rot Hide Graverobbers
  complete 358 objective=3 when quest 358 is active
  > Collect 8 Embalming Ichor
  note: Collect ichor as you kill gnolls. Pull Maggot Eye away from the other enemies.

step "TURN IN [Doom Weed] to Junior Apothecary Holland" when (quest 5482 is active) and quest 5482 is complete
  label: undead091
  note: 06 | Brill turn-ins and southeastern patrol
  goto "Tirisfal Glades" 57.4 48.8 radius=20 optional
  turnin 5482

step "ACCEPT [Tomb Weed] from Junior Apothecary Holland" when game is forever and quest 5482 is completed and quest 99142 is not completed and quest 99142 is not active
  label: forever99142accept
  goto "Tirisfal Glades" 57.4 48.8 radius=20 optional
  accept 99142
  note: Collect it during the Balnir Farmstead patrol.

step "TURN IN [Graverobbers] to Magistrate Sevren" when (quest 358 is active) and quest 358 is complete
  label: undead092
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  turnin 358

step "ACCEPT [Forsaken Duties] from Magistrate Sevren" when quest 358 is completed and quest 359 is not completed and quest 359 is not active
  label: undead093
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  accept 359

step "ACCEPT [The Prodigal Lich] from Magistrate Sevren" when quest 358 is completed and quest 405 is not completed and quest 405 is not active
  label: undead094
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  accept 405

step "TURN IN [Wanted: Maggot Eye] to Executor Zygand" when (quest 398 is active) and quest 398 is complete
  label: undead095
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  turnin 398

step "TURN IN [The Mills Overrun] to Deathguard Dillinger" when (quest 426 is active) and quest 426 is complete
  label: undead096
  goto "Tirisfal Glades" 58.2 51.4 radius=20 optional
  turnin 426

step "TURN IN [The Haunted Mills] to Coleman Farthing" when (quest 362 is active) and quest 362 is complete
  label: undead097
  goto "Tirisfal Glades" 61.7 52.3 radius=20 optional
  turnin 362

step "ACCEPT [Deaths in the Family] from Coleman Farthing" when quest 362 is completed and quest 354 is not completed and quest 354 is not active
  label: cp22_undead075
  goto "Tirisfal Glades" 61.7 52.3 radius=20 optional
  accept 354
  note: Accept if offered alongside Haunted Mills. Some Forever records require the Haunted Mills turn-in first; the recovery below covers that case.

step "TURN IN [Deaths in the Family] to Coleman Farthing" when (quest 354 is active) and quest 354 is complete
  label: undead098
  goto "Tirisfal Glades" 61.7 52.3 radius=20 optional
  turnin 354

step "ACCEPT [Speak with Sevren] from Coleman Farthing" when quest 354 is completed and quest 355 is not completed and quest 355 is not active
  label: undead099
  goto "Tirisfal Glades" 61.7 52.3 radius=20 optional
  accept 355

step "TURN IN [Speak with Sevren] to Magistrate Sevren" when quest 355 is active
  label: undead100
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  turnin 355

step "ACCEPT [The Family Crypt] from Magistrate Sevren" when quest 355 is completed and quest 408 is not completed and quest 408 is not active
  label: undead101
  optional
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  accept 408

step "TURN IN [The Chill of Death] to Gretchen Dedmar" when (quest 375 is active) and quest 375 is complete
  label: undead102
  goto "Tirisfal Glades" 61.9 52.7 radius=20 optional
  turnin 375

step "TURN IN [A Letter Undelivered] to Yvette Farthing" when quest 361 is active
  label: undead103
  goto "Tirisfal Glades" 61.6 52.6 radius=20 optional
  turnin 361

step "TURN IN [A New Plague] to Apothecary Johaan" when (quest 368 is active) and quest 368 is complete
  label: undead104
  goto "Tirisfal Glades" 59.4 52.4 radius=20 optional
  turnin 368

step "ACCEPT [A New Plague] from Apothecary Johaan" when quest 368 is completed and quest 369 is not completed and quest 369 is not active
  label: undead105
  goto "Tirisfal Glades" 59.4 52.4 radius=20 optional
  accept 369
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "Perrine's Scarlet camp" when (quest 370 is active and quest 370 is not complete)
  label: grouped_undead107
  goto "Tirisfal Glades" 51.2 67.0 radius=45 optional when quest 370 is active and quest 370 is not complete
  complete 370 objective=3 when quest 370 is active
  > Kill 3 Scarlet Missionaries
  goto "Tirisfal Glades" 51.2 67.8 radius=45 optional when quest 370 is active and quest 370 is not complete
  complete 370 objective=1 when quest 370 is active
  > Kill Captain Perrine
  goto "Tirisfal Glades" 51 67 radius=45 optional when quest 370 is active and quest 370 is not complete
  complete 370 objective=2 when quest 370 is active
  > Kill 3 Scarlet Zealots
  note: Loot Scarlet Insignia Rings throughout this and subsequent Scarlet camps; do not wait here for all ten.

step "TURN IN [Forsaken Duties] to Deathguard Linnea" when quest 359 is active
  label: undead110
  goto "Tirisfal Glades" 65.5 60.3 radius=20 optional
  turnin 359

step "ACCEPT [Return to the Magistrate] from Deathguard Linnea" when quest 359 is completed and quest 360 is not completed and quest 360 is not active
  label: undead111
  goto "Tirisfal Glades" 65.5 60.3 radius=20 optional
  accept 360

step "TALK to Deathguard Kristof near Linnea for Kristof's Report" when game is forever and quest 99141 is active
  label: forever99141target2
  goto "Tirisfal Glades" 65.3 60.2 radius=20 optional
  complete 99141 objective="Kristof"

step "ACCEPT [Rear Guard Patrol] from Deathguard Linnea" when quest 356 is not completed and quest 356 is not active
  label: undead112
  goto "Tirisfal Glades" 65.5 60.3 radius=20 optional
  accept 356

step "TURN IN [The Argent Emissary] to Hadric Harlson." when game is forever and quest 96895 is active
  label: spf96895_turnin
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  turnin 96895

step "ACCEPT [Hides for the Forsaken] from Shelene Rhobart" when game is forever and level >= 6 and quest 97558 is not completed and quest 97558 is not active
  label: forever97558accept
  goto "Tirisfal Glades" 65.4 60.1 radius=20 optional
  accept 97558
  note: Save for the eastern and northern wildlife circuits.

step "Balnir Farmstead patrol" when (quest 356 is active and quest 356 is not complete) or (game is forever and quest 99142 is active and quest 99142 is not complete)
  label: grouped_undead113
  goto "Tirisfal Glades" 76.5 60.5 radius=45 optional when quest 356 is active and quest 356 is not complete
  complete 356 objective=2 when quest 356 is active
  > Kill 8 Wandering Spirits
  goto "Tirisfal Glades" 76.5 61.1 radius=45 optional when quest 356 is active and quest 356 is not complete
  complete 356 objective=1 when quest 356 is active
  > Kill 8 Bleeding Horrors
  goto "Tirisfal Glades" 76.5 60.5 radius=45 optional when game is forever and quest 99142 is active and quest 99142 is not complete
  complete 99142 when game is forever and quest 99142 is active
  > Collect 5 Tomb Weed
  note: Collect the Tomb Weed among the undead if you accepted it.

step "KILL Vicious Night Web Spiders and collect 4 Venom; avoid multiple pulls for [A New Plague]" when quest 369 is active
  label: undead116
  goto "Tirisfal Glades" 86.7 52.5 radius=20 optional
  complete 369

step "TURN IN [Rear Guard Patrol] to Deathguard Linnea" when (quest 356 is active) and quest 356 is complete
  label: undead117
  goto "Tirisfal Glades" 65.5 60.3 radius=20 optional
  turnin 356
  note: SKIP the second [Rear Guard Patrol]. Riptear is elite.

step "ACCEPT [Hides for the Forsaken] from Shelene Rhobart if missed on the outbound visit." when game is forever and level >= 6 and quest 97558 is not completed and quest 97558 is not active
  label: cp47_hides_retry
  goto "Tirisfal Glades" 65.4 60.1 radius=20 optional
  accept 97558

step "ACCEPT [The Cult of the Damned] from Hadric Harlson." when game is forever and level >= 10 and quest 96895 is completed and quest 96897 is not completed and quest 96897 is not active
  label: spf96897_accept
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  accept 96897

step "ACCEPT [Remnants of War] from Hadric Harlson." when game is forever and level >= 10 and quest 96895 is completed and quest 96898 is not completed and quest 96898 is not active
  label: spf96898_accept
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  accept 96898

step "The Cult of the Damned and nearby quests" when (game is forever and quest 96897 is active and quest 96897 is not complete) or (game is forever and quest 96898 is active and quest 96898 is not complete)
  label: grouped_spf96897
  goto "Tirisfal Glades" 68.26 64.73 radius=20 optional when game is forever and quest 96897 is active
  complete 96897 objective=1 when game is forever and quest 96897 is active
  > KILL 8 Dark Neophyte
  complete 96897 objective=2 when game is forever and quest 96897 is active
  > KILL 8 Dark Enforcer
  goto "Tirisfal Glades" 69.3 66.2 radius=20 optional when game is forever and quest 96898 is active
  complete 96898 objective=1 when game is forever and quest 96898 is active
  > COLLECT 12 Necrotic Crystal Fragment from the black crystals on the ground and from the cultists
  note: The cult camp is a short walk southeast of Hadric. Pull the cultists one or two at a time.

step "TURN IN [The Cult of the Damned] to Hadric Harlson." when game is forever and quest 96897 is active and quest 96897 is complete
  label: spf96897_turnin
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  turnin 96897

step "TURN IN [Remnants of War] to Hadric Harlson." when game is forever and quest 96898 is active and quest 96898 is complete
  label: spf96898_turnin
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  turnin 96898

step "ACCEPT [Bandarion Keep] from Hadric Harlson." when game is forever and level >= 10 and quest 96897 is completed and quest 96898 is completed and quest 96899 is not completed and quest 96899 is not active
  label: spf96899_accept
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  accept 96899
  > Carry this to Bandarion Keep in western Tirisfal at the end of the chapter.

step "TURN IN [Tomb Weed] to Junior Apothecary Holland" when game is forever and quest 99142 is active and quest 99142 is complete
  label: forever99142turn
  goto "Tirisfal Glades" 57.4 48.8 radius=20 optional
  turnin 99142

step "TURN IN [Return to the Magistrate] to Magistrate Sevren" when quest 360 is active
  label: undead118
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  turnin 360

step "TURN IN [At War With The Scarlet Crusade] to Executor Zygand" when (quest 370 is active) and quest 370 is complete
  label: undead119
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  turnin 370

step "TURN IN [Patience] to Executor Zygand." when (game is forever and quest 99141 is active) and quest 99141 is complete
  label: forever99141turnin
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  turnin 99141

step "ACCEPT [At War With The Scarlet Crusade] from Executor Zygand" when quest 370 is completed and quest 371 is not completed and quest 371 is not active
  label: undead120
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  accept 371

step "TURN IN [A New Plague] to Apothecary Johaan" when (quest 369 is active) and quest 369 is complete
  label: undead121
  goto "Tirisfal Glades" 59.4 52.4 radius=20 optional
  turnin 369

step "ACCEPT [A New Plague] from Apothecary Johaan" when quest 369 is completed and quest 492 is not completed and quest 492 is not active
  label: undead122
  goto "Tirisfal Glades" 59.4 52.4 radius=20 optional
  accept 492

step "ACCEPT [That Shadowvale Green Elixir] from Carolai Anise, inside next to Johaan." when game is forever and quest 95314 is not completed and quest 95314 is not active
  label: spf95314_accept
  goto "Tirisfal Glades" 59.43 52.19 radius=20 optional
  accept 95314
  > The bottles are in the Shadowvale crypt; Pathfinder collects them with the Bandarion Keep quests.

step "TURN IN [A New Plague] to Captured Mountaineer" when quest 492 is active
  label: undead123
  goto "Tirisfal Glades" 61.9 51.4 radius=20 optional
  turnin 492

step "LEVEL CHECK: reach level 9 before continuing. Finish isolated level-7 to 9 enemies if needed." when level < 9
  label: undead124
  goto "Tirisfal Glades" 64.2 58.8 radius=20 optional
  grind 9

step "ACCEPT [Delivery to Silverpine Forest] from Apothecary Johaan" when quest 445 is not completed and quest 445 is not active
  label: undead125
  goto "Tirisfal Glades" 59.4 52.4 radius=20 optional
  accept 445

step "KEEP [Delivery to Silverpine Forest] for the later Silverpine chapter; do not travel there now."
  label: undead126
  goto "Tirisfal Glades" 59.4 52.4 radius=20

step "ENTER the Ruins of Lordaeron and take the lift down into Undercity."
  label: undead127
  note: 07 | Undercity visit and eastern Scarlet circuit
  goto "Tirisfal Glades" 61.9 65.0 radius=20

step "LEARN the Undercity flight path from Michael Garrett."
  label: undead128
  goto "Undercity" 63.3 48.6 radius=20 optional
  taxi "Undercity"

step "ACCEPT [Prompt Potion Runner] from Alessandro Luca in the Apothecarium." when game is forever and quest 97891 is not completed and quest 97891 is not active
  label: spf97891_accept
  goto "Undercity" 58.62 54.66 radius=20 optional
  accept 97891

step "Follow the Apothecarium path down to the lower level." when game is forever and quest 97891 is active and quest 97891 is not complete
  label: spf97891_path01
  goto "Undercity" 52.83 77.69 radius=10

step "TALK to Doctor Martin Felben for [Prompt Potion Runner]." when game is forever and quest 97891 is active and quest 97891 is not complete
  label: spf97891_complete
  goto "Undercity" 46.60 74.08 radius=20 optional
  complete 97891 objective=1

step "TURN IN [Prompt Potion Runner] to Doctor Martin Felben." when game is forever and quest 97891 is active and quest 97891 is complete
  label: spf97891_turnin
  goto "Undercity" 46.60 74.08 radius=20 optional
  turnin 97891
  note: Delete the Inert Potion afterwards; it is not needed.

step "TURN IN [The Prodigal Lich] to Bethor Iceshard" when quest 405 is active
  label: undead129
  goto "Undercity" 84.1 17.4 radius=20 optional
  turnin 405

step "ACCEPT [The Lich's Identity] from Bethor Iceshard" when quest 405 is completed and quest 357 is not completed and quest 357 is not active
  label: undead130
  goto "Undercity" 84.1 17.4 radius=20 optional
  accept 357
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "LEVEL CHECK: reach level 10 before the eastern Scarlet circuit if still short." when game is classic and level < 10
  label: cp46_classic_10
  goto "Tirisfal Glades" 65 58 radius=20 optional
  grind 10

step "EXIT Undercity and travel to the eastern Scarlet camp by the Brill road."
  label: undead132
  goto "Tirisfal Glades" 61.9 65.0 radius=20

step "Vachon's Scarlet camp" when (quest 371 is active and quest 371 is not complete)
  label: grouped_undead133
  goto "Tirisfal Glades" 78.8 56.1 radius=45 optional when quest 371 is active and quest 371 is not complete
  complete 371 objective=1 when quest 371 is active
  > Kill Captain Vachon
  goto "Tirisfal Glades" 79.4 53.1 radius=45 optional when quest 371 is active and quest 371 is not complete
  complete 371 objective=2 when quest 371 is active
  > Kill 5 Scarlet Friars
  note: Continue collecting Scarlet Insignia Rings.

step "Collect wildlife hides near Brightwater Lake" when game is forever and quest 97558 is active and quest 97558 is not complete
  label: forever97558wildlife
  goto "Tirisfal Glades" 71.1 48.1 radius=45 optional
  complete 97558 objective=2
  > Collect 6 Darkhound Hides
  goto "Tirisfal Glades" 68.9 49.5 radius=45 optional
  complete 97558 objective=1
  > Collect 8 Duskbat Wing Membranes
  note: Hunt these animals on the way to Brightwater Lake. The murloc skins follow on the northern loop.

step "LOOT the Lich's Spellbook from Gunther's Books on the island in Brightwater Lake for [The Lich's Identity]" when quest 357 is active
  label: undead135
  goto "Tirisfal Glades" 68.0 42.1 radius=20 optional
  complete 357

step "RETURN to Brill along the road."
  label: undead136
  goto "Tirisfal Glades" 60.6 51.8 radius=20

step "TURN IN [At War With The Scarlet Crusade] to Executor Zygand" when (quest 371 is active) and quest 371 is complete
  label: undead137
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  turnin 371

step "ACCEPT [At War With The Scarlet Crusade] from Executor Zygand" when quest 371 is completed and quest 372 is not completed and quest 372 is not active
  label: undead138
  optional
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  accept 372

step "ENTER Undercity through the Ruins of Lordaeron."
  label: undead148
  note: 09 | Gunther chain and departure
  goto "Tirisfal Glades" 61.9 65.0 radius=20

step "TURN IN [The Lich's Identity] to Bethor Iceshard" when (quest 357 is active) and quest 357 is complete
  label: undead149
  goto "Undercity" 84.1 17.4 radius=20 optional
  turnin 357

step "ACCEPT [Return the Book] from Bethor Iceshard" when quest 357 is completed and quest 366 is not completed and quest 366 is not active
  label: undead150
  goto "Undercity" 84.1 17.4 radius=20 optional
  accept 366

step "EXIT Undercity and return north via Brill; complete the family crypt before heading east to Brightwater Lake"
  label: undead151
  goto "Tirisfal Glades" 61.9 65.0 radius=20

step "Recover the Agamand family remains on the second northern visit." when quest 354 is active and quest 354 is not complete
  label: cp22_family_remains
  goto "Tirisfal Glades" 49.7 36.3 radius=45 optional
  complete 354 objective="Nissa's Remains"
  goto "Tirisfal Glades" 42.8 32.5 radius=45 optional
  complete 354 objective="Thurman's Remains"
  goto "Tirisfal Glades" 45.8 29.4 radius=45 optional
  complete 354 objective="Gregor's Remains"
  note: Return to Brill for the next quest only if these remains were missed on the first mills circuit.

step "TURN IN [Deaths in the Family] to Coleman Farthing" when (quest 354 is active) and quest 354 is complete
  label: cp22_undead098
  goto "Tirisfal Glades" 61.7 52.3 radius=20 optional
  turnin 354

step "ACCEPT [Speak with Sevren] from Coleman Farthing" when quest 354 is completed and quest 355 is not completed and quest 355 is not active
  label: cp22_undead099
  goto "Tirisfal Glades" 61.7 52.3 radius=20 optional
  accept 355

step "TURN IN [Speak with Sevren] to Magistrate Sevren" when quest 355 is active
  label: cp22_undead100
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  turnin 355

step "ACCEPT [The Family Crypt] from Magistrate Sevren" when quest 355 is completed and quest 408 is not completed and quest 408 is not active
  label: cp22_undead101
  optional
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  accept 408

step "Agamand family crypt" when (quest 408 is active and quest 408 is not complete)
  label: grouped_undead139
  optional
  goto "Tirisfal Glades" 52.2 28.4 radius=45 optional when quest 408 is active and quest 408 is not complete
  complete 408 objective=1 when quest 408 is active
  > Kill 8 Wailing Ancestors
  goto "Tirisfal Glades" 52.1 28.6 radius=45 optional when quest 408 is active and quest 408 is not complete
  complete 408 objective=2 when quest 408 is active
  > Kill 8 Rotting Ancestors
  goto "Tirisfal Glades" 52.8 26.4 radius=45 optional when quest 408 is active and quest 408 is not complete
  complete 408 objective=3 when quest 408 is active
  > Loot Captain Dargol's skull
  note: Pull singles; skip if the crypt proves unsafe.

step "TURN IN [Return the Book] to Gunther Arcanus" when quest 366 is active
  label: undead152
  goto "Tirisfal Glades" 68.2 41.9 radius=20 optional
  turnin 366

step "ACCEPT [Proving Allegiance] from Gunther Arcanus" when quest 366 is completed and quest 409 is not completed and quest 409 is not active
  label: undead153
  goto "Tirisfal Glades" 68.2 41.9 radius=20 optional
  accept 409

step "LOOT a Candle of Beckoning from the Crate of Candles beside Gunther for [Proving Allegiance]" when quest 409 is active and quest 409 is not complete and item 3080 < 1
  label: undead154
  goto "Tirisfal Glades" 68.2 42.0 radius=20 optional
  collect 3080 count=1
  note: Open the Crate of Candles and take its candle before leaving Gunther.

step "USE the candle at Lillith's Dinner Table on the shore to summon Lillith Nefara; defeat her for [Proving Allegiance]" when quest 409 is active and quest 409 is not complete
  label: undead155
  goto "Tirisfal Glades" 66.6 44.9 radius=20 optional
  use 3080 when item 3080 >= 1
  complete 409
  > Kill Lillith Nefara after summoning her; she is level 12.

step "TURN IN [Proving Allegiance] to Gunther Arcanus" when (quest 409 is active) and quest 409 is complete
  label: undead156
  goto "Tirisfal Glades" 68.2 41.9 radius=20 optional
  turnin 409

step "ACCEPT [The Prodigal Lich Returns] from Gunther Arcanus" when quest 409 is completed and quest 411 is not completed and quest 411 is not active
  label: undead157
  goto "Tirisfal Glades" 68.2 41.9 radius=20 optional
  accept 411

step "Collect 3 Vile Fin Murloc Skins" when game is forever and quest 97558 is active and quest 97558 is not complete
  label: forever97558murlocs
  goto "Tirisfal Glades" 67.5 28.1 radius=45 optional
  complete 97558 objective=3
  note: Search the northern coast on the way to the final Scarlet tower.

step "OPTIONAL: Northern Scarlet tower" when (quest 372 is active and quest 372 is not complete)
  label: grouped_undead142
  optional
  goto "Tirisfal Glades" 79.5 25.1 radius=45 optional when quest 372 is active and quest 372 is not complete
  complete 372 objective=1 when quest 372 is active
  > Kill Captain Melrache
  complete 372 objective=2 when quest 372 is active
  > Kill 2 Scarlet Bodyguards
  note: Skip if the tower is too dangerous for your level.

step "Finish 10 Scarlet Insignia Rings if still missing any for [Proof of Demise]" when quest 374 is active
  label: undead143
  goto "Tirisfal Glades" 79.5 25.1 radius=20 optional
  complete 374

step "HEARTH to Brill if available; otherwise return along the road."
  label: undead144
  goto "Tirisfal Glades" 61.7 52.0 radius=20

step "TURN IN [The Family Crypt] to Magistrate Sevren" when quest 408 is active and quest 408 is complete
  label: undead145
  optional
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  turnin 408

step "TURN IN [At War With The Scarlet Crusade] to Executor Zygand" when quest 372 is active and quest 372 is complete
  label: undead146
  optional
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  turnin 372

step "TURN IN [Proof of Demise] to Deathguard Burgess" when quest 374 is active and quest 374 is complete
  label: undead147
  goto "Tirisfal Glades" 60.9 52.0 radius=20 optional
  turnin 374

step "TURN IN [Hides for the Forsaken] to Shelene Rhobart" when game is forever and quest 97558 is active and quest 97558 is complete
  label: forever97558turn
  goto "Tirisfal Glades" 65.4 60.1 radius=20 optional
  turnin 97558

step "LEVEL CHECK: reach level 10 after the eastern and northern quest rewards, only if still short before the Argent chain." when game is forever and level < 10
  label: undead130a
  goto "Tirisfal Glades" 65.0 56.4 radius=20 optional
  grind 10
  note: Finish safely deferred eligible quests before grinding.

step "ACCEPT [The Argent Emissary] from Deathguard Terrence in Brill." when game is forever and level >= 10 and quest 96895 is not completed and quest 96895 is not active
  label: cp22_spf96895_accept
  goto "Tirisfal Glades" 61.50 53.50 radius=20 optional
  accept 96895
  > Deliver this to Hadric Harlson beside Deathguard Linnea's camp east of Brill.

step "TURN IN [The Argent Emissary] to Hadric Harlson." when game is forever and quest 96895 is active
  label: cp22_spf96895_turnin
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  turnin 96895

step "ACCEPT [The Cult of the Damned] from Hadric Harlson." when game is forever and level >= 10 and quest 96895 is completed and quest 96897 is not completed and quest 96897 is not active
  label: cp22_spf96897_accept
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  accept 96897

step "ACCEPT [Remnants of War] from Hadric Harlson." when game is forever and level >= 10 and quest 96895 is completed and quest 96898 is not completed and quest 96898 is not active
  label: cp22_spf96898_accept
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  accept 96898

step "The Cult of the Damned and nearby quests" when (game is forever and quest 96897 is active and quest 96897 is not complete) or (game is forever and quest 96898 is active and quest 96898 is not complete)
  label: cp22_grouped_spf96897
  goto "Tirisfal Glades" 68.26 64.73 radius=20 optional when game is forever and quest 96897 is active
  complete 96897 objective=1 when game is forever and quest 96897 is active
  > KILL 8 Dark Neophyte
  complete 96897 objective=2 when game is forever and quest 96897 is active
  > KILL 8 Dark Enforcer
  goto "Tirisfal Glades" 69.3 66.2 radius=20 optional when game is forever and quest 96898 is active
  complete 96898 objective=1 when game is forever and quest 96898 is active
  > COLLECT 12 Necrotic Crystal Fragment from the black crystals on the ground and from the cultists
  note: The cult camp is a short walk southeast of Hadric. Pull the cultists one or two at a time.

step "TURN IN [The Cult of the Damned] to Hadric Harlson." when game is forever and quest 96897 is active and quest 96897 is complete
  label: cp22_spf96897_turnin
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  turnin 96897

step "TURN IN [Remnants of War] to Hadric Harlson." when game is forever and quest 96898 is active and quest 96898 is complete
  label: cp22_spf96898_turnin
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  turnin 96898

step "ACCEPT [Bandarion Keep] from Hadric Harlson." when game is forever and level >= 10 and quest 96897 is completed and quest 96898 is completed and quest 96899 is not completed and quest 96899 is not active
  label: cp22_spf96899_accept
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  accept 96899
  > Carry this to Bandarion Keep in western Tirisfal at the end of the chapter.

step "GO WEST from Brill along the road toward Bandarion Keep." when game is forever and (quest 96899 is active or (quest 95314 is active and quest 95314 is not complete))
  label: spf96899_path01
  goto "Tirisfal Glades" 28.5 46.5 radius=20

step "Continue west past the farmland." when game is forever and (quest 96899 is active or (quest 95314 is active and quest 95314 is not complete))
  label: spf96899_path02
  goto "Tirisfal Glades" 26.5 46.9 radius=20

step "Follow the track southwest toward the keep." when game is forever and (quest 96899 is active or (quest 95314 is active and quest 95314 is not complete))
  label: spf96899_path03
  goto "Tirisfal Glades" 24.0 49.9 radius=20

step "TURN IN [Bandarion Keep] to Leonid Barthalomew the Revered, upstairs inside the keep." when game is forever and quest 96899 is active
  label: spf96899_turnin
  goto "Tirisfal Glades" 22.03 44.73 radius=20 optional
  turnin 96899

step "ACCEPT [A Righteous Cause] from Leonid Barthalomew the Revered." when game is forever and quest 96899 is completed and quest 96896 is not completed and quest 96896 is not active
  label: spf96896_accept
  goto "Tirisfal Glades" 22.03 44.73 radius=20 optional
  accept 96896

step "TURN IN [A Righteous Cause] to Leonid Barthalomew the Revered." when game is forever and quest 96896 is active
  label: spf96896_turnin
  goto "Tirisfal Glades" 22.03 44.73 radius=20 optional
  turnin 96896

step "ACCEPT [Leonid's Letter] from Leonid Barthalomew the Revered." when game is forever and quest 96896 is completed and quest 98545 is not completed and quest 98545 is not active
  label: spf98545_accept
  goto "Tirisfal Glades" 22.03 44.73 radius=20 optional
  accept 98545
  > Deliver this to Glix Xizzix in the Undercity Trade Quarter.

step "ACCEPT [The One That Got Away] from Ephram Barbaro." when game is forever and level >= 10 and quest 96896 is completed and quest 99153 is not completed and quest 99153 is not active
  label: spf99153_accept
  goto "Tirisfal Glades" 20.16 46.49 radius=20 optional
  accept 99153

step "ACCEPT [As Above, So Below] from Hilda the Breaker." when game is forever and level >= 10 and quest 96896 is completed and quest 99152 is not completed and quest 99152 is not active
  label: spf99152_accept
  goto "Tirisfal Glades" 22.05 47.14 radius=20 optional
  accept 99152
  note: Hilda walks around the keep grounds.

step "GO TO the Shadowvale crypt entrance southwest of the keep." when game is forever and ((quest 99153 is active and quest 99153 is not complete) or (quest 99152 is active and quest 99152 is not complete) or (quest 95314 is active and quest 95314 is not complete))
  label: spf99152_path01
  goto "Tirisfal Glades" 12.90 65.73 radius=10
  note: SKIP [Whispering Horror Residue] while solo. Its source is an elite in this crypt.

step "Shadowvale crypt quests" when (game is forever and quest 99153 is active and quest 99153 is not complete) or (game is forever and quest 99152 is active and quest 99152 is not complete) or (game is forever and quest 95314 is active and quest 95314 is not complete)
  label: grouped_spf99152
  goto "Tirisfal Glades" 10.09 66.23 radius=20 optional when game is forever and quest 99152 is active
  complete 99152 objective=1 when game is forever and quest 99152 is active
  > KILL Shadowvale Lurchers and Mystics until you have 6 Faintly Glowing Bone
  goto "Tirisfal Glades" 10.09 66.23 radius=20 optional when game is forever and quest 95314 is active
  complete 95314 objective=1 when game is forever and quest 95314 is active
  > CLICK the green glass bottles until you have 8 Bottle of Whispering Elixir
  goto "Tirisfal Glades" 9.75 69.39 radius=20 optional when game is forever and quest 99153 is active
  complete 99153 objective=1 when game is forever and quest 99153 is active
  > CLICK the Glowing Crystal Fragment deeper in the crypt
  note: All three objectives are inside the crypt. Required drops: keep killing until all 6 bones drop.

step "LEAVE the Shadowvale crypt by the entrance." when game is forever and subzone is "Shadowvale"
  label: spf99152_exit01
  goto "Tirisfal Glades" 12.90 65.73 radius=10

step "TURN IN [As Above, So Below] to Hilda the Breaker." when game is forever and quest 99152 is active and quest 99152 is complete
  label: spf99152_turnin
  goto "Tirisfal Glades" 21.95 47.24 radius=20 optional
  turnin 99152

step "TURN IN [The One That Got Away] to Ephram Barbaro." when game is forever and quest 99153 is active and quest 99153 is complete
  label: spf99153_turnin
  goto "Tirisfal Glades" 20.16 46.49 radius=20 optional
  turnin 99153

step "RETURN east along the road to Brill." when game is forever and (quest 95314 is active and quest 95314 is complete or quest 99152 is completed or quest 99153 is completed or quest 98545 is active)
  label: spf95314_path01
  goto "Tirisfal Glades" 28.5 46.5 radius=20

step "TURN IN [That Shadowvale Green Elixir] to Carolai Anise in Brill." when game is forever and quest 95314 is active and quest 95314 is complete
  label: spf95314_turnin
  goto "Tirisfal Glades" 59.43 52.20 radius=20 optional
  turnin 95314

step "RETURN to Undercity via the Ruins of Lordaeron to complete the Lich chain"
  label: undead158
  goto "Tirisfal Glades" 61.9 65.0 radius=20

step "TURN IN [The Prodigal Lich Returns] to Bethor Iceshard" when quest 411 is active
  label: undead159
  goto "Undercity" 84.1 17.4 radius=20 optional
  turnin 411

step "TURN IN [Leonid's Letter] to Glix Xizzix in the Trade Quarter." when game is forever and quest 98545 is active
  label: spf98545_turnin
  goto "Undercity" 70.04 47.30 radius=20 optional
  turnin 98545

step "Use Whispering Horror Residue if you already have it." when game is forever and level >= 7 and quest 95328 is not active and quest 95328 is not completed and item 268812 >= 1
  label: residueBag
  use 268812
  accept 95328

step "TURN IN [Whispering Horror Residue] to Father Lankester in the War Quarter." when game is forever and quest 95328 is active
  label: give95328
  goto "Undercity" 49.1 14.6 radius=20 optional
  turnin 95328

step "LEVEL CHECK: reach level 12 before the Northern Barrens handoff. If short, finish any safely deferred Tirisfal objectives or kill isolated level-9 to 11 enemies in the fields near Brill. Do not enter the Barrens Harpy circuit below level 12." when level < 12
  label: undead160
  goto "Tirisfal Glades" 65.0 56.4 radius=20 optional
  grind 12
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "GO TO the zeppelin tower southeast of Brill; check the platform guard for the Orgrimmar departure"
  label: undead162
  goto "Tirisfal Glades" 60.6 58.9 radius=20

step "Board the Orgrimmar zeppelin. Stay aboard until Durotar."
  label: undead163
  enter "Durotar"

step "GO TO Orgrimmar from the zeppelin landing; learn the city flight path from Doras."
  label: undead164
  goto "Orgrimmar" 45.2 63.9 radius=20 optional
  taxi "Orgrimmar"

step "FOLLOW the road south to Razor Hill."
  label: undead165
  goto "Durotar" 52.0 43.5 radius=20

step "GO west through Far Watch Post and follow the Gold Road to the Crossroads."
  label: undead166
  goto "The Barrens" 62.0 19.0 radius=20

step "LEARN the Crossroads flight path from Devrak."
  label: undead167
  goto "The Barrens" 51.5 30.3 radius=20 optional
  taxi "Crossroads"

step "SET HEARTH at the Crossroads inn."
  label: undead168
  goto "The Barrens" 52.0 29.9 radius=20 optional
  hearth set="Crossroads"

step "HANDOFF: start Chapter 03 Northern Barrens. The race-aware patch bypasses the Durotar delivery chain; begin at the Crossroads quest pickups."
  label: undead169
  goto "The Barrens" 52.2 31.0 radius=20
]])
