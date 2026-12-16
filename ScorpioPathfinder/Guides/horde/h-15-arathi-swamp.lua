ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 79976 "This Must Be The Place"
  item 211527 "Cozy Sleeping Bag"
  quest 79974 "Wet Job"
  quest 79975 "Eagle's Fist"
  zone 1432 "Loch Modan"
  quest 1361 "Regthar Deathgate"
  quest 1444 "Return to Fel'Zerul"
  quest 1429 "The Atal'ai Exile"
  quest 1424 "Pool of Tears"
  item 6196 "Noboru’s Cudgel"
  quest 535 "Valik"
  quest 97884 "Armory of Sunnyglade"
  item 212347 "Illari’s Key"
  quest 635 "Crystal in the Mountains"
  quest 79242 "No Honor Among Thieves"
  quest 671 "Foul Magics"
  quest 847 "Guile of the Raptor"
  quest 702 "Guile of the Raptor"
  quest 701 "Guile of the Raptor"
  quest 675 "Raising Spirits"
  quest 674 "Raising Spirits"
  quest 672 "Raising Spirits"
  quest 655 "Hammerfall"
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
version: 24
next: h-16-badlands

step "FLY Ratchet  to  Orgrimmar (The Barrens 63.1, 37.2)."
  label: book0001
  goto "The Barrens" 63.1 37.2 radius=20 optional
  fly "Orgrimmar"

step "TURN IN [Alliance Relations] to Keldran." when quest 1436 is active
  label: book0002
  goto "Orgrimmar" 22.6 52.6 radius=20 optional
  turnin 1436

step "TURN IN [The Swarm Grows] to Belgrom Rockmaul." when quest 1145 is active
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

step "OBTAIN a Lesser Troll's Blood Elixir in Forever (Classic: Strong Troll's Blood Potion) from an alchemist or auction house before leaving Undercity" when quest 513 is completed and quest 515 is not completed and item 3388 < 1
  label: agonyelixir
  optional
  goto "Undercity" 64 48 radius=20 optional
  collect 3388 count=1
  note: Purchase item 3388; its name is different in Forever and Classic. Do not drink it. If the auction house has none, the guide will skip this commodity-dependent errand. Do not accept it without the potion.

step "ACCEPT [Elixir of Agony] from Master Apothecary Faranell" when quest 513 is completed and quest 515 is not completed and quest 515 is not active and item 3388 >= 1
  label: agony15
  goto "Undercity" 48.8 69.3 radius=20 optional
  accept 515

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

step "ACCEPT [Armory of Sunnyglade] from Mirelle Tremayne in the War Quarter" when game is forever and level >= 36 and quest 97884 is not active and quest 97884 is not completed
  label: cp30_armory_accept
  goto "Undercity" 61.6 28.9 radius=20 optional
  accept 97884
  note: Recover the family blacksmithing book during Chapter 16a in Sunnyglade.

step "FLY Undercity  to  Tarren Mill (Undercity 63.3, 48.6)."
  label: book0007
  goto "Undercity" 63.3 48.6 radius=20 optional
  fly "Tarren Mill"

step "SET HEARTH at Tarren Mill for the Stonewrought Dam return." when game is forever and quest 79974 is active
  label: cp112_bag_hearthset
  goto "Hillsbrad Foothills" 62.8 19.0 radius=20
  hearth set="Tarren Mill"
  note: Keep this bind until you finish the sleeping bag chain. It avoids a risky climb from the dam ledge.

step "TURN IN [The Crown of Will] to Melisara outside in Tarren Mill." when quest 495 is active and quest 495 is complete
  label: cp68_crown_turnin
  turnin 495
  note: The subsequent Crown of Will chain is separate; do not accept a difficult elite follow-up on this circuit.

step "ACCEPT [Stone Tokens] from Keeper Bel'varil." when quest 556 is not completed and quest 556 is not active
  label: book0008
  goto "Hillsbrad Foothills" 61.5 20.9 radius=20 optional
  accept 556

step "ACCEPT [Regthar Deathgate] from Krusk; carry to Regthar at the Crossroads stop before Shen'dralas." when game is forever and level >= 30 and quest 1361 is not active and quest 1361 is not completed
  label: cp100_regthar_pickup
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  accept 1361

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

step "ACCEPT [The Hammer May Fall] from Tallow." when quest 676 is not completed and quest 676 is not active and level >= 30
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
  > KILL Dermot until you have 1 Bloodstone Wedge.
  complete 544 objective=2 when quest 544 is active
  > KILL Ricter until you have 1 Bloodstone Marble.
  complete 544 objective=3 when quest 544 is active
  > KILL Alina until you have 1 Bloodstone Shard.
  complete 544 objective=4 when quest 544 is active
  > KILL Kegan Darkmar until you have 1 Bloodstone Oval.
  note: KILL Dermot until you have 1 Bloodstone Wedge; KILL Ricter until you have 1 Bloodstone Marble; KILL Alina until you have 1 Bloodstone Shard; KILL Kegan Darkmar until you have 1 Bloodstone Oval.
  goto "Hillsbrad Foothills" 26.5 22.2 radius=20 optional when quest 544 is active
  goto "Hillsbrad Foothills" 26.7 24 radius=20 optional when quest 544 is active
  goto "Hillsbrad Foothills" 24.4 21.2 radius=20 optional when quest 544 is active
  goto "Alterac Mountains" 16.5 89.7 radius=10 optional when game is forever and quest 93680 is active and quest 93680 is not complete
  collect 279469 count=1 for=93680 when game is forever and quest 93680 is active
  complete 93680 when game is forever and quest 93680 is active
  > CLICK Warden's Footlocker in Warden Belamoore's building (on the way to the second floor) for the Grimy Key

step "KILL Ferocious Yeti / Cave Yeti around (Hillsbrad Foothills 43.8, 29.0) until you have 1 Helcular's Rod for [Helcular's Revenge]." when quest 552 is active
  label: book0018
  goto "Hillsbrad Foothills" 43.8 29 radius=20 optional
  complete 552
  > KILL Ferocious Yeti / Cave Yeti until you have 1 Helcular's Rod

step "KILL mountain lions for a Fresh Carcass, then use it at the Flame of Uzel in the small Alterac yeti cave to summon Frostmaw; loot his mane" when level >= 33 and quest 1136 is active
  label: book0019
  goto "Alterac Mountains" 37 66 radius=20 optional
  complete 1136
  > KILL Frostmaw until you have 1 Frostmaw's Mane.

step "ACCEPT [Valik] from Henchman Valik if Infiltration is still unfinished" when level >= 29 and quest 533 is active and quest 533 is not complete and quest 535 is not active and quest 535 is not completed
  label: cp30_valik_accept
  goto "Alterac Mountains" 57.2 69.5 radius=20 optional
  accept 535

step "Collect Southshore Stout from the nearby Drunken Footpads" when quest 535 is active and quest 535 is not complete
  label: cp30_valik_stout
  goto "Alterac Mountains" 59.3 69.8 radius=20 optional
  complete 535
  note: Drunken Footpads drop the stout. This also offers an alternative to the Syndicate Missive farm.

step "TURN IN [Valik] to Henchman Valik" when quest 535 is active and quest 535 is complete
  label: cp30_valik_turn
  goto "Alterac Mountains" 57.2 69.5 radius=20 optional
  turnin 535

step "KILL Syndicate Footpad / Syndicate Thief around (Hillsbrad Foothills 50.7, 19.9) until you have 1 Syndicate Missive for [Infiltration]." when quest 533 is active and quest 533 is not complete
  label: book0020
  goto "Hillsbrad Foothills" 50.7 19.9 radius=20 optional
  complete 533
  > KILL Syndicate Footpad / Syndicate Thief until you have 1 Syndicate Missive

step "KILL Torn Fin murlocs west of Southshore for 5 Torn Fin Eyes" when quest 515 is active and quest 515 is not complete and item 3388 >= 1
  label: agonyeyes
  goto "Hillsbrad Foothills" 30 70 radius=20 optional
  collect 3510 count=5 for=515

step "KILL Daggerspine naga southeast of Southshore for 5 Daggerspine Scales" when quest 515 is active and quest 515 is not complete and item 3388 >= 1
  label: agonyscales
  goto "Hillsbrad Foothills" 65 83 radius=20 optional
  collect 3509 count=5 for=515

step "TURN IN [Elixir of Agony] to Apothecary Lydon" when quest 515 is active and quest 515 is complete
  label: agonyturn
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 515
  note: SKIP the next Elixir of Agony stage if Dun Garok’s elite guards are unsafe; the keg route and final delivery remain candidates for later integration.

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
  > KILL 6 Dalaran Summoner.
  complete 545 objective=2 when quest 545 is active and game is classic
  > KILL 12 Elemental Slave.
  complete 545 objective=2 when quest 545 is active and game is forever
  > KILL 8 Elemental Slave.
  goto "Hillsbrad Foothills" 21 16.8 radius=20 optional when quest 545 is active

step "KILL Jailor Borhuin in Strahnbrad for the Rusted Iron Key, then find Gol'dir" when quest 503 is active
  label: book0031
  goto "Alterac Mountains" 63.1 43.5 radius=20 optional when quest 503 is active and quest 503 is not complete
  complete 503 objective="Rusted Iron Key" when quest 503 is active
  > KILL Jailor Borhuin until you have 1 Rusted Iron Key.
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
  optional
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

step "TURN IN [Strahnbrad Mystery] to Shara Blazen." when game is forever and quest 95534 is active and quest 95534 is complete
  label: give95534
  goto "Hillsbrad Foothills" 63.6 21.2 radius=20 optional
  turnin 95534

step "Enter Arathi Highlands through Thoradin's Wall" when zone is not "Arathi Highlands"
  label: cp28_later_arathi_enter
  enter "Arathi Highlands"

step "KILL 8 Boulderfist Ogres and 10 Boulderfist Enforcers near Boulderfist Hall" when quest 676 is active
  label: hammer15kill
  goto "Arathi Highlands" 32.9 50.3 radius=20 optional
  complete 676 objective=1
  > KILL 8 Boulderfist Ogre.
  goto "Arathi Highlands" 33 46.6 radius=20 optional
  complete 676 objective=2
  > KILL 10 Boulderfist Enforcer.

step "ENTER Arathi Highlands through Thoradin's Wall; head toward Hammerfall, completing the ogre objective en route only if active"
  label: book0037
  goto "Arathi Highlands" 73 33 radius=20

step "TURN IN [The Hammer May Fall] to Drum Fel." when (quest 676 is active) and quest 676 is complete
  label: book0038
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  turnin 676

step "ACCEPT [Call to Arms] from Drum Fel." when quest 677 is not completed and quest 677 is not active and quest 676 is completed and level >= 30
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

step "ACCEPT [Hammerfall] from Gor'mul." when quest 655 is not completed and quest 655 is not active and level >= 29
  label: cp28_recover_book0051
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  accept 655

step "TURN IN [Hammerfall] to Tor'gan." when quest 655 is active
  label: cp28_recover_book0052
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 655

step "ACCEPT [Raising Spirits] from Tor'gan." when quest 672 is not completed and quest 672 is not active and quest 655 is completed and level >= 29
  label: cp28_recover_book0053
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 672

step "ACCEPT [Foul Magics] from Tor'gan." when quest 671 is not completed and quest 671 is not active and level >= 30
  label: cp28_recover_book0054
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 671

step "KILL Highland Striders and Thrashers east/southwest of Hammerfall until 10 Highland Raptor Eyes drop" when quest 672 is active
  label: cp28_recover_book0056
  goto "Arathi Highlands" 67.6 36.1 radius=35 optional
  note: Use the nearby normal Highland Striders west of Hammerfall; other documented spawns are at 64.2,43.9 and 61.4,41.0. No need to cross the zone.
  complete 672

step "KILL Syndicate Highwaymen, Mercenaries and Pathstalkers at Northfold Manor for 10 Bloodstone Amulets" when quest 671 is active
  label: cp28_recover_book0055
  goto "Arathi Highlands" 32.2 31.9 radius=20 optional
  complete 671

step "TURN IN [Foul Magics] to Tor'gan." when (quest 671 is active) and quest 671 is complete
  label: cp28_recover_book0057
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 671

step "TURN IN [Raising Spirits] to Tor'gan." when (quest 672 is active) and quest 672 is complete
  label: cp28_recover_book0058
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 672

step "ACCEPT [Raising Spirits] from Tor'gan." when quest 674 is not completed and quest 674 is not active and quest 672 is completed and level >= 29
  label: cp28_recover_book0059
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 674

step "TURN IN [Raising Spirits] to Gor'mul." when quest 674 is active
  label: cp28_recover_book0060
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  turnin 674

step "ACCEPT [Raising Spirits] from Gor'mul." when quest 675 is not completed and quest 675 is not active and quest 674 is completed and level >= 29
  label: cp28_recover_book0061
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  accept 675

step "TURN IN [Raising Spirits] to Tor'gan." when quest 675 is active
  label: cp28_recover_book0062
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 675

step "ACCEPT [Guile of the Raptor] from Tor'gan." when quest 701 is not completed and quest 701 is not active and quest 675 is completed and level >= 29
  label: cp28_recover_book0063
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 701
  note: If raptors are unsafe, retain Guile of the Raptor for the complete Chapter 15 recovery.

step "Complete Call to Arms" when (quest 677 is active)
  label: grouped_book0041
  goto "Arathi Highlands" 68.4 63.6 radius=20 optional when quest 677 is active
  complete 677 objective=1 when quest 677 is active
  > KILL 10 Witherbark Axe Thrower.
  complete 677 objective=2 when quest 677 is active
  > KILL 10 Witherbark Headhunter.
  complete 677 objective=3 when quest 677 is active
  > KILL 8 Witherbark Witch Doctor.
  note: KILL 10 Witherbark Axe Thrower; KILL 10 Witherbark Headhunter; KILL 8 Witherbark Witch Doctor.
  goto "Arathi Highlands" 69.1 69.5 radius=20 optional when quest 677 is active
  goto "Arathi Highlands" 68.5 67.9 radius=20 optional when quest 677 is active

step "Complete To Steal From Thieves" when (quest 1164 is active)
  label: grouped_book0044
  goto "Arathi Highlands" 56.4 36.1 radius=20 optional when quest 1164 is active
  complete 1164 objective=1 when quest 1164 is active
  > KILL Kenata Dabyrie until you have 1 Kenata's Head.
  complete 1164 objective=2 when quest 1164 is active
  > KILL Marcel Dabyrie until you have 1 Marcel's Head.
  complete 1164 objective=3 when quest 1164 is active
  > KILL Fardel Dabyrie until you have 1 Fardel's Head.
  note: KILL Kenata Dabyrie until you have 1 Kenata's Head; KILL Marcel Dabyrie until you have 1 Marcel's Head; KILL Fardel Dabyrie until you have 1 Fardel's Head.
  goto "Arathi Highlands" 54.2 38.1 radius=20 optional when quest 1164 is active
  goto "Arathi Highlands" 56.5 38.7 radius=20 optional when quest 1164 is active

step "KEEP all three Dabyrie heads for Genavie Callow in Undercity on the next visit" when quest 1164 is active
  label: thievesnote

step "TURN IN [Crystal in the Mountains] at Shards of Myzrael" when quest 635 is active
  label: cp29_myzrael_turn
  goto "Arathi Highlands" 62.5 33.7 radius=20 optional
  turnin 635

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
  note: SKIP [Breaking the Keystone]: Fozruk is elite.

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

step "ACCEPT [Land Ho!] from Lolo the Lookout." when quest 663 is not completed and quest 663 is not active and level >= 35
  label: book0056
  goto "Arathi Highlands" 31.8 82.7 radius=20 optional
  accept 663

step "TURN IN [Land Ho!] to Shakes O'Breen." when quest 663 is active
  label: book0057
  goto "Arathi Highlands" 32.3 81.4 radius=20 optional
  turnin 663
  note: SKIP [Sunken Treasure]: optional cave defense escort. Subsequent stages are routed if you complete it yourself.

step "ACCEPT [Drowned Sorrows] from Captain Steelgut." when quest 664 is not completed and quest 664 is not active and level >= 35 and quest 663 is completed
  label: book0058
  goto "Arathi Highlands" 34 80.8 radius=20 optional
  accept 664

step "ESCORT Professor Phizzlethorpe into the cave and defend him until credit" when quest 665 is active
  label: sunkenescort
  optional
  goto "Arathi Highlands" 33.9 80.5 radius=20 optional
  complete 665

step "TURN IN [Sunken Treasure] to Doctor Draxlegauge. Escort Professor Phizzlethorpe to the cave and back." when (quest 665 is active and quest 665 is complete) and quest 665 is complete
  label: book0060
  goto "Arathi Highlands" 33.9 80.4 radius=20 optional
  turnin 665

step "ACCEPT [Sunken Treasure] from Doctor Draxlegauge." when (quest 666 is not completed and quest 666 is not active) and quest 665 is completed and level >= 35
  label: book0061
  goto "Arathi Highlands" 33.9 80.4 radius=20 optional
  accept 666

step "ACCEPT [Deep Sea Salvage] from First Mate Nilzlix." when quest 662 is not completed and quest 662 is not active and level >= 35 and quest 663 is completed
  label: book0069
  goto "Arathi Highlands" 32.8 81.5 radius=20 optional
  accept 662

step "LOOT 10 Elven Gem from Calcified Elven Gem around (22.3, 88.4) for [Sunken Treasure]." when quest 666 is active and quest 666 is not complete
  label: book0062
  goto "Arathi Highlands" 18.0 89.0 radius=20 optional
  complete 666
  note: Use the gem-hunting goggles and stay west of the wrecks, clear of Prince Nazjak.

step "Drowned Sorrows and nearby quests" when (quest 664 is active) or (quest 662 is active)
  label: grouped_book0063
  goto "Arathi Highlands" 22.1 87.1 radius=20 optional when quest 664 is active
  complete 664 objective=1 when quest 664 is active
  > KILL 10 Daggerspine Raider.
  complete 664 objective=2 when quest 664 is active
  > KILL 3 Daggerspine Sorceress.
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

step "TURN IN [Sunken Treasure] to Doctor Draxlegauge." when quest 666 is active and quest 666 is complete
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

step "Follow the main road to the northern end of Thandol Span for the coastal hideout" when game is forever and level >= 40 and quest 79242 is active and zone is "Arathi Highlands"
  label: cp29_span
  goto "Arathi Highlands" 44.0 82.0 radius=20
  note: Use the Arathi road, not the cliffs. The rope bridge branches east from the stone span.

step "Cross the small eastern rope bridge and follow the hillside ramp down to the rowboat." when game is forever and level >= 40 and quest 79242 is active and zone is "Arathi Highlands"
  label: cp29_spf14_rowboat
  goto "Arathi Highlands" 53.7 91.7 radius=20
  note: The boat is at water level. Stay on the path down from the Arathi side.

step "Click the rowboat, then follow the shore to Illari’s dock." when game is forever and level >= 40 and quest 79242 is active and zone is "Arathi Highlands"
  label: cp29_spf14_illari_dock
  goto "Arathi Highlands" 93.83 71.42 radius=20
  note: Click the boat itself to travel. At the far shore, walk to the night elf on the dock.

step "Speak to Illari Duskfeather on the dock." when game is forever and level >= 40 and quest 79242 is active
  label: cp29_spf14_illari_find
  optional
  goto "Arathi Highlands" 93.83 71.42 radius=20 optional
  complete 79242 objective="Illari Duskfeather"
  note: Choose the dialogue yourself for discovery credit. Illari is level 40; skip the fight if unsafe.

step "Get Illari’s Key." when game is forever and level >= 40 and quest 79242 is active and quest 79242 is not complete
  label: cp29_spf14_illari_key
  optional
  goto "Arathi Highlands" 93.83 71.42 radius=20 optional
  collect 212347 count=1 for=79242
  complete 79242
  note: If Illari gives you the key through dialogue, continue. Otherwise defeat her and open the Dropped Pouch where she stood.

step "TURN IN [No Honor Among Thieves] at Illari’s Loot Cache." when game is forever and level >= 40 and quest 79242 is active and quest 79242 is complete
  label: cp29_spf14_illari_cache
  optional
  goto "Arathi Highlands" 94.06 69.44 radius=20 optional
  turnin 79242
  note: Open the cache at the far end of the dock. If it stays locked, speak to Illari and loot the key from her pouch.

step "Walk back to the rowboat on the shore." when game is forever and level >= 40 and (quest 79242 is completed or quest 79242 is active) and zone is "Arathi Highlands"
  label: cp29_spf14_boat_home
  requires: cp29_spf14_illari_dock
  goto "Arathi Highlands" 89.5 78.1 radius=20

step "Click the return boat and climb the hillside ramp to the rope bridge." when game is forever and level >= 40 and (quest 79242 is completed or quest 79242 is active) and zone is "Arathi Highlands"
  label: cp29_spf14_boat_cross
  requires: cp29_spf14_boat_home
  goto "Arathi Highlands" 44.0 82.0 radius=20
  note: At Thandol Span, climb from the water along the same hillside path. Cross the small rope bridge to the road on the Arathi bank.

step "KILL Plains Creepers for 12 Surgical Spidersilk while traveling near Hammerfall" when game is forever and quest 97539 is active
  label: forever97539complete
  goto "Arathi Highlands" 69.5 50.5 radius=20 optional
  complete 97539
  > KILL Plains Creeper until you have 12 Surgical Spidersilk.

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

step "KILL Highland Fleshstalker around (Arathi Highlands 51.9, 67.1) until you have 12 Raptor Heart for [Guile of the Raptor]." when quest 701 is active
  label: cp28_recover_book0064
  goto "Arathi Highlands" 50.4 67.5 radius=20 optional
  complete 701
  > KILL Highland Fleshstalker until you have 12 Raptor Heart

step "Complete Call to Arms" when (quest 678 is active)
  label: grouped_book0079
  goto "Arathi Highlands" 52.8 75.9 radius=20 optional when quest 678 is active
  complete 678 objective=1 when quest 678 is active
  > KILL 10 Boulderfist Brute.
  complete 678 objective=2 when quest 678 is active
  > KILL 4 Boulderfist Magus.
  note: KILL 10 Boulderfist Brute; KILL 4 Boulderfist Magus.
  goto "Arathi Highlands" 53 76.7 radius=20 optional when quest 678 is active

step "TURN IN [Call to Arms] to Drum Fel." when (quest 678 is active) and quest 678 is complete
  label: book0081
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  turnin 678

step "TURN IN [Guile of the Raptor] to Tor'gan." when (quest 701 is active) and quest 701 is complete
  label: cp28_recover_book0065
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 701

step "ACCEPT [Guile of the Raptor] from Tor'gan." when quest 702 is not completed and quest 702 is not active and quest 701 is completed and level >= 29
  label: cp28_recover_book0066
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 702

step "TURN IN [Guile of the Raptor] to Gor'mul." when quest 702 is active
  label: cp28_recover_book0067
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  turnin 702

step "ACCEPT [Guile of the Raptor] from Gor'mul." when quest 847 is not completed and quest 847 is not active and quest 702 is completed and level >= 29
  label: cp28_recover_book0068
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  accept 847

step "TURN IN [Guile of the Raptor] to Tor'gan." when quest 847 is active
  label: cp28_recover_book0069
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 847

step "Fly Hammerfall to Undercity to deliver the Dabyrie heads." when game is forever and zone is "Arathi Highlands" and quest 1164 is active and quest 1164 is complete
  label: cp82_uc_fly
  goto "Arathi Highlands" 73.1 32.6 radius=20 optional
  fly "Undercity"

step "TURN IN [To Steal From Thieves] to Genavie Callow beside the bat handler." when game is forever and zone is "Undercity" and quest 1164 is active and quest 1164 is complete
  label: cp82_uc_heads
  requires: cp82_uc_fly
  goto "Undercity" 63.8 49.5 radius=20 optional
  turnin 1164

step "Fly to Tarren Mill for Frostmaw if now level 33 or higher." when game is forever and (zone is "Undercity" or zone is "Arathi Highlands") and level >= 33 and quest 1136 is active and quest 1136 is not complete
  label: cp82_frost_fly
  goto "Undercity" 63.3 48.6 radius=20 optional when zone is "Undercity"
  goto "Arathi Highlands" 73.1 32.6 radius=20 optional when zone is "Arathi Highlands"
  fly "Tarren Mill"

step "Collect a Fresh Carcass from a mountain lion, then summon Frostmaw at the Flame of Uzel in Growless Cave." when game is forever and level >= 33 and quest 1136 is active and quest 1136 is not complete and (zone is "Hillsbrad Foothills" or zone is "Alterac Mountains")
  label: cp82_frost_hunt
  requires: cp82_frost_fly
  goto "Alterac Mountains" 37.55 66.24 radius=20 optional
  complete 1136
  > KILL Frostmaw until you have 1 Frostmaw's Mane.
  note: Normal level-37 Frostmaw; clear the cave entrance before summoning.

step "Return to Hammerfall after the Frostmaw or Undercity delivery." when game is forever and (zone is "Undercity" or zone is "Hillsbrad Foothills" or zone is "Alterac Mountains")
  label: cp82_hammer_return
  goto "Undercity" 63.3 48.6 radius=20 optional when zone is "Undercity"
  goto "Hillsbrad Foothills" 60.2 18.8 radius=20 optional when zone is "Hillsbrad Foothills" or zone is "Alterac Mountains"
  fly "Hammerfall"

step "ACCEPT [Finding Tan'jani] from Tor'gan." when game is forever and level >= 36 and quest 95143 is not active and quest 95143 is not completed
  label: get95143
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 95143
  note: Carry to Rog’mar if offered.

step "TURN IN [Ward Restocking] to Doctor Gregory Victor." when game is forever and quest 92519 is active and quest 92519 is complete
  label: give92519
  goto "Arathi Highlands" 73.4 36.9 radius=20 optional
  turnin 92519

step "Cross Thandol Span south into the Wetlands." when game is forever and (quest 79974 is active or (quest 79974 is completed and quest 79975 is not active and quest 79975 is not completed))
  label: cp112_bag_thandol
  goto "Arathi Highlands" 44.3 64.1 radius=20
  note: Follow the main road south across the intact bridge. Continue south and east toward Dun Algaz; avoid Alliance settlements and guards.


step "Follow the Dun Algaz pass into Loch Modan, then the north road to the dam." when game is forever and (quest 79974 is active or (quest 79974 is completed and quest 79975 is not active and quest 79975 is not completed))
  label: cp112_bag_dam
  goto "Loch Modan" 49.44 12.87 radius=20
  note: Approach Stonewrought Dam from its upper road. Avoid guard patrols. At the eastern carved dwarf head, drop carefully onto the north-facing ledge, not into the Wetlands.


step "TURN IN [Wet Job]." when game is forever and quest 79974 is active
  label: cp112_bag_wetjob_reward
  goto "Loch Modan" 49.44 12.87 radius=20 optional
  turnin 79974
  note: Click the Eagle Figurine on the ledge.


step "ACCEPT [Eagle's Fist]." when game is forever and level >= 14 and quest 79975 is not active and quest 79975 is not completed and quest 79974 is completed
  label: cp112_bag_eagle
  goto "Loch Modan" 49.44 12.87 radius=20 optional
  accept 79975
  note: Accept from the Eagle Figurine. Next go to Thoradin’s Wall.


step "HEARTH to Tarren Mill from the figurine ledge." when game is forever and quest 79975 is active
  label: cp112_bag_hearth
  hearth
  note: If the hearthstone is on cooldown, wait safely on the ledge; do not jump off the dam.

step "Follow the Hillsbrad road east to Thoradin’s Wall; climb the broken cart." when game is forever and (quest 79975 is active or quest 79976 is active or (quest 79975 is completed and quest 79976 is not active and quest 79976 is not completed))
  label: cp112_bag_cart
  goto "Hillsbrad Foothills" 87.36 49.62 radius=20
  note: On the Hillsbrad side turn right along the wall. Jump from the cart onto rubble and through the room. Look outside to the right.


step "TURN IN [Eagle's Fist]." when game is forever and quest 79975 is active
  label: cp112_bag_eagle_reward
  goto "Arathi Highlands" 22.48 24.19 radius=20 optional
  turnin 79975
  note: Click the hanging Messenger Bag outside the room.


step "ACCEPT [This Must Be The Place]." when game is forever and level >= 14 and quest 79976 is not active and quest 79976 is not completed and quest 79975 is completed
  label: cp112_bag_final
  goto "Arathi Highlands" 22.48 24.19 radius=20 optional
  accept 79976
  note: Accept from the Messenger Bag.


step "TURN IN [This Must Be The Place]." when game is forever and quest 79976 is active
  label: cp112_bag_final_reward
  goto "Arathi Highlands" 22.47 24.2 radius=20 optional
  turnin 79976
  note: Click the Hastily Rolled-Up Satchel just below the bag.


step "Retrace the rubble and cart to safe ground on the Hillsbrad side." when game is forever and quest 79976 is completed
  label: cp112_bag_cart_return
  goto "Hillsbrad Foothills" 87.36 49.62 radius=20
  note: Do not jump off the wall.


step "USE the Cozy Sleeping Bag on safe outdoor ground." when game is forever and quest 79976 is completed and item 211527 >= 1
  label: cp112_bag_use
  optional
  use 211527
  note: If ready, dismount and remain on the bag for three minutes to build the XP bonus. Refresh when it expires and you are in a safe outdoor spot. Do not wait for a cooldown.


step "Follow the main road east through Thoradin’s Wall and south to Thandol Span." when game is forever and quest 79976 is completed
  label: cp112_bag_resume
  goto "Arathi Highlands" 44.3 64.1 radius=20
  note: Resume the Stonard journey by the same road through Wetlands, Dun Algaz and Loch Modan. The second crossing is deliberate; the hearth avoids the unsafe dam descent. If Stonard is already known, use Hammerfall flight point instead.

step "On the overland journey to Stonard, follow the Duskwood road east to Beggar's Haunt and ACCEPT [Nothing But The Truth] from Deathstalker Zraedus." when taxi "Stonard" is not known and zone is not "Swamp of Sorrows" and quest 1372 is not active and quest 1372 is not completed and level >= 37
  label: cp71_truth_accept
  goto "Duskwood" 87.8 35.6 radius=20 optional
  optional
  accept 1372
  note: Avoid the Alliance guards in Darkshire; use the road toward Deadwind Pass and the Horde camp at Beggar's Haunt.

step "TURN IN [Nothing But The Truth] to Apothecary Faustin at the same camp." when quest 1372 is active and quest 1372 is complete
  label: cp71_truth_turn
  goto "Duskwood" 87.5 35.2 radius=20 optional
  turnin 1372
  note: SKIP the follow-up [Nothing But The Truth]: requires a Deepstrider Tumor from elite giants in Desolace; not part of mandatory solo progression.

step "If walking, take the southern road through Wetlands and Loch Modan. Learn the Kargath flight path in Badlands. Reach the swamp through Deadwind Pass." when taxi "Stonard" is not known
  label: road15
  enter "Swamp of Sorrows"

step "FLY to Stonard if known; otherwise travel south through Wetlands, Loch Modan and Badlands, learn Kargath flight point, then continue through Searing Gorge/Burning Steppes or via Duskwood and Deadwind Pass to Swamp of Sorrows" when taxi "Stonard" is known and zone is not "Swamp of Sorrows"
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

step "ACCEPT [Lack of Surplus] from Dar." when level >= 35 and quest 698 is not completed and quest 698 is not active
  label: book0085
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  accept 698

step "ACCEPT [Fresh Meat] from Dar." when level >= 39 and quest 1430 is not completed and quest 1430 is not active
  label: book0086
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  accept 1430

step "ACCEPT [Lost in Transit] from Dar." when game is forever and level >= 30 and quest 93663 is not active and quest 93663 is not completed
  label: get93663
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  accept 93663

step "ACCEPT [Neeka Bloodscar] from Helgrum the Swift. [delivery to Kargath in Chapter 16]" when level >= 30 and quest 1418 is not completed and quest 1418 is not active
  label: book0087
  goto "Swamp of Sorrows" 47.7 55.2 radius=20 optional
  accept 1418

step "ACCEPT [Pool of Tears] from Fel'zerul in Stonard." when level >= 38 and quest 1424 is not active and quest 1424 is not completed
  label: cp33_pool_accept
  goto "Swamp of Sorrows" 47.9 54.8 radius=20 optional
  accept 1424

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

step "ESCORT Galen from his cage and follow him to safety; then open his strongbox" when quest 1393 is active
  label: galenescort
  optional
  goto "Swamp of Sorrows" 65.5 18.2 radius=20 optional
  complete 1393

step "Draenethyst Crystals, Ongeku and Lost One objectives" when (quest 1389 is active) or (level >= 33 and quest 1373 is active) or (game is forever and quest 93429 is active) or (game is forever and quest 93430 is active)
  label: grouped_book0091
  goto "Swamp of Sorrows" 63.3 22.4 radius=20 optional when quest 1389 is active
  complete 1389 when quest 1389 is active
  > LOOT 6 Draenethyst Crystal from Draenethyst Crystals
  goto "Swamp of Sorrows" 63 23 radius=20 optional when level >= 33 and quest 1373 is active
  complete 1373 when level >= 33 and quest 1373 is active
  > KILL Ongeku until you have 1 Draenethyst Shard
  goto "Swamp of Sorrows" 64.76 22.70 radius=20 optional when game is forever and quest 93429 is active and quest 93429 is not complete
  complete 93429 when game is forever and quest 93429 is active
  > KILL 10 Lost One Hunters.
  note: Normal Hunters are level 36-37; at level 32 choose level 36. Muckdwellers, Seers and Riftseekers also count, but prioritize the lower-level targets.
  goto "Swamp of Sorrows" 59.95 28.19 radius=20 optional when game is forever and quest 93430 is active and quest 93430 is not complete
  collect 258530 count=1 for=93430 when game is forever and quest 93430 is active
  > Collect the Lucky Lure from Lost One Fishermen along the westbound stream.
  complete 93430 when game is forever and quest 93430 is active
  note: Work west through 56.58, 30.73 and 50.59, 32.33 to 44.03, 31.34. Watch for Noboru.
  note: Carry Ongeku’s shard to Uthek in Chapter 17a for the Gelkis storyline.
  note: SKIP [Galen’s Escape]: optional cage escort near Fallow Sanctuary.

step "TURN IN [Galen's Escape] at Galen's Strongbox." when (quest 1393 is active and quest 1393 is complete) and quest 1393 is complete
  label: book0092
  goto "Swamp of Sorrows" 47.8 39.8 radius=20 optional
  turnin 1393

step "SEARCH for Noboru the Cudgel on his patrol near the Fallow Sanctuary and Harborage. Kill him and loot his cudgel when level >= 35 and encountered; recheck if absent" when quest 1392 is not completed
  label: book0094
  goto "Swamp of Sorrows" 56 34 radius=20
  optional

step "USE Noboru's Cudgel to begin the dropped-item quest if looted" when level >= 29 and quest 1392 is not completed and quest 1392 is not active and item 6196 >= 1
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

step "ACCEPT [Lack of Surplus] from Dar." when level >= 35 and quest 698 is not completed and quest 698 is not active
  label: cp79_retry_book0085
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  accept 698

step "ACCEPT [Fresh Meat] from Dar." when level >= 39 and quest 1430 is not completed and quest 1430 is not active
  label: cp79_retry_book0086
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  accept 1430

step "KILL Sawtooth Crocolisk around (Swamp of Sorrows 48.0, 41.2) until you have 8 Unprepared Sawtooth Flank for [Lack of Surplus]." when quest 698 is active and quest 698 is not complete
  label: book0097
  goto "Swamp of Sorrows" 48 41.2 radius=20 optional
  complete 698
  > KILL Sawtooth Crocolisk until you have 8 Unprepared Sawtooth Flank

step "KILL Monstrous Crawler around (Swamp of Sorrows 91.4, 19.7) until you have 10 Monstrous Crawler Leg for [Fresh Meat]." when level >= 39 and quest 1430 is active and quest 1430 is not complete
  label: book0090
  goto "Swamp of Sorrows" 91.4 19.7 radius=20 optional
  complete 1430
  > KILL Monstrous Crawler until you have 10 Monstrous Crawler Leg

step "TURN IN [Lack of Surplus] to Tok'Kar." when (quest 698 is active) and quest 698 is complete
  label: book0098
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  turnin 698

step "ACCEPT [Lack of Surplus] from Tok'Kar." when quest 699 is not completed and quest 699 is not active and quest 698 is completed
  label: book0099
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  accept 699

step "Collect 10 Atal'ai Artifacts around the outdoor Pool of Tears." when quest 1424 is active and quest 1424 is not complete
  label: cp33_pool_obj
  goto "Swamp of Sorrows" 74.6 51.9 radius=20 optional
  complete 1424
  note: Look for artifacts in and around the water; avoid elite green dragonkin. Do not enter the temple instance.

step "KILL Sawtooth Snapper around (Swamp of Sorrows 86.1, 59.9) until you have 6 Sawtooth Snapper Claw for [Lack of Surplus]." when level >= 37 and quest 699 is active and quest 699 is not complete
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

step "Threat From the Sea: coastal murlocs" when level >= 39 and quest 1426 is active and quest 1426 is not complete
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

step "Continued Threat: murlocs on Misty Reed Strand" when level >= 40 and quest 1428 is active and quest 1428 is not complete
  label: spf15_1428_obj1
  goto "Swamp of Sorrows" 88.19 80.18 radius=20 optional when game is forever
  goto "Swamp of Sorrows" 66.37 76.54 radius=20 optional when game is classic
  complete 1428 objective=1
  > KILL 10 Marsh Inkspewer for [Continued Threat].
  goto "Swamp of Sorrows" 66.44 83.11 radius=20 optional when game is forever
  goto "Swamp of Sorrows" 66.37 76.54 radius=20 optional when game is classic
  complete 1428 objective=2
  > KILL 10 Marsh Flesheater for [Continued Threat].
  goto "Swamp of Sorrows" 94.9 60.1 radius=20 optional when game is forever
  goto "Swamp of Sorrows" 66.37 76.54 radius=20 optional when game is classic
  complete 1428 objective=3
  > KILL 10 Marsh Oracle for [Continued Threat].
  note: Forever: stay on the outdoor shoreline and the eastern edge of the western huts; avoid Swamp Talker. Classic: use the cave coordinates.

step "TURN IN [Continued Threat] to Katar." when (quest 1428 is active) and quest 1428 is complete
  label: spf15_1428_turnin
  goto "Swamp of Sorrows" 83.75 80.42 radius=20 optional
  turnin 1428

step "TURN IN [Fresh Meat] to Dar." when (quest 1430 is active) and quest 1430 is complete
  label: book0102
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  turnin 1430

step "ACCEPT [Pool of Tears] from Fel'zerul in Stonard." when level >= 38 and quest 1424 is not active and quest 1424 is not completed
  label: cp33_pool_late_accept
  goto "Swamp of Sorrows" 47.9 54.8 radius=20 optional
  accept 1424

step "Collect 10 Atal'ai Artifacts around the outdoor Pool of Tears." when quest 1424 is active and quest 1424 is not complete
  label: cp33_pool_late_obj
  goto "Swamp of Sorrows" 74.6 51.9 radius=20 optional
  complete 1424
  note: Look for artifacts in and around the water; avoid elite green dragonkin. Do not enter the temple instance.

step "TURN IN [Pool of Tears] to Fel'zerul." when quest 1424 is active and quest 1424 is complete
  label: cp33_pool_turn
  goto "Swamp of Sorrows" 47.9 54.8 radius=20 optional
  turnin 1424

step "ACCEPT [The Atal'ai Exile] from Fel'zerul for the later Hinterlands journey." when level >= 38 and quest 1424 is completed and quest 1429 is not active and quest 1429 is not completed
  label: cp33_exile_accept
  goto "Swamp of Sorrows" 47.9 54.8 radius=20 optional
  accept 1429
]])
