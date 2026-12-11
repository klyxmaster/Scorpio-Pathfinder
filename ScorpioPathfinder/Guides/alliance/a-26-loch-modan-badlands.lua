ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 79975 "Eagle's Fist"
  quest 79974 "Wet Job"
  quest 700 "A King's Tribute"
  quest 689 "A King's Tribute"
  quest 274 "A Dark Threat Looms"
  quest 653 "Myzrael's Allies"
  quest 1457 "The Karnitol Shipwreck"
  quest 712 "Study of the Elements: Rock"
  quest 720 "A Sign of Hope"
  quest 711 "Study of the Elements: Rock"
  quest 710 "Study of the Elements: Rock"
  quest 692 "The Lost Fragments"
  quest 687 "Theldurin the Lost"
  zone 1418 "Badlands"
  zone 1419 "Blasted Lands"
  zone 1455 "Ironforge"
  zone 1432 "Loch Modan"
  quest 703 "Barbecued Buzzard Wings"
  quest 707 "Ironband Wants You!"
  quest 718 "Mirages"
  quest 719 "A Dwarf and His Tools"
  quest 733 "Scrounging"
  quest 738 "Find Agmond"
  quest 739 "Murdaloc"
  quest 2500 "Badlands Reagent Run"

guide a-26-loch-modan-badlands
title: Chapter 26: Loch Modan to Badlands (40-42)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 40-42
version: 8
next: a-26a-riverglades
next-classic: a-27-tanaris
next-forever: a-26a-riverglades

step "FLY Nethergarde Keep  to  Ironforge (Blasted Lands 65.5, 24.3)."
  label: book1255
  goto "Blasted Lands" 65.5 24.3 radius=20 optional
  fly "Ironforge"

step "ACCEPT [Theldurin the Lost] from Gerrig Bonegrip." when quest 653 is completed and quest 687 is not completed and quest 687 is not active
  label: book1257
  goto "Ironforge" 50.8 5.6 radius=20 optional
  note: Only offered after the Myzrael chain reaches Ironforge. If not offered, do not wait.
  accept 687

step "ACCEPT [Ironband Wants You!] from Prospector Stormpike." when quest 707 is not completed and quest 707 is not active
  label: book1256
  goto "Ironforge" 74.6 11.7 radius=20 optional
  accept 707

step "TURN IN [The Karnitol Shipwreck] to Roetten Stonehammer at the Hall of Explorers." when quest 1457 is active
  label: book1256a
  goto "Ironforge" 74.4 10.5 radius=20 optional
  turnin 1457

step "TURN IN [A King's Tribute] to Grand Mason Marblesten." when quest 689 is active and quest 689 is complete
  label: spf26_689_turnin
  goto "Ironforge" 38.6 87.0 radius=20 optional
  turnin 689

step "ACCEPT [A King's Tribute] from Grand Mason Marblesten." when quest 689 is completed and quest 700 is not active and quest 700 is not completed and level >= 25
  label: spf26_700_accept
  goto "Ironforge" 38.6 87.0 radius=20 optional
  accept 700

step "TURN IN [A King's Tribute] to King Magni Bronzebeard." when quest 700 is active
  label: spf26_700_turnin
  goto "Ironforge" 39.4 55.8 radius=20 optional
  turnin 700

step "FLY Ironforge  to  Thelsamar (Ironforge 55.5, 47.7)."
  label: book1259
  goto "Ironforge" 55.5 47.7 radius=20 optional
  fly "Thelsamar"

step "TURN IN [A Dark Threat Looms] to Chief Engineer Hinderweir VII." when quest 274 is active
  label: spf26_274_turnin
  goto "Loch Modan" 46.05 13.61 radius=20 optional
  note: Follow the north road from Thelsamar and approach the Stonewrought Dam from the western side. SKIP [A Dark Threat Looms] (278): elite follow-up requiring a Mo'grosh Crystal.
  turnin 274

step "Approach Stonewrought Dam from the west." when game is forever and quest 79974 is active
  label: spf26_bag_dam_approach
  goto "Loch Modan" 46.05 13.61 radius=20

step "TURN IN [Wet Job] at the Carved Figurine." when game is forever and quest 79974 is active
  label: spf26_79974_turnin
  goto "Loch Modan" 49.45 12.91 radius=10 optional
  note: From the dam crest, descend onto the carved heads on the Wetlands side.
  turnin 79974

step "ACCEPT [Eagle's Fist] from the Carved Figurine." when game is forever and quest 79974 is completed and quest 79975 is not active and quest 79975 is not completed
  label: spf26_79975_accept
  goto "Loch Modan" 49.45 12.91 radius=10 optional
  note: Carry this to Thoradin's Wall in Chapter 29.
  accept 79975

step "ACCEPT [Badlands Reagent Run] from Ghak Healtouch." when quest 2500 is not completed and quest 2500 is not active
  label: book1260
  goto "Loch Modan" 37.1 49.4 radius=20 optional
  accept 2500

step "TURN IN [Ironband Wants You!] to Prospector Ironband." when quest 707 is active
  label: book1261
  goto "Loch Modan" 65.9 65.6 radius=20 optional
  turnin 707

step "ACCEPT [Find Agmond] from Prospector Ironband." when (quest 738 is not completed and quest 738 is not active) and quest 707 is completed
  label: book1262
  goto "Loch Modan" 65.9 65.6 radius=20 optional
  accept 738

step "GO TO Badlands through the southern Loch Modan road (46,78)."
  label: book1263
  goto "Loch Modan" 46 78 radius=20

step "ACCEPT [A Dwarf and His Tools] from Prospector Ryedol." when quest 719 is not completed and quest 719 is not active
  label: book1264
  goto "Badlands" 53.3 43.1 radius=20 optional
  accept 719

step "ACCEPT [Mirages] from Sigrun Ironhew." when quest 718 is not completed and quest 718 is not active
  label: book1265
  goto "Badlands" 53.4 43.2 radius=20 optional
  accept 718

step "KILL Shadowforge Tunnelers and Darkweavers at Hammertoe's Digsite until Ryedol's Lucky Pick drops."
  label: book1287
  goto "Badlands" 53 34 radius=20 optional

step "ACCEPT [A Sign of Hope] from the Crumpled Map on the ridge beside the table." when quest 720 is not completed and quest 720 is not active
  label: book1287a
  goto "Badlands" 53 34 radius=20 optional
  accept 720

step "LOOT 1 Supply Crate from Excavation Supply Crate around (66, 23) for [Mirages]." when quest 718 is active
  label: book1286
  goto "Badlands" 66 23 radius=20 optional
  complete 718

step "TURN IN [Mirages] to Sigrun Ironhew." when quest 718 is active
  label: book1288
  goto "Badlands" 53.4 43.2 radius=20 optional
  turnin 718

step "ACCEPT [Scrounging] from Sigrun Ironhew." when (quest 733 is not completed and quest 733 is not active) and quest 718 is completed
  label: book1289
  goto "Badlands" 53.4 43.2 radius=20 optional
  accept 733

step "KILL Dustbelcher Warrior / Dustbelcher Mystic around (66, 23) until you have 7 Scrap Metal for [Scrounging]." when quest 733 is active
  label: book1290
  goto "Badlands" 66 23 radius=20 optional
  complete 733

step "TURN IN [Scrounging] to Sigrun Ironhew." when quest 733 is active
  label: book1291
  goto "Badlands" 53.4 43.2 radius=20 optional
  turnin 733

step "TURN IN [A Dwarf and His Tools] to Prospector Ryedol." when quest 719 is active
  label: book1292
  goto "Badlands" 53.3 43.1 radius=20 optional
  turnin 719

step "TURN IN [A Sign of Hope] to Prospector Ryedol." when quest 720 is active
  label: book1292a
  goto "Badlands" 53.3 43.1 radius=20 optional
  note: The follow-up leads into Uldaman; leave that dungeon quest for the dungeon guide.
  turnin 720

step "ACCEPT [Barbecued Buzzard Wings] from Rigglefuzz." when quest 703 is not completed and quest 703 is not active
  label: book1267
  goto "Badlands" 42.5 52.8 radius=20 optional
  accept 703

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus." when quest 710 is not completed and quest 710 is not active
  label: book1266
  goto "Badlands" 25.9 44.6 radius=20 optional
  accept 710

step "KILL Lesser Rock Elemental around (13.7, 42.2) until you have 10 Small Stone Shard for [Study of the Elements: Rock]." when quest 710 is active
  label: book1268
  goto "Badlands" 13.7 42.2 radius=20 optional
  complete 710

step "TURN IN [Study of the Elements: Rock] to Lotwil Veriatus." when quest 710 is active
  label: book1272
  goto "Badlands" 25.9 44.6 radius=20 optional
  turnin 710

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus." when (quest 711 is not completed and quest 711 is not active) and quest 710 is completed
  label: book1273
  goto "Badlands" 25.9 44.6 radius=20 optional
  accept 711

step "KILL Rock Elemental around (13, 34) until you have 3 Large Stone Slab for [Study of the Elements: Rock]." when quest 711 is active
  label: book1278
  goto "Badlands" 13 34 radius=20 optional
  note: Gather Rock Elemental Shards at the same time; check the actual inventory counters, not combined shard counts.
  complete 711

step "TURN IN [Study of the Elements: Rock] to Lotwil Veriatus." when quest 711 is active
  label: book1293
  goto "Badlands" 25.9 44.6 radius=20 optional
  turnin 711

step "ACCEPT the third [Study of the Elements: Rock] from Lotwil." when (quest 712 is not completed and quest 712 is not active) and quest 711 is completed
  label: book1293a
  goto "Badlands" 25.9 44.6 radius=20 optional
  accept 712

step "KILL Greater Rock Elementals until you have 5 Bracers of Rock Binding."
  label: book1293b
  goto "Badlands" 16.7 84.3 radius=20 optional

step "TURN IN [Study of the Elements: Rock] to Lotwil." when quest 712 is active
  label: book1293c
  goto "Badlands" 25.9 44.6 radius=20 optional
  note: Do the Nifty Stopwatch follow-up if you have the required materials and the summoned fight is safe; otherwise leave it for a later visit.
  turnin 712

step "KILL Giant Buzzard around (15.9, 70.2) until you have 5 Buzzard Gizzard for [Badlands Reagent Run]." when quest 2500 is active and quest 2500 is not complete
  label: book1269
  goto "Badlands" 15.9 70.2 radius=20 optional
  complete 2500 objective="Buzzard Gizzard"

step "KILL Giant Buzzard around (15.9, 70.2) until you have 4 Buzzard Wing for [Barbecued Buzzard Wings]." when quest 703 is active
  label: book1270
  goto "Badlands" 15.9 70.2 radius=20 optional
  complete 703

step "KILL Elder Crag Coyote / Feral Crag Coyote around (22.0, 64.1) until you have 10 Crag Coyote Fang for [Badlands Reagent Run]." when quest 2500 is active and quest 2500 is not complete
  label: book1271
  goto "Badlands" 22.0 64.1 radius=20 optional
  complete 2500 objective="Crag Coyote Fang"

step "TURN IN [Find Agmond] at Battered Dwarven Skeleton." when quest 738 is active
  label: book1274
  goto "Badlands" 50.9 62.4 radius=20 optional
  turnin 738

step "ACCEPT [Murdaloc] from Battered Dwarven Skeleton." when (quest 739 is not completed and quest 739 is not active) and quest 738 is completed
  label: book1275
  goto "Badlands" 50.9 62.4 radius=20 optional
  accept 739

step "Complete Murdaloc" when (quest 739 is active)
  label: grouped_book1276
  goto "Badlands" 49.8 66.5 radius=20 optional when quest 739 is active
  complete 739 objective=1 when quest 739 is active
  complete 739 objective=2 when quest 739 is active
  note: KILL 1 Murdaloc; KILL 12 Stonevault Bonesnapper.
  goto "Badlands" 50 65 radius=20 optional when quest 739 is active

step "TURN IN [Theldurin the Lost] to Theldurin the Lost." when quest 687 is active
  label: book1279
  goto "Badlands" 51.6 76.8 radius=20 optional
  turnin 687

step "ACCEPT [The Lost Fragments] from Theldurin the Lost." when quest 687 is completed and quest 692 is not completed and quest 692 is not active
  label: book1280
  goto "Badlands" 51.6 76.8 radius=20 optional
  accept 692

step "Complete The Lost Fragments" when (quest 692 is active)
  label: grouped_book1281
  goto "Badlands" 48 78 radius=20 optional when quest 692 is active
  complete 692 objective=1 when quest 692 is active
  complete 692 objective=2 when quest 692 is active
  complete 692 objective=3 when quest 692 is active
  note: KILL Enraged Rock Elemental until you have 1 Torn Scroll Fragment; KILL Enraged Rock Elemental until you have 1 Crumpled Scroll Fragment; KILL Enraged Rock Elemental until you have 1 Singed Scroll Fragment.

step "TURN IN [The Lost Fragments] to Theldurin the Lost." when quest 692 is active
  label: book1284
  goto "Badlands" 51.6 76.8 radius=20 optional
  turnin 692

step "KILL Rock Elemental / Enraged Rock Elemental around (27.2, 75.1) until you have 5 Rock Elemental Shard for [Badlands Reagent Run]." when quest 2500 is active and quest 2500 is not complete
  label: book1285
  goto "Badlands" 27.2 75.1 radius=20 optional
  note: Finish any remaining Rock Elemental Shards while collecting slabs or scroll fragments.
  complete 2500 objective="Rock Elemental Shard"

step "TURN IN [Barbecued Buzzard Wings] to Rigglefuzz." when quest 703 is active
  label: book1294
  goto "Badlands" 42.5 52.8 radius=20 optional
  turnin 703

step "GO TO North through the Badlands gate into Loch Modan (46, 78)."
  label: book1295
  goto "Loch Modan" 46 78 radius=20

step "TURN IN [Murdaloc] to Prospector Ironband." when quest 739 is active
  label: book1296
  goto "Loch Modan" 65.9 65.6 radius=20 optional
  turnin 739

step "TURN IN [Badlands Reagent Run] to Ghak Healtouch." when quest 2500 is active
  label: book1297
  goto "Loch Modan" 37.1 49.4 radius=20 optional
  turnin 2500
]])
