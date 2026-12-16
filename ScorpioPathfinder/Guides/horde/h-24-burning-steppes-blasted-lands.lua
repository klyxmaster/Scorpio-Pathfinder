ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1444 "Return to Fel'Zerul"
  quest 1429 "The Atal'ai Exile"
  quest 1424 "Pool of Tears"
  quest 580 "Whiskey Slim's Lost Grog"
  zone 1418 "Badlands"
  zone 1419 "Blasted Lands"
  zone 1428 "Burning Steppes"
  zone 1434 "Stranglethorn Vale"
  zone 1435 "Swamp of Sorrows"
  zone 1454 "Orgrimmar"
  quest 648 "Rescue OOX-17/TN!"
  quest 836 "Rescue OOX-09/HL!"
  quest 1115 "The Rumormonger"
  quest 1116 "Dream Dust in the Swamp"
  quest 1117 "Rumors for Kravel"
  quest 1389 "Draenethyst Crystals"
  quest 1420 "Report to Helgrum"
  quest 2521 "To Serve Kum'isha"
  quest 2581 "Snickerfang Jowls"
  quest 2583 "A Boar's Vitality"
  quest 2585 "The Decisive Striker"
  quest 2601 "The Basilisk's Bite"
  quest 2603 "Vulture's Vigor"
  quest 2621 "The Disgraced One"
  quest 2622 "The Missing Orders"
  quest 2623 "The Swamp Talker"
  quest 2681 "The Stones That Bind Us"
  quest 2701 "Heroes of Old"
  quest 2702 "Heroes of Old"
  quest 2767 "Rescue OOX-22/FE!"
  quest 2784 "Fall From Grace"
  quest 2801 "A Tale of Sorrow"
  quest 2874 "Deliver to MacKinley"
  quest 3501 "Everything Counts In Large Amounts"
  quest 3721 "An OOX of Your Own"
  quest 3821 "Dreadmaul Rock"
  quest 3822 "Krom'Grul"
  quest 4061 "The Rise of the Machines"
  quest 4062 "The Rise of the Machines"
  quest 4296 "Tablet of the Seven"
  quest 4726 "Broodling Essence"
  quest 4808 "Felnok Steelspring"
  quest 4810 "Return to Tinkee"
  quest 4907 "Tinkee Steamboil"
  quest 81900 "The Burning Beast"
  quest 81917 "Chains That Bind"
  quest 87451 "Memories of Rockard"
  quest 93464 "The Visiting Mage"
  quest 93572 "To Serve The Draenei"
  quest 93678 "Abridged Notes on Draenethyst"
  quest 93679 "Visions of Another"
  quest 93684 "The Found One"
  quest 93685 "To Serve Kum'isha"

  item 8391 "Snickerfang Jowls"

  item 8392 "Blasted Boar Lungs"

  item 8393 "Scorpok Pincers"

  item 8394 "Basilisk Brains"

  item 8396 "Vulture Gizzards"
  quest 2932 "Grim Message"

  quest 1422 "Threat From the Sea"

  quest 1426 "Threat From the Sea"

  quest 1427 "Threat From the Sea"

  quest 1428 "Continued Threat"

  quest 698 "Lack of Surplus"

  quest 699 "Lack of Surplus"

  quest 1373 "Ongeku"

  quest 1430 "Fresh Meat"

guide h-24-burning-steppes-blasted-lands
title: Chapter 24: Burning Steppes to Blasted Lands (54-56)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 54-56
version: 15
next: h-25-western-plaguelands

step "Leave Orgrimmar and board the Grom'gol zeppelin at the Durotar tower."
  label: book0001
  goto "Durotar" 50.8 13.5 radius=20

step "ZEPPELIN Ride to Grom'gol."
  label: land24
  enter "Stranglethorn Vale"

step "TURN IN [Grim Message] to Nimboya." when quest 2932 is active and quest 2932 is complete
  label: give2932
  goto "Stranglethorn Vale" 32.2 27.7 radius=20 optional
  turnin 2932

step "FLY Grom'gol to Booty Bay if you have any carried deliveries or completed OOX rescues. Otherwise fly directly to Kargath." when quest 2874 is active or quest 1115 is active or (quest 2767 is active and quest 2767 is complete) or (quest 648 is active and quest 648 is complete) or (quest 836 is active and quest 836 is complete) or quest 3721 is active or (quest 580 is active and quest 580 is complete)
  label: book0019
  goto "Stranglethorn Vale" 32.5 29.4 radius=20 optional
  fly "Booty Bay"


step "TURN IN [Whiskey Slim's Lost Grog] to Whiskey Slim inside the inn." when quest 580 is active and quest 580 is complete
  label: cp64_grog_turn
  goto "Stranglethorn Vale" 27.14 77.45 radius=20 optional
  turnin 580

step "TURN IN [Deliver to MacKinley] to Sea Wolf MacKinley." when quest 2874 is active
  label: book0020
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  turnin 2874

step "TURN IN [The Rumormonger] to Krazek." when quest 1115 is active
  label: book0021
  goto "Stranglethorn Vale" 26.9 77.2 radius=20 optional
  turnin 1115

step "ACCEPT [Dream Dust in the Swamp] from Krazek; optional gray quest for the storyline, not required for leveling." when quest 1115 is completed and quest 1116 is not completed and quest 1116 is not active
  label: dreamDustAccept
  goto "Stranglethorn Vale" 26.9 77.2 radius=20 optional
  optional
  accept 1116

step "TURN IN [Rescue OOX-22/FE!] to Oglethorpe Obnoticus; only if the escort was completed." when quest 2767 is active and quest 2767 is complete
  label: book0022
  goto "Stranglethorn Vale" 28.4 76.4 radius=20 optional
  turnin 2767


step "TURN IN [Rescue OOX-17/TN!] to Oglethorpe Obnoticus; only if the escort was completed." when quest 648 is active and quest 648 is complete
  label: book0023
  goto "Stranglethorn Vale" 28.4 76.4 radius=20 optional
  turnin 648


step "TURN IN [Rescue OOX-09/HL!] to Oglethorpe Obnoticus; only if the escort was completed." when quest 836 is active and quest 836 is complete
  label: book0024
  goto "Stranglethorn Vale" 28.4 76.4 radius=20 optional
  turnin 836


step "ACCEPT [An OOX of Your Own] from Oglethorpe Obnoticus." when quest 2767 is completed and quest 648 is completed and quest 836 is completed and quest 3721 is not completed and quest 3721 is not active
  label: book0025
  goto "Stranglethorn Vale" 28.4 76.4 radius=20 optional
  accept 3721

step "TURN IN [An OOX of Your Own] to Oglethorpe Obnoticus." when quest 3721 is active
  label: book0026
  goto "Stranglethorn Vale" 28.4 76.4 radius=20 optional
  turnin 3721

step "FLY to Kargath from Booty Bay or Grom'gol, whichever you are currently at. Use connecting Horde flight paths as required."
  label: kargathFlight
  fly "Kargath"

step "ACCEPT [Dreadmaul Rock] from Thal'trak Proudtusk." when quest 3821 is not completed and quest 3821 is not active
  label: book0002
  goto "Badlands" 3.4 48.1 radius=20 optional
  accept 3821

step "ACCEPT [The Rise of the Machines] from Hierophant Theodora Mulvadania." when quest 4061 is not completed and quest 4061 is not active
  label: book0003
  goto "Badlands" 3 47.8 radius=20 optional
  accept 4061

step "FOREVER: If you looted a quest-starting etching/item for The Burning Beast during Searing Gorge, use it now; carry the quest to Bloodmage Lynnore. If not obtained, the Weathered Etching is inside the elite Twilight cave (do not enter alone)." when game is forever and quest 81900 is not completed
  label: burningBeastCarry
  goto "Badlands" 4 44.8 radius=20
  optional

step "FLY from Kargath to Flame Crest if its flight path is known." when taxi "Flame Crest" is known and zone is not "Burning Steppes"
  label: cp36_flame_flight
  fly "Flame Crest"

step "Ride south via Searing Gorge and the Blackrock Mountain passage to Flame Crest." when taxi "Flame Crest" is not known and zone is not "Burning Steppes"
  label: book0004
  goto "Burning Steppes" 65 24 radius=20

step "TAKE the Horde flight path from Vahgruk at Flame Crest." when taxi "Flame Crest" is not known
  label: book0005
  goto "Burning Steppes" 65.7 24.2 radius=20 optional
  taxi "Flame Crest"

step "TURN IN [Return to Tinkee] to Tinkee Steamboil." when quest 4810 is active
  label: tinkeeReturn
  goto "Burning Steppes" 65.2 24 radius=20 optional
  turnin 4810

step "TURN IN [Tinkee Steamboil] to Tinkee Steamboil." when quest 4907 is active
  label: tinkeeBreadcrumb
  goto "Burning Steppes" 65.2 24 radius=20 optional
  turnin 4907

step "ACCEPT [Broodling Essence] from Tinkee Steamboil; take the Draco-Incarcinatrix 900." when quest 4726 is not completed and quest 4726 is not active
  label: book0006
  goto "Burning Steppes" 65.2 24 radius=20 optional
  accept 4726

step "ACCEPT [Tablet of the Seven] from Maxwort Uberglint." when quest 4296 is not completed and quest 4296 is not active
  label: tabletAccept
  goto "Burning Steppes" 65.2 23.9 radius=20 optional
  accept 4296

step "READ the Tablet of the Seven in the Ruins of Thaurissan to obtain the Tablet Transcript. Clear only necessary non-elite mobs." when quest 4296 is active
  label: tabletObject
  goto "Burning Steppes" 54.1 40.8 radius=20 optional
  complete 4296 when quest 4296 is active

step "KILL non-elite golems and rock elementals in the Ruins of Thaurissan and nearby lava fields until you have 10 Fractured Elemental Shards." when quest 4061 is active
  label: book0009
  goto "Burning Steppes" 64.1 31.7 radius=20 optional
  complete 4061 when quest 4061 is active

step "Approach Dreadmaul Rock for Sha’ni Proudtusk’s remains." when quest 3821 is active or quest 3822 is active
  label: book0010
  goto "Burning Steppes" 80 45.4 radius=20

step "TURN IN [Dreadmaul Rock] to Sha'ni Proudtusk." when quest 3821 is active
  label: book0011
  goto "Burning Steppes" 80 45.4 radius=20 optional
  turnin 3821

step "ACCEPT [Krom'Grul] from Sha'ni Proudtusk." when quest 3821 is completed and quest 3822 is not completed and quest 3822 is not active
  label: book0012
  goto "Burning Steppes" 80 45.4 radius=20 optional
  accept 3822

step "KILL Krom'Grul and loot Sha'ni's Nose-Ring. Enter from the north cave mouth at 82.7,38.9 and follow the tunnels south toward 79.7,47.4 below ground; check the connected tunnels if absent. Pull ogres singly." when quest 3822 is active and level >= 53
  label: book0013
  goto "Burning Steppes" 82.7 38.9 radius=20
  goto "Burning Steppes" 79.7 47.4 radius=15 optional
  complete 3822
  > KILL Krom'Grul and loot Sha'ni's Nose-Ring. Enter from the north cave mouth at 82.7,38.9 and follow the tunnels south toward 79.7,47.4 below ground; check the connected tunnels if absent. Pull ogres singly

step "USE the Draco-Incarcinatrix 900 on a weakened living non-elite dragon broodling at close range; kill it and loot the crystal that appears. Repeat until 8 Broodling Essence. Avoid elite drakes." when quest 4726 is active
  label: book0007
  goto "Burning Steppes" 89.47 43.89 radius=20 optional
  goto "Burning Steppes" 90.57 47.39 radius=20 optional
  use 12284
  collect 12283 count=8 for=4726

step "TURN IN [Broodling Essence] to Tinkee Steamboil." when quest 4726 is active
  label: book0008
  goto "Burning Steppes" 65.2 24 radius=20 optional
  turnin 4726

step "ACCEPT [Felnok Steelspring] from Tinkee Steamboil; carry for the next Winterspring visit." when game is forever and quest 4726 is completed and quest 4808 is not completed and quest 4808 is not active
  label: felnokAccept
  goto "Burning Steppes" 65.2 24 radius=20 optional
  accept 4808
  note: Carry the letter to Everlook on the next Winterspring visit; Chapter 26a is Forever only.

step "ACCEPT [Felnok Steelspring] from Tinkee Steamboil; carry for the next Winterspring visit." when game is classic and quest 4726 is completed and quest 4808 is not completed and quest 4808 is not active
  label: cp50_felnok_classic
  optional
  goto "Burning Steppes" 65.2 24 radius=20 optional
  accept 4808
  note: Carry the letter to Everlook on the next Winterspring visit; Chapter 26a is Forever only.

step "TURN IN [Tablet of the Seven] to Maxwort Uberglint." when (quest 4296 is active) and quest 4296 is complete
  label: tabletTurn
  goto "Burning Steppes" 65.2 23.9 radius=20 optional
  turnin 4296

step "FLY Flame Crest to Kargath."
  label: book0014
  goto "Burning Steppes" 65.7 24.2 radius=20 optional
  fly "Kargath"

step "TURN IN [Krom'Grul] to Thal'trak Proudtusk." when (quest 3822 is active) and quest 3822 is complete
  label: book0015
  goto "Badlands" 3.4 48.1 radius=20 optional
  turnin 3822

step "TURN IN [The Rise of the Machines] to Hierophant Theodora Mulvadania." when (quest 4061 is active) and quest 4061 is complete
  label: book0016
  goto "Badlands" 3 47.8 radius=20 optional
  turnin 4061

step "ACCEPT [The Rise of the Machines] from Hierophant Theodora Mulvadania." when quest 4061 is completed and quest 4062 is not completed and quest 4062 is not active
  label: book0017
  goto "Badlands" 3 47.8 radius=20 optional
  accept 4062

step "TURN IN [The Rise of the Machines] to Lotwil Veriatus at his camp east of Kargath." when quest 4062 is active
  label: book0018
  goto "Badlands" 25.9 44.9 radius=20 optional
  turnin 4062
  note: SKIP [The Rise of the Machines] (4063): Blackrock Depths dungeon.

step "Ride back to Kargath and FLY to Stonard, connecting as needed. Booty Bay turn-ins were already handled on arrival."
  label: book0027
  goto "Badlands" 4 44.8 radius=20

step "TURN IN [Report to Helgrum] to Helgrum the Swift." when quest 1420 is active
  label: book0028
  goto "Swamp of Sorrows" 47.7 55.2 radius=20 optional
  turnin 1420

step "TURN IN [Return to Fel'Zerul] in Stonard." when quest 1444 is active
  label: cp33_return_turn
  goto "Swamp of Sorrows" 47.9 54.8 radius=20 optional
  turnin 1444
  note: SKIP [The Temple of Atal'Hakkar]: dungeon follow-up.

step "ACCEPT [Pool of Tears] from Fel'zerul in Stonard." when level >= 38 and quest 1424 is not active and quest 1424 is not completed
  label: cp33_pool_accept
  goto "Swamp of Sorrows" 47.9 54.8 radius=20 optional
  accept 1424

step "ACCEPT [Lack of Surplus] from Dar." when level >= 35 and quest 698 is not completed and quest 698 is not active
  label: cp79_coast_book0085
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  accept 698

step "ACCEPT [Fresh Meat] from Dar." when level >= 39 and quest 1430 is not completed and quest 1430 is not active
  label: cp79_coast_book0086
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  accept 1430

step "KILL Ongeku for the Draenethyst Shard if still carried." when level >= 33 and quest 1373 is active and quest 1373 is not complete
  label: cp79_ongeku_recover
  goto "Swamp of Sorrows" 63 23 radius=20 optional
  complete 1373
  > KILL Ongeku until you have 1 Draenethyst Shard.
  note: Carry the shard to Desolace.

step "KILL Sawtooth Crocolisk around (Swamp of Sorrows 48.0, 41.2) until you have 8 Unprepared Sawtooth Flank for [Lack of Surplus]." when quest 698 is active and quest 698 is not complete
  label: cp79_coast_book0097
  goto "Swamp of Sorrows" 48 41.2 radius=20 optional
  complete 698
  > KILL Sawtooth Crocolisk until you have 8 Unprepared Sawtooth Flank

step "KILL Monstrous Crawler around (Swamp of Sorrows 91.4, 19.7) until you have 10 Monstrous Crawler Leg for [Fresh Meat]." when level >= 39 and quest 1430 is active and quest 1430 is not complete
  label: cp79_coast_book0090
  goto "Swamp of Sorrows" 91.4 19.7 radius=20 optional
  complete 1430
  > KILL Monstrous Crawler until you have 10 Monstrous Crawler Leg

step "TURN IN [Lack of Surplus] to Tok'Kar." when (quest 698 is active) and quest 698 is complete
  label: cp79_coast_book0098
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  turnin 698

step "ACCEPT [Lack of Surplus] from Tok'Kar." when quest 699 is not completed and quest 699 is not active and quest 698 is completed
  label: cp79_coast_book0099
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  accept 699

step "KILL Sawtooth Snapper around (Swamp of Sorrows 86.1, 59.9) until you have 6 Sawtooth Snapper Claw for [Lack of Surplus]." when level >= 37 and quest 699 is active and quest 699 is not complete
  label: cp79_coast_book0100
  goto "Swamp of Sorrows" 86.1 59.9 radius=20 optional
  complete 699
  > KILL Sawtooth Snapper until you have 6 Sawtooth Snapper Claw

step "TURN IN [Lack of Surplus] to Tok'Kar." when (quest 699 is active) and quest 699 is complete
  label: cp79_coast_book0101
  goto "Swamp of Sorrows" 81.3 81 radius=20 optional
  turnin 699

step "ACCEPT [Threat From the Sea] from Tok'Kar." when quest 1422 is not completed and quest 1422 is not active and quest 699 is completed
  label: cp79_coast_spf15_1422_accept
  goto "Swamp of Sorrows" 81.32 80.97 radius=20 optional
  accept 1422

step "TURN IN [Threat From the Sea] to Katar." when quest 1422 is active
  label: cp79_coast_spf15_1422_turnin
  goto "Swamp of Sorrows" 83.75 80.42 radius=20 optional
  turnin 1422

step "ACCEPT [Threat From the Sea] from Katar." when quest 1426 is not completed and quest 1426 is not active and quest 1422 is completed
  label: cp79_coast_spf15_1426_accept
  goto "Swamp of Sorrows" 83.75 80.42 radius=20 optional
  accept 1426

step "Threat From the Sea: coastal murlocs" when level >= 39 and quest 1426 is active and quest 1426 is not complete
  label: cp79_coast_spf15_1426_obj1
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
  label: cp79_coast_spf15_1426_turnin
  goto "Swamp of Sorrows" 83.76 80.43 radius=20 optional
  turnin 1426

step "ACCEPT [Threat From the Sea] from Katar." when quest 1427 is not completed and quest 1427 is not active and quest 1426 is completed
  label: cp79_coast_spf15_1427_accept
  goto "Swamp of Sorrows" 83.76 80.43 radius=20 optional
  accept 1427

step "TURN IN [Threat From the Sea] to Tok'Kar." when quest 1427 is active
  label: cp79_coast_spf15_1427_turnin
  goto "Swamp of Sorrows" 81.31 80.97 radius=20 optional
  turnin 1427

step "ACCEPT [Continued Threat] from Katar." when quest 1428 is not completed and quest 1428 is not active and quest 1427 is completed
  label: cp79_coast_spf15_1428_accept
  goto "Swamp of Sorrows" 83.76 80.41 radius=20 optional
  accept 1428

step "Continued Threat: murlocs on Misty Reed Strand" when level >= 40 and quest 1428 is active and quest 1428 is not complete
  label: cp79_coast_spf15_1428_obj1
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
  label: cp79_coast_spf15_1428_turnin
  goto "Swamp of Sorrows" 83.75 80.42 radius=20 optional
  turnin 1428

step "TURN IN [Fresh Meat] to Dar." when (quest 1430 is active) and quest 1430 is complete
  label: cp79_coast_book0102
  goto "Swamp of Sorrows" 44.7 57.2 radius=20 optional
  turnin 1430

step "Kill Dreaming and Adolescent Whelps near Itharius's cave for 10 Specks of Dream Dust, if you accepted the gray storyline quest." when quest 1116 is active and quest 1116 is not complete
  label: dreamDustCollect
  goto "Swamp of Sorrows" 13.6 71.5 radius=20 optional
  complete 1116

step "TURN IN [Abridged Notes on Draenethyst] to Magtoor at the Harborage." when game is forever and quest 93678 is active
  label: abridgedTurn
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  turnin 93678

step "ACCEPT [Visions of Another] from Magtoor." when game is forever and quest 93678 is completed and quest 93679 is not completed and quest 93679 is not active
  label: visAccept
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  accept 93679

step "Watch Onku's vision with Magtoor; stay until the event finishes." when game is forever and quest 93679 is active
  label: visComplete
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  complete 93679

step "TURN IN [Visions of Another] to Magtoor." when game is forever and quest 93679 is active and quest 93679 is complete
  label: visTurn
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  turnin 93679

step "ACCEPT [The Found One] from Magtoor; carry to Kum'isha in the Blasted Lands." when game is forever and quest 93679 is completed and quest 93684 is not completed and quest 93684 is not active
  label: foundAccept
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  accept 93684

step "ACCEPT [The Visiting Mage] from Magtoor if the Draenethyst Crystals chain was completed but the Desolace follow-up was not; carry for the next Kalimdor visit." when (game is forever and quest 1389 is completed and quest 93464 is not completed and quest 93464 is not active) and quest 93678 is not active and quest 93678 is not completed and quest 93465 is not active and quest 93465 is not completed
  label: magtoorBreadcrumb
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  optional
  accept 93464
  note: Late pickup only. Desolace has already passed. Continue only if you plan a separate visit.
  note: Skip this offer if you are staying on the main route.

step "On the next Desolace circuit: deliver The Visiting Mage to Azore Aldamort (39,28), accept Notes on Draenethyst (93465), enter the southeastern ravine at 76,76, obtain the Burning Keystone near the invoker, open Gimashi's tower and defeat Gimashi for her findings. Return to Azore and accept Abridged Notes on Draenethyst (93678) for Magtoor." when game is forever and quest 93464 is active
  label: magtoorPlan
  goto "Swamp of Sorrows" 26 31.4 radius=20

step "ACCEPT [Fall From Grace] from Fallen Hero of the Horde." when quest 2784 is not completed and quest 2784 is not active
  label: book0029
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  accept 2784

step "Talk to the Fallen Hero and select the story dialogue, continuing until Fall From Grace is complete." when quest 2784 is active and quest 2784 is not complete
  label: fallenGossip
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  complete 2784

step "TURN IN [Fall From Grace] to Fallen Hero of the Horde." when quest 2784 is active and quest 2784 is complete
  label: book0030
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 2784

step "ACCEPT [The Disgraced One] from Fallen Hero of the Horde." when quest 2784 is completed and quest 2621 is not completed and quest 2621 is not active
  label: book0031
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  accept 2621

step "TURN IN [The Disgraced One] to Dispatch Commander Ruag." when quest 2621 is active
  label: book0032
  goto "Swamp of Sorrows" 47.8 54.9 radius=20 optional
  turnin 2621

step "ACCEPT [The Missing Orders] from Dispatch Commander Ruag." when quest 2621 is completed and quest 2622 is not completed and quest 2622 is not active
  label: book0033
  goto "Swamp of Sorrows" 47.8 54.9 radius=20 optional
  accept 2622

step "TURN IN [The Missing Orders] to Bengor." when quest 2622 is active
  label: book0034
  goto "Swamp of Sorrows" 45 57.4 radius=20 optional
  turnin 2622

step "ACCEPT [The Swamp Talker] from Bengor." when quest 2622 is completed and quest 2623 is not completed and quest 2623 is not active
  label: book0035
  goto "Swamp of Sorrows" 45 57.4 radius=20 optional
  accept 2623

step "KILL the Swamp Talker along the southwestern murloc camp near the southeastern coast; loot the Warchief's Orders. Clear safe single pulls." when quest 2623 is active
  label: book0036
  goto "Swamp of Sorrows" 61.8 84.2 radius=20 optional
  complete 2623
  > KILL the Swamp Talker along the southwestern murloc camp near the southeastern coast; loot the Warchief's Orders. Clear safe single pulls

step "TURN IN [The Swamp Talker] to Fallen Hero of the Horde." when (quest 2623 is active) and quest 2623 is complete
  label: book0037
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 2623

step "ACCEPT [A Tale of Sorrow] from Fallen Hero of the Horde." when quest 2623 is completed and quest 2801 is not completed and quest 2801 is not active
  label: book0038
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  accept 2801

step "Listen to the Fallen Hero's full account through his dialogue options." when quest 2801 is active and quest 2801 is not complete
  label: taleDialogue
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  complete 2801

step "TURN IN [A Tale of Sorrow] to Fallen Hero of the Horde." when quest 2801 is active and quest 2801 is complete
  label: book0039
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 2801

step "ACCEPT The Stones That Bind Us; free servants one at a time where safely soloable. Do not engage elite packs." when quest 2801 is completed and quest 2681 is not completed and quest 2681 is not active
  label: book0040
  optional
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  accept 2681

step "Ride south into Blasted Lands to the Bloodmage camp; do not enter Alliance Nethergarde Keep."
  label: book0041
  goto "Blasted Lands" 50.6 14.2 radius=20

step "ACCEPT [Snickerfang Jowls] from Bloodmage Drazial." when quest 2581 is not completed and quest 2581 is not active
  label: book0043
  goto "Blasted Lands" 50.6 14.2 radius=20 optional
  accept 2581
  note: Keep naturally dropped Imperfect Draenethyst Fragments, Flawless Draenethyst Spheres and, on Forever, Carved Stone Trinkets.

step "ACCEPT [A Boar's Vitality] from Bloodmage Drazial." when quest 2583 is not completed and quest 2583 is not active
  label: book0044
  goto "Blasted Lands" 50.6 14.2 radius=20 optional
  accept 2583

step "ACCEPT [The Decisive Striker] from Bloodmage Drazial." when quest 2585 is not completed and quest 2585 is not active
  label: book0045
  goto "Blasted Lands" 50.6 14.2 radius=20 optional
  accept 2585

step "ACCEPT [The Basilisk's Bite] from Bloodmage Lynnore." when quest 2601 is not completed and quest 2601 is not active
  label: book0046
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  accept 2601

step "ACCEPT [Vulture's Vigor] from Bloodmage Lynnore." when quest 2603 is not completed and quest 2603 is not active
  label: book0047
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  accept 2603

step "TURN IN [The Burning Beast] to Bloodmage Lynnore." when game is forever and quest 81900 is active
  label: beastTurn
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  turnin 81900
  note: SKIP the elite cave for [The Burning Beast] if you did not already pick up the etching in Searing Gorge.

step "ACCEPT [Chains That Bind] from Bloodmage Lynnore." when game is forever and quest 81900 is completed and quest 81917 is not completed and quest 81917 is not active
  label: chainAccept
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  accept 81917

step "Blasted Lands shared hunting objectives" when quest 2581 is active or quest 2583 is active or quest 2585 is active or quest 2601 is active or quest 2603 is active
  label: shared_blasted_reagents
  goto "Blasted Lands" 49.5 20.7 radius=45 optional when quest 2581 is active or quest 2603 is active
  collect 8391 count=3 when quest 2581 is active and quest 2603 is not active
  collect 8391 count=2 when quest 2581 is not active and quest 2603 is active
  collect 8391 count=5 when quest 2581 is active and quest 2603 is active
  goto "Blasted Lands" 58.5 29.7 radius=45 optional when quest 2581 is active or quest 2583 is active or quest 2585 is active
  collect 8392 count=2 when quest 2581 is active and quest 2583 is not active and quest 2585 is not active
  collect 8392 count=3 when quest 2581 is not active and quest 2583 is active and quest 2585 is not active
  collect 8392 count=1 when quest 2581 is not active and quest 2583 is not active and quest 2585 is active
  collect 8392 count=5 when quest 2581 is active and quest 2583 is active and quest 2585 is not active
  collect 8392 count=3 when quest 2581 is active and quest 2583 is not active and quest 2585 is active
  collect 8392 count=4 when quest 2581 is not active and quest 2583 is active and quest 2585 is active
  collect 8392 count=6 when quest 2581 is active and quest 2583 is active and quest 2585 is active
  goto "Blasted Lands" 49.5 20.7 radius=45 optional when quest 2581 is active or quest 2583 is active or quest 2585 is active
  collect 8393 count=1 when quest 2581 is active and quest 2583 is not active and quest 2585 is not active
  collect 8393 count=2 when quest 2581 is not active and quest 2583 is active and quest 2585 is not active
  collect 8393 count=3 when quest 2581 is not active and quest 2583 is not active and quest 2585 is active
  collect 8393 count=3 when quest 2581 is active and quest 2583 is active and quest 2585 is not active
  collect 8393 count=4 when quest 2581 is active and quest 2583 is not active and quest 2585 is active
  collect 8393 count=5 when quest 2581 is not active and quest 2583 is active and quest 2585 is active
  collect 8393 count=6 when quest 2581 is active and quest 2583 is active and quest 2585 is active
  goto "Blasted Lands" 58.5 29.8 radius=45 optional when quest 2583 is active or quest 2601 is active
  collect 8394 count=1 when quest 2583 is active and quest 2601 is not active
  collect 8394 count=10 when quest 2583 is not active and quest 2601 is active
  collect 8394 count=11 when quest 2583 is active and quest 2601 is active
  goto "Blasted Lands" 61.2 27 radius=45 optional when quest 2585 is active or quest 2601 is active or quest 2603 is active
  collect 8396 count=2 when quest 2585 is active and quest 2601 is not active and quest 2603 is not active
  collect 8396 count=2 when quest 2585 is not active and quest 2601 is active and quest 2603 is not active
  collect 8396 count=10 when quest 2585 is not active and quest 2601 is not active and quest 2603 is active
  collect 8396 count=4 when quest 2585 is active and quest 2601 is active and quest 2603 is not active
  collect 8396 count=12 when quest 2585 is active and quest 2601 is not active and quest 2603 is active
  collect 8396 count=12 when quest 2585 is not active and quest 2601 is active and quest 2603 is active
  collect 8396 count=14 when quest 2585 is active and quest 2601 is active and quest 2603 is active
  note: Hunt hyenas, boars, scorpids, basilisks and vultures together. Quantities automatically adjust to the quests currently in your log. Finish before turning any in.

step "FREE 3 Servants of Allistarj. Locate the binding stone first, fight the servant next to it until Spirit Shock, then immediately click the stone. Confirm credit. Avoid elite packs." when quest 2681 is active
  label: book0057
  goto "Blasted Lands" 63.9 37.6 radius=20
  optional
  complete 2681 objective=3

step "KILL Shadowsworn cultists in the southeast for 5 Infernal Chain Links." when game is forever and quest 81917 is active
  label: chainLinks
  goto "Blasted Lands" 62.6 41.4 radius=20 optional
  collect 220214 count=5 for=81917

step "TURN IN [The Found One] to Kum'isha the Collector." when game is forever and quest 93684 is active
  label: foundTurn
  goto "Blasted Lands" 52 35.6 radius=20 optional
  turnin 93684

step "ACCEPT [Everything Counts In Large Amounts] from Kum'isha the Collector." when quest 3501 is not completed and quest 3501 is not active
  label: fragmentAccept
  optional
  goto "Blasted Lands" 52 35.6 radius=20 optional
  accept 3501
  note: Optional early pickup; collect the fragment during normal hunts, not a required farm.

step "ACCEPT [To Serve Kum'isha] from Kum'isha the Collector." when game is forever and quest 93684 is completed and quest 93685 is not completed and quest 93685 is not active
  label: kumishaForever
  optional
  goto "Blasted Lands" 52 35.6 radius=20 optional
  accept 93685

step "ACCEPT [To Serve Kum'isha] from Kum'isha the Collector if offered in Classic." when game is classic and quest 2521 is not completed and quest 2521 is not active
  label: book0064
  goto "Blasted Lands" 52 35.6 radius=20 optional
  optional
  accept 2521

step "FREE 9 Servants of Razelikh near the Dark Portal and surrounding camps. Reduce each servant to Spirit Shock beside its own stone and click the stone. Repeat safe respawns if necessary; avoid elite demons." when quest 2681 is active
  label: book0055
  goto "Blasted Lands" 55.2 53.6 radius=20
  optional
  complete 2681 objective=1

step "FREE 3 Servants of Grol at Dreadmaul Hold by using their binding stones during Spirit Shock. Repeat a safe respawn if necessary." when quest 2681 is active
  label: book0056
  goto "Blasted Lands" 49.4 43.6 radius=20
  optional
  complete 2681 objective=2

step "Optional additional hunt: If quest is not already active, farm non-elite Dreadmaul ogres in the Blasted Lands (Dreadmaul Hold and nearby camps) until the Carved Stone Trinket drops. Do not sell it." when game is forever and quest 87451 is not completed and quest 87451 is not active and item 280390 < 1
  label: rockardDrop
  goto "Blasted Lands" 49.4 43.6 radius=20
  collect 280390 count=1
  optional

step "USE the Carved Stone Trinket to start Memories of Rockard." when game is forever and quest 87451 is not completed and quest 87451 is not active and item 280390 >= 1
  label: rockardAccept
  goto "Blasted Lands" 49.4 43.6 radius=20 optional
  use 280390
  accept 87451


step "FREE 3 Servants of Sevine near their binding stones. Remain close while interacting with the stones at Spirit Shock; verify all 18 credits." when quest 2681 is active
  label: book0058
  goto "Blasted Lands" 40.8 38.2 radius=20
  optional
  complete 2681 objective=4

step "Hunt eligible non-elite Blasted Lands wildlife or ogres for an Imperfect Draenethyst Fragment if you have not obtained one. Do not discard the first fragment." when quest 3501 is active
  label: fragmentGrind
  goto "Blasted Lands" 49.5 35 radius=20
  collect 10593 count=1 for=3501
  optional

step "Hunt eligible non-elite Blasted Lands creatures for a Flawless Draenethyst Sphere if not already looted. This rare drop may require prolonged farming; continue on safe mobs and retain the first sphere for the explorer turn-in." when game is classic and quest 2521 is active
  label: sphereGrindClassic
  goto "Blasted Lands" 49.5 35 radius=20
  collect 8244 count=1 for=2521
  optional

step "With To Serve Kum'isha active, hunt eligible non-elite mobs for a Flawless Draenethyst Sphere. Retain the first sphere; the Forever chain requires this before the refugee event." when game is forever and quest 93685 is active
  label: sphereGrindForever
  goto "Blasted Lands" 49.5 35 radius=20
  collect 8244 count=1 for=93685
  optional

step "ACCEPT [Everything Counts In Large Amounts] when carrying an Imperfect Draenethyst Fragment." when quest 3501 is not active and quest 3501 is not completed and item 10593 >= 1
  label: cp49_fragment_carried
  goto "Blasted Lands" 52 35.6 radius=20 optional
  accept 3501

step "TURN IN [Everything Counts In Large Amounts] to Kum'isha the Collector; first-time XP quest only." when quest 3501 is active and quest 3501 is complete
  label: fragmentTurn
  goto "Blasted Lands" 52 35.6 radius=20 optional
  turnin 3501

step "TURN IN [To Serve Kum'isha] to Kum'isha the Collector with a Flawless Draenethyst Sphere." when game is classic and quest 2521 is active and quest 2521 is complete
  label: book0065
  goto "Blasted Lands" 52 35.6 radius=20 optional
  turnin 2521

step "ACCEPT [To Serve Kum'isha] if a Flawless Draenethyst Sphere dropped during normal hunts." when game is forever and quest 93684 is completed and quest 93685 is not active and quest 93685 is not completed and item 8244 >= 1
  label: cp50_sphere_carried
  goto "Blasted Lands" 52 35.6 radius=20 optional
  accept 93685

step "TURN IN [To Serve Kum'isha] to Kum'isha the Collector with a Flawless Draenethyst Sphere." when game is forever and quest 93685 is active and quest 93685 is complete
  label: kumishaForeverTurn
  goto "Blasted Lands" 52 35.6 radius=20 optional
  turnin 93685

step "ACCEPT [To Serve The Draenei] from Kum'isha the Collector if offered." when game is forever and quest 93685 is completed and quest 93572 is not completed and quest 93572 is not active
  label: refugeeAccept
  goto "Blasted Lands" 52 35.6 radius=20 optional
  optional
  accept 93572

step "If safely soloable, protect all refugees during the rift waves until each escapes. If too difficult, defer for a safer level." when game is forever and quest 93572 is active
  label: refugeeProtect
  goto "Blasted Lands" 52 35.6 radius=20 optional
  optional
  complete 93572

step "TURN IN [To Serve The Draenei] to Kum'isha the Collector." when game is forever and quest 93572 is active and quest 93572 is complete
  label: refugeeTurn
  goto "Blasted Lands" 52 35.6 radius=20 optional
  optional
  turnin 93572

step "FOREVER: If the Magtoor / Desolace prerequisite chain is unfinished, hunt eligible non-elite mobs for one Flawless Draenethyst Sphere and keep it for the next visit rather than attempting a locked quest. The refugee chain follow-up can then be completed." when game is forever and quest 93684 is not completed
  label: sphereFallback
  goto "Blasted Lands" 52 35.6 radius=20
  optional

step "TURN IN [Snickerfang Jowls] to Bloodmage Drazial." when quest 2581 is active
  label: book0059
  goto "Blasted Lands" 50.6 14.2 radius=20 optional
  turnin 2581

step "TURN IN [A Boar's Vitality] to Bloodmage Drazial." when quest 2583 is active
  label: book0060
  goto "Blasted Lands" 50.6 14.2 radius=20 optional
  turnin 2583

step "TURN IN [The Decisive Striker] to Bloodmage Drazial." when quest 2585 is active
  label: book0061
  goto "Blasted Lands" 50.6 14.2 radius=20 optional
  turnin 2585

step "TURN IN [The Basilisk's Bite] to Bloodmage Lynnore." when quest 2601 is active
  label: book0062
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  turnin 2601

step "TURN IN [Vulture's Vigor] to Bloodmage Lynnore." when quest 2603 is active
  label: book0063
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  turnin 2603

step "TURN IN [Chains That Bind] to Bloodmage Lynnore." when game is forever and quest 81917 is active
  label: chainTurn
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  turnin 81917
  note: SKIP [Brought to Heel]: elite Calefactus.

step "Ride north to Fallen Hero of the Horde at the Swamp of Sorrows border."
  label: book0066
  goto "Swamp of Sorrows" 34.3 66.1 radius=20

step "TURN IN [The Stones That Bind Us] to Fallen Hero of the Horde." when quest 2681 is active and quest 2681 is complete
  label: book0067
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 2681

step "ACCEPT [Heroes of Old] from Fallen Hero of the Horde." when quest 2681 is completed and quest 2702 is not completed and quest 2702 is not active
  label: book0068
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  accept 2702

step "TURN IN [Heroes of Old] to Corporal Thund Splithoof across the road; use the Fallen Hero dialogue to summon him again if he vanishes." when quest 2702 is active
  label: book0069
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 2702

step "ACCEPT [Heroes of Old] from Corporal Thund Splithoof." when quest 2702 is completed and quest 2701 is not completed and quest 2701 is not active
  label: book0070
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  accept 2701

step "TURN IN [Heroes of Old] to the Spectral Lockbox beside Corporal Thund Splithoof; open immediately." when quest 2701 is active
  label: book0071
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 2701
  note: SKIP [Kirith]: elite demon and group chain.

step "Collect 10 Atal'ai Artifacts around the outdoor Pool of Tears." when quest 1424 is active and quest 1424 is not complete
  label: cp33_pool_obj
  goto "Swamp of Sorrows" 74.6 51.9 radius=20 optional
  complete 1424
  note: Look for artifacts in and around the water; avoid elite green dragonkin. Do not enter the temple instance.

step "TURN IN [Pool of Tears] to Fel'zerul." when quest 1424 is active and quest 1424 is complete
  label: cp33_pool_turn
  goto "Swamp of Sorrows" 47.9 54.8 radius=20 optional
  turnin 1424

step "ACCEPT [The Atal'ai Exile] from Fel'zerul for the later Hinterlands journey." when level >= 38 and quest 1424 is completed and quest 1429 is not active and quest 1429 is not completed
  label: cp33_exile_accept
  optional
  goto "Swamp of Sorrows" 47.9 54.8 radius=20 optional
  accept 1429
  note: If picked up here, the earlier Hinterlands chapter has already passed. Complete on a later Hinterlands visit; not counted as guaranteed progression.

step "TURN IN [Memories of Rockard] to Dispatch Commander Ruag in Stonard." when game is forever and quest 87451 is active
  label: rockardTurn
  goto "Swamp of Sorrows" 47.8 54.9 radius=20 optional
  turnin 87451

step "If Dream Dust in the Swamp is complete, fly Stonard to Booty Bay before heading north; take the following delivery for your next Thousand Needles pass." when quest 1116 is active and quest 1116 is complete
  label: dreamDustReturn
  goto "Swamp of Sorrows" 46.1 54.7 radius=20
  fly "Booty Bay"

step "TURN IN [Dream Dust in the Swamp] to Krazek." when quest 1116 is active and quest 1116 is complete
  label: dreamDustTurn
  goto "Stranglethorn Vale" 26.9 77.2 radius=20 optional
  turnin 1116

step "ACCEPT [Rumors for Kravel] from Krazek; carry to Kravel Koalbeard on the next Thousand Needles visit." when quest 1116 is completed and quest 1117 is not completed and quest 1117 is not active
  label: kravelRumors
  goto "Stranglethorn Vale" 26.9 77.2 radius=20 optional
  accept 1117

step "FLY from your current flight path (Stonard, or Booty Bay if you did the Dream Dust errand) to Undercity via learned Horde routes. Keep The Everlook Report, Duke Nicholas Zverenhoff, and Sister Pamela for Chapters 25 and 26."
  label: nextChapter
  note: Chapter 25 handoff | Western Plaguelands, the Bulwark
  fly "Undercity"
]])
