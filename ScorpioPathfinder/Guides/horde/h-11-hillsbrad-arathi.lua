ScorpioPathfinder.LoadBundled([[
format 2
names
  item 279395 "Apothecary Vials"
  quest 95883 "The Tortured Soul"
  quest 95884 "The Offering Stone"
  item 271343 "Note Scrap"
  quest 264 "Until Death Do Us Part"
  quest 3924 "Samophlange Manual"
  zone 1454 "Orgrimmar"
  quest 493 "Journey to Hillsbrad Foothills"
  zone 1421 "Silverpine Forest"
  quest 549 "WANTED: Syndicate Personnel"
  quest 498 "The Rescue"
  quest 496 "Elixir of Suffering"
  quest 5361 "Family Tree"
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
version: 11
next: h-12-desolace

step "ACCEPT [Family Tree] from Cliffwatcher Longhorn before leaving Freewind Post" when level >= 32 and quest 5361 is not active and quest 5361 is not completed
  label: cp53_family_departure
  goto "Thousand Needles" 45.65 50.80 radius=20 optional
  accept 5361

step "FLY Freewind Post  to  Orgrimmar (multi-hop) (Thousand Needles 45.0, 49.1)."
  label: book0001
  goto "Thousand Needles" 45 49.1 radius=20 optional
  fly "Orgrimmar"

step "TURN IN [Samophlange Manual] to Rilli Greasygob before departing Orgrimmar." when quest 3924 is active and quest 3924 is complete
  label: cp66_manual_turn
  goto "Orgrimmar" 76.5 24.4 radius=20 optional
  turnin 3924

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
  note: SKIP [Elixir of Agony] (515) on this visit. Chapter 15 picks it up only after acquiring the required Troll’s Blood potion.

step "FLY from Undercity to the Sepulcher to recover Hillsbrad deliveries and the missed Beren’s Peril chain." when (game is forever and level >= 20 and (quest 95884 is not completed or quest 95883 is not completed)) or quest 264 is active or (level >= 19 and ((quest 493 is not active and quest 493 is not completed) or (quest 494 is not active and quest 494 is not completed)))
  label: cp66_delivery_flight
  goto "Undercity" 63.3 48.6 radius=20 optional
  fly "Sepulcher"

step "TURN IN [Until Death Do Us Part] at Yuriv's Tombstone." when zone is "Silverpine Forest" and quest 264 is active
  label: cp66_tombstone
  goto "Silverpine Forest" 44.2 42.7 radius=20 optional
  turnin 264

step "ACCEPT [Journey to Hillsbrad Foothills] from Apothecary Renferrel." when zone is "Silverpine Forest" and level >= 19 and quest 493 is not active and quest 493 is not completed
  label: cp66_delivery493
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 493

step "Collect a Note Scrap from Ravenclaw Drudgers or Guardians at Beren’s Peril." when zone is "Silverpine Forest" and game is forever and level >= 20 and quest 95884 is not completed and quest 95884 is not active and item 271343 < 1
  label: cp68_cp68_note_scrap
  goto "Silverpine Forest" 60.5 72.5 radius=20 optional
  collect 271343 count=1
  > Kill Ravenclaw Drudgers or Ravenclaw Guardians until the scrap drops.

step "USE the Note Scrap to ACCEPT [The Offering Stone]." when zone is "Silverpine Forest" and game is forever and level >= 20 and quest 95884 is not completed and quest 95884 is not active and item 271343 >= 1
  label: cp68_offering
  use 271343
  accept 95884

step "ENTER Beren's Peril cave and turn in at the altar at the far end" when zone is "Silverpine Forest" and game is forever and quest 95884 is active
  label: cp68_offeringturn
  goto "Silverpine Forest" 58.1 69.8 radius=20 optional
  turnin 95884
  note: Enter at 60.5, 72.5 and follow the cave to the stone. Check the lower passage if the arrow points into rock.

step "ACCEPT [The Tortured Soul] from Offering Stone" when zone is "Silverpine Forest" and (game is forever and quest 95883 is not completed and quest 95883 is not active) and quest 95884 is completed
  label: cp68_soul
  goto "Silverpine Forest" 58.1 69.8 radius=20 optional
  accept 95883

step "KILL Ravenclaw Drudgers or Guardians for 1 Tortured Soul" when zone is "Silverpine Forest" and game is forever and quest 95883 is active
  label: cp68_soulkill
  goto "Silverpine Forest" 57.1 70.4 radius=20 optional
  complete 95883
  > Kill Ravenclaw Drudger or Ravenclaw Guardian until you have 1 Tortured Soul.

step "TURN IN [The Tortured Soul] to Offering Stone" when zone is "Silverpine Forest" and (game is forever and quest 95883 is active) and quest 95883 is complete
  label: cp68_soulturn
  goto "Silverpine Forest" 58.1 69.8 radius=20 optional
  turnin 95883
  goto "Silverpine Forest" 60.5 72.5 radius=20 optional
  note: SKIP [The Offering of Blood]: optional elite summon at the altar.

step "ACCEPT [Time To Strike] from Deathstalker Lesh at the Hillsbrad border camp." when zone is "Silverpine Forest" and level >= 19 and quest 494 is not active and quest 494 is not completed
  label: cp66_delivery494
  goto "Hillsbrad Foothills" 20.8 47.4 radius=20 optional
  accept 494

step "Follow the road through Hillsbrad to Tarren Mill." when zone is "Silverpine Forest" or (zone is "Hillsbrad Foothills" and subzone is not "Tarren Mill")
  label: cp66_delivery_road
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20

step "FLY Undercity  to  Tarren Mill (Undercity 63.3, 48.6)." when zone is not "Hillsbrad Foothills"
  label: book0003
  goto "Undercity" 63.3 48.6 radius=20 optional
  fly "Tarren Mill"

step "TURN IN [Journey to Hillsbrad Foothills] to Apothecary Lydon." when quest 493 is active
  label: cp66_delivery493_turn
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 493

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

step "ACCEPT [Regthar Deathgate] from Krusk. [carry to Regthar Deathgate, Barrens  -  Chapter 12]" when level >= 30 and quest 1361 is not completed and quest 1361 is not active
  label: book0010
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  accept 1361

step "SKIP Regthar Deathgate until level 30" when level < 30 and quest 1361 is not active and quest 1361 is not completed
  label: cp53_regthar_low
  note: Requires level 30. Pick up on the final Tarren Mill visit if eligible.

step "TURN IN [Journey to Tarren Mill] to Apothecary Lydon. [IF CARRIED]" when quest 1065 is active
  label: book0008
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 1065

step "ACCEPT [Blood of Innocents] from Apothecary Lydon." when quest 1066 is not completed and quest 1066 is not active and quest 1065 is completed
  label: book0009
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 1066

step "ACCEPT [Elixir of Suffering] from Apothecary Lydon." when level >= 19 and quest 496 is not completed and quest 496 is not active
  label: cp57_late_book0022
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 496

step "ACCEPT [Elixir of Pain] from Apothecary Lydon" when level >= 21 and quest 501 is not completed and quest 501 is not active
  label: painfallback
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 501

step "ACCEPT [Elixir of Agony] from Apothecary Lydon." when quest 509 is not completed and quest 509 is not active and level >= 24
  label: book0007
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 509

step "KILL Gray Bear / Elder Gray Bear / Vicious Gray Bear around (64.9, 27.2) until you have 10 Gray Bear Tongue for [Elixir of Suffering]." when quest 496 is active
  label: cp57_late_book0026
  goto "Hillsbrad Foothills" 64.9 27.2 radius=20 optional
  complete 496 objective=1

step "KILL Forest Moss Creeper around (60.8, 35.7) until you have 1 Creeper Ichor for [Elixir of Suffering]." when quest 496 is active
  label: cp57_late_book0027
  goto "Hillsbrad Foothills" 60.8 35.7 radius=20 optional
  complete 496 objective=2

step "KILL Starving Mountain Lions for 10 Mountain Lion Blood" when quest 501 is active
  label: painblood
  goto "Hillsbrad Foothills" 52.4 35 radius=20 optional
  complete 501

step "TURN IN [Elixir of Suffering] to Apothecary Lydon." when quest 496 is active and quest 496 is complete
  label: cp57_late_book0028
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 496

step "ACCEPT [Elixir of Suffering] from Apothecary Lydon." when quest 499 is not completed and quest 499 is not active and quest 496 is completed
  label: cp57_late_book0029
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 499

step "TURN IN [Elixir of Suffering] to Umpi." when quest 499 is active
  label: cp57_late_book0030
  goto "Hillsbrad Foothills" 61.5 19.2 radius=20 optional
  turnin 499

step "TURN IN [Elixir of Pain] to Apothecary Lydon" when (quest 501 is active) and quest 501 is complete
  label: painfallbackturn
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 501

step "ACCEPT [Elixir of Pain] from Apothecary Lydon" when quest 501 is completed and quest 502 is not completed and quest 502 is not active
  label: painfollow
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 502

step "ACCEPT [The Rescue] from Krusk." when level >= 21 and quest 498 is not completed and quest 498 is not active
  label: cp57_late_book0023
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  accept 498

step "ACCEPT [WANTED: Syndicate Personnel] from WANTED." when level >= 19 and quest 549 is not completed and quest 549 is not active
  label: cp57_late_book0024
  goto "Hillsbrad Foothills" 62.6 20.8 radius=20 optional
  accept 549

step "FREE Tog'thar using the Burnished Gold Key from Jailor Marlgen (79.8, 39.6) for [The Rescue]." when quest 498 is active
  label: cp57_late_book0032
  goto "Hillsbrad Foothills" 79.8 39.6 radius=20 optional
  complete 498 objective=2

step "FREE Drull using the Dull Iron Key from Jailor Eston (75.3, 41.5) for [The Rescue]." when quest 498 is active
  label: cp57_late_book0031
  goto "Hillsbrad Foothills" 75.3 41.5 radius=20 optional
  complete 498 objective=1

step "Syndicate personnel" when (quest 549 is active)
  label: cp57_late_syndicate_combined
  goto "Hillsbrad Foothills" 78.9 42.7 radius=45 optional when quest 549 is active
  complete 549 objective="Syndicate Watchman" when quest 549 is active
  > Kill 10 Syndicate Watchmen
  goto "Hillsbrad Foothills" 66.1 48.0 radius=45 optional when quest 549 is active
  complete 549 objective="Syndicate Rogue" when quest 549 is active
  > Kill 10 Syndicate Rogues
  note: Work on both while traveling along the eastern hills.

step "KILL Syndicate Shadow Mages at Durnholde Keep for 5 Vial of Innocent Blood" when quest 1066 is active
  label: bloodlate
  goto "Hillsbrad Foothills" 76.75 41.87 radius=20 optional
  complete 1066
  > Kill Syndicate Shadow Mage until you have 5 Vial of Innocent Blood.

step "TURN IN [The Rescue] to Krusk." when quest 498 is active and quest 498 is complete
  label: cp57_late_book0033
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  turnin 498

step "TURN IN [WANTED: Syndicate Personnel] to High Executor Darthalia." when (quest 549 is active) and quest 549 is complete
  label: cp57_late_book0036
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 549

step "TURN IN [Blood of Innocents] to Apothecary Lydon." when (quest 1066 is active) and quest 1066 is complete
  label: book0046
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 1066

step "ACCEPT [Return to Thunder Bluff] from Apothecary Lydon. [carry to Thunder Bluff  -  Chapter 12]" when quest 1067 is not completed and quest 1067 is not active and quest 1066 is completed
  label: book0047
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 1067

step "ACCEPT [Elixir of Agony] from Apothecary Lydon after the eastern circuit if newly eligible." when level >= 24 and quest 509 is not completed and quest 509 is not active
  label: cp64_agony_early
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 509

step "Complete Battle of Hillsbrad" when quest 527 is active and quest 527 is not complete
  label: grouped_book0011
  goto "Hillsbrad Foothills" 36.8 39.6 radius=35 optional
  complete 527 objective="Hillsbrad Farmhand"
  > Kill 6 Hillsbrad Farmhands.
  goto "Hillsbrad Foothills" 33.8 46.5 radius=35 optional
  complete 527 objective="Hillsbrad Farmer"
  > Kill 6 Hillsbrad Farmers.
  goto "Hillsbrad Foothills" 35.0 38.6 radius=20 optional
  complete 527 objective="Farmer Getz"
  > Kill 1 Farmer Getz.
  goto "Hillsbrad Foothills" 33.2 34.8 radius=20 optional
  complete 527 objective="Farmer Ray"
  > Kill 1 Farmer Ray.
  note: Avoid the high-level Kirin Tor guards north of the farms.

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

step "ACCEPT [Souvenirs of Death] from Deathguard Samsa" when level >= 20 and quest 527 is completed and quest 546 is not completed and quest 546 is not active
  label: souvenir
  goto "Hillsbrad Foothills" 62.1 19.7 radius=20 optional
  accept 546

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

step "ACCEPT [Souvenirs of Death] from Deathguard Samsa after the peasant rewards if newly eligible." when level >= 20 and quest 527 is completed and quest 546 is not completed and quest 546 is not active
  label: cp64_souvenir_retry
  goto "Hillsbrad Foothills" 62.1 19.7 radius=20 optional
  accept 546

step "Complete Battle of Hillsbrad at the smithy" when quest 529 is active and quest 529 is not complete
  label: grouped_book0023
  goto "Hillsbrad Foothills" 32.1 44.4 radius=20 optional
  complete 529 objective=1
  > Kill 1 Blacksmith Verringtan.
  goto "Hillsbrad Foothills" 32 45.4 radius=20 optional
  complete 529 objective=3
  > Loot 1 Shipment of Iron.
  goto "Hillsbrad Foothills" 31.7 45.5 radius=20 optional
  complete 529 objective=2
  > Kill 4 Hillsbrad Apprentice Blacksmith.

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
  goto "Hillsbrad Foothills" 63.6 53.1 radius=20 optional
  turnin 98094
  note: Search along the patrol south of Tarren Mill, outside Dun Garok.

step "ACCEPT [Valuable Vantages] from Deathstalker Masoj." when game is forever and level >= 19 and quest 98095 is not active and quest 98095 is not completed and quest 98094 is completed
  label: get98095
  goto "Hillsbrad Foothills" 63.6 53.1 radius=20 optional
  accept 98095

step "Use the western vial on the Headland ridge above Hillsbrad." when game is forever and quest 98095 is active and quest 98095 is not complete
  label: do980951
  goto "Alterac Mountains" 39 95 radius=20 optional
  use 279395
  complete 98095 objective=1
  note: Approach from the foothills. The pin uses the Alterac map.

step "Complete Battle of Hillsbrad in the town" when quest 532 is active and quest 532 is not complete
  label: grouped_book0028
  goto "Hillsbrad Foothills" 29.7 41.6 radius=20 optional
  complete 532 objective=1
  > Kill 1 Magistrate Burnside.
  goto "Hillsbrad Foothills" 29.5 41.5 radius=20 optional
  complete 532 objective=4
  > Loot 1 Hillsbrad Town Registry.
  goto "Hillsbrad Foothills" 30.4 42.5 radius=20 optional
  complete 532 objective=2
  > Kill 5 Hillsbrad Councilmen.
  goto "Hillsbrad Foothills" 29.7 41.7 radius=20 optional
  complete 532 objective=3
  > Destroy the Hillsbrad Proclamation.

step "KILL 1 Clerk Horrace Whitesteed around (29.8, 42.4) for [Dangerous!]." when quest 567 is active
  label: book0033
  goto "Hillsbrad Foothills" 29.8 42.4 radius=20 optional
  complete 567 objective=1

step "Finish Souvenirs of Death while fighting the remaining Hillsbrad townsfolk." when quest 546 is active and quest 546 is not complete
  label: cp64_souvenir_finish
  goto "Hillsbrad Foothills" 30.4 42.5 radius=35 optional
  complete 546
  > Kill Hillsbrad Peasant or Hillsbrad Footman until you have 30 Hillsbrad Human Skull.

step "TURN IN [Battle of Hillsbrad] to High Executor Darthalia." when (quest 532 is active) and quest 532 is complete
  label: book0038
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 532

step "TURN IN [Souvenirs of Death] to Deathguard Samsa." when quest 546 is active and quest 546 is complete
  label: cp64_souvenir_turn
  goto "Hillsbrad Foothills" 62.1 19.7 radius=20 optional
  turnin 546

step "ACCEPT [Battle of Hillsbrad] from High Executor Darthalia." when quest 539 is not completed and quest 539 is not active and quest 532 is completed
  label: book0039
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  accept 539

step "KILL 1 Miner Hackett around (31.1, 58.6) for [Dangerous!]." when quest 567 is active
  label: book0035
  goto "Hillsbrad Foothills" 31.1 58.6 radius=20 optional
  complete 567 objective=3

step "Complete Battle of Hillsbrad in Azurelode Mine" when quest 539 is active and quest 539 is not complete
  label: grouped_book0040
  goto "Hillsbrad Foothills" 31.2 56 radius=20 optional
  complete 539 objective=1
  > Kill 1 Foreman Bonds.
  goto "Hillsbrad Foothills" 29.9 55.6 radius=20 optional
  complete 539 objective=2
  > Kill 10 Hillsbrad Miners.

step "TURN IN [Battle of Hillsbrad] to High Executor Darthalia." when (quest 539 is active) and quest 539 is complete
  label: book0042
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 539
  note: SKIP [Battle of Hillsbrad] next stage (541): elite Dun Garok dwarves. Accept manually only with help.

step "ACCEPT [Elixir of Agony] from Apothecary Lydon." when quest 509 is not completed and quest 509 is not active and level >= 24
  label: cp28_late_book0007
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 509

step "Use the northern vial on the plateau overlooking Durnholde." when game is forever and quest 98095 is active and quest 98095 is not complete
  label: do980952
  goto "Hillsbrad Foothills" 72 30 radius=20 optional
  use 279395
  complete 98095 objective=2

step "Use the Apothecary Vials on the southern hill above Dun Garok." when game is forever and quest 98095 is active and quest 98095 is not complete
  label: do980953
  goto "Hillsbrad Foothills" 74 73 radius=20 optional
  use 279395
  complete 98095 objective=3
  note: Stay outside the elite camp.

step "LOOT 6 Mudsnout Blossoms from Mudsnout Blossom around (63.5, 62.5) for [Elixir of Agony]." when quest 509 is active
  label: book0032
  goto "Hillsbrad Foothills" 63.5 62.5 radius=20 optional
  complete 509
  > LOOT 6 Mudsnout Blossoms from Mudsnout Blossom

step "TURN IN [Valuable Vantages] to Deathstalker Masoj." when game is forever and quest 98095 is active and quest 98095 is complete
  label: give98095
  goto "Hillsbrad Foothills" 63.6 53.1 radius=20 optional
  turnin 98095

step "HEARTH to Tarren Mill if it remains your home and is ready; otherwise return by road"
  label: tmhearth
  goto "Hillsbrad Foothills" 62.8 19 radius=20

step "TURN IN [Elixir of Agony] to Apothecary Lydon." when (quest 509 is active) and quest 509 is complete
  label: book0043
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 509

step "ACCEPT [Elixir of Agony] from Apothecary Lydon. [carry to Undercity]" when quest 513 is not completed and quest 513 is not active and quest 509 is completed
  label: book0044
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 513
  note: Carry for next Undercity visit; subsequent collection is scheduled in Chapter 15.

step "TURN IN [Dangerous!] to High Executor Darthalia." when (quest 567 is active) and quest 567 is complete
  label: book0045
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 567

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
  accept 676

step "ACCEPT [Regthar Deathgate] from Krusk before leaving Tarren Mill" when level >= 30 and quest 1361 is not active and quest 1361 is not completed
  label: cp53_regthar_departure
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  accept 1361

step "Follow the road through Thoradin's Wall into Arathi Highlands" when zone is not "Arathi Highlands"
  label: cp28_arathi_enter
  enter "Arathi Highlands"

step "KILL 8 Boulderfist Ogres and 10 Boulderfist Enforcers at Boulderfist Hall" when quest 676 is active
  label: hammerkill
  goto "Arathi Highlands" 32.9 50.3 radius=20 optional
  complete 676 objective=1
  > Kill 8 Boulderfist Ogres
  goto "Arathi Highlands" 33 46.6 radius=20 optional
  complete 676 objective=2
  > Kill 10 Boulderfist Enforcers

step "GO TO East through Thoradin's Wall into Arathi, then east to Hammerfall (Arathi Highlands 73.0, 33.0)."
  label: book0049
  goto "Arathi Highlands" 73 33 radius=20

step "TAKE FP Urda, Hammerfall (Arathi Highlands 73.1, 32.6)."
  label: book0050
  goto "Arathi Highlands" 73.1 32.6 radius=20 optional
  taxi "Hammerfall"

step "TURN IN [The Hammer May Fall] to Drum Fel" when (quest 676 is active) and quest 676 is complete
  label: hammerturn
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  turnin 676

step "ACCEPT [Call to Arms] from Drum Fel" when level >= 30 and quest 676 is completed and quest 677 is not completed and quest 677 is not active
  label: arms
  goto "Arathi Highlands" 74.2 33.9 radius=20 optional
  accept 677

step "ACCEPT [Hammerfall] from Gor'mul." when quest 655 is not completed and quest 655 is not active and level >= 29
  label: book0051
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  accept 655

step "TURN IN [Hammerfall] to Tor'gan." when quest 655 is active
  label: book0052
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 655

step "ACCEPT [Raising Spirits] from Tor'gan." when quest 672 is not completed and quest 672 is not active and quest 655 is completed and level >= 29
  label: book0053
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 672

step "ACCEPT [Foul Magics] from Tor'gan." when quest 671 is not completed and quest 671 is not active and level >= 30
  label: book0054
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 671

step "KILL Highland Striders and Thrashers east/southwest of Hammerfall until 10 Highland Raptor Eyes drop" when quest 672 is active
  label: book0056
  goto "Arathi Highlands" 67.6 36.1 radius=35 optional
  note: Use the nearby normal Highland Striders west of Hammerfall; other documented spawns are at 64.2,43.9 and 61.4,41.0. No need to cross the zone.
  complete 672

step "KILL Syndicate Highwaymen, Mercenaries and Pathstalkers at Northfold Manor for 10 Bloodstone Amulets" when quest 671 is active
  label: book0055
  goto "Arathi Highlands" 32.2 31.9 radius=20 optional
  complete 671

step "TURN IN [Foul Magics] to Tor'gan." when (quest 671 is active) and quest 671 is complete
  label: book0057
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 671

step "TURN IN [Raising Spirits] to Tor'gan." when (quest 672 is active) and quest 672 is complete
  label: book0058
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 672

step "ACCEPT [Raising Spirits] from Tor'gan." when quest 674 is not completed and quest 674 is not active and quest 672 is completed and level >= 29
  label: book0059
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 674

step "TURN IN [Raising Spirits] to Gor'mul." when quest 674 is active
  label: book0060
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  turnin 674

step "ACCEPT [Raising Spirits] from Gor'mul." when quest 675 is not completed and quest 675 is not active and quest 674 is completed and level >= 29
  label: book0061
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  accept 675

step "TURN IN [Raising Spirits] to Tor'gan." when quest 675 is active
  label: book0062
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 675

step "ACCEPT [Guile of the Raptor] from Tor'gan." when quest 701 is not completed and quest 701 is not active and quest 675 is completed and level >= 29
  label: book0063
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 701
  note: If raptors are unsafe, retain Guile of the Raptor for the complete Chapter 15 recovery.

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

step "KILL Highland Fleshstalker around (Arathi Highlands 51.9, 67.1) until you have 12 Raptor Heart for [Guile of the Raptor]." when quest 701 is active
  label: book0064
  goto "Arathi Highlands" 50.4 67.5 radius=20 optional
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

step "ACCEPT [Guile of the Raptor] from Tor'gan." when quest 702 is not completed and quest 702 is not active and quest 701 is completed and level >= 29
  label: book0066
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  accept 702

step "TURN IN [Guile of the Raptor] to Gor'mul." when quest 702 is active
  label: book0067
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  turnin 702

step "ACCEPT [Guile of the Raptor] from Gor'mul." when quest 847 is not completed and quest 847 is not active and quest 702 is completed and level >= 29
  label: book0068
  goto "Arathi Highlands" 72.6 33.9 radius=20 optional
  accept 847

step "TURN IN [Guile of the Raptor] to Tor'gan." when quest 847 is active
  label: book0069
  goto "Arathi Highlands" 74.7 36.3 radius=20 optional
  turnin 847

]])
