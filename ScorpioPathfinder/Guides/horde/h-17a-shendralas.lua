ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1362 "The Kolkar of Desolace"
  quest 1361 "Regthar Deathgate"
  item 15874 "Soft-shelled Clam"
  item 258661 "Uthek's Draenethyst Staff"
  item 271882 "Pile of Pylon Parts"
  quest 5386 "Catch of the Day"
  quest 5501 "Bone Collector"
  quest 6142 "Clam Bait"
  quest 6143 "Other Fish to Fry"
  quest 5741 "Sceptre of Light"
  quest 6027 "Book of the Ancients"
  quest 1482 "The Corrupter"
  quest 1365 "Khan Dez'hepah"
  quest 1366 "Centaur Bounty"
  item 257685 "Totem Tote"
  quest 6134 "Ghost-o-plasm Round Up"
  zone 1443 "Desolace"
  zone 2652 "Shen'dralas"
  zone 1413 "The Barrens"
  zone 1434 "Stranglethorn Vale"
  zone 1435 "Swamp of Sorrows"
  quest 1373 "Ongeku"
  quest 93034 "Valley of Bones"
  quest 1374 "Khan Jehn"
  quest 93225 "Carved Centaur Totems"
  quest 94873 "Buying Friendship: Gelkis"
  quest 92812 "Economic Warfare"
  quest 93062 "Bone Burying"
  quest 93128 "Khan Jehn"
  quest 93035 "Ravaging Ravagers"
  quest 93037 "Outing Outcasts"
  quest 93644 "Tattered Journal"
  quest 93041 "Facing the Truth"
  quest 92914 "Strange Pylons"
  quest 96010 "Fragments of the Pylons"
  quest 93044 "A Cleansing Cry"
  quest 93045 "Test Your Theory"
  quest 93058 "Saving Our Own"
  quest 96018 "Powering the Pylons"
  quest 93122 "Checking Things Out"
  quest 93016 "A Brief History Lesson"
  quest 93394 "Meeting the Magister"
  quest 99257 "A Heart of Crystal"
  quest 93450 "Phantasmal Problems"
  quest 93546 "Spectral Iron Ore"
  quest 93341 "Forlorn Gardens"
  quest 93362 "What They've Done to My Peonies"
  quest 93594 "Word of the Woods"
  quest 93601 "Passing the Blame"
  quest 93125 "Going Home"
  quest 96060 "Tempered Expectations"
  quest 93568 "Partially Digested Collar"
  item 254432 "Carved Centaur Totem"
  item 255875 "Necromantic Garb"
  item 260347 "Tattered Journal"
  item 259461 "Partially Digested Collar"
  item 255656 "Pylon Shard"
  quest 93464 "The Visiting Mage"
  quest 93465 "Notes on Draenethyst"
  quest 93678 "Abridged Notes on Draenethyst"

guide h-17a-shendralas
title: Chapter 17a: Shen'dralas (44-47)
group: Scorpio Leveling
games: forever
faction: horde
levels: 44-47
version: 10
next: h-18-tanaris

step "FLY Stonard to Booty Bay." when zone is "Swamp of Sorrows"
  label: shdh_fly_bb
  note: QUEST LOG: this chapter adds up to about 7 quests at once. Keep about 7 slots free. Chapter 17 ends at the Stonard flight master.
  goto "Swamp of Sorrows" 46.0 54.0 radius=20
  fly "Booty Bay"

step "BOARD the Booty Bay boat to Ratchet." when zone is "Stranglethorn Vale"
  label: shdh_boat
  goto "Stranglethorn Vale" 25.8 73.1 radius=20
  note: Walk down to the Booty Bay pier and wait there for the boat to Ratchet (the same boat Chapter 18 starts with).

step "ARRIVE at Ratchet by boat and walk up to the flight master." when zone is not "Shen'dralas" and zone is not "Desolace"
  label: shdh_boat_arrive
  requires: shdh_boat
  goto "The Barrens" 63.1 37.2 radius=40

step "FLY Ratchet to the Crossroads for Regthar Deathgate." when game is forever and zone is "The Barrens" and quest 1361 is active
  label: cp100_regthar_crossroads
  goto "The Barrens" 63.1 37.2 radius=20 optional
  fly "Crossroads"

step "TURN IN [Regthar Deathgate] to Regthar Deathgate." when game is forever and quest 1361 is active
  label: cp100_regthar_turn
  requires: cp100_regthar_crossroads
  goto "The Barrens" 45.3 28.4 radius=20 optional
  turnin 1361

step "ACCEPT [The Kolkar of Desolace] from Regthar Deathgate." when game is forever and level >= 30 and zone is "The Barrens" and quest 1361 is completed and quest 1362 is not active and quest 1362 is not completed
  label: cp100_kolkar_accept
  requires: cp100_regthar_crossroads
  goto "The Barrens" 45.3 28.4 radius=20 optional
  accept 1362

step "FLY from the Crossroads to Shadowprey Village." when game is forever and zone is "The Barrens"
  label: cp100_regthar_shadowprey
  requires: cp100_regthar_crossroads
  goto "The Barrens" 51.5 30.3 radius=20 optional
  fly "Shadowprey Village"

step "FLY Ratchet to Shadowprey Village." when zone is "The Barrens"
  label: shdh_fly_in
  goto "The Barrens" 63.1 37.2 radius=20 optional
  fly "Shadowprey Village"
  note: Shadowprey Village was learned in Chapter 12.

step "ARRIVE at Shadowprey Village." when zone is not "Shen'dralas"
  label: shdh_arrive
  goto "Desolace" 21.6 74.0 radius=20

step "ACCEPT [Catch of the Day] from Nataka Longhorn." when zone is "Desolace" and level >= 32 and quest 5386 is not completed and quest 5386 is not active
  label: cp76_final_book0064
  goto "Desolace" 55.4 55.8 radius=20 optional
  accept 5386

step "ACCEPT [Bone Collector] from Bibbly F'utzbuckle." when zone is "Desolace" and level >= 33 and quest 5501 is not completed and quest 5501 is not active
  label: cp76_final_book0033
  goto "Desolace" 62.3 39 radius=20 optional
  accept 5501

step "ACCEPT [Clam Bait] from Mai'Lahii." when zone is "Desolace" and level >= 31 and quest 6142 is not completed and quest 6142 is not active
  label: cp76_final_book0061
  goto "Desolace" 22.6 72 radius=20 optional
  accept 6142

step "ACCEPT [Other Fish to Fry ] from Drulzegar Skraghook." when zone is "Desolace" and level >= 32 and quest 6143 is not completed and quest 6143 is not active
  label: cp76_final_book0062
  goto "Desolace" 23.3 72.9 radius=20 optional
  accept 6143

step "Collect ten Kodo Bones if the later pickup is active" when zone is "Desolace" and quest 5501 is active and quest 5501 is not complete
  label: cp76_final_cp76_late_bones
  goto "Desolace" 51.9 59.5 radius=20 optional
  complete 5501
  > LOOT 10 Kodo Bone from Kodo Bones.

step "TURN IN [Bone Collector] to Bibbly F'utzbuckle." when zone is "Desolace" and (quest 5501 is active) and quest 5501 is complete
  label: cp76_final_cp76_late_bones_reward
  goto "Desolace" 62.3 39 radius=20 optional
  turnin 5501

step "COLLECT 10 shellfish from traps offshore Shadowprey Village; trade five at a time with Jinar'Zillen for two Bloodbelly Fish" when zone is "Desolace" and quest 5386 is active
  label: cp76_final_cp76_late_fish
  goto "Desolace" 23 78 radius=20 optional
  complete 5386

step "Clam Bait and nearby quests" when zone is "Desolace" and (quest 6142 is active and quest 6142 is not complete) or (quest 6143 is active and quest 6143 is not complete) or (quest 1482 is active and quest 1482 is not complete)
  label: cp76_final_cp76_late_naga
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

step "TURN IN [Clam Bait] to Mai'Lahii." when zone is "Desolace" and (quest 6142 is active) and quest 6142 is complete
  label: cp76_final_book0073
  goto "Desolace" 22.6 72 radius=20 optional
  turnin 6142

step "TURN IN [Other Fish to Fry ] to Drulzegar Skraghook." when zone is "Desolace" and (quest 6143 is active) and quest 6143 is complete
  label: cp76_final_book0074
  goto "Desolace" 23.3 72.9 radius=20 optional
  turnin 6143

step "TURN IN [Catch of the Day] to Nataka Longhorn." when zone is "Desolace" and (quest 5386 is active) and quest 5386 is complete
  label: cp76_final_book0076
  goto "Desolace" 55.4 55.8 radius=20 optional
  turnin 5386

step "ACCEPT [Book of the Ancients] from Azore Aldamort." when zone is "Desolace" and level >= 34 and quest 6027 is not completed and quest 6027 is not active and quest 5741 is completed
  label: cp76_final_book0095
  goto "Desolace" 38.9 27.2 radius=20 optional
  accept 6027

step "USE the Gem of the Serpent at the Serpent Statue on Ranazjar Isle to summon Lord Kragaru; defeat him and loot the Book of the Ancients" when zone is "Desolace" and quest 6027 is active
  label: cp76_final_book0096
  goto "Desolace" 28 6 radius=20 optional
  use 15766
  complete 6027

step "TURN IN [Book of the Ancients] to Azore Aldamort." when zone is "Desolace" and (quest 6027 is active) and quest 6027 is complete
  label: cp76_final_book0097
  goto "Desolace" 38.9 27.2 radius=20 optional
  turnin 6027

step "TURN IN [The Kolkar of Desolace] to Felgur Twocuts." when game is forever and zone is "Desolace" and quest 1362 is active
  label: cp100_kolkar_turn
  goto "Desolace" 56.2 59.6 radius=20 optional
  turnin 1362

step "ACCEPT [Khan Dez'hepah] from Felgur Twocuts." when game is forever and zone is "Desolace" and level >= 31 and quest 1362 is completed and quest 1365 is not active and quest 1365 is not completed
  label: cp100_khan_accept
  goto "Desolace" 56.2 59.6 radius=20 optional
  accept 1365

step "Finish Khan Dez'hepah once level 31 is earned" when zone is "Desolace" and level >= 31 and quest 1365 is active and quest 1365 is not complete
  label: cp76_final_cp76_khan_late
  goto "Desolace" 73 47 radius=20 optional
  complete 1365
  > Kill Khan Dez'hepah and loot his head.
  note: Level 35 normal named mob; pull alone.

step "TURN IN [Khan Dez'hepah] to Felgur Twocuts." when zone is "Desolace" and (quest 1365 is active) and quest 1365 is complete
  label: cp76_final_book0052
  goto "Desolace" 56.2 59.6 radius=20 optional
  turnin 1365

step "ACCEPT [Centaur Bounty] from Felgur Twocuts." when zone is "Desolace" and quest 1366 is not completed and quest 1366 is not active and quest 1365 is completed and level >= 30
  label: cp76_final_spf12_1366_accept
  goto "Desolace" 56.2 59.6 radius=20 optional
  accept 1366

step "Finish Centaur Bounty at Kolkar Village if the earlier centaur hunts did not finish it." when zone is "Desolace" and quest 1366 is active and quest 1366 is not complete
  label: cp76_final_cp64_centaur_bounty_finish
  goto "Desolace" 69.3 42.5 radius=20 optional
  complete 1366
  > Kill Kolkar centaur for the remaining Centaur Ears (15 total).
  note: Pull ordinary centaurs at the edge of the camp; do not attack friendly Gelkis.

step "TURN IN [Centaur Bounty] to Felgur Twocuts. [back at Ghost Walker Post]" when zone is "Desolace" and (quest 1366 is active) and quest 1366 is complete
  label: cp76_final_book0114
  goto "Desolace" 56.2 59.6 radius=20 optional
  turnin 1366

step "TURN IN [The Visiting Mage] to Azore Aldamort." when game is forever and quest 93464 is active
  label: give93464
  goto "Desolace" 38.9 27.2 radius=20 optional
  turnin 93464

step "ACCEPT [Notes on Draenethyst] from Azore Aldamort." when game is forever and level >= 30 and quest 93465 is not active and quest 93465 is not completed and quest 93464 is completed
  label: get93465
  goto "Desolace" 38.9 27.2 radius=20 optional
  accept 93465

step "Approach the southeastern ravine from the north." when quest 93465 is active and quest 93465 is not complete
  label: shdh_ravine
  goto "Desolace" 76 76 radius=20
  note: Take the right fork past the stables and climb to the invoker. Loot the Burning Keystone from the stone beside the invoker.

step "Defeat Gimashi and loot Gimashi’s Findings." when game is forever and quest 93465 is active and quest 93465 is not complete
  label: do93465
  goto "Desolace" 81 77 radius=20 optional
  complete 93465
  note: Return to the left fork. Open the fire barrier with the keystone, climb the spiral stairs and watch for Gimashi’s pet.

step "Leave the tower and retrace the ravine." when quest 93465 is active and quest 93465 is complete
  label: shdh_leave
  goto "Desolace" 76 76 radius=20

step "TURN IN [Notes on Draenethyst] to Azore Aldamort." when game is forever and quest 93465 is active and quest 93465 is complete
  label: give93465
  goto "Desolace" 38.9 27.2 radius=20 optional
  turnin 93465

step "ACCEPT [Abridged Notes on Draenethyst] from Azore Aldamort." when game is forever and level >= 30 and quest 93678 is not active and quest 93678 is not completed and quest 93465 is completed
  label: get93678
  goto "Desolace" 38.9 27.2 radius=20 optional
  accept 93678
  note: Carry the notes to Magtoor in Chapter 24.

step "ACCEPT [Ghost-o-plasm Round Up] from Hornizz Brimbuzzle." when quest 6134 is not completed and quest 6134 is not active and level >= 34
  label: cp29_recover_book0100
  goto "Desolace" 47.8 61.8 radius=20 optional
  accept 6134
  note: SKIP [Get Me Out of Here!]: optional cage rescue escort. Ghost-o-plasm is a separate quest.

step "USE the Ghost Magnet at the Valley of Bones; gather eight Ghost-o-plasm from summoned undead" when quest 6134 is active
  label: cp29_recover_book0101
  goto "Desolace" 63.7 91.9 radius=20 optional
  use 15848
  complete 6134

step "TURN IN [Ghost-o-plasm Round Up] to Hornizz Brimbuzzle." when (quest 6134 is active) and quest 6134 is complete
  label: cp29_recover_book0102
  goto "Desolace" 47.8 61.8 radius=20 optional
  turnin 6134

step "GO EAST to Gelkis Village. (1/5)" when (quest 1373 is active and quest 1373 is complete) or (game is forever and quest 1373 is completed and quest 93034 is not completed)
  label: shdh_to_uthek1_01
  goto "Desolace" 24.3 72.3 radius=20

step "GO EAST to Gelkis Village. (2/5)" when (quest 1373 is active and quest 1373 is complete) or (game is forever and quest 1373 is completed and quest 93034 is not completed)
  label: shdh_to_uthek1_02
  goto "Desolace" 26.0 74.3 radius=20

step "GO EAST to Gelkis Village. (3/5)" when (quest 1373 is active and quest 1373 is complete) or (game is forever and quest 1373 is completed and quest 93034 is not completed)
  label: shdh_to_uthek1_03
  goto "Desolace" 29.1 76.3 radius=20

step "GO EAST to Gelkis Village. (4/5)" when (quest 1373 is active and quest 1373 is complete) or (game is forever and quest 1373 is completed and quest 93034 is not completed)
  label: shdh_to_uthek1_04
  goto "Desolace" 33.4 77.7 radius=20

step "GO EAST to Gelkis Village. (5/5)" when (quest 1373 is active and quest 1373 is complete) or (game is forever and quest 1373 is completed and quest 93034 is not completed)
  label: shdh_to_uthek1_05
  goto "Desolace" 36.2 79.2 radius=20

step "TURN IN [Ongeku] to Uthek the Wise." when quest 1373 is active and quest 1373 is complete
  label: shdh_1373_turnin
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1373
  note: The Draenethyst Shard from Chapter 15. Ongeku leads straight into the Forever Valley of Bones chain.

step "ACCEPT [Valley of Bones] from Uthek the Wise." when game is forever and (quest 93034 is not completed and quest 93034 is not active) and quest 1373 is completed and level >= 30
  label: shdh_93034_accept
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 93034

step "ACCEPT [Khan Jehn] from Uthek the Wise." when (quest 1374 is not completed and quest 1374 is not active) and quest 1373 is completed
  label: shdh_1374_accept
  optional
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 1374
  note: Follow-up of Ongeku. Take it only if offered; the route passes Khan Jehn twice.

step "GO TO Ghost Walker Post. (1/6)" when quest 93225 is not completed
  label: shdh_to_gwp_01
  goto "Desolace" 41.0 74.9 radius=20

step "GO TO Ghost Walker Post. (2/6)" when quest 93225 is not completed
  label: shdh_to_gwp_02
  goto "Desolace" 45.0 69.6 radius=20

step "GO TO Ghost Walker Post. (3/6)" when quest 93225 is not completed
  label: shdh_to_gwp_03
  goto "Desolace" 48.9 64.4 radius=20

step "GO TO Ghost Walker Post. (4/6)" when quest 93225 is not completed
  label: shdh_to_gwp_04
  goto "Desolace" 52.9 59.2 radius=20

step "GO TO Ghost Walker Post. (5/6)" when quest 93225 is not completed
  label: shdh_to_gwp_05
  goto "Desolace" 55.8 58.0 radius=20

step "GO TO Ghost Walker Post. (6/6)" when quest 93225 is not completed
  label: shdh_to_gwp_06
  goto "Desolace" 56.3 59.7 radius=20

step "ACCEPT [Carved Centaur Totems] from Gurda Wildmane." when quest 93225 is not completed and quest 93225 is not active
  label: shdh_93225_accept
  goto "Desolace" 56.3 59.7 radius=20 optional
  accept 93225
  note: Horde version (Alliance has 93224 at Nijel's Point). Its hand-in unlocks Buying Friendship: Gelkis (+3,000).

step "KILL Magram centaur at Magram Village for 5 Carved Centaur Totems." when quest 93225 is active and quest 93225 is not complete
  label: shdh_magram_farm
  goto "Desolace" 57.5 57.0 radius=25
  goto "Desolace" 63.8 67.0 radius=25
  goto "Desolace" 68.5 71.3 radius=20 optional
  complete 93225
  > Every centaur clan drops the totems while the quest is active.
  note: Valley of Bones needs Honored with the Gelkis. Buying Friendship adds 3,000. If you are still short after that, the guide has you kill Magram next to the valley until the objective completes.

step "GO BACK to Ghost Walker Post. (1/6)" when quest 93225 is active
  label: shdh_to_gwp2_01
  goto "Desolace" 65.8 68.0 radius=20

step "GO BACK to Ghost Walker Post. (2/6)" when quest 93225 is active
  label: shdh_to_gwp2_02
  goto "Desolace" 64.3 68.0 radius=20

step "GO BACK to Ghost Walker Post. (3/6)" when quest 93225 is active
  label: shdh_to_gwp2_03
  goto "Desolace" 61.3 63.6 radius=20

step "GO BACK to Ghost Walker Post. (4/6)" when quest 93225 is active
  label: shdh_to_gwp2_04
  goto "Desolace" 58.3 59.2 radius=20

step "GO BACK to Ghost Walker Post. (5/6)" when quest 93225 is active
  label: shdh_to_gwp2_05
  goto "Desolace" 57.5 57.0 radius=20

step "GO BACK to Ghost Walker Post. (6/6)" when quest 93225 is active
  label: shdh_to_gwp2_06
  goto "Desolace" 56.3 59.7 radius=20

step "TURN IN [Carved Centaur Totems] to Gurda Wildmane." when (quest 93225 is active) and quest 93225 is complete
  label: shdh_93225_turnin
  goto "Desolace" 56.3 59.7 radius=20 optional
  turnin 93225

step "ACCEPT [Buying Friendship: Gelkis] from Gurda Wildmane." when ((quest 94873 is not completed and quest 94873 is not active) and quest 93225 is completed) and quest 94872 is not active and quest 94872 is not completed and level >= 30 and rep 92 >= neutral
  label: shdh_94873_accept
  goto "Desolace" 56.3 59.7 radius=20 optional
  accept 94873
  note: You get the Totem Tote when you accept. One-time choice (exclusive with the Magram version).
  note: SKIP [Buying Friendship: Magram]. Only one side can receive the tote.

step "GO TO Molkar, the Gelkis quartermaster, at the south end of Gelkis Village. (1/9)" when quest 94873 is active
  label: shdh_to_molkar_01
  goto "Desolace" 55.8 58.0 radius=20

step "GO TO Molkar, the Gelkis quartermaster, at the south end of Gelkis Village. (2/9)" when quest 94873 is active
  label: shdh_to_molkar_02
  goto "Desolace" 51.9 63.5 radius=20

step "GO TO Molkar, the Gelkis quartermaster, at the south end of Gelkis Village. (3/9)" when quest 94873 is active
  label: shdh_to_molkar_03
  goto "Desolace" 49.6 64.2 radius=20

step "GO TO Molkar, the Gelkis quartermaster, at the south end of Gelkis Village. (4/9)" when quest 94873 is active
  label: shdh_to_molkar_04
  goto "Desolace" 44.2 70.5 radius=20

step "GO TO Molkar, the Gelkis quartermaster, at the south end of Gelkis Village. (5/9)" when quest 94873 is active
  label: shdh_to_molkar_05
  goto "Desolace" 41.1 77.1 radius=20

step "GO TO Molkar, the Gelkis quartermaster, at the south end of Gelkis Village. (6/9)" when quest 94873 is active
  label: shdh_to_molkar_06
  goto "Desolace" 37.7 82.7 radius=20

step "GO TO Molkar, the Gelkis quartermaster, at the south end of Gelkis Village. (7/9)" when quest 94873 is active
  label: shdh_to_molkar_07
  goto "Desolace" 36.2 83.7 radius=20

step "GO TO Molkar, the Gelkis quartermaster, at the south end of Gelkis Village. (8/9)" when quest 94873 is active
  label: shdh_to_molkar_08
  goto "Desolace" 35.4 86.5 radius=20

step "GO TO Molkar, the Gelkis quartermaster, at the south end of Gelkis Village. (9/9)" when quest 94873 is active
  label: shdh_to_molkar_09
  goto "Desolace" 35.7 92.2 radius=20

step "TURN IN [Buying Friendship: Gelkis] to Molkar." when quest 94873 is active and item 257685 >= 1 and rep 92 >= neutral
  label: shdh_94873_turnin
  goto "Desolace" 35.7 92.2 radius=20 optional
  turnin 94873

step "Use the repeatable quest at Molkar if reputation is still needed." when quest 93034 is active and quest 93034 is not complete and quest 94873 is completed and rep 92 < honored and item 254432 >= 5 and quest 92812 is not active
  label: shdh_92812_accept
  optional
  goto "Desolace" 35.7 92.2 radius=20 optional
  note: The next step gives the repeatable hand-in instructions. Do not leave an incomplete quest blocking your route.

step "TURN IN [Economic Warfare] at Molkar until Honored or fewer than five totems remain." when quest 93034 is active and quest 93034 is not complete and quest 94873 is completed and rep 92 < honored and item 254432 >= 5
  label: cp32_economic_warfare
  goto "Desolace" 35.7 92.2 radius=20 optional
  note: Accept and turn in the repeatable quest at Molkar; each exchange consumes five totems and gives 750 Gelkis reputation. Repeat while needed and available. No visit to Magram is needed if already Honored. No XP is awarded.

step "Collect the remaining Carved Centaur Totems needed for Honored." when quest 93034 is active and quest 93034 is not complete and quest 94873 is completed and rep 92 < honored
  label: shdh_rep_topup
  waypoint "Desolace" 35.4 86.5 radius=20
  waypoint "Desolace" 36.2 83.7 radius=20
  waypoint "Desolace" 36.2 79.2 radius=20
  goto "Desolace" 69.7 76.6 radius=20 optional
  collect 254432 count=20
  > KILL Magram Wranglers or Windchasers around 69.7,76.6; 68.1,75.5; 68.5,76.7; 66.0,78.6. LOOT Carved Centaur Totems.
  note: Stop early and choose Next if already Honored or when your Friendly bar plus 750 per full batch of 5 carried totems reaches 6,000. Never fight Gelkis. Do not wait for Valley of Bones to complete before returning to Molkar.

step "Return to Molkar with the totems collected." when quest 93034 is active and quest 93034 is not complete and quest 94873 is completed and rep 92 < honored
  label: shdh_totems
  requires: shdh_rep_topup
  waypoint "Desolace" 36.2 79.2 radius=20
  waypoint "Desolace" 36.2 83.7 radius=20
  waypoint "Desolace" 35.4 86.5 radius=20
  goto "Desolace" 35.7 92.2 radius=20

step "TURN IN [Economic Warfare] until Gelkis is Honored." when quest 93034 is active and quest 93034 is not complete and quest 94873 is completed and rep 92 < honored
  label: shdh_92812_turnin
  goto "Desolace" 35.7 92.2 radius=20 optional
  note: Exchange five totems per hand-in. Repeat until Honored. The previous step collected enough for a normal character following the route; if below Honored due to missed earlier quests, repeat the Magram totem collection before proceeding. No XP is awarded.

step "COMPLETE Valley of Bones reputation objective before entering the valley." when quest 93034 is active and quest 93034 is not complete and rep 92 >= honored
  label: cp161_h_honored_ready
  complete 93034
  note: You are Honored. Continue to Nerlokh.

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (1/10)" when (quest 93034 is active and quest 93034 is complete)
  label: shdh_to_valley_01
  goto "Desolace" 35.4 86.5 radius=20
  note: Shen'dralas has no flight master. The only way in is this valley. Nerlokh stands at the southern entrance of the valley. Undead Ravagers roam the valley floor beside him.

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (2/10)" when (quest 93034 is active and quest 93034 is complete)
  label: shdh_to_valley_02
  goto "Desolace" 36.2 83.7 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (3/10)" when (quest 93034 is active and quest 93034 is complete)
  label: shdh_to_valley_03
  goto "Desolace" 40.1 80.6 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (4/10)" when (quest 93034 is active and quest 93034 is complete)
  label: shdh_to_valley_04
  goto "Desolace" 42.9 84.8 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (5/10)" when (quest 93034 is active and quest 93034 is complete)
  label: shdh_to_valley_05
  goto "Desolace" 45.3 86.2 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (6/10)" when (quest 93034 is active and quest 93034 is complete)
  label: shdh_to_valley_06
  goto "Desolace" 48.5 87.1 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (7/10)" when (quest 93034 is active and quest 93034 is complete)
  label: shdh_to_valley_07
  goto "Shen'dralas" 4.4 18.9 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (8/10)" when (quest 93034 is active and quest 93034 is complete)
  label: shdh_to_valley_08
  goto "Shen'dralas" 11.3 17.0 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (9/10)" when (quest 93034 is active and quest 93034 is complete)
  label: shdh_to_valley_09
  goto "Shen'dralas" 17.5 19.1 radius=20

step "GO TO the Valley of Bones: east from Gelkis Village along the southern Desolace trail, then through the valley mouth to Nerlokh. (10/10)" when (quest 93034 is active and quest 93034 is complete)
  label: shdh_to_valley_10
  goto "Shen'dralas" 21.2 23.2 radius=20

step "COMPLETE [Valley of Bones]: reach Honored with the Gelkis Clan Centaur." when quest 93034 is active and quest 93034 is not complete
  label: cp75_93034_complete
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  complete 93034
  note: The only objective is Honored with the Gelkis Clan Centaur. If the hand-in button is grey, you are not Honored yet: go back to the Magram Village step (Magram centaur kills) or Economic Warfare at Molkar.

step "TURN IN [Valley of Bones] to Nerlokh." when quest 93034 is active and quest 93034 is complete
  label: shdh_93034_turnin
  goto "Shen'dralas" 20.9 22.7 radius=20 optional
  turnin 93034

step "ACCEPT [Ravaging Ravagers] from Nerlokh." when (quest 93035 is not completed and quest 93035 is not active) and quest 93034 is completed
  label: shdh_93035_accept
  goto "Shen'dralas" 20.9 22.7 radius=20 optional
  accept 93035

step "ACCEPT [Outing Outcasts] from Nerlokh." when (quest 93037 is not completed and quest 93037 is not active) and quest 93034 is completed
  label: shdh_93037_accept
  goto "Shen'dralas" 20.9 22.7 radius=20 optional
  accept 93037

step "KILL 6 Undead Ravagers; KILL Outcast Necromancers until 1 Necromantic Garb drops." when quest 93035 is active or quest 93037 is active
  label: shdh_valley_loop
  goto "Shen'dralas" 23.0 21.3 radius=20 optional
  goto "Shen'dralas" 30.3 25.4 radius=20 optional
  complete 93035 objective=1 when quest 93035 is active
  > KILL 6 Undead Ravager (valley floor, 20-35, 6-30)
  goto "Shen'dralas" 31.6 25.5 radius=20 optional
  complete 93037 objective=1 when quest 93037 is active
  > KILL Outcast Necromancers (23-32, 24-26) and LOOT the Necromantic Garb.
  note: Elder Thunder Lizards and Scorpashi wander the same floor. The Magram Necromancers and Necrokhans further east belong to the Magram chain; leave the Necrokhan elite alone.

step "AS YOU GO: if a Tattered Journal drops from an Outcast Necromancer, use it to start [Tattered Journal]." when quest 93644 is not completed and quest 93644 is not active and item 260347 >= 1
  label: shdh_journal
  optional
  use 260347
  accept 93644
  note: A very rare drop: luck only, do not farm it. Hand it to Mordent Evenshade (the guide reminds you there).

step "TURN IN [Ravaging Ravagers] to Nerlokh." when (quest 93035 is active) and quest 93035 is complete
  label: shdh_93035_turnin
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93035

step "TURN IN [Outing Outcasts] to Nerlokh." when (quest 93037 is active) and quest 93037 is complete
  label: shdh_93037_turnin
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93037

step "ACCEPT [Facing the Truth] from Nerlokh." when (quest 93041 is not completed and quest 93041 is not active) and quest 93035 is completed and quest 93037 is completed
  label: shdh_93041_accept
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  accept 93041
  note: Bring an Accursed Skull and a Gelkis Necromantic Garb to Uthek. If your garb went with Outing Outcasts, kill necromancers for another.

step "LOOT an Accursed Skull at the necromancer camp (and a garb if needed) for [Facing the Truth]." when quest 93041 is active and quest 93041 is not complete
  label: shdh_93041_obj
  goto "Shen'dralas" 31.3 24.9 radius=20 optional
  complete 93041
  note: Three Accursed Skulls stand at 31.3 24.9, 31.3 24.4 and 31.7 23.7.

step "CLICK the Shen'dralar Pylon to start [Strange Pylons] (western pylon)." when quest 92914 is not completed and quest 92914 is not active
  label: shdh_92914_accept
  goto "Shen'dralas" 33.3 31.1 radius=25
  goto "Shen'dralas" 40.6 31.3 radius=25
  goto "Shen'dralas" 43.8 34.4 radius=20 optional
  accept 92914
  note: Decrepit Pylon Protectors (not elite, quick respawn) guard it. The pylon sits on a rise; the path climbs from 40.6 31.3.

step "Western pylon found for [Strange Pylons]." when quest 92914 is active and quest 92914 is not complete
  label: shdh_92914_west
  goto "Shen'dralas" 43.8 34.4 radius=20 optional
  complete 92914 objective="Western pylon found"
  note: SKIP Orgrul's Magram quests in this valley ([Mountain of Bones], [Corrupting Tears], [Outcast Necromancers], [Proof of Concept], [Bone Raising], [No Mercy for the Weak]): they need Honored with the Magram and each costs 2,500 Gelkis reputation, which locks you out of the Gelkis chain you are on.

step "GO EAST to the eastern pylon above Bristleback Retreat. (1/3)" when quest 92914 is active and quest 92914 is not complete
  label: shdh_to_epylon_01
  goto "Shen'dralas" 53.3 24.0 radius=20
  note: Bristleback quilboar (normal) and Corpsefeeders (ELITE, roaming 40-73, 14-54) share this area. Pull carefully.

step "GO EAST to the eastern pylon above Bristleback Retreat. (2/3)" when quest 92914 is active and quest 92914 is not complete
  label: shdh_to_epylon_02
  goto "Shen'dralas" 63.5 23.6 radius=20

step "GO EAST to the eastern pylon above Bristleback Retreat. (3/3)" when quest 92914 is active and quest 92914 is not complete
  label: shdh_to_epylon_03
  goto "Shen'dralas" 73.7 23.2 radius=20

step "Eastern pylon found for [Strange Pylons]." when quest 92914 is active and quest 92914 is not complete
  label: shdh_92914_east
  goto "Shen'dralas" 73.7 23.2 radius=20 optional
  complete 92914 objective="Eastern pylon found"
  note: SKIP the Bristleback quests here: [Agamaggan's Blood] (Razorfen Downs dungeon), [Not on Squealing Terms] and [Forlorn Necklace] (need an item from Razorfen Downs), [Corpsefeeder's Carapace] (ELITE Corpsefeeder), [Bristleback Retreat] and [Long-Term Solutions] (Magram chain).

step "GO SOUTH to the temple of Shen'dralas. (1/7)" when quest 92914 is active and quest 92914 is not complete
  label: shdh_to_temple1_01
  goto "Shen'dralas" 69.9 26.4 radius=20
  note: About 1,000 yd. Blind Screechers and Nascent Pylon Protectors (ELITE) roam 40-55, 45-65: stay on the open ground the waypoints follow.

step "GO SOUTH to the temple of Shen'dralas. (2/7)" when quest 92914 is active and quest 92914 is not complete
  label: shdh_to_temple1_02
  goto "Shen'dralas" 69.0 36.6 radius=20

step "GO SOUTH to the temple of Shen'dralas. (3/7)" when quest 92914 is active and quest 92914 is not complete
  label: shdh_to_temple1_03
  goto "Shen'dralas" 62.5 41.6 radius=20

step "GO SOUTH to the temple of Shen'dralas. (4/7)" when quest 92914 is active and quest 92914 is not complete
  label: shdh_to_temple1_04
  goto "Shen'dralas" 56.8 50.4 radius=20

step "GO SOUTH to the temple of Shen'dralas. (5/7)" when quest 92914 is active and quest 92914 is not complete
  label: shdh_to_temple1_05
  goto "Shen'dralas" 51.1 59.2 radius=20

step "GO SOUTH to the temple of Shen'dralas. (6/7)" when quest 92914 is active and quest 92914 is not complete
  label: shdh_to_temple1_06
  goto "Shen'dralas" 47.5 61.1 radius=20

step "GO SOUTH to the temple of Shen'dralas. (7/7)" when quest 92914 is active and quest 92914 is not complete
  label: shdh_to_temple1_07
  goto "Shen'dralas" 47.4 77.7 radius=20

step "Temple pylon found for [Strange Pylons]." when quest 92914 is active and quest 92914 is not complete
  label: shdh_92914_temple
  goto "Shen'dralas" 47.4 77.7 radius=20 optional
  complete 92914 objective="Temple pylon found"
  note: The temple's Shen'dralar will not talk to you yet. They open up after [Meeting the Magister].

step "GO TO Mordent Evenshade on the rise north of the temple. (1/3)" when quest 92914 is active
  label: shdh_to_mordent1_01
  goto "Shen'dralas" 46.7 60.7 radius=20
  note: Mordent stands on a rise. Climb it from the east side at 36.5 45.2.

step "GO TO Mordent Evenshade on the rise north of the temple. (2/3)" when quest 92914 is active
  label: shdh_to_mordent1_02
  goto "Shen'dralas" 36.5 45.1 radius=20

step "GO TO Mordent Evenshade on the rise north of the temple. (3/3)" when quest 92914 is active
  label: shdh_to_mordent1_03
  goto "Shen'dralas" 35.1 46.2 radius=20

step "TURN IN [Strange Pylons] to Mordent Evenshade." when quest 92914 is active
  label: shdh_92914_turnin
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  turnin 92914

step "TURN IN [Tattered Journal] to Mordent Evenshade." when quest 93644 is active and quest 93644 is complete
  label: shdh_93644_turnin
  optional
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  turnin 93644

step "ACCEPT [Fragments of the Pylons] from Mordent Evenshade." when (quest 96010 is not completed and quest 96010 is not active) and quest 92914 is completed
  label: shdh_96010_accept
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  accept 96010

step "GO NORTH through the Valley of Bones toward Magram Village. (1/10)" when quest 96010 is active or quest 93041 is active or (quest 1374 is active and quest 1374 is not complete)
  label: shdh_to_mshard_01
  goto "Shen'dralas" 36.2 45.0 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (2/10)" when quest 96010 is active or quest 93041 is active or (quest 1374 is active and quest 1374 is not complete)
  label: shdh_to_mshard_02
  goto "Shen'dralas" 41.1 47.9 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (3/10)" when quest 96010 is active or quest 93041 is active or (quest 1374 is active and quest 1374 is not complete)
  label: shdh_to_mshard_03
  goto "Shen'dralas" 44.7 46.4 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (4/10)" when quest 96010 is active or quest 93041 is active or (quest 1374 is active and quest 1374 is not complete)
  label: shdh_to_mshard_04
  goto "Shen'dralas" 45.4 43.9 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (5/10)" when quest 96010 is active or quest 93041 is active or (quest 1374 is active and quest 1374 is not complete)
  label: shdh_to_mshard_05
  goto "Shen'dralas" 43.6 34.2 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (6/10)" when quest 96010 is active or quest 93041 is active or (quest 1374 is active and quest 1374 is not complete)
  label: shdh_to_mshard_06
  goto "Shen'dralas" 36.1 24.7 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (7/10)" when quest 96010 is active or quest 93041 is active or (quest 1374 is active and quest 1374 is not complete)
  label: shdh_to_mshard_07
  goto "Shen'dralas" 35.4 20.7 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (8/10)" when quest 96010 is active or quest 93041 is active or (quest 1374 is active and quest 1374 is not complete)
  label: shdh_to_mshard_08
  goto "Shen'dralas" 35.6 14.6 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (9/10)" when quest 96010 is active or quest 93041 is active or (quest 1374 is active and quest 1374 is not complete)
  label: shdh_to_mshard_09
  goto "Shen'dralas" 40.6 7.7 radius=20

step "GO NORTH through the Valley of Bones toward Magram Village. (10/10)" when quest 96010 is active or quest 93041 is active or (quest 1374 is active and quest 1374 is not complete)
  label: shdh_to_mshard_10
  goto "Desolace" 68.1 79.1 radius=20

step "LOOT the Pylon Shard at the south end of Magram Village for [Fragments of the Pylons]." when (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is not complete)
  label: shdh_96010_magram
  goto "Desolace" 68.1 79.1 radius=20 optional when quest 96010 is active
  complete 96010 objective=1 when quest 96010 is active
  note: Magram Wranglers and Windchasers guard it. Killing Magram also raises your Gelkis standing. If this shard does not tick, the step for the other shard still finishes it.
  goto "Shen'dralas" 37.0 4.2 radius=20 optional when quest 1374 is active
  complete 1374 when quest 1374 is active
  > If you took [Khan Jehn] from Uthek: Khan Jehn stands at 37.0 4.2, right beside this path. Kill him now for his head; Uthek is the next stop.

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (1/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shdh_to_uthek2_01
  goto "Shen'dralas" 39.6 3.0 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (2/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shdh_to_uthek2_02
  goto "Desolace" 61.3 79.0 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (3/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shdh_to_uthek2_03
  goto "Desolace" 55.5 78.2 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (4/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shdh_to_uthek2_04
  goto "Desolace" 52.4 76.3 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (5/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shdh_to_uthek2_05
  goto "Desolace" 47.1 75.5 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (6/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shdh_to_uthek2_06
  goto "Desolace" 43.9 75.6 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (7/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shdh_to_uthek2_07
  goto "Desolace" 41.5 77.7 radius=20

step "GO WEST along the Desolace trail to Uthek in Gelkis Village. (8/8)" when quest 93041 is active or (quest 96010 is active and quest 96010 is not complete) or (quest 1374 is active and quest 1374 is complete)
  label: shdh_to_uthek2_08
  goto "Desolace" 36.2 79.2 radius=20

step "TURN IN [Facing the Truth] to Uthek the Wise." when quest 93041 is active
  label: shdh_93041_turnin
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 93041

step "TURN IN [Khan Jehn] to Uthek the Wise." when (quest 1374 is active) and quest 1374 is complete
  label: shdh_1374_turnin_early
  optional
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1374
  note: SKIP his follow-up [Khan Hratha]: it is a group quest.

step "ACCEPT [A Cleansing Cry] from Uthek the Wise." when (quest 93044 is not completed and quest 93044 is not active) and quest 93041 is completed
  label: shdh_93044_accept
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 93044

step "LOOT the Pylon Shard in Gelkis Village for [Fragments of the Pylons]." when quest 96010 is active and quest 96010 is not complete
  label: shdh_96010_gelkis
  goto "Desolace" 36.1 85.6 radius=20 optional
  complete 96010 objective=2
  note: Gelkis centaur stand around it; at Honored they are friendly.

step "ENTER Mulara's cave over the bridge; SPEAK with Mulara and LOOT 3 Tears of Theradras for [A Cleansing Cry]." when quest 93044 is active and quest 93044 is not complete
  label: shdh_93044_obj
  goto "Desolace" 40.1 87.0 radius=25
  goto "Desolace" 38.0 87.0 radius=25
  goto "Desolace" 38.4 90.7 radius=25
  goto "Desolace" 38.6 92.0 radius=25
  goto "Desolace" 39.0 95.4 radius=10 optional
  complete 93044 objective=2
  > SPEAK with Mulara.
  complete 93044 objective=1
  > LOOT 3 Tears of Theradras beside her.
  note: The cave entrance is at 38.4 90.7: cross the bridge at 40.1 87.0, go west to 38.0 87.0 and south to the entrance, then down to Mulara (39.0 95.4). The two Tear of Theradras objects are beside her. Mulara is ELITE but friendly to the Gelkis. Leave the cave the way you came.

step "Retrace the Mulara cave approach to Gelkis Village. (1/4)"
  label: cp32_mulara_exit_1
  requires: shdh_93044_obj
  goto "Desolace" 38.6 92.0 radius=20

step "Retrace the Mulara cave approach to Gelkis Village. (2/4)"
  label: cp32_mulara_exit_2
  requires: shdh_93044_obj
  goto "Desolace" 38.4 90.7 radius=20

step "Retrace the Mulara cave approach to Gelkis Village. (3/4)"
  label: cp32_mulara_exit_3
  requires: shdh_93044_obj
  goto "Desolace" 38.0 87.0 radius=20

step "Retrace the Mulara cave approach to Gelkis Village. (4/4)"
  label: cp32_mulara_exit_4
  requires: shdh_93044_obj
  goto "Desolace" 40.1 87.0 radius=20

step "TURN IN [A Cleansing Cry] to Uthek the Wise." when (quest 93044 is active) and quest 93044 is complete
  label: shdh_93044_turnin
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 93044
  note: Walk back out of the cave the way you came: 38.6 92.0, 38.4 90.7, 38.0 87.0.

step "ACCEPT [Test Your Theory] from Uthek the Wise." when (quest 93045 is not completed and quest 93045 is not active) and quest 93044 is completed
  label: shdh_93045_accept
  goto "Desolace" 36.2 79.2 radius=20 optional
  accept 93045
  note: Dispel the curse on the Accursed Skull and report to Nerlokh. Follow the quest text if it names a place.

step "GO BACK EAST through the valley mouth to Nerlokh. (1/8)" when quest 93045 is active
  label: shdh_to_nerlokh2_01
  goto "Desolace" 40.1 80.6 radius=20

step "GO BACK EAST through the valley mouth to Nerlokh. (2/8)" when quest 93045 is active
  label: shdh_to_nerlokh2_02
  goto "Desolace" 42.9 84.8 radius=20

step "GO BACK EAST through the valley mouth to Nerlokh. (3/8)" when quest 93045 is active
  label: shdh_to_nerlokh2_03
  goto "Desolace" 45.3 86.2 radius=20

step "GO BACK EAST through the valley mouth to Nerlokh. (4/8)" when quest 93045 is active
  label: shdh_to_nerlokh2_04
  goto "Desolace" 48.5 87.1 radius=20

step "GO BACK EAST through the valley mouth to Nerlokh. (5/8)" when quest 93045 is active
  label: shdh_to_nerlokh2_05
  goto "Shen'dralas" 4.4 18.9 radius=20

step "GO BACK EAST through the valley mouth to Nerlokh. (6/8)" when quest 93045 is active
  label: shdh_to_nerlokh2_06
  goto "Shen'dralas" 11.3 17.0 radius=20

step "GO BACK EAST through the valley mouth to Nerlokh. (7/8)" when quest 93045 is active
  label: shdh_to_nerlokh2_07
  goto "Shen'dralas" 17.5 19.1 radius=20

step "GO BACK EAST through the valley mouth to Nerlokh. (8/8)" when quest 93045 is active
  label: shdh_to_nerlokh2_08
  goto "Shen'dralas" 21.2 23.2 radius=20

step "TURN IN [Test Your Theory] to Nerlokh." when quest 93045 is active
  label: shdh_93045_turnin
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93045

step "ACCEPT [Bone Burying] from Nerlokh." when (quest 93062 is not completed and quest 93062 is not active) and quest 93045 is completed
  label: shdh_93062_accept
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  accept 93062

step "ACCEPT [Saving Our Own] from Nerlokh." when (quest 93058 is not completed and quest 93058 is not active) and quest 93045 is completed
  label: shdh_93058_accept
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  accept 93058

step "GO TO Mordent Evenshade. (1/9)" when quest 96010 is active
  label: shdh_to_mordent2_01
  goto "Shen'dralas" 24.9 26.4 radius=20

step "GO TO Mordent Evenshade. (2/9)" when quest 96010 is active
  label: shdh_to_mordent2_02
  goto "Shen'dralas" 30.2 29.5 radius=20

step "GO TO Mordent Evenshade. (3/9)" when quest 96010 is active
  label: shdh_to_mordent2_03
  goto "Shen'dralas" 33.3 31.1 radius=20

step "GO TO Mordent Evenshade. (4/9)" when quest 96010 is active
  label: shdh_to_mordent2_04
  goto "Shen'dralas" 41.9 31.3 radius=20

step "GO TO Mordent Evenshade. (5/9)" when quest 96010 is active
  label: shdh_to_mordent2_05
  goto "Shen'dralas" 44.9 37.5 radius=20

step "GO TO Mordent Evenshade. (6/9)" when quest 96010 is active
  label: shdh_to_mordent2_06
  goto "Shen'dralas" 44.7 46.4 radius=20

step "GO TO Mordent Evenshade. (7/9)" when quest 96010 is active
  label: shdh_to_mordent2_07
  goto "Shen'dralas" 40.5 47.5 radius=20

step "GO TO Mordent Evenshade. (8/9)" when quest 96010 is active
  label: shdh_to_mordent2_08
  goto "Shen'dralas" 36.5 45.2 radius=20

step "GO TO Mordent Evenshade. (9/9)" when quest 96010 is active
  label: shdh_to_mordent2_09
  goto "Shen'dralas" 35.1 46.2 radius=20

step "TURN IN [Fragments of the Pylons] to Mordent Evenshade." when (quest 96010 is active) and quest 96010 is complete
  label: shdh_96010_turnin
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  turnin 96010

step "ACCEPT [Powering the Pylons] from Mordent Evenshade." when (quest 96018 is not completed and quest 96018 is not active) and quest 96010 is completed
  label: shdh_96018_accept
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  accept 96018

step "GO TO the temple and climb to its top floor. (1/3)" when quest 96018 is active and quest 96018 is not complete
  label: shdh_to_sieve_01
  goto "Shen'dralas" 36.5 45.1 radius=20
  note: Take the stairs inside at about 48.1 80.9: go up, turn right, and look for a large silver bowl of glowing water on the upper floor.

step "GO TO the temple and climb to its top floor. (2/3)" when quest 96018 is active and quest 96018 is not complete
  label: shdh_to_sieve_02
  goto "Shen'dralas" 46.7 60.7 radius=20

step "GO TO the temple and climb to its top floor. (3/3)" when quest 96018 is active and quest 96018 is not complete
  label: shdh_to_sieve_03
  goto "Shen'dralas" 46.1 78.1 radius=20

step "TAKE the Mana Sieve from the silver bowl on the top floor." when quest 96018 is active and quest 96018 is not complete
  label: shdh_96018_sieve
  goto "Shen'dralas" 46.1 78.1 radius=10 optional
  complete 96018 objective=1
  note: If this does not tick, press > once you have the sieve.

step "AS YOU GO: catch blue mana sparks from Unstable Mana Rifts for 8 Coalesced Mana Crystals." when quest 96018 is active and quest 96018 is not complete
  label: shdh_96018_crystals
  sticky
  collect 255667 count=8 for=96018
  note: Blue orbs fly out of Unstable Mana Rifts around Shen'dralas; stand in them. 4 crystals per pylon, 8 in all. Look along the walk north from the temple.

step "Follow the western path and USE Pile of Pylon Parts at the pylon if needed." when (quest 96018 is active and quest 96018 is not complete) or (quest 93062 is active and quest 93062 is not complete)
  label: shdh_west_sweep
  goto "Shen'dralas" 47.2 73.9 radius=25
  goto "Shen'dralas" 46.7 61.0 radius=25
  goto "Shen'dralas" 45.6 42.4 radius=25
  goto "Shen'dralas" 43.8 34.4 radius=20 optional
  use 271882 when quest 96018 is active and quest 96018 is not complete
  complete 96018 objective=2 when quest 96018 is active
  > USE a Pile of Pylon Parts on the western pylon once you hold 4 crystals (it works from stealth).

step "USE the quest dispelling item on 8 Haggard Bones." when quest 93062 is active and quest 93062 is not complete
  label: shdh_west_sweep_bones
  goto "Shen'dralas" 38.7 29.8 radius=20 optional
  goto "Shen'dralas" 47.4 34.4 radius=20 optional
  goto "Shen'dralas" 48.6 29.2 radius=20 optional
  goto "Shen'dralas" 50.0 23.2 radius=20 optional
  use 258661
  complete 93062 objective=1 when quest 93062 is active
  > Haggard Bones (8 needed; they respawn): 38.7 29.8, 47.4 34.4, 47.4 36.0, 48.6 29.2, 49.4 24.0, 50.0 23.2.

step "RESCUE 5 Gelkis Captives for [Saving Our Own]." when quest 93058 is active and quest 93058 is not complete
  label: shdh_93058_obj
  goto "Shen'dralas" 52.9 24.2 radius=25
  goto "Shen'dralas" 56.3 24.8 radius=25
  goto "Shen'dralas" 60.6 26.9 radius=20 optional
  complete 93058
  note: Gelkis Captives stand at 61.0 26.8, 60.6 27.3 and 60.1 26.2; wait for respawns. These are the same captives the Magram chain asks you to kill.

step "USE a Pile of Pylon Parts on the eastern pylon for [Powering the Pylons]." when quest 96018 is active and quest 96018 is not complete
  label: shdh_96018_east
  goto "Shen'dralas" 66.0 25.0 radius=25
  goto "Shen'dralas" 70.8 27.4 radius=25
  goto "Shen'dralas" 73.7 23.2 radius=20 optional
  use 271882
  complete 96018 objective=3

step "GO WEST across the north of Shen'dralas back to Nerlokh. (1/8)" when quest 93062 is active or quest 93058 is active
  label: shdh_to_nerlokh3_01
  goto "Shen'dralas" 66.0 25.0 radius=20
  note: About 1,100 yd. This one walk carries both Nerlokh hand-ins and the Checking Things Out pick-up, which is needed before the south half of the zone.

step "GO WEST across the north of Shen'dralas back to Nerlokh. (2/8)" when quest 93062 is active or quest 93058 is active
  label: shdh_to_nerlokh3_02
  goto "Shen'dralas" 56.3 24.8 radius=20

step "GO WEST across the north of Shen'dralas back to Nerlokh. (3/8)" when quest 93062 is active or quest 93058 is active
  label: shdh_to_nerlokh3_03
  goto "Shen'dralas" 50.5 25.6 radius=20

step "GO WEST across the north of Shen'dralas back to Nerlokh. (4/8)" when quest 93062 is active or quest 93058 is active
  label: shdh_to_nerlokh3_04
  goto "Shen'dralas" 45.1 28.8 radius=20

step "GO WEST across the north of Shen'dralas back to Nerlokh. (5/8)" when quest 93062 is active or quest 93058 is active
  label: shdh_to_nerlokh3_05
  goto "Shen'dralas" 39.7 28.6 radius=20

step "GO WEST across the north of Shen'dralas back to Nerlokh. (6/8)" when quest 93062 is active or quest 93058 is active
  label: shdh_to_nerlokh3_06
  goto "Shen'dralas" 32.3 28.0 radius=20

step "GO WEST across the north of Shen'dralas back to Nerlokh. (7/8)" when quest 93062 is active or quest 93058 is active
  label: shdh_to_nerlokh3_07
  goto "Shen'dralas" 26.7 26.5 radius=20

step "GO WEST across the north of Shen'dralas back to Nerlokh. (8/8)" when quest 93062 is active or quest 93058 is active
  label: shdh_to_nerlokh3_08
  goto "Shen'dralas" 21.2 23.2 radius=20

step "TURN IN [Bone Burying] to Nerlokh." when (quest 93062 is active) and quest 93062 is complete
  label: shdh_93062_turnin
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93062

step "TURN IN [Saving Our Own] to Nerlokh." when quest 93058 is active
  label: shdh_93058_turnin
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93058

step "ACCEPT [Checking Things Out] from Nerlokh." when (quest 93122 is not completed and quest 93122 is not active) and quest 93062 is completed and quest 93058 is completed
  label: shdh_93122_accept
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  accept 93122
  note: Investigate the centaur points of interest: the Outcast Hideaway (a large tent in the outcast camp south-west of the temple) and the Magram Front (a large tent around 60, 54). The guide passes both.

step "GO TO Mordent Evenshade. (1/9)" when quest 96018 is active
  label: shdh_to_mordent3_01
  goto "Shen'dralas" 24.9 26.4 radius=20

step "GO TO Mordent Evenshade. (2/9)" when quest 96018 is active
  label: shdh_to_mordent3_02
  goto "Shen'dralas" 30.2 29.5 radius=20

step "GO TO Mordent Evenshade. (3/9)" when quest 96018 is active
  label: shdh_to_mordent3_03
  goto "Shen'dralas" 33.3 31.1 radius=20

step "GO TO Mordent Evenshade. (4/9)" when quest 96018 is active
  label: shdh_to_mordent3_04
  goto "Shen'dralas" 41.9 31.3 radius=20

step "GO TO Mordent Evenshade. (5/9)" when quest 96018 is active
  label: shdh_to_mordent3_05
  goto "Shen'dralas" 44.9 37.5 radius=20

step "GO TO Mordent Evenshade. (6/9)" when quest 96018 is active
  label: shdh_to_mordent3_06
  goto "Shen'dralas" 44.7 46.4 radius=20

step "GO TO Mordent Evenshade. (7/9)" when quest 96018 is active
  label: shdh_to_mordent3_07
  goto "Shen'dralas" 40.5 47.5 radius=20

step "GO TO Mordent Evenshade. (8/9)" when quest 96018 is active
  label: shdh_to_mordent3_08
  goto "Shen'dralas" 36.5 45.2 radius=20

step "GO TO Mordent Evenshade. (9/9)" when quest 96018 is active
  label: shdh_to_mordent3_09
  goto "Shen'dralas" 35.1 46.2 radius=20

step "TURN IN [Powering the Pylons] to Mordent Evenshade." when quest 96018 is active and quest 96018 is complete
  label: shdh_96018_turnin
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  turnin 96018

step "ACCEPT [A Brief History Lesson] from Mordent Evenshade." when (quest 93016 is not completed and quest 93016 is not active) and quest 96018 is completed
  label: shdh_93016_accept
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  accept 93016
  note: A talk-only quest: listen to Mordent, then hand it straight back.

step "TURN IN [A Brief History Lesson] to Mordent Evenshade." when quest 93016 is active
  label: shdh_93016_turnin
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  turnin 93016

step "ACCEPT [Meeting the Magister] from Mordent Evenshade." when (quest 93394 is not completed and quest 93394 is not active) and quest 93016 is completed
  label: shdh_93394_accept
  goto "Shen'dralas" 35.1 46.2 radius=20 optional
  accept 93394

step "GO TO the temple of Shen'dralas. (1/6)" when quest 93394 is active
  label: shdh_to_temple2_01
  goto "Shen'dralas" 36.5 45.1 radius=20

step "GO TO the temple of Shen'dralas. (2/6)" when quest 93394 is active
  label: shdh_to_temple2_02
  goto "Shen'dralas" 39.6 49.9 radius=20

step "GO TO the temple of Shen'dralas. (3/6)" when quest 93394 is active
  label: shdh_to_temple2_03
  goto "Shen'dralas" 43.4 56.6 radius=20

step "GO TO the temple of Shen'dralas. (4/6)" when quest 93394 is active
  label: shdh_to_temple2_04
  goto "Shen'dralas" 46.7 61.0 radius=20

step "GO TO the temple of Shen'dralas. (5/6)" when quest 93394 is active
  label: shdh_to_temple2_05
  goto "Shen'dralas" 47.2 73.9 radius=20

step "GO TO the temple of Shen'dralas. (6/6)" when quest 93394 is active
  label: shdh_to_temple2_06
  goto "Shen'dralas" 47.2 76.6 radius=20

step "TURN IN [Meeting the Magister] to Magister Kirandis." when quest 93394 is active
  label: shdh_93394_turnin
  goto "Shen'dralas" 47.2 76.6 radius=20 optional
  turnin 93394
  note: The temple Shen'dralar now talk to you. Kirandis is one floor below the temple terrace (the temple has 3 floors). If the arrow says you have arrived but he is not there, go in at 47.2 76.6 and down.

step "ACCEPT [A Heart of Crystal] from Historian Biraxas." when (quest 99257 is not completed and quest 99257 is not active) and quest 93394 is completed
  label: shdh_99257_accept
  goto "Shen'dralas" 45.7 77.6 radius=20 optional
  accept 99257
  note: SKIP [Mana Mania], which Biraxas offers after this one: it is a group quest against an ELITE Nascent Pylon Protector.

step "ACCEPT [Phantasmal Problems] from Vindael." when (quest 93450 is not completed and quest 93450 is not active) and quest 93394 is completed
  label: shdh_93450_accept
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  accept 93450

step "LOOT the Unfinished Masterwork Sword from the anvil in front of Vindael, then DIE and RELEASE so it becomes the Phantasmal Blade." when quest 93450 is active and quest 93450 is not complete
  label: shdh_93450_obj
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  complete 93450
  deathskip
  note: Take the sword off the anvil FIRST, unequip gear with durability, then jump off the temple cliff (or let mobs kill you). When you release, the sword turns into the Phantasmal Blade. A Spirit Healer is reported near Mordent Evenshade. Run back to your corpse, resurrect, re-equip, and hand in while alive.

step "TURN IN [Phantasmal Problems] to Vindael." when quest 93450 is active
  label: shdh_93450_turnin
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  turnin 93450

step "ACCEPT [Spectral Iron Ore] from Vindael." when (quest 93546 is not completed and quest 93546 is not active) and quest 93450 is completed
  label: shdh_93546_accept
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  accept 93546

step "ACCEPT [Forlorn Gardens] from Mithera." when (quest 93341 is not completed and quest 93341 is not active) and quest 93394 is completed
  label: shdh_93341_accept
  goto "Shen'dralas" 53.0 76.0 radius=20 optional
  accept 93341

step "ACCEPT [What They've Done to My Peonies] from Mithera." when (quest 93362 is not completed and quest 93362 is not active) and quest 93394 is completed
  label: shdh_93362_accept
  goto "Shen'dralas" 53.0 76.0 radius=20 optional
  accept 93362

step "ACCEPT [Word of the Woods] from Mithera." when (quest 93594 is not completed and quest 93594 is not active) and quest 93394 is completed
  label: shdh_93594_accept
  goto "Shen'dralas" 53.0 76.0 radius=20 optional
  accept 93594

step "EXAMINE the pedestal in the Forlorn Gardens; CULL 4 Rowdy Rose, 4 Terrible Tulip and 20 Malevolent Marigold." when quest 93341 is active or quest 93362 is active
  label: shdh_gardens
  goto "Shen'dralas" 50.7 72.7 radius=25
  goto "Shen'dralas" 58.0 72.6 radius=25
  goto "Shen'dralas" 64.7 72.5 radius=20 optional
  complete 93362 objective=1 when quest 93362 is active
  > KILL 4 Rowdy Rose.
  complete 93362 objective=2 when quest 93362 is active
  > KILL 4 Terrible Tulip.
  complete 93362 objective=3 when quest 93362 is active
  > KILL 20 Malevolent Marigold.
  > Roses and Tulips grow at 57-73, 65-83. Do not walk over Marigolds: they trample and hurt you (about 200 damage).
  goto "Shen'dralas" 70.2 79.7 radius=20 optional
  complete 93341 when quest 93341 is active
  > The pedestal is at 70.2 79.7.

step "TURN IN [Word of the Woods] to Woodwyrd." when quest 93594 is active
  label: shdh_93594_turnin
  goto "Shen'dralas" 69.9 71.8 radius=20 optional
  turnin 93594
  note: SKIP [Rot and Regret], Woodwyrd's follow-up: it is a Maraudon dungeon quest (Vial of Earth Song Water). [Passing the Blame] is offered separately just below if Woodwyrd has it.

step "ACCEPT [Passing the Blame] from Woodwyrd." when (quest 93601 is not completed and quest 93601 is not active) and quest 93594 is completed
  label: shdh_93601_accept
  optional
  goto "Shen'dralas" 69.9 71.8 radius=20 optional
  accept 93601
  note: OPTIONAL. Woodwyrd may offer [Passing the Blame] only after [Rot and Regret]. If it is offered, take it: it is a talk quest to Kog'thug the Brave (72.7, 31.3) that this guide hands in on the way out (about 950 yd extra). Its follow-ups are dungeon quests and are skipped. Kog'thug may be hostile to the Horde; if he is, abandon the quest.

step "TURN IN [Forlorn Gardens] to Mithera." when quest 93341 is active and quest 93341 is complete
  label: shdh_93341_turnin
  goto "Shen'dralas" 53.0 76.0 radius=20 optional
  turnin 93341

step "TURN IN [What They've Done to My Peonies] to Mithera." when (quest 93362 is active) and quest 93362 is complete
  label: shdh_93362_turnin
  goto "Shen'dralas" 53.0 76.0 radius=20 optional
  turnin 93362

step "MINE 10 Spectral Iron Ore from Spectral Iron Deposits on the stone hillsides around the temple." when quest 93546 is active and quest 93546 is not complete
  label: shdh_93546_obj
  goto "Shen'dralas" 40.1 73.7 radius=20 optional
  goto "Shen'dralas" 36.0 74.0 radius=20 optional
  complete 93546
  note: Deposits lie all around the temple hills (one here at 40.1 73.7, another at 30.2 54.1) and do not show on the minimap.

step "INVESTIGATE the Outcast Hideaway for [Checking Things Out]." when quest 93122 is active and quest 93122 is not complete
  label: shdh_93122_obj_b
  goto "Shen'dralas" 34.9 74.8 radius=15 optional
  complete 93122
  > Walk into the outcast camp to the large tent, down the gentle slope west of the ore deposit.
  note: The Outcast Hideaway is the large tent at 34.9 74.8, inside the outcast centaur camp (Outcast Scouts are not elite). Walk into the tent entrance.
  note: SKIP [Going Home] at the Outcast Hideaway: optional escort. If already accepted, the escort step remains available.

step "If it has not ticked: the large tent at the west end of the outcast camp." when quest 93122 is active and quest 93122 is not complete
  label: shdh_93122_obj_w
  optional
  goto "Shen'dralas" 29.6 71.1 radius=15 optional
  complete 93122
  note: If the first tent did not count, try the large tent near 29, 71. Skip this step if the quest already shows complete.

step "ESCORT Rokren out of the Outcast Hideaway for [Going Home]." when quest 93125 is active and quest 93125 is not complete
  label: shdh_93125_obj
  optional
  goto "Shen'dralas" 34.2 77.9 radius=20 optional
  complete 93125
  note: If he dies, abandon and re-take it, or skip it. Hand it to Nerlokh when you leave the zone.

step "GO TO the second Spectral Iron Deposit if you still need ore." when quest 93546 is active and quest 93546 is not complete
  label: shdh_93546_obj2
  optional
  goto "Shen'dralas" 30.2 54.1 radius=20 optional
  complete 93546

step "TURN IN [Spectral Iron Ore] to Vindael." when (quest 93546 is active) and quest 93546 is complete
  label: shdh_93546_turnin
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  turnin 93546

step "ACCEPT [Tempered Expectations] from Vindael." when (quest 96060 is not completed and quest 96060 is not active) and quest 93546 is completed
  label: shdh_96060_accept
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  accept 96060

step "WEAKEN Blind Screechers to 20% health or lower and USE the Phantasmal Blade to finish 8." when game is forever and quest 96060 is active and quest 96060 is not complete
  label: shdh_north_mid
  goto "Shen'dralas" 46.7 61.0 radius=20
  goto "Shen'dralas" 49.9 62.6 radius=20 optional
  goto "Shen'dralas" 47.0 53.0 radius=20 optional
  use 271992 when item 271992 >= 1
  complete 96060 when quest 96060 is active
  > KILL 8 Blind Screecher with the blade.
  note: Target a normal bat; reduce its health without killing it, USE the quest blade, and repeat until eight credits. Bears at 46.6,50.8 also qualify; avoid elite protectors.

step "Optional: kill the Prowler for the Partially Digested Collar while passing." when quest 93568 is not completed and quest 93568 is not active and item 259461 < 1
  label: shdh_collar_optional
  optional
  goto "Shen'dralas" 51.8 59.2 radius=20 optional
  collect 259461 count=1 for=93568
  note: If unsafe or the Prowler is absent, skip. The collar starts a separate quest.

step "Collect the Depleted Crystal Heart from Decrepit Pylon Protectors." when quest 99257 is active and quest 99257 is not complete
  label: shdh_crystal_heart
  goto "Shen'dralas" 45.6 41.6 radius=20 optional when quest 99257 is active
  complete 99257 when quest 99257 is active
  > LOOT 1 Depleted Crystal Heart from Decrepit Pylon Protectors.
  note: Check 44.9,44.5; 46.9,43.5; and 45.6,41.6 for the protectors.

step "ACCEPT [Partially Digested Collar] from the collar in your bags." when item 259461 >= 1 and quest 93568 is not completed and quest 93568 is not active
  label: shdh_93568_accept
  use 259461
  accept 93568

step "INVESTIGATE the Magram Front for [Checking Things Out] if it is still not complete." when quest 93122 is active and quest 93122 is not complete
  label: shdh_93122_obj_m
  optional
  goto "Shen'dralas" 60.0 54.0 radius=15 optional
  complete 93122
  note: The Magram Front is the large tent around 60, 54. Corpsefeeders (ELITE) roam 40-73, 14-54: look before you ride in.

step "TURN IN [Partially Digested Collar] to Liranne." when quest 93568 is active
  label: shdh_93568_turnin
  goto "Shen'dralas" 47.4 66.2 radius=20 optional
  turnin 93568

step "TURN IN [Tempered Expectations] to Vindael." when quest 96060 is active and quest 96060 is complete
  label: shdh_96060_turnin
  goto "Shen'dralas" 42.1 79.1 radius=20 optional
  turnin 96060

step "TURN IN [A Heart of Crystal] to Historian Biraxas." when (quest 99257 is active) and quest 99257 is complete
  label: shdh_99257_turnin
  goto "Shen'dralas" 45.7 77.6 radius=20 optional
  turnin 99257

step "GO NORTH-EAST to Kog'thug the Brave at Bristleback Retreat. (1/5)" when quest 93601 is active
  label: shdh_to_kogthug_01
  goto "Shen'dralas" 47.5 61.1 radius=20
  note: Only if you took [Passing the Blame].

step "GO NORTH-EAST to Kog'thug the Brave at Bristleback Retreat. (2/5)" when quest 93601 is active
  label: shdh_to_kogthug_02
  goto "Shen'dralas" 56.0 50.0 radius=20

step "GO NORTH-EAST to Kog'thug the Brave at Bristleback Retreat. (3/5)" when quest 93601 is active
  label: shdh_to_kogthug_03
  goto "Shen'dralas" 64.6 38.8 radius=20

step "GO NORTH-EAST to Kog'thug the Brave at Bristleback Retreat. (4/5)" when quest 93601 is active
  label: shdh_to_kogthug_04
  goto "Shen'dralas" 71.2 35.7 radius=20

step "GO NORTH-EAST to Kog'thug the Brave at Bristleback Retreat. (5/5)" when quest 93601 is active
  label: shdh_to_kogthug_05
  goto "Shen'dralas" 73.0 31.1 radius=20

step "TURN IN [Passing the Blame] to Kog'thug the Brave." when quest 93601 is active
  label: shdh_93601_turnin
  optional
  goto "Shen'dralas" 73.0 31.1 radius=20 optional
  turnin 93601
  note: SKIP his follow-up [Agamaggan's Blood]: Razorfen Downs dungeon quest (Virulent Blood of Agamaggan). SKIP [Not on Squealing Terms]: it needs the Virulent Blood of Agamaggan from Razorfen Downs.

step "GO WEST along the north of the zone to Nerlokh. (1/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4k_01
  goto "Shen'dralas" 71.0 27.1 radius=20

step "GO WEST along the north of the zone to Nerlokh. (2/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4k_02
  goto "Shen'dralas" 64.9 23.7 radius=20

step "GO WEST along the north of the zone to Nerlokh. (3/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4k_03
  goto "Shen'dralas" 56.4 24.3 radius=20

step "GO WEST along the north of the zone to Nerlokh. (4/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4k_04
  goto "Shen'dralas" 47.9 24.8 radius=20

step "GO WEST along the north of the zone to Nerlokh. (5/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4k_05
  goto "Shen'dralas" 45.1 28.8 radius=20

step "GO WEST along the north of the zone to Nerlokh. (6/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4k_06
  goto "Shen'dralas" 37.1 28.4 radius=20

step "GO WEST along the north of the zone to Nerlokh. (7/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4k_07
  goto "Shen'dralas" 29.1 28.0 radius=20

step "GO WEST along the north of the zone to Nerlokh. (8/8)" when quest 93601 is completed and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4k_08
  goto "Shen'dralas" 21.2 23.2 radius=20

step "LEAVE the south: north past Mordent to the Valley of Bones and Nerlokh. (1/6)" when quest 93601 is not completed and quest 93601 is not active and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4_01
  goto "Shen'dralas" 47.2 67.0 radius=20
  note: About 1,100 yd. There is no flight master in Shen'dralas.

step "LEAVE the south: north past Mordent to the Valley of Bones and Nerlokh. (2/6)" when quest 93601 is not completed and quest 93601 is not active and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4_02
  goto "Shen'dralas" 46.9 54.5 radius=20

step "LEAVE the south: north past Mordent to the Valley of Bones and Nerlokh. (3/6)" when quest 93601 is not completed and quest 93601 is not active and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4_03
  goto "Shen'dralas" 43.6 34.2 radius=20

step "LEAVE the south: north past Mordent to the Valley of Bones and Nerlokh. (4/6)" when quest 93601 is not completed and quest 93601 is not active and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4_04
  goto "Shen'dralas" 41.9 31.3 radius=20

step "LEAVE the south: north past Mordent to the Valley of Bones and Nerlokh. (5/6)" when quest 93601 is not completed and quest 93601 is not active and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4_05
  goto "Shen'dralas" 29.1 28.0 radius=20

step "LEAVE the south: north past Mordent to the Valley of Bones and Nerlokh. (6/6)" when quest 93601 is not completed and quest 93601 is not active and (quest 93122 is active or quest 93125 is active)
  label: shdh_to_nerlokh4_06
  goto "Shen'dralas" 21.2 23.2 radius=20

step "TURN IN [Checking Things Out] to Nerlokh." when quest 93122 is active and quest 93122 is complete
  label: shdh_93122_turnin
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93122

step "TURN IN [Going Home] to Nerlokh." when (quest 93125 is active) and quest 93125 is complete
  label: shdh_93125_turnin
  optional
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  turnin 93125

step "ACCEPT [Khan Jehn] from Nerlokh." when (quest 93128 is not completed and quest 93128 is not active) and quest 93122 is completed and quest 93062 is completed
  label: shdh_93128_accept
  goto "Shen'dralas" 21.2 23.2 radius=20 optional
  accept 93128

step "GO NORTH-EAST out of the Valley of Bones to Khan Jehn. (1/4)" when quest 93128 is active or quest 1374 is active
  label: shdh_to_khan_01
  goto "Shen'dralas" 22.0 10.6 radius=20

step "GO NORTH-EAST out of the Valley of Bones to Khan Jehn. (2/4)" when quest 93128 is active or quest 1374 is active
  label: shdh_to_khan_02
  goto "Shen'dralas" 25.5 6.3 radius=20

step "GO NORTH-EAST out of the Valley of Bones to Khan Jehn. (3/4)" when quest 93128 is active or quest 1374 is active
  label: shdh_to_khan_03
  goto "Shen'dralas" 37.7 2.7 radius=20

step "GO NORTH-EAST out of the Valley of Bones to Khan Jehn. (4/4)" when quest 93128 is active or quest 1374 is active
  label: shdh_to_khan_04
  goto "Shen'dralas" 37.0 4.2 radius=20

step "KILL Khan Jehn at the south end of Magram Village for [Khan Jehn]." when quest 93128 is active or quest 1374 is active
  label: shdh_93128_obj
  goto "Shen'dralas" 37.0 4.2 radius=20 optional
  complete 93128 objective=1 when quest 93128 is active
  complete 1374 when quest 1374 is active
  note: Khan Jehn (not elite) stands at 37.0 4.2 inside Magram Village's southern camp. If he is not up, wait at his tent.

step "GO WEST to Uthek the Wise. (1/9)" when quest 93128 is active or quest 1374 is active
  label: shdh_to_uthek_final_01
  goto "Shen'dralas" 38.0 3.0 radius=20

step "GO WEST to Uthek the Wise. (2/9)" when quest 93128 is active or quest 1374 is active
  label: shdh_to_uthek_final_02
  goto "Desolace" 65.0 79.2 radius=20

step "GO WEST to Uthek the Wise. (3/9)" when quest 93128 is active or quest 1374 is active
  label: shdh_to_uthek_final_03
  goto "Desolace" 59.8 78.6 radius=20

step "GO WEST to Uthek the Wise. (4/9)" when quest 93128 is active or quest 1374 is active
  label: shdh_to_uthek_final_04
  goto "Desolace" 54.5 78.0 radius=20

step "GO WEST to Uthek the Wise. (5/9)" when quest 93128 is active or quest 1374 is active
  label: shdh_to_uthek_final_05
  goto "Desolace" 52.4 76.3 radius=20

step "GO WEST to Uthek the Wise. (6/9)" when quest 93128 is active or quest 1374 is active
  label: shdh_to_uthek_final_06
  goto "Desolace" 47.3 75.5 radius=20

step "GO WEST to Uthek the Wise. (7/9)" when quest 93128 is active or quest 1374 is active
  label: shdh_to_uthek_final_07
  goto "Desolace" 43.9 75.6 radius=20

step "GO WEST to Uthek the Wise. (8/9)" when quest 93128 is active or quest 1374 is active
  label: shdh_to_uthek_final_08
  goto "Desolace" 41.5 77.7 radius=20

step "GO WEST to Uthek the Wise. (9/9)" when quest 93128 is active or quest 1374 is active
  label: shdh_to_uthek_final_09
  goto "Desolace" 36.2 79.2 radius=20

step "TURN IN [Khan Jehn] to Uthek the Wise." when (quest 93128 is active) and quest 93128 is complete
  label: shdh_93128_turnin
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 93128

step "TURN IN [Khan Jehn] to Uthek the Wise." when (quest 1374 is active) and quest 1374 is complete
  label: shdh_1374_turnin
  optional
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1374
  note: SKIP [Khan Hratha], which Uthek offers next: it is a group quest.

step "GO WEST to Shadowprey Village. (1/4)"
  label: shdh_to_fp_out_01
  goto "Desolace" 32.4 78.1 radius=20

step "GO WEST to Shadowprey Village. (2/4)"
  label: shdh_to_fp_out_02
  goto "Desolace" 28.7 77.0 radius=20

step "GO WEST to Shadowprey Village. (3/4)"
  label: shdh_to_fp_out_03
  goto "Desolace" 24.3 72.3 radius=20

step "GO WEST to Shadowprey Village. (4/4)"
  label: shdh_to_fp_out_04
  goto "Desolace" 21.6 74.0 radius=20

step "FLY Shadowprey Village to Brackenwall Village for Chapter 18."
  label: shdh_fly_out
  goto "Desolace" 21.6 74.0 radius=20 optional
  fly "Brackenwall Village"
  note: Chapter 18 starts while you are in the air; its Booty Bay boat step shows during the flight and disappears when you land in Dustwallow Marsh. Then hand in Marg Speaks at Brackenwall.
]])
