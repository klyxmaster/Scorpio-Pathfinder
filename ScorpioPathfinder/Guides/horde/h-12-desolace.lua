ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1145 "The Swarm Grows"
  quest 1205 "Deadmire"
  quest 93225 "Carved Centaur Totems"
  quest 1086 "The Flying Machine Airport"
  item 5638 "Toxic Fogger"
  item 278201 "Mirkweed Pods"
  quest 5361 "Family Tree"
  zone 1420 "Tirisfal Glades"
  zone 1458 "Undercity"
  zone 1440 "Ashenvale"
  zone 1413 "The Barrens"
  zone 1417 "Arathi Highlands"
  zone 1442 "Stonetalon Mountains"
  zone 1443 "Desolace"
  zone 1454 "Orgrimmar"
  zone 1456 "Thunder Bluff"
  quest 513 "Elixir of Agony"
  quest 515 "Elixir of Agony"
  quest 1067 "Return to Thunder Bluff"
  quest 1088 "Ordanus"
  quest 1095 "Further Instructions"
  quest 1096 "Gerenzo Wrenchwhistle"
  quest 1111 "Wharfmaster Dizzywig"
  quest 1112 "Parts for Kravel"
  quest 1131 "Steelsnap"
  quest 1136 "Frostmaw"
  quest 1178 "Goblin Sponsorship"
  quest 1180 "Goblin Sponsorship"
  quest 1361 "Regthar Deathgate"
  quest 1362 "The Kolkar of Desolace"
  quest 1365 "Khan Dez'hepah"
  quest 1366 "Centaur Bounty"
  quest 1368 "Gelkis Alliance"
  quest 1370 "Stealing Supplies"
  quest 1373 "Ongeku"
  quest 1374 "Khan Jehn"
  quest 1431 "Alliance Relations"
  quest 1432 "Alliance Relations"
  quest 1433 "Alliance Relations"
  quest 1434 "Befouled by Satyr"
  quest 1435 "The Burning of Spirits"
  quest 1436 "Alliance Relations"
  quest 1480 "The Corrupter"
  quest 1481 "The Corrupter"
  quest 1482 "The Corrupter"
  quest 1484 "The Corrupter"
  quest 5062 "Sacred Fire"
  quest 5381 "Hand of Iruxos"
  quest 5386 "Catch of the Day"
  quest 5501 "Bone Collector"
  quest 5561 "Kodo Roundup"
  quest 5581 "Portals of the Legion"
  quest 5741 "Sceptre of Light"
  quest 5763 "Hunting in Stranglethorn"
  quest 5821 "Bodyguard for Hire"
  quest 6027 "Book of the Ancients"
  quest 6132 "Get Me Out of Here!"
  quest 6134 "Ghost-o-plasm Round Up"
  quest 6142 "Clam Bait"
  quest 6143 "Other Fish to Fry"
  quest 6161 "Claim Rackmore's Treasure!"
  quest 550 "Battle of Hillsbrad"
  item 20310 "Flayed Demon Skin"
  quest 94895 "Lost Shipping Crate"
  quest 97265 "Hate the Hatefury"

guide h-12-desolace
title: Chapter 12: Desolace (31-35)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 31-35
version: 15
next: h-13-stranglethorn

step "FLY Hammerfall to Undercity; do city deliveries before the zeppelin"
  label: book0001
  goto "Arathi Highlands" 73.1 32.6 radius=20 optional
  fly "Undercity"

step "TURN IN [Elixir of Agony] to Master Apothecary Faranell" when quest 513 is active
  label: agony12
  goto "Undercity" 48.8 69.3 radius=20 optional
  turnin 513

step "ACCEPT [Elixir of Agony] from Master Apothecary Faranell" when quest 513 is completed and quest 515 is not completed and quest 515 is not active
  label: agony12accept
  goto "Undercity" 48.8 69.3 radius=20 optional
  accept 515

step "TURN IN [Battle of Hillsbrad] to Varimathras in the Royal Quarter." when quest 550 is active
  label: spf12_550_turnin
  goto "Undercity" 56.2 92.2 radius=20 optional
  turnin 550

step "EXIT Undercity to the zeppelin tower in Tirisfal; board the Orgrimmar zeppelin"
  label: zepp12
  goto "Tirisfal Glades" 61.8 59 radius=20

step "ACCEPT [A Donation of Silk] from Rashona Straglash. [IF YOU HAVE 60 SILK CLOTH]"
  label: book0002
  goto "Orgrimmar" 63.6 51.2 radius=20 optional

step "TURN IN [A Donation of Silk] to Rashona Straglash. [IF YOU HAVE 60 SILK CLOTH]"
  label: book0003
  goto "Orgrimmar" 63.6 51.2 radius=20 optional

step "ACCEPT [A Donation of Silk] from Vehena. [Darkspear donation  -  IF YOU HAVE 60 SILK CLOTH]"
  label: book0004
  goto "Orgrimmar" 37.7 87.9 radius=20 optional

step "TURN IN [A Donation of Silk] to Vehena. [IF YOU HAVE 60 SILK CLOTH]"
  label: book0005
  goto "Orgrimmar" 37.7 87.9 radius=20 optional

step "ACCEPT [Alliance Relations] from Craven Drok." when quest 1431 is not completed and quest 1431 is not active
  label: book0006
  goto "Orgrimmar" 51.3 45.9 radius=20 optional
  accept 1431

step "TURN IN [Alliance Relations] to Keldran." when quest 1431 is active
  label: book0007
  goto "Orgrimmar" 22.6 52.6 radius=20 optional
  turnin 1431

step "ACCEPT [Alliance Relations] from Keldran." when quest 1432 is not completed and quest 1432 is not active and quest 1431 is completed
  label: book0008
  goto "Orgrimmar" 22.6 52.6 radius=20 optional
  accept 1432

step "FLY Orgrimmar  to  the Crossroads (Orgrimmar 45.1, 63.9)."
  label: book0009
  goto "Orgrimmar" 45.1 63.9 radius=20 optional
  fly "Crossroads"

step "TURN IN [Regthar Deathgate] to Regthar Deathgate." when quest 1361 is active
  label: book0010
  goto "The Barrens" 45.3 28.4 radius=20 optional
  turnin 1361

step "ACCEPT [The Kolkar of Desolace] from Regthar Deathgate." when quest 1362 is not completed and quest 1362 is not active
  label: book0011
  goto "The Barrens" 45.3 28.4 radius=20 optional
  accept 1362

step "ACCEPT [The Swarm Grows] from Korran beside the Crossroads flight master; carry to Belgrom in Chapter 15." when level >= 29 and quest 1145 is not active and quest 1145 is not completed
  label: cp70_swarm_intro
  goto "The Barrens" 51.1 29.6 radius=20 optional
  accept 1145

step "FLY Crossroads  to  Ratchet (The Barrens 51.5, 30.3)."
  label: book0012
  goto "The Barrens" 51.5 30.3 radius=20 optional
  fly "Ratchet"

step "TURN IN [Wharfmaster Dizzywig] to Wharfmaster Dizzywig. [IF CARRIED]" when quest 1111 is active
  label: book0013
  goto "The Barrens" 63.4 38.5 radius=20 optional
  turnin 1111

step "ACCEPT [Parts for Kravel] from Wharfmaster Dizzywig." when quest 1112 is not completed and quest 1112 is not active and quest 1111 is completed
  label: book0014
  goto "The Barrens" 63.4 38.5 radius=20 optional
  accept 1112

step "TURN IN [Goblin Sponsorship] to Gazlowe. [IF CARRIED]" when quest 1178 is active
  label: book0015
  goto "The Barrens" 62.7 36.2 radius=20 optional
  turnin 1178

step "ACCEPT [Goblin Sponsorship] from Gazlowe. [carry to Booty Bay  -  Chapter 13]" when quest 1180 is not completed and quest 1180 is not active and quest 1178 is completed
  label: book0016
  goto "The Barrens" 62.7 36.2 radius=20 optional
  accept 1180

step "FLY Ratchet  to  Thunder Bluff (The Barrens 63.1, 37.2)."
  label: book0017
  goto "The Barrens" 63.1 37.2 radius=20 optional
  fly "Thunder Bluff"

step "TURN IN [Return to Thunder Bluff] to Apothecary Zamah." when quest 1067 is active
  label: book0018
  goto "Thunder Bluff" 22.8 20.9 radius=20 optional
  turnin 1067

step "ACCEPT [The Flying Machine Airport] from Apothecary Zamah." when quest 1086 is not active and quest 1086 is not completed and quest 1067 is completed
  label: get1086
  goto "Thunder Bluff" 22.8 20.9 radius=20 optional
  accept 1086
  note: Use the fogger on the Gerenzo trip. Return to Zamah in Chapter 19.

step "TURN IN [Sacred Fire] to Magatha Grimtotem. [IF CARRIED]" when quest 5062 is active
  label: book0019
  goto "Thunder Bluff" 69.9 30.9 radius=20 optional
  turnin 5062

step "TURN IN [Steelsnap] to Melor Stonehoof. [IF COMPLETED]" when quest 1131 is active and quest 1131 is complete
  label: book0020
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  turnin 1131

step "ACCEPT [Frostmaw] from Melor Stonehoof. [Frostmaw  -  Alterac, Chapter 15]" when quest 1131 is completed and quest 1136 is not completed and quest 1136 is not active
  label: book0021
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  accept 1136

step "ACCEPT [Deadmire] from Melor Stonehoof if offered; carry until the Chapter 18 Dustwallow circuit." when quest 1205 is not active and quest 1205 is not completed
  label: cp67_deadmire_accept
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  optional
  accept 1205

step "FLY Thunder Bluff  to  Sun Rock Retreat (Thunder Bluff 47.0, 49.8)."
  label: book0022
  goto "Thunder Bluff" 47 49.8 radius=20 optional
  fly "Sun Rock Retreat"

step "TURN IN [Further Instructions] to Ziz Fizziks." when quest 1095 is active
  label: book0023
  goto "Stonetalon Mountains" 59 62.6 radius=20 optional
  turnin 1095

step "ACCEPT [Gerenzo Wrenchwhistle] from Ziz Fizziks." when quest 1095 is completed and quest 1096 is not completed and quest 1096 is not active
  label: book0024
  goto "Stonetalon Mountains" 59 62.6 radius=20 optional
  accept 1096

step "KILL Gerenzo Wrenchwhistle around (Stonetalon Mountains 63.6, 40.2) until you have 1 Gerenzo's Mechanical Arm for [Gerenzo Wrenchwhistle]." when quest 1096 is active
  label: book0025
  goto "Stonetalon Mountains" 63.6 40.2 radius=20 optional
  complete 1096
  > KILL Gerenzo Wrenchwhistle until you have 1 Gerenzo's Mechanical Arm

step "USE the Toxic Fogger under the Windshear platform for [The Flying Machine Airport]." when quest 1086 is active and quest 1086 is not complete
  label: spf12_1086_obj1
  goto "Stonetalon Mountains" 66.52 45.48 radius=20 optional
  use 5638
  complete 1086 objective=1
  > Under the platform.

step "TURN IN [Gerenzo Wrenchwhistle] to Ziz Fizziks." when (quest 1096 is active) and quest 1096 is complete
  label: book0026
  goto "Stonetalon Mountains" 59 62.6 radius=20 optional
  turnin 1096

step "COLLECT 30 Mirkweed Pods for [Pigments for Paints]." when game is forever and quest 97538 is active and item 278201 < 30
  label: spf12_97538_obj1
  goto "Stonetalon Mountains" 48.52 40.24 radius=20 optional
  collect 278201 count=30 for=97538
  > Tall bushy plants.
  > Underwater.

step "ACCEPT [Ordanus] from Braelyn Firehand." when quest 1088 is not completed and quest 1088 is not active and quest 1087 is completed
  label: book0027
  goto "Stonetalon Mountains" 45.9 60.4 radius=20 optional
  accept 1088

step "KILL Keeper Ordanus at the top of the tree in Raynewood Retreat; loot his head. Use the nearest known flight path to Ashenvale and return via Stonetalon" when quest 1088 is active
  label: book0028
  goto "Ashenvale" 61.7 51.8 radius=20 optional
  complete 1088

step "TURN IN [Ordanus] to Braelyn Firehand." when (quest 1088 is active) and quest 1088 is complete
  label: book0029
  goto "Stonetalon Mountains" 45.9 60.4 radius=20 optional
  turnin 1088

step "GO TO South from Stonetalon into Desolace to Ghost Walker Post (56.0, 60.0)."
  label: book0030
  goto "Desolace" 56 60 radius=20

step "ACCEPT [Gelkis Alliance] from Gurda Wildmane." when quest 1368 is not completed and quest 1368 is not active
  label: book0031
  goto "Desolace" 56.3 59.7 radius=20 optional
  accept 1368

step "ACCEPT [Carved Centaur Totems] from Gurda Wildmane." when game is forever and quest 93225 is not completed and quest 93225 is not active
  label: forever93225accept
  goto "Desolace" 56.3 59.7 radius=20 optional
  accept 93225

step "TURN IN [The Kolkar of Desolace] to Felgur Twocuts." when quest 1362 is active
  label: book0034
  goto "Desolace" 56.2 59.6 radius=20 optional
  turnin 1362

step "ACCEPT [Khan Dez'hepah] from Felgur Twocuts." when quest 1365 is not completed and quest 1365 is not active and quest 1362 is completed
  label: book0035
  goto "Desolace" 56.2 59.6 radius=20 optional
  accept 1365

step "TURN IN [Alliance Relations] to Takata Steelblade." when quest 1432 is active
  label: book0036
  goto "Desolace" 52.6 54.4 radius=20 optional
  turnin 1432

step "ACCEPT [Alliance Relations] from Takata Steelblade." when quest 1433 is not completed and quest 1433 is not active and quest 1432 is completed
  label: book0037
  goto "Desolace" 52.6 54.4 radius=20 optional
  accept 1433

step "ACCEPT [Befouled by Satyr] from Takata Steelblade." when quest 1434 is not completed and quest 1434 is not active and quest 1432 is completed
  label: book0038
  goto "Desolace" 52.6 54.4 radius=20 optional
  accept 1434

step "TURN IN [Alliance Relations] to Maurin Bonesplitter." when quest 1433 is active
  label: book0039
  goto "Desolace" 52.2 53.4 radius=20 optional
  turnin 1433

step "ACCEPT [The Burning of Spirits] from Maurin Bonesplitter." when quest 1435 is not completed and quest 1435 is not active and quest 1433 is completed
  label: book0040
  goto "Desolace" 52.2 53.4 radius=20 optional
  accept 1435

step "TURN IN [Family Tree] to Nataka Longhorn." when quest 5361 is active
  label: spf12_5361_turnin
  goto "Desolace" 55.41 55.81 radius=20 optional
  turnin 5361

step "ACCEPT [Catch of the Day] from Nataka Longhorn." when quest 5386 is not completed and quest 5386 is not active
  label: book0064
  goto "Desolace" 55.4 55.8 radius=20 optional
  accept 5386

step "GO TO South-west to Shadowprey Village (25.0, 71.0)."
  label: book0059
  goto "Desolace" 25 71 radius=20

step "TAKE FP Thalon, Shadowprey Village (21.6, 74.0)."
  label: book0060
  goto "Desolace" 21.6 74 radius=20 optional
  taxi "Shadowprey Village"

step "ACCEPT [Lost Shipping Crate] from the Lost Shipping Crate." when game is forever and level >= 36 and quest 94895 is not active and quest 94895 is not completed and quest 94930 is not active and quest 94930 is not completed
  label: get94895
  goto "Desolace" 23.4 72.6 radius=20 optional
  accept 94895
  note: Only if already 36. Carry the crate to Friz in Riverglades.

step "SET hearth at Shadowprey Village for the Desolace circuits"
  label: deshearth
  goto "Desolace" 24.1 68.3 radius=20
  hearth set="Shadowprey Village"

step "ACCEPT [Hate the Hatefury] from Aka'rai." when game is forever and level >= 28 and quest 97265 is not active and quest 97265 is not completed
  label: get97265
  goto "Desolace" 25.2 67.4 radius=20 optional
  accept 97265

step "ACCEPT [Clam Bait] from Mai'Lahii." when quest 6142 is not completed and quest 6142 is not active
  label: book0061
  goto "Desolace" 22.6 72 radius=20 optional
  accept 6142

step "ACCEPT [Other Fish to Fry ] from Drulzegar Skraghook." when quest 6143 is not completed and quest 6143 is not active
  label: book0062
  goto "Desolace" 23.3 72.9 radius=20 optional
  accept 6143

step "ACCEPT [Hand of Iruxos] from Taiga Wisemane." when quest 5381 is not completed and quest 5381 is not active
  label: book0063
  goto "Desolace" 25.8 68.2 radius=20 optional
  accept 5381
  optional

step "ACCEPT [Hunting in Stranglethorn] from Roon Wildmane. [carry to Hemet Nesingwary, Stranglethorn]" when quest 5763 is not completed and quest 5763 is not active
  label: book0065
  goto "Desolace" 25 72.3 radius=20 optional
  accept 5763

step "COLLECT 10 shellfish from traps offshore Shadowprey Village; trade five at a time with Jinar'Zillen for two Bloodbelly Fish" when quest 5386 is active
  label: book0071
  goto "Desolace" 23 78 radius=20 optional
  complete 5386

step "ACCEPT [Bone Collector] from Bibbly F'utzbuckle." when quest 5501 is not completed and quest 5501 is not active
  label: book0033
  goto "Desolace" 62.3 39 radius=20 optional
  accept 5501

step "ACCEPT [Kodo Roundup] from Smeed Scrabblescrew." when quest 5561 is not completed and quest 5561 is not active
  label: book0032
  goto "Desolace" 60.9 61.9 radius=20 optional
  accept 5561

step "Kodo Roundup and nearby quests" when (quest 5561 is active) or (quest 5501 is active)
  label: grouped_book0041
  goto "Desolace" 56 63 radius=20 optional when quest 5561 is active
  use 13892
  complete 5561 when quest 5561 is active
  > USE Kodo Kombobulator on a wild kodo at the graveyard, lead it to Smeed, then speak to the tamed kodo after Smeed inspects it. Repeat for five
  goto "Desolace" 51.9 59.5 radius=20 optional when quest 5501 is active
  complete 5501 when quest 5501 is active
  > LOOT 10 Kodo Bone from Kodo Bones / Kodo Bones

step "TURN IN [Kodo Roundup] to Smeed Scrabblescrew." when (quest 5561 is active) and quest 5561 is complete
  label: book0050
  goto "Desolace" 60.9 61.9 radius=20 optional
  turnin 5561

step "Khan Dez'hepah and nearby quests" when (quest 1365 is active) or (quest 1366 is active) or (game is forever and quest 93225 is active)
  label: grouped_book0043
  goto "Desolace" 73 47 radius=20 optional when quest 1365 is active
  complete 1365 when quest 1365 is active
  > KILL Khan Dez'hepah near Kolkar Village and loot his head
  goto "Desolace" 73 47 radius=20 optional when quest 1366 is active
  complete 1366 when quest 1366 is active
  > KILL Kolkar centaur around Kolkar Village for 15 Centaur Ears; do not attack Gelkis
  complete 93225 when game is forever and quest 93225 is active
  > LOOT 5 Carved Centaur Totems from the same Kolkar

step "ACCEPT [Sceptre of Light] from Azore Aldamort." when quest 5741 is not completed and quest 5741 is not active
  label: book0086
  goto "Desolace" 38.9 27.2 radius=20 optional
  accept 5741

step "ACCEPT [Claim Rackmore's Treasure!] from Rackmore's Log." when quest 6161 is not completed and quest 6161 is not active
  label: book0087
  goto "Desolace" 36.1 30.4 radius=20 optional
  accept 6161

step "CHANNEL the Burning Gem on low-health Burning Blade mobs at Thunder Axe Fortress before they die; repeat for 15 Infused Burning Gems" when quest 1435 is active
  label: book0048
  goto "Desolace" 55 30 radius=20 optional
  use 6436
  complete 1435

step "ENTER Thunder Axe Fortress and open the Demon Box in the main building; defeat the summoned demon and loot its quest item" when quest 5381 is active
  label: book0070
  goto "Desolace" 55.7 29.9 radius=20 optional
  complete 5381

step "KILL Burning Blade Seer around (55.2, 30.1) until you have 1 Sceptre of Light for [Sceptre of Light]." when quest 5741 is active
  label: book0091
  goto "Desolace" 55.2 30.1 radius=20 optional
  complete 5741
  > KILL Burning Blade Seer until you have 1 Sceptre of Light

step "Kill Burning Blade cultists in the fortress until you loot Flayed Demon Skin." when quest 1480 is not active and quest 1480 is not completed and item 20310 < 1
  label: skin1480
  goto "Desolace" 55 29 radius=20 optional
  collect 20310 count=1

step "Use Flayed Demon Skin to ACCEPT [The Corrupter]." when (quest 1480 is not completed and quest 1480 is not active) and item 20310 >= 1
  label: book0049
  goto "Desolace" 55 29 radius=20 optional
  use 20310
  accept 1480

step "TURN IN [Bone Collector] to Bibbly F'utzbuckle." when (quest 5501 is active) and quest 5501 is complete
  label: book0051
  goto "Desolace" 62.3 39 radius=20 optional
  turnin 5501

step "TURN IN [Khan Dez'hepah] to Felgur Twocuts." when (quest 1365 is active) and quest 1365 is complete
  label: book0052
  goto "Desolace" 56.2 59.6 radius=20 optional
  turnin 1365

step "ACCEPT [Centaur Bounty] from Felgur Twocuts." when quest 1366 is not completed and quest 1366 is not active and quest 1365 is completed
  label: spf12_1366_accept
  goto "Desolace" 56.2 59.6 radius=20 optional
  accept 1366

step "TURN IN [Carved Centaur Totems] to Gurda Wildmane." when game is forever and quest 93225 is active and quest 93225 is complete
  label: forever93225turnin
  goto "Desolace" 56.3 59.7 radius=20 optional
  turnin 93225
  note: Save the Gelkis choice for the return visit. SKIP [Buying Friendship: Magram] because it conflicts with Gelkis.

step "TURN IN [The Burning of Spirits] to Maurin Bonesplitter." when (quest 1435 is active) and quest 1435 is complete
  label: book0055
  goto "Desolace" 52.2 53.4 radius=20 optional
  turnin 1435

step "TURN IN [The Corrupter] to Maurin Bonesplitter. [IF THE SKIN DROPPED]" when quest 1480 is active
  label: book0057
  goto "Desolace" 52.2 53.4 radius=20 optional
  turnin 1480

step "ACCEPT [The Corrupter] from Maurin Bonesplitter." when quest 1480 is completed and quest 1481 is not completed and quest 1481 is not active
  label: book0058
  goto "Desolace" 52.2 53.4 radius=20 optional
  accept 1481

step "ACCEPT [Alliance Relations] from Takata Steelblade. [carry to Keldran, Orgrimmar]" when quest 1436 is not completed and quest 1436 is not active and quest 1435 is completed
  label: book0056
  goto "Desolace" 52.6 54.4 radius=20 optional
  accept 1436

step "Complete the Hatefury hunting circuit at Sargeron" when (game is forever and quest 97265 is active and quest 97265 is not complete) or (quest 1434 is active and quest 1434 is not complete) or (quest 1481 is active and quest 1481 is not complete)
  label: sargeron12
  goto "Desolace" 75.4 14.2 radius=20 optional
  complete 97265 objective=1 when game is forever and quest 97265 is active
  > Kill 2 Hatefury Tricksters
  complete 97265 objective=2 when game is forever and quest 97265 is active
  > Kill 2 Hatefury Hellcallers
  complete 97265 objective=3 when game is forever and quest 97265 is active
  > Kill 2 Hatefury Shadowstalkers
  complete 97265 objective=4 when game is forever and quest 97265 is active
  > Kill 2 Hatefury Felsworn
  complete 97265 objective=5 when game is forever and quest 97265 is active
  > Kill 2 Hatefury Rogues
  complete 1434 objective=1 when quest 1434 is active
  > Kill 7 Hatefury Rogues
  complete 1434 objective=2 when quest 1434 is active
  > Kill 7 Hatefury Felsworn
  complete 1434 objective=3 when quest 1434 is active
  > Kill 7 Hatefury Betrayers
  complete 1434 objective=4 when quest 1434 is active
  > Kill 7 Hatefury Hellcallers
  complete 1481 when quest 1481 is active
  > Collect 1 Shadowstalker Scalp
  note: Hunt the edge of the camp; do not pull multiple casters.

step "TURN IN [Befouled by Satyr] to Takata Steelblade." when (quest 1434 is active) and quest 1434 is complete
  label: book0054
  goto "Desolace" 52.6 54.4 radius=20 optional
  turnin 1434

step "TURN IN [The Corrupter] to Maurin Bonesplitter." when (quest 1481 is active) and quest 1481 is complete
  label: book0108
  goto "Desolace" 52.2 53.4 radius=20 optional
  turnin 1481

step "ACCEPT [The Corrupter] from Maurin Bonesplitter." when quest 1481 is completed and quest 1482 is not completed and quest 1482 is not active
  label: book0109
  goto "Desolace" 52.2 53.4 radius=20 optional
  accept 1482

step "TURN IN [Sceptre of Light] to Azore Aldamort." when (quest 5741 is active) and quest 5741 is complete
  label: book0092
  goto "Desolace" 38.9 27.2 radius=20 optional
  turnin 5741

step "ACCEPT [Book of the Ancients] from Azore Aldamort." when quest 6027 is not completed and quest 6027 is not active and quest 5741 is completed
  label: book0095
  goto "Desolace" 38.9 27.2 radius=20 optional
  accept 6027

step "KILL Drysnap Pincer / Drysnap Crawler around (32.8, 32.4) until you have 1 Rackmore's Silver Key for [Claim Rackmore's Treasure!]." when quest 6161 is active
  label: book0088
  goto "Desolace" 32.8 32.4 radius=20 optional
  complete 6161 objective=1

step "KILL Slitherblade Naga / Slitherblade Sorceress / Slitherblade Warrior around (37.0, 23.0) until you have 1 Rackmore's Golden Key for [Claim Rackmore's Treasure!]." when quest 6161 is active
  label: book0089
  goto "Desolace" 37 23 radius=20 optional
  complete 6161 objective=2

step "Clam Bait and nearby quests" when (quest 6142 is active) or (quest 6143 is active) or (quest 1482 is active)
  label: grouped_book0066
  goto "Desolace" 34 23 radius=20 optional when quest 6142 is active
  complete 6142 when quest 6142 is active
  > KILL Slitherblade naga and open their clams for 10 Soft-shelled Clam Meat
  goto "Desolace" 32.5 21 radius=20 optional when quest 6143 is active
  complete 6143 objective=1 when quest 6143 is active
  complete 6143 objective=2 when quest 6143 is active
  complete 6143 objective=3 when quest 6143 is active
  note: KILL 7 Slitherblade Myrmidon; KILL 7 Slitherblade Naga; KILL 5 Slitherblade Sorceress.
  goto "Desolace" 37 23 radius=20 optional when quest 6143 is active
  goto "Desolace" 33.7 20.6 radius=20 optional when quest 6143 is active
  goto "Desolace" 33 22.1 radius=20 optional when quest 1482 is active
  complete 1482 when quest 1482 is active
  > KILL Slitherblade Oracle until you have 1 Oracle Crystal

step "TURN IN [Claim Rackmore's Treasure!] at Rackmore's Chest." when (quest 6161 is active) and quest 6161 is complete
  label: book0090
  goto "Desolace" 30 8.7 radius=20 optional
  turnin 6161

step "USE the Gem of the Serpent at the Serpent Statue on Ranazjar Isle to summon Lord Kragaru; defeat him and loot the Book of the Ancients" when quest 6027 is active
  label: book0096
  goto "Desolace" 28 6 radius=20 optional
  use 15766
  complete 6027

step "TURN IN [Book of the Ancients] to Azore Aldamort." when (quest 6027 is active) and quest 6027 is complete
  label: book0097
  goto "Desolace" 38.9 27.2 radius=20 optional
  turnin 6027

step "TURN IN [The Corrupter] to Maurin Bonesplitter." when (quest 1482 is active) and quest 1482 is complete
  label: book0111
  goto "Desolace" 52.2 53.4 radius=20 optional
  turnin 1482

step "ACCEPT [The Corrupter] from Maurin Bonesplitter." when quest 1482 is completed and quest 1484 is not completed and quest 1484 is not active
  label: book0112
  goto "Desolace" 52.2 53.4 radius=20 optional
  accept 1484

step "TURN IN [The Corrupter] to Takata Steelblade." when quest 1484 is active
  label: book0113
  goto "Desolace" 52.6 54.4 radius=20 optional
  turnin 1484

step "TURN IN [Catch of the Day] to Nataka Longhorn." when (quest 5386 is active) and quest 5386 is complete
  label: book0076
  goto "Desolace" 55.4 55.8 radius=20 optional
  turnin 5386

step "HEARTH to Shadowprey if ready; otherwise return along the road"
  label: returnshadow
  goto "Desolace" 21.6 74 radius=20

step "TURN IN [Hate the Hatefury] to Aka'rai." when game is forever and quest 97265 is active and quest 97265 is complete
  label: give97265
  goto "Desolace" 25.2 67.4 radius=20 optional
  turnin 97265

step "TURN IN [Clam Bait] to Mai'Lahii." when (quest 6142 is active) and quest 6142 is complete
  label: book0073
  goto "Desolace" 22.6 72 radius=20 optional
  turnin 6142

step "TURN IN [Other Fish to Fry ] to Drulzegar Skraghook." when (quest 6143 is active) and quest 6143 is complete
  label: book0074
  goto "Desolace" 23.3 72.9 radius=20 optional
  turnin 6143

step "TURN IN [Hand of Iruxos] to Taiga Wisemane." when (quest 5381 is active) and quest 5381 is complete
  label: book0075
  goto "Desolace" 25.8 68.2 radius=20 optional
  turnin 5381
  optional

step "ACCEPT [Portals of the Legion] from Taiga Wisemane." when quest 5581 is not completed and quest 5581 is not active and quest 5381 is completed
  label: book0077
  goto "Desolace" 25.8 68.2 radius=20 optional
  accept 5581
  optional

step "CLICK the portals while carrying the Hand of Iruxos in Mannoroc Coven, defeat the summoned guards, and repeat until all six portal credits are recorded" when quest 5581 is active
  label: book0078
  goto "Desolace" 53.90 79.14 radius=20 optional
  optional
  complete 5581
  > Click the purple stone circles (Demon Portals); kill each Demon Portal Guardian that appears.

step "TURN IN [Portals of the Legion] to Taiga Wisemane." when (quest 5581 is active) and quest 5581 is complete
  label: book0079
  goto "Desolace" 25.8 68.2 radius=20 optional
  turnin 5581
  optional

step "KILL Magram centaur at Magram Village until friendly with Gelkis; save 15 ears for Centaur Bounty" when quest 1368 is active
  label: gelkisrep
  goto "Desolace" 71 73 radius=20 optional
  complete 1368
  complete 1366 when quest 1366 is active

step "TURN IN [Gelkis Alliance] to Uthek the Wise." when quest 1368 is active and quest 1368 is complete
  label: book0080
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1368

step "ACCEPT [Stealing Supplies] from Uthek the Wise." when quest 1368 is completed and quest 1370 is not completed and quest 1370 is not active
  label: book0081
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 1370

step "LOOT 6 Crudely Dried Meat from Magram supply sacks at Magram Village" when quest 1370 is active
  label: book0082
  goto "Desolace" 71 73 radius=20 optional
  complete 1370

step "TURN IN [Stealing Supplies] to Uthek the Wise." when (quest 1370 is active) and quest 1370 is complete
  label: book0084
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1370

step "ACCEPT [Ongeku] from Uthek the Wise." when quest 1373 is not completed and quest 1373 is not active and quest 1370 is completed
  label: book0085
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 1373

step "CARRY Ongeku to Swamp of Sorrows in chapter 15; the Draenethyst Shard cannot be obtained in Desolace" when quest 1373 is active
  label: ongekucarry

step "FOR THE NEXT DESOLACE VISIT: turn in Ongeku after chapter 15; in Classic follow Khan Jehn (1374); in Forever follow Nerlokh's Valley of Bones storyline and Khan Jehn (93128) at suitable level."
  label: onwardgelkis

step "SKIP [Bodyguard for Hire] on the solo route. Caravan ambush escort." when quest 5821 is not completed and quest 5821 is not active
  label: book0093
  goto "Desolace" 39.5 78.1 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "ESCORT the Gizelton caravan through the ambush if present; wait for credit" when quest 5821 is active
  label: caravanescort
  goto "Desolace" 39.5 78.1 radius=20
  optional

step "TURN IN [Bodyguard for Hire ] to Smeed Scrabblescrew. [OPTIONAL]" when (quest 5821 is active and quest 5821 is complete) and quest 5821 is complete
  label: book0094
  goto "Desolace" 60.9 61.9 radius=20 optional
  turnin 5821
  optional

step "SKIP [Get Me Out of Here!] on the solo route. Cage rescue escort." when quest 6132 is not completed and quest 6132 is not active
  label: book0098
  optional
  goto "Desolace" 33.9 53.5 radius=20 optional
  note: Accept manually only if you choose this detour.

step "ESCORT Melizza safely to Hornizz; let the event finish before turning in" when quest 6132 is active
  label: melizzaescort
  optional
  goto "Desolace" 33.9 53.5 radius=20 optional
  complete 6132

step "TURN IN [Get Me Out of Here!] to Hornizz Brimbuzzle." when (quest 6132 is active and quest 6132 is complete) and quest 6132 is complete
  label: book0099
  goto "Desolace" 47.8 61.8 radius=20 optional
  turnin 6132

step "ACCEPT [Ghost-o-plasm Round Up] from Hornizz Brimbuzzle." when quest 6134 is not completed and quest 6134 is not active
  label: book0100
  goto "Desolace" 47.8 61.8 radius=20 optional
  accept 6134

step "TURN IN [Centaur Bounty] to Felgur Twocuts. [back at Ghost Walker Post]" when (quest 1366 is active) and quest 1366 is complete
  label: book0114
  goto "Desolace" 56.2 59.6 radius=20 optional
  turnin 1366

step "USE the Ghost Magnet at the Valley of Bones; gather eight Ghost-o-plasm from summoned undead" when quest 6134 is active
  label: book0101
  goto "Desolace" 64 91 radius=20 optional
  use 15848
  complete 6134

step "TURN IN [Ghost-o-plasm Round Up] to Hornizz Brimbuzzle." when (quest 6134 is active) and quest 6134 is complete
  label: book0102
  goto "Desolace" 47.8 61.8 radius=20 optional
  turnin 6134

step "RETURN to Shadowprey for the chapter 13 flight; retain completed delivery quests"
  label: desexit
  goto "Desolace" 21.6 74 radius=20
]])
