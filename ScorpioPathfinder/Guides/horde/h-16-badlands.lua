ScorpioPathfinder.LoadBundled([[
format 2
names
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
version: 13
next: h-16a-riverglades
next-classic: h-17-stranglethorn
next-forever: h-16a-riverglades

step "FLY Stonard to Kargath via known flight paths; if not learned, travel north by the safe road route and learn it" when taxi "Kargath" is known
  label: book0001
  goto "Swamp of Sorrows" 46.1 54.7 radius=20 optional
  fly "Kargath"

step "If Kargath is unknown, approach Badlands via Loch Modan. Follow the west road to Kargath." when taxi "Kargath" is not known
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

step "ACCEPT [Coyote Thieves] from Neeka Bloodscar." when quest 1419 is not completed and quest 1419 is not active
  label: book0005
  goto "Badlands" 6.5 47.2 radius=20 optional
  note: Neeka is upstairs; take Kargath’s ramps to the upper level.
  accept 1419

step "ACCEPT [Badlands Reagent Run] from Jarkal Mossmeld." when quest 2258 is not completed and quest 2258 is not active
  label: book0006
  goto "Badlands" 2.4 46.1 radius=20 optional
  accept 2258

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus." when quest 710 is not completed and quest 710 is not active
  label: book0003
  goto "Badlands" 25.9 44.9 radius=20 optional
  accept 710

step "Lesser Rock Elementals: nearby quest collections" when quest 710 is active or quest 2258 is active
  label: book0009
  goto "Badlands" 15.1 37.6 radius=20 optional
  complete 710 when quest 710 is active
  > Collect 10 Small Stone Shards
  complete 2258 objective=3 when quest 2258 is active
  > Collect 5 Rock Elemental Shards
  note: Avoid elite Malevolent Mirages and rare Zaricotl.

step "TURN IN [Study of the Elements: Rock] to Lotwil Veriatus." when (quest 710 is active) and quest 710 is complete
  label: book0016
  goto "Badlands" 25.9 44.9 radius=20 optional
  turnin 710

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus." when quest 711 is not completed and quest 711 is not active and quest 710 is completed
  label: book0017
  goto "Badlands" 25.9 44.9 radius=20 optional
  accept 711

step "ACCEPT [Barbecued Buzzard Wings] from Rigglefuzz." when quest 703 is not completed and quest 703 is not active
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
  > Collect 30 Coyote Jawbones
  complete 2258 objective=2 when quest 2258 is active
  > Collect 10 Crag Coyote Fangs
  note: Avoid elite Malevolent Mirages and rare Zaricotl.

step "Buzzard hunting: nearby quest collections" when quest 2258 is active or quest 703 is active
  label: book0011
  goto "Badlands" 48.6 55.5 radius=20 optional
  complete 2258 objective=1 when quest 2258 is active
  > Collect 5 Buzzard Gizzards
  complete 703 when quest 703 is active
  > Collect 4 Buzzard Wings
  note: Avoid elite Malevolent Mirages and rare Zaricotl.

step "Kill Dustbowl ogres for Mus'hale's Stolen Supplies." when game is forever and quest 97663 is active and quest 97663 is not complete
  label: do976631
  goto "Badlands" 30 57 radius=20 optional
  complete 97663 objective=1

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

step "KILL Stonevault Bonesnapper / Stonevault Shaman around (47.3, 69.9) until you have 10 Indurium Flake for [Indurium]." when quest 1108 is active
  label: book0014
  goto "Badlands" 47.3 69.9 radius=20 optional
  complete 1108
  > KILL Stonevault Bonesnapper / Stonevault Shaman until you have 10 Indurium Flake

step "TURN IN [Theldurin the Lost] to Theldurin the Lost. [IF CARRIED]" when quest 687 is active
  label: book0019
  goto "Badlands" 51.4 76.9 radius=20 optional
  turnin 687

step "ACCEPT [The Lost Fragments] from Theldurin the Lost." when quest 692 is not completed and quest 692 is not active and quest 687 is completed
  label: book0020
  goto "Badlands" 51.4 76.9 radius=20 optional
  accept 692
  optional

step "LOOT the three scroll fragments from the quest-listed creatures; follow the exact quest counters before returning to Theldurin" when quest 692 is active
  label: fragmentsnote

step "Complete The Lost Fragments" when (quest 692 is active)
  label: grouped_book0021
  goto "Badlands" 54.4 83.8 radius=20 optional when quest 692 is active
  complete 692 objective=1 when quest 692 is active
  complete 692 objective=2 when quest 692 is active
  complete 692 objective=3 when quest 692 is active
  note: KILL Enraged Rock Elemental until you have 1 Torn Scroll Fragment; KILL Enraged Rock Elemental until you have 1 Crumpled Scroll Fragment; KILL Enraged Rock Elemental until you have 1 Singed Scroll Fragment.

step "TURN IN [The Lost Fragments] to Theldurin the Lost." when (quest 692 is active) and quest 692 is complete
  label: book0025
  goto "Badlands" 51.4 76.9 radius=20 optional
  turnin 692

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

step "ACCEPT [Study of the Elements: Rock] from Lotwil Veriatus" when level >= 42 and quest 711 is completed and quest 712 is not completed and quest 712 is not active
  label: rock3
  goto "Badlands" 25.9 44.9 radius=20 optional
  optional
  accept 712

step "KILL Greater Rock Elementals for five Bracers of Rock Binding; optional: level 42-44 enemies; skip if unsafe" when quest 712 is active
  label: rock3kill
  goto "Badlands" 5 85 radius=20 optional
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

step "ACCEPT [Report to Helgrum] from Neeka Bloodscar. [carry to Helgrum the Swift, Stonard  -  Chapter 24]" when quest 1420 is not completed and quest 1420 is not active
  label: book0032
  goto "Badlands" 6.5 47.2 radius=20 optional
  accept 1420

step "TURN IN [Supplies and Studies] to Mus'hale." when game is forever and quest 97663 is active and quest 97663 is complete
  label: give97663
  goto "Badlands" 4.12 46.22 radius=20 optional
  turnin 97663

step "TURN IN [Badlands Reagent Run] to Jarkal Mossmeld." when (quest 2258 is active) and quest 2258 is complete
  label: book0031
  goto "Badlands" 2.4 46.1 radius=20 optional
  turnin 2258

]])
