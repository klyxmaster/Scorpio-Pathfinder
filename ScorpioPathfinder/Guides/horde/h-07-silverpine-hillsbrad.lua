ScorpioPathfinder.LoadBundled([[
format 2
names
  item 271343 "Note Scrap"
  quest 446 "Thule Ravenclaw"
  quest 448 "Report to Hadrec"
  quest 450 "A Recipe For Death"
  quest 527 "Battle of Hillsbrad"
  quest 528 "Battle of Hillsbrad"
  quest 546 "Souvenirs of Death"
  zone 1420 "Tirisfal Glades"
  zone 1421 "Silverpine Forest"
  zone 1424 "Hillsbrad Foothills"
  zone 1458 "Undercity"
  quest 440 "The Engraved Ring"
  quest 441 "Raleigh and the Undercity"
  quest 444 "Rot Hide Origins"
  quest 447 "A Recipe For Death"
  quest 480 "The Weaver"
  quest 491 "Wand to Bethor"
  quest 493 "Journey to Hillsbrad Foothills"
  quest 494 "Time To Strike"
  quest 496 "Elixir of Suffering"
  quest 498 "The Rescue"
  quest 499 "Elixir of Suffering"
  quest 501 "Elixir of Pain"
  quest 502 "Elixir of Pain"
  quest 516 "Beren's Peril"
  quest 530 "A Husband's Revenge"
  quest 549 "WANTED: Syndicate Personnel"
  quest 1066 "Blood of Innocents"
  quest 1358 "Sample for Helbrim"
  quest 1359 "Zinge's Delivery"
  quest 95883 "The Tortured Soul"
  quest 95884 "The Offering Stone"
  quest 95885 "The Offering of Blood"

guide h-07-silverpine-hillsbrad
title: Chapter 07: Silverpine Forest to Hillsbrad Foothills (19-23)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 19-23
version: 10
next: h-08-barrens-stonetalon

step "FLY from the Sepulcher to Undercity, then exit to Brill before doing the city turn-ins"
  label: book0008
  goto "Silverpine Forest" 45.6 42.6 radius=20 optional
  fly "Undercity"

step "TRAVEL to Brill town hall" when quest 440 is active
  label: brill
  goto "Tirisfal Glades" 61.3 50.8 radius=20

step "TURN IN [The Engraved Ring] to Magistrate Sevren. [Engraved Ring  -  Brill]" when quest 440 is active
  label: book0013
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  turnin 440

step "ACCEPT [Raleigh and the Undercity] from Magistrate Sevren." when quest 441 is not completed and quest 441 is not active and quest 440 is completed
  label: book0014
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  accept 441

step "TURN IN [Raleigh and the Undercity] to Raleigh Andrean." when quest 441 is active
  label: book0015
  goto "Undercity" 62 42.7 radius=20 optional
  turnin 441

step "ACCEPT [A Husband's Revenge] from Raleigh Andrean" when quest 530 is not completed and quest 530 is not active and quest 441 is completed
  label: revengeaccept
  goto "Undercity" 62 42.7 radius=20 optional
  accept 530

step "TURN IN [Rot Hide Origins] to Bethor Iceshard. [Rot Hide Origins]" when quest 444 is active
  label: book0009
  goto "Undercity" 84.1 17.4 radius=20 optional
  turnin 444

step "ACCEPT [Thule Ravenclaw]" when quest 446 is not completed and quest 446 is not active and quest 444 is completed and level >= 10
  label: cp26_thule_accept
  goto "Undercity" 84.1 17.4 radius=20 optional
  accept 446

step "TURN IN [Wand to Bethor] to Bethor Iceshard" when quest 491 is active
  label: wandturn
  goto "Undercity" 84.1 17.4 radius=20 optional
  turnin 491

step "TURN IN [Zinge's Delivery] to Apothecary Zinge. [IF CARRIED]" when quest 1359 is active
  label: book0010
  goto "Undercity" 50.1 68 radius=20 optional
  turnin 1359

step "ACCEPT [Sample for Helbrim] from Apothecary Zinge. [OPTIONAL  -  delivery to the Crossroads]" when quest 1358 is not completed and quest 1358 is not active and quest 1359 is completed
  label: book0011
  goto "Undercity" 50.1 68 radius=20 optional
  accept 1358

step "TURN IN [A Recipe For Death] to Master Apothecary Faranell. [IF COMPLETED]" when quest 447 is active and quest 447 is complete
  label: book0012
  goto "Undercity" 48.8 69.3 radius=20 optional
  turnin 447

step "ACCEPT [A Recipe For Death]" when quest 450 is not completed and quest 450 is not active and quest 447 is completed and level >= 9
  label: cp26_recipe450_accept
  goto "Undercity" 48.8 69.3 radius=20 optional
  accept 450

step "FLY Undercity  to  the Sepulcher (Undercity 63.3, 48.6)."
  label: book0016
  goto "Undercity" 63.3 48.6 radius=20 optional
  fly "Sepulcher"

step "TURN IN [Thule Ravenclaw]" when quest 446 is active
  label: cp26_thule_turn
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  turnin 446

step "ACCEPT [Report to Hadrec]" when quest 448 is not completed and quest 448 is not active and quest 446 is completed and level >= 10
  label: cp26_report_accept
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 448

step "TURN IN [Report to Hadrec]" when quest 448 is active
  label: cp26_report_turn
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  turnin 448

step "ACCEPT [Beren's Peril] from Shadow Priest Allister." when quest 516 is not completed and quest 516 is not active and level >= 16
  label: book0001
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  accept 516

step "ACCEPT [The Weaver] from Shadow Priest Allister. [after Ambermill Investigations]" when quest 480 is not completed and quest 480 is not active and quest 479 is completed
  label: book0005
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  accept 480

step "KILL Archmage Ataeric in Ambermill and loot his Staff" when quest 480 is active
  label: book0006
  goto "Silverpine Forest" 63.4 64.3 radius=20 optional
  complete 480
  > Kill Archmage Ataeric and loot 1 Ataeric's Staff.

step "Beren's Peril" when (quest 516 is active)
  label: beren_combined
  goto "Silverpine Forest" 60.3 74.0 radius=45 optional when quest 516 is active
  complete 516 objective="Ravenclaw Drudger" when quest 516 is active
  > Kill 6 Ravenclaw Drudgers
  goto "Silverpine Forest" 57.1 71.0 radius=45 optional when quest 516 is active
  complete 516 objective="Ravenclaw Guardian" when quest 516 is active
  > Kill 6 Ravenclaw Guardians

step "Collect a Note Scrap from Ravenclaw Drudgers or Guardians at Beren’s Peril." when game is forever and level >= 20 and quest 95884 is not completed and quest 95884 is not active and item 271343 < 1
  label: cp68_note_scrap
  goto "Silverpine Forest" 60.5 72.5 radius=20 optional
  collect 271343 count=1
  > Kill Ravenclaw Drudgers or Ravenclaw Guardians until the scrap drops.

step "USE the Note Scrap to ACCEPT [The Offering Stone]." when game is forever and level >= 20 and quest 95884 is not completed and quest 95884 is not active and item 271343 >= 1
  label: offering
  use 271343
  accept 95884

step "ENTER Beren's Peril cave and turn in at the altar at the far end" when game is forever and quest 95884 is active
  label: offeringturn
  goto "Silverpine Forest" 58.1 69.8 radius=20 optional
  turnin 95884
  note: Enter at 60.5, 72.5 and follow the cave to the stone. Check the lower passage if the arrow points into rock.

step "ACCEPT [The Tortured Soul] from Offering Stone" when (game is forever and quest 95883 is not completed and quest 95883 is not active) and quest 95884 is completed
  label: soul
  goto "Silverpine Forest" 58.1 69.8 radius=20 optional
  accept 95883

step "KILL Ravenclaw Drudgers or Guardians for 1 Tortured Soul" when game is forever and quest 95883 is active
  label: soulkill
  goto "Silverpine Forest" 57.1 70.4 radius=20 optional
  complete 95883
  > Kill Ravenclaw Drudger or Ravenclaw Guardian until you have 1 Tortured Soul.

step "TURN IN [The Tortured Soul] to Offering Stone" when (game is forever and quest 95883 is active) and quest 95883 is complete
  label: soulturn
  goto "Silverpine Forest" 58.1 69.8 radius=20 optional
  turnin 95883
  note: SKIP [The Offering of Blood]: optional elite summon at the altar.

step "USE the Tortured Soul beside the altar and defeat the summoned elite only if safe" when (game is forever and quest 95885 is active) and game is forever and quest 95885 is active and quest 95885 is not complete
  label: bloodoffkill
  goto "Silverpine Forest" 58.1 69.8 radius=20
  optional
  complete 95885

step "TURN IN [The Offering of Blood] to Offering Stone" when (game is forever and quest 95885 is active and quest 95885 is complete) and quest 95885 is complete
  label: bloodoffturn
  goto "Silverpine Forest" 58.1 69.8 radius=20 optional
  optional
  turnin 95885

step "COLLECT Berard's Journal from Berard's Bookshelf inside the Pyrewood Village inn" when quest 450 is active and quest 450 is not complete
  label: cp26_recipe450_complete
  goto "Silverpine Forest" 43 73.2 radius=20 optional
  complete 450
  note: Avoid elite patrols and wait for a safe approach; no dungeon entrance required.

step "KILL Valdred Moray near the Greymane Wall and loot his hand" when quest 530 is active
  label: revengekill
  goto "Silverpine Forest" 47 82 radius=20 optional
  complete 530
  > Kill Valdred Moray and loot 1 Valdred's Hands.

step "TURN IN [Beren's Peril] to Shadow Priest Allister." when (quest 516 is active) and quest 516 is complete
  label: book0004
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  turnin 516

step "TURN IN [The Weaver] to Shadow Priest Allister." when (quest 480 is active) and quest 480 is complete
  label: book0007
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  turnin 480

step "TURN IN [A Recipe For Death]" when quest 450 is active and quest 450 is complete
  label: cp26_recipe450_turn
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  turnin 450

step "ACCEPT [Journey to Hillsbrad Foothills] from Apothecary Renferrel" when level >= 19 and quest 493 is not completed and quest 493 is not active
  label: journeypick
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 493

step "ACCEPT [Time To Strike] from Deathstalker Lesh. [from the Silverpine/Hillsbrad border camp if not offered in Tarren Mill]" when quest 494 is not completed and quest 494 is not active and level >= 19
  label: book0021
  goto "Hillsbrad Foothills" 20.8 47.4 radius=20 optional
  accept 494

step "GO TO South through Silverpine and the Greymane Wall road into Hillsbrad to Tarren Mill (62.0, 20.0)."
  label: book0017
  goto "Hillsbrad Foothills" 62 20 radius=20

step "TAKE FP Zarise, Tarren Mill (60.2, 18.8)."
  label: book0018
  goto "Hillsbrad Foothills" 60.2 18.8 radius=20 optional
  taxi "Tarren Mill"

step "SET HEARTH Make Tarren Mill your home with Innkeeper Shay (62.8, 19.0)."
  label: book0019
  goto "Hillsbrad Foothills" 62.8 19 radius=20
  hearth set="Tarren Mill"
  note: If level 18, complete the eligible Syndicate hunt first to unlock the level-19 quests. SKIP Elixir of Suffering below level 19 and The Rescue below level 21 (level-24 jailors). The Chapter 11 return handles any missing pickups and the complete chains.

step "TURN IN [Journey to Hillsbrad Foothills] to Apothecary Lydon." when quest 493 is active
  label: book0020
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 493

step "ACCEPT [WANTED: Syndicate Personnel] from the notice board if you arrive at level 18." when game is forever and level >= 18 and level < 19 and quest 549 is not completed and quest 549 is not active
  label: cp85_early_549_accept
  goto "Hillsbrad Foothills" 62.6 20.8 radius=20 optional
  accept 549
  note: Verified minimum is level 17. This early circuit is for level 18; avoid higher-level jailors and elites.

step "Complete the Syndicate personnel hunt before accepting the level-19 Hillsbrad quests." when game is forever and quest 549 is active and quest 549 is not complete and level < 19
  label: cp85_early_549_obj
  goto "Hillsbrad Foothills" 78.9 42.7 radius=20 optional
  complete 549 objective="Syndicate Watchman"
  > KILL 10 Syndicate Watchmen.
  goto "Hillsbrad Foothills" 66.1 48.0 radius=20 optional
  complete 549 objective="Syndicate Rogue"
  > KILL 10 Syndicate Rogues.
  note: Choose isolated normal level-20 Watchmen and level-21 Rogues. Avoid the jailors and any grouped or elite targets.

step "TURN IN [WANTED: Syndicate Personnel] to High Executor Darthalia before the level-19 pickups." when game is forever and quest 549 is active and quest 549 is complete
  label: cp85_early_549_turn
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 549

step "ACCEPT [Elixir of Suffering] from Apothecary Lydon." when level >= 19 and quest 496 is not completed and quest 496 is not active
  label: book0022
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 496

step "ACCEPT Blood of Innocents if offered; requires the Forsaken Aid chain" when quest 1066 is not completed and quest 1066 is not active and quest 1065 is completed
  label: bloodaccept
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  optional
  accept 1066

step "TURN IN [Time To Strike] to High Executor Darthalia" when quest 494 is active
  label: strike
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 494

step "ACCEPT [Battle of Hillsbrad]" when quest 527 is not completed and quest 527 is not active and level >= 19
  label: cp26_battle_accept
  goto "Hillsbrad Foothills" 62.3 20.4 radius=20 optional
  accept 527

step "ACCEPT [The Rescue] from Krusk." when level >= 21 and quest 498 is not completed and quest 498 is not active
  label: book0023
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  accept 498

step "ACCEPT [WANTED: Syndicate Personnel] from WANTED." when level >= 19 and quest 549 is not completed and quest 549 is not active
  label: book0024
  goto "Hillsbrad Foothills" 62.6 20.8 radius=20 optional
  accept 549

step "ACCEPT [Elixir of Pain] from Apothecary Lydon" when level >= 21 and quest 501 is not completed and quest 501 is not active
  label: book0025
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 501

step "KILL Gray Bear / Elder Gray Bear / Vicious Gray Bear around (64.9, 27.2) until you have 10 Gray Bear Tongue for [Elixir of Suffering]." when quest 496 is active
  label: book0026
  goto "Hillsbrad Foothills" 64.9 27.2 radius=20 optional
  complete 496 objective=1

step "KILL Forest Moss Creeper around (60.8, 35.7) until you have 1 Creeper Ichor for [Elixir of Suffering]." when quest 496 is active
  label: book0027
  goto "Hillsbrad Foothills" 60.8 35.7 radius=20 optional
  complete 496 objective=2

step "KILL Starving Mountain Lions for 10 Mountain Lion Blood" when quest 501 is active
  label: book0037
  goto "Hillsbrad Foothills" 54.3 39.6 radius=20 optional
  complete 501

step "KILL 6 Hillsbrad Farmers, 6 Hillsbrad Farmhands, Farmer Ray and Farmer Getz" when quest 527 is active and quest 527 is not complete
  label: cp26_battle_hunt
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
  note: Avoid the high-level Kirin Tor guards north of the farms. Chapter 11 retains a full recovery circuit.

step "TURN IN [Battle of Hillsbrad]" when quest 527 is active and quest 527 is complete
  label: cp26_battle_turn
  goto "Hillsbrad Foothills" 62.3 20.4 radius=20 optional
  turnin 527

step "ACCEPT [Battle of Hillsbrad]" when quest 528 is not completed and quest 528 is not active and quest 527 is completed and level >= 19
  label: cp26_battle_next
  goto "Hillsbrad Foothills" 62.3 20.4 radius=20 optional
  accept 528

step "ACCEPT [Souvenirs of Death]" when quest 546 is not completed and quest 546 is not active and quest 527 is completed and level >= 20
  label: cp26_souvenir
  goto "Hillsbrad Foothills" 62.1 19.7 radius=20 optional
  accept 546

step "TURN IN [Elixir of Suffering] to Apothecary Lydon." when quest 496 is active and quest 496 is complete
  label: book0028
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 496

step "TURN IN [Elixir of Pain] to Apothecary Lydon." when (quest 501 is active) and quest 501 is complete
  label: book0038
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 501

step "ACCEPT [Elixir of Pain] from Apothecary Lydon; carry for the next Hillsbrad visit" when quest 501 is completed and quest 502 is not completed and quest 502 is not active
  label: book0039
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 502

step "ACCEPT [Elixir of Suffering] from Apothecary Lydon." when quest 499 is not completed and quest 499 is not active and quest 496 is completed
  label: book0029
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 499

step "TURN IN [Elixir of Suffering] to Umpi." when quest 499 is active
  label: book0030
  goto "Hillsbrad Foothills" 61.5 19.2 radius=20 optional
  turnin 499

step "ACCEPT [Elixir of Pain] if newly eligible after the first wildlife circuit" when level >= 21 and quest 501 is not completed and quest 501 is not active
  label: pain_recovery
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  accept 501
  note: If not completed during this visit, Chapter 11 handles the remaining hunt.

step "FREE Tog'thar using the Burnished Gold Key from Jailor Marlgen (79.8, 39.6) for [The Rescue]." when quest 498 is active
  label: book0032
  goto "Hillsbrad Foothills" 79.8 39.6 radius=20 optional
  complete 498 objective=2

step "FREE Drull using the Dull Iron Key from Jailor Eston (75.3, 41.5) for [The Rescue]." when quest 498 is active
  label: book0031
  goto "Hillsbrad Foothills" 75.3 41.5 radius=20 optional
  complete 498 objective=1

step "Syndicate personnel" when (quest 549 is active)
  label: syndicate_combined
  goto "Hillsbrad Foothills" 78.9 42.7 radius=45 optional when quest 549 is active
  complete 549 objective="Syndicate Watchman" when quest 549 is active
  > Kill 10 Syndicate Watchmen
  goto "Hillsbrad Foothills" 66.1 48.0 radius=45 optional when quest 549 is active
  complete 549 objective="Syndicate Rogue" when quest 549 is active
  > Kill 10 Syndicate Rogues
  note: Work on both while traveling along the eastern hills.

step "RETURN to Tarren Mill; use hearthstone manually if ready, otherwise walk north"
  label: hearth7
  goto "Hillsbrad Foothills" 62.8 19 radius=20

step "TURN IN [The Rescue] to Krusk." when quest 498 is active and quest 498 is complete
  label: book0033
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  turnin 498

step "TURN IN [WANTED: Syndicate Personnel] to High Executor Darthalia." when (quest 549 is active) and quest 549 is complete
  label: book0036
  goto "Hillsbrad Foothills" 62.3 20.3 radius=20 optional
  turnin 549

step "FLY Tarren Mill to Undercity for the zeppelin handoff"
  label: ucfly
  goto "Hillsbrad Foothills" 60.2 18.8 radius=20 optional
  fly "Undercity"

step "TURN IN [A Husband's Revenge] to Raleigh Andrean" when (quest 530 is active) and quest 530 is complete
  label: revengefinish
  goto "Undercity" 62 42.7 radius=20 optional
  turnin 530
]])
