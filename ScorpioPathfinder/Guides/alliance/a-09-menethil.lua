ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1432 "Loch Modan"
  zone 1439 "Darkshore"
  zone 1437 "Wetlands"
  quest 468 "Report to Mountaineer Rockgar"
  quest 455 "The Algaz Gauntlet"
  item 279821 "Khaz Modan Timber"
  item 279822 "Khaz Modan Iron"
  quest 98197 "Spoils of War"
  quest 98459 "A Lack of Virtue"

guide a-09-menethil
title: Chapter 09: Dun Algaz to Menethil Harbor (Level 20)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 20-20
version: 9
next: a-10-darkshore

step "Reach level 19 before starting the Dun Algaz quests." when game is classic and level < 19 and quest 455 is not active and quest 455 is not completed
  label: spf09_level19
  grind 19
  note: Finish any remaining solo quests around Thelsamar before leaving town.

step "ACCEPT [Report to Mountaineer Rockgar] from Mountaineer Kadrell. [MIN LEVEL 19]" when level >= 19 and quest 468 is not completed and quest 468 is not active and quest 455 is not active and quest 455 is not completed
  label: book0417
  goto "Loch Modan" 32.7 49.7 radius=20 optional
  note: Circuit 1 | Thelsamar to Algaz Station and Menethil. Minimum level 19 for the gauntlet chain.
  accept 468

step "TURN IN [Report to Mountaineer Rockgar] to Mountaineer Rockgar." when quest 468 is active and quest 468 is complete
  label: book0418
  goto "Loch Modan" 25.4 10.4 radius=20 optional
  turnin 468

step "ACCEPT [The Algaz Gauntlet] from Mountaineer Rockgar." when level >= 19 and quest 455 is not completed and quest 455 is not active and quest 468 is completed
  label: book0419
  goto "Loch Modan" 25.4 10.4 radius=20 optional
  accept 455

step "Complete The Algaz Gauntlet" when (quest 455 is active)
  label: grouped_book0420
  goto "Wetlands" 47.8 75.8 radius=20 optional when quest 455 is active
  complete 455 objective=1 when quest 455 is active
  > KILL 8 Dragonmaw Scout
  goto "Wetlands" 47.5 75.5 radius=20 optional when quest 455 is active
  complete 455 objective=2 when quest 455 is active
  > KILL 6 Dragonmaw Grunt

step "Follow the tunnels through Dun Algaz until you receive traversal credit." when quest 455 is active and quest 455 is not complete
  label: do4553
  goto "Wetlands" 53.7 70.3 radius=20 optional
  complete 455 objective=3
  note: Finish the scouts and grunts before leaving the pass. Stay on the tunnel road until traversal credit appears.

step "Follow the north road from Loch Modan through Dun Algaz into the Wetlands." when zone is "Loch Modan"
  label: cp05_enter_wetlands
  goto "Loch Modan" 25.4 10.4 radius=20 optional
  enter "Wetlands"
  note: Follow the tunnel road. Forever: if you are below level 19, the Dun Algaz quest chain is recovered during Chapter 14; do not stop to grind here.

step "Leave the Dun Algaz exit and follow the road north." when zone is "Wetlands"
  label: spf09_road_north
  goto "Wetlands" 54.39 72.04 radius=20
  goto "Wetlands" 57.71 69.11 radius=20
  goto "Wetlands" 57.88 61.70 radius=20
  note: Stay on the road. The mobs on either side are higher level than you at 20.

step "Continue north, then take the westbound road at the fork." when zone is "Wetlands"
  label: spf09_road_fork
  goto "Wetlands" 56.26 52.75 radius=20
  goto "Wetlands" 49.79 39.21 radius=20

step "Follow the road west toward Menethil Harbor." when zone is "Wetlands"
  label: spf09_road_west
  goto "Wetlands" 37.35 36.79 radius=20
  goto "Wetlands" 32.16 39.21 radius=20
  goto "Wetlands" 23.13 43.43 radius=20
  goto "Wetlands" 14.44 45.60 radius=20
  goto "Wetlands" 11.29 53.52 radius=20

step "Enter Menethil Keep and find Valstag Ironjaw."
  label: book0422
  goto "Wetlands" 10.0 56.8 radius=20
  note: Valstag is inside the keep.

step "TURN IN [The Algaz Gauntlet] to Valstag Ironjaw inside Menethil Keep." when (quest 455 is active) and quest 455 is complete
  label: book0423
  goto "Wetlands" 10.0 56.8 radius=20 optional
  turnin 455

step "ACCEPT [Spoils of War] from Valstag Ironjaw." when (game is forever and quest 98197 is not completed and quest 98197 is not active) and level >= 18
  label: spf14_98197_accept
  goto "Wetlands" 10.1 56.9 radius=20 optional
  accept 98197

step "TAKE FP Shellei Brondir, Menethil Harbor (9.6, 59.6)." when taxi "Menethil Harbor" is not known
  label: book0424
  goto "Wetlands" 9.6 59.6 radius=20 optional
  taxi "Menethil Harbor"

step "TURN IN [A Lack of Virtue] to Bart Tidewater." when game is forever and quest 98459 is active and quest 98459 is complete
  label: give98459
  goto "Wetlands" 9.36 58.79 radius=20 optional
  turnin 98459

step "COLLECT 6 Khaz Modan Timber and 30 Khaz Modan Iron around Menethil Harbor for [Spoils of War]." when game is forever and quest 98197 is active and quest 98197 is not complete
  label: spf14_98197_collect
  goto "Wetlands" 7.3 62.8 radius=20 optional
  goto "Wetlands" 3.9 59.8 radius=20 optional
  goto "Wetlands" 4.0 55.2 radius=20 optional
  goto "Wetlands" 11.4 53.0 radius=20 optional
  collect 279821 count=6 for=98197
  > COLLECT 6 Khaz Modan Timber
  collect 279822 count=30 for=98197
  > COLLECT 30 Khaz Modan Iron
  note: The timber and iron piles lie along the Menethil docks and the town edge (server data: 24 timber and 31 iron spawns). Gather any that are short before returning to Valstag.

step "TURN IN [Spoils of War] to Valstag Ironjaw." when game is forever and quest 98197 is active and quest 98197 is complete
  label: spf14_98197_turnin
  goto "Wetlands" 10.1 56.9 radius=20 optional
  turnin 98197

step "TAKE BOAT from the northern Menethil dock to Auberdine (4.5, 56.7)."
  label: book0425
  goto "Wetlands" 4.5 56.7 radius=20
  note: Forever: this ship stops at Southshore before Auberdine; stay aboard until Darkshore. Classic: the northern dock ship goes directly to Auberdine. Do not take the southern Theramore ship.

step "Stay aboard until Darkshore. Disembark at Auberdine."
  label: arrive09
  enter "Darkshore"
]])
