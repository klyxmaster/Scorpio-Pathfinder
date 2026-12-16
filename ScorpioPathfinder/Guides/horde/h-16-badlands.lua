ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 5381 "Hand of Iruxos"
  quest 5581 "Portals of the Legion"
  item 14523 "Demon Pick"
  item 13542 "Demon Box"
  item 14547 "Hand of Iruxos"
  quest 1205 "Deadmire"
  quest 1366 "Centaur Bounty"
  quest 1365 "Khan Dez'hepah"
  quest 1362 "The Kolkar of Desolace"
  quest 1361 "Regthar Deathgate"
  item 15874 "Soft-shelled Clam"
  quest 95770 "Locating the Lost City"
  quest 95773 "Enemies in the Water"
  quest 1426 "Threat From the Sea"
  quest 1422 "Threat From the Sea"
  quest 705 "Pearl Diving"
  zone 1418 "Badlands"
  zone 1435 "Swamp of Sorrows"
  quest 687 "Theldurin the Lost"
  quest 692 "The Lost Fragments"
  quest 703 "Barbecued Buzzard Wings"
  quest 710 "Study of the Elements: Rock"
  quest 711 "Study of the Elements: Rock"
  quest 712 "Study of the Elements: Rock"
  quest 720 "A Sign of Hope"
  quest 737 "Forbidden Knowledge"
  quest 1106 "Martek the Exiled"
  quest 1108 "Indurium"
  quest 1137 "News for Fizzle"
  quest 1418 "Neeka Bloodscar"
  quest 1419 "Coyote Thieves"
  quest 1420 "Report to Helgrum"
  quest 2258 "Badlands Reagent Run"
  quest 97663 "Supplies and Studies"

guide h-16-badlands
title: Chapter 16: Badlands (38-42)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 38-42
version: 21
next: h-16a-riverglades
next-classic: h-17-stranglethorn
next-forever: h-16a-riverglades

step "FLY Stonard to Kargath via known flight paths; if not learned, travel north by the safe road route and learn it" when taxi "Kargath" is known and zone is not "Badlands"
  label: book0001
  goto "Swamp of Sorrows" 46.1 54.7 radius=20 optional
  fly "Kargath"

step "If Kargath is unknown, approach Badlands via Loch Modan. Follow the west road to Kargath." when taxi "Kargath" is not known and zone is not "Badlands"
  label: overland16
  enter "Badlands"

step "TAKE FP Gorrik, Kargath (4.0, 44.8)."
  label: book0002
  goto "Badlands" 4 44.8 radius=20 optional
  taxi "Kargath"

step "ACCEPT [Supplies and Studies] from Mus'hale." when game is forever and level >= 34 and quest 97663 is not active and quest 97663 is not completed
  label: get97663
  goto "Badlands" 4.12 46.22 radius=20 optional
  accept 97663

step "TURN IN [Neeka Bloodscar] to Neeka Bloodscar" when quest 1418 is active
  label: neeka
  goto "Badlands" 6.5 47.2 radius=20 optional
  turnin 1418

step "ACCEPT [Coyote Thieves] from Neeka Bloodscar." when quest 1419 is not completed and quest 1419 is not active and level >= 30
  label: book0005
  goto "Badlands" 6.5 47.2 radius=20 optional
  note: Neeka is upstairs; take Kargath’s ramps to the upper level.
  accept 1419
  note: Report to Helgrum is picked up below for the early Stonard return if still under level 36.

step "ACCEPT [Report to Helgrum] from Neeka Bloodscar for the deferred Stonard visit." when game is forever and level >= 30 and level < 36 and quest 1418 is completed and quest 1420 is not completed and quest 1420 is not active
  label: cp82_helgrum_accept
  goto "Badlands" 6.5 47.2 radius=20 optional
  accept 1420
  note: Deliver during the Stonard return circuit; otherwise carry until Chapter 24.

step "ACCEPT [Badlands Reagent Run] from Jarkal Mossmeld." when quest 2258 is not completed and quest 2258 is not active and level >= 36
  label: book0006
  goto "Badlands" 2.4 46.1 radius=20 optional
  accept 2258

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus." when quest 710 is not completed and quest 710 is not active and level >= 35
  label: book0003
  goto "Badlands" 25.9 44.9 radius=20 optional
  accept 710

step "Lesser Rock Elementals: nearby quest collections" when quest 710 is active or quest 2258 is active
  label: book0009
  goto "Badlands" 15.1 37.6 radius=20 optional
  complete 710 when quest 710 is active
  > KILL Lesser Rock Elemental until you have 10 Small Stone Shard.
  complete 2258 objective=3 when quest 2258 is active
  > KILL Lesser Rock Elemental until you have 5 Rock Elemental Shard.
  note: Avoid elite Malevolent Mirages and rare Zaricotl.

step "TURN IN [Study of the Elements: Rock] to Lotwil Veriatus." when (quest 710 is active) and quest 710 is complete
  label: book0016
  goto "Badlands" 25.9 44.9 radius=20 optional
  turnin 710

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus." when quest 711 is not completed and quest 711 is not active and quest 710 is completed
  label: book0017
  goto "Badlands" 25.9 44.9 radius=20 optional
  accept 711
  note: SKIP [Coolant Heads Prevail] and subsequent crafted-item requests unless you already have the materials; they are not baseline XP.

step "ACCEPT [Barbecued Buzzard Wings] from Rigglefuzz." when level >= 33 and quest 703 is not completed and quest 703 is not active
  label: book0004
  goto "Badlands" 42.4 52.9 radius=20 optional
  accept 703

step "ACCEPT [Pearl Diving] from Rigglefuzz if carrying nine Blue Pearls." when item 4611 >= 9 and quest 705 is not active and quest 705 is not completed
  label: cp80_pearl_accept
  goto "Badlands" 42.4 52.9 radius=20 optional
  optional
  accept 705

step "TURN IN [Pearl Diving] to Rigglefuzz." when quest 705 is active and quest 705 is complete
  label: cp80_pearl_turnin
  goto "Badlands" 42.4 52.9 radius=20 optional
  turnin 705

step "TURN IN [Martek the Exiled] to Martek the Exiled. [IF CARRIED]" when quest 1106 is active
  label: book0007
  goto "Badlands" 42.2 52.7 radius=20 optional
  turnin 1106

step "ACCEPT [Indurium] from Martek the Exiled." when quest 1108 is not completed and quest 1108 is not active and quest 1106 is completed
  label: book0008
  goto "Badlands" 42.2 52.7 radius=20 optional
  accept 1108

step "Coyote hunting: nearby quest collections" when quest 1419 is active or quest 2258 is active
  label: book0010
  goto "Badlands" 48.4 49.8 radius=20 optional
  complete 1419 when quest 1419 is active
  > KILL Crag Coyote until you have 30 Coyote Jawbone.
  complete 2258 objective=2 when quest 2258 is active
  > KILL Crag Coyote until you have 10 Crag Coyote Fang.
  note: Avoid elite Malevolent Mirages and rare Zaricotl.

step "Buzzard hunting: nearby quest collections" when quest 2258 is active or quest 703 is active
  label: book0011
  goto "Badlands" 48.6 55.5 radius=20 optional
  complete 2258 objective=1 when quest 2258 is active
  > KILL Starving Buzzard until you have 5 Buzzard Gizzard.
  complete 703 when quest 703 is active
  > KILL Starving Buzzard until you have 4 Buzzard Wing.
  note: Avoid elite Malevolent Mirages and rare Zaricotl.

step "Kill Dustbowl ogres for Mus'hale's Stolen Supplies." when game is forever and quest 97663 is active and quest 97663 is not complete
  label: do976631
  goto "Badlands" 30 57 radius=20 optional
  complete 97663 objective=1
  > KILL Dustbelcher Ogre until you have 1 Mus'hale's Stolen Supplies.

step "Use the supplies on the western Etched Stone." when game is forever and quest 97663 is active and quest 97663 is not complete
  label: do976633
  goto "Badlands" 28 61 radius=20 optional
  complete 97663 objective=3

step "Make the eastern rubbing at the second Etched Stone." when game is forever and quest 97663 is active and quest 97663 is not complete
  label: do976632
  goto "Badlands" 32 61 radius=20 optional
  complete 97663 objective=2

step "KILL Rock Elementals (not Lesser Rock Elementals) for three Large Stone Slabs" when quest 711 is active
  label: book0024
  goto "Badlands" 40.4 77.1 radius=20 optional
  complete 711

step "KILL Stonevault Bonesnapper around (47.3, 69.9) until you have 10 Indurium Flake for [Indurium]." when level >= 35 and quest 1108 is active
  label: book0014
  goto "Badlands" 47.3 69.9 radius=20 optional
  complete 1108
  > KILL Stonevault Bonesnapper until you have 10 Indurium Flake
  note: At level 35 favor normal level-39 Bonesnappers; avoid elite troggs and higher-level shamans.

step "TURN IN [Theldurin the Lost] to Theldurin the Lost. [IF CARRIED]" when quest 687 is active
  label: book0019
  goto "Badlands" 51.4 76.9 radius=20 optional
  turnin 687

step "ACCEPT [The Lost Fragments] from Theldurin the Lost." when level >= 38 and quest 692 is not completed and quest 692 is not active and quest 687 is completed
  label: book0020
  goto "Badlands" 51.4 76.9 radius=20 optional
  accept 692
  optional

step "Complete The Lost Fragments" when level >= 38 and (quest 692 is active)
  label: grouped_book0021
  goto "Badlands" 54.4 83.8 radius=20 optional when quest 692 is active
  complete 692 objective=1 when quest 692 is active
  > KILL Enraged Rock Elemental until you have 1 Torn Scroll Fragment.
  complete 692 objective=2 when quest 692 is active
  > KILL Enraged Rock Elemental until you have 1 Crumpled Scroll Fragment.
  complete 692 objective=3 when quest 692 is active
  > KILL Enraged Rock Elemental until you have 1 Singed Scroll Fragment.
  note: Follow the three exact quest counters before returning to Theldurin.

step "TURN IN [The Lost Fragments] to Theldurin the Lost." when (quest 692 is active) and quest 692 is complete
  label: book0025
  goto "Badlands" 51.4 76.9 radius=20 optional
  turnin 692
  note: SKIP [Solution to Doom]: elite excavation quest; its dependent chain is excluded from baseline progression.

step "TURN IN [Barbecued Buzzard Wings] to Rigglefuzz." when (quest 703 is active) and quest 703 is complete
  label: book0027
  goto "Badlands" 42.4 52.9 radius=20 optional
  turnin 703

step "TURN IN [Indurium] to Martek the Exiled." when (quest 1108 is active) and quest 1108 is complete
  label: book0028
  goto "Badlands" 42.2 52.7 radius=20 optional
  turnin 1108

step "ACCEPT [News for Fizzle] from Martek the Exiled. [carry to Fizzle Brassbolts, Shimmering Flats  -  Chapter 19]" when quest 1137 is not completed and quest 1137 is not active and quest 1108 is completed
  label: book0029
  goto "Badlands" 42.2 52.7 radius=20 optional
  accept 1137

step "TURN IN [Study of the Elements: Rock] to Lotwil Veriatus." when (quest 711 is active) and quest 711 is complete
  label: book0026
  goto "Badlands" 25.9 44.9 radius=20 optional
  turnin 711

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus" when level >= 35 and quest 711 is completed and quest 712 is not completed and quest 712 is not active
  label: rock3
  goto "Badlands" 25.9 44.9 radius=20 optional
  optional
  accept 712
  note: The quest is available at 35 in both versions. Targets are level 42-44; if unsafe, Chapter 20 provides a full recovery circuit.

step "KILL Greater Rock Elementals for five Bracers of Rock Binding; optional: level 42-44 enemies; skip if unsafe" when level >= 38 and quest 712 is active
  label: rock3kill
  goto "Badlands" 5.5 77.0 radius=20 optional
  complete 712
  optional

step "TURN IN [Study of the Elements: Rock] to Lotwil Veriatus" when (quest 712 is active) and quest 712 is complete
  label: rock3turn
  goto "Badlands" 25.9 44.9 radius=20 optional
  turnin 712
  optional

step "TURN IN [Coyote Thieves] to Neeka Bloodscar." when (quest 1419 is active) and quest 1419 is complete
  label: book0030
  goto "Badlands" 6.5 47.2 radius=20 optional
  note: Neeka is upstairs; take the ramps.
  turnin 1419

step "TURN IN [Supplies and Studies] to Mus'hale." when game is forever and quest 97663 is active and quest 97663 is complete
  label: give97663
  goto "Badlands" 4.12 46.22 radius=20 optional
  turnin 97663

step "TURN IN [Badlands Reagent Run] to Jarkal Mossmeld." when (quest 2258 is active) and quest 2258 is complete
  label: book0031
  goto "Badlands" 2.4 46.1 radius=20 optional
  turnin 2258
  note: SKIP [Uldaman Reagent Run]: elite excavation, not mandatory. The subsequent reagent quest requires Alchemy 210.


step "ACCEPT [Supplies and Studies] from Mus'hale." when game is forever and level >= 34 and quest 97663 is not active and quest 97663 is not completed
  label: cp79_late_get97663
  goto "Badlands" 4.12 46.22 radius=20 optional
  accept 97663

step "ACCEPT [Badlands Reagent Run] from Jarkal Mossmeld." when quest 2258 is not completed and quest 2258 is not active and level >= 36
  label: cp79_late_book0006
  goto "Badlands" 2.4 46.1 radius=20 optional
  accept 2258

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus." when quest 710 is not completed and quest 710 is not active and level >= 35
  label: cp79_late_book0003
  goto "Badlands" 25.9 44.9 radius=20 optional
  accept 710

step "Lesser Rock Elementals: nearby quest collections" when (quest 710 is active and quest 710 is not complete) or (quest 2258 is active and quest 2258 is not complete)
  label: cp79_late_book0009
  goto "Badlands" 15.1 37.6 radius=20 optional
  complete 710 when quest 710 is active
  > KILL Lesser Rock Elemental until you have 10 Small Stone Shard.
  complete 2258 objective=3 when quest 2258 is active
  > KILL Lesser Rock Elemental until you have 5 Rock Elemental Shard.
  note: Avoid elite Malevolent Mirages and rare Zaricotl.

step "TURN IN [Study of the Elements: Rock] to Lotwil Veriatus." when (quest 710 is active) and quest 710 is complete
  label: cp79_late_book0016
  goto "Badlands" 25.9 44.9 radius=20 optional
  turnin 710

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus." when quest 711 is not completed and quest 711 is not active and quest 710 is completed
  label: cp79_late_book0017
  goto "Badlands" 25.9 44.9 radius=20 optional
  accept 711
  note: SKIP [Coolant Heads Prevail] and subsequent crafted-item requests unless you already have the materials; they are not baseline XP.

step "ACCEPT [Barbecued Buzzard Wings] from Rigglefuzz." when level >= 33 and quest 703 is not completed and quest 703 is not active
  label: cp79_late_book0004
  goto "Badlands" 42.4 52.9 radius=20 optional
  accept 703

step "Coyote hunting: nearby quest collections" when (quest 1419 is active and quest 1419 is not complete) or (quest 2258 is active and quest 2258 is not complete)
  label: cp79_late_book0010
  goto "Badlands" 48.4 49.8 radius=20 optional
  complete 1419 when quest 1419 is active
  > KILL Crag Coyote until you have 30 Coyote Jawbone.
  complete 2258 objective=2 when quest 2258 is active
  > KILL Crag Coyote until you have 10 Crag Coyote Fang.
  note: Avoid elite Malevolent Mirages and rare Zaricotl.

step "Buzzard hunting: nearby quest collections" when (quest 2258 is active and quest 2258 is not complete) or (quest 703 is active and quest 703 is not complete)
  label: cp79_late_book0011
  goto "Badlands" 48.6 55.5 radius=20 optional
  complete 2258 objective=1 when quest 2258 is active
  > KILL Starving Buzzard until you have 5 Buzzard Gizzard.
  complete 703 when quest 703 is active
  > KILL Starving Buzzard until you have 4 Buzzard Wing.
  note: Avoid elite Malevolent Mirages and rare Zaricotl.

step "Kill Dustbowl ogres for Mus'hale's Stolen Supplies." when game is forever and quest 97663 is active and quest 97663 is not complete
  label: cp79_late_do976631
  goto "Badlands" 30 57 radius=20 optional
  complete 97663 objective=1
  > KILL Dustbelcher Ogre until you have 1 Mus'hale's Stolen Supplies.

step "Use the supplies on the western Etched Stone." when game is forever and quest 97663 is active and quest 97663 is not complete
  label: cp79_late_do976633
  goto "Badlands" 28 61 radius=20 optional
  complete 97663 objective=3

step "Make the eastern rubbing at the second Etched Stone." when game is forever and quest 97663 is active and quest 97663 is not complete
  label: cp79_late_do976632
  goto "Badlands" 32 61 radius=20 optional
  complete 97663 objective=2

step "KILL Rock Elementals (not Lesser Rock Elementals) for three Large Stone Slabs" when quest 711 is active and quest 711 is not complete
  label: cp79_late_book0024
  goto "Badlands" 40.4 77.1 radius=20 optional
  complete 711

step "KILL Stonevault Bonesnapper around (47.3, 69.9) until you have 10 Indurium Flake for [Indurium]." when level >= 35 and quest 1108 is active and quest 1108 is not complete
  label: cp79_late_book0014
  goto "Badlands" 47.3 69.9 radius=20 optional
  complete 1108
  > KILL Stonevault Bonesnapper until you have 10 Indurium Flake
  note: At level 35 favor normal level-39 Bonesnappers; avoid elite troggs and higher-level shamans.

step "TURN IN [Barbecued Buzzard Wings] to Rigglefuzz." when (quest 703 is active) and quest 703 is complete
  label: cp79_late_book0027
  goto "Badlands" 42.4 52.9 radius=20 optional
  turnin 703

step "TURN IN [Indurium] to Martek the Exiled." when (quest 1108 is active) and quest 1108 is complete
  label: cp79_late_book0028
  goto "Badlands" 42.2 52.7 radius=20 optional
  turnin 1108

step "ACCEPT [News for Fizzle] from Martek the Exiled. [carry to Fizzle Brassbolts, Shimmering Flats  -  Chapter 19]" when quest 1137 is not completed and quest 1137 is not active and quest 1108 is completed
  label: cp79_late_book0029
  goto "Badlands" 42.2 52.7 radius=20 optional
  accept 1137

step "TURN IN [Study of the Elements: Rock] to Lotwil Veriatus." when (quest 711 is active) and quest 711 is complete
  label: cp79_late_book0026
  goto "Badlands" 25.9 44.9 radius=20 optional
  turnin 711

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus" when level >= 35 and quest 711 is completed and quest 712 is not completed and quest 712 is not active
  label: cp79_late_rock3
  goto "Badlands" 25.9 44.9 radius=20 optional
  optional
  accept 712
  note: The quest is available at 35 in both versions. Targets are level 42-44; if unsafe, Chapter 20 provides a full recovery circuit.

step "KILL Greater Rock Elementals for five Bracers of Rock Binding; optional: level 42-44 enemies; skip if unsafe" when level >= 38 and quest 712 is active and quest 712 is not complete
  label: cp79_late_rock3kill
  goto "Badlands" 5.5 77.0 radius=20 optional
  complete 712
  optional

step "TURN IN [Study of the Elements: Rock] to Lotwil Veriatus" when (quest 712 is active) and quest 712 is complete
  label: cp79_late_rock3turn
  goto "Badlands" 25.9 44.9 radius=20 optional
  turnin 712
  optional

step "TURN IN [Coyote Thieves] to Neeka Bloodscar." when (quest 1419 is active) and quest 1419 is complete
  label: cp79_late_book0030
  goto "Badlands" 6.5 47.2 radius=20 optional
  note: Neeka is upstairs; take the ramps.
  turnin 1419

step "TURN IN [Supplies and Studies] to Mus'hale." when game is forever and quest 97663 is active and quest 97663 is complete
  label: cp79_late_give97663
  goto "Badlands" 4.12 46.22 radius=20 optional
  turnin 97663

step "TURN IN [Badlands Reagent Run] to Jarkal Mossmeld." when (quest 2258 is active) and quest 2258 is complete
  label: cp79_late_book0031
  goto "Badlands" 2.4 46.1 radius=20 optional
  turnin 2258
  note: SKIP [Uldaman Reagent Run]: elite excavation, not mandatory. The subsequent reagent quest requires Alchemy 210.


step "Return to Kargath for the Riverglades or Stranglethorn handoff."
  label: cp79_handoff_kargath
  goto "Badlands" 4.0 44.8 radius=20


step "If below 37, fly to Booty Bay for unfinished northern Stranglethorn quests." when game is forever and zone is "Badlands" and level >= 33 and level < 37 and (quest 568 is not completed or quest 570 is not completed or quest 577 is not completed or quest 97047 is not completed or quest 582 is not completed or quest 213 is not completed or quest 1182 is active or quest 192 is active or quest 188 is active or (level >= 35 and (quest 600 is not completed or quest 606 is not completed or quest 196 is active or quest 572 is active)))
  label: cp80_stv_start
  goto "Badlands" 3.9 47.4 radius=20 optional
  fly "Booty Bay"

step "TURN IN [Sunken Treasure] to Fleet Master Seahorn. [IF CARRIED]" when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (quest 669 is active)
  label: cp80_book0049
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 27.2 77 radius=20 optional
  turnin 669

step "TURN IN [Anything of Value] to Wharfmaster Lozgil." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 97328 is active and quest 97328 is complete)
  label: cp80_wharf97328return
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 26.35 73.56 radius=20 optional
  turnin 97328

step "TURN IN [Hostile Takeover] to Kebok." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and ((quest 213 is active) and quest 213 is complete)
  label: cp80_cp77_recover_book0077
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 27 77.1 radius=20 optional
  turnin 213

step "TURN IN [Goblin Sponsorship] to Baron Revilgaz." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and ((quest 1182 is active) and quest 1182 is complete)
  label: cp80_cp77_recover_book0078
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  turnin 1182

step "ACCEPT [Goblin Sponsorship] from Baron Revilgaz. [carry to Pozzik, Shimmering Flats  -  Chapter 19]" when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (quest 1183 is not completed and quest 1183 is not active and quest 1182 is completed)
  label: cp80_cp77_recover_book0079
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  accept 1183

step "ACCEPT [Some Assembly Required] from Drizzlik." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (quest 577 is not completed and quest 577 is not active and quest 575 is completed)
  label: cp80_book0050
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 28.3 77.6 radius=20 optional
  accept 577

step "ACCEPT [Hostile Takeover] from Kebok." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (level >= 31 and quest 213 is not completed and quest 213 is not active)
  label: cp80_cp77_recover_book0064
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 27 77.1 radius=20 optional
  accept 213

step "ACCEPT [Goblin Sponsorship] from Baron Revilgaz." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (quest 1182 is not completed and quest 1182 is not active and quest 1181 is completed)
  label: cp80_cp77_recover_book0068
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  accept 1182

step "Fly from Booty Bay to Grom'gol for the northern quest circuit." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37
  label: cp80_book0048
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 26.8 77 radius=20 optional
  fly "Grom'gol"

step "LOOT 10 Brinescale Tridents from Brinescale Skirmishers on the outer reef." when game is forever and zone is "Stranglethorn Vale" and level >= 34 and quest 95773 is active and quest 95773 is not complete
  label: cp86_early_tridents
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 23.4 20.2 radius=25 optional
  goto "Stranglethorn Vale" 22.0 21.6 radius=25 optional
  complete 95773 objective=1
  > LOOT 10 Brinescale Tridents from Brinescale Skirmishers.
  note: Swim from the open water; stay north-west of the reef and avoid elite Saltscale murlocs.

step "Find the Drowned City entrance underwater at the Vile Reef." when game is forever and zone is "Stranglethorn Vale" and level >= 34 and quest 95770 is active and quest 95770 is not complete
  label: cp87_lostcity_discover
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 21.8 27.6 radius=15 optional
  complete 95770
  note: Approach from open water on the west, dive to discover the entrance, then surface. Do not enter the dungeon or fight the elite murlocs.

step "TURN IN [Locating the Lost City] to Kin'weelay." when game is forever and zone is "Stranglethorn Vale" and quest 95770 is active and quest 95770 is complete
  label: cp87_lostcity_turn
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  turnin 95770
  note: Skip the dungeon follow-up.

step "TURN IN [Enemies in the Water] to Commander Aggro'gosh." when game is forever and zone is "Stranglethorn Vale" and quest 95773 is active and quest 95773 is complete
  label: cp86_early_tridents_turn
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  turnin 95773

step "ACCEPT [The Defense of Grom'gol] from Commander Aggro'gosh." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (level >= 33 and quest 568 is not completed and quest 568 is not active)
  label: cp80_cp77_recover_book0006
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  accept 568

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (level >= 33 and quest 570 is not completed and quest 570 is not active)
  label: cp80_cp77_recover_book0007
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 570

step "ACCEPT [Weed Whacked] from Gemmil." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (level >= 33 and game is forever and quest 97453 is not completed and quest 97453 is not active)
  label: cp80_cp77_recover_forever97453accept
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.8 28.4 radius=20 optional
  accept 97453

step "ACCEPT [Headhunting] from Nimboya." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (level >= 32 and quest 582 is not completed and quest 582 is not active and quest 581 is completed)
  label: cp80_cp77_recover_book0015
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  accept 582

step "TURN IN [The Troll Witchdoctor] to Kin'weelay." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (quest 1240 is active)
  label: cp80_book0015
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.3 27.7 radius=20 optional
  turnin 1240
  note: SKIP [The Offense of Grom'gol] while solo. It requires a group at the ogre mound.

step "ACCEPT [Marg Speaks] from Bubbling Cauldron. [carry to Nazeer, Brackenwall  -  Chapter 18]" when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (quest 1261 is not completed and quest 1261 is not active and quest 1240 is completed)
  label: cp80_book0016
  requires: cp80_stv_start
  optional
  goto "Stranglethorn Vale" 32.2 27.6 radius=20 optional
  accept 1261

step "KILL 6 Carnivorous Weeds just east of Grom'gol for [Weed Whacked]." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (game is forever and quest 97453 is active and quest 97453 is not complete)
  label: cp80_cp77_recover_forever97453complete
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 33.6 27.6 radius=20 optional
  complete 97453

step "TURN IN [Weed Whacked] to Nerrist." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 97453 is active and quest 97453 is complete)
  label: cp80_cp77_recover_forever97453turnin
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.7 29.2 radius=20 optional
  turnin 97453

step "KILL Snapjaw Crocolisk around (39.3, 29.9) until you have 5 Snapjaw Crocolisk Skin for [Some Assembly Required]." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (quest 577 is active)
  label: cp80_book0066
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 39.3 29.9 radius=20 optional
  complete 577
  > KILL Snapjaw Crocolisk until you have 5 Snapjaw Crocolisk Skin

step "The Defense of Grom'gol and nearby quests" when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and ((quest 568 is active and quest 568 is not complete) or (level >= 31 and quest 195 is active and quest 195 is not complete))
  label: cp80_cp77_recover_grouped_book0011
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 36.2 23.3 radius=20 optional when quest 568 is active and quest 568 is not complete
  complete 568 when quest 568 is active and quest 568 is not complete
  > KILL 15 Lashtail Raptor
  goto "Stranglethorn Vale" 36.2 23.3 radius=20 optional when level >= 31 and quest 195 is active and quest 195 is not complete
  complete 195 when level >= 31 and quest 195 is active and quest 195 is not complete
  > KILL 10 Lashtail Raptor

step "Panther Mastery and nearby quests" when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (level >= 33 and ((quest 192 is active) or (quest 570 is active)))
  label: cp80_cp77_recover_grouped_book0046
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 48.1 24.2 radius=20 optional when quest 192 is active
  complete 192 when quest 192 is active
  > KILL 10 Shadowmaw Panther
  goto "Stranglethorn Vale" 48.1 24.2 radius=20 optional when quest 570 is active
  complete 570 objective=1 when quest 570 is active
  > KILL Shadowmaw Panther until you have 8 Shadowmaw Claw
  complete 570 objective=2 when quest 570 is active
  > KILL Stranglethorn Tigress until you have 1 Pristine Tigress Fang
  note: KILL Shadowmaw Panther until you have 8 Shadowmaw Claw; KILL Stranglethorn Tigress until you have 1 Pristine Tigress Fang.

step "Collect Tumbled Crystals from Venture Co. Geologists along the eastern shore." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (quest 213 is active and quest 213 is not complete)
  label: cp80_cp77_recover_goblincrystals
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 46.3 21.4 radius=20 optional when quest 213 is active
  complete 213 when quest 213 is active
  > KILL Venture Co. Geologist until you have 8 Tumbled Crystal

step "LOOT 1 Fuel Regulator Blueprints from Cozzle's Footlocker around (43.3, 20.3) for [Goblin Sponsorship]." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (level >= 33 and quest 1182 is active and quest 1182 is not complete)
  label: cp80_cp77_recover_book0073
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 43.3 20.3 radius=20 optional
  note: Loot Cozzle's key, then open the footlocker.
  complete 1182 when quest 1182 is active

step "TURN IN [We've Been Robbed!] at the Venture Co. Ledger in the Venture camp at Lake Nezferiti." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and ((quest 95325 is active) and game is forever)
  label: cp80_spf17_95325_turnin
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 42.7 18.5 radius=15 optional
  turnin 95325
  note: This short detour between Grom'gol and Nesingwary is the cheapest point in the chapter to reach the camp.

step "ACCEPT [The Big Payback] from the Venture Co. Ledger." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and ((quest 95325 is completed and quest 95326 is not completed and quest 95326 is not active) and game is forever)
  label: cp80_spf17_95326_accept
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 42.7 18.5 radius=15 optional
  accept 95326

step "KILL the Venture Co. Agent for Ruzzgot's Shipment for [The Big Payback]." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and ((quest 95326 is active and quest 95326 is not complete) and game is forever)
  label: cp80_spf17_95326_obj
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 42.7 18.5 radius=25 optional
  complete 95326 objective=1
  note: The Venture Co. Agent is usually in the house by the ledger and respawns slowly. This step stays on screen: if he is not up, go on to Nesingwary and kill him when you pass the camp again (the crocolisks at 39.3 29.9 are about 500 yd south of it).

step "ACCEPT [The Cook in the Cage] from Wendel Mathers in the cage." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (level >= 33 and game is forever and level >= 30 and quest 97047 is not active and quest 97047 is not completed)
  label: cp80_cp77_recover_get97047
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  accept 97047
  note: Take the key and uniform during this cave expedition.

step "Enter the Kurzen cave. Clear the entrance first." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 97047 is active and quest 97047 is not complete)
  label: cp80_cp77_recover_kurzenIn
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 45.45 8.43 radius=20

step "Follow the tunnel toward the Headshrinkers." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 97047 is active and quest 97047 is not complete)
  label: cp80_cp77_recover_kurzenFork
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 46.70 7.00 radius=20

step "Loot a Compound Cage Key from a normal Kurzen Subchief." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 97047 is active and quest 97047 is not complete)
  label: cp80_cp77_recover_loot216616
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 47.33 6.57 radius=20 optional
  collect 216616 count=1 for=97047
  note: Pull one at a time. Avoid Colonel Kurzen.

step "Follow the tunnel east toward the supply crates." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 97047 is active and quest 97047 is not complete)
  label: cp80_cp77_recover_kurzenDeep
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 47.93 6.79 radius=20

step "Loot a Kurzen Fighter's Uniform from the Kurzen Supply Crate." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 97047 is active and quest 97047 is not complete)
  label: cp80_cp77_recover_loot216617
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 49.60 7.80 radius=20 optional
  collect 216617 count=1 for=97047
  complete 97047

step "Retrace the tunnel west." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 97047 is active)
  label: cp80_cp77_recover_kurzenBack
  requires: cp80_cp77_recover_kurzenDeep
  goto "Stranglethorn Vale" 47.93 6.79 radius=20

step "Follow the incline back to the entrance passage." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 97047 is active)
  label: cp80_cp77_recover_kurzenOut
  requires: cp80_cp77_recover_kurzenIn
  goto "Stranglethorn Vale" 46.70 7.00 radius=20

step "Exit the cave toward the cages." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 97047 is active)
  label: cp80_cp77_recover_kurzenExit
  requires: cp80_cp77_recover_kurzenIn
  goto "Stranglethorn Vale" 45.45 8.43 radius=20

step "TURN IN [The Cook in the Cage] to Wendel Mathers." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 97047 is active and quest 97047 is complete)
  label: cp80_cp77_recover_give97047
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  turnin 97047
  note: Take [Returning to Port] before you leave the cage.

step "ACCEPT [Returning to Port] from Wendel Mathers." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and level >= 30 and quest 97048 is not active and quest 97048 is not completed and quest 97047 is completed)
  label: cp80_cp77_recover_get97048
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  accept 97048
  note: Report to Captain Aransas on the return to Booty Bay.

step "KILL Bloodscalp Headhunter around (22.5, 10.6) until you have 20 Shrunken Head for [Headhunting]." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (quest 582 is active)
  label: cp80_cp77_recover_book0030
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 22.5 10.6 radius=20 optional
  complete 582
  > KILL Bloodscalp Headhunter until you have 20 Shrunken Head

step "KILL Sin'Dall around (32.2, 17.4) until you have 1 Paw of Sin'Dall for [Tiger Mastery]." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (level >= 33 and quest 188 is active and quest 188 is not complete)
  label: cp80_cp77_recover_book0053
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.2 17.4 radius=20 optional
  complete 188
  > KILL Sin'Dall until you have 1 Paw of Sin'Dall

step "TURN IN [Tiger Mastery] to Ajeck Rouack." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and ((quest 188 is active) and quest 188 is complete)
  label: cp80_cp77_recover_book0054
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  turnin 188

step "TURN IN [Panther Mastery] to Sir S. J. Erlgadin." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and ((quest 192 is active) and quest 192 is complete)
  label: cp80_cp77_recover_book0047
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  turnin 192

step "TURN IN [Raptor Mastery] to Hemet Nesingwary." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and ((quest 195 is active) and quest 195 is complete)
  label: cp80_cp77_recover_book0048
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 195

step "TURN IN [Headhunting] to Nimboya." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and ((quest 582 is active) and quest 582 is complete)
  label: cp80_cp77_recover_book0055
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  turnin 582

step "TURN IN [The Defense of Grom'gol] to Commander Aggro'gosh." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and ((quest 568 is active) and quest 568 is complete)
  label: cp80_cp77_recover_book0017
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  turnin 568

step "ACCEPT [The Defense of Grom'gol] from Commander Aggro'gosh." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (quest 569 is not completed and quest 569 is not active and quest 568 is completed)
  label: cp80_cp77_recover_book0018
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  accept 569

step "TURN IN [Mok'thardin's Enchantment] to Far Seer Mok'thardin." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and ((quest 570 is active) and quest 570 is complete)
  label: cp80_cp77_recover_book0019
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  turnin 570

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (quest 572 is not completed and quest 572 is not active and quest 570 is completed)
  label: cp80_cp77_recover_book0020
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 572

step "KILL Brinescale Skirmishers on the shore west of Grom'gol and LOOT 10 items for [Enemies in the Water]." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (game is forever and level >= 34 and quest 95773 is active and quest 95773 is not complete)
  label: cp80_cp77_recover_forever95773complete
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 25.8 31.6 radius=25 optional
  goto "Stranglethorn Vale" 22.8 30.0 radius=25 optional
  complete 95773
  note: Not every Skirmisher drops one. Skirmishers line the coast from 22.8 30.0 to 25.8 31.6.

step "TURN IN [Enemies in the Water] to Commander Aggro'gosh." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 95773 is active and quest 95773 is complete)
  label: cp80_cp77_recover_forever95773turnin
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  turnin 95773

step "KILL the Mosh'Ogg ogres south of Lake Nezferiti for the second Defense of Grom'gol." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and quest 569 is active and quest 569 is not complete
  label: cp80_ogres
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 37.1 30.8 radius=20 optional
  complete 569 objective=1
  > KILL 10 Mosh'Ogg Brute
  complete 569 objective=2
  > KILL 5 Mosh'Ogg Witch Doctor

step "TURN IN [The Defense of Grom'gol] to Commander Aggro'gosh." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and ((quest 569 is active) and quest 569 is complete)
  label: cp80_cp77_recover_book0056
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.2 28.9 radius=20 optional
  turnin 569

step "Fly from Grom'gol to Booty Bay for the remaining turn-ins." when game is forever and zone is "Stranglethorn Vale"
  label: cp80_bb_return
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 32.5 29.3 radius=20 optional
  fly "Booty Bay"

step "TURN IN [The Big Payback] to Caravaneer Ruzzgot." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (((quest 95326 is active) and game is forever) and quest 95326 is complete)
  label: cp80_final_spf17_95326_turnin
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  turnin 95326

step "ACCEPT [All's Well That Ends Well] from Caravaneer Ruzzgot." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and level < 37 and (game is forever and quest 95326 is completed and quest 95327 is not active and quest 95327 is not completed)
  label: cp80_final_cp32_allwell_accept
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  accept 95327
  note: Deliver to Friz in Chapter 20 during the Kargath visit.

step "TURN IN [Hostile Takeover] to Kebok." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and ((quest 213 is active) and quest 213 is complete)
  label: cp80_final_cp77_recover_book0077
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 27 77.1 radius=20 optional
  turnin 213

step "TURN IN [Goblin Sponsorship] to Baron Revilgaz." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and ((quest 1182 is active) and quest 1182 is complete)
  label: cp80_final_cp77_recover_book0078
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  turnin 1182

step "ACCEPT [Goblin Sponsorship] from Baron Revilgaz. [carry to Pozzik, Shimmering Flats  -  Chapter 19]" when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (quest 1183 is not completed and quest 1183 is not active and quest 1182 is completed)
  label: cp80_final_cp77_recover_book0079
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  accept 1183

step "TURN IN [Returning to Port] to Captain Aransas." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 97048 is active)
  label: cp80_final_cp77_recover_give97048
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 27.60 76.60 radius=20 optional
  turnin 97048

step "TURN IN [Some Assembly Required] to Drizzlik." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and ((quest 577 is active) and quest 577 is complete)
  label: cp80_final_book0085
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 28.3 77.6 radius=20 optional
  turnin 577

step "TURN IN [Anything of Value] to Wharfmaster Lozgil." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (game is forever and quest 97328 is active and quest 97328 is complete)
  label: cp80_final_wharf97328return
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 26.35 73.56 radius=20 optional
  turnin 97328

step "If the deferred Desolace quests are unfinished, sail from Booty Bay to Ratchet for that circuit." when game is forever and zone is "Stranglethorn Vale" and level >= 33 and (quest 5386 is not completed or quest 5501 is not completed or quest 6143 is not completed or quest 93464 is active)
  label: cp81_desolace_start
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 26.1 73.1 radius=20
  enter "The Barrens"

step "FLY Ratchet to the Crossroads for the Regthar delivery on the existing Desolace trip." when game is forever and zone is "The Barrens" and quest 1361 is active
  label: cp100_regthar_early_fly
  requires: cp81_desolace_start
  goto "The Barrens" 63.1 37.2 radius=20 optional
  fly "Crossroads"

step "TURN IN [Regthar Deathgate] to Regthar Deathgate." when game is forever and quest 1361 is active
  label: cp100_regthar_early_turn
  requires: cp100_regthar_early_fly
  goto "The Barrens" 45.3 28.4 radius=20 optional
  turnin 1361

step "ACCEPT [The Kolkar of Desolace] from Regthar Deathgate." when game is forever and level >= 30 and quest 1361 is completed and quest 1362 is not active and quest 1362 is not completed
  label: cp100_kolkar_early_accept
  requires: cp100_regthar_early_fly
  goto "The Barrens" 45.3 28.4 radius=20 optional
  accept 1362

step "Fly Ratchet to Shadowprey Village." when game is forever and zone is "The Barrens"
  label: cp81_desolace_fly
  requires: cp81_desolace_start
  goto "The Barrens" 63.1 37.2 radius=20 optional when quest 1362 is not active
  goto "The Barrens" 51.5 30.3 radius=20 optional when quest 1362 is active
  fly "Shadowprey Village"

step "ACCEPT [Clam Bait] from Mai'Lahii." when game is forever and zone is "Desolace" and (zone is "Desolace" and level >= 31 and quest 6142 is not completed and quest 6142 is not active)
  label: cp81_cp76_final_book0061
  requires: cp81_desolace_fly
  goto "Desolace" 22.6 72 radius=20 optional
  accept 6142

step "ACCEPT [Other Fish to Fry ] from Drulzegar Skraghook." when game is forever and zone is "Desolace" and (zone is "Desolace" and level >= 32 and quest 6143 is not completed and quest 6143 is not active)
  label: cp81_cp76_final_book0062
  requires: cp81_desolace_fly
  goto "Desolace" 23.3 72.9 radius=20 optional
  accept 6143

step "ACCEPT [Hand of Iruxos] from Taiga Wisemane." when game is forever and zone is "Desolace" and level >= 35 and quest 5381 is not active and quest 5381 is not completed
  label: cp107_iruxos_accept
  requires: cp81_desolace_fly
  goto "Desolace" 25.8 68.2 radius=20 optional
  accept 5381

step "TURN IN [Ongeku] to Uthek the Wise." when game is forever and zone is "Desolace" and (quest 1373 is active and quest 1373 is complete)
  label: cp81_shdh_1373_turnin
  requires: cp81_desolace_fly
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1373
  note: The Draenethyst Shard from Chapter 15. Ongeku leads straight into the Forever Valley of Bones chain.

step "ACCEPT [Catch of the Day] from Nataka Longhorn." when game is forever and zone is "Desolace" and (zone is "Desolace" and level >= 32 and quest 5386 is not completed and quest 5386 is not active)
  label: cp81_cp76_final_book0064
  requires: cp81_desolace_fly
  goto "Desolace" 55.4 55.8 radius=20 optional
  accept 5386

step "ACCEPT [Bone Collector] from Bibbly F'utzbuckle." when game is forever and zone is "Desolace" and (zone is "Desolace" and level >= 33 and quest 5501 is not completed and quest 5501 is not active)
  label: cp81_cp76_final_book0033
  requires: cp81_desolace_fly
  goto "Desolace" 62.3 39 radius=20 optional
  accept 5501

step "Collect ten Kodo Bones if the later pickup is active" when game is forever and zone is "Desolace" and (zone is "Desolace" and quest 5501 is active and quest 5501 is not complete)
  label: cp81_cp76_final_cp76_late_bones
  requires: cp81_desolace_fly
  goto "Desolace" 51.9 59.5 radius=20 optional
  complete 5501
  > LOOT 10 Kodo Bone from Kodo Bones.

step "TURN IN [Bone Collector] to Bibbly F'utzbuckle." when game is forever and zone is "Desolace" and (zone is "Desolace" and (quest 5501 is active) and quest 5501 is complete)
  label: cp81_cp76_final_cp76_late_bones_reward
  requires: cp81_desolace_fly
  goto "Desolace" 62.3 39 radius=20 optional
  turnin 5501

step "Enter Thunder Axe Fortress from the southern gate and follow the path into the first large building." when game is forever and level >= 35 and quest 5381 is active and quest 5381 is not complete
  label: cp107_iruxos_entry
  requires: cp81_desolace_fly
  goto "Desolace" 56 29 radius=20
  goto "Desolace" 55 26.6 radius=20
  note: Clear the isolated cultists around the large red crystal before summoning the demon.

step "USE Demon Pick beside the red crystal." when game is forever and quest 5381 is active and quest 5381 is not complete
  label: cp107_iruxos_use
  requires: cp107_iruxos_entry
  goto "Desolace" 55 26.6 radius=15 optional
  use 14523
  note: Press Next after the level-37 Demon Spirit appears if the USE step does not advance.

step "KILL Demon Spirit and loot the Demon Box." when game is forever and quest 5381 is active and quest 5381 is not complete
  label: cp107_iruxos_kill
  requires: cp107_iruxos_entry
  goto "Desolace" 55 26.6 radius=20 optional
  collect 13542 count=1 for=5381
  complete 5381

step "Leave by the same building entrance and southern fortress gate." when game is forever
  label: cp107_iruxos_exit
  requires: cp107_iruxos_entry
  goto "Desolace" 56 29 radius=20

step "TURN IN [The Visiting Mage] to Azore Aldamort." when game is forever and zone is "Desolace" and (game is forever and quest 93464 is active)
  label: cp81_give93464
  requires: cp81_desolace_fly
  goto "Desolace" 38.9 27.2 radius=20 optional
  turnin 93464

step "ACCEPT [Book of the Ancients] from Azore Aldamort." when game is forever and zone is "Desolace" and level >= 34 and (zone is "Desolace" and level >= 34 and quest 6027 is not completed and quest 6027 is not active and quest 5741 is completed)
  label: cp81_cp76_final_book0095
  requires: cp81_desolace_fly
  goto "Desolace" 38.9 27.2 radius=20 optional
  accept 6027

step "Clam Bait and nearby quests" when game is forever and zone is "Desolace" and (zone is "Desolace" and (quest 6142 is active and quest 6142 is not complete) or (quest 6143 is active and quest 6143 is not complete) or (quest 1482 is active and quest 1482 is not complete))
  label: cp81_cp76_final_cp76_late_naga
  requires: cp81_desolace_fly
  goto "Desolace" 34 23 radius=20 optional when quest 6142 is active
  use 15874 when quest 6142 is active and quest 6142 is not complete
  complete 6142 when quest 6142 is active
  > KILL Slitherblade naga and open their clams for 10 Soft-shelled Clam Meat
  goto "Desolace" 32.5 21 radius=20 optional when quest 6143 is active
  complete 6143 objective=1 when quest 6143 is active
  > Kill 7 Slitherblade Myrmidons.
  complete 6143 objective=2 when quest 6143 is active
  > Kill 7 Slitherblade Naga.
  complete 6143 objective=3 when quest 6143 is active
  > Kill 5 Slitherblade Sorceresses.
  goto "Desolace" 37 23 radius=20 optional when quest 6143 is active
  goto "Desolace" 33.7 20.6 radius=20 optional when quest 6143 is active
  goto "Desolace" 33 22.1 radius=20 optional when quest 1482 is active
  complete 1482 when quest 1482 is active
  > KILL Slitherblade Oracle until you have 1 Oracle Crystal

step "USE the Gem of the Serpent at the Serpent Statue on Ranazjar Isle to summon Lord Kragaru; defeat him and loot the Book of the Ancients" when game is forever and zone is "Desolace" and level >= 34 and (zone is "Desolace" and quest 6027 is active)
  label: cp81_cp76_final_book0096
  requires: cp81_desolace_fly
  goto "Desolace" 28 6 radius=20 optional
  use 15766
  complete 6027
  > KILL Lord Kragaru until you have 1 Book of the Ancients.
  note: Normal level-38 summoned target; clear the statue approach before summoning.

step "TURN IN [Book of the Ancients] to Azore Aldamort." when game is forever and zone is "Desolace" and (zone is "Desolace" and (quest 6027 is active) and quest 6027 is complete)
  label: cp81_cp76_final_book0097
  requires: cp81_desolace_fly
  goto "Desolace" 38.9 27.2 radius=20 optional
  turnin 6027

step "TURN IN [Clam Bait] to Mai'Lahii." when game is forever and zone is "Desolace" and (zone is "Desolace" and (quest 6142 is active) and quest 6142 is complete)
  label: cp81_cp76_final_book0073
  requires: cp81_desolace_fly
  goto "Desolace" 22.6 72 radius=20 optional
  turnin 6142

step "TURN IN [Other Fish to Fry ] to Drulzegar Skraghook." when game is forever and zone is "Desolace" and (zone is "Desolace" and (quest 6143 is active) and quest 6143 is complete)
  label: cp81_cp76_final_book0074
  requires: cp81_desolace_fly
  goto "Desolace" 23.3 72.9 radius=20 optional
  turnin 6143

step "COLLECT 10 shellfish from traps offshore Shadowprey Village; trade five at a time with Jinar'Zillen for two Bloodbelly Fish" when game is forever and zone is "Desolace" and (zone is "Desolace" and quest 5386 is active)
  label: cp81_cp76_final_cp76_late_fish
  requires: cp81_desolace_fly
  goto "Desolace" 23 78 radius=20 optional
  complete 5386

step "TURN IN [Catch of the Day] to Nataka Longhorn." when game is forever and zone is "Desolace" and (zone is "Desolace" and (quest 5386 is active) and quest 5386 is complete)
  label: cp81_cp76_final_book0076
  requires: cp81_desolace_fly
  goto "Desolace" 55.4 55.8 radius=20 optional
  turnin 5386

step "TURN IN [The Kolkar of Desolace] to Felgur Twocuts." when game is forever and zone is "Desolace" and quest 1362 is active
  label: cp100_kolkar_early_turn
  requires: cp81_desolace_fly
  goto "Desolace" 56.2 59.6 radius=20 optional
  turnin 1362

step "ACCEPT [Khan Dez'hepah] from Felgur Twocuts." when game is forever and zone is "Desolace" and level >= 31 and quest 1362 is completed and quest 1365 is not active and quest 1365 is not completed
  label: cp100_khan_early_accept
  requires: cp81_desolace_fly
  goto "Desolace" 56.2 59.6 radius=20 optional
  accept 1365

step "KILL Khan Dez'hepah and loot his head." when game is forever and zone is "Desolace" and quest 1365 is active and quest 1365 is not complete
  label: cp100_khan_early_kill
  requires: cp81_desolace_fly
  goto "Desolace" 73 47 radius=20 optional
  complete 1365
  note: Level 35 normal named mob; pull separately.

step "TURN IN [Khan Dez'hepah] to Felgur Twocuts." when game is forever and zone is "Desolace" and quest 1365 is active and quest 1365 is complete
  label: cp100_khan_early_turn
  requires: cp81_desolace_fly
  goto "Desolace" 56.2 59.6 radius=20 optional
  turnin 1365

step "ACCEPT [Centaur Bounty] from Felgur Twocuts." when game is forever and zone is "Desolace" and quest 1365 is completed and quest 1366 is not active and quest 1366 is not completed
  label: cp100_bounty_early_accept
  requires: cp81_desolace_fly
  goto "Desolace" 56.2 59.6 radius=20 optional
  accept 1366

step "KILL Kolkar Centaurs near Kolkar Village until you have 15 Centaur Ears." when game is forever and zone is "Desolace" and quest 1366 is active and quest 1366 is not complete
  label: cp100_bounty_early_hunt
  requires: cp81_desolace_fly
  goto "Desolace" 69.3 42.5 radius=20 optional
  complete 1366
  note: Normal mobs; avoid friendly Gelkis.

step "TURN IN [Centaur Bounty] to Felgur Twocuts." when game is forever and zone is "Desolace" and quest 1366 is active and quest 1366 is complete
  label: cp100_bounty_early_turn
  requires: cp81_desolace_fly
  goto "Desolace" 56.2 59.6 radius=20 optional
  turnin 1366

step "ACCEPT [Ghost-o-plasm Round Up] from Hornizz Brimbuzzle." when game is forever and zone is "Desolace" and level >= 34 and (quest 6134 is not completed and quest 6134 is not active and level >= 34)
  label: cp81_cp29_recover_book0100
  requires: cp81_desolace_fly
  goto "Desolace" 47.8 61.8 radius=20 optional
  accept 6134
  note: SKIP [Get Me Out of Here!]: optional cage rescue escort. Ghost-o-plasm is a separate quest.

step "USE the Ghost Magnet at the Valley of Bones; gather eight Ghost-o-plasm from summoned undead" when game is forever and zone is "Desolace" and level >= 34 and (quest 6134 is active)
  label: cp81_cp29_recover_book0101
  requires: cp81_desolace_fly
  goto "Desolace" 63.7 91.9 radius=20 optional
  use 15848
  complete 6134
  > KILL Centaur Spectre until you have 8 Ghost-o-plasm.
  note: Stay clear of the elite Magram Necrokhans and pull ordinary summoned spectres individually. At level 34 choose level-38 spectres.

step "TURN IN [Ghost-o-plasm Round Up] to Hornizz Brimbuzzle." when game is forever and zone is "Desolace" and ((quest 6134 is active) and quest 6134 is complete)
  label: cp81_cp29_recover_book0102
  requires: cp81_desolace_fly
  goto "Desolace" 47.8 61.8 radius=20 optional
  turnin 6134

step "TURN IN [Hand of Iruxos] to Taiga Wisemane." when game is forever and zone is "Desolace" and quest 5381 is active and quest 5381 is complete
  label: cp107_iruxos_turn
  requires: cp81_desolace_fly
  goto "Desolace" 25.8 68.2 radius=20 optional
  turnin 5381

step "ACCEPT [Portals of the Legion] from Taiga Wisemane." when game is forever and zone is "Desolace" and level >= 35 and quest 5381 is completed and quest 5581 is not active and quest 5581 is not completed
  label: cp107_portals_accept
  requires: cp81_desolace_fly
  goto "Desolace" 25.8 68.2 radius=20 optional
  accept 5581

step "At Mannoroc Coven, USE Hand of Iruxos beside a purple Demon Portal, then KILL its Demon Portal Guardian. Repeat for 6 portal credits." when game is forever and zone is "Desolace" and quest 5581 is active and quest 5581 is not complete
  label: cp107_portals_use
  requires: cp81_desolace_fly
  goto "Desolace" 52 77 radius=20 optional
  goto "Desolace" 53.9 79.14 radius=20 optional
  use 14547
  complete 5581 objective=1
  > KILL 6 Demon Portal Guardians.
  note: Clear nearby normal enemies before using the hand. Summon and defeat just one level 38-39 Guardian at a time. Repeat at the purple portal circles until all six credits are recorded.

step "TURN IN [Portals of the Legion] to Taiga Wisemane." when game is forever and zone is "Desolace" and quest 5581 is active and quest 5581 is complete
  label: cp107_portals_turn
  requires: cp81_desolace_fly
  goto "Desolace" 25.8 68.2 radius=20 optional
  turnin 5581

step "Fly Shadowprey to Thunder Bluff with the completed deliveries." when game is forever and zone is "Desolace" and (quest 1276 is active or (quest 1136 is active and quest 1136 is complete))
  label: cp82_tb_fly
  requires: cp81_desolace_fly
  goto "Desolace" 21.6 74 radius=20 optional
  fly "Thunder Bluff"

step "TURN IN [The Black Shield] to Mosarn." when game is forever and zone is "Thunder Bluff" and quest 1276 is active
  label: cp82_tb_blackshield
  requires: cp82_tb_fly
  goto "Thunder Bluff" 54 80.8 radius=20 optional
  turnin 1276

step "TURN IN [Frostmaw] to Melor Stonehoof." when game is forever and zone is "Thunder Bluff" and quest 1136 is active and quest 1136 is complete
  label: cp82_tb_frostmaw
  requires: cp82_tb_fly
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  turnin 1136

step "ACCEPT [Deadmire] from Melor Stonehoof while visiting Elder Rise. Carry to Dustwallow." when game is forever and zone is "Thunder Bluff" and level >= 35 and quest 1205 is not active and quest 1205 is not completed
  label: cp102_deadmire_accept
  requires: cp82_tb_fly
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  accept 1205

step "Use the Stonard hearthstone if bound there and ready; otherwise continue by flight and boat." when game is forever and (zone is "Thunder Bluff" or zone is "Desolace") and (level >= 36 or (quest 572 is completed and quest 196 is completed and quest 600 is completed and quest 606 is completed))
  label: cp82_desolace_hearth
  requires: cp81_desolace_fly
  optional
  hearth
  note: Chapter 15 set your hearthstone to Stonard. If unavailable choose Next.

step "Fly back to Ratchet after the Desolace objectives and Thunder Bluff deliveries." when game is forever and (zone is "Desolace" or zone is "Thunder Bluff")
  label: cp81_desolace_return
  requires: cp81_desolace_fly
  goto "Desolace" 21.6 74 radius=20 optional when zone is "Desolace"
  goto "Thunder Bluff" 47 49.8 radius=20 optional when zone is "Thunder Bluff"
  fly "Ratchet"

step "Board the Ratchet boat and stay aboard until Booty Bay." when game is forever and zone is "The Barrens"
  label: cp81_desolace_boat_back
  requires: cp81_desolace_return
  goto "The Barrens" 63.1 38.7 radius=20
  enter "Stranglethorn Vale"

step "At level 35 or 36, visit the Booty Bay quest givers for the deferred southern Stranglethorn circuit." when game is forever and zone is "Stranglethorn Vale" and level >= 35 and level < 37 and (quest 196 is active or quest 572 is active or quest 600 is not completed or quest 606 is not completed)
  label: cp83_south_start
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 27.1 77.2 radius=20

step "ACCEPT [Venture Company Mining] from Crank Fizzlebub." when game is forever and zone is "Stranglethorn Vale" and level >= 35 and level < 37 and (quest 600 is not completed and quest 600 is not active and quest 605 is completed)
  label: cp83_book0056
  requires: cp83_south_start
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  accept 600

step "ACCEPT [Scaring Shaky] from \"Sea Wolf\" MacKinley." when game is forever and zone is "Stranglethorn Vale" and level >= 35 and level < 37 and (quest 606 is not completed and quest 606 is not active)
  label: cp83_book0052
  requires: cp83_south_start
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  accept 606
  note: SKIP [Stoley's Debt] until the final Booty Bay visit before Tanaris.

step "Fly to Grom'gol for the outstanding jungle quests." when game is forever and zone is "Stranglethorn Vale" and level >= 35 and level < 37
  label: cp83_grom_fly
  requires: cp83_south_start
  goto "Stranglethorn Vale" 26.8 77 radius=20 optional
  fly "Grom'gol"

step "Hunt Jungle Stalkers for both Raptor Mastery and Mok'hardin's Enchantment." when game is forever and zone is "Stranglethorn Vale" and level >= 35 and ((quest 572 is active and quest 572 is not complete) or (quest 196 is active and quest 196 is not complete))
  label: cp83_jungle_pair
  requires: cp83_south_start
  goto "Stranglethorn Vale" 33.9 38.7 radius=20 optional
  complete 572 when quest 572 is active and quest 572 is not complete
  > KILL Jungle Stalker until you have 10 Jungle Stalker Feather.
  complete 196 when quest 196 is active and quest 196 is not complete
  > KILL 10 Jungle Stalker.
  note: At 35 choose normal level-40 Jungle Stalkers, pull singly, and avoid the higher-level targets. Both quests share the same kills.

step "TURN IN [Mok'thardin's Enchantment] to Far Seer Mok'thardin." when game is forever and zone is "Stranglethorn Vale" and ((quest 572 is active) and quest 572 is complete)
  label: cp83_cp77_recover_book0057
  requires: cp83_south_start
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  turnin 572

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when game is forever and zone is "Stranglethorn Vale" and (quest 571 is not completed and quest 571 is not active and quest 572 is completed)
  label: cp83_cp77_recover_book0058
  requires: cp83_south_start
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 571

step "TURN IN [Raptor Mastery] to Hemet Nesingwary." when game is forever and zone is "Stranglethorn Vale" and ((quest 196 is active) and quest 196 is complete)
  label: cp83_book0030
  requires: cp83_south_start
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 196
  note: SKIP [Raptor Mastery] final stage: elite Tethis.

step "Collect Singing Blue Crystals from the normal Venture Co. Strip Miners at Crystalvein Mine." when game is forever and zone is "Stranglethorn Vale" and level >= 35 and quest 600 is active and quest 600 is not complete
  label: cp83_mine
  requires: cp83_south_start
  goto "Stranglethorn Vale" 41 43 radius=20 optional
  complete 600
  > KILL Venture Co. Strip Miner until you have 10 Singing Blue Crystal.
  note: Choose level-40 ordinary miners at level 35; avoid higher-level Foremen and Surveyors.

step "Hunt Elder Mistvale Gorillas for Scaring Shaky and Mok'hardin." when game is forever and zone is "Stranglethorn Vale" and level >= 35 and ((quest 606 is active and quest 606 is not complete) or (quest 571 is active and quest 571 is not complete))
  label: cp83_gorilla_pair
  requires: cp83_south_start
  goto "Stranglethorn Vale" 32.9 64.9 radius=20 optional
  complete 606 when quest 606 is active and quest 606 is not complete
  > KILL Elder Mistvale Gorilla until you have 5 Mistvale Giblets.
  complete 571 when quest 571 is active and quest 571 is not complete
  > KILL Elder Mistvale Gorilla until you have 1 Aged Gorilla Sinew.
  note: Choose normal level-40 gorillas at level 35 and pull one at a time.

step "TURN IN [Scaring Shaky] to \"Shaky\" Phillipe." when game is forever and zone is "Stranglethorn Vale" and ((quest 606 is active) and quest 606 is complete)
  label: cp83_book0073
  requires: cp83_south_start
  goto "Stranglethorn Vale" 26.9 73.6 radius=20 optional
  turnin 606

step "ACCEPT [Return to MacKinley] from \"Shaky\" Phillipe." when game is forever and zone is "Stranglethorn Vale" and (quest 607 is not completed and quest 607 is not active and quest 606 is completed)
  label: cp83_book0074
  requires: cp83_south_start
  goto "Stranglethorn Vale" 26.9 73.6 radius=20 optional
  accept 607

step "TURN IN [Return to MacKinley] to \"Sea Wolf\" MacKinley." when game is forever and zone is "Stranglethorn Vale" and (quest 607 is active)
  label: cp83_book0075
  requires: cp83_south_start
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  turnin 607

step "ACCEPT [Voodoo Dues] from \"Sea Wolf\" MacKinley." when game is forever and zone is "Stranglethorn Vale" and (quest 609 is not completed and quest 609 is not active and quest 607 is completed)
  label: cp83_book0076
  requires: cp83_south_start
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  accept 609

step "TURN IN [Venture Company Mining] to Crank Fizzlebub." when game is forever and zone is "Stranglethorn Vale" and ((quest 600 is active) and quest 600 is complete)
  label: cp83_book0083
  requires: cp83_south_start
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  turnin 600

step "Fly to Grom'gol to hand in Mok'thardin's Enchantment." when game is forever and zone is "Stranglethorn Vale" and quest 571 is active and quest 571 is complete
  label: cp83_sinew_fly
  requires: cp83_south_start
  goto "Stranglethorn Vale" 26.8 77 radius=20 optional
  fly "Grom'gol"

step "TURN IN [Mok'thardin's Enchantment] to Far Seer Mok'thardin. [IF CARRIED]" when game is forever and zone is "Stranglethorn Vale" and ((quest 571 is active) and quest 571 is complete)
  label: cp83_cp77_late571_turn
  requires: cp83_sinew_fly
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  turnin 571

step "ACCEPT [Mok'thardin's Enchantment] from Far Seer Mok'thardin." when game is forever and zone is "Stranglethorn Vale" and (quest 573 is not completed and quest 573 is not active and quest 571 is completed)
  label: cp83_cp77_late573_accept
  requires: cp83_sinew_fly
  goto "Stranglethorn Vale" 32.1 29.2 radius=20 optional
  accept 573

step "Fly Grom'gol to Stonard for the remaining Swamp of Sorrows turn-ins." when game is forever and zone is "Stranglethorn Vale"
  label: cp83_stonard_from_grom
  requires: cp83_sinew_fly
  goto "Stranglethorn Vale" 32.5 29.3 radius=20 optional
  fly "Stonard"

step "Fly to Stonard for the deferred Lack of Surplus quest before Kargath." when game is forever and zone is "Stranglethorn Vale" and level >= 35 and (quest 698 is not completed or quest 1420 is active)
  label: cp81_stonard_fly
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 26.8 77 radius=20 optional
  fly "Stonard"

step "TURN IN [Report to Helgrum] to Helgrum the Swift." when game is forever and zone is "Swamp of Sorrows" and quest 1420 is active
  label: cp82_helgrum_turn
  requires: cp80_stv_start
  goto "Swamp of Sorrows" 47.7 55.2 radius=20 optional
  turnin 1420

step "ACCEPT [Lack of Surplus] from Dar." when game is forever and zone is "Swamp of Sorrows" and (level >= 35 and quest 698 is not completed and quest 698 is not active)
  label: cp81_cp79_coast_book0085
  requires: cp80_stv_start
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  accept 698

step "KILL Sawtooth Crocolisk around (Swamp of Sorrows 48.0, 41.2) until you have 8 Unprepared Sawtooth Flank for [Lack of Surplus]." when game is forever and zone is "Swamp of Sorrows" and (quest 698 is active and quest 698 is not complete)
  label: cp81_cp79_coast_book0097
  requires: cp80_stv_start
  goto "Swamp of Sorrows" 48 41.2 radius=20 optional
  complete 698
  > KILL Sawtooth Crocolisk until you have 8 Unprepared Sawtooth Flank

step "TURN IN [Lack of Surplus] to Tok'Kar." when game is forever and zone is "Swamp of Sorrows" and ((quest 698 is active) and quest 698 is complete)
  label: cp81_cp79_coast_book0098
  requires: cp80_stv_start
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  turnin 698

step "ACCEPT [Lack of Surplus] from Tok'Kar." when game is forever and zone is "Swamp of Sorrows" and (quest 699 is not completed and quest 699 is not active and quest 698 is completed)
  label: cp81_cp79_coast_book0099
  requires: cp80_stv_start
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  accept 699

step "Hunt Sawtooth Snappers on the coast while newly eligible at level 36 or higher." when game is forever and zone is "Swamp of Sorrows" and level >= 36 and quest 699 is active and quest 699 is not complete
  label: cp85_coast_699
  requires: cp80_stv_start
  goto "Swamp of Sorrows" 86.1 59.9 radius=20 optional
  complete 699
  > KILL Sawtooth Snapper until you have 6 Sawtooth Snapper Claws.
  note: At level 36 target normal level-41 Snappers only, pull one at a time; avoid higher-level mobs. Do not fight the elite dragonkin inland.

step "TURN IN [Lack of Surplus] to Tok'Kar." when game is forever and zone is "Swamp of Sorrows" and quest 699 is active and quest 699 is complete
  label: cp85_coast_699_turn
  requires: cp80_stv_start
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  turnin 699

step "ACCEPT [Threat From the Sea] from Tok'Kar." when game is forever and zone is "Swamp of Sorrows" and quest 699 is completed and quest 1422 is not completed and quest 1422 is not active
  label: cp85_coast_1422
  requires: cp80_stv_start
  goto "Swamp of Sorrows" 81.32 80.97 radius=20 optional
  accept 1422

step "TURN IN [Threat From the Sea] to Katar nearby." when game is forever and zone is "Swamp of Sorrows" and quest 1422 is active
  label: cp85_coast_1422_turn
  requires: cp80_stv_start
  goto "Swamp of Sorrows" 83.75 80.42 radius=20 optional
  turnin 1422

step "ACCEPT [Threat From the Sea] from Katar for the later coast visit." when game is forever and zone is "Swamp of Sorrows" and quest 1422 is completed and quest 1426 is not completed and quest 1426 is not active
  label: cp85_coast_1426
  requires: cp80_stv_start
  goto "Swamp of Sorrows" 83.75 80.42 radius=20 optional
  accept 1426
  note: Carry the murloc hunting quest until the level-39 coastal circuit.

step "Return to Kargath before entering Riverglades." when game is forever and (zone is "Stranglethorn Vale" or zone is "Swamp of Sorrows")
  label: cp80_kargath_return
  requires: cp80_stv_start
  goto "Stranglethorn Vale" 26.8 77 radius=20 optional when zone is "Stranglethorn Vale"
  goto "Swamp of Sorrows" 46.1 54.7 radius=20 optional when zone is "Swamp of Sorrows"
  fly "Kargath"


step "ACCEPT [Supplies and Studies] from Mus'hale." when game is forever and zone is "Badlands" and (game is forever and level >= 34 and quest 97663 is not active and quest 97663 is not completed)
  label: cp80_return_get97663
  requires: cp80_kargath_return
  goto "Badlands" 4.12 46.22 radius=20 optional
  accept 97663

step "ACCEPT [Badlands Reagent Run] from Jarkal Mossmeld." when game is forever and zone is "Badlands" and (quest 2258 is not completed and quest 2258 is not active and level >= 36)
  label: cp83_cp79_late_book0006
  requires: cp80_kargath_return
  goto "Badlands" 2.4 46.1 radius=20 optional
  accept 2258

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus." when game is forever and zone is "Badlands" and (quest 710 is not completed and quest 710 is not active and level >= 35)
  label: cp80_return_book0003
  requires: cp80_kargath_return
  goto "Badlands" 25.9 44.9 radius=20 optional
  accept 710

step "Lesser Rock Elementals: nearby quest collections" when game is forever and zone is "Badlands" and ((quest 710 is active and quest 710 is not complete) or (quest 2258 is active and quest 2258 is not complete))
  label: cp80_return_book0009
  requires: cp80_kargath_return
  goto "Badlands" 15.1 37.6 radius=20 optional
  complete 710 when quest 710 is active
  > KILL Lesser Rock Elemental until you have 10 Small Stone Shard.
  complete 2258 objective=3 when quest 2258 is active
  > KILL Lesser Rock Elemental until you have 5 Rock Elemental Shard.
  note: Avoid elite Malevolent Mirages and rare Zaricotl.

step "TURN IN [Study of the Elements: Rock] to Lotwil Veriatus." when game is forever and zone is "Badlands" and ((quest 710 is active) and quest 710 is complete)
  label: cp80_return_book0016
  requires: cp80_kargath_return
  goto "Badlands" 25.9 44.9 radius=20 optional
  turnin 710

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus." when game is forever and zone is "Badlands" and (quest 711 is not completed and quest 711 is not active and quest 710 is completed)
  label: cp80_return_book0017
  requires: cp80_kargath_return
  goto "Badlands" 25.9 44.9 radius=20 optional
  accept 711
  note: SKIP [Coolant Heads Prevail] and subsequent crafted-item requests unless you already have the materials; they are not baseline XP.

step "ACCEPT [Badlands Reagent Run] from Jarkal Mossmeld if Lotwil's reward just unlocked level 36." when game is forever and zone is "Badlands" and level >= 36 and quest 2258 is not completed and quest 2258 is not active
  label: cp85_late_2258_accept
  requires: cp80_kargath_return
  goto "Badlands" 2.4 46.1 radius=20 optional
  accept 2258
  note: The remaining coyote, buzzard and normal Rock Elemental objectives lie on the same return circuit. No separate Lesser Rock Elemental trip needed.

step "Coyote hunting: nearby quest collections" when game is forever and zone is "Badlands" and ((quest 1419 is active and quest 1419 is not complete) or (quest 2258 is active and quest 2258 is not complete))
  label: cp83_cp79_late_book0010
  requires: cp80_kargath_return
  goto "Badlands" 48.4 49.8 radius=20 optional
  complete 1419 when quest 1419 is active
  > KILL Crag Coyote until you have 30 Coyote Jawbone.
  complete 2258 objective=2 when quest 2258 is active
  > KILL Crag Coyote until you have 10 Crag Coyote Fang.
  note: Avoid elite Malevolent Mirages and rare Zaricotl.

step "Buzzard hunting: nearby quest collections" when game is forever and zone is "Badlands" and ((quest 2258 is active and quest 2258 is not complete) or (quest 703 is active and quest 703 is not complete))
  label: cp83_cp79_late_book0011
  requires: cp80_kargath_return
  goto "Badlands" 48.6 55.5 radius=20 optional
  complete 2258 objective=1 when quest 2258 is active
  > KILL Starving Buzzard until you have 5 Buzzard Gizzard.
  complete 703 when quest 703 is active
  > KILL Starving Buzzard until you have 4 Buzzard Wing.
  note: Avoid elite Malevolent Mirages and rare Zaricotl.

step "Kill Dustbowl ogres for Mus'hale's Stolen Supplies." when game is forever and zone is "Badlands" and (game is forever and quest 97663 is active and quest 97663 is not complete)
  label: cp80_return_do976631
  requires: cp80_kargath_return
  goto "Badlands" 30 57 radius=20 optional
  complete 97663 objective=1
  > KILL Dustbelcher Ogre until you have 1 Mus'hale's Stolen Supplies.

step "Use the supplies on the western Etched Stone." when game is forever and zone is "Badlands" and (game is forever and quest 97663 is active and quest 97663 is not complete)
  label: cp80_return_do976633
  requires: cp80_kargath_return
  goto "Badlands" 28 61 radius=20 optional
  complete 97663 objective=3

step "Make the eastern rubbing at the second Etched Stone." when game is forever and zone is "Badlands" and (game is forever and quest 97663 is active and quest 97663 is not complete)
  label: cp80_return_do976632
  requires: cp80_kargath_return
  goto "Badlands" 32 61 radius=20 optional
  complete 97663 objective=2

step "Hunt normal Rock Elementals for the remaining stone slabs and reagent shards." when game is forever and zone is "Badlands" and ((quest 711 is active and quest 711 is not complete) or (quest 2258 is active and quest 2258 is not complete))
  label: cp80_return_book0024
  requires: cp80_kargath_return
  goto "Badlands" 40.4 77.1 radius=20 optional
  complete 711 when quest 711 is active
  > KILL Rock Elemental until you have 3 Large Stone Slabs.
  complete 2258 objective=3 when quest 2258 is active
  > KILL Rock Elemental until you have 5 Rock Elemental Shards.
  note: Both items can drop from normal level-39 Rock Elementals. Reuse the same kills. Only collect a missing quest objective.

step "KILL Stonevault Bonesnapper around (47.3, 69.9) until you have 10 Indurium Flake for [Indurium]." when game is forever and zone is "Badlands" and (level >= 35 and quest 1108 is active and quest 1108 is not complete)
  label: cp80_return_book0014
  requires: cp80_kargath_return
  goto "Badlands" 47.3 69.9 radius=20 optional
  complete 1108
  > KILL Stonevault Bonesnapper until you have 10 Indurium Flake
  note: At level 35 favor normal level-39 Bonesnappers; avoid elite troggs and higher-level shamans.

step "TURN IN [Indurium] to Martek the Exiled." when game is forever and zone is "Badlands" and ((quest 1108 is active) and quest 1108 is complete)
  label: cp80_return_book0028
  requires: cp80_kargath_return
  goto "Badlands" 42.2 52.7 radius=20 optional
  turnin 1108

step "ACCEPT [News for Fizzle] from Martek the Exiled. [carry to Fizzle Brassbolts, Shimmering Flats  -  Chapter 19]" when game is forever and zone is "Badlands" and (quest 1137 is not completed and quest 1137 is not active and quest 1108 is completed)
  label: cp80_return_book0029
  requires: cp80_kargath_return
  goto "Badlands" 42.2 52.7 radius=20 optional
  accept 1137

step "TURN IN [Study of the Elements: Rock] to Lotwil Veriatus." when game is forever and zone is "Badlands" and ((quest 711 is active) and quest 711 is complete)
  label: cp80_return_book0026
  requires: cp80_kargath_return
  goto "Badlands" 25.9 44.9 radius=20 optional
  turnin 711

step "TURN IN [Supplies and Studies] to Mus'hale." when game is forever and zone is "Badlands" and (game is forever and quest 97663 is active and quest 97663 is complete)
  label: cp80_return_give97663
  requires: cp80_kargath_return
  goto "Badlands" 4.12 46.22 radius=20 optional
  turnin 97663

step "TURN IN [Badlands Reagent Run] to Jarkal Mossmeld." when game is forever and zone is "Badlands" and ((quest 2258 is active) and quest 2258 is complete)
  label: cp83_cp79_late_book0031
  requires: cp80_kargath_return
  goto "Badlands" 2.4 46.1 radius=20 optional
  turnin 2258
  note: SKIP [Uldaman Reagent Run]: elite excavation, not mandatory. The subsequent reagent quest requires Alchemy 210.

step "Return to the Kargath flight point after the newly unlocked Badlands quests." when game is forever and zone is "Badlands"
  label: cp80_return_finish
  requires: cp80_kargath_return
  goto "Badlands" 4.0 44.8 radius=20

]])

