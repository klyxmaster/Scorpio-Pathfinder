ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1411 "Durotar"
  quest 787 "The New Horde"
  quest 788 "Cutting Teeth"
  quest 789 "Sting of the Scorpid"
  quest 790 "Sarkoth"
  quest 792 "Vile Familiars"
  quest 794 "Burning Blade Medallion"
  quest 804 "Sarkoth"
  quest 805 "Report to Sen'jin Village"
  quest 1485 "Vile Familiars"
  quest 1499 "Vile Familiars"
  quest 2161 "A Peon's Burden"
  quest 4402 "Galgar's Cactus Apple Surprise"
  quest 4641 "Your Place in the World"
  quest 5441 "Lazy Peons"
  quest 5843 "Welcome!"
  quest 6394 "Thazz'ril's Pick"
  quest 96652 "The Adventurer"
  quest 97279 "Wayward Weapons"
  quest 2383 "Simple Parchment"
  quest 3087 "Etched Parchment"
  quest 3088 "Encrypted Parchment"
  quest 3089 "Rune-Inscribed Parchment"
  quest 98576 "Glyphic Parchment"
  quest 3090 "Tainted Parchment"
  quest 3065 "Simple Tablet"
  quest 3082 "Etched Tablet"
  quest 3083 "Encrypted Tablet"
  quest 3085 "Hallowed Tablet"
  quest 3084 "Rune-Inscribed Tablet"
  quest 3086 "Glyphic Tablet"
  quest 98575 "Tainted Tablet"
  item 14649 "Valley of Trials Gift Voucher"

guide h-01-valley-of-trials
title: Chapter 01: Valley of Trials (1-6)
group: Scorpio Starting
games: classic, forever
faction: horde
races: orc, troll
levels: 1-6
version: 12
next: h-02-durotar

step "ACCEPT [Your Place in the World] from Kaltunk (43.3, 68.5)." when quest 787 is not active and quest 787 is not completed and quest 4641 is not completed and quest 4641 is not active
  label: book0001
  goto "Durotar" 43.3 68.5 radius=20 optional
  accept 4641

step "TURN IN [Your Place in the World] to Gornek (42.1, 68.3)." when quest 4641 is active
  label: book0002
  goto "Durotar" 42.1 68.3 radius=20 optional
  turnin 4641

step "TURN IN [The New Horde] to Gornek (42.1, 68.3)." when quest 787 is active
  label: new_horde_delivery
  goto "Durotar" 42.1 68.3 radius=20 optional
  turnin 787

step "ACCEPT [Cutting Teeth] from Gornek (42.1, 68.3)." when quest 788 is not completed and quest 788 is not active
  label: book0003
  goto "Durotar" 42.1 68.3 radius=20 optional
  accept 788

step "ACCEPT [Wayward Weapons] from Gornek (42.1, 68.3)." when game is forever and quest 97279 is not completed and quest 97279 is not active
  label: forever97279accept
  goto "Durotar" 42.1 68.3 radius=20 optional
  accept 97279

step "KILL Mottled Boars and COLLECT applicable quest items in the eastern Valley." when quest 788 is active or (game is forever and quest 97279 is active)
  label: book0005_farm
  goto "Durotar" 44 67 radius=45 optional when game is forever and quest 97279 is active and quest 97279 is not complete
  goto "Durotar" 44.2 65.4 radius=45 optional when quest 788 is active and quest 788 is not complete
  complete 788 when quest 788 is active
    > Kill 10 Mottled Boars (44.2, 65.4)
  complete 97279 when game is forever and quest 97279 is active
    > Collect 6 Abandoned Training Weapons (44.0, 67.0)
  note: Complete the applicable objectives together before returning to the Den.
  note: Look for training weapons on the ground south toward 44.2, 71.3 as well as near the boars.

step "TURN IN [Cutting Teeth] to Gornek (42.1, 68.3)." when (quest 788 is active) and quest 788 is complete
  label: book0006
  goto "Durotar" 42.1 68.3 radius=20 optional
  turnin 788
  note: Approach the Den mouth at 42.4, 68.6 before entering.
  note: SKIP class introductions [Simple Parchment], [Etched Parchment], [Encrypted Parchment], [Rune-Inscribed Parchment], [Glyphic Parchment], [Tainted Parchment], [Simple Tablet], [Etched Tablet], [Encrypted Tablet], [Hallowed Tablet], [Rune-Inscribed Tablet], [Glyphic Tablet], [Tainted Tablet]. Use the separate class guide.
  note: Warlock: [Vile Familiars] (1485 and 1499) is a class-specific alternative prerequisite for Burning Blade Medallion. Use the separate class guide if you wish to unlock that chain; the main route continues without it.

step "ACCEPT [Sting of the Scorpid] from Gornek (42.1, 68.3)." when quest 789 is not completed and quest 789 is not active
  label: book0007
  goto "Durotar" 42.1 68.3 radius=20 optional
  accept 789

step "TURN IN [Wayward Weapons] to Kzan Thornslash (40.5, 68.0)." when (game is forever and quest 97279 is active) and quest 97279 is complete
  label: forever97279turnin
  goto "Durotar" 40.5 68 radius=20 optional
  turnin 97279

step "USE the Valley of Trials Gift Voucher to accept [Welcome!]." when item 14649 >= 1 and quest 5843 is not completed and quest 5843 is not active
  label: welcome_accept
  optional
  use 14649
  accept 5843

step "TURN IN [Welcome!] to Magga (43.0, 69.4)." when quest 5843 is active
  label: welcome_turnin
  goto "Durotar" 43 69.4 radius=20 optional
  turnin 5843

step "ACCEPT [Galgar's Cactus Apple Surprise] from Galgar (42.7, 67.2)." when quest 4402 is not completed and quest 4402 is not active
  label: book0008
  goto "Durotar" 42.7 67.2 radius=20 optional
  accept 4402

step "ACCEPT [Vile Familiars] from Zureetha Fargaze (42.8, 69.1)." when level >= 2 and class is not warlock and quest 792 is not completed and quest 792 is not active
  label: book0004a
  goto "Durotar" 42.8 69.1 radius=20 optional
  accept 792

step "ACCEPT [Lazy Peons] from Foreman Thazz'ril (44.6, 68.7)." when level >= 3 and quest 5441 is not completed and quest 5441 is not active
  label: book0004
  goto "Durotar" 44.6 68.7 radius=20 optional
  accept 5441

step "ACCEPT [Sarkoth] from Hana'zua (40.6, 62.6)." when quest 790 is not completed and quest 790 is not active
  label: book0016
  goto "Durotar" 40.6 62.6 radius=20 optional
  accept 790

step "COLLECT apples and scorpid tails, wake Lazy Peons and defeat Vile Familiars." when quest 789 is active or quest 4402 is active or quest 5441 is active or quest 792 is active
  label: book0009_farm
  goto "Durotar" 42.6 62.4 radius=45 optional when quest 789 is active and quest 789 is not complete
  goto "Durotar" 43.8 62.2 radius=45 optional when quest 4402 is active and quest 4402 is not complete
  goto "Durotar" 43.8 60.7 radius=45 optional when quest 5441 is active and quest 5441 is not complete
  goto "Durotar" 44 57 radius=45 optional when (quest 792 is active and quest 792 is not complete)
  complete 789 when quest 789 is active
    > Collect 10 Scorpid Worker Tails (42.6, 62.4)
  complete 4402 when quest 4402 is active
    > Collect 10 Cactus Apples (43.8, 62.2)
  use 16114 when quest 5441 is active and quest 5441 is not complete
  complete 5441 when quest 5441 is active
    > Wake 5 sleeping Lazy Peons using Foreman's Blackjack (43.8, 60.7)
  complete 792 when quest 792 is active
    > Kill 12 Vile Familiars (44.0, 57.0)
  note: Work on all active objectives as you explore north toward the Burning Blade Coven. Do not attack the peons.

step "KILL Sarkoth and loot Sarkoth's Mangled Claw (40.5, 66.8)." when quest 790 is active
  label: book0020
  goto "Durotar" 40.5 66.8 radius=20 optional
  complete 790

step "TURN IN [Sarkoth] to Hana'zua (40.6, 62.6)." when (quest 790 is active) and quest 790 is complete
  label: book0021
  goto "Durotar" 40.6 62.6 radius=20 optional
  turnin 790

step "ACCEPT [Sarkoth] from Hana'zua (40.6, 62.6)." when quest 790 is completed and quest 804 is not completed and quest 804 is not active
  label: book0022
  goto "Durotar" 40.6 62.6 radius=20 optional
  accept 804

step "TURN IN [Galgar's Cactus Apple Surprise] to Galgar." when quest 4402 is active and quest 4402 is complete
  label: valley_return_circuit
  goto "Durotar" 42.7 67.2 radius=20 optional
  turnin 4402

step "TURN IN [Sting of the Scorpid] to Gornek." when quest 789 is active and quest 789 is complete
  label: cp25_turnin_789
  goto "Durotar" 42.1 68.3 radius=20 optional
  turnin 789

step "TURN IN [Sarkoth] to Gornek (42.1, 68.3)." when quest 804 is active
  label: cp25_sarkoth_turnin
  goto "Durotar" 42.1 68.3 radius=20 optional
  turnin 804

step "TURN IN [Vile Familiars] to Zureetha Fargaze." when quest 792 is active and quest 792 is complete
  label: cp41_early_vile_turnin
  goto "Durotar" 42.8 69.1 radius=20 optional
  turnin 792

step "REACH level 3 if needed after turning in the initial hunts, if still needed for Lazy Peons (44.2, 65.4)." when level < 3
  label: book0008a
  goto "Durotar" 44.2 65.4 radius=20 optional
  grind 3

step "ACCEPT [Vile Familiars] from Zureetha Fargaze if not yet accepted." when level >= 2 and class is not warlock and quest 792 is not completed and quest 792 is not active
  label: cp41_vile_retry
  goto "Durotar" 42.8 69.1 radius=20 optional
  accept 792

step "ACCEPT [Lazy Peons] from Foreman Thazz'ril if not yet accepted." when level >= 3 and quest 5441 is not completed and quest 5441 is not active
  label: cp41_peon_retry
  goto "Durotar" 44.6 68.7 radius=20 optional
  accept 5441

step "Finish any outstanding [Lazy Peons] and [Vile Familiars] objectives on the northern route." when (quest 5441 is active and quest 5441 is not complete) or (quest 792 is active and quest 792 is not complete)
  label: cp41_north_recovery
  goto "Durotar" 43.8 60.7 radius=45 optional when quest 5441 is active and quest 5441 is not complete
  use 16114 when quest 5441 is active and quest 5441 is not complete
  complete 5441 when quest 5441 is active and quest 5441 is not complete
  > Wake 5 sleeping Lazy Peons using Foreman's Blackjack.
  goto "Durotar" 44 57 radius=45 optional when quest 792 is active and quest 792 is not complete
  complete 792 when quest 792 is active and quest 792 is not complete
  > Kill 12 Vile Familiars.

step "TURN IN [Vile Familiars] to Zureetha Fargaze." when quest 792 is active and quest 792 is complete
  label: cp25_turnin_792
  goto "Durotar" 42.8 69.1 radius=20 optional
  turnin 792

step "ACCEPT [Burning Blade Medallion] from Zureetha Fargaze (42.8, 69.1)." when (quest 792 is completed or quest 1499 is completed) and quest 794 is not completed and quest 794 is not active
  label: book0017
  goto "Durotar" 42.8 69.1 radius=20 optional
  accept 794

step "TURN IN [Lazy Peons] to Foreman Thazz'ril." when quest 5441 is active and quest 5441 is complete
  label: cp25_turnin_5441
  goto "Durotar" 44.6 68.7 radius=20 optional
  turnin 5441

step "ACCEPT [Thazz'ril's Pick] from Foreman Thazz'ril (44.6, 68.7)." when quest 5441 is completed and quest 6394 is not completed and quest 6394 is not active
  label: book0015
  goto "Durotar" 44.6 68.7 radius=20 optional
  accept 6394

step "Approach the coven from the south." when (quest 6394 is active and quest 6394 is not complete) or (quest 794 is active and quest 794 is not complete)
  label: covenPath
  goto "Durotar" 44.46 60.40 radius=20

step "ENTER the Burning Blade Coven" when (quest 6394 is active and quest 6394 is not complete) or (quest 794 is active and quest 794 is not complete)
  label: cave_entrance
  goto "Durotar" 45.3 56.7 radius=15
  note: Enter the cave and follow the passage inside.

step "Follow the tunnel to the first bend." when (quest 6394 is active and quest 6394 is not complete) or (quest 794 is active and quest 794 is not complete)
  label: covenFork
  goto "Durotar" 44.77 54.53 radius=20

step "LOOT Thazz'ril's Pick and defeat Yarrog Baneshadow in Burning Blade Coven." when quest 6394 is active or quest 794 is active
  label: book0018_cave  
  goto "Durotar" 43.70 53.70 radius=15 optional when quest 6394 is active and quest 6394 is not complete
  goto "Durotar" 42.76 52.70 radius=15 optional when quest 794 is active and quest 794 is not complete
  complete 6394 when quest 6394 is active
    > Loot Thazz'ril's Pick (43.7, 53.8)
  complete 794 when quest 794 is active
    > Kill Yarrog Baneshadow and loot the Burning Blade Medallion (42.7, 53.0)
    > If not found, check nearby at 42.6, 53.0 or 43.0, 53.3.
  note: Complete both cave objectives before returning. Forever: After turning in Burning Blade Medallion, pick up the Lost Journal from the barrel beside Zureetha.

step "Retrace the tunnel to the bend." when (quest 6394 is active and quest 6394 is complete) or (quest 794 is active and quest 794 is complete)
  label: covenBack
  goto "Durotar" 44.77 54.53 radius=20
  requires: cave_entrance

step "Leave the coven and head back toward the Den." when (quest 6394 is active and quest 6394 is complete) or (quest 794 is active and quest 794 is complete)
  label: covenExit
  goto "Durotar" 45.33 56.47 radius=20
  requires: covenBack

step "TURN IN [Thazz'ril's Pick] to Foreman Thazz'ril (44.6, 68.7)." when (quest 6394 is active) and quest 6394 is complete
  label: book0024
  goto "Durotar" 44.6 68.7 radius=20 optional
  turnin 6394

step "TURN IN [Burning Blade Medallion] to Zureetha Fargaze (42.8, 69.1)." when (quest 794 is active) and quest 794 is complete
  label: book0025
  goto "Durotar" 42.8 69.1 radius=20 optional
  turnin 794
  note: Approach the Den mouth at 42.4, 68.6 before entering.

step "ACCEPT [The Adventurer] from the Lost Journal (42.8, 69.1)." when game is forever and level >= 4 and quest 794 is completed and quest 96652 is not completed and quest 96652 is not active
  label: forever96652accept
  goto "Durotar" 42.8 69.1 radius=20 optional
  accept 96652
  note: Click the Lost Journal on the barrel beside Zureetha before leaving the camp. Carry it to Brakk near Razor Hill (52.0, 47.3) during Guide 02.

step "ACCEPT [Report to Sen'jin Village] from Zureetha Fargaze (42.8, 69.1)." when quest 794 is completed and quest 805 is not completed and quest 805 is not active
  label: book0026
  goto "Durotar" 42.8 69.1 radius=20 optional
  accept 805

step "ACCEPT [The Adventurer] from the Lost Journal (42.8, 69.1)." when game is forever and level >= 4 and quest 794 is completed and quest 96652 is not completed and quest 96652 is not active
  label: cp23_journal_recovery
  goto "Durotar" 42.8 69.1 radius=20 optional
  accept 96652
  note: Click the Lost Journal on the barrel beside Zureetha before leaving the camp. Carry it to Brakk near Razor Hill (52.0, 47.3) during Guide 02.

step "ACCEPT [A Peon's Burden] from Ukor (52.1, 68.3)." when quest 2161 is not completed and quest 2161 is not active
  label: book0027
  goto "Durotar" 52.1 68.3 radius=20 optional
  accept 2161
  note: Carry Ukor's burden to Razor Hill.

step "TRAVEL to Sen'jin Village (55.9, 74.6)."
  label: senjin_arrive
  goto "Durotar" 55.9 74.6 radius=50
  note: Continue with Guide 02. Carry all delivery quests.
]])
