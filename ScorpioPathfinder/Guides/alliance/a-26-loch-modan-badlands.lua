ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1434 "Stranglethorn Vale"
  zone 1417 "Arathi Highlands"
  item 4490 "Spirit of Silverpine Log"
  item 4488 "Spirit of Silverpine Charts"
  item 4489 "Maiden's Folly Log"
  item 4487 "Maiden's Folly Charts"
  item 4492 "Elven Gem"
  item 4491 "Goggles of Gem Hunting"
  quest 664 "Drowned Sorrows"
  quest 663 "Land Ho!"
  quest 662 "Deep Sea Salvage"
  quest 665 "Sunken Treasure"
  quest 666 "Sunken Treasure"
  quest 668 "Sunken Treasure"
  quest 669 "Sunken Treasure"
  quest 17 "Uldaman Reagent Run"
  quest 1137 "News for Fizzle"
  quest 1108 "Indurium"
  quest 1106 "Martek the Exiled"
  quest 95315 "The Riverglades Report"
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
version: 17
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

step "Meet the local flight master for the Refuge Pointe report recovery." when game is forever and level >= 36 and quest 95315 is not active and quest 95315 is not completed and taxi "Refuge Pointe" is known and (zone is "Blasted Lands" or zone is "Stranglethorn Vale")
  label: cp12_report_origin
  goto "Blasted Lands" 65.5 24.3 radius=20 when zone is "Blasted Lands"
  goto "Stranglethorn Vale" 27.5 77.8 radius=20 when zone is "Stranglethorn Vale"

step "Fly to Refuge Pointe for Captain Nials." when game is forever and level >= 36 and quest 95315 is not active and quest 95315 is not completed
  label: cp12_report_fly
  requires: cp12_report_origin
  fly "Refuge Pointe" when zone is not "Arathi Highlands"
  enter "Arathi Highlands"

step "ACCEPT [The Riverglades Report] from Captain Nials before flying to Ironforge." when game is forever and zone is "Arathi Highlands" and level >= 36 and quest 95315 is not active and quest 95315 is not completed
  label: cp12_report_recovery
  goto "Arathi Highlands" 45.83 47.56 radius=20 optional
  accept 95315
  note: Deliver to Demar Brant at Farholde Keep in Chapter 26a.

step "Meet the local flight master for the deferred Faldir's Cove circuit." when level >= 35 and (quest 663 is not completed or quest 662 is not completed or quest 664 is not completed or quest 665 is active or quest 666 is active or quest 668 is active) and zone in ("Blasted Lands", "Stranglethorn Vale") and taxi "Refuge Pointe" is known
  label: cp126_faldir_origin
  goto "Blasted Lands" 65.5 24.3 radius=20 when zone is "Blasted Lands"
  goto "Stranglethorn Vale" 27.5 77.8 radius=20 when zone is "Stranglethorn Vale"

step "FLY to Refuge Pointe for the deferred Faldir's Cove circuit." when level >= 35 and (quest 663 is not completed or quest 662 is not completed or quest 664 is not completed or quest 665 is active or quest 666 is active or quest 668 is active)
  label: cp126_faldir_fly
  requires: cp126_faldir_origin
  fly "Refuge Pointe" when zone is not "Arathi Highlands"
  enter "Arathi Highlands"

step "Follow the road west from Refuge Pointe, then around the outside of Stromgarde." when level >= 35 and (quest 663 is not completed or quest 662 is not completed or quest 664 is not completed or quest 665 is active or quest 666 is active or quest 668 is active) and zone is "Arathi Highlands"
  label: cp126_faldir_approach
  waypoint "Arathi Highlands" 37.5 46.6 radius=20
  waypoint "Arathi Highlands" 27.27 49.54 radius=20
  waypoint "Arathi Highlands" 31.60 61.30 radius=20
  waypoint "Arathi Highlands" 30.9 67.5 radius=20
  goto "Arathi Highlands" 25.1 69.3 radius=20
  note: Stay outside the east wall and follow the slope west behind the keep.

step "Take the short tunnel down to Faldir's Cove." when level >= 35 and (quest 663 is not completed or quest 662 is not completed or quest 664 is not completed or quest 665 is active or quest 666 is active or quest 668 is active)
  label: cp126_faldir_coveIn
  requires: cp126_faldir_approach
  goto "Arathi Highlands" 21.0 75.0 radius=20
  note: Follow the tunnel through the rock. Do not jump off the cliff.

step "Leave the tunnel on the water side."
  label: cp126_faldir_coveOut
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 22.0 80.0 radius=20

step "Swim east along the surface toward the pirates' camp."
  label: cp126_faldir_coveSwim
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 27.0 82.0 radius=20
  note: Wait to dive until you have the salvage quests.

step "ACCEPT [Land Ho!] from Lolo the Lookout." when quest 663 is not active and quest 663 is not completed and (level >= 35)
  label: cp126_faldir_book1108
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 31.78 82.68 radius=20 optional
  accept 663

step "TURN IN [Land Ho!] to Shakes O'Breen." when quest 663 is active
  label: cp126_faldir_book1109
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 32.28 81.36 radius=20 optional
  turnin 663

step "ACCEPT [Deep Sea Salvage] from First Mate Nilzlix." when level >= 35 and quest 662 is not active and quest 662 is not completed and quest 663 is completed
  label: cp126_faldir_book1121
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 32.80 81.48 radius=20 optional
  accept 662

step "ACCEPT [Drowned Sorrows] from Captain Steelgut." when level >= 35 and quest 664 is not active and quest 664 is not completed
  label: cp126_faldir_book1110
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 34.00 80.80 radius=20 optional
  accept 664

step "Check [Sunken Treasure] with Professor Phizzlethorpe." when quest 665 is not active and quest 665 is not completed and level >= 35
  label: cp126_faldir_book1111
  requires: cp126_faldir_coveIn
  optional
  goto "Arathi Highlands" 33.87 80.55 radius=20 optional
  note: SKIP if two level 40 elementals would be unsafe. Accept manually to escort him now. Skipping delays the gem hunt and Booty Bay delivery.

step "Stay with Professor Phizzlethorpe into the cave and back." when quest 665 is active and quest 665 is not complete
  label: cp126_faldir_do665
  requires: cp126_faldir_coveIn
  optional
  goto "Arathi Highlands" 33.86 80.45 radius=20 optional
  complete 665
  note: Follow the professor through the fight and wait for escort credit. The pin marks the doctor.

step "TURN IN [Sunken Treasure] to Doctor Draxlegauge." when quest 665 is active and quest 665 is complete
  label: cp126_faldir_book1112
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 33.86 80.45 radius=20 optional
  turnin 665

step "ACCEPT [Sunken Treasure] from Doctor Draxlegauge." when level >= 35 and quest 666 is not active and quest 666 is not completed and quest 665 is completed
  label: cp126_faldir_book1113
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 33.86 80.45 radius=20 optional
  accept 666
  note: Keep the Goggles of Gem Hunting for the turn-in. They locate gems. Surface for air.

step "Equip the Goggles of Gem Hunting before diving." when quest 666 is active and quest 666 is not complete
  label: cp126_faldir_goggles
  requires: cp126_faldir_coveIn
  equip 4491
  note: Put your normal headpiece back on after the dive. Advance when equipped.

step "Swim west on the surface toward the two wrecks." when (quest 662 is active and quest 662 is not complete) or (quest 664 is active and quest 664 is not complete) or (quest 666 is active and quest 666 is not complete)
  label: cp126_faldir_dive
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 25.14 89.41 radius=20
  note: Kill Daggerspine Raiders and Sorceresses and loot Calcified Elven Gems throughout both wrecks. Surface between dives.

step "Loot the Maiden's Folly Charts." when quest 662 is active and quest 662 is not complete
  label: cp126_faldir_grouped_book1115
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 23.05 84.51 radius=20 optional
  collect 4487 count=1 for=662
  note: Eastern wreck. Look beside the central mast on the first deck below.

step "Loot the Maiden's Folly Log." when quest 662 is active and quest 662 is not complete
  label: cp126_faldir_maidenLog
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 23.39 85.09 radius=20 optional
  collect 4489 count=1 for=662
  note: Look in the container among the debris by the wall. Surface before swimming west.

step "Loot the Spirit of Silverpine Charts." when quest 662 is active and quest 662 is not complete
  label: cp126_faldir_spiritCharts
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 20.46 85.61 radius=20 optional
  collect 4488 count=1 for=662
  note: Western wreck. Look on a crate by the cannons. Refill your breath before the bottom deck.

step "Loot the Spirit of Silverpine Log." when quest 662 is active and quest 662 is not complete
  label: cp126_faldir_spiritLog
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 20.65 85.10 radius=20 optional
  collect 4490 count=1 for=662
  note: Search the sand beside the bench on the lowest deck. Return to the surface.

step "Finish remaining Faldir Cove hunting and gem objectives." when (quest 664 is active and quest 664 is not complete) or (quest 666 is active and quest 666 is not complete)
  label: cp126_faldir_sorceress
  requires: cp126_faldir_coveIn
  > Kill 3 Daggerspine Sorceresses. when quest 664 is active and quest 664 is not complete
  goto "Arathi Highlands" 20.55 84.85 radius=20 optional when quest 664 is active and quest 664 is not complete
  complete 664 objective=2 when quest 664 is active and quest 664 is not complete
  > Kill 10 Daggerspine Raiders. when quest 664 is active and quest 664 is not complete
  goto "Arathi Highlands" 21.86 86.45 radius=20 optional when quest 664 is active and quest 664 is not complete
  complete 664 objective=1 when quest 664 is active and quest 664 is not complete
  > Collect 10 Elven Gems. when quest 666 is active and quest 666 is not complete
  goto "Arathi Highlands" 22.68 88.54 radius=20 optional when quest 666 is active and quest 666 is not complete
  collect 4492 count=10 for=666 when quest 666 is active and quest 666 is not complete
  note: Check the seabed toward 25.25, 90.75 and surface frequently.

step "Swim back east on the surface and return to the camp."
  label: cp126_faldir_swimBack
  requires: cp126_faldir_dive
  goto "Arathi Highlands" 31.78 82.68 radius=20

step "TURN IN [Drowned Sorrows] to Captain Steelgut." when quest 664 is active and quest 664 is complete
  label: cp126_faldir_book1127
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 34.0 80.80 radius=20 optional
  turnin 664

step "TURN IN [Sunken Treasure] to Doctor Draxlegauge." when quest 666 is active and quest 666 is complete
  label: cp126_faldir_book1117
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 33.86 80.45 radius=20 optional
  turnin 666

step "ACCEPT [Sunken Treasure] from Doctor Draxlegauge." when (quest 668 is not completed and quest 668 is not active) and quest 666 is completed
  label: cp126_faldir_book1118
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 33.86 80.45 radius=20 optional
  accept 668

step "TURN IN [Deep Sea Salvage] to First Mate Nilzlix." when quest 662 is active and quest 662 is complete
  label: cp126_faldir_book1126
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 32.80 81.48 radius=20 optional
  turnin 662

step "TURN IN [Sunken Treasure] to Shakes O'Breen." when quest 668 is active
  label: cp126_faldir_book1119
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 32.28 81.36 radius=20 optional
  turnin 668

step "ACCEPT [Sunken Treasure] from Shakes O'Breen. Carry to Fleet Master Seahorn in Booty Bay (Chapter 34)." when (quest 669 is not completed and quest 669 is not active) and quest 668 is completed
  label: cp126_faldir_book1120
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 32.28 81.36 radius=20 optional
  accept 669

step "Swim west along the surface toward the tunnel."
  label: cp126_faldir_westSwim
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 27.0 82.0 radius=20

step "Enter the tunnel from the water side."
  label: cp126_faldir_coveBack
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 22.0 80.0 radius=20

step "Climb the tunnel back to the mainland."
  label: cp126_faldir_coveClimb
  requires: cp126_faldir_coveIn
  goto "Arathi Highlands" 21.0 75.0 radius=20

step "Follow the outside of Stromgarde back to the Refuge Pointe flight master."
  label: cp126_faldir_return
  requires: cp126_faldir_approach
  waypoint "Arathi Highlands" 25.1 69.3 radius=20
  waypoint "Arathi Highlands" 30.9 67.5 radius=20
  waypoint "Arathi Highlands" 31.60 61.30 radius=20
  waypoint "Arathi Highlands" 27.27 49.54 radius=20
  waypoint "Arathi Highlands" 37.5 46.6 radius=20
  goto "Arathi Highlands" 45.73 46.1 radius=20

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

step "SET HEARTH at Innkeeper Hearthstove in Thelsamar for the dam recovery." when game is forever and quest 79974 is active
  label: cp150_dam_fallback_bind
  goto "Loch Modan" 35.5 48.4 radius=20
  hearth set="Thelsamar"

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
  note: From the crest carefully drop onto the north-facing ledge of the eastern carved head. Do not jump into the Wetlands.
  turnin 79974

step "ACCEPT [Eagle's Fist] from the Carved Figurine." when game is forever and quest 79974 is completed and quest 79975 is not active and quest 79975 is not completed
  label: spf26_79975_accept
  goto "Loch Modan" 49.45 12.91 radius=10 optional
  note: If the earlier visit was missed, carry this to Thoradin's Wall in Chapter 29.
  accept 79975

step "HEARTH back to Thelsamar from the figurine ledge." when game is forever and quest 79975 is active
  label: cp150_dam_fallback_hearth
  requires: spf26_bag_dam_approach
  hearth
  note: If on cooldown, remain on the ledge and wait. Do not jump off the dam.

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

step "TURN IN [Martek the Exiled] to Martek the Exiled." when zone is "Badlands" and quest 1106 is active
  label: cp13_martek_turn
  goto "Badlands" 42.22 52.7 radius=20 optional
  turnin 1106

step "ACCEPT [Indurium] from Martek the Exiled." when quest 1106 is completed and level >= 28 and zone is "Badlands" and quest 1108 is not active and quest 1108 is not completed
  label: cp13_indurium_accept
  goto "Badlands" 42.22 52.7 radius=20 optional
  accept 1108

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
  > Kill 1 Murdaloc.
  complete 739 objective=2 when quest 739 is active
  > Kill 12 Stonevault Bonesnappers.
  goto "Badlands" 50 65 radius=20 optional when quest 739 is active

step "Hunt Stonevault troggs at Agmond's End." when (quest 1108 is active and quest 1108 is not complete)
  label: cp13_indurium_flakes
  goto "Badlands" 50.7 68.85 radius=20 optional
  complete 1108 objective=1
  > Loot 10 Indurium Flakes from the outdoor troggs.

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

step "TURN IN [Indurium] to Martek the Exiled." when quest 1108 is complete and quest 1108 is active
  label: cp13_indurium_turnin
  goto "Badlands" 42.22 52.7 radius=20 optional
  turnin 1108

step "ACCEPT [News for Fizzle] from Martek the Exiled." when quest 1108 is completed and level >= 28 and zone is "Badlands" and quest 1137 is not active and quest 1137 is not completed
  label: cp13_news_accept
  goto "Badlands" 42.22 52.7 radius=20 optional
  accept 1137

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

step "TURN IN [Badlands Reagent Run] to Ghak Healtouch before the second excavation visit." when quest 2500 is active and quest 2500 is complete
  label: cp13_2500_early
  goto "Loch Modan" 37.1 49.4 radius=20 optional
  turnin 2500

step "ACCEPT [Uldaman Reagent Run] from Ghak Healtouch if you intend to gather the outside-instance mushrooms." when level >= 38 and quest 2500 is completed and quest 17 is not active and quest 17 is not completed
  label: cp13_17_accept
  optional
  goto "Loch Modan" 37.1 49.4 radius=20 optional
  accept 17
  note: Optional: the fungus clusters are outside the dungeon instance, but elite guards may be present. Skip if unsafe; no dungeon entry required.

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

step "Collect Magenta Fungus Caps if the outer excavation is safe." when quest 17 is active and quest 17 is not complete and zone is "Badlands"
  label: cp13_17_fungus
  requires: spf26_704_entry
  optional
  goto "Badlands" 37.4 14.9 radius=20 optional
  complete 17 objective=1
  note: Gather 12 caps from clusters in the outer tunnels. Avoid elite guards and poison spores. Do not enter the instance; skip if unsafe.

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

step "TURN IN [Badlands Reagent Run] to Ghak Healtouch." when quest 2500 is active and quest 2500 is complete
  label: book1297
  goto "Loch Modan" 37.1 49.4 radius=20 optional
  turnin 2500

step "TURN IN [Uldaman Reagent Run] to Ghak Healtouch." when quest 17 is active and quest 17 is complete
  label: cp13_17_turnin
  goto "Loch Modan" 37.1 49.4 radius=20 optional
  turnin 17
  note: SKIP the profession-dependent dragon-blood follow-up if offered.
]])
