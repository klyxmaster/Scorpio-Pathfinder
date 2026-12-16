ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 235 "The Ashenvale Hunt"
  quest 742 "The Ashenvale Hunt"
  quest 6562 "Trouble in the Deeps"
  quest 98252 "A Void Path"
  quest 6542 "Report to Kadrak"
  quest 1489 "Hamuul Runetotem"
  quest 1490 "Nara Wildmane"
  quest 1491 "Leaders of the Fang"
  quest 6382 "The Ashenvale Hunt"
  quest 98251 "Never Coming Back"
  zone 1456 "Thunder Bluff"
  zone 1413 "The Barrens"
  zone 1440 "Ashenvale"
  quest 2 "Sharptalon's Claw"
  quest 23 "Ursangous's Paw"
  quest 24 "Shadumbra's Head"
  quest 25 "Stonetalon Standstill"
  quest 216 "Between a Rock and a Thistlefur"
  quest 247 "The Hunt Completed"
  quest 824 "Je'neu of the Earthen Ring"
  quest 1195 "The Sacred Flame"
  quest 1918 "The Befouled Element"
  quest 6383 "The Ashenvale Hunt"
  quest 6441 "Satyr Horns"
  quest 6442 "Naga at the Zoram Strand"
  quest 6462 "Troll Charm"
  quest 6482 "Freedom to Ruul"
  quest 6503 "Ashenvale Outrunners"
  quest 6504 "The Lost Pages"
  quest 6541 "Report to Kadrak"
  quest 6543 "The Warsong Reports"
  quest 6544 "Torek's Assault"
  quest 6571 "Warsong Supplies"
  quest 6581 "Warsong Saw Blades"
  quest 6621 "King of the Foulweald"
  quest 6641 "Vorsha the Lasher"

guide h-09-ashenvale
title: Chapter 09: Ashenvale (23-27)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 23-27
version: 13
next: h-10-thousand-needles

step "FLY Crossroads to Thunder Bluff for class training and the Ashenvale-related Sacred Flame quest"
  label: tbtrip
  goto "The Barrens" 51.5 30.3 radius=20 optional
  fly "Thunder Bluff"

step "ACCEPT [The Sacred Flame] from Zangen Stonehoof" when quest 1195 is not completed and quest 1195 is not active and level >= 20
  label: sacredaccept
  goto "Thunder Bluff" 55 51.4 radius=20 optional
  accept 1195

step "TURN IN [Hamuul Runetotem] to Arch Druid Hamuul Runetotem" when quest 1489 is active
  label: cp25_hamuul_turn
  goto "Thunder Bluff" 78.6 28.6 radius=20 optional
  turnin 1489

step "ACCEPT [Nara Wildmane] from Arch Druid Hamuul Runetotem" when level >= 12 and quest 1489 is completed and quest 1490 is not completed and quest 1490 is not active
  label: cp25_nara_accept
  goto "Thunder Bluff" 78.6 28.6 radius=20 optional
  accept 1490

step "TURN IN [Nara Wildmane] to Nara Wildmane on Elder Rise" when quest 1490 is active
  label: cp25_nara_turn
  goto "Thunder Bluff" 75.7 31.6 radius=20 optional
  turnin 1490
  note: SKIP [Leaders of the Fang]: Wailing Caverns dungeon quest.

step "ACCEPT [The Ashenvale Hunt]" when quest 742 is not completed and quest 742 is not active and level >= 20 and quest 235 is not active and quest 235 is not completed and quest 6382 is not active and quest 6382 is not completed and quest 6383 is not active and quest 6383 is not completed
  label: cp27_hunt_tb
  goto "Thunder Bluff" 44.3 58.8 radius=20 optional
  accept 742

step "FLY Thunder Bluff back to the Crossroads"
  label: tbback
  goto "Thunder Bluff" 47 49.8 radius=20 optional
  fly "Crossroads"

step "ACCEPT [Report to Kadrak] from Thork. [from Thork, if offered]" when quest 6541 is not completed and quest 6541 is not active and level >= 17 and quest 6542 is not active and quest 6542 is not completed
  label: book0001
  goto "The Barrens" 51.5 30.9 radius=20 optional
  accept 6541

step "GO TO North from the Crossroads to the Mor'shan Rampart (The Barrens 48.0, 5.0)."
  label: book0002
  goto "The Barrens" 48 5 radius=20

step "TURN IN [Report to Kadrak] to Kadrak." when quest 6541 is active
  label: book0003
  goto "The Barrens" 48.1 5.4 radius=20 optional
  turnin 6541

step "TURN IN [Report to Kadrak]" when quest 6542 is active
  label: cp27_kadrak6542
  goto "The Barrens" 48.1 5.4 radius=20 optional
  turnin 6542

step "ACCEPT [The Warsong Reports] from Kadrak." when quest 6543 is not completed and quest 6543 is not active and level >= 17 and (quest 6541 is completed or quest 6542 is completed)
  label: book0004
  goto "The Barrens" 48.1 5.4 radius=20 optional
  accept 6543

step "RIGHT-CLICK the Bundle of Reports to unpack the three reports before visiting the scouts" when quest 6543 is active and item 16783 >= 1
  label: reportsbundle
  use 16783

step "GO TO North into Ashenvale along the road to Splintertree Post (73.0, 62.0)."
  label: book0005
  goto "Ashenvale" 73 62 radius=20

step "TAKE FP Vhulgra, Splintertree Post (73.3, 61.7)."
  label: book0006
  goto "Ashenvale" 73.3 61.7 radius=20 optional
  taxi "Splintertree Post"

step "SET HEARTH Make Splintertree your home (73.9, 60.6). [innkeeper  -  field-check]"
  label: book0007
  goto "Ashenvale" 73.9 60.6 radius=20
  hearth set="Splintertree Post"

step "ACCEPT [Stonetalon Standstill] from Mastok Wrilehiss." when level >= 23 and quest 25 is not completed and quest 25 is not active
  label: book0010
  goto "Ashenvale" 73.7 60 radius=20 optional
  accept 25

step "ACCEPT [Satyr Horns] from Pixel." when quest 6441 is not completed and quest 6441 is not active
  label: book0011
  goto "Ashenvale" 73.1 61.5 radius=20 optional
  accept 6441

step "TURN IN [The Ashenvale Hunt] from Jorn to Senani Thunderheart." when quest 6382 is active and quest 6382 is complete
  label: cp61_6382_turn
  goto "Ashenvale" 73.8 61.5 radius=20 optional
  turnin 6382

step "TURN IN [The Ashenvale Hunt]" when quest 235 is active
  label: cp27_hunt235_turn
  goto "Ashenvale" 73.8 61.5 radius=20 optional
  turnin 235

step "TURN IN [The Ashenvale Hunt]" when quest 742 is active
  label: cp27_hunt742_turn
  goto "Ashenvale" 73.8 61.5 radius=20 optional
  turnin 742

step "ACCEPT [The Ashenvale Hunt] from Senani Thunderheart" when quest 6383 is not completed and quest 6383 is not active and level >= 20 and (quest 235 is completed or quest 742 is completed or quest 6382 is completed)
  label: hunt
  goto "Ashenvale" 73.8 61.5 radius=20 optional
  accept 6383

step "TURN IN [The Ashenvale Hunt] to Senani Thunderheart" when quest 6383 is active
  label: huntturn
  goto "Ashenvale" 73.8 61.5 radius=20 optional
  turnin 6383

step "ACCEPT [Ashenvale Outrunners] from Kuray'bin." when quest 6503 is not completed and quest 6503 is not active
  label: book0008
  goto "Ashenvale" 71.1 68.1 radius=20 optional
  accept 6503

step "ACCEPT [Warsong Supplies] from Locke Okarr." when level >= 22 and quest 6571 is not completed and quest 6571 is not active
  label: book0012
  optional
  goto "Ashenvale" 71.4 67.6 radius=20 optional
  accept 6571
  note: Carry Warsong Supplies until the scheduled Booty Bay visit; do not make a special intercontinental trip.

step "ACCEPT [The Lost Pages] from Gurda Ragescar." when level >= 23 and quest 6504 is not completed and quest 6504 is not active
  label: book0013
  optional
  goto "Ashenvale" 70 71.2 radius=20 optional
  accept 6504

step "TALK to Warsong Scout for its update and hand over the corresponding report" when quest 6543 is active
  label: book0015
  goto "Ashenvale" 71.0 68.4 radius=20 optional
  complete 6543 objective="Warsong Scout Update"

step "TALK to the patrolling Warsong Outrider along its patrol near the eastern road for the update" when quest 6543 is active
  label: book0017
  goto "Ashenvale" 81.8 53.5 radius=20 optional
  complete 6543 objective="Warsong Outrider Update"
  note: The Outrider patrols; use the report exchange dialogue and keep the update.

step "KILL 9 Ashenvale Outrunner around (73.5, 72.3) for [Ashenvale Outrunners]." when quest 6503 is active
  label: book0014
  goto "Ashenvale" 73.5 72.3 radius=20 optional
  complete 6503
  > KILL 9 Ashenvale Outrunner

step "KILL Sharptalon along its patrol for Sharptalon’s Claw." when level >= 30 and quest 6383 is completed and quest 2 is not active and quest 2 is not completed and item 16305 < 1
  label: hunt2
  goto "Ashenvale" 75.0 70.1 radius=45 optional
  collect 16305 count=1
  note: Pull the named animal alone; follow its nearby patrol if it is not at the pin.

step "USE the trophy to ACCEPT [Sharptalon’s Claw]." when level >= 30 and quest 6383 is completed and quest 2 is not active and quest 2 is not completed and item 16305 >= 1
  label: hunt2_accept
  use 16305
  accept 2

step "ESCORT Torek and his raiders to Silverwing Outpost; defend him through the battle" when quest 6544 is active
  label: torekescort
  optional
  goto "Ashenvale" 68.3 75.3 radius=20 optional
  complete 6544

step "TURN IN [Ashenvale Outrunners] to Kuray'bin." when (quest 6503 is active) and quest 6503 is complete
  label: book0029
  goto "Ashenvale" 71.1 68.1 radius=20 optional
  turnin 6503

step "TURN IN [Torek's Assault] to Ertog Ragetusk." when (quest 6544 is active and quest 6544 is complete) and quest 6544 is complete
  label: book0031
  goto "Ashenvale" 73 62.5 radius=20 optional
  turnin 6544

step "KILL Foulweald Warrior / Foulweald Totemic / Foulweald Den Watcher around (53.5, 62.7) until you have 1 Logging Rope for [Warsong Supplies]." when quest 6571 is active
  label: book0021
  goto "Ashenvale" 53.5 62.7 radius=20 optional
  complete 6571 objective=4

step "Complete Stonetalon Standstill" when quest 25 is active and quest 25 is not complete
  label: grouped_book0022
  goto "Ashenvale" 49 70.4 radius=20 optional when quest 25 is active
  complete 25 objective=1 when quest 25 is active
  > KILL 12 Befouled Water Elementals
  note: Hunt the shores of Mystral Lake and avoid the Alliance outpost.

step "KILL Tideress at Mystral Lake for the Befouled Water Globe if it is safe and present." when level >= 23 and (quest 25 is active or quest 25 is completed) and quest 1918 is not active and quest 1918 is not completed and item 16408 < 1
  label: cp61_tideress
  optional
  goto "Ashenvale" 49 70.4 radius=20 optional
  collect 16408 count=1
  note: Search around the island and underwater. The globe drops only after accepting Stonetalon Standstill.

step "USE Befouled Water Globe to accept The Befouled Element before turning in Stonetalon Standstill" when level >= 23 and quest 1918 is not completed and quest 1918 is not active and item 16408 >= 1
  label: book0028
  goto "Ashenvale" 49 70.4 radius=20 optional
  use 16408
  accept 1918

step "ACCEPT [Never Coming Back] from Va'xug Firefure." when game is forever and quest 98251 is not completed and quest 98251 is not active and level >= 18
  label: forever98251accept
  goto "Ashenvale" 40.5 61.4 radius=20 optional
  accept 98251

step "KILL Ursangous along its patrol for Ursangous’s Paw." when level >= 22 and quest 6383 is completed and quest 23 is not active and quest 23 is not completed and item 16303 < 1
  label: hunt23
  goto "Ashenvale" 39.8 65.2 radius=45 optional
  collect 16303 count=1
  note: Pull the named animal alone; follow its nearby patrol if it is not at the pin.

step "USE the trophy to ACCEPT [Ursangous’s Paw]." when level >= 22 and quest 6383 is completed and quest 23 is not active and quest 23 is not completed and item 16303 >= 1
  label: hunt23_accept
  use 16303
  accept 23

step "KILL Shadumbra along its patrol for Shadumbra’s Head." when level >= 25 and quest 6383 is completed and quest 24 is not active and quest 24 is not completed and item 16304 < 1
  label: hunt24
  goto "Ashenvale" 57.5 56.0 radius=45 optional
  collect 16304 count=1
  note: Pull the named animal alone; follow its nearby patrol if it is not at the pin.

step "USE the trophy to ACCEPT [Shadumbra’s Head]." when level >= 25 and quest 6383 is completed and quest 24 is not active and quest 24 is not completed and item 16304 >= 1
  label: hunt24_accept
  use 16304
  accept 24

step "KILL 6 Shadowhorn Stags and 6 Ashenvale Bears for [Never Coming Back]." when game is forever and quest 98251 is active and quest 98251 is not complete
  label: forever98251complete
  goto "Ashenvale" 52.6 54.5 radius=25 optional
  goto "Ashenvale" 53.8 53.8 radius=25 optional
  complete 98251 objective=1
  > Kill 6 Shadowhorn Stags
  complete 98251 objective=2
  > Kill 6 Ashenvale Bears
  note: Both spawn across central Ashenvale; the densest overlap is 52-56, 50-55, on the way to the vial step. Stags also roam the south around 39.5 70.3.

step "KILL Laughing Sisters around Raynewood Retreat until Etched Phial drops" when quest 1195 is active and quest 1195 is not complete and item 5867 < 1
  label: vial
  goto "Ashenvale" 59 56.1 radius=20 optional
  collect 5867 count=1

step "LOOT 1 Warsong Oil from Warsong Oil around (66.6, 56.8) for [Warsong Supplies]." when quest 6571 is active
  label: book0020
  goto "Ashenvale" 66.6 56.8 radius=20 optional
  complete 6571 objective=3

step "KILL Felmusk Rogue / Felmusk Shadowstalker / Felmusk Satyr around (67.0, 55.3) until you have 16 Satyr Horns for [Satyr Horns]." when quest 6441 is active
  label: book0023
  goto "Ashenvale" 67 55.3 radius=20 optional
  complete 6441
  > KILL Felmusk Rogue / Felmusk Shadowstalker / Felmusk Satyr until you have 16 Satyr Horns

step "USE the Etched Phial at the moonwell; keep Filled Etched Phial for Thunder Bluff in Chapter 10" when quest 1195 is active and quest 1195 is not complete
  label: fillvial
  goto "Ashenvale" 60.2 72.9 radius=20 optional
  use 5867
  complete 1195

step "TURN IN [Stonetalon Standstill] to Mastok Wrilehiss." when (quest 25 is active) and quest 25 is complete
  label: book0032
  goto "Ashenvale" 73.7 60 radius=20 optional
  turnin 25

step "TURN IN [The Befouled Element] to Mastok Wrilehiss. [IF DROPPED]" when quest 1918 is active
  label: book0036
  goto "Ashenvale" 73.7 60 radius=20 optional
  turnin 1918

step "ACCEPT [Je'neu of the Earthen Ring] from Mastok Wrilehiss. [IF DROPPED  -  carry to Je'neu at Zoram'gar]" when (quest 824 is not completed and quest 824 is not active) and quest 1918 is completed
  label: book0037
  goto "Ashenvale" 73.7 60 radius=20 optional
  accept 824

step "OBTAIN a Deadly Blunderbuss from an engineer or auction house and exchange it with Pixel for Warsong Saw Blades; if unavailable carry this quest" when quest 6571 is active
  label: book0018
  goto "Ashenvale" 73.1 61.5 radius=20
  optional

step "ACCEPT [Warsong Saw Blades] from Pixel" when quest 6571 is active and quest 6581 is not completed and quest 6581 is not active
  label: pixelaccept
  goto "Ashenvale" 73.1 61.5 radius=20 optional
  optional
  accept 6581

step "TURN IN [Warsong Saw Blades] to Pixel" when quest 6581 is active
  label: pixel
  goto "Ashenvale" 73.1 61.5 radius=20 optional
  optional
  turnin 6581

step "TURN IN [Satyr Horns] to Pixel." when (quest 6441 is active) and quest 6441 is complete
  label: book0033
  goto "Ashenvale" 73.1 61.5 radius=20 optional
  turnin 6441

step "TURN IN [Sharptalon's Claw] to Senani Thunderheart" when quest 2 is active
  label: huntturn2
  goto "Ashenvale" 73.8 61.5 radius=20 optional
  turnin 2

step "TURN IN [Ursangous's Paw] to Senani Thunderheart" when quest 23 is active
  label: huntturn23
  goto "Ashenvale" 73.8 61.5 radius=20 optional
  turnin 23

step "TURN IN [Shadumbra's Head] to Senani Thunderheart" when quest 24 is active
  label: huntturn24
  goto "Ashenvale" 73.8 61.5 radius=20 optional
  turnin 24

step "ACCEPT [The Hunt Completed] from Senani Thunderheart" when quest 2 is completed and quest 23 is completed and quest 24 is completed and quest 247 is not completed and quest 247 is not active
  label: huntcomplete
  goto "Ashenvale" 73.8 61.5 radius=20 optional
  accept 247

step "TURN IN [The Hunt Completed] to Senani Thunderheart" when quest 247 is active
  label: huntreward
  goto "Ashenvale" 73.8 61.5 radius=20 optional
  turnin 247

step "ACCEPT [Stonetalon Standstill] from Mastok Wrilehiss." when level >= 23 and quest 25 is not completed and quest 25 is not active
  label: cp61_standstill_east
  goto "Ashenvale" 73.7 60 radius=20 optional
  accept 25

step "Complete Stonetalon Standstill" when quest 25 is active and quest 25 is not complete
  label: cp61_standstill_east_obj
  goto "Ashenvale" 49 70.4 radius=20 optional when quest 25 is active
  complete 25 objective=1 when quest 25 is active
  > KILL 12 Befouled Water Elementals
  note: Hunt the shores of Mystral Lake and avoid the Alliance outpost.

step "KILL Tideress at Mystral Lake for the Befouled Water Globe if it is safe and present." when level >= 23 and quest 25 is active and quest 1918 is not active and quest 1918 is not completed and item 16408 < 1
  label: cp61_tideress_east
  optional
  goto "Ashenvale" 49 70.4 radius=20 optional
  collect 16408 count=1
  note: Search around the island and underwater. The globe drops only after accepting Stonetalon Standstill.

step "USE Befouled Water Globe to accept The Befouled Element before turning in Stonetalon Standstill" when level >= 23 and quest 1918 is not completed and quest 1918 is not active and item 16408 >= 1
  label: cp61_globe_east
  goto "Ashenvale" 49 70.4 radius=20 optional
  use 16408
  accept 1918

step "TURN IN [Stonetalon Standstill] to Mastok Wrilehiss." when (quest 25 is active) and quest 25 is complete
  label: cp61_standstill_east_turn
  goto "Ashenvale" 73.7 60 radius=20 optional
  turnin 25

step "TURN IN [The Befouled Element] to Mastok Wrilehiss. [IF DROPPED]" when quest 1918 is active
  label: cp61_befouled_east_turn
  goto "Ashenvale" 73.7 60 radius=20 optional
  turnin 1918

step "ACCEPT [Je'neu of the Earthen Ring] from Mastok Wrilehiss. [IF DROPPED  -  carry to Je'neu at Zoram'gar]" when (quest 824 is not completed and quest 824 is not active) and quest 1918 is completed
  label: cp61_jeneu_east_accept
  goto "Ashenvale" 73.7 60 radius=20 optional
  accept 824

step "ACCEPT [Warsong Supplies] from Locke Okarr." when level >= 22 and quest 6571 is not completed and quest 6571 is not active
  label: cp61_supplies_east
  optional
  goto "Ashenvale" 71.4 67.6 radius=20 optional
  accept 6571
  note: Carry Warsong Supplies until the scheduled Booty Bay visit; do not make a special intercontinental trip.

step "ACCEPT [The Lost Pages] from Gurda Ragescar." when level >= 23 and quest 6504 is not completed and quest 6504 is not active
  label: cp61_pages_east
  optional
  goto "Ashenvale" 70 71.2 radius=20 optional
  accept 6504

step "ASSEMBLE Shredder Operating Manual Chapter 1 from its four numbered pages when all are in your bags; gather pages from normal mobs while doing other quests" when quest 6504 is active
  label: book0024
  optional
  collect 16642 count=1 for=6504

step "ASSEMBLE Shredder Operating Manual Chapter 2 from its four numbered pages when all are in your bags; gather pages from normal mobs while doing other quests" when quest 6504 is active
  label: book0025
  optional
  collect 16643 count=1 for=6504

step "ASSEMBLE Shredder Operating Manual Chapter 3 from its four numbered pages when all are in your bags; gather pages from normal mobs while doing other quests" when quest 6504 is active
  label: book0026
  optional
  collect 16644 count=1 for=6504

step "TURN IN Warsong Supplies only if all four items are collected; otherwise retain for Booty Bay" when quest 6571 is active and quest 6571 is complete
  label: book0034
  goto "Ashenvale" 71.4 67.6 radius=20 optional
  turnin 6571

step "TURN IN The Lost Pages only when all three assembled chapters are in your bags; otherwise carry for the next Ashenvale visit" when (quest 6504 is active) and quest 6504 is complete
  label: book0035
  goto "Ashenvale" 70 71.2 radius=20 optional
  turnin 6504

step "FLY Splintertree Post  to  Zoram'gar Outpost (73.3, 61.7). [if known; otherwise run west along the southern road]" when taxi "Zoram'gar Outpost" is known and (game is classic or ((quest 98251 is not active or quest 98251 is not complete) and quest 98252 is not active and (quest 98251 is not completed or quest 98252 is completed)))
  label: book0038
  goto "Ashenvale" 73.3 61.7 radius=20 optional
  fly "Zoram'gar Outpost"

step "TURN IN [Never Coming Back] to Va'xug Firefure on the way west to Zoram'gar." when game is forever and quest 98251 is active and quest 98251 is complete
  label: forever98251turnin
  goto "Ashenvale" 40.5 61.4 radius=20 optional
  turnin 98251

step "ACCEPT [A Void Path]" when quest 98252 is not completed and quest 98252 is not active and game is forever and level >= 18 and quest 98251 is completed
  label: cp27_void_accept
  goto "Ashenvale" 40.5 61.4 radius=20 optional
  accept 98252

step "Guide Va'xug's Eye of Kilrogg from the ravine to the main road; finish within four minutes" when game is forever and quest 98252 is active and quest 98252 is not complete
  label: cp27_void_obj
  complete 98252
  note: Control the Eye instead of walking the character to the destination. Guide it toward the road around 38.3, 58.4. If the channel fails, return to Va'xug and retry.

step "TURN IN [A Void Path]" when quest 98252 is active and game is forever and quest 98252 is complete
  label: cp27_void_turn
  goto "Ashenvale" 38.3 58.4 radius=20 optional
  turnin 98252

step "TAKE FP Andruk, Zoram'gar Outpost (12.2, 33.8)."
  label: book0039
  goto "Ashenvale" 12.2 33.8 radius=20 optional
  taxi "Zoram'gar Outpost"
  note: On foot, follow the southern road west around Astranaar, then turn northwest for the coast.

step "ACCEPT [Naga at the Zoram Strand] from Marukai." when quest 6442 is not completed and quest 6442 is not active
  label: book0040
  goto "Ashenvale" 11.7 34.9 radius=20 optional
  accept 6442
  note: SKIP [Vorsha the Lasher]: optional escort and ambushes.

step "ACCEPT [Between a Rock and a Thistlefur] from Karang Amakkar." when quest 216 is not completed and quest 216 is not active
  label: book0042
  goto "Ashenvale" 11.9 34.5 radius=20 optional
  accept 216

step "ACCEPT [Troll Charm] from Mitsuwa." when quest 6462 is not completed and quest 6462 is not active
  label: book0043
  goto "Ashenvale" 11.6 34.9 radius=20 optional
  accept 6462

step "TURN IN [Je'neu of the Earthen Ring] to Je'neu Sancrea. [IF CARRIED]" when quest 824 is active
  label: book0044
  goto "Ashenvale" 11.6 34.3 radius=20 optional
  turnin 824

step "TURN IN [Trouble in the Deeps]" when quest 6562 is active
  label: cp27_deeps_turn
  goto "Ashenvale" 11.6 34.3 radius=20 optional
  turnin 6562
  note: SKIP [The Essence of Aku'Mai]: dungeon follow-up.

step "TALK to Warsong Runner at Zoram'gar for the report update" when quest 6543 is active
  label: book0016
  goto "Ashenvale" 12.2 34.2 radius=20 optional
  complete 6543 objective="Warsong Runner Update"

step "KILL Wrathtail Wave Rider / Wrathtail Sorceress / Wrathtail Razortail around (14.3, 20.2) until you have 20 Wrathtail Head for [Naga at the Zoram Strand]." when quest 6442 is active
  label: book0046
  goto "Ashenvale" 14.3 20.2 radius=20 optional
  complete 6442
  > KILL Wrathtail Wave Rider / Wrathtail Sorceress / Wrathtail Razortail until you have 20 Wrathtail Head

step "FOLLOW Muglash to the brazier, extinguish it when prompted, defend him from waves and defeat Vorsha" when quest 6641 is active
  label: vorshaescort
  goto "Ashenvale" 12.1 34.6 radius=20 optional
  optional
  complete 6641

step "Between a Rock and a Thistlefur and nearby quests" when (quest 216 is active) or (quest 6462 is active)
  label: grouped_book0047
  goto "Ashenvale" 35.8 36.7 radius=20 optional when quest 216 is active
  complete 216 objective=1 when game is classic and quest 216 is active
  > KILL 8 Thistlefur Avengers
  complete 216 objective=2 when game is classic and quest 216 is active
  > KILL 8 Thistlefur Shamans
  complete 216 objective=1 when game is forever and quest 216 is active
  > KILL 12 Thistlefur Avengers
  complete 216 objective=2 when game is forever and quest 216 is active
  > KILL 12 Thistlefur Shamans
  note: Pull isolated furbolgs; shamans flee toward allies at low health.
  goto "Ashenvale" 35.1 37.3 radius=20 optional when quest 216 is active
  goto "Ashenvale" 41 33.6 radius=20 optional when quest 6462 is active
  complete 6462 when quest 6462 is active
  > LOOT 8 Troll Charm from Troll Chest
  note: SKIP [Freedom to Ruul]: optional escort and ambushes.

step "ESCORT Ruul from his cage to safety; wait for quest credit" when quest 6482 is active
  label: ruulescort
  optional
  goto "Ashenvale" 41.5 34.5 radius=20 optional
  complete 6482

step "TURN IN [Naga at the Zoram Strand] to Marukai." when (quest 6442 is active) and quest 6442 is complete
  label: book0050
  goto "Ashenvale" 11.7 34.9 radius=20 optional
  turnin 6442

step "TURN IN [Vorsha the Lasher] to Warsong Runner." when (quest 6641 is active) and quest 6641 is complete
  label: book0051
  goto "Ashenvale" 12.2 34.2 radius=20 optional
  turnin 6641

step "TURN IN [Between a Rock and a Thistlefur] to Karang Amakkar." when (quest 216 is active) and quest 216 is complete
  label: book0052
  goto "Ashenvale" 11.9 34.5 radius=20 optional
  turnin 216
  note: SKIP [King of the Foulweald]: scripted group defense; optional if safe with assistance.

step "TURN IN [Troll Charm] to Mitsuwa." when (quest 6462 is active) and quest 6462 is complete
  label: book0054
  goto "Ashenvale" 11.6 34.9 radius=20 optional
  turnin 6462

step "ACCEPT [King of the Foulweald] from Karang Amakkar." when quest 216 is completed and quest 6621 is not completed and quest 6621 is not active and level >= 21
  label: book0053
  optional
  goto "Ashenvale" 11.9 34.5 radius=20 optional
  accept 6621

step "USE Karang's Banner at the Foulweald Totem Mound to start the event, defend against attackers and kill Chief Murgut; loot Murgut's Totem" when quest 6621 is active
  label: book0055
  optional
  goto "Ashenvale" 56.4 63.5 radius=20 optional
  use 16972
  complete 6621

step "TURN IN [King of the Foulweald] to Karang Amakkar." when (quest 6621 is active) and quest 6621 is complete
  label: book0057
  optional
  goto "Ashenvale" 11.9 34.5 radius=20 optional
  turnin 6621

step "TURN IN [Freedom to Ruul] to Yama Snowhoof. [Yama Snowhoof  -  on your next stop at Splintertree, or carry]" when (quest 6482 is active and quest 6482 is complete) and quest 6482 is complete
  label: book0056
  goto "Ashenvale" 74.1 60.9 radius=20 optional
  turnin 6482

step "TURN IN [The Warsong Reports] to Kadrak. [turn in at Kadrak on your way back south, or carry]" when quest 6543 is active and quest 6543 is complete
  label: book0030
  goto "The Barrens" 48.1 5.4 radius=20 optional
  turnin 6543

step "Return to Splintertree Post by road if Stonetalon Standstill became available after the western Ashenvale quests." when level >= 23 and quest 25 is not completed and quest 25 is not active
  label: cp61_standstill_late_road
  goto "Ashenvale" 73.3 61.7 radius=20
  note: Follow the road north from Mor'shan Rampart and east to Splintertree.

step "ACCEPT [Stonetalon Standstill] from Mastok Wrilehiss." when level >= 23 and quest 25 is not completed and quest 25 is not active
  label: cp61_standstill_late
  goto "Ashenvale" 73.7 60 radius=20 optional
  accept 25

step "Complete Stonetalon Standstill" when quest 25 is active and quest 25 is not complete
  label: cp61_standstill_late_obj
  goto "Ashenvale" 49 70.4 radius=20 optional when quest 25 is active
  complete 25 objective=1 when quest 25 is active
  > KILL 12 Befouled Water Elementals
  note: Hunt the shores of Mystral Lake and avoid the Alliance outpost.

step "KILL Tideress at Mystral Lake for the Befouled Water Globe if it is safe and present." when level >= 23 and quest 25 is active and quest 1918 is not active and quest 1918 is not completed and item 16408 < 1
  label: cp61_tideress_late
  optional
  goto "Ashenvale" 49 70.4 radius=20 optional
  collect 16408 count=1
  note: Search around the island and underwater. The globe drops only after accepting Stonetalon Standstill.

step "USE Befouled Water Globe to accept The Befouled Element before turning in Stonetalon Standstill" when level >= 23 and quest 1918 is not completed and quest 1918 is not active and item 16408 >= 1
  label: cp61_globe_late
  goto "Ashenvale" 49 70.4 radius=20 optional
  use 16408
  accept 1918

step "TURN IN [Stonetalon Standstill] to Mastok Wrilehiss." when (quest 25 is active) and quest 25 is complete
  label: cp61_standstill_late_turn
  goto "Ashenvale" 73.7 60 radius=20 optional
  turnin 25

step "TURN IN [The Befouled Element] to Mastok Wrilehiss. [IF DROPPED]" when quest 1918 is active
  label: cp61_befouled_late_turn
  goto "Ashenvale" 73.7 60 radius=20 optional
  turnin 1918

step "ACCEPT [Je'neu of the Earthen Ring] from Mastok Wrilehiss. [IF DROPPED  -  carry to Je'neu at Zoram'gar]" when (quest 824 is not completed and quest 824 is not active) and quest 1918 is completed
  label: cp61_jeneu_late_accept
  goto "Ashenvale" 73.7 60 radius=20 optional
  accept 824

step "FLY to Zoram'gar Outpost to deliver Je'neu's message if picked up late." when quest 824 is active
  label: cp61_jeneu_late_fly
  goto "Ashenvale" 73.3 61.7 radius=20 optional
  fly "Zoram'gar Outpost"

step "TURN IN [Je'neu of the Earthen Ring] to Je'neu Sancrea. [IF CARRIED]" when quest 824 is active
  label: cp61_jeneu_late_turn
  goto "Ashenvale" 11.6 34.3 radius=20 optional
  turnin 824

step "FLY from Zoram'gar to the Crossroads after the late delivery." when zone is "Ashenvale" and subzone is "Zoram'gar Outpost"
  label: cp61_standstill_late_exit_zoram
  goto "Ashenvale" 12.2 33.8 radius=20 optional
  fly "Crossroads"

step "FLY from Splintertree to the Crossroads after the late Ashenvale circuit." when zone is "Ashenvale"
  label: cp61_standstill_late_exit
  goto "Ashenvale" 73.3 61.7 radius=20 optional
  fly "Crossroads"

step "Carry the remaining Stonetalon Standstill circuit to Chapter 12 if still below level 23." when quest 25 is not completed and level < 23
  label: cp61_standstill_deferred
  note: Pathfinder will recover it on the scheduled Raynewood visit; continue to Thousand Needles.

]])
