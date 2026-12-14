ScorpioPathfinder.LoadBundled([[
format 2
names
  item 12230 "Felwood Slime Sample"
  quest 4293 "A Sample of Slime..."
  item 10695 "Box of Empty Vials"
  quest 3568 "Seeping Corruption"
  quest 3444 "The Stone Circle"
  quest 91608 "Gettin' Buzzed"
  zone 1413 "The Barrens"
  zone 1440 "Ashenvale"
  zone 1444 "Feralas"
  zone 1446 "Tanaris"
  zone 1447 "Azshara"
  zone 1448 "Felwood"
  zone 1450 "Moonglade"
  zone 1452 "Winterspring"
  zone 1454 "Orgrimmar"
  quest 939 "Flute of Xavaric"
  quest 3381 "A Meeting with the Master"
  quest 3504 "Betrayed"
  quest 3505 "Betrayed"
  quest 3506 "Betrayed"
  quest 3507 "Betrayed"
  quest 3517 "Stealing Knowledge"
  quest 3518 "Delivery to Magatha"
  quest 3541 "Delivery to Jes'rimon"
  quest 3542 "Delivery to Andron Gant"
  quest 3561 "Delivery to Archmage Xylem"
  quest 3563 "Jes'rimon's Payment to Jediga"
  quest 3565 "Xylem's Payment to Jediga"
  quest 3601 "Kim'jael Indeed!"
  quest 4102 "Cleansing Felwood"
  quest 4108 "Salve via Hunting"
  quest 4120 "The Strength of Corruption"
  quest 4147 "Marvon's Workshop"
  quest 4300 "Bone-Bladed Weapons"
  quest 4421 "The Corruption of the Jadefire"
  quest 4441 "Felbound Ancients"
  quest 4442 "Purified!"
  quest 4505 "Well of Corruption"
  quest 4506 "Corrupted Sabers"
  quest 4521 "Wild Guardians"
  quest 4721 "Wild Guardians"
  quest 4741 "Wild Guardians"
  quest 4906 "Further Corruption"
  quest 5155 "Forces of Jaedenar"
  quest 5156 "Verifying the Corruption"
  quest 5157 "Collection of the Corrupt Water"
  quest 5158 "Seeking Spiritual Aid"
  quest 5159 "Cleansed Water Returns to Felwood"
  quest 5202 "A Strange Red Key"
  quest 5203 "Rescue From Jaedenar"
  quest 5204 "Retribution of the Light"
  quest 5385 "The Remains of Trey Lightforge"
  quest 5534 "Kim'jael's Missing Equipment"
  quest 5535 "Spiritual Unrest"
  quest 5536 "A Land Filled with Hatred"
  quest 6162 "A Husband's Last Battle"
  quest 8460 "Timbermaw Ally"
  quest 8461 "Deadwood of the North"
  quest 8462 "Speak to Nafien"
  quest 8464 "Winterfall Activity"
  quest 8465 "Speak to Salfa"
  quest 8470 "Deadwood Ritual Totem"
  quest 86577 "A Sampling of Putrescence"
  quest 86746 "The Legashi Threat"
  quest 86747 "Legashi Horns"
  quest 86752 "Report to Rageroar"
  quest 86777 "Master Feardred"
  quest 86791 "Missing Blackmaw Scouts"
  quest 86792 "Thinning Their Forces"
  quest 86796 "Later, Satyr"
  quest 86797 "Return to Rageroar"
  quest 86798 "Timbermaw Reinforcements"
  quest 86814 "Blackmaw Counter-Offensive"
  quest 87346 "Chieftain Bloodmaw"
  quest 91488 "Home on the Range"
  quest 91497 "Seals of the Sin'dorei"
  quest 91500 "An Explosive Gambit"
  quest 91531 "Revenge Exacted"
  quest 5887 "Salve via Hunting"
  item 12906 "Purified Moon Well Water"
  quest 5165 "Dousing the Flames of Protection"
  quest 86799 "Encroaching Corruption"
  quest 86804 "An Unlikely Source"
  quest 86812 "Transmuted Tincture"
  quest 86813 "Potential Panacea"
  quest 86925 "Toil and Trouble"
  quest 86926 "Felfire Burn, Cauldron Bubble"
  quest 86927 "Running Firewater"
  quest 91737 "Remote Contact"
  quest 91952 "The Source of the Corruption"

guide h-22-azshara-felwood
title: Chapter 22: Azshara to Felwood (50-54)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 50-54
version: 17
next: h-23-winterspring

step "Fly to Ratchet for the workshop." when quest 4147 is active or (quest 3444 is active and quest 3444 is not complete)
  label: workshopTaxi
  goto "Tanaris" 51.6 25.5 radius=20 optional
  fly "Ratchet"

step "FLY Gadgetzan to Orgrimmar; if Marvon's Workshop is active, stop at Ratchet first." when quest 4147 is not active and (quest 3444 is not active or quest 3444 is complete) and zone is "Tanaris"
  label: book0001
  goto "Tanaris" 51.6 25.5 radius=20 optional
  fly "Orgrimmar"

step "TURN IN [Marvon's Workshop] to Liv Rizzlefix at Marvon's workshop." when quest 4147 is active
  label: marvon22
  goto "The Barrens" 62 38 radius=20 optional
  turnin 4147

step "COLLECT the Stone Circle from Marvon's Chest inside Liv's workshop at the north end of Ratchet's docks." when quest 3444 is active and quest 3444 is not complete
  label: cp67_stone_collect
  goto "The Barrens" 62 38 radius=20 optional
  collect 10556 count=1 for=3444

step "Fly from Ratchet to Orgrimmar." when zone is "The Barrens"
  label: ratchetOrg
  goto "The Barrens" 63.1 37.2 radius=20 optional
  fly "Orgrimmar"

step "TURN IN Bone-Bladed Weapons to Jes'rimon." when quest 4300 is active
  label: book0002
  goto "Orgrimmar" 55.5 34.1 radius=20 optional
  turnin 4300

step "ACCEPT Betrayed from Belgrom if offered; on Forever, Ag'tor may offer the next part directly." when quest 3504 is not completed and quest 3504 is not active
  label: book0003
  goto "Orgrimmar" 75.2 34.2 radius=20 optional
  optional
  accept 3504

step "ACCEPT [A Donation of Runecloth] from Rashona Straglash if eligible and carrying 60 Runecloth."
  label: book0004
  goto "Orgrimmar" 63.6 51.2 radius=20
  optional

step "TURN IN [A Donation of Runecloth] to Rashona Straglash with 60 Runecloth."
  label: book0005
  goto "Orgrimmar" 63.6 51.2 radius=20
  optional

step "ACCEPT [A Donation of Runecloth] from Vehena if eligible and carrying 60 Runecloth."
  label: book0006
  goto "Orgrimmar" 37.7 87.9 radius=20
  optional

step "TURN IN [A Donation of Runecloth] to Vehena with 60 Runecloth."
  label: book0007
  goto "Orgrimmar" 37.7 87.9 radius=20
  optional

step "FLY Orgrimmar to Valormok if learned; otherwise ride east via the Ashenvale/Azshara road."
  label: book0008
  goto "Orgrimmar" 45.1 63.9 radius=20 optional
  fly "Valormok" when taxi "Valormok" is known

step "TAKE flight path from Kroum at Valormok."
  label: book0020
  goto "Azshara" 22 49.6 radius=20 optional
  taxi "Valormok"

step "TURN IN [Betrayed] to Ag'tor Bloodfist." when quest 3504 is active
  label: book0009
  goto "Azshara" 22.3 51.5 radius=20 optional
  turnin 3504

step "ACCEPT [Betrayed] from Ag'tor Bloodfist." when quest 3505 is not completed and quest 3505 is not active
  label: book0010
  goto "Azshara" 22.3 51.5 radius=20 optional
  accept 3505

step "TURN IN [Remote Contact] to Jediga." when game is forever and quest 91737 is active
  label: give91737
  goto "Azshara" 22.6 51.4 radius=20 optional
  turnin 91737

step "ACCEPT [Stealing Knowledge] from Jediga." when quest 3517 is not completed and quest 3517 is not active
  label: book0021
  goto "Azshara" 22.6 51.4 radius=20 optional
  accept 3517

step "ACCEPT [Home on the Range] from Kurll." when game is forever and level >= 45 and quest 91488 is not completed and quest 91488 is not active
  label: forever91488accept
  goto "Azshara" 21.8 52.1 radius=20 optional
  accept 91488

step "ACCEPT [Gettin' Buzzed] from Kurll." when game is forever and quest 91608 is not completed and quest 91608 is not active
  label: forever91608accept
  goto "Azshara" 21.9 52.1 radius=20 optional
  accept 91608

step "ACCEPT A Meeting with the Master if offered; otherwise Sanath can teleport you to Xylem directly." when quest 3381 is not completed and quest 3381 is not active
  label: book0022
  goto "Azshara" 28.1 50.1 radius=20 optional
  optional
  accept 3381

step "ACCEPT [Spiritual Unrest] from Loh'atu." when quest 5535 is not completed and quest 5535 is not active
  label: book0011
  goto "Azshara" 11.4 78.2 radius=20 optional
  accept 5535

step "ACCEPT [A Land Filled with Hatred] from Loh'atu." when quest 5536 is not completed and quest 5536 is not active
  label: book0012
  goto "Azshara" 11.4 78.2 radius=20 optional
  accept 5536

step "Spiritual Unrest and nearby quests" when (quest 5535 is active) or (quest 5536 is active)
  label: grouped_book0013
  goto "Azshara" 16.4 70 radius=20 optional when quest 5535 is active
  complete 5535 objective=1 when quest 5535 is active
  complete 5535 objective=2 when quest 5535 is active
  note: KILL 6 Highborne Apparitions; KILL 6 Highborne Lichlings.
  goto "Azshara" 20.1 61.8 radius=20 optional when quest 5536 is active
  complete 5536 objective=1 when quest 5536 is active
  complete 5536 objective=2 when quest 5536 is active
  complete 5536 objective=3 when quest 5536 is active
  note: KILL 6 Haldarr Satyrs; KILL 2 Haldarr Tricksters; KILL 2 Haldarr Felsworn.

step "TURN IN [Spiritual Unrest] to Loh'atu." when (quest 5535 is active) and quest 5535 is complete
  label: book0018
  goto "Azshara" 11.4 78.2 radius=20 optional
  turnin 5535

step "TURN IN [A Land Filled with Hatred] to Loh'atu." when (quest 5536 is active) and quest 5536 is complete
  label: book0019
  goto "Azshara" 11.4 78.2 radius=20 optional
  turnin 5536

step "KILL Mosshoof coursers and other eligible Mosshoof deer for 5 Mosshoof Hides." when game is forever and quest 91488 is active
  label: forever91488complete
  goto "Azshara" 21 54 radius=20 optional
  complete 91488

step "USE Kurll's pellet gun to knock the wasp nests out of the trees west of camp; KILL the Honey Wasps and LOOT 5 honey for [Gettin' Buzzed]." when game is forever and quest 91608 is active and quest 91608 is not complete
  label: forever91608complete
  goto "Azshara" 16.6 54.4 radius=25 optional
  use 238501
  complete 91608

step "TURN IN [Home on the Range] to Kurll." when game is forever and quest 91488 is active
  label: forever91488turnin
  goto "Azshara" 21.8 52.1 radius=20 optional
  turnin 91488

step "TURN IN [Gettin' Buzzed] to Kurll." when game is forever and quest 91608 is active and quest 91608 is complete
  label: forever91608turnin
  goto "Azshara" 21.9 52.1 radius=20 optional
  turnin 91608

step "KILL Thunderhead Hippogryphs for 2 Undamaged Hippogryph Feathers if the quest is active." when quest 3381 is active
  label: book0028
  goto "Azshara" 18.4 54.1 radius=20
  optional

step "TURN IN [A Meeting with the Master] to Sanath Lim-yo." when quest 3381 is active
  label: book0042
  goto "Azshara" 28.1 50.1 radius=20 optional
  optional
  turnin 3381

step "ACCEPT [The Legashi Threat] from Ekkal." when game is forever and level >= 47 and quest 86746 is not completed and quest 86746 is not active
  label: forever86746accept
  goto "Azshara" 42 38.9 radius=20 optional
  accept 86746

step "ACCEPT [Encroaching Corruption] from Furze." when game is forever and quest 86799 is not active and quest 86799 is not completed and level >= 47
  label: furze
  optional
  goto "Azshara" 45.3 22.3 radius=20 optional
  accept 86799
  note: Take the ramp west of the strand and follow the upper path toward Ursolan.

step "TURN IN [Encroaching Corruption] to Elder Bramblesnap." when game is forever and quest 86799 is active
  label: elder
  goto "Azshara" 41.7 19.5 radius=20 optional
  turnin 86799

step "ACCEPT [An Unlikely Source] from Elder Bramblesnap." when game is forever and quest 86804 is not active and quest 86804 is not completed and quest 86799 is completed
  label: a86804
  goto "Azshara" 41.7 19.5 radius=20 optional
  accept 86804

step "ACCEPT [Kim'jael Indeed!] from Kim'jael." when quest 3601 is not completed and quest 3601 is not active
  label: book0023
  goto "Azshara" 53.5 21.8 radius=20 optional
  accept 3601

step "TURN IN [An Unlikely Source] to the Legashi Cauldron." when game is forever and quest 86804 is active
  label: vat
  goto "Azshara" 57.7 21 radius=20 optional
  turnin 86804

step "ACCEPT [Toil and Trouble] from the Legashi Cauldron." when game is forever and quest 86925 is not active and quest 86925 is not completed and quest 86804 is completed
  label: a86925
  goto "Azshara" 57.7 21 radius=20 optional
  accept 86925

step "Hunt Legashi satyrs east of the cauldron." when game is forever and quest 86925 is active and quest 86925 is not complete
  label: recipe
  goto "Azshara" 61 23 radius=20 optional
  complete 86925
  > Loot the Legashi Firewater Recipe.
  note: Save horns and count these kills for Ekkal.

step "TURN IN [Toil and Trouble] to the Legashi Cauldron." when game is forever and quest 86925 is active and quest 86925 is complete
  label: t86925
  goto "Azshara" 57.7 21 radius=20 optional
  turnin 86925

step "ACCEPT [Felfire Burn, Cauldron Bubble] from the Legashi Cauldron." when game is forever and quest 86926 is not active and quest 86926 is not completed and quest 86925 is completed
  label: a86926
  goto "Azshara" 57.7 21 radius=20 optional
  accept 86926

step "Search the Satyrweed Brambles by the cauldron." when game is forever and quest 86926 is active and quest 86926 is not complete
  label: weed
  goto "Azshara" 57.9 22.1 radius=20 optional
  complete 86926 objective=1
  > Gather 5 Satyrweed.

step "Search the southern Legashi camp for a Fel Mote." when game is forever and quest 86926 is active and quest 86926 is not complete
  label: mote
  goto "Azshara" 61 25 radius=20 optional
  complete 86926 objective=2
  > Collect 1 Fel Mote.

step "TURN IN [Felfire Burn, Cauldron Bubble] to the Legashi Cauldron." when game is forever and quest 86926 is active and quest 86926 is complete
  label: t86926
  goto "Azshara" 57.7 21 radius=20 optional
  turnin 86926

step "ACCEPT [Running Firewater] from the Legashi Cauldron." when game is forever and quest 86927 is not active and quest 86927 is not completed and quest 86926 is completed
  label: a86927
  goto "Azshara" 57.7 21 radius=20 optional
  accept 86927
  note: Keep the firewater for Elder Bramblesnap.

step "Legashi satyr camp objectives" when game is forever and quest 86746 is active
  label: grouped_legashi
  goto "Azshara" 52 19 radius=45 optional
  complete 86746 objective=1
  > Kill 5 Legashi Satyrs
  complete 86746 objective=2
  > Kill 5 Legashi Rogues
  goto "Azshara" 50 20 radius=45 optional
  complete 86746 objective=3
  > Kill 5 Legashi Hellcallers
  note: Save Severed Legashi Horns for the follow-up.

step "TURN IN [Running Firewater] to Elder Bramblesnap." when game is forever and quest 86927 is active
  label: water
  goto "Azshara" 41.7 19.5 radius=20 optional
  turnin 86927

step "ACCEPT [Transmuted Tincture] from Elder Bramblesnap." when game is forever and quest 86812 is not active and quest 86812 is not completed and quest 86927 is completed
  label: a86812
  goto "Azshara" 41.7 19.5 radius=20 optional
  accept 86812

step "Weaken Mosshoof Coursers or Thunderhead Skystormers." when game is forever and quest 86812 is active and quest 86812 is not complete
  label: tincture
  goto "Azshara" 47.4 22.9 radius=20 optional
  complete 86812
  > Use Satyrweed Tincture on 3 weakened animals.
  note: Stop attacking before using the tincture.

step "TURN IN [Transmuted Tincture] to Elder Bramblesnap." when game is forever and quest 86812 is active and quest 86812 is complete
  label: t86812
  goto "Azshara" 41.7 19.5 radius=20 optional
  turnin 86812

step "ACCEPT [Potential Panacea] from Elder Bramblesnap." when game is forever and quest 86813 is not active and quest 86813 is not completed and quest 86812 is completed
  label: a86813
  goto "Azshara" 41.7 19.5 radius=20 optional
  accept 86813

step "Give the panacea to Furze." when game is forever and quest 86813 is active and quest 86813 is not complete
  label: panacea
  goto "Azshara" 45.3 22.3 radius=20 optional
  complete 86813
  > Administer Bramblesnap's Panacea.

step "TURN IN [Potential Panacea] to Elder Bramblesnap." when game is forever and quest 86813 is active and quest 86813 is complete
  label: t86813
  goto "Azshara" 41.7 19.5 radius=20 optional
  turnin 86813

step "Kim'jael Indeed! and nearby quests" when (quest 3601 is active) or (quest 3505 is active)
  label: grouped_book0029
  goto "Azshara" 57.6 29 radius=20 optional when quest 3601 is active
  complete 3601 objective=1 when quest 3601 is active
  complete 3601 objective=2 when quest 3601 is active
  complete 3601 objective=3 when quest 3601 is active
  complete 3601 objective=4 when quest 3601 is active
  note: LOOT Kim'jael's Compass from equipment crates in the blood elf camp; LOOT Kim'jael's Scope from equipment crates in the blood elf camp; LOOT Kim'jael's Stuffed Chicken from equipment crates in the blood elf camp; LOOT Kim'jael's Wizzlegoober from equipment crates in the blood elf camp.
  goto "Azshara" 57.1 28.5 radius=20 optional when quest 3505 is active
  complete 3505 objective=1 when quest 3505 is active
  complete 3505 objective=2 when quest 3505 is active
  note: KILL 6 Blood Elf Reclaimers on Forever (10 on Classic); KILL 6 Blood Elf Surveyors on Forever (10 on Classic).

step "DISCOVER Rimtori's camp at the stone circle; ensure all kill and discovery objectives are complete." when quest 3505 is active
  label: rimtoriCamp
  goto "Azshara" 59.5 31.3 radius=20

step "TURN IN [Betrayed] to the Tome of Summoning." when (quest 3505 is active) and quest 3505 is complete
  label: book0035
  goto "Azshara" 59.5 31.3 radius=20 optional
  turnin 3505

step "ACCEPT [Seals of the Sin'dorei] from Sin'dorei Tome of Summoning." when game is forever and quest 3505 is completed and quest 91497 is not completed and quest 91497 is not active
  label: sealAccept
  goto "Azshara" 59.5 31.3 radius=20 optional
  accept 91497

step "KILL Magister Hawkhelm and loot Seal of the Warrior." when game is forever and quest 91497 is active
  label: sealWarrior
  goto "Azshara" 56.5 26.8 radius=20 optional

step "KILL Lieutenant Suncrest and loot Seal of the Warden." when game is forever and quest 91497 is active
  label: sealWarden
  goto "Azshara" 66 29 radius=20 optional

step "KILL Ranger Lydrea (patrols nearby) and loot Seal of the Ranger." when game is forever and quest 91497 is active
  label: sealRanger
  goto "Azshara" 69 30 radius=20 optional

step "TURN IN [Seals of the Sin'dorei] to Sin'dorei Tome of Summoning." when game is forever and quest 91497 is active
  label: sealTurn
  goto "Azshara" 59.5 31.3 radius=20 optional
  turnin 91497

step "ACCEPT [An Explosive Gambit] from Sin'dorei Tome of Summoning." when game is forever and quest 91497 is completed and quest 91500 is not completed and quest 91500 is not active
  label: gambitAccept
  goto "Azshara" 59.5 31.3 radius=20 optional
  accept 91500

step "DISMOUNT inside the summoning circle, use the supplied seals, defeat Magus Rimtori and loot her head. If the fight is unsafe, defer until stronger." when game is forever and quest 91500 is active
  label: gambitKill
  goto "Azshara" 59.5 31.3 radius=20
  optional

step "ACCEPT [Betrayed] from Kaldorei Tome of Summoning." when game is classic and quest 3506 is not completed and quest 3506 is not active
  label: book0036
  goto "Azshara" 59.5 31.3 radius=20 optional
  accept 3506

step "ACTIVATE the appropriate focusing crystal and defeat the summoned guard and Magus Rimtori; loot her head if safely soloable." when game is classic and quest 3506 is active
  label: book0037
  goto "Azshara" 59.5 31.3 radius=20
  optional
  complete 3506 when quest 3506 is active

step "TURN IN [Kim'jael Indeed!] to Kim'jael." when (quest 3601 is active) and quest 3601 is complete
  label: book0038
  goto "Azshara" 53.5 21.8 radius=20 optional
  turnin 3601

step "ACCEPT [Kim'jael's Missing Equipment] from Kim'jael." when quest 3601 is completed and quest 5534 is not completed and quest 5534 is not active
  label: book0039
  goto "Azshara" 53.5 21.8 radius=20 optional
  accept 5534

step "KILL Spitelash naga in the Eldarath ruins until Some Rune drops." when quest 5534 is active
  label: book0040
  goto "Azshara" 47.2 42.6 radius=20 optional
  complete 5534 when quest 5534 is active

step "Open Cuely's Box of Empty Vials before the coastal circuit." when quest 3568 is active and quest 3568 is not complete and item 10695 >= 1
  label: cp69_open_vials
  use 10695
  note: Open the box to receive the four labelled empty vials.

step "Fill vial #4 at the designated Azshara tide pool." when quest 3568 is active and item 10694 < 1
  label: cp69_vial4
  goto "Azshara" 47.4 46.3 radius=20 optional
  use 10690
  collect 10694 count=1 for=3568
  note: Stay on accessible coastal paths between tide pools; avoid cliff shortcuts.

step "Fill vial #3 at the designated Azshara tide pool." when quest 3568 is active and item 10693 < 1
  label: cp69_vial3
  goto "Azshara" 48.7 48.4 radius=20 optional
  use 10689
  collect 10693 count=1 for=3568
  note: Stay on accessible coastal paths between tide pools; avoid cliff shortcuts.

step "Fill vial #2 at the designated Azshara tide pool." when quest 3568 is active and item 10692 < 1
  label: cp69_vial2
  goto "Azshara" 48.0 51.2 radius=20 optional
  use 10688
  collect 10692 count=1 for=3568
  note: Stay on accessible coastal paths between tide pools; avoid cliff shortcuts.

step "Fill vial #1 at the designated Azshara tide pool." when quest 3568 is active and item 10691 < 1
  label: cp69_vial1
  goto "Azshara" 48.0 60.6 radius=20 optional
  use 10687
  collect 10691 count=1 for=3568
  note: Stay on accessible coastal paths between tide pools; avoid cliff shortcuts.

step "Complete Stealing Knowledge" when (quest 3517 is active)
  label: grouped_book0024
  goto "Azshara" 39.6 45.8 radius=20 optional when quest 3517 is active
  complete 3517 objective=1 when quest 3517 is active
  complete 3517 objective=2 when quest 3517 is active
  complete 3517 objective=3 when quest 3517 is active
  complete 3517 objective=4 when quest 3517 is active
  note: LOOT Tablet of Beth'Amara; search the surrounding ruins for alternate spawn positions; LOOT Tablet of Jin'yael; search the surrounding ruins for alternate spawn positions; LOOT Tablet of Markri; search the surrounding ruins for alternate spawn positions; LOOT Tablet of Sael'hai; search the surrounding ruins for alternate spawn positions.
  goto "Azshara" 36.9 52.3 radius=20 optional when quest 3517 is active
  goto "Azshara" 37.4 51.7 radius=20 optional when quest 3517 is active
  goto "Azshara" 37.9 48.8 radius=20 optional when quest 3517 is active

step "TURN IN [The Legashi Threat] to Ekkal." when (game is forever and quest 86746 is active) and quest 86746 is complete
  label: forever86746turnin
  goto "Azshara" 42 38.9 radius=20 optional
  turnin 86746

step "ACCEPT [Legashi Horns] from Ekkal." when game is forever and quest 86746 is completed and quest 86747 is not completed and quest 86747 is not active
  label: hornsFirst
  goto "Azshara" 42 38.9 radius=20 optional
  optional
  accept 86747

step "TURN IN [Kim'jael's Missing Equipment] to Kim'jael." when (quest 5534 is active) and quest 5534 is complete
  label: book0041
  goto "Azshara" 53.5 21.8 radius=20 optional
  turnin 5534

step "SAVE or finish collecting 5 Severed Legashi Horns while in the Legashi ruins. Do not grind repeated turn-ins for XP." when game is forever and quest 86747 is active
  label: hornsCollect
  goto "Azshara" 52 19 radius=20
  optional

step "TURN IN [Legashi Horns] to Ekkal." when game is forever and quest 86747 is active
  label: hornsTurn
  goto "Azshara" 42 38.9 radius=20 optional
  optional
  turnin 86747

step "ACCEPT Report to Rageroar if Neutral with Timbermaw Hold and offered; if not, defer the chain until after Felwood reputation work." when game is forever and quest 86746 is completed and quest 86752 is not completed and quest 86752 is not active
  label: rageroarReport
  goto "Azshara" 42 38.9 radius=20 optional
  optional
  accept 86752

step "TURN IN [Report to Rageroar] to Gatekeeper Rageroar." when game is forever and quest 86752 is active
  label: rageroarTurn
  goto "Azshara" 42.4 20.2 radius=20 optional
  turnin 86752

step "ACCEPT [Missing Blackmaw Scouts] from Gatekeeper Rageroar." when game is forever and quest 86752 is completed and quest 86791 is not completed and quest 86791 is not active
  label: scoutAccept
  goto "Azshara" 42.4 20.2 radius=20 optional
  accept 86791

step "TURN IN [Missing Blackmaw Scouts] to Korsa." when game is forever and quest 86791 is active
  label: scoutTurn
  goto "Azshara" 63 21.5 radius=20 optional
  turnin 86791

step "ACCEPT [Master Feardred] from Korsa." when game is forever and quest 86791 is completed and quest 86777 is not completed and quest 86777 is not active
  label: feardredAccept
  goto "Azshara" 63 21.5 radius=20 optional
  optional
  accept 86777

step "ACCEPT [Thinning Their Forces] from Korsa." when game is forever and quest 86791 is completed and quest 86792 is not completed and quest 86792 is not active
  label: thinningAccept
  goto "Azshara" 63 21.5 radius=20 optional
  optional
  accept 86792

step "KILL Master Feardred in the nearby southern camp and loot his amulet if safe." when game is forever and quest 86777 is active
  label: feardredKill
  goto "Azshara" 63 25 radius=20
  optional

step "KILL 6 Legashi Hellraisers, 4 Legashi Soulstealers and 2 Legashi Blackguards in the stronghold area if safe. Avoid elite packs." when game is forever and quest 86792 is active
  label: thinningKills
  goto "Azshara" 63 25 radius=20
  optional
  note: SKIP [Later, Satyr] at Graal. Escort out of the stronghold.

step "TURN IN [Master Feardred] to Korsa." when game is forever and quest 86777 is active
  label: feardredTurn
  goto "Azshara" 63 21.5 radius=20 optional
  optional
  turnin 86777

step "TURN IN [Thinning Their Forces] to Korsa." when game is forever and quest 86792 is active
  label: thinningTurn
  goto "Azshara" 63 21.5 radius=20 optional
  optional
  turnin 86792

step "ACCEPT [Return to Rageroar] from Korsa." when game is forever and quest 86777 is completed and quest 86792 is completed and quest 86797 is not completed and quest 86797 is not active
  label: rageroarReturn
  optional
  goto "Azshara" 63 21.5 radius=20 optional
  accept 86797
  note: If Korsa requires Graal's escort, skip this follow-up unless you have completed the escort.

step "TURN IN [Return to Rageroar] to Gatekeeper Rageroar." when game is forever and quest 86797 is active
  label: rageroarReturnTurn
  goto "Azshara" 42.4 20.2 radius=20 optional
  turnin 86797

step "ACCEPT [Timbermaw Reinforcements] from Gatekeeper Rageroar." when game is forever and quest 86797 is completed and quest 86798 is not completed and quest 86798 is not active
  label: reinforcementAccept
  goto "Azshara" 42.4 20.2 radius=20 optional
  accept 86798

step "TURN IN [Stealing Knowledge] to Jediga." when (quest 3517 is active) and quest 3517 is complete
  label: book0043
  goto "Azshara" 22.6 51.4 radius=20 optional
  turnin 3517

step "ACCEPT [Delivery to Archmage Xylem] from Jediga." when quest 3561 is not completed and quest 3561 is not active
  label: book0044
  goto "Azshara" 22.6 51.4 radius=20 optional
  accept 3561

step "ACCEPT [Delivery to Jes'rimon] from Jediga." when quest 3541 is not completed and quest 3541 is not active
  label: book0050
  goto "Azshara" 22.6 51.4 radius=20 optional
  accept 3541

step "ACCEPT [Delivery to Magatha] from Jediga." when quest 3518 is not completed and quest 3518 is not active
  label: book0051
  goto "Azshara" 22.6 51.4 radius=20 optional
  accept 3518

step "ACCEPT [Delivery to Andron Gant] from Jediga." when quest 3542 is not completed and quest 3542 is not active
  label: book0052
  goto "Azshara" 22.6 51.4 radius=20 optional
  accept 3542

step "SPEAK to Sanath Lim-yo to teleport to the summit path, then climb the tower to Xylem." when quest 3561 is active
  label: xylemTeleport
  goto "Azshara" 28.1 50.1 radius=20

step "TURN IN [Delivery to Archmage Xylem] to Archmage Xylem." when quest 3561 is active
  label: book0045
  goto "Azshara" 29.2 40.2 radius=20 optional
  turnin 3561

step "ACCEPT [Xylem's Payment to Jediga] from Archmage Xylem." when quest 3561 is completed and quest 3565 is not completed and quest 3565 is not active
  label: book0046
  goto "Azshara" 29.2 40.2 radius=20 optional
  accept 3565

step "TURN IN [Xylem's Payment to Jediga] to Jediga." when quest 3565 is active
  label: book0047
  goto "Azshara" 22.6 51.4 radius=20 optional
  turnin 3565

step "TURN IN [An Explosive Gambit] to Ag'tor Bloodfist." when game is forever and quest 91500 is active
  label: gambitTurn
  goto "Azshara" 22.3 51.5 radius=20 optional
  optional
  turnin 91500

step "ACCEPT [Revenge Exacted] from Ag'tor Bloodfist." when game is forever and quest 91500 is completed and quest 91531 is not completed and quest 91531 is not active
  label: revengeAccept
  goto "Azshara" 22.3 51.5 radius=20 optional
  accept 91531

step "TURN IN [Betrayed] to Ag'tor Bloodfist." when (game is classic and quest 3506 is active) and quest 3506 is complete
  label: book0048
  goto "Azshara" 22.3 51.5 radius=20 optional
  optional
  turnin 3506

step "ACCEPT [Betrayed] from Ag'tor Bloodfist." when game is classic and quest 3506 is completed and quest 3507 is not completed and quest 3507 is not active
  label: book0049
  goto "Azshara" 22.3 51.5 radius=20 optional
  accept 3507

step "FLY Valormok to Orgrimmar."
  label: book0053
  goto "Azshara" 22 49.6 radius=20 optional
  fly "Orgrimmar"

step "TURN IN [Delivery to Jes'rimon] to Jes'rimon." when quest 3541 is active
  label: book0054
  goto "Orgrimmar" 55.5 34.1 radius=20 optional
  turnin 3541

step "ACCEPT [Jes'rimon's Payment to Jediga] from Jes'rimon." when quest 3541 is completed and quest 3563 is not completed and quest 3563 is not active
  label: jesPayment
  goto "Orgrimmar" 55.5 34.1 radius=20 optional
  accept 3563

step "TURN IN [Revenge Exacted] to Belgrom Rockmaul." when game is forever and quest 91531 is active
  label: revengeTurn
  goto "Orgrimmar" 75.2 34.2 radius=20 optional
  turnin 91531

step "TURN IN [Betrayed] to Belgrom Rockmaul." when game is classic and quest 3507 is active
  label: book0055
  goto "Orgrimmar" 75.2 34.2 radius=20 optional
  turnin 3507

step "CARRY Magatha and Andron's deliveries to their cities and accept their return payments. Return all three payments to Jediga together on the next Azshara visit." when quest 3563 is active
  label: paymentCarry

step "FLY Orgrimmar to Bloodvenom Post if learned. Otherwise fly to Splintertree Post and ride north through Felwood to Bloodvenom; collect the flight path."
  label: book0056
  goto "Orgrimmar" 45.1 63.9 radius=20 optional
  fly "Bloodvenom Post" when taxi "Bloodvenom Post" is known

step "TAKE FP Brakkar, Bloodvenom Post."
  label: book0057
  goto "Felwood" 34.4 54 radius=20 optional
  taxi "Bloodvenom Post"

step "ACCEPT [A Husband's Last Battle] from Dreka'Sur." when quest 6162 is not completed and quest 6162 is not active
  label: book0058
  goto "Felwood" 34.8 52.7 radius=20 optional
  accept 6162

step "ACCEPT [Well of Corruption] from Winna Hazzard." when quest 4505 is not completed and quest 4505 is not active
  label: book0059
  goto "Felwood" 34.2 52.3 radius=20 optional
  accept 4505

step "ACCEPT [Wild Guardians] at level 52; all owlbeasts are in Winterspring. Carry to Chapter 23." when level >= 52 and quest 4521 is not completed and quest 4521 is not active
  label: book0060
  goto "Felwood" 34.7 52.8 radius=20 optional
  accept 4521

step "ACCEPT [Cleansing Felwood] from Maybess Riverbreeze." when quest 4102 is not completed and quest 4102 is not active
  label: book0061
  goto "Felwood" 46.7 83.1 radius=20 optional
  accept 4102

step "ACCEPT [Timbermaw Ally] from Grazle." when quest 8460 is not completed and quest 8460 is not active
  label: book0062
  goto "Felwood" 50.9 85 radius=20 optional
  accept 8460

step "ACCEPT [Forces of Jaedenar] from Greta Mosshoof." when quest 5155 is not completed and quest 5155 is not active
  label: book0063
  goto "Felwood" 51.2 82.1 radius=20 optional
  accept 5155
  note: SKIP Eridan Bluewind's quests next to Greta (The Corruption of the Jadefire 4421, Further Corruption 4906, Flute of Xavaric 939, Felbound Ancients 4441). They are Alliance-only (race mask 4294967373) in the server DB and in live Forever data.

step "SKIP [Verifying the Corruption] on the solo route. Elite area in Shatter Scar Vale." when quest 5156 is not completed and quest 5156 is not active
  label: book0065
  goto "Felwood" 51 82 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "ACCEPT [The Source of the Corruption] from Greta Mosshoof." when game is forever and quest 91952 is not active and quest 91952 is not completed and level >= 55
  label: hyjal
  optional
  goto "Felwood" 51.21 82.11 radius=20 optional
  accept 91952
  note: Optional. Deliver this to Ketharas in Hyjal at 73.3, 81.9 during Chapter 26a.

step "ACCEPT [A Sampling of Putrescence] from Kelek Skykeeper." when game is forever and level >= 48 and quest 86577 is not completed and quest 86577 is not active
  label: samplingAccept
  goto "Felwood" 51.14 81.75 radius=20 optional
  accept 86577

step "Timbermaw Ally and nearby quests" when (quest 8460 is active) or (quest 6162 is active)
  label: grouped_book0066
  goto "Felwood" 47.8 88.7 radius=20 optional when quest 8460 is active
  complete 8460 objective=1 when quest 8460 is active
  complete 8460 objective=2 when quest 8460 is active
  complete 8460 objective=3 when quest 8460 is active
  note: KILL 6 Deadwood Warriors; KILL 6 Deadwood Pathfinders; KILL 6 Deadwood Gardeners.
  goto "Felwood" 46.4 88.9 radius=20 optional when quest 8460 is active
  goto "Felwood" 48.4 88.7 radius=20 optional when quest 8460 is active
  goto "Felwood" 48 94 radius=20 optional when quest 6162 is active
  complete 6162 when quest 6162 is active
  > KILL Overlord Ror in Deadwood Village and loot his claw

step "KILL Deadwood furbolgs until the Deadwood Ritual Totem drops; do not skip the hidden quest starter. Save Deadwood Headdress Feathers for Timbermaw reputation." when quest 8470 is not completed
  label: book0069
  goto "Felwood" 48 89 radius=20 optional

step "ACCEPT [Deadwood Ritual Totem] from Deadwood Ritual Totem in your bags." when quest 8470 is not completed and quest 8470 is not active
  label: book0070
  goto "Felwood" 48 89 radius=20 optional
  accept 8470

step "TURN IN [Timbermaw Ally] to Grazle." when (quest 8460 is active) and quest 8460 is complete
  label: book0093
  goto "Felwood" 50.9 85 radius=20 optional
  turnin 8460

step "ACCEPT [Speak to Nafien] from Grazle." when quest 8460 is completed and quest 8462 is not completed and quest 8462 is not active
  label: book0094
  goto "Felwood" 50.9 85 radius=20 optional
  accept 8462

step "Well of Corruption and nearby quests" when (quest 4505 is active) or (quest 5155 is active)
  label: grouped_book0083
  goto "Felwood" 32 66 radius=20 optional when quest 4505 is active
  use 12566
  complete 4505 when quest 4505 is active
  > USE Winna's flask at the corrupted moonwell in the Ruins of Constellas
  goto "Felwood" 37.2 60.8 radius=20 optional when quest 5155 is active
  complete 5155 objective=1 when quest 5155 is active
  complete 5155 objective=2 when quest 5155 is active
  complete 5155 objective=3 when quest 5155 is active
  complete 5155 objective=4 when quest 5155 is active
  note: KILL 4 Jaedenar Hounds; KILL 4 Jaedenar Guardians; KILL 6 Jaedenar Adepts; KILL 6 Jaedenar Cultists.
  goto "Felwood" 37.1 60.4 radius=20 optional when quest 5155 is active
  goto "Felwood" 37.4 61 radius=20 optional when quest 5155 is active

step "Collect 15 Felwood Slime Samples from Cursed Oozes around the pools southeast of Jaedenar." when quest 4293 is active and quest 4293 is not complete and item 12230 < 15
  label: cp71_felwood_samples
  goto "Felwood" 40.4 67.5 radius=20 optional
  collect 12230 count=15
  note: Extra samples improve the chance of obtaining five corrupted samples when testing in Undercity; keep any surplus.

step "KEEP killing Jaedenar cultists and demons until the Blood Red Key drops; mandatory item starter." when quest 5202 is not completed and quest 5202 is not active and item 13140 < 1
  label: book0076
  goto "Felwood" 36 56 radius=20
  collect 13140 count=1

step "ACCEPT [A Strange Red Key] from Blood Red Key in your bags." when quest 5202 is not completed and quest 5202 is not active and item 13140 >= 1
  label: book0077
  goto "Felwood" 36 56 radius=20 optional
  use 13140
  accept 5202

step "TURN IN [Forces of Jaedenar] to Greta Mosshoof." when (quest 5155 is active) and quest 5155 is complete
  label: book0095
  goto "Felwood" 51.2 82.1 radius=20 optional
  turnin 5155

step "ACCEPT [Collection of the Corrupt Water] from Greta Mosshoof." when quest 5155 is completed and quest 5157 is not completed and quest 5157 is not active
  label: book0096
  goto "Felwood" 51.2 82.1 radius=20 optional
  accept 5157

step "FILL Greta's canteen at the corrupted moonwell in Jaedenar, not the Constellas well." when quest 5157 is active
  label: book0112
  goto "Felwood" 35 59 radius=20
  use 12922
  complete 5157 when quest 5157 is active

step "TURN IN [A Strange Red Key] to Captured Arko'narin." when quest 5202 is active
  label: book0078
  goto "Felwood" 36.2 55.5 radius=20 optional
  turnin 5202

step "SKIP [Rescue From Jaedenar] on the solo route. Long cave escort with ambushes." when quest 5202 is completed and quest 5203 is not completed and quest 5203 is not active
  label: book0079
  goto "Felwood" 36.2 55.5 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "TURN IN [Rescue From Jaedenar] to Jessir Moonbow." when (quest 5203 is active and quest 5203 is complete) and quest 5203 is complete
  label: book0099
  goto "Felwood" 51.3 82 radius=20 optional
  optional
  turnin 5203

step "ACCEPT [Retribution of the Light] from Jessir Moonbow." when quest 5203 is completed and quest 5204 is not completed and quest 5204 is not active
  label: book0100
  goto "Felwood" 51.3 82 radius=20 optional
  accept 5204

step "TURN IN [Collection of the Corrupt Water] to Greta Mosshoof." when (quest 5157 is active) and quest 5157 is complete
  label: book0134
  goto "Felwood" 51.2 82.1 radius=20 optional
  turnin 5157

step "ACCEPT [Seeking Spiritual Aid] from Greta Mosshoof." when quest 5157 is completed and quest 5158 is not completed and quest 5158 is not active
  label: spiritualAid
  goto "Felwood" 51.2 82.1 radius=20 optional
  accept 5158

step "Ride south out of Felwood. At the fork follow the road east." when quest 5158 is active
  label: aidRoad
  goto "Ashenvale" 55.8 31.2 radius=20

step "Fly from Splintertree Post to Ratchet." when quest 5158 is active
  label: aidFlight
  goto "Ashenvale" 73.3 61.7 radius=20 optional
  fly "Ratchet"

step "TURN IN [Seeking Spiritual Aid] to Islen Waterseer." when quest 5158 is active
  label: islen
  goto "The Barrens" 65.8 43.8 radius=20 optional
  turnin 5158
  note: Follow the coast south from Ratchet to the small camp by the water.

step "ACCEPT [Cleansed Water Returns to Felwood] from Islen Waterseer." when quest 5159 is not active and quest 5159 is not completed and quest 5158 is completed
  label: a5159
  goto "The Barrens" 65.8 43.8 radius=20 optional
  accept 5159

step "Follow the shore north to Bragok in Ratchet." when zone is "The Barrens" and quest 5159 is active
  label: rat_return_fp
  goto "The Barrens" 63.1 37.2 radius=20

step "Fly back to Splintertree Post." when quest 5159 is active and zone is "The Barrens"
  label: returnAsh
  fly "Splintertree Post"

step "Follow the west road, then turn north for Felwood." when quest 5159 is active and zone is "Ashenvale"
  label: returnFork
  goto "Ashenvale" 55.8 31.2 radius=20

step "TURN IN [Cleansed Water Returns to Felwood] to Greta Mosshoof." when quest 5159 is active
  label: clean_return
  goto "Felwood" 51.21 82.11 radius=20 optional
  turnin 5159

step "ACCEPT [Dousing the Flames of Protection] from Greta Mosshoof." when quest 5165 is not active and quest 5165 is not completed and quest 5159 is completed
  label: a5165
  goto "Felwood" 51.21 82.11 radius=20 optional
  accept 5165
  note: Keep the Purified Moon Well Water for all four braziers.

step "Return to Shadow Hold through the moonwell entrance." when (quest 5165 is active and quest 5165 is not complete) or quest 5204 is active or quest 5385 is active
  label: hold_in
  goto "Felwood" 35.4 57.8 radius=20

step "Douse the Brazier of Pain." when quest 5165 is active and quest 5165 is not complete
  label: brazier1
  goto "Felwood" 36.27 56.3 radius=20 optional
  use 12906
  complete 5165 objective=1
  > Extinguish the Brazier of Pain.
  note: Clear nearby guards before using the water.

step "Douse the Brazier of Hatred." when quest 5165 is active and quest 5165 is not complete
  label: brazier4
  goto "Felwood" 36.48 55.19 radius=20 optional
  use 12906
  complete 5165 objective=4
  > Extinguish the Brazier of Hatred.
  note: Clear nearby guards before using the water.

step "Douse the Brazier of Suffering." when quest 5165 is active and quest 5165 is not complete
  label: brazier3
  goto "Felwood" 36.73 53.27 radius=20 optional
  use 12906
  complete 5165 objective=3
  > Extinguish the Brazier of Suffering.
  note: Clear nearby guards before using the water.

step "Douse the Brazier of Malice." when quest 5165 is active and quest 5165 is not complete
  label: brazier2
  goto "Felwood" 37.68 52.69 radius=20 optional
  use 12906
  complete 5165 objective=2
  > Extinguish the Brazier of Malice.
  note: Clear nearby guards before using the water.

step "KILL Rakaiah in Shadow Hold on the next northbound pass; use careful single pulls." when quest 5204 is active
  label: book0101
  goto "Felwood" 38.4 50.5 radius=20
  optional
  complete 5204 when quest 5204 is active

step "TURN IN [Retribution of the Light] to Remains of Trey Lightforge." when (quest 5204 is active) and quest 5204 is complete
  label: book0102
  goto "Felwood" 38.5 50.4 radius=20 optional
  optional
  turnin 5204

step "ACCEPT [The Remains of Trey Lightforge] from Remains of Trey Lightforge." when quest 5204 is completed and quest 5385 is not completed and quest 5385 is not active
  label: book0103
  goto "Felwood" 38.5 50.4 radius=20 optional
  accept 5385

step "Retrace the tunnel past the Brazier of Suffering." when quest 5165 is complete or quest 5385 is active
  label: first_bend
  goto "Felwood" 36.73 53.27 radius=20

step "Follow the slope back to the prisoner's cage." when quest 5165 is complete or quest 5385 is active
  label: first_cage
  goto "Felwood" 36.21 55.47 radius=20

step "Leave Shadow Hold by the moonwell entrance." when quest 5165 is complete or quest 5385 is active
  label: first_out
  goto "Felwood" 35.4 57.8 radius=20

step "TURN IN [A Husband's Last Battle] to Dreka'Sur." when (quest 6162 is active) and quest 6162 is complete
  label: book0087
  goto "Felwood" 34.8 52.7 radius=20 optional
  turnin 6162

step "TURN IN [Well of Corruption] to Winna Hazzard." when (quest 4505 is active) and quest 4505 is complete
  label: book0089
  goto "Felwood" 34.2 52.3 radius=20 optional
  turnin 4505

step "ACCEPT [Corrupted Sabers] from Winna Hazzard." when quest 4505 is completed and quest 4506 is not completed and quest 4506 is not active
  label: book0090
  goto "Felwood" 34.2 52.3 radius=20 optional
  accept 4506

step "RELEASE Winna's kitten at the Ruins of Constellas moonwell. Escort the corrupted kitten immediately back to Bloodvenom Post." when quest 4506 is active
  label: saberRelease
  goto "Felwood" 32 66 radius=20

step "INTERACT with the corrupted kitten beside Winna and release it to her before speaking to Winna." when quest 4506 is active
  label: saberReleaseWinna
  goto "Felwood" 34.2 52.3 radius=20 optional

step "TURN IN [Corrupted Sabers] to Winna Hazzard." when quest 4506 is active
  label: book0133
  goto "Felwood" 34.2 52.3 radius=20 optional
  turnin 4506

step "EXPLORE Shatter Scar Vale and the required craters; kill 2 Entropic Beasts and 2 Entropic Horrors. Avoid elite infernals." when (quest 5156 is active) and quest 5156 is active and quest 5156 is not complete
  label: book0088
  goto "Felwood" 44 43 radius=20
  optional
  complete 5156

step "Collect Putrescent Organs and complete Strength of Corruption in Irontree Woods." when quest 4120 is active or (game is forever and quest 86577 is active)
  label: book0106
  goto "Felwood" 50 25 radius=20 optional
  complete 4120 objective=1 when quest 4120 is active
  > KILL 12 Angerclaw Grizzlies for Strength of Corruption.
  complete 86577 objective=1 when game is forever and quest 86577 is active
  > COLLECT 8 Putrescent Bear Organs from eligible bears for A Sampling of Putrescence (Forever).
  goto "Felwood" 52.7 27.5 radius=20 optional
  complete 4120 objective=2 when quest 4120 is active
  > KILL 12 Felpaw Ravagers for Strength of Corruption.
  complete 86577 objective=2 when game is forever and quest 86577 is active
  > COLLECT 10 Putrescent Wolf Organs from eligible wolves for A Sampling of Putrescence (Forever).

step "KILL Warpwood Moss Flayers and Warpwood Shredders for 15 Blood Amber." when quest 4102 is active
  label: book0086
  goto "Felwood" 57.4 19.3 radius=20 optional
  complete 4102
  > KILL Warpwood Moss Flayers and Warpwood Shredders for 15 Blood Amber

step "TURN IN [Speak to Nafien] to Nafien." when quest 8462 is active
  label: book0113
  goto "Felwood" 64.8 8.1 radius=20 optional
  turnin 8462

step "ACCEPT [Deadwood of the North] from Nafien." when quest 8461 is not completed and quest 8461 is not active
  label: book0114
  goto "Felwood" 64.8 8.1 radius=20 optional
  accept 8461

step "Complete Deadwood of the North" when (quest 8461 is active)
  label: grouped_book0115
  goto "Felwood" 62.1 8.9 radius=20 optional when quest 8461 is active
  complete 8461 objective=1 when quest 8461 is active
  complete 8461 objective=2 when quest 8461 is active
  complete 8461 objective=3 when quest 8461 is active
  note: KILL 6 Deadwood Den Watchers; KILL 6 Deadwood Avengers; KILL 6 Deadwood Shamans.

step "TURN IN [Deadwood of the North] to Nafien." when (quest 8461 is active) and quest 8461 is complete
  label: book0118
  goto "Felwood" 64.8 8.1 radius=20 optional
  turnin 8461

step "ACCEPT [Speak to Salfa] from Nafien." when quest 8461 is completed and quest 8465 is not completed and quest 8465 is not active
  label: book0120
  goto "Felwood" 64.8 8.1 radius=20 optional
  accept 8465

step "RETURN south along the road to Emerald Sanctuary for all pending quest turn-ins; do not enter Winterspring yet."
  label: book0123
  goto "Felwood" 51.3 82 radius=20

step "TURN IN [The Remains of Trey Lightforge] to Jessir Moonbow." when quest 5385 is active
  label: book0104
  goto "Felwood" 51.3 82 radius=20 optional
  turnin 5385

step "TURN IN [Dousing the Flames of Protection] to Greta Mosshoof." when quest 5165 is active and quest 5165 is complete
  label: t5165
  goto "Felwood" 51.21 82.11 radius=20 optional
  turnin 5165
  note: SKIP [A Final Blow] on this solo visit. The three enemies fight together in the lower hall.

step "TURN IN [A Sampling of Putrescence] to Kelek Skykeeper." when (game is forever and quest 86577 is active) and quest 86577 is complete
  label: samplingTurn
  goto "Felwood" 51.14 81.75 radius=20 optional
  turnin 86577

step "TURN IN [Verifying the Corruption] to Taronn Redfeather." when (quest 5156 is active) and quest 5156 is complete
  label: book0129
  goto "Felwood" 51 82 radius=20 optional
  optional
  turnin 5156

step "TURN IN [Cleansing Felwood] to Maybess Riverbreeze." when (quest 4102 is active) and quest 4102 is complete
  label: book0125
  goto "Felwood" 46.7 83.1 radius=20 optional
  turnin 4102

  note: Ask Maybess for a Cenarion Beacon. SKIP [Salve via Mining], [Salve via Gathering], [Salve via Skinning] and [Salve via Disenchanting]. Profession quests.

step "ACCEPT [Salve via Hunting] from Maybess Riverbreeze if offered." when quest 4102 is completed and quest 5887 is not completed and quest 5887 is not active and quest 4108 is not completed and quest 4108 is not active
  label: book0130
  goto "Felwood" 46.7 83.1 radius=20 optional
  optional
  accept 5887
  note: If Maybess requires 6 Corrupted Soul Shards first, skip this step. Keep the Beacon for your next Felwood visit. SKIP repeatable [Salve via Hunting].

step "1729.aa CARRY The Strength of Corruption for the next Feralas visit; if a convenient flight detour exists, deliver now." when quest 4120 is active
  label: book0126
  goto "Felwood" 34.4 54 radius=20
  optional

step "TURN IN [The Strength of Corruption] to Talo Thornhoof." when (quest 4120 is active) and quest 4120 is complete
  label: book0127
  goto "Feralas" 76.2 43.8 radius=20 optional
  optional
  turnin 4120

step "1729.ac Return to Felwood if you made the Feralas delivery."
  label: book0128
  optional

step "SAVE 6 Corrupted Soul Shards and turn in Salve via Hunting to Maybess on your next Felwood pass; no repeated salve grind required." when (quest 5887 is active) or (quest 4108 is active)
  label: carrySalve

step "CARRY Wild Guardians to Winterspring; its 15 Raging Owlbeasts are there, not Felwood." when quest 4521 is active
  label: book0084

step "CARRY Wild Guardians to Winterspring; its 15 Ragged Owlbeasts are there, not Felwood." when quest 4521 is active
  label: book0085

step "Return to Trull Failbane after finishing the first Wild Guardians quest in Chapter 23." when quest 4521 is active
  label: book0091

step "The second Wild Guardians quest (4741) unlocks only after the first is turned in." when quest 4521 is active
  label: book0092

step "The 13 Moontouched Owlbeasts are in Winterspring and belong to the second Wild Guardians quest." when quest 4741 is active
  label: book0111

step "Complete and return the second Wild Guardians stage during Chapter 23." when quest 4741 is active
  label: book0131

step "The third Wild Guardians stage (4721) requires 10 Berserk Owlbeasts in Winterspring." when quest 4721 is active
  label: book0132

step "CHECK Trull at Bloodvenom Post before leaving north; accept Wild Guardians now if you reached level 52." when level >= 52 and quest 4521 is not completed and quest 4521 is not active
  label: wildGuardiansLate
  goto "Felwood" 34.7 52.8 radius=20 optional
  optional
  accept 4521

step "TURN IN Deadwood Ritual Totem to Kernda inside Timbermaw Hold; improve Timbermaw reputation to Unfriendly or better before crossing. Do not attack Timbermaw furbolgs." when quest 8470 is active
  label: book0119
  goto "Felwood" 65.4 2.6 radius=20 optional
  turnin 8470

step "TURN IN [Timbermaw Reinforcements] to Gorn One Eye inside Timbermaw Hold." when game is forever and quest 86798 is active
  label: reinforcementTurn
  goto "Felwood" 65.4 2.6 radius=20 optional
  turnin 86798

step "ACCEPT [Chieftain Bloodmaw] from Gorn One Eye." when game is forever and quest 86798 is completed and quest 87346 is not completed and quest 87346 is not active
  label: chieftainAccept
  goto "Felwood" 65.4 2.6 radius=20 optional
  accept 87346

step "KILL Chieftain Bloodmaw in northern Felwood and loot his mace if safe." when game is forever and quest 87346 is active
  label: chieftainKill
  goto "Felwood" 62 9 radius=20
  optional

step "TURN IN [Chieftain Bloodmaw] to Gorn One Eye inside Timbermaw Hold." when game is forever and quest 87346 is active
  label: chieftainTurn
  goto "Felwood" 65.4 2.6 radius=20 optional
  optional
  turnin 87346

step "SKIP [Blackmaw Counter-Offensive] on the solo route. Elite Prince Halanox in Azshara." when game is forever and quest 87346 is completed and quest 86814 is not completed and quest 86814 is not active
  label: counteroffensiveCarry
  goto "Felwood" 65.4 2.6 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "WALK through Timbermaw Hold to the Winterspring exit. If still Hostile, kill more Deadwood furbolgs until Unfriendly; avoid combat with friendly Timbermaw."
  label: timbermawCross
  goto "Felwood" 64.8 8.1 radius=20

step "TURN IN [Speak to Salfa] to Salfa." when quest 8465 is active
  label: book0121
  goto "Winterspring" 27.7 34.5 radius=20 optional
  turnin 8465

step "ACCEPT Winterfall Activity from Salfa, carry to Chapter 23." when quest 8464 is not completed and quest 8464 is not active
  label: book0122
  goto "Winterspring" 27.7 34.5 radius=20 optional
  accept 8464
]])
