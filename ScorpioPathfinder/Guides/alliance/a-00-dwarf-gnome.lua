ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97263 "Your Package Has Arrived"
  quest 6661 "Deeprun Rat Roundup"
  quest 6662 "Me Brother, Nipsy"
  item 17117 "Rat Catcher's Flute"
  quest 403 "Guarded Thunderbrew Barrel"
  quest 308 "Distracting Jarven"
  item 2686 "Thunder Ale"
  quest 2039 "Find Bingles"
  quest 98326 "Frosthowl"
  quest 99162 "Treacherous Cold"
  quest 99161 "Rime's Wrath"
  quest 99160 "Rime's Wrath"
  quest 99159 "Finding Warmth"
  quest 99158 "Dawn in the Mountains"
  zone 1426 "Dun Morogh"
  zone 1432 "Loch Modan"
  zone 1455 "Ironforge"
  zone 1453 "Stormwind City"
  zone 1429 "Elwynn Forest"
  quest 170 "A New Threat"
  quest 179 "Dwarven Outfitters"
  quest 182 "The Troll Cave"
  quest 183 "The Boar Hunter"
  quest 218 "The Stolen Journal"
  quest 224 "In Defense of the King's Lands"
  quest 233 "Coldridge Valley Mail Delivery"
  quest 234 "Coldridge Valley Mail Delivery"
  quest 267 "The Trogg Threat"
  quest 282 "Senir's Observations"
  quest 287 "Frostmane Hold"
  quest 291 "The Reports"
  quest 307 "Filthy Paws"
  quest 310 "Bitter Rivals"
  quest 311 "Return to Marleth"
  quest 312 "Tundra MacGrann's Stolen Stash"
  quest 313 "The Grizzled Den"
  quest 314 "Protecting the Herd"
  quest 315 "The Perfect Stout"
  quest 317 "Stocking Jetsteam"
  quest 318 "Evershine"
  quest 319 "A Favor for Evershine"
  quest 320 "Return to Bellowfiz"
  quest 400 "Tools for Steelgrill"
  quest 412 "Operation Recombobulation"
  quest 413 "Shimmer Stout"
  quest 414 "Stout to Kadrell"
  quest 416 "Rat Catching"
  quest 417 "A Pilot's Revenge"
  quest 418 "Thelsamar Blood Sausages"
  quest 419 "The Lost Pilot"
  quest 420 "Senir's Observations"
  quest 432 "Those Blasted Troggs!"
  quest 433 "The Public Servant"
  quest 1338 "Stormpike's Order"
  quest 1339 "Mountaineer Stormpike's Task"
  quest 2160 "Supplies to Tannok"
  quest 3361 "A Refugee's Quandary"
  item 10438 "Felix's Box"
  item 16313 "Felix's Chest"
  item 16314 "Felix's Bucket of Bolts"
  quest 3364 "Scalding Mornbrew Delivery"
  quest 3365 "Bring Back the Mug"
  quest 5541 "Ammo for Rumbleshot"
  quest 6387 "Honor Students"
  quest 6388 "Gryth Thurden"
  quest 6391 "Ride to Ironforge"
  quest 6392 "Return to Brock"
  quest 98322 "Secure the Mountain"
  quest 98321 "Flintfire's Shipment"
  quest 98319 "Secure the Mountain"
  quest 98323 "Secure the Mountain"
  quest 384 "Beer Basted Boar Ribs"
  item 2886 "Crag Boar Rib"
  item 2894 "Rhapsody Malt"
  quest 97277 "Grund and Gozwin"
  quest 96628 "The Adventurer"
  quest 96608 "The Great Outdoors"
  quest 96408 "A Visitor to Dun Morogh"
  quest 96392 "Farsen's Watch"
  quest 96390 "Nip 'Em in the Bud"
  quest 96391 "Underground Map"
  quest 95212 "Never Saddle on Quality"
  quest 95213 "Stolen Blasting Powder"
  quest 95214 "Stolen Blasting Powder"
  item 274268 "Dark Iron Map"
  item 267414 "Pristine Leopard Pelt"

guide a-00-dwarf-gnome
title: Chapter 00: Dwarf & Gnome: Dun Morogh (1-12)
group: Scorpio Starting
games: classic, forever
faction: alliance
races: dwarf, gnome
levels: 1-12
version: 14
next: a-05-westfall

step "ACCEPT [Dwarven Outfitters] from Sten Stoutarm" when quest 179 is not completed and quest 179 is not active
  label: dwarf001
  note: 01 | Anvilmar and eastern Coldridge Valley
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  accept 179

step "KILL Ragged Young Wolves for 8 Tough Wolf Meat for [Dwarven Outfitters]" when quest 179 is active
  label: dwarf003
  goto "Dun Morogh" 28.8 73.9 radius=20 optional
  complete 179

step "TURN IN [Dwarven Outfitters] to Sten Stoutarm" when quest 179 is active
  label: dwarf004
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  turnin 179

step "ACCEPT [Coldridge Valley Mail Delivery] from Sten Stoutarm" when (quest 233 is not completed and quest 233 is not active) and quest 179 is completed
  label: dwarf002
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  accept 233
  note: SKIP class quests [Simple Rune], [Consecrated Rune], [Etched Rune], [Encrypted Rune], [Hallowed Rune], [Simple Memorandum], [Encrypted Memorandum], [Glyphic Memorandum], [Tainted Memorandum], [Hallowed Memorandum], [Archaic Rune]. Use the separate class guide if desired.

step "ACCEPT [A New Threat] from Balir Frosthammer" when (quest 170 is not completed and quest 170 is not active) and quest 179 is completed
  label: dwarf005
  goto "Dun Morogh" 29.7 71.3 radius=20 optional
  accept 170

step "Complete A New Threat" when (quest 170 is active)
  label: grouped_dwarf007
  goto "Dun Morogh" 29.8 75.3 radius=20 optional when quest 170 is active
  complete 170 objective=1 when quest 170 is active
  > Kill 6 Rockjaw Troggs.
  goto "Dun Morogh" 26.2 74.2 radius=20 optional when quest 170 is active
  complete 170 objective=2 when quest 170 is active
  > Kill 6 Burly Rockjaw Troggs.

step "TURN IN [A New Threat] to Balir Frosthammer" when quest 170 is active
  label: dwarf009
  goto "Dun Morogh" 29.7 71.3 radius=20 optional
  turnin 170

step "ACCEPT [A Refugee's Quandary] from Felix Whindlebolt" when level >= 3 and quest 3361 is not completed and quest 3361 is not active
  label: dwarf011
  goto "Dun Morogh" 28.5 67.6 radius=20 optional
  accept 3361

step "TURN IN [Coldridge Valley Mail Delivery] to Talin Keeneye" when quest 233 is active
  label: dwarf012
  note: 02 | Western valley, mail and refugee supplies
  goto "Dun Morogh" 22.6 71.4 radius=20 optional
  turnin 233

step "ACCEPT [Coldridge Valley Mail Delivery] from Talin Keeneye" when (quest 234 is not completed and quest 234 is not active) and quest 233 is completed
  label: dwarf013
  goto "Dun Morogh" 22.6 71.4 radius=20 optional
  accept 234

step "ACCEPT [The Boar Hunter] from Talin Keeneye" when quest 183 is not completed and quest 183 is not active
  label: dwarf014
  goto "Dun Morogh" 22.6 71.4 radius=20 optional
  accept 183

step "KILL 12 Small Crag Boars for [The Boar Hunter]" when quest 183 is active
  label: dwarf015
  goto "Dun Morogh" 22.2 71.4 radius=20 optional
  complete 183

step "TURN IN [The Boar Hunter] to Talin Keeneye" when quest 183 is active
  label: dwarf017
  goto "Dun Morogh" 22.6 71.4 radius=20 optional
  turnin 183

step "LEVEL CHECK: reach level 3 after the mail and boar rewards, only if still short." when level < 3
  label: dwarf010
  goto "Dun Morogh" 22.2 71.4 radius=20 optional
  grind 3

step "ACCEPT [A Refugee's Quandary] from Felix Whindlebolt if not yet accepted" when level >= 3 and quest 3361 is not completed and quest 3361 is not active
  label: cp42_felix_retry
  goto "Dun Morogh" 28.5 67.6 radius=20 optional
  accept 3361

step "LOOT Felix's Box for [A Refugee's Quandary]" when quest 3361 is active
  label: dwarf016
  goto "Dun Morogh" 20.9 76.1 radius=20 optional
  collect 10438 count=1 for=3361

step "TURN IN [Coldridge Valley Mail Delivery] to Grelin Whitebeard" when quest 234 is active
  label: dwarf018
  goto "Dun Morogh" 25.1 75.7 radius=20 optional
  turnin 234

step "ACCEPT [The Troll Cave] from Grelin Whitebeard" when quest 182 is not completed and quest 182 is not active
  label: dwarf019
  goto "Dun Morogh" 25.1 75.7 radius=20 optional
  accept 182

step "LOOT Felix's Chest for [A Refugee's Quandary]" when quest 3361 is active
  label: dwarf020
  goto "Dun Morogh" 22.8 80.0 radius=20 optional
  collect 16313 count=1 for=3361

step "LOOT Felix's Bucket of Bolts for [A Refugee's Quandary]" when quest 3361 is active
  label: dwarf021
  goto "Dun Morogh" 26.3 79.3 radius=20 optional
  collect 16314 count=1 for=3361

step "KILL 14 Frostmane Troll Whelps for [The Troll Cave]" when quest 182 is active
  label: dwarf022
  goto "Dun Morogh" 27.1 79.9 radius=20 optional
  complete 182

step "TURN IN [The Troll Cave] to Grelin Whitebeard" when quest 182 is active
  label: dwarf023
  goto "Dun Morogh" 25.1 75.7 radius=20 optional
  turnin 182

step "ACCEPT [The Stolen Journal] from Grelin Whitebeard" when (quest 218 is not completed and quest 218 is not active) and quest 182 is completed
  label: dwarf024
  goto "Dun Morogh" 25.1 75.7 radius=20 optional
  accept 218

step "GO TO the Frostmane troll camp." when quest 218 is active and quest 218 is not complete
  label: dwarf026a
  goto "Dun Morogh" 26.76 79.75 radius=20
  note: Follow the approach through the troll camp toward the cave.

step "Enter the Frostmane Troll Cave." when quest 218 is active and quest 218 is not complete
  label: dwarf026b
  goto "Dun Morogh" 27.10 80.71 radius=20

step "Follow the cave tunnel." when quest 218 is active and quest 218 is not complete
  label: dwarf026c
  goto "Dun Morogh" 28.30 79.84 radius=20

step "Continue deeper into the cave." when quest 218 is active and quest 218 is not complete
  label: dwarf026d
  goto "Dun Morogh" 29.25 79.04 radius=20

step "KILL Grik'nir the Cold and loot Grelin's journal for [The Stolen Journal]" when quest 218 is active
  label: dwarf026
  goto "Dun Morogh" 30.49 80.16 radius=20 optional
  complete 218
  note: Grik'nir is level 5. Pull surrounding guards separately and enter the fight at full health. If needed, finish nearby quest-related trolls before engaging.

step "Retrace your steps through the cave." when quest 218 is active and quest 218 is complete
  label: dwarf026e
  goto "Dun Morogh" 29.25 79.04 radius=20

step "Continue back toward the cave entrance." when quest 218 is active and quest 218 is complete
  label: dwarf026f
  goto "Dun Morogh" 28.30 79.84 radius=20

step "Exit the Frostmane Troll Cave." when quest 218 is active and quest 218 is complete
  label: dwarf026g
  goto "Dun Morogh" 27.10 80.71 radius=20

step "Return to the outdoor troll camp." when quest 218 is active and quest 218 is complete
  label: dwarf026h
  goto "Dun Morogh" 26.76 79.75 radius=20

step "TURN IN [The Stolen Journal] to Grelin Whitebeard" when quest 218 is active
  label: dwarf027
  goto "Dun Morogh" 25.1 75.7 radius=20 optional
  turnin 218

step "ACCEPT [Senir's Observations] from Grelin Whitebeard" when (quest 282 is not completed and quest 282 is not active) and quest 218 is completed
  label: dwarf028
  goto "Dun Morogh" 25.1 75.7 radius=20 optional
  accept 282

step "LEVEL CHECK: reach level 4 after the journal reward, before the timed brew quest, only if still short." when level < 4
  label: dwarf025
  goto "Dun Morogh" 27.1 79.9 radius=20 optional
  grind 4

step "ACCEPT [Scalding Mornbrew Delivery] from Nori Pridedrift" when quest 3364 is not completed and quest 3364 is not active
  label: dwarf029
  goto "Dun Morogh" 25.0 76.0 radius=20 optional
  accept 3364

step "GO TO Anvilmar by the shortest safe path; the brew expires after five minutes." when quest 3364 is active
  label: dwarf030
  goto "Dun Morogh" 28.8 66.4 radius=20

step "TURN IN [Scalding Mornbrew Delivery] to Durnan Furcutter" when quest 3364 is active
  label: dwarf031
  goto "Dun Morogh" 28.8 66.4 radius=20 optional
  turnin 3364

step "ACCEPT [Bring Back the Mug] from Durnan Furcutter" when (quest 3365 is not completed and quest 3365 is not active) and quest 3364 is completed
  label: dwarf032
  goto "Dun Morogh" 28.8 66.4 radius=20 optional
  accept 3365

step "TURN IN [A Refugee's Quandary] to Felix Whindlebolt" when quest 3361 is active
  label: dwarf033
  goto "Dun Morogh" 28.5 67.6 radius=20 optional
  turnin 3361

step "ACCEPT [Grund and Gozwin] from Grund Drokda" when game is forever and level >= 4 and quest 97277 is not completed and quest 97277 is not active
  label: spf97277_accept
  goto "Dun Morogh" 28.67 67.51 radius=20 optional
  accept 97277

step "Exit the Anvilmar building." when game is forever and quest 97277 is active and quest 97277 is not complete
  label: spf97277_path01
  goto "Dun Morogh" 28.79 69.07 radius=20

step "GO TO the mountain approach west of Anvilmar." when game is forever and quest 97277 is active and quest 97277 is not complete
  label: spf97277_path02
  goto "Dun Morogh" 26.50 68.00 radius=20

step "Follow the mountain slope northward." when game is forever and quest 97277 is active and quest 97277 is not complete
  label: spf97277_path03
  goto "Dun Morogh" 26.40 66.60 radius=20

step "Continue climbing toward the summit." when game is forever and quest 97277 is active and quest 97277 is not complete
  label: spf97277_path04
  goto "Dun Morogh" 27.40 63.80 radius=20

step "Complete [Grund and Gozwin] at the mountain summit." when game is forever and quest 97277 is active and quest 97277 is not complete
  label: spf97277_complete
  goto "Dun Morogh" 27.40 62.73 radius=20 optional
  complete 97277 objective=2
  > KILL the Snow Leopard Prowler.
  goto "Dun Morogh" 27.28 62.85 radius=20 optional
  complete 97277 objective=1
  > LOOT Gozwin's Mechanic's Log.
  note: Look for a black book lying on the ground. The leopard patrols the summit.

step "Begin descending the mountain." when game is forever and quest 97277 is active and quest 97277 is complete
  label: spf97277_path05
  goto "Dun Morogh" 27.40 63.80 radius=20

step "Retrace the mountain slope southward." when game is forever and quest 97277 is active and quest 97277 is complete
  label: spf97277_path06
  goto "Dun Morogh" 26.40 66.60 radius=20

step "Return to the base of the mountain." when game is forever and quest 97277 is active and quest 97277 is complete
  label: spf97277_path07
  goto "Dun Morogh" 26.50 68.00 radius=20

step "Return to the Anvilmar entrance." when game is forever and quest 97277 is active and quest 97277 is complete
  label: spf97277_path08
  goto "Dun Morogh" 28.79 69.07 radius=20

step "TURN IN [Grund and Gozwin] to Grund Drokda" when game is forever and quest 97277 is active and quest 97277 is complete
  label: spf97277_turnin
  goto "Dun Morogh" 28.67 67.51 radius=20 optional
  turnin 97277

step "TURN IN [Bring Back the Mug] to Nori Pridedrift" when quest 3365 is active
  label: dwarf035
  goto "Dun Morogh" 25.0 76.0 radius=20 optional
  turnin 3365
  note: Return the empty mug to Nori before leaving Coldridge Valley. The timed hot-brew delivery is already complete.

step "LEVEL CHECK: reach level 5 before continuing. Finish remaining valley quests first; Forever: complete Grund and Gozwin before considering extra kills." when level < 5
  label: dwarf036
  goto "Dun Morogh" 28.67 67.51 radius=20 optional
  grind 5

step "FOLLOW the east road through Coldridge Pass; clear hostile troggs singly."
  label: dwarf037
  goto "Dun Morogh" 33.5 71.8 radius=20

step "TURN IN [Senir's Observations] to Mountaineer Thalos" when quest 282 is active
  label: dwarf038
  goto "Dun Morogh" 33.5 71.8 radius=20 optional
  turnin 282

step "ACCEPT [Senir's Observations] from Mountaineer Thalos" when (quest 420 is not completed and quest 420 is not active) and quest 282 is completed
  label: dwarf039
  goto "Dun Morogh" 33.5 71.8 radius=20 optional
  accept 420

step "ACCEPT [The Adventurer] from Mountaineer Thalos" when game is forever and quest 96628 is not completed and quest 96628 is not active
  label: spf96628_accept
  goto "Dun Morogh" 33.48 71.84 radius=20 optional
  accept 96628

step "ACCEPT [Supplies to Tannok] from Hands Springsprocket" when quest 2160 is not completed and quest 2160 is not active
  label: dwarf040
  goto "Dun Morogh" 33.8 72.2 radius=20 optional
  accept 2160

step "TURN IN [The Adventurer] to Eric Brighthammer" when game is forever and quest 96628 is active
  label: spf96628_turnin
  goto "Dun Morogh" 46.71 53.95 radius=20 optional
  turnin 96628
  note: On the road to Kharanos, kill and loot boars for Chunk of Boar Meat and Crag Boar Ribs. Keep these for upcoming quests.

step "ACCEPT [The Great Outdoors] from Eric Brighthammer" when game is forever and quest 96608 is not completed and quest 96608 is not active and quest 96628 is completed
  label: spf96608_accept
  optional
  goto "Dun Morogh" 46.71 53.95 radius=20 optional
  accept 96608

step "Sit by the campfire until Boosted Rest is granted" when game is forever and quest 96608 is active and quest 96608 is not complete
  label: spf96608_complete
  optional
  goto "Dun Morogh" 46.71 53.95 radius=20 optional
  complete 96608 objective=1
  > Sit beside the campfire.
  complete 96608 objective=2
  > Stay seated through the story to gain Boosted Rest.
  note: Listen to the dialogue and use /sit.

step "TURN IN [The Great Outdoors] to Eric Brighthammer" when game is forever and quest 96608 is active and quest 96608 is complete
  label: spf96608_turnin
  goto "Dun Morogh" 46.71 53.95 radius=20 optional
  turnin 96608
  note: SKIP [Camping 101: Cooking] and other Camping 101 profession lessons; use the profession guide.

step "TURN IN [Senir's Observations] to Senir Whitebeard" when quest 420 is active
  label: dwarf041
  note: 03 | Kharanos and Steelgrill depot pickups
  goto "Dun Morogh" 46.7 53.8 radius=20 optional
  turnin 420

step "ACCEPT [Secure the Mountain] from Senir Whitebeard" when game is forever and quest 98322 is not completed and quest 98322 is not active and quest 420 is completed
  label: foreverSecureAccept
  goto "Dun Morogh" 46.7 53.8 radius=20 optional
  accept 98322

step "ACCEPT [Flintfire's Shipment] from Tongus Flintfire" when game is forever and quest 98321 is not completed and quest 98321 is not active
  label: foreverFlintAccept
  goto "Dun Morogh" 45.3 51.9 radius=20 optional
  accept 98321

step "ACCEPT [Tools for Steelgrill] from Tharek Blackstone" when quest 400 is not completed and quest 400 is not active
  label: dwarf044
  goto "Dun Morogh" 46.0 51.7 radius=20 optional
  accept 400
  note: SKIP [Beer Basted Boar Ribs] at the Kharanos inn. It is a Cooking quest.

step "TURN IN [Supplies to Tannok] to Tannok Frosthammer" when quest 2160 is active
  label: dwarf042
  goto "Dun Morogh" 47.2 52.2 radius=20 optional
  turnin 2160

step "SET HEARTH at the Thunderbrew Distillery."
  label: dwarf043
  goto "Dun Morogh" 47.2 52.2 radius=20 optional
  hearth set="Thunderbrew Distillery"
  note: Confirm the Hearthstone returns you to the inn in Kharanos.

step "BUY 1 Rhapsody Malt from Innkeeper Belm." when quest 384 is active
  label: dwarfRibsMalt
  goto "Dun Morogh" 47.38 52.52 radius=20 optional
  collect 2894 count=1 for=384

step "ACCEPT [Dawn in the Mountains] from Maxan Anvol." when game is forever and level >= 5 and quest 99158 is not completed and quest 99158 is not active
  label: forever99158accept
  goto "Dun Morogh" 47.3 52.2 radius=20 optional
  accept 99158

step "TURN IN [Tools for Steelgrill] to Beldin Steelgrill" when quest 400 is active
  label: dwarf046
  goto "Dun Morogh" 50.4 49.1 radius=20 optional
  turnin 400

step "ACCEPT [Stocking Jetsteam] from Pilot Bellowfiz" when quest 317 is not completed and quest 317 is not active
  label: dwarf047
  goto "Dun Morogh" 49.4 48.4 radius=20 optional
  accept 317

step "ACCEPT [The Grizzled Den] from Pilot Stonegear" when quest 313 is not completed and quest 313 is not active
  label: dwarf048
  goto "Dun Morogh" 49.6 48.6 radius=20 optional
  accept 313

step "ACCEPT [Ammo for Rumbleshot] from Loslor Rudge" when quest 5541 is not completed and quest 5541 is not active
  label: dwarf049
  goto "Dun Morogh" 50.1 49.4 radius=20 optional
  accept 5541

step "TURN IN [Dawn in the Mountains] to Father Gavin." when game is forever and level >= 5 and quest 99158 is active
  label: forever99158turnin
  goto "Dun Morogh" 57.7 44.9 radius=20 optional
  turnin 99158

step "ACCEPT [Finding Warmth] from Father Gavin." when game is forever and quest 99158 is completed and quest 99159 is not completed and quest 99159 is not active
  label: forever99159accept
  goto "Dun Morogh" 57.7 44.9 radius=20 optional
  accept 99159

step "COLLECT 14 Mostly Dry Firewood for [Finding Warmth]." when game is forever and quest 99159 is active
  label: forever99159objective
  goto "Dun Morogh" 55.19 47.26 radius=20 optional
  complete 99159
  note: Collect firewood near Father Gavin, then return to him before leaving the eastern hills. Kill and loot nearby boars and bears for your other active quests.

step "TURN IN [Finding Warmth] to Father Gavin." when game is forever and quest 99159 is active and quest 99159 is complete
  label: forever99159turnin
  goto "Dun Morogh" 57.7 44.9 radius=20 optional
  turnin 99159

step "ACCEPT [Rime's Wrath] from Father Gavin." when game is forever and level >= 5 and quest 99159 is completed and quest 99160 is not completed and quest 99160 is not active
  label: forever99160accept
  goto "Dun Morogh" 57.7 44.9 radius=20 optional
  accept 99160

step "ACCEPT [Treacherous Cold] from Father Gavin if offered." when game is forever and level >= 5 and quest 99159 is completed and quest 99162 is not completed and quest 99162 is not active
  label: forever99162accept
  goto "Dun Morogh" 57.7 44.9 radius=20 optional
  accept 99162

step "LOOT Coalbeard's Rifle beside the fallen tree over the frozen river." when game is forever and quest 99162 is active
  label: forever99162coal
  goto "Dun Morogh" 52.1 44.1 radius=20 optional
  complete 99162 objective="Coalbeard"

step "Hunt boars and bears around Kharanos." when (quest 317 is active) or (quest 384 is active)
  label: grouped_dwarf050
  goto "Dun Morogh" 46.3 50.6 radius=20 optional
  complete 317 objective=1 when quest 317 is active
  > LOOT 4 Chunk of Boar Meat.
  complete 317 objective=2 when quest 317 is active
  > LOOT 2 Thick Bear Fur.
  collect 2886 count=6 for=384 when quest 384 is active
  > LOOT 6 Crag Boar Ribs.
  note: Hunt Crag Boars, Large Crag Boars and Young Black Bears. Continue until all required items are collected.
  goto "Dun Morogh" 43.5 56.0 radius=20 optional

step "TURN IN [Secure the Mountain] to Mountaineer Gretchen" when game is forever and quest 98322 is active
  label: foreverSecureTurn
  goto "Dun Morogh" 44.1 57.1 radius=20 optional
  turnin 98322

step "ACCEPT [Secure the Mountain] from Mountaineer Gretchen" when game is forever and quest 98319 is not completed and quest 98319 is not active and quest 98322 is completed
  label: foreverCorneliusAccept
  goto "Dun Morogh" 44.1 57.1 radius=20 optional
  accept 98319

step "LOOT Rumbleshot's Ammo from the ammo crate." when quest 5541 is active
  label: dwarf052_ammo
  goto "Dun Morogh" 44.10 56.90 radius=20 optional
  complete 5541

step "Enter the Grizzled Den cave." when (quest 313 is active and quest 313 is not complete) or (game is forever and ((quest 98321 is active and quest 98321 is not complete) or (quest 98319 is active and quest 98319 is not complete)))
  label: dwarf052_den_entry
  goto "Dun Morogh" 42.20 54.13 radius=20
  note: Kill wendigos and loot the shipment crates along the approach and inside the cave.

step "The Grizzled Den and nearby quests" when (quest 313 is active) or (game is forever and quest 98321 is active) or (game is forever and quest 98319 is active)
  label: grouped_dwarf052
  goto "Dun Morogh" 42.33 54.03 radius=20 optional when quest 313 is active
  complete 313 when quest 313 is active
  > KILL Young Wendigo and Wendigo for 8 Wendigo Manes.
  goto "Dun Morogh" 42.20 54.13 radius=20 optional when game is forever and quest 98321 is active
  complete 98321 when game is forever and quest 98321 is active
  > LOOT 8 Flintfire Shipments from wooden crates inside the cave.
  goto "Dun Morogh" 43.03 49.62 radius=20 optional when game is forever and quest 98319 is active
  complete 98319 when game is forever and quest 98319 is active
  > Find Mountaineer Cornelius inside the Grizzled Den.
  note: Follow the cave tunnels. Clear nearby wendigos and loot shipment crates as you go.

step "Retrace the tunnels and exit the Grizzled Den." when (quest 313 is active and quest 313 is complete) or (game is forever and ((quest 98319 is active and quest 98319 is complete) or (quest 98321 is active and quest 98321 is complete)))
  label: dwarf052_den_exit
  goto "Dun Morogh" 42.20 54.13 radius=20

step "TURN IN [Secure the Mountain] to Mountaineer Gretchen" when game is forever and quest 98319 is active and quest 98319 is complete
  label: foreverCorneliusTurn
  goto "Dun Morogh" 44.1 57.1 radius=20 optional
  turnin 98319

step "ACCEPT [Secure the Mountain] from Mountaineer Gretchen" when game is forever and quest 98323 is not completed and quest 98323 is not active and quest 98319 is completed
  label: foreverReportAccept
  goto "Dun Morogh" 44.1 57.1 radius=20 optional
  accept 98323

step "TURN IN [Ammo for Rumbleshot] to Hegnar Rumbleshot" when quest 5541 is active
  label: dwarf054
  goto "Dun Morogh" 40.7 65.1 radius=20 optional
  turnin 5541

step "HEARTH to Kharanos if ready."
  label: dwarf055_hearth
  optional
  goto "Dun Morogh" 49.4 48.4 radius=40
  use 6948
  note: If your Hearthstone is on cooldown, click Next and return by road. This step completes when you arrive, whether you hearth or travel.

step "TURN IN [Stocking Jetsteam] to Pilot Bellowfiz" when quest 317 is active
  label: dwarf056
  goto "Dun Morogh" 49.4 48.4 radius=20 optional
  turnin 317

step "ACCEPT [Evershine] from Pilot Bellowfiz" when (quest 318 is not completed and quest 318 is not active) and quest 317 is completed
  label: dwarf057
  goto "Dun Morogh" 49.4 48.4 radius=20 optional
  accept 318

step "RETURN to Steelgrill's Depot."
  label: dwarf055
  goto "Dun Morogh" 49.4 48.4 radius=40

step "TURN IN [The Grizzled Den] to Pilot Stonegear" when quest 313 is active
  label: dwarf058
  goto "Dun Morogh" 49.6 48.6 radius=20 optional
  turnin 313

step "TURN IN [Flintfire's Shipment] to Tongus Flintfire" when game is forever and quest 98321 is active and quest 98321 is complete
  label: foreverFlintTurn
  goto "Dun Morogh" 45.3 51.9 radius=20 optional
  turnin 98321
  
step "TURN IN [Beer Basted Boar Ribs] to Ragnar Thunderbrew." when quest 384 is active and quest 384 is complete
  label: dwarfRibsTurnin
  goto "Dun Morogh" 46.83 52.36 radius=20 optional
  turnin 384  

step "TURN IN [Secure the Mountain] to Senir Whitebeard" when game is forever and quest 98323 is active
  label: foreverReportTurn
  goto "Dun Morogh" 46.7 53.8 radius=20 optional
  turnin 98323

step "LEVEL CHECK: reach level 7 before continuing. Finish safe isolated bears or wendigos if short." when level < 7
  label: dwarf059
  goto "Dun Morogh" 42.1 54.8 radius=20 optional
  grind 7

step "ACCEPT [Frostmane Hold] from Senir Whitebeard" when (quest 287 is not completed and quest 287 is not active) and quest 420 is completed
  label: dwarf060
  goto "Dun Morogh" 46.7 53.8 radius=20 optional
  accept 287

step "ACCEPT [Operation Recombobulation] from Razzle Sprysprocket" when quest 412 is not completed and quest 412 is not active
  label: dwarf061
  goto "Dun Morogh" 45.8 49.4 radius=20 optional
  accept 412

step "GO TO Chill Breeze Valley." when quest 312 is not completed and quest 312 is not active
  label: dwarf062_path01
  optional
  goto "Dun Morogh" 43.52 56.65 radius=20

step "Follow the southern mountain approach." when quest 312 is not completed and quest 312 is not active
  label: dwarf062_path02
  optional
  goto "Dun Morogh" 37.54 60.37 radius=20

step "Continue around the mountain." when quest 312 is not completed and quest 312 is not active
  label: dwarf062_path03
  optional
  goto "Dun Morogh" 34.87 58.14 radius=20

step "Follow the mountain trail." when quest 312 is not completed and quest 312 is not active
  label: dwarf062_path04
  optional
  goto "Dun Morogh" 34.74 56.54 radius=20

step "Continue climbing the mountain." when quest 312 is not completed and quest 312 is not active
  label: dwarf062_path05
  optional
  goto "Dun Morogh" 36.70 52.13 radius=20

step "Follow the trail toward Tundra MacGrann." when quest 312 is not completed and quest 312 is not active
  label: dwarf062_path06
  optional
  goto "Dun Morogh" 35.16 51.83 radius=20

step "ACCEPT [Tundra MacGrann's Stolen Stash] from Tundra MacGrann" when quest 312 is not completed and quest 312 is not active
  label: dwarf062
  note: 04 | Brewnall and western Dun Morogh. Optional: Old Icebeard (elite yeti) guards the stash. No fight is needed if you wait for him to wander off.
  optional
  goto "Dun Morogh" 34.6 51.7 radius=20 optional
  accept 312

step "LOOT MacGrann's Dried Meats from Old Icebeard's locker." when quest 312 is active and quest 312 is not complete
  label: dwarf063
  goto "Dun Morogh" 38.5 53.9 radius=20 optional
  complete 312
  note: Wait outside the cave until Old Icebeard moves away. Enter, loot the locker and leave. No fighting is required.

step "TURN IN [Tundra MacGrann's Stolen Stash] to Tundra MacGrann" when (quest 312 is active) and quest 312 is complete
  label: dwarf064
  optional
  goto "Dun Morogh" 34.6 51.7 radius=20 optional
  turnin 312

step "TURN IN [Evershine] to Rejold Barleybrew" when quest 318 is active
  label: dwarf065
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  turnin 318
  

step "ACCEPT [The Perfect Stout] from Rejold Barleybrew" when quest 315 is not completed and quest 315 is not active
  label: dwarf067
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  accept 315  
  

step "ACCEPT [A Favor for Evershine] from Rejold Barleybrew" when (quest 319 is not completed and quest 319 is not active) and quest 318 is completed
  label: dwarf066
  goto "Dun Morogh"  30.19 45.73 radius=20 optional 
  accept 319


step "ACCEPT [Bitter Rivals] from Marleth Barleybrew" when quest 310 is not completed and quest 310 is not active
  label: dwarf068
  goto "Dun Morogh" 30.2 45.5 radius=20 optional
  accept 310  

step "ACCEPT [Frosthowl] from Gretta Ganter at Brewnall Village." when game is forever and level >= 5 and quest 98326 is not completed and quest 98326 is not active
  label: forever98326accept
  goto "Dun Morogh" 31.5 44.6 radius=20 optional
  accept 98326

step "Complete [A Favor for Evershine] and [Operation Recombobulation]" when quest 319 is active or quest 412 is active
  label: dwarf069

  goto "Dun Morogh" 28.9 42.5 radius=20 optional when quest 319 is active
  complete 319 objective="Ice Claw Bear" when quest 319 is active
  > KILL 6 Ice Claw Bears.

  goto "Dun Morogh"  28.9 42.5 radius=20 optional when quest 319 is active
  complete 319 objective="Elder Crag Boar" when quest 319 is active
  > KILL 8 Elder Crag Boars.

  goto "Dun Morogh"  28.9 42.5 radius=20  optional when quest 319 is active
  complete 319 objective="Snow Leopard" when quest 319 is active
  > KILL 8 Snow Leopards.

  goto "Dun Morogh" 26.1 40.7 radius=20 optional when quest 412 is active
  complete 412 objective="Restabilization Cog" when quest 412 is active
  > LOOT 8 Restabilization Cogs from Leper Gnomes.
  complete 412 objective="Gyromechanic Gear" when quest 412 is active
  > LOOT 8 Gyromechanic Gears from Leper Gnomes.
  note: Complete the objectives as you encounter the mobs. Continue killing and looting until all active objectives are complete.
  
step "GO TO the mountain trail leading to Shimmer Ridge." when quest 315 is active and quest 315 is not complete
  label: dwarf_shimmer_path01
  goto "Dun Morogh" 38.05 42.11 radius=20
  note: Follow the torch-lined trail uphill toward the Frostmane trolls.  
  
step "LOOT Shimmerweed baskets or kill Frostmane Seers until 6 Shimmerweed (baskets 100%, seers 80%) for [The Perfect Stout]" when quest 315 is active
  label: dwarf076
  goto "Dun Morogh" 41.4 35.9 radius=20 optional
  complete 315

step "TURN IN [A Favor for Evershine] to Rejold Barleybrew" when quest 319 is active
  label: dwarf080
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  turnin 319

step "ACCEPT [Return to Bellowfiz] from Rejold Barleybrew" when (quest 320 is not completed and quest 320 is not active) and quest 319 is completed
  label: dwarf081
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  accept 320

step "TURN IN [The Perfect Stout] to Rejold Barleybrew" when quest 315 is active
  label: dwarf082
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  turnin 315

step "Complete Frostmane Hold" when (quest 287 is active)
  label: grouped_dwarf078
  goto "Dun Morogh" 23.7 51.2 radius=20 optional when quest 287 is active
  complete 287 objective=1 when quest 287 is active
  > Kill 5 Frostmane Headhunters.
  complete 287 objective=2 when quest 287 is active
  > Explore Frostmane Hold.
  note: KILL 5 Frostmane Headhunters; EXPLORE Frostmane Hold 21.20, 54.00 until the exploration objective registers; do not push through unsafe packs.

step "HEARTH to Kharanos if ready." when quest 310 is active or quest 412 is active or quest 287 is active or quest 320 is active
  label: dwarf072_hearth
  optional
  goto "Dun Morogh" 47.4 52.5 radius=20
  use 6948
  note: Verify the bind is Thunderbrew Distillery; otherwise return by road. This step completes when you arrive, whether you hearth or travel.

step "TURN IN [Operation Recombobulation] to Razzle Sprysprocket" when quest 412 is active and quest 412 is complete
  label: cp124_early_dwarf087
  goto "Dun Morogh" 45.8 49.4 radius=20 optional
  turnin 412

step "TURN IN [Return to Bellowfiz] to Pilot Bellowfiz" when quest 320 is active
  label: cp124_early_dwarf090
  goto "Dun Morogh" 49.4 48.4 radius=20 optional
  turnin 320

step "TURN IN [Frostmane Hold] to Senir Whitebeard" when quest 287 is active and quest 287 is complete
  label: cp124_early_dwarf088
  goto "Dun Morogh" 46.7 53.8 radius=20 optional
  turnin 287

step "ACCEPT [The Reports] from Senir Whitebeard" when (quest 291 is not completed and quest 291 is not active) and quest 287 is completed
  label: cp124_early_dwarf089
  goto "Dun Morogh" 46.7 53.8 radius=20 optional
  accept 291

step "BUY 1 Thunder Ale from Innkeeper Belm." when quest 310 is active and item 2686 < 1
  label: dwarf072
  goto "Dun Morogh" 47.4 52.5 radius=20 optional
  collect 2686 count=1
  note: Do not drink the ale. You need it to distract Jarven.

step "GO TO the basement of Thunderbrew Distillery." when quest 310 is active
  label: dwarf072_path01
  goto "Dun Morogh" 47.7 52.7 radius=20
  note: Go through the cooking area and follow the stairs down into the basement. The guarded barrel only gives a warning. Give Jarven his ale first.

step "TURN IN [Guarded Thunderbrew Barrel] at Guarded Thunder Ale Barrel." when quest 403 is active
  label: dwarf_barrel_handin
  goto "Dun Morogh" 47.7 52.7 radius=20 optional
  turnin 403

step "ACCEPT [Distracting Jarven] from Jarven Thunderbrew." when quest 310 is active and quest 308 is not active and item 2686 >= 1
  label: dwarf072_jarven_accept
  goto "Dun Morogh" 47.6 52.7 radius=20 optional
  accept 308

step "TURN IN [Distracting Jarven] to Jarven Thunderbrew." when quest 308 is active and (item 2686 >= 1 or quest 308 is complete)
  label: dwarf072_jarven_turnin
  goto "Dun Morogh" 47.6 52.7 radius=20 optional
  turnin 308
  note: Give Jarven the Thunder Ale and wait for him to leave his post.

step "TURN IN [Bitter Rivals] to Unguarded Thunder Ale Barrel." when quest 310 is active
  label: dwarf073
  goto "Dun Morogh" 47.7 52.7 radius=20 optional
  turnin 310
  note: Immediately click the barrel while Jarven is away.

step "ACCEPT [Return to Marleth] from Unguarded Thunder Ale Barrel." when quest 311 is not completed and quest 311 is not active and quest 310 is completed
  label: dwarf074
  goto "Dun Morogh" 47.7 52.7 radius=20 optional
  accept 311
  note: Return to Brewnall Village after accepting the quest. Complete Frosthowl on this pass if playing Forever.

step "LEVEL CHECK: reach level 8 before fighting Frosthowl, only if still short after the Kharanos turn-ins." when game is forever and quest 98326 is active and quest 98326 is not complete and level < 8
  label: cp124_frosthowl_safety
  goto "Dun Morogh" 43.5 56.0 radius=20 optional
  grind 8
  note: Finish any missing nearby solo quest objectives first; if still short, pull isolated wendigos.

step "Reach the entrance to the Grizzled Den." when game is forever and quest 98326 is active and quest 98326 is not complete
  label: frosthowl_in01
  goto "Dun Morogh" 42.40 54.15 radius=10

step "Enter and follow the first tunnel." when game is forever and quest 98326 is active and quest 98326 is not complete
  label: frosthowl_in02
  goto "Dun Morogh" 42.14 53.33 radius=10

step "Follow the tunnel deeper into the cave." when game is forever and quest 98326 is active and quest 98326 is not complete
  label: frosthowl_in03
  goto "Dun Morogh" 42.31 52.44 radius=10

step "Continue along the entrance passage." when game is forever and quest 98326 is active and quest 98326 is not complete
  label: frosthowl_in04
  goto "Dun Morogh" 42.15 51.70 radius=10

step "Follow the passage toward the inner chamber." when game is forever and quest 98326 is active and quest 98326 is not complete
  label: frosthowl_in05
  goto "Dun Morogh" 41.39 51.12 radius=10

step "Continue past the first chamber." when game is forever and quest 98326 is active and quest 98326 is not complete
  label: frosthowl_in06
  goto "Dun Morogh" 41.14 49.73 radius=10

step "Follow the northern branch, not the passage to Cornelius." when game is forever and quest 98326 is active and quest 98326 is not complete
  label: frosthowl_in07
  goto "Dun Morogh" 41.87 48.57 radius=10

step "Continue through the northern tunnel." when game is forever and quest 98326 is active and quest 98326 is not complete
  label: frosthowl_in08
  goto "Dun Morogh" 42.02 47.75 radius=10

step "Follow the tunnel around the northern bend." when game is forever and quest 98326 is active and quest 98326 is not complete
  label: frosthowl_in09
  goto "Dun Morogh" 41.71 45.51 radius=10

step "Continue west around the bend." when game is forever and quest 98326 is active and quest 98326 is not complete
  label: frosthowl_in10
  goto "Dun Morogh" 41.16 45.48 radius=10

step "Follow the passage as it turns south." when game is forever and quest 98326 is active and quest 98326 is not complete
  label: frosthowl_in11
  goto "Dun Morogh" 40.71 45.98 radius=10

step "Follow the descending passage toward Frosthowl." when game is forever and quest 98326 is active and quest 98326 is not complete
  label: frosthowl_in12
  goto "Dun Morogh" 40.31 47.55 radius=10

step "KILL Frosthowl and LOOT the Sack of Fish." when game is forever and quest 98326 is active and quest 98326 is not complete
  label: forever98326objective
  goto "Dun Morogh" 39.72 48.59 radius=20 optional
  complete 98326
  note: Search the frozen area at the end of the passage. Clear nearby Wendigos before pulling Frosthowl. Do not leave until the Sack of Fish is looted.

step "Retrace the cave passage toward the exit (1/12)." when game is forever and quest 98326 is active and quest 98326 is complete
  label: frosthowl_out01
  goto "Dun Morogh" 40.31 47.55 radius=10

step "Retrace the cave passage toward the exit (2/12)." when game is forever and quest 98326 is active and quest 98326 is complete
  label: frosthowl_out02
  goto "Dun Morogh" 40.71 45.98 radius=10

step "Retrace the cave passage toward the exit (3/12)." when game is forever and quest 98326 is active and quest 98326 is complete
  label: frosthowl_out03
  goto "Dun Morogh" 41.16 45.48 radius=10

step "Retrace the cave passage toward the exit (4/12)." when game is forever and quest 98326 is active and quest 98326 is complete
  label: frosthowl_out04
  goto "Dun Morogh" 41.71 45.51 radius=10

step "Retrace the cave passage toward the exit (5/12)." when game is forever and quest 98326 is active and quest 98326 is complete
  label: frosthowl_out05
  goto "Dun Morogh" 42.02 47.75 radius=10

step "Retrace the cave passage toward the exit (6/12)." when game is forever and quest 98326 is active and quest 98326 is complete
  label: frosthowl_out06
  goto "Dun Morogh" 41.87 48.57 radius=10

step "Retrace the cave passage toward the exit (7/12)." when game is forever and quest 98326 is active and quest 98326 is complete
  label: frosthowl_out07
  goto "Dun Morogh" 41.14 49.73 radius=10

step "Retrace the cave passage toward the exit (8/12)." when game is forever and quest 98326 is active and quest 98326 is complete
  label: frosthowl_out08
  goto "Dun Morogh" 41.39 51.12 radius=10

step "Retrace the cave passage toward the exit (9/12)." when game is forever and quest 98326 is active and quest 98326 is complete
  label: frosthowl_out09
  goto "Dun Morogh" 42.15 51.70 radius=10

step "Retrace the cave passage toward the exit (10/12)." when game is forever and quest 98326 is active and quest 98326 is complete
  label: frosthowl_out10
  goto "Dun Morogh" 42.31 52.44 radius=10

step "Retrace the cave passage toward the exit (11/12)." when game is forever and quest 98326 is active and quest 98326 is complete
  label: frosthowl_out11
  goto "Dun Morogh" 42.14 53.33 radius=10

step "Leave the Grizzled Den through the entrance." when game is forever and quest 98326 is active and quest 98326 is complete
  label: frosthowl_out12
  goto "Dun Morogh" 42.40 54.15 radius=10

step "TURN IN [Return to Marleth] to Marleth Barleybrew" when quest 311 is active
  label: dwarf085
  goto "Dun Morogh" 30.2 45.5 radius=20 optional
  turnin 311

step "TURN IN [Frosthowl] to Gretta Ganter at Brewnall Village." when game is forever and quest 98326 is active and quest 98326 is complete
  label: forever98326turnin
  goto "Dun Morogh" 31.5 44.6 radius=20 optional
  turnin 98326

step "LEVEL CHECK: reach level 8 before continuing. Finish any missing safe western objectives before accepting Shimmer Stout." when level < 8
  label: dwarf083
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  grind 8

step "ACCEPT [Shimmer Stout] from Rejold Barleybrew" when (quest 413 is not completed and quest 413 is not active) and quest 315 is completed
  label: dwarf084
  goto "Dun Morogh" 30.2 45.7 radius=20 optional
  accept 413
  
step "HEARTH to Kharanos if ready, otherwise follow the road."
  label: dwarf086
  optional
  goto "Dun Morogh" 45.8 49.4 radius=20
  use 6948
  note: Confirm the bind is Thunderbrew Distillery (Kharanos); otherwise return on the road. This step completes when you arrive, whether you hearth or travel.

step "TURN IN [Operation Recombobulation] to Razzle Sprysprocket" when quest 412 is active
  label: dwarf087
  goto "Dun Morogh" 45.8 49.4 radius=20 optional
  turnin 412

step "TURN IN [Frostmane Hold] to Senir Whitebeard" when quest 287 is active
  label: dwarf088
  goto "Dun Morogh" 46.7 53.8 radius=20 optional
  turnin 287

step "ACCEPT [The Reports] from Senir Whitebeard" when (quest 291 is not completed and quest 291 is not active) and quest 287 is completed
  label: dwarf089
  goto "Dun Morogh" 46.7 53.8 radius=20 optional
  accept 291

step "TURN IN [Return to Bellowfiz] to Pilot Bellowfiz" when quest 320 is active
  label: dwarf090
  goto "Dun Morogh" 49.4 48.4 radius=20 optional
  turnin 320

step "ACCEPT [A Visitor to Dun Morogh] from Beldin Steelgrill at Steelgrill's Depot." when game is forever and level >= 9 and quest 96408 is not completed and quest 96408 is not active
  label: spf96408_accept
  goto "Dun Morogh" 50.44 49.09 radius=20 optional
  accept 96408
  > Carry this to Earthseer Farsen in the Tundrid Hills after Ironforge.

step "KILL 10 Minor Ice Elementals near Father Gavin." when game is forever and quest 99160 is active
  label: forever99160objective
  goto "Dun Morogh" 57.33 42.93 radius=20 optional
  complete 99160

step "LOOT Stoneanvil's Rifle beside the cart in the southern valley." when game is forever and quest 99162 is active
  label: forever99162stone
  goto "Dun Morogh" 53.2 58.7 radius=20 optional
  complete 99162 objective="Stoneanvil"

step "LOOT Sunhammer's Rifle beside the cart below Vagash's cave." when game is forever and quest 99162 is active
  label: forever99162sun
  goto "Dun Morogh" 59.9 50.1 radius=20 optional
  note: If a rifle gives a no-loot error, relog and retry; some Forever players reported this bug.
  complete 99162 objective="Sunhammer"

step "TURN IN [Treacherous Cold] to Father Gavin." when game is forever and quest 99162 is active and quest 99162 is complete
  label: forever99162turnin
  goto "Dun Morogh" 57.7 44.9 radius=20 optional
  turnin 99162

step "TURN IN [Rime's Wrath] to Father Gavin." when game is forever and quest 99160 is active and quest 99160 is complete
  label: forever99160turnin
  goto "Dun Morogh" 57.7 44.9 radius=20 optional
  turnin 99160

step "ACCEPT the follow-up [Rime's Wrath] from Father Gavin." when game is forever and quest 99160 is completed and quest 99161 is not completed and quest 99161 is not active
  label: forever99161accept
  goto "Dun Morogh" 57.7 44.9 radius=20 optional
  accept 99161

step "KILL Avala near the nearby ice elementals and loot Avala's Core." when game is forever and quest 99161 is active
  label: forever99161objective
  goto "Dun Morogh" 57.45 42.63 radius=20 optional
  note: Use the in-game objective area for the exact spawn.
  complete 99161

step "TURN IN [Rime's Wrath] to Father Gavin." when game is forever and quest 99161 is active and quest 99161 is complete
  label: forever99161turnin
  goto "Dun Morogh" 57.7 44.9 radius=20 optional
  turnin 99161

step "FOLLOW the road north to Ironforge and enter through the main gate."
  label: dwarf091
  note: 05 | Ironforge and eastern Dun Morogh
  goto "Dun Morogh" 53.5 35.2 radius=20 optional
  enter "Ironforge"

step "Enter hallway"
  label: ironforge_path01
  goto "Ironforge" 38.25 71.14 radius=10

step "Follow hallway to the end and exit."
  label: ironforge_path02
  goto "Ironforge" 47.04 54.86 radius=10

step "Head to this spot and turn left into this room"
  label: ironforge_path03
  goto "Ironforge" 46.43 47.49 radius=10

step "TURN IN [The Reports] to Senator Barin Redstone" when quest 291 is active
  label: dwarf092
  goto "Ironforge" 39.5 57.5 radius=20
  turnin 291

step "LEARN the Ironforge flight path from Gryth Thurden."
  label: dwarf093
  goto "Ironforge" 55.5 47.7 radius=20
  taxi "Ironforge"

step "ACCEPT [Your Package Has Arrived] from the Misplaced Packages if offered." when game is forever and zone is "Ironforge" and quest 97263 is not active and quest 97263 is not completed
  label: cp59_package_accept
  optional
  note: From the Great Forge, head east into Tinker Town. Look for the Misplaced Packages beside the mailbox.
  accept 97263

step "TURN IN [Your Package Has Arrived] to Eldrun Stormbreaker." when game is forever and quest 97263 is active and quest 97263 is complete
  label: cp59_package_turnin
  note: Head north of the Great Forge to the south end of the Forlorn Cavern. Eldrun is the shaman trainer there. Return toward the Great Forge afterwards.
  turnin 97263

step "Leave Ironforge, take this hallway all the way"
  label: ironforge_exit01
  goto "Ironforge" 37.85 70.75 radius=20

step "Take great hall to the exit"
  label: ironforge_exit02
  goto "Ironforge" 38.68 71.40 radius=20

step "Turn here and follow the road all the way down."
  label: ironforge_exit03
  goto "Dun Morogh" 46.60 42.07 radius=20

step "ACCEPT [A Visitor to Dun Morogh] from Beldin Steelgrill at Steelgrill's Depot." when game is forever and level >= 9 and quest 96408 is not completed and quest 96408 is not active
  label: cp40_96408_after_if
  goto "Dun Morogh" 50.44 49.09 radius=20 optional
  accept 96408
  > Carry this to Earthseer Farsen in the Tundrid Hills after Ironforge.

step "LEAVE Ironforge; follow the road east toward Amberstill Ranch."
  label: dwarf095
  goto "Dun Morogh" 63.1 49.8 radius=20
  note: At Amberstill Ranch, SKIP [Protecting the Herd]. Vagash is elite.

step "ACCEPT [Never Saddle on Quality] from Rudra Amberstill" when game is forever and quest 95212 is not completed and quest 95212 is not active
  label: spf95212_accept
  goto "Dun Morogh" 63.08 49.85 radius=20 optional
  accept 95212
  > Collect the pelts later at Ironband's Compound with the Dark Iron Spies.

step "GO TO Earthseer Farsen up on the mountain in the Tundrid Hills." when game is forever and ((quest 96408 is active) or (quest 96392 is not completed and quest 96408 is completed))
  label: spf96408_path01
  goto "Dun Morogh" 64.88 58.46 radius=20
  note: Farsen stands up on the mountain south of the road between Amberstill Ranch and Gol'Bolar Quarry. Use the mountain path from the road; do not climb the cliff face.

step "TURN IN [A Visitor to Dun Morogh] to Earthseer Farsen." when game is forever and quest 96408 is active
  label: spf96408_turnin
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  turnin 96408

step "ACCEPT [Farsen's Watch] from Earthseer Farsen." when game is forever and quest 96408 is completed and quest 96392 is not completed and quest 96392 is not active
  label: spf96392_accept
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  accept 96392

step "TALK to Earthseer Farsen and use Farsen's Farsight for [Farsen's Watch]." when game is forever and quest 96392 is active and quest 96392 is not complete
  label: spf96392_complete
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  gossip "Earthseer, please share your farsight with me." npc=264936
  complete 96392 objective=1
  > Select "Earthseer, please share your farsight with me." Watch the vision, then press Escape if the view does not end on its own.

step "TURN IN [Farsen's Watch] to Earthseer Farsen." when game is forever and quest 96392 is active and quest 96392 is complete
  label: spf96392_turnin
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  turnin 96392

step "ACCEPT [Nip 'Em in the Bud] from Earthseer Farsen." when game is forever and quest 96392 is completed and quest 96390 is not completed and quest 96390 is not active
  label: spf96390_accept
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  accept 96390

step "Return down the mountain and follow the road east to Gol'Bolar Quarry." when game is forever and quest 432 is not completed and quest 432 is not active
  label: spf96390_path02
  goto "Dun Morogh" 68.65 55.95 radius=20

step "ACCEPT [Those Blasted Troggs!] from Foreman Stonebrow" when quest 432 is not completed and quest 432 is not active
  label: dwarf099
  goto "Dun Morogh" 69.1 56.3 radius=20 optional
  accept 432

step "ACCEPT [The Public Servant] from Senator Mehr Stonehallow" when quest 433 is not completed and quest 433 is not active
  label: dwarf100
  goto "Dun Morogh" 68.7 56.0 radius=20 optional
  accept 433

step "KILL Rockjaw Ambushers near the quarry until the stolen blasting powder drops." when game is forever and quest 95213 is not completed and quest 95213 is not active and item 268548 < 1
  label: spf95213_drop
  goto "Dun Morogh" 69.6 59.0 radius=20 optional
  collect 268548
  > KILL Rockjaw Ambusher until the quest item drops
  note: Required drop that starts [Stolen Blasting Powder]. Reference: Dugi only.

step "USE the stolen blasting powder to accept [Stolen Blasting Powder]." when game is forever and quest 95213 is not completed and quest 95213 is not active and item 268548 >= 1
  label: spf95213_accept
  use 268548
  accept 95213
  > Click the Quest Item Button.

step "TURN IN [Stolen Blasting Powder] to Quarrymaster Thesten." when game is forever and quest 95213 is active
  label: spf95213_turnin
  goto "Dun Morogh" 69.1 56.3 radius=20 optional
  turnin 95213

step "ACCEPT [Stolen Blasting Powder] (Part 2) from Quarrymaster Thesten." when game is forever and quest 95213 is completed and quest 95214 is not completed and quest 95214 is not active
  label: spf95214_accept
  goto "Dun Morogh" 69.1 56.3 radius=20 optional
  accept 95214

step "Those Blasted Troggs! and nearby quests" when (quest 432 is active and quest 432 is not complete) or (quest 433 is active and quest 433 is not complete) or (game is forever and quest 95214 is active and quest 95214 is not complete)
  label: grouped_dwarf101
  goto "Dun Morogh" 69.17 58.42 radius=20 optional when quest 432 is active
  complete 432 when quest 432 is active
  > KILL 6 Rockjaw Skullthumpers (more inside the quarry mine)
  goto "Dun Morogh" 73.0 54.6 radius=20 optional when quest 433 is active
  complete 433 when quest 433 is active
  > KILL 10 Rockjaw Bonesnappers
  goto "Dun Morogh" 72.9 53.9 radius=20 optional when game is forever and quest 95214 is active
  complete 95214 when game is forever and quest 95214 is active
  > LOOT 16 Stolen Blasting Powder from Rockjaw Ambushers or Rockjaw Backbreakers.
  note: If you enter the quarry mine, leave by the entrance at (70.70, 56.49).

step "TURN IN [Those Blasted Troggs!] to Foreman Stonebrow" when quest 432 is active
  label: dwarf103
  goto "Dun Morogh" 69.1 56.3 radius=20 optional
  turnin 432

step "TURN IN [Stolen Blasting Powder] (Part 2) to Quarrymaster Thesten." when game is forever and quest 95214 is active and quest 95214 is complete
  label: spf95214_turnin
  goto "Dun Morogh" 69.1 56.3 radius=20 optional
  turnin 95214

step "TURN IN [The Public Servant] to Senator Mehr Stonehallow" when quest 433 is active
  label: dwarf104
  goto "Dun Morogh" 68.7 56.0 radius=20 optional
  turnin 433

step "ACCEPT [A Visitor to Dun Morogh] from Beldin Steelgrill at Steelgrill's Depot." when game is forever and level >= 9 and quest 96408 is not completed and quest 96408 is not active
  label: cp40_96408_after_quarry
  goto "Dun Morogh" 50.44 49.09 radius=20 optional
  accept 96408
  > Return to Farsen for the complete chain, now that quarry rewards have been collected.

step "GO TO Earthseer Farsen up on the mountain in the Tundrid Hills." when game is forever and (quest 96408 is active or (quest 96408 is completed and quest 96390 is not active and quest 96390 is not completed))
  label: cp40_spf96408_path01
  goto "Dun Morogh" 64.88 58.46 radius=20
  note: Farsen stands up on the mountain south of the road between Amberstill Ranch and Gol'Bolar Quarry. Use the mountain path from the road; do not climb the cliff face.

step "TURN IN [A Visitor to Dun Morogh] to Earthseer Farsen." when game is forever and quest 96408 is active
  label: cp40_spf96408_turnin
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  turnin 96408

step "ACCEPT [Farsen's Watch] from Earthseer Farsen." when game is forever and quest 96408 is completed and quest 96392 is not completed and quest 96392 is not active
  label: cp40_spf96392_accept
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  accept 96392

step "TALK to Earthseer Farsen and use Farsen's Farsight for [Farsen's Watch]." when game is forever and quest 96392 is active and quest 96392 is not complete
  label: cp40_spf96392_complete
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  gossip "Earthseer, please share your farsight with me." npc=264936
  complete 96392 objective=1
  > Select "Earthseer, please share your farsight with me." Watch the vision, then press Escape if the view does not end on its own.

step "TURN IN [Farsen's Watch] to Earthseer Farsen." when game is forever and quest 96392 is active and quest 96392 is complete
  label: cp40_spf96392_turnin
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  turnin 96392

step "ACCEPT [Nip 'Em in the Bud] from Earthseer Farsen." when game is forever and quest 96392 is completed and quest 96390 is not completed and quest 96390 is not active
  label: cp40_spf96390_accept
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  accept 96390

step "Ironband's Compound quests" when (game is forever and quest 96390 is active and quest 96390 is not complete) or (game is forever and quest 95212 is active and quest 95212 is not complete)
  label: grouped_spf96390
  goto "Dun Morogh" 77.46 60.87 radius=20 optional when game is forever and quest 96390 is active
  complete 96390 objective=1 when game is forever and quest 96390 is active
  > KILL 10 Dark Iron Spy at Ironband's Compound
  goto "Dun Morogh" 75.24 56.91 radius=20 optional when game is forever and quest 95212 is active
  complete 95212 objective=1 when game is forever and quest 95212 is active
  > KILL Elder Snow Leopards until you have 6 Pristine Leopard Pelt
  note: The Dark Iron Spies also drop the Dark Iron Map. Keep killing spies until it drops.

step "KILL Dark Iron Spies until the Dark Iron Map drops." when game is forever and quest 96391 is not completed and quest 96391 is not active and item 274268 < 1
  label: spf96391_drop
  goto "Dun Morogh" 77.46 60.87 radius=20 optional
  collect 274268
  > KILL Dark Iron Spy until 1 Dark Iron Map drops

step "USE the Dark Iron Map to accept [Underground Map]." when game is forever and quest 96391 is not completed and quest 96391 is not active and item 274268 >= 1
  label: spf96391_accept
  use 274268
  accept 96391
  > Click the Quest Item Button.

step "Return to Earthseer Farsen up on the mountain." when game is forever and ((quest 96390 is active and quest 96390 is complete) or quest 96391 is active)
  label: spf96390_path03
  goto "Dun Morogh" 64.88 58.46 radius=20

step "TURN IN [Nip 'Em in the Bud] to Earthseer Farsen." when game is forever and quest 96390 is active and quest 96390 is complete
  label: spf96390_turnin
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  turnin 96390

step "TURN IN [Underground Map] to Earthseer Farsen." when game is forever and quest 96391 is active
  label: spf96391_turnin
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  turnin 96391

step "TURN IN [Never Saddle on Quality] to Rudra Amberstill." when game is forever and quest 95212 is active and quest 95212 is complete
  label: spf95212_turnin
  goto "Dun Morogh" 63.08 49.85 radius=20 optional
  turnin 95212

step "LEVEL CHECK: reach level 10 before continuing. Complete safe deferred quests or isolated troggs near the quarry." when level < 10
  label: dwarf105
  goto "Dun Morogh" 70.7 53.7 radius=20 optional
  grind 10

step "ACCEPT [A Visitor to Dun Morogh] from Beldin Steelgrill at Steelgrill's Depot." when game is forever and level >= 9 and quest 96408 is not completed and quest 96408 is not active
  label: cp40_final_spf96408_accept
  goto "Dun Morogh" 50.44 49.09 radius=20 optional
  accept 96408
  > Carry this to Earthseer Farsen in the Tundrid Hills after Ironforge.

step "GO TO Earthseer Farsen up on the mountain in the Tundrid Hills." when game is forever and (quest 96408 is active or (quest 96408 is completed and quest 96390 is not active and quest 96390 is not completed))
  label: cp40_final_cp40_spf96408_path01
  goto "Dun Morogh" 64.88 58.46 radius=20
  note: Farsen stands up on the mountain south of the road between Amberstill Ranch and Gol'Bolar Quarry. Use the mountain path from the road; do not climb the cliff face.

step "TURN IN [A Visitor to Dun Morogh] to Earthseer Farsen." when game is forever and quest 96408 is active
  label: cp40_final_spf96408_turnin
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  turnin 96408

step "ACCEPT [Farsen's Watch] from Earthseer Farsen." when game is forever and quest 96408 is completed and quest 96392 is not completed and quest 96392 is not active
  label: cp40_final_spf96392_accept
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  accept 96392

step "TALK to Earthseer Farsen and use Farsen's Farsight for [Farsen's Watch]." when game is forever and quest 96392 is active and quest 96392 is not complete
  label: cp40_final_spf96392_complete
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  gossip "Earthseer, please share your farsight with me." npc=264936
  complete 96392 objective=1
  > Select "Earthseer, please share your farsight with me." Watch the vision, then press Escape if the view does not end on its own.

step "TURN IN [Farsen's Watch] to Earthseer Farsen." when game is forever and quest 96392 is active and quest 96392 is complete
  label: cp40_final_spf96392_turnin
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  turnin 96392

step "ACCEPT [Nip 'Em in the Bud] from Earthseer Farsen." when game is forever and quest 96392 is completed and quest 96390 is not completed and quest 96390 is not active
  label: cp40_final_spf96390_accept
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  accept 96390

step "Finish the recovered [Nip 'Em in the Bud] quest at Ironband's Compound." when game is forever and quest 96390 is active and quest 96390 is not complete
  label: cp40_final_spies
  goto "Dun Morogh" 77.46 60.87 radius=20 optional
  complete 96390 objective=1
  > KILL 10 Dark Iron Spies.

step "TURN IN [Nip 'Em in the Bud] to Earthseer Farsen." when game is forever and quest 96390 is active and quest 96390 is complete
  label: cp40_final_96390_turnin
  goto "Dun Morogh" 64.88 58.46 radius=20 optional
  turnin 96390

step "ACCEPT [The Lost Pilot] from Pilot Hammerfoot" when quest 419 is not completed and quest 419 is not active
  label: dwarf106
  goto "Dun Morogh" 83.9 39.2 radius=20 optional
  accept 419

step "TURN IN [The Lost Pilot] to A Dwarven Corpse" when quest 419 is active
  label: dwarf107
  goto "Dun Morogh" 79.7 36.2 radius=20 optional
  turnin 419

step "ACCEPT [A Pilot's Revenge] from A Dwarven Corpse" when (quest 417 is not completed and quest 417 is not active) and quest 419 is completed
  label: dwarf108
  goto "Dun Morogh" 79.7 36.2 radius=20 optional
  accept 417

step "KILL Mangeclaw and loot Mangy Claw; verify Hildelve's Journal is in your bags for [A Pilot's Revenge]" when quest 417 is active
  label: dwarf109
  goto "Dun Morogh" 78.3 37.8 radius=20 optional
  complete 417 objective="Mangy Claw"

step "TURN IN [A Pilot's Revenge] to Pilot Hammerfoot" when quest 417 is active
  label: dwarf110
  goto "Dun Morogh" 83.9 39.2 radius=20 optional
  turnin 417

step "From the Lost Pilot area follow the Dun Morogh road southeast to South Gate Pass; do not enter Loch Modan through North Gate Pass first."
  label: dwarf111
  goto "Dun Morogh" 83.1 62.5 radius=20

step "TURN IN [Shimmer Stout] to Mountaineer Barleybrew" when quest 413 is active
  label: dwarf112
  goto "Dun Morogh" 86.3 48.8 radius=20 optional
  turnin 413

step "ACCEPT [Stout to Kadrell] from Mountaineer Barleybrew" when (quest 414 is not completed and quest 414 is not active) and quest 413 is completed
  label: dwarf113
  goto "Dun Morogh" 86.3 48.8 radius=20 optional
  accept 414

step "ENTER Loch Modan through South Gate Pass and follow the road to the southern guard tower."
  label: dwarf114
  note: 06 | Loch Modan southern trogg circuit
  goto "Loch Modan" 22.1 73.1 radius=20

step "ACCEPT [In Defense of the King's Lands] from Mountaineer Cobbleflint" when quest 224 is not completed and quest 224 is not active
  label: dwarf115
  goto "Loch Modan" 22.1 73.1 radius=20 optional
  accept 224

step "ACCEPT [The Trogg Threat] from Captain Rugelfuss" when quest 267 is not completed and quest 267 is not active
  label: dwarf116
  goto "Loch Modan" 23.2 73.7 radius=20 optional
  accept 267

step "In Defense of the King's Lands and nearby quests" when (quest 224 is active) or (quest 267 is active)
  label: grouped_dwarf117
  goto "Loch Modan" 31.4 72.3 radius=20 optional when quest 224 is active
  complete 224 objective=1 when quest 224 is active
  > KILL 10 Stonesplinter Troggs.
  goto "Loch Modan" 32.5 74.8 radius=20 optional when quest 224 is active
  complete 224 objective=2 when quest 224 is active
  > KILL 10 Stonesplinter Scouts.
  note: Hunt around the southern trogg camp.
  goto "Loch Modan" 31.4 72.3 radius=20 optional when quest 267 is active
  complete 267 when quest 267 is active
  > LOOT 8 Trogg Stone Teeth (80% from Stonesplinter Troggs); finish only missing teeth

step "TURN IN [In Defense of the King's Lands] to Mountaineer Cobbleflint" when quest 224 is active
  label: dwarf120
  goto "Loch Modan" 22.1 73.1 radius=20 optional
  turnin 224

step "TURN IN [The Trogg Threat] to Captain Rugelfuss" when quest 267 is active
  label: dwarf121
  goto "Loch Modan" 23.2 73.7 radius=20 optional
  turnin 267

step "FOLLOW the road north into Thelsamar."
  label: dwarf122
  goto "Loch Modan" 33.9 51.0 radius=20

step "TURN IN [Stout to Kadrell] to Mountaineer Kadrell" when quest 414 is active
  label: dwarf123
  goto "Loch Modan" 32.7 49.7 radius=20 optional
  turnin 414

step "ACCEPT [Rat Catching] from Mountaineer Kadrell" when quest 416 is not completed and quest 416 is not active
  label: dwarf124
  goto "Loch Modan" 32.7 49.7 radius=20 optional
  accept 416

step "ACCEPT [Mountaineer Stormpike's Task] from Mountaineer Kadrell" when quest 1339 is not completed and quest 1339 is not active
  label: dwarf125
  goto "Loch Modan" 32.7 49.7 radius=20 optional
  accept 1339

step "ACCEPT [Thelsamar Blood Sausages] from Vidra Hearthstove" when quest 418 is not completed and quest 418 is not active
  label: dwarf126
  goto "Loch Modan" 34.8 49.3 radius=20 optional
  accept 418

step "ACCEPT [Honor Students] from Brock Stoneseeker" when quest 6387 is not completed and quest 6387 is not active
  label: dwarf127
  goto "Loch Modan" 37.0 47.8 radius=20 optional
  accept 6387

step "LEARN Thelsamar flight path from Thorgrum Borrelson."
  label: dwarf128
  goto "Loch Modan" 33.9 51.0 radius=20 optional
  taxi "Thelsamar"

step "TURN IN [Honor Students] to Thorgrum Borrelson" when quest 6387 is active
  label: dwarf129
  goto "Loch Modan" 33.9 51.0 radius=20 optional
  turnin 6387

step "ACCEPT [Ride to Ironforge] from Thorgrum Borrelson" when (quest 6391 is not completed and quest 6391 is not active) and quest 6387 is completed
  label: dwarf130
  goto "Loch Modan" 33.9 51.0 radius=20 optional
  accept 6391

step "FLY to Ironforge from Thorgrum Borrelson."
  label: dwarf131
  goto "Loch Modan" 33.9 51.0 radius=20 optional
  fly "Ironforge"

step "Wait until the flight lands in Ironforge."
  label: dwarf131_arrival
  enter "Ironforge"

step "TURN IN [Ride to Ironforge] to Golnir Bouldertoe" when quest 6391 is active
  label: dwarf132
  goto "Ironforge" 51.5 26.3 radius=20 optional
  turnin 6391

step "ACCEPT [Gryth Thurden] from Golnir Bouldertoe" when (quest 6388 is not completed and quest 6388 is not active) and quest 6391 is completed
  label: dwarf133
  goto "Ironforge" 51.5 26.3 radius=20 optional
  accept 6388

step "TURN IN [Gryth Thurden] to Gryth Thurden" when quest 6388 is active
  label: dwarf134
  goto "Ironforge" 55.5 47.7 radius=20 optional
  turnin 6388

step "ACCEPT [Return to Brock] from Gryth Thurden" when (quest 6392 is not completed and quest 6392 is not active) and quest 6388 is completed
  label: dwarf135
  goto "Ironforge" 55.5 47.7 radius=20 optional
  accept 6392

step "FLY back to Thelsamar from Gryth Thurden."
  label: dwarf136
  goto "Ironforge" 55.5 47.7 radius=20 optional
  fly "Thelsamar"

step "Wait until the flight lands in Loch Modan."
  label: dwarf136_arrival
  enter "Loch Modan"

step "TURN IN [Return to Brock] to Brock Stoneseeker" when quest 6392 is active
  label: dwarf137
  goto "Loch Modan" 37.0 47.8 radius=20 optional
  turnin 6392

step "SET HEARTH at Thelsamar inn."
  label: dwarf138
  goto "Loch Modan" 35.5 48.4 radius=20 optional
  hearth set
  note: Bind at Stoutlager Inn. Verify your Hearthstone tooltip shows Thelsamar / Stoutlager Inn, not Kharanos.

step "Complete Thelsamar Blood Sausages" when (quest 418 is active)
  label: grouped_dwarf139
  goto "Loch Modan" 33.6 34.1 radius=20 optional when quest 418 is active
  complete 418 objective=1 when quest 418 is active
  > LOOT 3 Boar Intestines from Mountain Boars.
  goto "Loch Modan" 30.6 32.8 radius=20 optional when quest 418 is active
  complete 418 objective=2 when quest 418 is active
  > LOOT 3 Bear Meat from Elder Black Bears.
  goto "Loch Modan" 30.5 40.9 radius=20 optional when quest 418 is active
  complete 418 objective=3 when quest 418 is active
  > LOOT 3 Spider Ichor from Forest Lurkers.
  note: Use any ingredients already in your bags; hunt only for missing amounts.

step "TURN IN [Mountaineer Stormpike's Task] to Mountaineer Stormpike" when quest 1339 is active
  label: dwarf143
  goto "Loch Modan" 24.8 18.4 radius=20 optional
  turnin 1339

step "ACCEPT [Stormpike's Order] from Mountaineer Stormpike" when quest 1338 is not completed and quest 1338 is not active
  label: dwarf144
  goto "Loch Modan" 24.8 18.4 radius=20 optional
  accept 1338

step "ACCEPT [Filthy Paws] from Mountaineer Stormpike" when quest 307 is not completed and quest 307 is not active
  label: dwarf145
  goto "Loch Modan" 24.8 18.4 radius=20 optional
  accept 307

step "KILL Tunnel Rat Vermin, Diggers or Foragers for 12 Tunnel Rat Ears (80%; about 15 kills) for [Rat Catching]" when quest 416 is active
  label: dwarf142
  goto "Loch Modan" 35.5 24.5 radius=20 optional
  complete 416

step "LOOT 4 Miners' Gear from Miners' League Crates inside Silver Stream Mine for [Filthy Paws]" when quest 307 is active and quest 307 is not complete
  label: dwarf146
  goto "Loch Modan" 35.4 24.6 radius=20 optional
  complete 307 objective=1

step "TURN IN [Filthy Paws] to Mountaineer Stormpike" when (quest 307 is active) and quest 307 is complete
  label: dwarf147
  goto "Loch Modan" 24.8 18.4 radius=20 optional
  turnin 307

step "HEARTH or return by road to Thelsamar."
  label: dwarf148
  optional
  goto "Loch Modan" 32.7 49.7 radius=40
  use 6948
  note: Use only if ready and bound to Thelsamar / Stoutlager Inn. Otherwise return on the main road. This step completes when you arrive, whether you hearth or travel.

step "Return to Thelsamar along the main road if you did not hearth." when subzone is not "Thelsamar" and subzone is not "Stoutlager Inn"
  label: dwarf148_road
  goto "Loch Modan" 32.7 49.7 radius=40

step "TURN IN [Thelsamar Blood Sausages] to Vidra Hearthstove" when quest 418 is active
  label: dwarf149
  goto "Loch Modan" 34.8 49.3 radius=20 optional
  turnin 418

step "TURN IN [Rat Catching] to Mountaineer Kadrell" when quest 416 is active
  label: dwarf150
  goto "Loch Modan" 32.7 49.7 radius=20 optional
  turnin 416

step "LEVEL CHECK: reach level 12 before continuing. Finish safe deferred objectives or isolated level-11 to 13 wildlife only if still short." when level < 12
  label: dwarf151
  goto "Loch Modan" 33.6 34.1 radius=20 optional
  grind 12

step "FLY Thelsamar to Ironforge."
  label: dwarf152
  note: 08 | Ironforge to Stormwind and Westfall handoff
  goto "Loch Modan" 33.9 51.0 radius=20 optional
  fly "Ironforge"

step "Wait until the flight lands in Ironforge."
  label: dwarf152_arrival
  enter "Ironforge"

step "ACCEPT Find Bingles from Gnoarn if available; carry for the later Loch Modan visit." when level >= 12 and quest 2039 is not completed and quest 2039 is not active
  label: dwarf154
  optional
  goto "Ironforge" 69.2 50.6 radius=20 optional
  accept 2039
  note: Carry to Bingles during the later Loch Modan visit.

step "TAKE the Deeprun Tram from Tinker Town to Stormwind."
  label: dwarf155
  goto "Ironforge" 76.5 51.2 radius=20 optional
  enter "Deeprun Tram"

step "ACCEPT [Deeprun Rat Roundup] from Monty." when level >= 10 and quest 6661 is not active and quest 6661 is not completed
  label: dg6661_accept
  accept 6661
  > Find Monty on the middle platform near the wall, on the Ironforge side of the tram.

step "USE the Rat Catcher's Flute to capture 5 Deeprun Rats." when quest 6661 is active and quest 6661 is not complete
  label: dg6661_collect
  use 17117
  complete 6661
  > Target the small grey rats on the Ironforge platform and use the flute (Quest Item Button) until 5 are captured.

step "TURN IN [Deeprun Rat Roundup] to Monty." when quest 6661 is active and quest 6661 is complete
  label: dg6661_turnin
  turnin 6661

step "ACCEPT [Me Brother, Nipsy] from Monty." when quest 6661 is completed and quest 6662 is not completed and quest 6662 is not active
  label: dg6662_accept
  accept 6662

step "Ride the Deeprun Tram to Stormwind and TURN IN [Me Brother, Nipsy]." when quest 6662 is active
  label: dg6662_turnin
  turnin 6662
  note: Board the tram and ride to the Stormwind platform. Find Nipsy on the middle platform near the wall.

step "Ride the Deeprun Tram and exit into Stormwind City."
  label: dwarf155_arrival
  enter "Stormwind City"
  note: Board at the Ironforge end; leave through the portal at the Stormwind end.

step "TURN IN [Stormpike's Order] to Furen Longbeard" when quest 1338 is active
  label: dwarf156
  goto "Stormwind City" 58.1 16.5 radius=20 optional when game is classic
  goto "Stormwind City" 64.6 37.2 radius=20 optional when game is forever
  turnin 1338

step "TAKE FP Stormwind City from Dungar Longdrink."
  label: dwarf157
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 optional when game is forever
  taxi "Stormwind City"

step "HANDOFF: Continue with Chapter 05 Westfall. Begin with the Stormwind and Goldshire quests at level 12 or higher."
  label: dwarf158
  enter "Stormwind City"
]])
