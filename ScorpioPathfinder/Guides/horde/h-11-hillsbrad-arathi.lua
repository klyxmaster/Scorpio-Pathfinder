ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1411 "Durotar"
  zone 1417 "Arathi Highlands"
  zone 1424 "Hillsbrad Foothills"
  zone 1441 "Thousand Needles"
  zone 1458 "Undercity"
  quest 494 "Time To Strike"
  quest 499 "Elixir of Suffering"
  quest 501 "Elixir of Pain"
  quest 502 "Elixir of Pain"
  quest 509 "Elixir of Agony"
  quest 513 "Elixir of Agony"
  quest 515 "Elixir of Agony"
  quest 527 "Battle of Hillsbrad"
  quest 528 "Battle of Hillsbrad"
  quest 529 "Battle of Hillsbrad"
  quest 530 "A Husband's Revenge"
  quest 532 "Battle of Hillsbrad"
  quest 539 "Battle of Hillsbrad"
  quest 541 "Battle of Hillsbrad"
  quest 546 "Souvenirs of Death"
  quest 550 "Battle of Hillsbrad"
  quest 567 "Dangerous!"
  quest 655 "Hammerfall"
  quest 671 "Foul Magics"
  quest 672 "Raising Spirits"
  quest 674 "Raising Spirits"
  quest 675 "Raising Spirits"
  quest 676 "The Hammer May Fall"
  quest 677 "Call to Arms"
  quest 678 "Call to Arms"
  quest 701 "Guile of the Raptor"
  quest 702 "Guile of the Raptor"
  quest 847 "Guile of the Raptor"
  quest 1065 "Journey to Tarren Mill"
  quest 1066 "Blood of Innocents"
  quest 1067 "Return to Thunder Bluff"
  quest 1361 "Regthar Deathgate"
  quest 98094 "Scout Support"
  quest 98095 "Valuable Vantages"

guide h-11-hillsbrad-arathi
title: Chapter 11: Hillsbrad Foothills to Arathi Highlands (27-32)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 27-32
version: 10
next: h-12-desolace

step "FLY Freewind Post  to  Orgrimmar (multi-hop) (Thousand Needles 45.0, 49.1)."
  label: book0001
  goto "Thousand Needles" 45 49.1 radius=20 optional
  fly "Orgrimmar"

step "ZEPPELIN Durotar zeppelin tower  to  Undercity (Durotar 50.6, 12.6). [tower location approximate]"
  label: book0002
  goto "Durotar" 50.6 12.6 radius=20

step "Ride to Tirisfal Glades. Take the lift into the Undercity."
  label: arrival11
  enter "Tirisfal Glades"

step "TURN IN [A Husband's Revenge] to Raleigh Andrean" when quest 530 is active
  label: revengeuc
  goto "Undercity" 62 42.7 radius=20 optional
  turnin 530

step "TURN IN [Elixir of Agony] to Master Apothecary Faranell" when quest 513 is active and quest 513 is complete
  label: agonyuc
  goto "Undercity" 48.8 69.3 radius=20 optional
  turnin 513

step "ACCEPT [Elixir of Agony] from Master Apothecary Faranell" when quest 513 is completed and quest 515 is not completed and quest 515 is not active
  label: agony2
  goto "Undercity" 48.8 69.3 radius=20 optional
  accept 515

step "FLY Undercity  to  Tarren Mill (Undercity 63.3, 48.6)."
  label: book0003
  goto "Undercity" 63.3 48.6 radius=20 optional
  fly "Tarren Mill"

step "TURN IN [Time To Strike] to High Executor Darthalia. [IF CARRIED]" when quest 494 is active
  label: book0004
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 494

step "ACCEPT [Battle of Hillsbrad] from High Executor Darthalia." when quest 527 is not completed and quest 527 is not active
  label: book0005
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  accept 527

step "ACCEPT [Dangerous!] from Dangerous!." when quest 567 is not completed and quest 567 is not active
  label: book0006
  goto "Hillsbrad Foothills" 62.6 19.7 radius=20 optional
  accept 567

step "ACCEPT [Regthar Deathgate] from Krusk. [carry to Regthar Deathgate, Barrens  -  Chapter 12]" when quest 1361 is not completed and quest 1361 is not active
  label: book0010
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  accept 1361

step "TURN IN [Journey to Tarren Mill] to Apothecary Lydon. [IF CARRIED]" when quest 1065 is active
  label: book0008
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 1065

step "ACCEPT [Blood of Innocents] from Apothecary Lydon." when quest 1066 is not completed and quest 1066 is not active and quest 1065 is completed
  label: book0009
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 1066

step "ACCEPT [Elixir of Pain] from Apothecary Lydon" when quest 499 is completed and quest 501 is not completed and quest 501 is not active
  label: painfallback
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 501

step "KILL Starving Mountain Lions for 10 Mountain Lion Blood" when quest 501 is active
  label: painblood
  goto "Hillsbrad Foothills" 52.4 35 radius=20 optional
  complete 501

step "TURN IN [Elixir of Pain] to Apothecary Lydon" when (quest 501 is active) and quest 501 is complete
  label: painfallbackturn
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 501

step "ACCEPT [Elixir of Pain] from Apothecary Lydon" when quest 501 is completed and quest 502 is not completed and quest 502 is not active
  label: painfollow
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 502

step "Complete Battle of Hillsbrad" when (quest 527 is active)
  label: grouped_book0011
  goto "Hillsbrad Foothills" 33.4 39.5 radius=20 optional when quest 527 is active
  complete 527 objective=1 when quest 527 is active
  complete 527 objective=2 when quest 527 is active
  complete 527 objective=3 when quest 527 is active
  complete 527 objective=4 when quest 527 is active
  note: KILL 6 Hillsbrad Farmer; KILL 6 Hillsbrad Farmhand; KILL 1 Farmer Ray; KILL 1 Farmer Getz.
  goto "Hillsbrad Foothills" 33.4 38.9 radius=20 optional when quest 527 is active
  goto "Hillsbrad Foothills" 33.2 34.8 radius=20 optional when quest 527 is active
  goto "Hillsbrad Foothills" 36.7 39.4 radius=20 optional when quest 527 is active

step "KILL 1 Citizen Wilkes around (32.6, 39.8) for [Dangerous!]." when quest 567 is active
  label: book0034
  goto "Hillsbrad Foothills" 32.6 39.8 radius=20 optional
  complete 567 objective=2

step "TURN IN [Elixir of Pain] to Stanley. [IF CARRIED]" when quest 502 is active
  label: book0048
  goto "Hillsbrad Foothills" 32.7 35.3 radius=20 optional
  turnin 502

step "TURN IN [Battle of Hillsbrad] to High Executor Darthalia." when (quest 527 is active) and quest 527 is complete
  label: book0015
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 527

step "ACCEPT [Battle of Hillsbrad] from High Executor Darthalia." when quest 528 is not completed and quest 528 is not active and quest 527 is completed
  label: book0016
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  accept 528

step "ACCEPT [Souvenirs of Death] from Deathguard Samsa" when quest 527 is completed and quest 546 is not completed and quest 546 is not active
  label: souvenir
  goto "Hillsbrad Foothills" 62.1 19.7 radius=20 optional
  accept 546

step "ACCEPT [Elixir of Agony] from Apothecary Lydon." when quest 509 is not completed and quest 509 is not active
  label: book0007
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 509

step "Battle of Hillsbrad and nearby quests" when (quest 528 is active) or (quest 546 is active)
  label: grouped_book0018
  goto "Hillsbrad Foothills" 33.5 44.5 radius=20 optional when quest 528 is active
  complete 528 when quest 528 is active
  > KILL 15 Hillsbrad Peasant
  goto "Hillsbrad Foothills" 33.5 44.5 radius=20 optional when quest 546 is active
  complete 546 when quest 546 is active
  > KILL Hillsbrad Peasant / Hillsbrad Footman / Hillsbrad Farmer until you have 30 Hillsbrad Human Skull

step "KILL 1 Farmer Kalaba around (36.0, 46.5) for [Dangerous!]." when quest 567 is active
  label: book0036
  goto "Hillsbrad Foothills" 36 46.5 radius=20 optional
  complete 567 objective=4

step "TURN IN [Battle of Hillsbrad] to High Executor Darthalia." when (quest 528 is active) and quest 528 is complete
  label: book0020
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 528

step "ACCEPT [Battle of Hillsbrad] from High Executor Darthalia." when quest 529 is not completed and quest 529 is not active and quest 528 is completed
  label: book0022
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  accept 529

step "TURN IN [Souvenirs of Death] to Deathguard Samsa." when (quest 546 is active) and quest 546 is complete
  label: book0021
  goto "Hillsbrad Foothills" 62.1 19.7 radius=20 optional
  turnin 546

step "Complete Battle of Hillsbrad" when (quest 529 is active)
  label: grouped_book0023
  goto "Hillsbrad Foothills" 32.1 44.4 radius=20 optional when quest 529 is active
  complete 529 objective=1 when quest 529 is active
  complete 529 objective=2 when quest 529 is active
  complete 529 objective=3 when quest 529 is active
  note: KILL 1 Blacksmith Verringtan; LOOT 1 Shipment of Iron from Shipment of Iron; KILL 4 Hillsbrad Apprentice Blacksmith.
  goto "Hillsbrad Foothills" 32 45.4 radius=20 optional when quest 529 is active
  goto "Hillsbrad Foothills" 31.7 45.5 radius=20 optional when quest 529 is active

step "TURN IN [Battle of Hillsbrad] to High Executor Darthalia." when (quest 529 is active) and quest 529 is complete
  label: book0026
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 529

step "ACCEPT [Battle of Hillsbrad] from High Executor Darthalia." when quest 532 is not completed and quest 532 is not active and quest 529 is completed
  label: book0027
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  accept 532

step "ACCEPT [Scout Support] from High Executor Darthalia." when game is forever and level >= 19 and quest 98094 is not active and quest 98094 is not completed and quest 529 is completed
  label: get98094
  goto "Hillsbrad Foothills" 62.3 20.4 radius=20 optional
  accept 98094
  note: If the offer is missing, check again after the next battle.

step "TURN IN [Scout Support] to Deathstalker Masoj." when game is forever and quest 98094 is active
  label: give98094
  goto "Hillsbrad Foothills" 64 53.8 radius=20 optional
  turnin 98094
  note: Search along the patrol south of Tarren Mill, outside Dun Garok.

step "ACCEPT [Valuable Vantages] from Deathstalker Masoj." when game is forever and level >= 19 and quest 98095 is not active and quest 98095 is not completed and quest 98094 is completed
  label: get98095
  goto "Hillsbrad Foothills" 64 53.8 radius=20 optional
  accept 98095

step "Use the northern vial on the plateau overlooking Durnholde." when game is forever and quest 98095 is active and quest 98095 is not complete
  label: do980952
  goto "Hillsbrad Foothills" 72 30 radius=20 optional
  complete 98095 objective=2

step "Use the Apothecary Vials on the southern hill above Dun Garok." when game is forever and quest 98095 is active and quest 98095 is not complete
  label: do980953
  goto "Hillsbrad Foothills" 74 73 radius=20 optional
  complete 98095 objective=3
  note: Stay outside the elite camp.

step "Use the western vial on the Headland ridge above Hillsbrad." when game is forever and quest 98095 is active and quest 98095 is not complete
  label: do980951
  goto "Alterac Mountains" 39 95 radius=20 optional
  complete 98095 objective=1
  note: Approach from the foothills. The pin uses the Alterac map.

step "Complete Battle of Hillsbrad" when (quest 532 is active)
  label: grouped_book0028
  goto "Hillsbrad Foothills" 29.7 41.6 radius=20 optional when quest 532 is active
  complete 532 objective=1 when quest 532 is active
  complete 532 objective=2 when quest 532 is active
  complete 532 objective=3 when quest 532 is active
  complete 532 objective=4 when quest 532 is active
  note: KILL 1 Magistrate Burnside; LOOT 1 Hillsbrad Town Registry from Hillsbrad Town Registry; KILL 5 Hillsbrad Councilman; USE Hillsbrad Proclamation destroyed (29.7, 41.7).
  goto "Hillsbrad Foothills" 29.5 41.5 radius=20 optional when quest 532 is active
  goto "Hillsbrad Foothills" 30.4 42.5 radius=20 optional when quest 532 is active
  goto "Hillsbrad Foothills" 29.7 41.7 radius=20 optional when quest 532 is active

step "KILL 1 Clerk Horrace Whitesteed around (29.8, 42.4) for [Dangerous!]." when quest 567 is active
  label: book0033
  goto "Hillsbrad Foothills" 29.8 42.4 radius=20 optional
  complete 567 objective=1

step "TURN IN [Battle of Hillsbrad] to High Executor Darthalia." when (quest 532 is active) and quest 532 is complete
  label: book0038
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 532

step "ACCEPT [Battle of Hillsbrad] from High Executor Darthalia." when quest 539 is not completed and quest 539 is not active and quest 532 is completed
  label: book0039
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  accept 539

step "KILL 1 Miner Hackett around (31.1, 58.6) for [Dangerous!]." when quest 567 is active
  label: book0035
  goto "Hillsbrad Foothills" 31.1 58.6 radius=20 optional
  complete 567 objective=3

step "Complete Battle of Hillsbrad" when (quest 539 is active)
  label: grouped_book0040
  goto "Hillsbrad Foothills" 31.2 56 radius=20 optional when quest 539 is active
  complete 539 objective=1 when quest 539 is active
  complete 539 objective=2 when quest 539 is active
  note: KILL 1 Foreman Bonds; KILL 10 Hillsbrad Miner.
  goto "Hillsbrad Foothills" 29.9 55.6 radius=20 optional when quest 539 is active

step "TURN IN [Battle of Hillsbrad] to High Executor Darthalia." when (quest 539 is active) and quest 539 is complete
  label: book0042
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 539

step "LOOT 6 Mudsnout Blossoms from Mudsnout Blossom around (64.4, 61.4) for [Elixir of Agony]." when quest 509 is active
  label: book0032
  goto "Hillsbrad Foothills" 64.4 61.4 radius=20 optional
  complete 509
  > LOOT 6 Mudsnout Blossoms from Mudsnout Blossom

step "COLLECT 5 Vials of Innocent Blood from Syndicate Shadow Mages while on the eastern circuit" when quest 1066 is active
  label: bloodlate
  goto "Hillsbrad Foothills" 66.3 47.8 radius=20 optional
  complete 1066

step "TURN IN [Valuable Vantages] to Deathstalker Masoj." when game is forever and quest 98095 is active and quest 98095 is complete
  label: give98095
  goto "Hillsbrad Foothills" 64 53.8 radius=20 optional
  turnin 98095

step "HEARTH to Tarren Mill if it remains your home and is ready; otherwise return by road"
  label: tmhearth
  goto "Hillsbrad Foothills" 62.8 19 radius=20

step "TURN IN [Elixir of Agony] to Apothecary Lydon." when (quest 509 is active) and quest 509 is complete
  label: book0043
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 509

step "TURN IN [Blood of Innocents] to Apothecary Lydon." when (quest 1066 is active) and quest 1066 is complete
  label: book0046
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 1066

step "ACCEPT [Elixir of Agony] from Apothecary Lydon. [OPTIONAL  -  Undercity delivery]" when quest 513 is not completed and quest 513 is not active and quest 509 is completed
  label: book0044
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 513

step "ACCEPT [Return to Thunder Bluff] from Apothecary Lydon. [carry to Thunder Bluff  -  Chapter 12]" when quest 1067 is not completed and quest 1067 is not active and quest 1066 is completed
  label: book0047
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 1067

step "TURN IN [Dangerous!] to High Executor Darthalia." when (quest 567 is active) and quest 567 is complete
  label: book0045
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 567

step "CARRY Elixir of Agony for the next Undercity visit; after delivery the next stage requires 5 Daggerspine scales, 5 Torn Fin eyes and a Strong Troll's Blood Elixir" when quest 513 is active
  label: agonycarry

step "SKIP [Battle of Hillsbrad] on the solo route. Dun Garok elites." when quest 539 is completed and quest 541 is not completed and quest 541 is not active
  label: battleelite
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "OPTIONAL ELITE: kill the listed Dun Garok dwarves and Captain Ironhill only if safe" when quest 541 is active
  label: battleelitefight
  goto "Hillsbrad Foothills" 72 77 radius=20
  optional

step "TURN IN [Battle of Hillsbrad] to High Executor Darthalia" when (quest 541 is active and quest 541 is complete) and quest 541 is complete
  label: battleeliteturn
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  optional
  turnin 541

step "ACCEPT [Battle of Hillsbrad] from High Executor Darthalia" when quest 541 is completed and quest 550 is not completed and quest 550 is not active
  label: battlecommend
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  accept 550

step "ACCEPT [The Hammer May Fall] from Tallow" when level >= 30 and quest 676 is not completed and quest 676 is not active
  label: hammer
  goto "Hillsbrad Foothills" 61.9 19.6 radius=20 optional
  optional
  accept 676

step "GO TO East through Thoradin's Wall into Arathi, then east to Hammerfall (Arathi Highlands 73.0, 33.0)."
  label: book0049
  goto "Arathi Highlands" 73 33 radius=20

step "TAKE FP Urda, Hammerfall (Arathi Highlands 73.1, 32.6)."
  label: book0050
  goto "Arathi Highlands" 73.1 32.6 radius=20 optional
  taxi "Hammerfall"

step "ACCEPT [Hammerfall] from Gor'mul." when quest 655 is not completed and quest 655 is not active
  label: book0051
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  accept 655

step "TURN IN [Hammerfall] to Tor'gan." when quest 655 is active
  label: book0052
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 655

step "ACCEPT [Raising Spirits] from Tor'gan." when quest 672 is not completed and quest 672 is not active and quest 655 is completed
  label: book0053
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 672

step "ACCEPT [Foul Magics] from Tor'gan." when quest 671 is not completed and quest 671 is not active
  label: book0054
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 671

step "KILL Highland Striders and Thrashers east/southwest of Hammerfall until 10 Highland Raptor Eyes drop" when quest 672 is active
  label: book0056
  goto "Arathi Highlands" 68.0 40.0 radius=20 optional
  complete 672

step "KILL Syndicate Highwaymen, Mercenaries and Pathstalkers at Northfold Manor for 10 Bloodstone Amulets" when quest 671 is active
  label: book0055
  goto "Arathi Highlands" 31.0 28.0 radius=20 optional
  complete 671

step "KILL 8 Boulderfist Ogres and 10 Boulderfist Enforcers at Boulderfist Hall" when quest 676 is active
  label: hammerkill
  goto "Arathi Highlands" 34 43 radius=20 optional
  complete 676 objective=1
  > Kill 8 Boulderfist Ogres
  complete 676 objective=2
  > Kill 10 Boulderfist Enforcers

step "TURN IN [Foul Magics] to Tor'gan." when (quest 671 is active) and quest 671 is complete
  label: book0057
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 671

step "TURN IN [Raising Spirits] to Tor'gan." when (quest 672 is active) and quest 672 is complete
  label: book0058
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 672

step "TURN IN [The Hammer May Fall] to Drum Fel" when (quest 676 is active) and quest 676 is complete
  label: hammerturn
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  turnin 676

step "ACCEPT [Call to Arms] from Drum Fel" when level >= 30 and quest 676 is completed and quest 677 is not completed and quest 677 is not active
  label: arms
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  accept 677

step "ACCEPT [Raising Spirits] from Tor'gan." when quest 674 is not completed and quest 674 is not active and quest 672 is completed
  label: book0059
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 674

step "TURN IN [Raising Spirits] to Gor'mul." when quest 674 is active
  label: book0060
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  turnin 674

step "ACCEPT [Raising Spirits] from Gor'mul." when quest 675 is not completed and quest 675 is not active and quest 674 is completed
  label: book0061
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  accept 675

step "TURN IN [Raising Spirits] to Tor'gan." when quest 675 is active
  label: book0062
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 675

step "ACCEPT [Guile of the Raptor] from Tor'gan." when quest 701 is not completed and quest 701 is not active and quest 675 is completed
  label: book0063
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 701

step "KILL 10 Witherbark Axe Throwers, 10 Headhunters and 8 Witch Doctors at Witherbark Village" when quest 677 is active
  label: armskill
  goto "Arathi Highlands" 68 70 radius=20 optional
  complete 677 objective=1
  > Kill 10 Witherbark Axe Throwers
  complete 677 objective=2
  > Kill 10 Witherbark Headhunters
  complete 677 objective=3
  > Kill 8 Witherbark Witch Doctors

step "TURN IN [Call to Arms] to Drum Fel" when (quest 677 is active) and quest 677 is complete
  label: armsturn
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  turnin 677

step "ACCEPT [Call to Arms] from Drum Fel" when quest 677 is completed and quest 678 is not completed and quest 678 is not active
  label: arms2
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  accept 678

step "If level or class makes the level 35-37 raptors too difficult, retain Guile of the Raptor for the next Arathi visit rather than forcing a dangerous fight; skip the hunting step manually if unsafe" when quest 701 is active
  label: arathicarry
step "KILL Highland Fleshstalker around (Arathi Highlands 51.9, 67.1) until you have 12 Raptor Heart for [Guile of the Raptor]." when quest 701 is active
  label: book0064
  goto "Arathi Highlands" 51.9 67.1 radius=20 optional
  optional
  complete 701
  > KILL Highland Fleshstalker until you have 12 Raptor Heart

step "KILL 10 Boulderfist Brutes and 4 Boulderfist Magi at the southeastern ogre camp" when quest 678 is active
  label: arms2kill
  goto "Arathi Highlands" 54 76 radius=20 optional
  complete 678 objective=1
  > Kill 10 Boulderfist Brutes
  complete 678 objective=2
  > Kill 4 Boulderfist Magi

step "TURN IN [Call to Arms] to Drum Fel" when (quest 678 is active) and quest 678 is complete
  label: arms2turn
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  turnin 678

step "TURN IN [Guile of the Raptor] to Tor'gan." when (quest 701 is active) and quest 701 is complete
  label: book0065
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 701

step "ACCEPT [Guile of the Raptor] from Tor'gan." when quest 702 is not completed and quest 702 is not active and quest 701 is completed
  label: book0066
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 702

step "TURN IN [Guile of the Raptor] to Gor'mul." when quest 702 is active
  label: book0067
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  turnin 702

step "ACCEPT [Guile of the Raptor] from Gor'mul." when quest 847 is not completed and quest 847 is not active and quest 702 is completed
  label: book0068
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  accept 847

step "TURN IN [Guile of the Raptor] to Tor'gan." when quest 847 is active
  label: book0069
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 847

]])
