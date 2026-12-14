ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 78823 "Terror of the Desert Skies"
  quest 732 "Tremors of the Earth"
  quest 1117 "Rumors for Kravel"
  quest 1116 "Dream Dust in the Swamp"
  quest 97617 "Safety Checks"
  quest 98824 "Prehistoric Prism"
  quest 1467 "Reagents for Reclaimers Inc."
  quest 79242 "No Honor Among Thieves"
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
  quest 704 "Agmond's Fate"
  quest 2418 "Power Stones"
  quest 709 "Solution to Doom"
  quest 2500 "Badlands Reagent Run"

guide a-26-loch-modan-badlands
title: Chapter 26: Loch Modan to Badlands (40-42)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 40-42
version: 14
next: a-26a-riverglades
next-classic: a-27-tanaris
next-forever: a-26a-riverglades

step "Meet Alexandra at Nethergarde for the delivery to Booty Bay." when zone is "Blasted Lands" and quest 1116 is active and quest 1116 is complete and taxi "Booty Bay" is known
  label: spf16_dust_flight
  goto "Blasted Lands" 65.5 24.3 radius=20

step "Fly to Booty Bay."
  label: spf16_dust_flight_land
  requires: spf16_dust_flight
  fly "Booty Bay" when zone is not "Stranglethorn Vale"
  enter "Stranglethorn Vale"

step "TURN IN [Dream Dust in the Swamp] to Krazek." when zone is "Stranglethorn Vale" and quest 1116 is active and quest 1116 is complete
  label: spf16_t1116
  goto "Stranglethorn Vale" 26.95 77.21 radius=20 optional
  turnin 1116

step "ACCEPT [Rumors for Kravel] from Krazek." when zone is "Stranglethorn Vale" and level >= 30 and quest 1116 is completed and quest 1117 is not active and quest 1117 is not completed
  label: spf16_a1117
  goto "Stranglethorn Vale" 26.95 77.21 radius=20 optional
  accept 1117

step "Meet the local Alliance flight master for Refuge Pointe." when game is forever and quest 79242 is active and (zone is "Blasted Lands" or zone is "Stranglethorn Vale") and taxi "Refuge Pointe" is known
  label: spf14_refuge_origin
  goto "Blasted Lands" 65.5 24.3 radius=20 when zone is "Blasted Lands"
  goto "Stranglethorn Vale" 27.5 77.8 radius=20 when zone is "Stranglethorn Vale"

step "Fly to Refuge Pointe for Illari." when game is forever and quest 79242 is active
  label: spf14_refuge_fly
  requires: spf14_refuge_origin
  fly "Refuge Pointe" when zone is not "Arathi Highlands"
  enter "Arathi Highlands"

step "Meet the local Alliance flight master for Menethil Harbor." when game is forever and quest 79242 is active and (zone is "Blasted Lands" or zone is "Stranglethorn Vale") and taxi "Refuge Pointe" is not known
  label: spf14_menethil_origin
  goto "Blasted Lands" 65.5 24.3 radius=20 when zone is "Blasted Lands"
  goto "Stranglethorn Vale" 27.5 77.8 radius=20 when zone is "Stranglethorn Vale"

step "Fly to Menethil Harbor for the road to Thandol Span." when game is forever and quest 79242 is active
  label: spf14_menethil_fly
  requires: spf14_menethil_origin
  fly "Menethil Harbor" when zone is not "Wetlands"
  enter "Wetlands"
  note: Connect through Ironforge if needed.

step "Follow the Wetlands road east, then north through Dun Modr." when game is forever and quest 79242 is active
  label: spf14_menethil_road
  requires: spf14_menethil_origin
  waypoint "Wetlands" 20.5 51.5 radius=20
  waypoint "Wetlands" 49.5 47.0 radius=20
  goto "Wetlands" 50.0 12.0 radius=35
  note: Stay on the main road to the intact stone span.

step "Cross the intact stone bridge to the Arathi bank." when game is forever and quest 79242 is active
  label: spf14_menethil_span
  requires: spf14_menethil_origin
  enter "Arathi Highlands"

step "Ride the south road from Refuge Pointe toward Thandol Span." when game is forever and quest 79242 is active and zone is "Arathi Highlands"
  label: spf14_span_road
  requires: spf14_refuge_origin
  waypoint "Arathi Highlands" 44.33 48.78 radius=20
  waypoint "Arathi Highlands" 44.1 52.26 radius=20
  waypoint "Arathi Highlands" 44.56 62.33 radius=20
  waypoint "Arathi Highlands" 43.63 70.31 radius=20
  waypoint "Arathi Highlands" 43.87 80.38 radius=20
  goto "Arathi Highlands" 44.0 82.0 radius=20
  note: At the north end of the stone span, look east for the small rope bridge.

step "Cross the small eastern rope bridge and follow the hillside ramp down to the rowboat." when game is forever and quest 79242 is active and zone is "Arathi Highlands"
  label: spf14_rowboat
  goto "Arathi Highlands" 53.7 91.7 radius=20
  note: The boat is at water level. Stay on the path down from the Arathi side.

step "Click the rowboat, then follow the shore to Illari’s dock." when game is forever and quest 79242 is active and zone is "Arathi Highlands"
  label: spf14_illari_dock
  goto "Arathi Highlands" 93.83 71.42 radius=20
  note: Click the boat itself to travel. At the far shore, walk to the night elf on the dock.

step "Speak to Illari Duskfeather on the dock." when game is forever and quest 79242 is active
  label: spf14_illari_find
  goto "Arathi Highlands" 93.83 71.42 radius=20 optional
  complete 79242 objective="Illari Duskfeather"
  note: Choose the dialogue yourself for discovery credit. Night elves can sympathize with her.

step "Get Illari’s Key." when game is forever and quest 79242 is active and quest 79242 is not complete
  label: spf14_illari_key
  goto "Arathi Highlands" 93.83 71.42 radius=20 optional
  collect 212347 count=1 for=79242
  complete 79242
  note: If Illari gives you the key through dialogue, continue. Otherwise defeat her and open the Dropped Pouch where she stood.

step "TURN IN [No Honor Among Thieves] at Illari’s Loot Cache." when game is forever and quest 79242 is active
  label: spf14_illari_cache
  goto "Arathi Highlands" 94.06 69.44 radius=20 optional
  turnin 79242
  note: Open the cache at the far end of the dock. If it stays locked, speak to Illari and loot the key from her pouch.

step "Walk back to the rowboat on the shore." when game is forever and quest 79242 is completed and zone is "Arathi Highlands"
  label: spf14_boat_home
  requires: spf14_illari_dock
  goto "Arathi Highlands" 89.5 78.1 radius=20

step "Click the return boat and climb the hillside ramp to the rope bridge." when game is forever and quest 79242 is completed and zone is "Arathi Highlands"
  label: spf14_boat_cross
  requires: spf14_boat_home
  goto "Arathi Highlands" 44.0 82.0 radius=20
  note: At Thandol Span, climb from the water along the same hillside path. Cross the small rope bridge to the road on the Arathi bank.

step "Ride north to Cedrik Prose at Refuge Pointe." when game is forever and quest 79242 is completed and zone is "Arathi Highlands"
  label: spf14_refuge_return
  requires: spf14_boat_cross
  waypoint "Arathi Highlands" 44.33 82.12 radius=20
  waypoint "Arathi Highlands" 44.1 81.77 radius=20
  waypoint "Arathi Highlands" 43.63 71.7 radius=20
  waypoint "Arathi Highlands" 43.87 65.1 radius=20
  waypoint "Arathi Highlands" 44.56 56.08 radius=20
  waypoint "Arathi Highlands" 44.1 50.17 radius=20
  waypoint "Arathi Highlands" 44.33 48.44 radius=20
  goto "Arathi Highlands" 45.73 46.1 radius=20

step "Learn the Refuge Pointe flight path before continuing to Ironforge." when game is forever and quest 79242 is completed and zone is "Arathi Highlands" and taxi "Refuge Pointe" is not known
  label: spf14_refuge_learn
  requires: spf14_refuge_return
  goto "Arathi Highlands" 45.73 46.1 radius=20 optional
  taxi "Refuge Pointe"

step "Fly to Ironforge."
  label: book1255
  goto "Blasted Lands" 65.5 24.3 radius=20 optional when zone is "Blasted Lands"
  goto "Arathi Highlands" 45.73 46.1 radius=20 optional when zone is "Arathi Highlands"
  goto "Stranglethorn Vale" 27.5 77.8 radius=20 optional when zone is "Stranglethorn Vale"
  fly "Ironforge" when zone is not "Ironforge"
  enter "Ironforge"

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
  goto "Ironforge" 69.93 21.28 radius=20 optional
  turnin 1457

step "TURN IN [Reagents for Reclaimers Inc.] to Roetten Stonehammer." when quest 1467 is active
  label: spf15_roetten
  goto "Ironforge" 69.93 21.28 radius=20 optional
  turnin 1467

step "TURN IN [Prehistoric Prism] to High Explorer Magellas." when game is forever and quest 98824 is complete and quest 98824 is active
  label: spf15_prism_magellas
  goto "Ironforge" 69.93 18.53 radius=20 optional
  turnin 98824
  note: Enter the Hall of Explorers at the northeast side of Ironforge.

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

step "ACCEPT [Safety Checks] from Dorgaron." when game is forever and level >= 35 and quest 97617 is not active and quest 97617 is not completed
  label: spf15_safety_pick
  goto "Badlands" 54.63 12.87 radius=20 optional
  accept 97617
  note: Find Dorgaron at the foot of the pass. The first two finds are at the Shadowforge excavation.

step "ACCEPT [A Dwarf and His Tools] from Prospector Ryedol." when quest 719 is not completed and quest 719 is not active
  label: book1264
  goto "Badlands" 53.3 43.1 radius=20 optional
  accept 719

step "ACCEPT [Mirages] from Sigrun Ironhew." when quest 718 is not completed and quest 718 is not active
  label: book1265
  goto "Badlands" 53.4 43.2 radius=20 optional
  accept 718

step "KILL Shadowforge Tunnelers and Darkweavers at Hammertoe's Digsite until Ryedol's Lucky Pick drops." when quest 719 is active and quest 719 is not complete
  label: book1287
  goto "Badlands" 53 34 radius=20 optional
  complete 719 objective=1

step "ACCEPT [A Sign of Hope] from the Crumpled Map on the ridge beside the table." when quest 720 is not completed and quest 720 is not active
  label: book1287a
  goto "Badlands" 53 34 radius=20 optional
  accept 720

step "Gather Unstudied Artifacts while searching the Shadowforge dig." when game is forever and quest 97617 is active and quest 97617 is not complete
  label: spf15_safety_dig
  goto "Badlands" 53.07 32.63 radius=20 optional
  complete 97617 objective=1
  > Loot eight Unstudied Artifacts from Shadowforge diggers here. The Stonevault Bonesnappers at Agmond’s End also drop them.
  complete-with: spf15_safety_dig_end

step "Pick up the mining helmet before leaving the excavation." when game is forever and quest 97617 is active and quest 97617 is not complete
  label: spf15_safety_dig_end
  goto "Badlands" 53.09 34.47 radius=20 optional
  complete 97617 objective=2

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

step "ACCEPT [Power Stones] from Rigglefuzz." when level >= 30 and quest 2418 is not completed and quest 2418 is not active
  label: spf26_2418_accept
  goto "Badlands" 42.5 52.8 radius=20 optional
  accept 2418
  note: The stones drop from Shadowforge dwarves at the Uldaman excavation. You collect them on the Agmond's Fate trip and hand them in during Chapter 30, when the route passes Rigglefuzz again.

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus." when quest 710 is not completed and quest 710 is not active
  label: book1266
  goto "Badlands" 25.9 44.6 radius=20 optional
  accept 710
  > SKIP [Coolant Heads Prevail] on this circuit. Lotwil needs Frost Oil for his separate supply project. when level >= 35 and quest 713 is not completed

step "KILL Lesser Rock Elemental around (13.7, 42.2) until you have 10 Small Stone Shard for [Study of the Elements: Rock]." when quest 710 is active and quest 710 is not complete
  label: book1268
  goto "Badlands" 13.7 42.2 radius=20 optional
  complete 710

step "TURN IN [Study of the Elements: Rock] to Lotwil Veriatus." when quest 710 is active and quest 710 is complete
  label: book1272
  goto "Badlands" 25.9 44.6 radius=20 optional
  turnin 710

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus." when (quest 711 is not completed and quest 711 is not active) and quest 710 is completed
  label: book1273
  goto "Badlands" 25.9 44.6 radius=20 optional
  accept 711

step "KILL Rock Elemental around (13, 34) until you have 3 Large Stone Slab for [Study of the Elements: Rock]." when quest 711 is active and quest 711 is not complete
  label: book1278
  goto "Badlands" 13 34 radius=20 optional
  note: Gather Rock Elemental Shards at the same time; check the actual inventory counters, not combined shard counts.
  complete 711

step "TURN IN [Study of the Elements: Rock] to Lotwil Veriatus." when quest 711 is active and quest 711 is complete
  label: book1293
  goto "Badlands" 25.9 44.6 radius=20 optional
  turnin 711

step "ACCEPT the third [Study of the Elements: Rock] from Lotwil." when (quest 712 is not completed and quest 712 is not active) and quest 711 is completed
  label: book1293a
  goto "Badlands" 25.9 44.6 radius=20 optional
  accept 712

step "KILL Greater Rock Elementals until you have 5 Bracers of Rock Binding." when quest 712 is active and quest 712 is not complete
  label: book1293b
  goto "Badlands" 16.7 84.3 radius=20 optional
  complete 712 objective=1

step "TURN IN [Study of the Elements: Rock] to Lotwil." when quest 712 is active and quest 712 is complete
  label: book1293c
  goto "Badlands" 25.9 44.6 radius=20 optional
  note: Do the Nifty Stopwatch follow-up if you have the required materials and the summoned fight is safe; otherwise leave it for a later visit.
  turnin 712

step "Collect both buzzard quest items during one hunting circuit." when (quest 2500 is active and quest 2500 is not complete) or (quest 703 is active)
  label: book1269
  > Collect 5 Buzzard Gizzards. when quest 2500 is active and quest 2500 is not complete
  goto "Badlands" 15.9 70.2 radius=20 optional when quest 2500 is active and quest 2500 is not complete
  complete 2500 objective="Buzzard Gizzard" when quest 2500 is active and quest 2500 is not complete
  > Collect 4 Buzzard Wings. when quest 703 is active
  goto "Badlands" 15.9 70.2 radius=20 optional when quest 703 is active
  complete 703 when quest 703 is active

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

step "Search Stonevault Shamans and Bonesnappers at Agmond’s End for a Primitive Drawing." when game is forever and level >= 26 and quest 78823 is not active and quest 78823 is not completed and item 211269 < 1
  label: spf17_drawing
  complete-with: spf15_safety_agmond
  goto "Badlands" 50.7 68.85 radius=20 optional
  collect 211269 count=1
  note: Work these troggs while gathering the mattock. Remaining Shamans and Bonesnappers can also drop the drawing.

step "Finish collecting the Primitive Drawing from nearby Stonevault troggs." when game is forever and level >= 26 and quest 78823 is not active and quest 78823 is not completed and item 211269 < 1
  label: spf17_drawing_finish
  goto "Badlands" 50.7 68.85 radius=20 optional
  collect 211269 count=1

step "Use the Primitive Drawing to ACCEPT [Terror of the Desert Skies]." when game is forever and item 211269 >= 1 and quest 78823 is not active and quest 78823 is not completed
  label: spf17_drawing_read
  use 211269
  accept 78823

step "Collect the Pristine Mattock at Agmond’s End and finish any missing artifacts." when game is forever and quest 97617 is active and quest 97617 is not complete
  label: spf15_safety_agmond
  goto "Badlands" 49.26 68.35 radius=20 optional
  complete 97617 objective=3
  > Pick up the Pristine Mattock.
  goto "Badlands" 50.39 65.34 radius=20 optional
  complete 97617 objective=1
  > Loot any remaining Unstudied Artifacts from Stonevault Bonesnappers while hunting Murdaloc.

step "ACCEPT [Tremors of the Earth] from Garek." when level >= 40 and quest 718 is completed and quest 732 is not active and quest 732 is not completed
  label: spf17_a732
  goto "Badlands" 61.94 54.27 radius=20 optional
  accept 732
  note: Look for Boss Tho’grun’s patrol in southern Badlands during the Murdaloc circuit.

step "KILL Dustbelcher Warrior / Dustbelcher Mystic at the eastern Dustbelcher camp until you have 7 Scrap Metal for [Scrounging]." when quest 733 is active
  label: book1290
  goto "Badlands" 61.91 69.49 radius=20 optional
  complete 733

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

step "ACCEPT [Solution to Doom] from Theldurin the Lost." when level >= 30 and quest 709 is not completed and quest 709 is not active
  label: spf26_709_accept
  goto "Badlands" 51.6 76.8 radius=20 optional
  accept 709
  note: The Tablet of Ryun'eh is in an Ancient Chest at the Uldaman excavation. Collect it on the Agmond's Fate trip and return it in Chapter 30, when the route passes Agmond's End again.

step "Find Boss Tho’grun’s southern patrol and recover the Sign of the Earth." when quest 732 is active and quest 732 is not complete
  label: spf17_thogrun
  goto "Badlands" 53.74 74.12 radius=20 optional
  complete 732 objective=1
  note: Check east along his patrol toward 61.4, 68.8. Clear the accompanying ogres one at a time.

step "TURN IN [Tremors of the Earth] to Garek." when quest 732 is active and quest 732 is complete
  label: spf17_t732
  goto "Badlands" 61.94 54.27 radius=20 optional
  turnin 732
  note: SKIP the follow-up [Tremors of the Earth] here. It requires two elite dragons.

step "KILL Rock Elemental / Enraged Rock Elemental around (27.2, 75.1) until you have 5 Rock Elemental Shard for [Badlands Reagent Run]." when quest 2500 is active and quest 2500 is not complete
  label: book1285
  goto "Badlands" 27.2 75.1 radius=20 optional
  note: Finish any remaining Rock Elemental Shards while collecting slabs or scroll fragments.
  complete 2500 objective="Rock Elemental Shard"

step "TURN IN [Barbecued Buzzard Wings] to Rigglefuzz." when quest 703 is active
  label: book1294
  goto "Badlands" 42.5 52.8 radius=20 optional
  turnin 703

step "TURN IN [Scrounging] to Sigrun Ironhew." when quest 733 is active
  label: book1291
  goto "Badlands" 53.4 43.2 radius=20 optional
  turnin 733

step "TURN IN [Safety Checks] to Dorgaron." when game is forever and quest 97617 is complete and quest 97617 is active
  label: spf15_safety_turn
  goto "Badlands" 54.63 12.87 radius=20 optional
  turnin 97617
  note: Deliver the equipment at the northern pass on your return to Loch Modan.

step "GO TO North through the Badlands gate into Loch Modan (46, 78)."
  label: book1295
  goto "Loch Modan" 46 78 radius=20

step "TURN IN [Murdaloc] to Prospector Ironband." when quest 739 is active
  label: book1296
  goto "Loch Modan" 65.9 65.6 radius=20 optional
  turnin 739

step "ACCEPT [Agmond's Fate] from Prospector Ironband." when (quest 704 is not completed and quest 704 is not active) and quest 739 is completed
  label: spf26_704_accept
  goto "Loch Modan" 65.9 65.6 radius=20 optional
  accept 704
  note: Ironband wants four Carved Stone Urns from the Uldaman excavation in the northern Badlands.

step "GO TO Badlands through the southern Loch Modan road (46, 78)." when (quest 704 is active and quest 704 is not complete) or (quest 2418 is active and quest 2418 is not complete) or (quest 709 is active and quest 709 is not complete)
  label: spf26_704_gate
  goto "Loch Modan" 46 78 radius=20

step "GO TO the foot of the pass beside Dorgaron, then head west toward Uldaman." when (quest 704 is active and quest 704 is not complete) or (quest 2418 is active and quest 2418 is not complete) or (quest 709 is active and quest 709 is not complete)
  label: spf26_704_pass
  goto "Badlands" 54.63 12.87 radius=20

step "GO TO the excavation entrance below the Uldaman cliffs." when (quest 704 is active and quest 704 is not complete) or (quest 2418 is active and quest 2418 is not complete) or (quest 709 is active and quest 709 is not complete)
  label: spf26_704_entry
  goto "Badlands" 44.0 11.0 radius=20
  note: From here the dig spreads west and south. This entrance waypoint was chosen with the route simulator (the direct line from the pass ends short); confirm it in game.

step "Search the Uldaman excavation for [Agmond's Fate], [Power Stones] and [Solution to Doom]." when (quest 704 is active and quest 704 is not complete) or (quest 2418 is active and quest 2418 is not complete) or (quest 709 is active and quest 709 is not complete)
  label: spf26_704_urns
  goto "Badlands" 39.5 18.0 radius=20 optional
  complete 704 objective=1 when quest 704 is active
  > LOOT 4 Carved Stone Urns. They sit on the ground throughout the excavation, for example near (39.5, 18.0), (38.2, 14.1), (34.7, 15.0) and (34.9, 22.0).
  complete 709 objective=1 when quest 709 is active
  > LOOT the Tablet of Ryun'eh from the Ancient Chest at (39.3, 18.7).
  complete 2418 objective=1 when quest 2418 is active
  complete 2418 objective=2 when quest 2418 is active
  > KILL Shadowforge Surveyors, Ruffians and Diggers until you have 8 Dentrium Power Stones and 8 An'Alleum Power Stones.
  note: Shadowforge dwarves and Stonevault troggs guard the dig. Keep killing Shadowforge dwarves until every stone has dropped. Krom Stoutarm's Chest is here too; Chapter 30 collects it.

step "GO TO the north side of the dig, below the entrance slope." when zone is "Badlands" and (quest 704 is active or quest 2418 is active or quest 709 is active) and (quest 704 is not active or quest 704 is complete) and (quest 2418 is not active or quest 2418 is complete) and (quest 709 is not active or quest 709 is complete)
  label: spf26_704_back_north
  goto "Badlands" 37.9 13.8 radius=20
  note: Leave the dig on its north side. The route simulator found no direct way from the middle of the dig back up to the entrance; confirm this exit in game.

step "GO TO the excavation entrance below the Uldaman cliffs." when zone is "Badlands" and (quest 704 is active or quest 2418 is active or quest 709 is active) and (quest 704 is not active or quest 704 is complete) and (quest 2418 is not active or quest 2418 is complete) and (quest 709 is not active or quest 709 is complete)
  label: spf26_704_back_entry
  goto "Badlands" 44.0 11.0 radius=20

step "GO TO the foot of the pass beside Dorgaron." when zone is "Badlands" and (quest 704 is active or quest 2418 is active or quest 709 is active) and (quest 704 is not active or quest 704 is complete) and (quest 2418 is not active or quest 2418 is complete) and (quest 709 is not active or quest 709 is complete)
  label: spf26_704_back_pass
  goto "Badlands" 54.63 12.87 radius=20

step "GO TO North through the Badlands gate into Loch Modan (46, 78)." when (quest 704 is active or quest 2418 is active or quest 709 is active) and zone is not "Loch Modan"
  label: spf26_704_back
  goto "Loch Modan" 46 78 radius=20

step "TURN IN [Agmond's Fate] to Prospector Ironband." when quest 704 is active and quest 704 is complete
  label: spf26_704_turnin
  goto "Loch Modan" 65.9 65.6 radius=20 optional
  turnin 704

step "TURN IN [Badlands Reagent Run] to Ghak Healtouch." when quest 2500 is active
  label: book1297
  goto "Loch Modan" 37.1 49.4 radius=20 optional
  turnin 2500
]])
