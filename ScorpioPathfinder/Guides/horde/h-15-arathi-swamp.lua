ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1431 "Duskwood"
  quest 1383 "Nothing But The Truth"
  quest 1372 "Nothing But The Truth"
  quest 1146 "The Swarm Grows"
  quest 1145 "The Swarm Grows"
  quest 495 "The Crown of Will"
  quest 2981 "A Threat in Feralas"
  quest 1422 "Threat From the Sea"
  quest 1426 "Threat From the Sea"
  quest 1427 "Threat From the Sea"
  quest 1428 "Continued Threat"
  zone 1411 "Durotar"
  zone 1413 "The Barrens"
  zone 1416 "Alterac Mountains"
  zone 1417 "Arathi Highlands"
  zone 1424 "Hillsbrad Foothills"
  zone 1435 "Swamp of Sorrows"
  zone 1454 "Orgrimmar"
  zone 1458 "Undercity"
  quest 503 "Gol'dir"
  quest 506 "Blackmoore's Legacy"
  quest 513 "Elixir of Agony"
  quest 515 "Elixir of Agony"
  quest 533 "Infiltration"
  quest 544 "Prison Break In"
  quest 545 "Dalaran Patrols"
  quest 552 "Helcular's Revenge"
  quest 553 "Helcular's Revenge"
  quest 556 "Stone Tokens"
  quest 557 "Bracers of Binding"
  quest 638 "Trollbane"
  quest 642 "The Princess Trapped"
  quest 651 "Stones of Binding"
  quest 652 "Breaking the Keystone"
  quest 662 "Deep Sea Salvage"
  quest 663 "Land Ho!"
  quest 664 "Drowned Sorrows"
  quest 665 "Sunken Treasure"
  quest 666 "Sunken Treasure"
  quest 668 "Sunken Treasure"
  quest 669 "Sunken Treasure"
  quest 676 "The Hammer May Fall"
  quest 677 "Call to Arms"
  quest 678 "Call to Arms"
  quest 687 "Theldurin the Lost"
  quest 688 "Myzrael's Allies"
  quest 698 "Lack of Surplus"
  quest 699 "Lack of Surplus"
  quest 737 "Forbidden Knowledge"
  quest 1136 "Frostmaw"
  quest 1164 "To Steal From Thieves"
  quest 1373 "Ongeku"
  quest 1389 "Draenethyst Crystals"
  quest 1392 "Noboru the Cudgel"
  quest 1393 "Galen's Escape"
  quest 1418 "Neeka Bloodscar"
  quest 1430 "Fresh Meat"
  quest 1436 "Alliance Relations"
  quest 93430 "Taking the Bait Back"
  quest 97539 "Silky Sutures"
  quest 93680 "Key to the City"
  item 258530 "Lucky Lure"
  item 260452 "Courier's Shipment"
  item 279601 "Intact Raptor Hide"
  item 278462 "Packaged Tonics"
  item 213421 "Singed Note"
  quest 92519 "Ward Restocking"
  quest 93429 "Blood of My Blood"
  quest 93464 "The Visiting Mage"
  quest 93663 "Lost in Transit"
  quest 95143 "Finding Tan'jani"
  quest 95534 "Strahnbrad Mystery"

guide h-15-arathi-swamp
title: Chapter 15: Arathi Highlands, Visit 2 to Swamp of Sorrows (35-40)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 35-40
version: 18
next: h-16-badlands

step "FLY Ratchet  to  Orgrimmar (The Barrens 63.1, 37.2)."
  label: book0001
  goto "The Barrens" 63.1 37.2 radius=20 optional
  fly "Orgrimmar"

step "TURN IN [Alliance Relations] to Keldran." when quest 1436 is active
  label: book0002
  goto "Orgrimmar" 22.6 52.6 radius=20 optional
  turnin 1436

step "TURN IN [The Swarm Grows] to Belgrom Rockmaul." when quest 1145 is active and quest 1145 is complete
  label: cp70_swarm_belgrom
  goto "Orgrimmar" 75.2 34.2 radius=20 optional
  turnin 1145

step "ACCEPT [The Swarm Grows] from Belgrom; carry to Moktar Krin in Chapter 19." when quest 1145 is completed and quest 1146 is not active and quest 1146 is not completed
  label: cp70_swarm_moktar
  goto "Orgrimmar" 75.2 34.2 radius=20 optional
  accept 1146

step "ACCEPT [A Threat in Feralas] from Belgrom Rockmaul if offered; carry to Camp Mojache in Chapter 19." when quest 2981 is not active and quest 2981 is not completed and quest 2975 is not active and quest 2975 is not completed
  label: cp63_feralas_accept
  goto "Orgrimmar" 75.2 34.2 radius=20 optional
  optional
  accept 2981

step "ZEPPELIN Durotar zeppelin tower  to  Undercity (Durotar 50.6, 12.6). [tower location approximate]"
  label: book0003
  goto "Durotar" 50.6 12.6 radius=20

step "TURN IN [Elixir of Agony] to Master Apothecary Faranell. [IF CARRIED]" when quest 513 is active
  label: book0004
  goto "Undercity" 48.8 69.3 radius=20 optional
  turnin 513

step "ACCEPT [Elixir of Agony] from Master Apothecary Faranell" when quest 513 is completed and quest 515 is not completed and quest 515 is not active
  label: agony15
  goto "Undercity" 48.8 69.3 radius=20 optional
  accept 515

step "OBTAIN a Lesser Troll's Blood Elixir in Forever (Classic: Strong Troll's Blood Potion) from an alchemist or auction house before leaving Undercity" when quest 515 is active
  label: agonyelixir
  goto "Undercity" 64 48 radius=20

step "ACCEPT [The Crown of Will] from Sharlindra in the Apothecarium outer ring, if offered." when quest 495 is not active and quest 495 is not completed
  label: cp68_crown_accept
  optional
  accept 495

step "ACCEPT [To Steal From Thieves] from Genavie Callow." when quest 1164 is not completed and quest 1164 is not active
  label: book0005
  goto "Undercity" 63.8 49.5 radius=20 optional
  accept 1164

step "Forbidden Knowledge is a separate optional dungeon/elite chain from Keeper Bel'dugur; do not accept it as a Badlands delivery."
  label: forbiddencorrect

step "FLY Undercity  to  Tarren Mill (Undercity 63.3, 48.6)."
  label: book0007
  goto "Undercity" 63.3 48.6 radius=20 optional
  fly "Tarren Mill"

step "TURN IN [The Crown of Will] to Melisara outside in Tarren Mill." when quest 495 is active and quest 495 is complete
  label: cp68_crown_turnin
  turnin 495
  note: The subsequent Crown of Will chain is separate; do not accept a difficult elite follow-up on this circuit.

step "ACCEPT [Stone Tokens] from Keeper Bel'varil." when quest 556 is not completed and quest 556 is not active
  label: book0008
  goto "Hillsbrad Foothills" 61.5 20.9 radius=20 optional
  accept 556

step "ACCEPT [Infiltration] from Krusk." when quest 533 is not completed and quest 533 is not active
  label: book0009
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  accept 533

step "ACCEPT [Prison Break In] from Magus Wordeen Voidglare." when quest 544 is not completed and quest 544 is not active
  label: book0010
  goto "Hillsbrad Foothills" 61.6 20.8 radius=20 optional
  accept 544

step "ACCEPT [Key to the City] from Magus Wordeen Voidglare." when game is forever and level >= 30 and quest 93680 is not completed and quest 93680 is not active
  label: spf15_93680_accept
  goto "Hillsbrad Foothills" 61.6 20.8 radius=20 optional
  accept 93680
  note: Forever quest. Live data lists it as a prerequisite of Dalaran Patrols.

step "ACCEPT [Helcular's Revenge] from Novice Thaivand." when quest 552 is not completed and quest 552 is not active
  label: book0011
  goto "Hillsbrad Foothills" 63.9 19.7 radius=20 optional
  accept 552

step "ACCEPT [The Hammer May Fall] from Tallow." when quest 676 is not completed and quest 676 is not active
  label: book0012
  goto "Hillsbrad Foothills" 61.9 19.6 radius=20 optional
  accept 676

step "Stone Tokens and nearby quests" when (quest 556 is active) or (quest 544 is active) or (game is forever and quest 93680 is active)
  label: grouped_book0013
  goto "Hillsbrad Foothills" 24.9 21.4 radius=20 optional when quest 556 is active
  complete 556 when quest 556 is active
  > KILL Dalaran Shield Guard / Dalaran Theurgist / Warden Belamoore until you have 10 Worn Stone Token
  goto "Hillsbrad Foothills" 26.3 23.6 radius=20 optional when quest 544 is active
  complete 544 objective=1 when quest 544 is active
  complete 544 objective=2 when quest 544 is active
  complete 544 objective=3 when quest 544 is active
  complete 544 objective=4 when quest 544 is active
  note: KILL Dermot until you have 1 Bloodstone Wedge; KILL Ricter until you have 1 Bloodstone Marble; KILL Alina until you have 1 Bloodstone Shard; KILL Kegan Darkmar until you have 1 Bloodstone Oval.
  goto "Hillsbrad Foothills" 26.5 22.2 radius=20 optional when quest 544 is active
  goto "Hillsbrad Foothills" 26.7 24 radius=20 optional when quest 544 is active
  goto "Hillsbrad Foothills" 24.4 21.2 radius=20 optional when quest 544 is active
  goto "Alterac Mountains" 16.5 89.7 radius=10 optional when game is forever and quest 93680 is active and quest 93680 is not complete
  complete 93680 when game is forever and quest 93680 is active
  > CLICK Warden's Footlocker in Warden Belamoore's building (on the way to the second floor) for the Grimy Key

step "KILL Ferocious Yeti / Cave Yeti around (Hillsbrad Foothills 43.8, 29.0) until you have 1 Helcular's Rod for [Helcular's Revenge]." when quest 552 is active
  label: book0018
  goto "Hillsbrad Foothills" 43.8 29 radius=20 optional
  complete 552
  > KILL Ferocious Yeti / Cave Yeti until you have 1 Helcular's Rod

step "KILL mountain lions for a Fresh Carcass, then use it at the Flame of Uzel in the small Alterac yeti cave to summon Frostmaw; loot his mane" when quest 1136 is active
  label: book0019
  goto "Alterac Mountains" 37 66 radius=20 optional
  complete 1136

step "KILL Syndicate Footpad / Syndicate Thief around (Hillsbrad Foothills 50.7, 19.9) until you have 1 Syndicate Missive for [Infiltration]." when quest 533 is active
  label: book0020
  goto "Hillsbrad Foothills" 50.7 19.9 radius=20 optional
  complete 533
  > KILL Syndicate Footpad / Syndicate Thief until you have 1 Syndicate Missive

step "KILL Torn Fin murlocs west of Southshore for 5 Torn Fin Eyes" when quest 515 is active and quest 515 is not complete
  label: agonyeyes
  goto "Hillsbrad Foothills" 30 70 radius=20 optional
  collect 3509 count=5 for=515

step "KILL Daggerspine naga southeast of Southshore for 5 Daggerspine Scales" when quest 515 is active and quest 515 is not complete
  label: agonyscales
  goto "Hillsbrad Foothills" 65 83 radius=20 optional
  collect 3510 count=5 for=515

step "TURN IN [Elixir of Agony] to Apothecary Lydon" when quest 515 is active and quest 515 is complete
  label: agonyturn
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  optional
  turnin 515

step "TURN IN [Stone Tokens] to Keeper Bel'varil." when (quest 556 is active) and quest 556 is complete
  label: book0021
  goto "Hillsbrad Foothills" 61.5 20.9 radius=20 optional
  turnin 556

step "ACCEPT [Bracers of Binding] from Keeper Bel'varil." when quest 557 is not completed and quest 557 is not active and quest 556 is completed
  label: book0022
  goto "Hillsbrad Foothills" 61.5 20.9 radius=20 optional
  accept 557

step "TURN IN [Prison Break In] to Magus Wordeen Voidglare." when (quest 544 is active) and quest 544 is complete
  label: book0023
  goto "Hillsbrad Foothills" 61.6 20.8 radius=20 optional
  turnin 544

step "TURN IN [Key to the City] to Magus Wordeen Voidglare." when (game is forever and quest 93680 is active) and quest 93680 is complete
  label: spf15_93680_turnin
  goto "Hillsbrad Foothills" 61.6 20.8 radius=20 optional
  turnin 93680

step "ACCEPT [Dalaran Patrols] from Magus Wordeen Voidglare." when quest 545 is not completed and quest 545 is not active and quest 544 is completed and (game is classic or quest 93680 is completed)
  label: book0024
  goto "Hillsbrad Foothills" 61.6 20.8 radius=20 optional
  accept 545

step "TURN IN [Helcular's Revenge] to Novice Thaivand." when (quest 552 is active) and quest 552 is complete
  label: book0025
  goto "Hillsbrad Foothills" 63.9 19.7 radius=20 optional
  turnin 552

step "ACCEPT [Helcular's Revenge] from Novice Thaivand" when quest 552 is completed and quest 553 is not completed and quest 553 is not active
  label: helcular2
  goto "Hillsbrad Foothills" 63.9 19.7 radius=20 optional
  optional
  accept 553

step "TURN IN [Infiltration] to Krusk." when (quest 533 is active) and quest 533 is complete
  label: book0026
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  turnin 533

step "ACCEPT [Gol'dir] from Krusk." when quest 503 is not completed and quest 503 is not active
  label: book0027
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  accept 503

step "Bracers of Binding and nearby quests" when (quest 557 is active) or (quest 545 is active)
  label: grouped_book0028
  goto "Hillsbrad Foothills" 21 16.8 radius=20 optional when quest 557 is active
  complete 557 when quest 557 is active
  > KILL Elemental Slave until you have 4 Bracers of Earth Binding
  goto "Hillsbrad Foothills" 22 16.4 radius=20 optional when quest 545 is active
  complete 545 objective=1 when quest 545 is active
  complete 545 objective=2 when quest 545 is active
  note: KILL 6 Dalaran Summoner; KILL 12 Elemental Slave.
  goto "Hillsbrad Foothills" 21 16.8 radius=20 optional when quest 545 is active

step "KILL Jailor Borhuin in Strahnbrad for the Rusted Iron Key, then find Gol'dir" when quest 503 is active
  label: book0031
  goto "Alterac Mountains" 63.1 43.5 radius=20 optional when quest 503 is active and quest 503 is not complete
  complete 503 objective="Rusted Iron Key" when quest 503 is active
  goto "Alterac Mountains" 60.2 43.9 radius=10 optional when quest 503 is active and quest 503 is not complete
  complete 503 when quest 503 is active

step "TURN IN [Gol'dir] to Gol'dir." when (quest 503 is active) and quest 503 is complete
  label: book0032
  goto "Alterac Mountains" 60 43.7 radius=20 optional
  turnin 503

step "ACCEPT [Blackmoore's Legacy] from Gol'dir." when quest 506 is not completed and quest 506 is not active
  label: book0033
  goto "Alterac Mountains" 60 43.7 radius=20 optional
  accept 506

step "Hunt Argus Shadow Mages for the Singed Note." when game is forever and quest 95534 is not active and quest 95534 is not completed and item 213421 < 1
  label: note_hunt
  goto "Alterac Mountains" 61 44 radius=20 optional
  collect 213421 count=1
  note: Loot every Argus Shadow Mage and Syndicate Wizard in town until the rare note drops.

step "ACCEPT [Strahnbrad Mystery] from the Singed Note." when level >= 25 and game is forever and quest 95534 is not active and quest 95534 is not completed and item 213421 >= 1
  label: found_note
  use 213421
  accept 95534

step "Trigger both bellows at the Strahnbrad forge." when game is forever and quest 95534 is active and quest 95534 is not complete
  label: bellows
  optional
  goto "Alterac Mountains" 61 46.9 radius=20 optional
  complete 95534
  > Defeat the Ancient Fire Elemental.
  note: Hit both forge bellows with fire damage in quick succession. Use other damage against the elemental. If you lack fire damage, return with help.

step "TURN IN [Bracers of Binding] to Keeper Bel'varil." when (quest 557 is active) and quest 557 is complete
  label: book0034
  goto "Hillsbrad Foothills" 61.5 20.9 radius=20 optional
  turnin 557

step "TURN IN [Dalaran Patrols] to Magus Wordeen Voidglare." when (quest 545 is active) and quest 545 is complete
  label: book0035
  goto "Hillsbrad Foothills" 61.6 20.8 radius=20 optional
  turnin 545
  note: SKIP [Blood in the Streets] on this solo loop. It leads to the Dalaran dungeon. when game is forever

step "TURN IN [Blackmoore's Legacy] to Krusk." when quest 506 is active
  label: book0036
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  turnin 506

step "CHARGE the rod at the Flames of Azel and Veraz in the Hillsbrad yeti cave, then Flame of Uzel in the Alterac cave" when quest 553 is active
  label: helcularflames
  goto "Hillsbrad Foothills" 43.8 29 radius=20
  optional

step "USE the charged rod at Helcular's Grave in Southshore only if you can avoid the guards" when quest 553 is active and quest 553 is complete
  label: helcularturn
  goto "Hillsbrad Foothills" 52 53 radius=20 optional
  optional
  turnin 553

step "ENTER Arathi Highlands through Thoradin's Wall; head toward Hammerfall, completing the ogre objective en route only if active"
  label: book0037
  goto "Arathi Highlands" 73 33 radius=20

step "KILL 8 Boulderfist Ogres and 10 Boulderfist Enforcers near Boulderfist Hall" when quest 676 is active
  label: hammer15kill
  goto "Arathi Highlands" 34 43 radius=20 optional
  complete 676 objective=1
  complete 676 objective=2

step "TURN IN [The Hammer May Fall] to Drum Fel." when (quest 676 is active) and quest 676 is complete
  label: book0038
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  turnin 676

step "TURN IN [Strahnbrad Mystery] to Shara Blazen." when game is forever and quest 95534 is active and quest 95534 is complete
  label: give95534
  goto "Hillsbrad Foothills" 63.6 21.2 radius=20 optional
  turnin 95534

step "ACCEPT [Call to Arms] from Drum Fel." when quest 677 is not completed and quest 677 is not active
  label: book0039
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  accept 677

step "TURN IN [Trollbane] to Zengu. [IF CARRIED]" when quest 638 is active
  label: book0040
  goto "Arathi Highlands" 73.8 34 radius=20 optional
  turnin 638

step "ACCEPT [Silky Sutures] from Doctor Gregory Victor." when game is forever and level >= 30 and quest 97539 is not completed and quest 97539 is not active
  label: forever97539accept
  goto "Arathi Highlands" 73.4 36.9 radius=20 optional
  accept 97539

step "Complete Call to Arms" when (quest 677 is active)
  label: grouped_book0041
  goto "Arathi Highlands" 68.4 63.6 radius=20 optional when quest 677 is active
  complete 677 objective=1 when quest 677 is active
  complete 677 objective=2 when quest 677 is active
  complete 677 objective=3 when quest 677 is active
  note: KILL 10 Witherbark Axe Thrower; KILL 10 Witherbark Headhunter; KILL 8 Witherbark Witch Doctor.
  goto "Arathi Highlands" 69.1 69.5 radius=20 optional when quest 677 is active
  goto "Arathi Highlands" 68.5 67.9 radius=20 optional when quest 677 is active

step "Complete To Steal From Thieves" when (quest 1164 is active)
  label: grouped_book0044
  goto "Arathi Highlands" 56.4 36.1 radius=20 optional when quest 1164 is active
  complete 1164 objective=1 when quest 1164 is active
  complete 1164 objective=2 when quest 1164 is active
  complete 1164 objective=3 when quest 1164 is active
  note: KILL Kenata Dabyrie until you have 1 Kenata's Head; KILL Marcel Dabyrie until you have 1 Marcel's Head; KILL Fardel Dabyrie until you have 1 Fardel's Head.
  goto "Arathi Highlands" 54.2 38.1 radius=20 optional when quest 1164 is active
  goto "Arathi Highlands" 56.5 38.7 radius=20 optional when quest 1164 is active

step "KEEP all three Dabyrie heads for Genavie Callow in Undercity on the next visit" when quest 1164 is active
  label: thievesnote

step "ACCEPT [The Princess Trapped] from Shards of Myzrael." when quest 642 is not completed and quest 642 is not active
  label: book0048
  goto "Arathi Highlands" 62.5 33.7 radius=20 optional
  accept 642

step "KILL Drywhisker Kobold / Drywhisker Digger / Drywhisker Surveyor around (79.2, 37.7) until you have 12 Mote of Myzrael for [The Princess Trapped]." when quest 642 is active
  label: book0049
  goto "Arathi Highlands" 79.2 37.7 radius=20 optional
  complete 642
  > KILL Drywhisker Kobold / Drywhisker Digger / Drywhisker Surveyor until you have 12 Mote of Myzrael

step "TURN IN [The Princess Trapped] at Iridescent Shards." when (quest 642 is active) and quest 642 is complete
  label: book0050
  goto "Arathi Highlands" 84.3 31 radius=20 optional
  turnin 642

step "ACCEPT [Stones of Binding] from Iridescent Shards." when quest 651 is not completed and quest 651 is not active
  label: book0051
  goto "Arathi Highlands" 84.3 31 radius=20 optional
  accept 651

step "LOOT 1 Cresting Key from Stone of East Binding around (66.7, 29.7) for [Stones of Binding]." when quest 651 is active
  label: book0052
  goto "Arathi Highlands" 66.7 29.7 radius=20 optional
  complete 651 objective=2

step "LOOT 1 Thundering Key from Stone of Outer Binding around (52.0, 50.7) for [Stones of Binding]." when quest 651 is active
  label: book0053
  goto "Arathi Highlands" 52 50.7 radius=20 optional
  complete 651 objective=3

step "LOOT 1 Burning Key from Stone of West Binding around (25.5, 30.1) for [Stones of Binding]." when quest 651 is active
  label: book0054
  goto "Arathi Highlands" 25.5 30.1 radius=20 optional
  complete 651 objective=1

step "TURN IN [Stones of Binding] at Stone of Inner Binding." when (quest 651 is active) and quest 651 is complete
  label: book0055
  goto "Arathi Highlands" 36.2 57.4 radius=20 optional
  turnin 651

step "SKIP [Breaking the Keystone] on the solo route. Fozruk is elite." when quest 651 is completed and quest 652 is not completed and quest 652 is not active
  label: breaking
  goto "Arathi Highlands" 36.2 57.4 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "OPTIONAL ELITE: find Fozruk patrolling Arathi; defeat him and loot the Rod of Order only if safely soloable" when quest 652 is active
  label: fozruk
  goto "Arathi Highlands" 50 55 radius=20
  optional
  collect 4469 count=1 for=652

step "TURN IN [Breaking the Keystone] to Stone of Inner Binding" when (quest 652 is active and quest 652 is complete) and quest 652 is complete
  label: breakingturn
  goto "Arathi Highlands" 36.2 57.4 radius=20 optional
  optional
  turnin 652

step "ACCEPT [Myzrael's Allies] from Stone of Inner Binding" when quest 652 is completed and quest 688 is not completed and quest 688 is not active
  label: myzraelallies
  goto "Arathi Highlands" 36.2 57.4 radius=20 optional
  optional
  accept 688

step "ACCEPT [Land Ho!] from Lolo the Lookout." when quest 663 is not completed and quest 663 is not active
  label: book0056
  goto "Arathi Highlands" 31.8 82.7 radius=20 optional
  accept 663

step "TURN IN [Land Ho!] to Shakes O'Breen." when quest 663 is active
  label: book0057
  goto "Arathi Highlands" 32.3 81.4 radius=20 optional
  turnin 663

step "ACCEPT [Drowned Sorrows] from Captain Steelgut." when quest 664 is not completed and quest 664 is not active
  label: book0058
  goto "Arathi Highlands" 34 80.8 radius=20 optional
  accept 664

step "SKIP [Sunken Treasure] on the solo route. Cave defense escort." when quest 665 is not completed and quest 665 is not active
  label: book0059
  optional
  goto "Arathi Highlands" 33.9 80.5 radius=20 optional
  note: Accept manually only if you choose this detour.

step "ESCORT Professor Phizzlethorpe into the cave and defend him until credit" when quest 665 is active
  label: sunkenescort
  optional
  goto "Arathi Highlands" 33.9 80.5 radius=20 optional
  complete 665

step "TURN IN [Sunken Treasure] to Doctor Draxlegauge. Escort Professor Phizzlethorpe to the cave and back." when (quest 665 is active and quest 665 is complete) and quest 665 is complete
  label: book0060
  goto "Arathi Highlands" 33.9 80.4 radius=20 optional
  turnin 665

step "ACCEPT [Sunken Treasure] from Doctor Draxlegauge." when (quest 666 is not completed and quest 666 is not active) and quest 665 is completed
  label: book0061
  goto "Arathi Highlands" 33.9 80.4 radius=20 optional
  accept 666

step "ACCEPT [Deep Sea Salvage] from First Mate Nilzlix." when quest 662 is not completed and quest 662 is not active
  label: book0069
  goto "Arathi Highlands" 32.8 81.5 radius=20 optional
  accept 662

step "LOOT 10 Elven Gem from Calcified Elven Gem around (22.3, 88.4) for [Sunken Treasure]."
  label: book0062
  goto "Arathi Highlands" 22.3 88.4 radius=20 optional

step "Drowned Sorrows and nearby quests" when (quest 664 is active) or (quest 662 is active)
  label: grouped_book0063
  goto "Arathi Highlands" 22.1 87.1 radius=20 optional when quest 664 is active
  complete 664 objective=1 when quest 664 is active
  complete 664 objective=2 when quest 664 is active
  note: KILL 10 Daggerspine Raider; KILL 3 Daggerspine Sorceress.
  goto "Arathi Highlands" 21.7 86.4 radius=20 optional when quest 664 is active
  goto "Arathi Highlands" 23 84.5 radius=20 optional when quest 662 is active
  complete 662 objective=1 when quest 662 is active
  complete 662 objective=2 when quest 662 is active
  complete 662 objective=3 when quest 662 is active
  complete 662 objective=4 when quest 662 is active
  note: LOOT 1 Maiden's Folly Charts from Maiden's Folly Charts; LOOT 1 Maiden's Folly Log from Maiden's Folly Log; LOOT 1 Spirit of Silverpine Charts from Spirit of Silverpine Charts; LOOT 1 Spirit of Silverpine Log from Spirit of Silverpine Log.
  goto "Arathi Highlands" 23.4 85.1 radius=20 optional when quest 662 is active
  goto "Arathi Highlands" 20.5 85.6 radius=20 optional when quest 662 is active
  goto "Arathi Highlands" 20.7 85.1 radius=20 optional when quest 662 is active

step "TURN IN [Sunken Treasure] to Doctor Draxlegauge." when quest 666 is active
  label: book0065
  goto "Arathi Highlands" 33.9 80.4 radius=20 optional
  turnin 666

step "ACCEPT [Sunken Treasure] from Doctor Draxlegauge." when (quest 668 is not completed and quest 668 is not active) and quest 666 is completed
  label: book0066
  goto "Arathi Highlands" 33.9 80.4 radius=20 optional
  accept 668

step "TURN IN [Sunken Treasure] to Shakes O'Breen." when quest 668 is active
  label: book0067
  goto "Arathi Highlands" 32.3 81.4 radius=20 optional
  turnin 668

step "ACCEPT [Sunken Treasure] from Shakes O'Breen. Carry to Fleet Master Seahorn in Booty Bay (Chapter 17)." when (quest 669 is not completed and quest 669 is not active) and quest 668 is completed
  label: book0068
  goto "Arathi Highlands" 32.3 81.4 radius=20 optional
  accept 669

step "TURN IN [Deep Sea Salvage] to First Mate Nilzlix." when (quest 662 is active) and quest 662 is complete
  label: book0074
  goto "Arathi Highlands" 32.8 81.5 radius=20 optional
  turnin 662

step "TURN IN [Drowned Sorrows] to Captain Steelgut." when (quest 664 is active) and quest 664 is complete
  label: book0075
  goto "Arathi Highlands" 34 80.8 radius=20 optional
  turnin 664

step "KILL Arathi spiders until 12 Surgical Spidersilk drop; do this while traveling between Hammerfall and the surrounding quest sites" when game is forever and quest 97539 is active
  label: forever97539complete
  goto "Arathi Highlands" 51 40 radius=20 optional
  complete 97539

step "GO TO Back to Hammerfall (73.0, 33.0)."
  label: book0076
  goto "Arathi Highlands" 73 33 radius=20

step "TURN IN [Myzrael's Allies] to Zaruk" when quest 688 is active
  label: myzraelalliesturn
  goto "Arathi Highlands" 74.5 35.6 radius=20 optional
  optional
  turnin 688

step "ACCEPT [Theldurin the Lost] from Zaruk. [Theldurin the Lost  -  carry to the Badlands (Chapter 16)]" when quest 688 is completed and quest 687 is not completed and quest 687 is not active
  label: book0047
  goto "Arathi Highlands" 74.5 35.6 radius=20 optional
  accept 687

step "TURN IN [Silky Sutures] to Doctor Gregory Victor." when (game is forever and quest 97539 is active) and quest 97539 is complete
  label: forever97539turnin
  goto "Arathi Highlands" 73.4 36.9 radius=20 optional
  turnin 97539

step "ACCEPT [Ward Restocking] from Doctor Gregory Victor." when game is forever and level >= 30 and quest 92519 is not active and quest 92519 is not completed and quest 97539 is completed
  label: get92519
  goto "Arathi Highlands" 73.4 36.9 radius=20 optional
  accept 92519

step "TURN IN [Call to Arms] to Drum Fel." when (quest 677 is active) and quest 677 is complete
  label: book0077
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  turnin 677

step "ACCEPT [Call to Arms] from Drum Fel." when quest 678 is not completed and quest 678 is not active and quest 677 is completed
  label: book0078
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  accept 678

step "Loot the Packaged Tonics at the house by the mailbox in Go’shek Farm." when game is forever and quest 92519 is active and quest 92519 is not complete
  label: do92519
  goto "Arathi Highlands" 60.3 58.9 radius=20 optional
  complete 92519
  note: Look for a toolbox on the bench or just inside the house.

step "Complete Call to Arms" when (quest 678 is active)
  label: grouped_book0079
  goto "Arathi Highlands" 52.8 75.9 radius=20 optional when quest 678 is active
  complete 678 objective=1 when quest 678 is active
  complete 678 objective=2 when quest 678 is active
  note: KILL 10 Boulderfist Brute; KILL 4 Boulderfist Magus.
  goto "Arathi Highlands" 53 76.7 radius=20 optional when quest 678 is active

step "TURN IN [Call to Arms] to Drum Fel." when (quest 678 is active) and quest 678 is complete
  label: book0081
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  turnin 678

step "ACCEPT [Finding Tan'jani] from Tor'gan." when game is forever and level >= 36 and quest 95143 is not active and quest 95143 is not completed
  label: get95143
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 95143
  note: Carry to Rog’mar if offered.

step "TURN IN [Ward Restocking] to Doctor Gregory Victor." when game is forever and quest 92519 is active and quest 92519 is complete
  label: give92519
  goto "Arathi Highlands" 73.4 36.9 radius=20 optional
  turnin 92519

step "On the overland journey to Stonard, follow the Duskwood road east to Beggar's Haunt and ACCEPT [Nothing But The Truth] from Deathstalker Zraedus." when taxi "Stonard" is not known and zone is not "Swamp of Sorrows" and quest 1372 is not active and quest 1372 is not completed
  label: cp71_truth_accept
  goto "Duskwood" 87.8 35.6 radius=20 optional
  optional
  accept 1372
  note: Avoid the Alliance guards in Darkshire; use the road toward Deadwind Pass and the Horde camp at Beggar's Haunt.

step "TURN IN [Nothing But The Truth] to Apothecary Faustin at the same camp." when quest 1372 is active and quest 1372 is complete
  label: cp71_truth_turn
  goto "Duskwood" 87.8 35.6 radius=20 optional
  turnin 1372

step "SKIP the next [Nothing But The Truth] collection for now: cross-zone ingredients are not yet routed." when quest 1372 is completed and quest 1383 is not active and quest 1383 is not completed and taxi "Stonard" is not known
  label: cp71_truth_defer
  optional
  note: Continue east through Deadwind Pass to the Swamp of Sorrows.

step "If walking, take the southern road through Wetlands and Loch Modan. Learn the Kargath flight path in Badlands. Reach the swamp through Deadwind Pass." when taxi "Stonard" is not known
  label: road15
  enter "Swamp of Sorrows"

step "FLY to Stonard if known; otherwise travel south through Wetlands, Loch Modan and Badlands, learn Kargath flight point, then continue through Searing Gorge/Burning Steppes or via Duskwood and Deadwind Pass to Swamp of Sorrows" when taxi "Stonard" is known
  label: book0082
  goto "Arathi Highlands" 73.1 32.6 radius=20 optional
  fly "Stonard"

step "TAKE FP Breyk, Stonard (46.1, 54.7)."
  label: book0083
  goto "Swamp of Sorrows" 46.1 54.7 radius=20 optional
  taxi "Stonard"

step "SET HEARTH Make Stonard your home with Innkeeper Karakul (45.2, 56.7)."
  label: book0084
  goto "Swamp of Sorrows" 45.2 56.7 radius=20
  hearth set="Stonard"

step "ACCEPT [Lack of Surplus] from Dar." when quest 698 is not completed and quest 698 is not active
  label: book0085
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  accept 698

step "ACCEPT [Fresh Meat] from Dar." when quest 1430 is not completed and quest 1430 is not active
  label: book0086
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  accept 1430

step "ACCEPT [Lost in Transit] from Dar." when game is forever and level >= 30 and quest 93663 is not active and quest 93663 is not completed
  label: get93663
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  accept 93663

step "ACCEPT [Neeka Bloodscar] from Helgrum the Swift. [OPTIONAL  -  delivery to Kargath in Chapter 16]" when quest 1418 is not completed and quest 1418 is not active
  label: book0087
  goto "Swamp of Sorrows" 47.7 55.2 radius=20 optional
  accept 1418

step "Loot the Courier’s Shipment from the Mangled Corpse." when game is forever and quest 93663 is active and quest 93663 is not complete
  label: do93663
  goto "Swamp of Sorrows" 30 54.3 radius=20 optional
  complete 93663

step "ACCEPT [Blood of My Blood] from Karana at the Harborage." when game is forever and level >= 30 and quest 93429 is not active and quest 93429 is not completed
  label: get93429
  goto "Swamp of Sorrows" 24.72 32.64 radius=20 optional
  accept 93429
  note: Look near Magtoor if Karana has moved.

step "TURN IN [Lost in Transit] to Magtoor." when game is forever and quest 93663 is active and quest 93663 is complete
  label: give93663
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  turnin 93663

step "ACCEPT [Draenethyst Crystals] from Magtoor." when quest 1389 is not completed and quest 1389 is not active
  label: book0088
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  accept 1389

step "ACCEPT [Taking the Bait Back] from Pelluk." when game is forever and level >= 30 and quest 93430 is not completed and quest 93430 is not active
  label: forever93430accept
  goto "Swamp of Sorrows" 26.5 30.4 radius=20 optional
  accept 93430

step "SKIP [Galen's Escape] on the solo route. Cage escort through the swamp." when quest 1393 is not completed and quest 1393 is not active
  label: book0089
  optional
  goto "Swamp of Sorrows" 65.5 18.2 radius=20 optional
  note: Accept manually only if you choose this detour.

step "ESCORT Galen from his cage and follow him to safety; then open his strongbox" when quest 1393 is active
  label: galenescort
  optional
  goto "Swamp of Sorrows" 65.5 18.2 radius=20 optional
  complete 1393

step "KILL Monstrous Crawler around (Swamp of Sorrows 91.4, 19.7) until you have 10 Monstrous Crawler Leg for [Fresh Meat]." when quest 1430 is active
  label: book0090
  goto "Swamp of Sorrows" 91.4 19.7 radius=20 optional
  complete 1430
  > KILL Monstrous Crawler until you have 10 Monstrous Crawler Leg

step "Draenethyst Crystals, Ongeku and Lost One objectives" when (quest 1389 is active) or (quest 1373 is active) or (game is forever and quest 93429 is active) or (game is forever and quest 93430 is active)
  label: grouped_book0091
  goto "Swamp of Sorrows" 63.3 22.4 radius=20 optional when quest 1389 is active
  complete 1389 when quest 1389 is active
  > LOOT 6 Draenethyst Crystal from Draenethyst Crystals
  goto "Swamp of Sorrows" 63 23 radius=20 optional when quest 1373 is active
  complete 1373 when quest 1373 is active
  > KILL Ongeku at the Fallow Sanctuary and loot the Draenethyst Shard for Uthek in Desolace
  goto "Swamp of Sorrows" 64.76 22.70 radius=20 optional when game is forever and quest 93429 is active and quest 93429 is not complete
  complete 93429 when game is forever and quest 93429 is active
  > Kill 10 Lost Ones in Fallow Sanctuary.
  goto "Swamp of Sorrows" 59.95 28.19 radius=20 optional when game is forever and quest 93430 is active and quest 93430 is not complete
  collect 258530 count=1 for=93430 when game is forever and quest 93430 is active
  > Collect the Lucky Lure from Lost One Fishermen along the westbound stream.
  note: Work west through 56.58, 30.73 and 50.59, 32.33 to 44.03, 31.34. Watch for Noboru.

step "CARRY the Draenethyst Shard for the next Desolace visit; finish the Gelkis follow-up there" when quest 1373 is active
  label: ongebag

step "In Chapter 17a, RETURN the Draenethyst Shard to Uthek in Desolace, then follow the Gelkis storyline; Classic Khan Jehn 1374, Forever Nerlokh chain ending in Khan Jehn 93128." when quest 1373 is active
  label: gelkisreturn

step "KILL Sawtooth Crocolisk around (Swamp of Sorrows 48.0, 41.2) until you have 8 Unprepared Sawtooth Flank for [Lack of Surplus]." when quest 698 is active
  label: book0097
  goto "Swamp of Sorrows" 48 41.2 radius=20 optional
  complete 698
  > KILL Sawtooth Crocolisk until you have 8 Unprepared Sawtooth Flank

step "TURN IN [Galen's Escape] at Galen's Strongbox." when (quest 1393 is active and quest 1393 is complete) and quest 1393 is complete
  label: book0092
  goto "Swamp of Sorrows" 47.8 39.8 radius=20 optional
  turnin 1393

step "SEARCH for Noboru the Cudgel on his patrol near the Fallow Sanctuary and Harborage. Kill him and loot his cudgel when encountered; recheck if absent" when quest 1392 is not completed
  label: book0094
  goto "Swamp of Sorrows" 56 34 radius=20
  optional

step "USE Noboru's Cudgel to begin the dropped-item quest if looted" when quest 1392 is not completed and quest 1392 is not active
  label: book0095
  optional
  use 6196
  accept 1392

step "TURN IN [Taking the Bait Back] to Pelluk." when game is forever and quest 93430 is active and quest 93430 is complete
  label: forever93430turnin
  goto "Swamp of Sorrows" 26.5 30.4 radius=20 optional
  turnin 93430

step "TURN IN [Blood of My Blood] to Karana." when game is forever and quest 93429 is active and quest 93429 is complete
  label: give93429
  goto "Swamp of Sorrows" 24.72 32.64 radius=20 optional
  turnin 93429

step "TURN IN [Draenethyst Crystals] to Magtoor." when (quest 1389 is active) and quest 1389 is complete
  label: book0093
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  turnin 1389

step "ACCEPT [The Visiting Mage] from Magtoor. Carry it to Desolace in Chapter 17a." when game is forever and level >= 30 and quest 93464 is not active and quest 93464 is not completed and quest 1389 is completed
  label: get93464
  goto "Swamp of Sorrows" 26.00 31.40 radius=20 optional
  accept 93464
  note: Carry to Azore Aldamort in Desolace during Chapter 17a.

step "TURN IN [Noboru the Cudgel] to Magtoor. [IF ACCEPTED]" when quest 1392 is active and quest 1392 is complete
  label: book0096
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  turnin 1392

step "TURN IN [Lack of Surplus] to Tok'Kar." when (quest 698 is active) and quest 698 is complete
  label: book0098
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  turnin 698

step "ACCEPT [Lack of Surplus] from Tok'Kar." when quest 699 is not completed and quest 699 is not active and quest 698 is completed
  label: book0099
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  accept 699

step "KILL Sawtooth Snapper around (Swamp of Sorrows 86.1, 59.9) until you have 6 Sawtooth Snapper Claw for [Lack of Surplus]." when quest 699 is active
  label: book0100
  goto "Swamp of Sorrows" 86.1 59.9 radius=20 optional
  complete 699
  > KILL Sawtooth Snapper until you have 6 Sawtooth Snapper Claw

step "TURN IN [Lack of Surplus] to Tok'Kar." when (quest 699 is active) and quest 699 is complete
  label: book0101
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  turnin 699

step "ACCEPT [Threat From the Sea] from Tok'Kar." when quest 1422 is not completed and quest 1422 is not active and quest 699 is completed
  label: spf15_1422_accept
  goto "Swamp of Sorrows" 81.32 80.97 radius=20 optional
  accept 1422

step "TURN IN [Threat From the Sea] to Katar." when quest 1422 is active
  label: spf15_1422_turnin
  goto "Swamp of Sorrows" 83.75 80.42 radius=20 optional
  turnin 1422

step "ACCEPT [Threat From the Sea] from Katar." when quest 1426 is not completed and quest 1426 is not active and quest 1422 is completed
  label: spf15_1426_accept
  goto "Swamp of Sorrows" 83.75 80.42 radius=20 optional
  accept 1426

step "Threat From the Sea: coastal murlocs" when quest 1426 is active and quest 1426 is not complete
  label: spf15_1426_obj1
  goto "Swamp of Sorrows" 85.20 82.20 radius=20 optional
  complete 1426 objective=1
  > KILL 10 Marsh Murloc for [Threat From the Sea].
  goto "Swamp of Sorrows" 86.40 83.00 radius=20 optional
  complete 1426 objective=2
  > KILL 10 Marsh Inkspewer for [Threat From the Sea].
  goto "Swamp of Sorrows" 86.00 80.20 radius=20 optional
  complete 1426 objective=3
  > KILL 10 Marsh Flesheater for [Threat From the Sea].

step "TURN IN [Threat From the Sea] to Katar." when (quest 1426 is active) and quest 1426 is complete
  label: spf15_1426_turnin
  goto "Swamp of Sorrows" 83.76 80.43 radius=20 optional
  turnin 1426

step "ACCEPT [Threat From the Sea] from Katar." when quest 1427 is not completed and quest 1427 is not active and quest 1426 is completed
  label: spf15_1427_accept
  goto "Swamp of Sorrows" 83.76 80.43 radius=20 optional
  accept 1427

step "TURN IN [Threat From the Sea] to Tok'Kar." when quest 1427 is active
  label: spf15_1427_turnin
  goto "Swamp of Sorrows" 81.31 80.97 radius=20 optional
  turnin 1427

step "ACCEPT [Continued Threat] from Katar." when quest 1428 is not completed and quest 1428 is not active and quest 1427 is completed
  label: spf15_1428_accept
  goto "Swamp of Sorrows" 83.76 80.41 radius=20 optional
  accept 1428

step "Continued Threat: cave murlocs" when quest 1428 is active and quest 1428 is not complete
  label: spf15_1428_obj1
  goto "Swamp of Sorrows" 66.37 76.54 radius=20 optional
  complete 1428 objective=1
  > KILL 10 Marsh Inkspewer for [Continued Threat].
  goto "Swamp of Sorrows" 66.37 76.54 radius=20 optional
  complete 1428 objective=2
  > KILL 10 Marsh Flesheater for [Continued Threat].
  goto "Swamp of Sorrows" 66.37 76.54 radius=20 optional
  complete 1428 objective=3
  > KILL 10 Marsh Oracle for [Continued Threat].
  note: Inside the cave. Avoid Swamp Talker.

step "TURN IN [Continued Threat] to Katar." when (quest 1428 is active) and quest 1428 is complete
  label: spf15_1428_turnin
  goto "Swamp of Sorrows" 83.75 80.42 radius=20 optional
  turnin 1428

step "TURN IN [Fresh Meat] to Dar." when (quest 1430 is active) and quest 1430 is complete
  label: book0102
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  turnin 1430
]])
