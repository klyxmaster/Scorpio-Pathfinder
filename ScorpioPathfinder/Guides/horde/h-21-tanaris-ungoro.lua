ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97540 "Oasis"
  item 12235 "Un'Goro Slime Sample"
  quest 4294 "... and a Batch of Ooze"
  item 8524 "Model 4711-FTZ Power Source"
  quest 841 "Another Power Source?"
  quest 3761 "Un'Goro Soil"
  quest 2662 "Noggenfogger Elixir"
  quest 3129 "Weapons of Spirit"
  quest 4494 "March of the Silithid"
  zone 1445 "Dustwallow Marsh"
  zone 1420 "Tirisfal Glades"
  zone 1458 "Undercity"
  zone 1427 "Searing Gorge"
  zone 1441 "Thousand Needles"
  zone 1444 "Feralas"
  zone 1446 "Tanaris"
  zone 1449 "Un'Goro Crater"
  zone 1454 "Orgrimmar"
  quest 81 "Ripple Delivery"
  quest 243 "Into the Field"
  quest 379 "Slake That Thirst"
  quest 654 "Tanaris Field Sampling"
  quest 864 "Return to Apothecary Zinge"
  quest 974 "Finding the Source"
  quest 980 "The New Springs"
  quest 1188 "Safety First"
  quest 1560 "Tooga's Quest"
  quest 2606 "In Good Taste"
  quest 2641 "Sprinkle's Secret Ingredient"
  quest 2661 "Delivery for Marin"
  quest 2741 "The Super Egg-O-Matic"
  quest 3063 "Vengeance on the Northspring"
  quest 3122 "Return to Witch Doctor Uzer'i"
  quest 3123 "Testing the Vessel"
  quest 3124 "Hippogryph Muisek"
  quest 3125 "Faerie Dragon Muisek"
  quest 3126 "Treant Muisek"
  quest 3127 "Mountain Giant Muisek"
  quest 3128 "Natural Materials"
  quest 3520 "Screecher Spirits"
  quest 3844 "It's a Secret to Everybody"
  quest 3845 "It's a Secret to Everybody"
  quest 3881 "Expedition Salvation"
  quest 3882 "Roll the Bones"
  quest 3883 "Alien Ecology"
  quest 3884 "Williden's Journal"
  quest 3908 "It's a Secret to Everybody"
  quest 4120 "The Strength of Corruption"
  quest 4145 "Larion and Muigin"
  quest 4147 "Marvon's Workshop"
  quest 4243 "Chasing A-Me 01"
  quest 4244 "Chasing A-Me 01"
  quest 4245 "Chasing A-Me 01"
  quest 4284 "Crystals of Power"
  quest 4285 "The Northern Pylon"
  quest 4287 "The Eastern Pylon"
  quest 4288 "The Western Pylon"
  quest 4289 "The Apes of Un'Goro"
  quest 4290 "The Fare of Lar'korwi"
  quest 4291 "The Scent of Lar'korwi"
  quest 4292 "The Bait for Lar'korwi"
  quest 4300 "Bone-Bladed Weapons"
  quest 4301 "The Mighty U'cha"
  quest 4321 "Making Sense of It"
  quest 4450 "Ledger from Tanaris"
  quest 4491 "A Little Help From My Friends"
  quest 4492 "Lost!"
  quest 4496 "Bungle in the Jungle"
  quest 4501 "Beware of Pterrordax"
  quest 4503 "Shizzle's Flyer"
  quest 4504 "Super Sticky"
  quest 7738 "Perfect Yeti Hide"
  item 11724 "Overdue Package"
  item 18972 "Perfect Yeti Hide"
  item 280459 "Crystal Infused Scale"
  quest 87492 "Uncanny Crystal"
  quest 87494 "Microcrystal Contamination"
  quest 92020 "Hol'anyee's Big Book of Big Lizards"
  quest 97530 "Dunemaul Dues"

guide h-21-tanaris-ungoro
title: Chapter 21: Tanaris, Visit 2 to Un'Goro Crater (47-52)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 47-52
version: 19
next: h-22-azshara-felwood

step "Fly to Undercity for the Orgrimmar zeppelin." when zone is "Searing Gorge"
  label: ucsg
  goto "Searing Gorge" 34.8 30.9 radius=20 optional
  fly "Undercity"

step "Fly to Undercity for the Orgrimmar zeppelin." when zone is "Swamp of Sorrows"
  label: ucsw
  goto "Swamp of Sorrows" 46 54 radius=20 optional
  fly "Undercity"

step "FLY to Undercity via available flight network, exit to the zeppelin tower, and board the Orgrimmar zeppelin."
  label: book0001
  goto "Tirisfal Glades" 61.8 59 radius=20

step "Stay aboard until Durotar."
  label: zep21
  enter "Durotar"

step "TURN IN [Ripple Delivery] to Dran Droffers." when quest 81 is active
  label: book0003
  goto "Orgrimmar" 59.5 36.6 radius=20 optional
  turnin 81

step "ACCEPT [Bone-Bladed Weapons] from Jes'rimon. [White Ravasaur claws  -  Un'Goro]" when quest 4300 is not completed and quest 4300 is not active
  label: book0004
  goto "Orgrimmar" 55.5 34.1 radius=20 optional
  accept 4300

step "ACCEPT [March of the Silithid] from Zilzibin Drumlore." when quest 4494 is not completed and quest 4494 is not active
  label: spf21_4494_accept
  goto "Orgrimmar" 56.27 46.67 radius=20 optional
  accept 4494
  > Inside the building.

step "Fly to Brackenwall for the Overdue Package." when quest 4450 is active and item 11724 < 1
  label: detour21
  goto "Orgrimmar" 45.1 63.9 radius=20 optional
  fly "Brackenwall Village"

step "Fly directly to Camp Mojache." when zone is "Orgrimmar" and (quest 4450 is not active or item 11724 >= 1)
  label: feralasFly
  goto "Orgrimmar" 45.1 63.9 radius=20 optional
  fly "Camp Mojache"

step "Loot the Overdue Package at Beezil's Wreck." when quest 4450 is active and item 11724 < 1
  label: ledgerPackage
  goto "Dustwallow Marsh" 54.1 55.8 radius=20 optional
  collect 11724 count=1 for=4450

step "Return to Brackenwall and fly to Camp Mojache." when zone is "Dustwallow Marsh"
  label: fromBracken
  goto "Dustwallow Marsh" 35.6 31.8 radius=20 optional
  fly "Camp Mojache"

step "ACCEPT [Vengeance on the Northspring] from Talo Thornhoof." when quest 3063 is not completed and quest 3063 is not active
  label: book0024
  goto "Feralas" 76.2 43.8 radius=20 optional
  accept 3063

step "1481.a ACCEPT [The Strength of Corruption] (quest 4120; minimum level 47) from Talo Thornhoof (Feralas 76.2, 43.8). Carry into the upcoming Felwood circuit; its objectives overlap northern wildlife routes." when quest 4120 is not completed and quest 4120 is not active and level >= 47
  label: book0023
  goto "Feralas" 76.2 43.8 radius=20 optional
  accept 4120

step "KEEP collecting Natural Materials while doing the Feralas quests; finish any missing materials before returning to Uzer'i." when quest 3128 is active
  label: materialReminder

step "1479.c TURN IN [Testing the Vessel] to Witch Doctor Uzer'i (Feralas 74.4, 43.4)." when quest 3123 is active
  label: book0008
  goto "Feralas" 74.4 43.4 radius=20 optional
  turnin 3123

step "1479.d ACCEPT [Hippogryph Muisek] (quest 3124) from Witch Doctor Uzer'i (74.4, 43.4)." when quest 3124 is not completed and quest 3124 is not active and quest 3123 is completed
  label: book0009
  goto "Feralas" 74.4 43.4 radius=20 optional
  accept 3124

step "KILL 10 Frayfeather Hippogryphs and use the vessel on the corpses." when (quest 3124 is active) or (quest 3128 is active and quest 3128 is not complete)
  label: 1479.e
  goto "Feralas" 57.4 62.4 radius=20 optional
  use 9619
  complete 3124 when quest 3124 is active
  complete 3128 objective="Resilient Sinew" when quest 3128 is active
  complete 3128 objective="Metallic Fragments" when quest 3128 is active

step "1479.f TURN IN [Hippogryph Muisek] to Witch Doctor Uzer'i (74.4, 43.4)." when (quest 3124 is active) and quest 3124 is complete
  label: book0011
  goto "Feralas" 74.4 43.4 radius=20 optional
  turnin 3124

step "1479.g ACCEPT [Faerie Dragon Muisek] (quest 3125) from Witch Doctor Uzer'i (74.4, 43.4)." when quest 3125 is not completed and quest 3125 is not active and quest 3124 is completed
  label: book0012
  goto "Feralas" 74.4 43.4 radius=20 optional
  accept 3125

step "KILL Sprite Darters or Sprite Dragons and use the vessel on the corpses for 8 Faerie Dragon Muiseks." when (quest 3125 is active) or (quest 3128 is active and quest 3128 is not complete)
  label: 1479.h
  goto "Feralas" 69.4 46.8 radius=20 optional
  use 9620
  complete 3125 when quest 3125 is active
  complete 3128 objective="Encrusted Minerals" when quest 3128 is active

step "1479.i TURN IN [Faerie Dragon Muisek] to Witch Doctor Uzer'i (74.4, 43.4)." when (quest 3125 is active) and quest 3125 is complete
  label: book0014
  goto "Feralas" 74.4 43.4 radius=20 optional
  turnin 3125

step "1479.j ACCEPT [Treant Muisek] (quest 3126) from Witch Doctor Uzer'i (74.4, 43.4), if solo-safe." when quest 3126 is not completed and quest 3126 is not active and quest 3125 is completed
  label: book0015
  goto "Feralas" 74.4 43.4 radius=20 optional
  accept 3126

step "KILL 3 Wandering Forest Walkers and use the vessel on the corpses; Cursed Sycamores do not count." when (quest 3126 is active) or (quest 3128 is active and quest 3128 is not complete)
  label: 1479.k
  goto "Feralas" 55 40 radius=20 optional
  use 9606
  complete 3126 when quest 3126 is active
  complete 3128 objective="Splintered Log" when quest 3128 is active
  complete 3128 objective="Metallic Fragments" when quest 3128 is active

step "1479.l TURN IN [Treant Muisek] to Witch Doctor Uzer'i (74.4, 43.4)." when (quest 3126 is active) and quest 3126 is complete
  label: book0017
  goto "Feralas" 74.4 43.4 radius=20 optional
  turnin 3126

step "FINISH [Natural Materials] if any counter is still short." when quest 3128 is active and quest 3128 is not complete
  label: book0025
  goto "Feralas" 57.4 62.4 radius=45 optional when quest 3128 is active and quest 3128 is not complete
  complete 3128 objective="Resilient Sinew" when quest 3128 is active
  > Frayfeather hippogryphs: Resilient Sinew and Metallic Fragments
  goto "Feralas" 69.4 46.8 radius=45 optional when quest 3128 is active and quest 3128 is not complete
  complete 3128 objective="Encrusted Minerals" when quest 3128 is active
  > Sprite Darters: Encrusted Minerals
  goto "Feralas" 57.4 47.2 radius=45 optional when quest 3128 is active and quest 3128 is not complete
  complete 3128 objective="Splintered Log" when quest 3128 is active
  complete 3128 objective="Metallic Fragments" when quest 3128 is active
  > Wandering Forest Walkers: Splintered Log and Metallic Fragments
  note: Drop sources from Questie item data; the server DB has no drop rows for these items.

step "TURN IN [Natural Materials] to Witch Doctor Uzer'i." when quest 3128 is active and quest 3128 is complete
  label: book0034
  goto "Feralas" 74.4 43.4 radius=20 optional
  turnin 3128

step "SKIP [Mountain Giant Muisek] on the solo route. Elite giants." when quest 3127 is not completed and quest 3127 is not active
  label: book0018
  goto "Feralas" 74.4 43.4 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "KILL eligible mountain giants for 7 muiseks only if safely soloable; use the vessel on each corpse." when quest 3127 is active
  label: 1479.n
  goto "Feralas" 40.2 25.8 radius=20
  optional
  use 9621
  complete 3127 when quest 3127 is active

step "1479.o TURN IN [Mountain Giant Muisek] to Witch Doctor Uzer'i (74.4, 43.4). [IF COMPLETED]" when (quest 3127 is active and quest 3127 is complete) and quest 3127 is complete
  label: book0020
  goto "Feralas" 74.4 43.4 radius=20 optional
  turnin 3127
  optional

step "ACCEPT [Weapons of Spirit] from Witch Doctor Uzer'i." when quest 3127 is completed and quest 3128 is completed and quest 3129 is not completed and quest 3129 is not active
  label: spf21_3129_accept
  goto "Feralas" 74.42 43.37 radius=20 optional
  accept 3129

step "TURN IN [Weapons of Spirit] to Witch Doctor Uzer'i." when quest 3129 is active
  label: spf21_3129_turnin
  goto "Feralas" 74.42 43.37 radius=20 optional
  turnin 3129

step "Complete Vengeance on the Northspring" when (quest 3063 is active)
  label: grouped_book0029
  goto "Feralas" 40 12 radius=20 optional when quest 3063 is active
  complete 3063 objective=1 when quest 3063 is active
  complete 3063 objective=2 when quest 3063 is active
  complete 3063 objective=3 when quest 3063 is active
  complete 3063 objective=4 when quest 3063 is active
  note: KILL 4 Northspring Harpy; KILL 4 Northspring Roguefeather; KILL 4 Northspring Slayer; KILL 4 Northspring Windcaller.

step "IF Screecher Spirits remains active, kill Vale Screechers, use Yeh'kinya's Bramble on corpses and speak to 3 spirits." when quest 3520 is active
  label: book0033
  goto "Feralas" 55 55 radius=20

step "IF the Perfect Yeti Hide remains incomplete, kill Rage Scar yetis until it drops and use it to start the hidden quest. Turn in to Jangdor in Camp Mojache." when (quest 7738 is not completed) and quest 7738 is not active and item 18972 < 1
  label: 1491.a
  goto "Feralas" 53.6 31.9 radius=20 optional
  collect 18972 count=1

step "ACCEPT [Perfect Yeti Hide] from Perfect Yeti Hide" when (quest 7738 is not completed and quest 7738 is not active) and item 18972 >= 1
  label: yetiFallbackAccept
  goto "Feralas" 53.6 31.9 radius=20 optional
  use 18972
  accept 7738

step "TURN IN [Perfect Yeti Hide] to Jangdor Swiftstrider" when quest 7738 is active
  label: yetiFallbackTurn
  goto "Feralas" 74.4 42.9 radius=20 optional
  turnin 7738

step "TURN IN [Vengeance on the Northspring] to Talo Thornhoof." when (quest 3063 is active) and quest 3063 is complete
  label: book0036
  goto "Feralas" 76.2 43.8 radius=20 optional
  turnin 3063

step "FLY Camp Mojache  to  Gadgetzan (Feralas 75.4, 44.3)."
  label: book0037
  goto "Feralas" 75.4 44.3 radius=20 optional
  fly "Gadgetzan"

step "TURN IN [The Super Egg-O-Matic] at the machine in Gadgetzan." when item 8564 >= 1 and quest 2741 is not completed
  label: 1475.a
  goto "Tanaris" 52.4 27 radius=20 optional
  optional
  turnin 2741
  note: Insert the Hippogryph Egg; accept and immediately reward if the server opens an accept dialog first.

step "TURN IN [Into the Field] to Chief Engineer Bilgewhizzle." when quest 243 is active
  label: book0038
  goto "Tanaris" 52.5 28.5 radius=20 optional
  turnin 243

step "ACCEPT [Slake That Thirst] from Chief Engineer Bilgewhizzle." when quest 379 is not completed and quest 379 is not active and quest 243 is completed
  label: book0040
  goto "Tanaris" 52.5 28.5 radius=20 optional
  accept 379

step "TURN IN [Ledger from Tanaris] only once the ledger, 20 leg shafts, Overdue Package and Goodsteel's Balanced Flameberge are collected." when (quest 4450 is active) and quest 4450 is complete
  label: book0039
  goto "Tanaris" 51.5 28.8 radius=20 optional
  turnin 4450

step "TURN IN [Safety First] to Shreev. [IF CARRIED]" when quest 1188 is active
  label: book0041
  goto "Tanaris" 51 27.2 radius=20 optional
  turnin 1188

step "TURN IN [March of the Silithid] to Alchemist Pestlezugg." when quest 4494 is active
  label: spf21_4494_turnin
  goto "Tanaris" 50.89 26.96 radius=20 optional
  turnin 4494
  > Inside the building.

step "ACCEPT [Bungle in the Jungle] from Alchemist Pestlezugg." when quest 4496 is not completed and quest 4496 is not active
  label: book0042
  goto "Tanaris" 50.9 27 radius=20 optional
  accept 4496

step "ACCEPT [Super Sticky] from Tran'rek." when quest 4504 is not completed and quest 4504 is not active
  label: book0043
  goto "Tanaris" 51.6 26.8 radius=20 optional
  accept 4504

step "KILL Wastewander Thief / Wastewander Bandit / Wastewander Shadow Mage around (Tanaris 60.1, 23.4) until you have 5 Wastewander Water Pouch for [Slake That Thirst]. [Wastewander water pouches  -  on the way to the Un'Goro ramp]"
  label: book0044
  goto "Tanaris" 60.1 23.4 radius=20 optional

step "TURN IN [Slake That Thirst] to Chief Engineer Bilgewhizzle." when quest 379 is active
  label: book0045
  goto "Tanaris" 52.5 28.5 radius=20 optional
  turnin 379

step "ACCEPT [Another Power Source?] from Chief Engineer Bilgewhizzle if the original power source is missing and Field Sampling is not active." when quest 379 is completed and quest 654 is not active and quest 654 is not completed and item 8524 < 1 and quest 841 is not active
  label: cp68_power_accept
  goto "Tanaris" 52.5 28.5 radius=20 optional
  optional
  accept 841

step "Collect 10 Wastewander Water Pouches for the replacement power source." when quest 841 is active and quest 841 is not complete
  label: cp68_power_collect
  goto "Tanaris" 60.1 23.4 radius=20 optional
  collect 8483 count=10 for=841

step "TURN IN [Another Power Source?] to Chief Engineer Bilgewhizzle." when quest 841 is active and quest 841 is complete
  label: cp68_power_turnin
  goto "Tanaris" 52.5 28.5 radius=20 optional
  turnin 841

step "ACCEPT [Tanaris Field Sampling] by right-clicking Model 4711-FTZ Power Source in your bags. [the Power Source is the reward/loot  -  right-click it]" when quest 654 is not completed and quest 654 is not active and quest 379 is completed and item 8524 >= 1
  label: book0046
  use 8524
  accept 654

step "KILL Tanaris basilisks for untested samples; use each sample until 8 acceptable basilisk samples are collected." when quest 654 is active and quest 654 is not complete
  label: book0139
  goto "Tanaris" 49.6 34 radius=20 optional
  use 9437
  collect 9440 count=8 for=654
  note: Continue killing and testing samples until the full count is reached.

step "KILL Tanaris hyenas for untested samples; use each sample until 8 acceptable hyena samples are collected." when quest 654 is active and quest 654 is not complete
  label: book0140
  goto "Tanaris" 52.9 32.4 radius=20 optional
  use 9439
  collect 9441 count=8 for=654

step "KILL Tanaris scorpids for untested samples; use each sample until 8 acceptable scorpid samples are collected." when quest 654 is active and quest 654 is not complete
  label: book0141
  goto "Tanaris" 52.9 30.9 radius=20 optional
  use 9442
  collect 9438 count=8 for=654

step "Verify all 24 acceptable samples and the Field Testing Kit before returning to Gadgetzan." when quest 654 is active and quest 654 is not complete
  label: book0142
  complete 654

step "TURN IN [Tanaris Field Sampling] to Chief Engineer Bilgewhizzle." when quest 654 is active and quest 654 is complete
  label: book0147
  goto "Tanaris" 52.5 28.5 radius=20 optional
  turnin 654

step "SKIP [Tooga's Quest] on the solo route. Long exposed escort." when quest 1560 is not completed and quest 1560 is not active
  label: book0144
  goto "Tanaris" 31.8 74.1 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "TURN IN [Tooga's Quest] to Torta." when (quest 1560 is active and quest 1560 is complete) and quest 1560 is complete
  label: book0145
  goto "Tanaris" 66.6 25.7 radius=20 optional
  turnin 1560
  optional

step "ACCEPT [Oasis] from Tooga beside Torta." when game is forever and quest 1560 is completed and quest 97540 is not active and quest 97540 is not completed
  label: cp77_oasis_accept
  optional
  goto "Tanaris" 66.58 25.67 radius=20 optional
  accept 97540

step "TURN IN [Oasis] at Tooga's reunion spot." when game is forever and quest 97540 is active and quest 97540 is complete
  label: cp77_oasis_turnin
  goto "Tanaris" 66.58 25.67 radius=20 optional
  turnin 97540

step "TURN IN [Screecher Spirits] to Yeh'kinya. [IF NOT TURNED IN YET]" when quest 3520 is active
  label: book0146
  goto "Tanaris" 67 22.4 radius=20 optional
  turnin 3520

step "If still active, finish the Dunemaul Compound before leaving Tanaris." when quest 5863 is active and quest 5863 is not complete
  label: cp44_dunemaul_recovery
  goto "Tanaris" 41.5 57.8 radius=20 optional
  complete 5863 objective=3
  > Kill Gor'marok the Ravager.

step "TURN IN [The Dunemaul Compound] to Andi Lynn." when quest 5863 is active and quest 5863 is complete
  label: cp44_dunemaul_turn
  goto "Tanaris" 52.8 27.4 radius=20 optional
  turnin 5863

step "TURN IN [Dunemaul Dues] to Security Chief Bilgewhizzle." when game is forever and quest 97530 is active and quest 97530 is complete
  label: dues_end
  goto "Tanaris" 67.06 23.89 radius=20 optional
  turnin 97530


step "ACCEPT [Return to Apothecary Zinge] from Chief Engineer Bilgewhizzle. [carry to Apothecary Zinge, Undercity  -  Chapter 25]" when quest 864 is not completed and quest 864 is not active and quest 654 is completed
  label: book0148
  goto "Tanaris" 52.5 28.5 radius=20 optional
  accept 864

step "OBTAIN a crafted Mithril Casing from an engineer or the Auction House before entering Un'Goro; if unavailable, postpone the casing and escort stages."
  label: mithril
  goto "Tanaris" 52 28 radius=20
  optional

step "ENTER Un'Goro Crater via the southeastern ramp from Tanaris."
  label: book0050
  goto "Un'Goro Crater" 71.6 75.9 radius=20

step "PICK UP power crystals of all four colors as you travel, and keep Un'Goro Soil; complete color sets for Crystals of Power."
  label: crystalReminder

step "ACCEPT [The Apes of Un'Goro] from Torwa Pathfinder at the southeastern entrance." when quest 4289 is not completed and quest 4289 is not active
  label: book0067
  goto "Un'Goro Crater" 71.6 75.9 radius=20 optional
  accept 4289

step "ACCEPT [The Fare of Lar'korwi] from Torwa Pathfinder." when quest 4290 is not completed and quest 4290 is not active
  label: book0089
  goto "Un'Goro Crater" 71.6 75.9 radius=20 optional
  accept 4290

step "ACCEPT [Uncanny Crystal] from Torwa Pathfinder." when game is forever and quest 87492 is not active and quest 87492 is not completed and level >= 50
  label: uncanny
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  accept 87492

step "Search the small island below Torwa." when game is forever and quest 87492 is active and quest 87492 is not complete
  label: blue
  goto "Un'Goro Crater" 66.28 75.2 radius=20 optional
  complete 87492
  > Loot the Damaged Blue Crystal.
  note: This quest crystal is separate from the ordinary blue Power Crystals.

step "LOOT Piece of Threshadon Carcass from Fresh Threshadon Carcass." when quest 4290 is active
  label: book0093
  goto "Un'Goro Crater" 68.5 56.7 radius=20 optional
  complete 4290

step "Hunt for the Crystal Infused Scale." when game is forever and quest 87494 is not active and quest 87494 is not completed and item 280459 < 1
  label: scale_hunt
  goto "Un'Goro Crater" 64 63 radius=20 optional
  collect 280459 count=1
  note: Hunt Ravasaurs and Ravasaur Runners. Elder Diemetradons can also drop the scale.

step "ACCEPT [Microcrystal Contamination] from the Crystal Infused Scale." when game is forever and quest 87494 is not active and quest 87494 is not completed and item 280459 >= 1
  label: scale_start
  use 280459
  accept 87494

step "TURN IN [Microcrystal Contamination] to Torwa Pathfinder." when game is forever and quest 87494 is active
  label: scale_return
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  turnin 87494

step "TURN IN [Uncanny Crystal] to Torwa Pathfinder." when game is forever and quest 87492 is active and quest 87492 is complete
  label: crystal_return
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  turnin 87492

step "TURN IN [The Fare of Lar'korwi] to Torwa Pathfinder" when (quest 4290 is active) and quest 4290 is complete
  label: book0096
  goto "Un'Goro Crater" 71.6 75.9 radius=20 optional
  turnin 4290

step "ACCEPT [The Scent of Lar'korwi] from Torwa Pathfinder" when quest 4291 is not completed and quest 4291 is not active and quest 4290 is completed
  label: book0097
  goto "Un'Goro Crater" 71.6 75.9 radius=20 optional
  accept 4291

step "STAND on Ravasaur eggs to summon Lar'korwi Mates; kill and collect two pheromone glands." when quest 4291 is active
  label: book0098
  goto "Un'Goro Crater" 67 74 radius=20
  complete 4291 when quest 4291 is active

step "TURN IN [The Scent of Lar'korwi] to Torwa Pathfinder" when (quest 4291 is active) and quest 4291 is complete
  label: book0099
  goto "Un'Goro Crater" 71.6 75.9 radius=20 optional
  turnin 4291

step "ACCEPT [The Bait for Lar'korwi] from Torwa Pathfinder" when quest 4292 is not completed and quest 4292 is not active and quest 4291 is completed
  label: book0100
  optional
  goto "Un'Goro Crater" 71.6 75.9 radius=20 optional
  accept 4292

step "ACCEPT [It's a Secret to Everybody] from A Wrecked Raft" when quest 3844 is not completed and quest 3844 is not active
  label: book0047
  goto "Un'Goro Crater" 63.1 68.5 radius=20 optional
  accept 3844

step "TURN IN [It's a Secret to Everybody] to A Small Pack underwater" when quest 3844 is active
  label: book0048
  goto "Un'Goro Crater" 63.1 68.5 radius=20 optional
  turnin 3844

step "ACCEPT [It's a Secret to Everybody] from A Small Pack" when quest 3844 is completed and quest 3845 is not completed and quest 3845 is not active
  label: book0049
  goto "Un'Goro Crater" 63.1 68.5 radius=20 optional
  accept 3845

step "KEEP killing Ravasaurs until A Mangled Journal drops. Use the item to begin the hidden quest. Also loot white ravasaur claws for Bone-Bladed Weapons." when quest 3884 is not completed
  label: book0094
  goto "Un'Goro Crater" 60 71 radius=20
  use 11116

step "ACCEPT [Williden's Journal] by right-clicking A Mangled Journal in your bags. [IF DROPPED]" when quest 3884 is not completed and quest 3884 is not active
  label: book0095
  accept 3884

step "KILL Ravasaurs until you have 8 White Ravasaur Claws; carry to Jes'rimon in Orgrimmar." when quest 4300 is active
  label: claws
  goto "Un'Goro Crater" 65 70 radius=20 optional
  complete 4300

step "OPEN Torwa's Pouch and use Preserved Threshadon Meat and Pheromone Mixture at the flat rock; kill Lar'korwi for its head if safe." when quest 4292 is active
  label: book0101
  goto "Un'Goro Crater" 80 49 radius=20 optional
  use 11568
  use 11569
  use 11570
  complete 4292

step "TURN IN [The Bait for Lar'korwi] to Torwa Pathfinder" when quest 4292 is active and quest 4292 is complete
  label: book0102
  goto "Un'Goro Crater" 71.6 75.9 radius=20 optional
  turnin 4292
  optional

step "TAKE FP Gryfe, Marshal's Refuge (45.2, 5.8)."
  label: book0052
  goto "Un'Goro Crater" 45.2 5.8 radius=20 optional
  taxi "Marshal's Refuge"

step "ACCEPT [Larion and Muigin] from Larion." when quest 4145 is not completed and quest 4145 is not active
  label: book0054
  goto "Un'Goro Crater" 45.5 8.7 radius=20 optional
  accept 4145

step "ACCEPT [Expedition Salvation] from Williden Marshal." when quest 3881 is not completed and quest 3881 is not active
  label: book0055
  goto "Un'Goro Crater" 43.9 7.1 radius=20 optional
  accept 3881

step "ACCEPT [Roll the Bones] from Spark Nilminer." when quest 3882 is not completed and quest 3882 is not active
  label: book0056
  goto "Un'Goro Crater" 43.5 7.4 radius=20 optional
  accept 3882

step "ACCEPT [Shizzle's Flyer] from Shizzle." when quest 4503 is not completed and quest 4503 is not active
  label: book0057
  goto "Un'Goro Crater" 44.2 11.6 radius=20 optional
  accept 4503

step "ACCEPT [Alien Ecology] from Hol'anyee Marshal." when quest 3883 is not completed and quest 3883 is not active
  label: book0058
  goto "Un'Goro Crater" 43.9 7.2 radius=20 optional
  accept 3883

step "ACCEPT [Hol'anyee's Big Book of Big Lizards] from Hol'anyee Marshal." when game is forever and quest 92020 is not active and quest 92020 is not completed and level >= 55
  label: hyjal_book
  optional
  goto "Un'Goro Crater" 43.89 7.24 radius=20 optional
  accept 92020
  note: Optional. Deliver the book to Tiala Whitemane on Hyjal Summit during Chapter 26a.

step "ACCEPT [Lost!] from Spraggle Frock." when quest 4492 is not completed and quest 4492 is not active
  label: book0059
  goto "Un'Goro Crater" 43.6 8.5 radius=20 optional
  accept 4492

step "ACCEPT [Beware of Pterrordax] from Beware of Pterrordax." when quest 4501 is not completed and quest 4501 is not active
  label: book0060
  goto "Un'Goro Crater" 43.5 8.4 radius=20 optional
  accept 4501

step "ACCEPT [Crystals of Power] from J.D. Collie." when quest 4284 is not completed and quest 4284 is not active
  label: book0063
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  accept 4284

step "ACCEPT [Chasing A-Me 01] from Karna Remtravel." when quest 4243 is not completed and quest 4243 is not active
  label: book0064
  goto "Un'Goro Crater" 46.4 13.4 radius=20 optional
  accept 4243

step "TURN IN [It's a Secret to Everybody] to Linken." when quest 3845 is active
  label: book0065
  goto "Un'Goro Crater" 44.7 8.1 radius=20 optional
  turnin 3845

step "ACCEPT [It's a Secret to Everybody] from Linken. Carry to Donova Snowden (Winterspring, upcoming Winterspring visit)." when quest 3908 is not completed and quest 3908 is not active and quest 3845 is completed
  label: book0066
  goto "Un'Goro Crater" 44.7 8.1 radius=20 optional
  accept 3908

step "KILL 5 Bloodpetal Lasher around (58.9, 37.1) for [Larion and Muigin]." when quest 4145 is active
  label: book0069
  goto "Un'Goro Crater" 58.9 37.1 radius=20 optional
  complete 4145 objective=1

step "LOOT Crate of Foodstuffs at Eastern abandoned camp for Expedition Salvation." when quest 3881 is active
  label: food
  goto "Un'Goro Crater" 68.5 36.6 radius=20 optional

step "Collect 15 Un'Goro Slime Samples from Muculent Oozes near the eastern ponds." when quest 4294 is active and quest 4294 is not complete and item 12235 < 15
  label: cp71_ungoro_samples
  goto "Un'Goro Crater" 67.9 36.4 radius=20 optional
  collect 12235 count=15
  note: Gather during the eastern camp circuit. Extra samples improve the chance of obtaining five pure samples when testing in Undercity; keep any surplus.

step "KILL 5 Bloodpetal Trapper around (34.7, 33.1) for [Larion and Muigin]." when quest 4145 is active
  label: book0070
  goto "Un'Goro Crater" 34.7 33.1 radius=20 optional
  complete 4145 objective=2

step "KILL 5 Bloodpetal Flayer around (56.9, 25.2) for [Larion and Muigin]." when quest 4145 is active
  label: book0071
  goto "Un'Goro Crater" 56.9 25.2 radius=20 optional
  complete 4145 objective=3

step "KILL 5 Bloodpetal Thresher around (58.9, 37.1) for [Larion and Muigin]." when quest 4145 is active
  label: book0072
  goto "Un'Goro Crater" 58.9 37.1 radius=20 optional
  complete 4145 objective=4

step "KILL Tar Lurker / Tar Lord / Tar Beast around (49.2, 21.9) until you have 12 Super Sticky Tar for [Super Sticky]." when quest 4504 is active
  label: book0073
  goto "Un'Goro Crater" 49.2 21.9 radius=20 optional
  complete 4504
  > KILL Tar Lurker / Tar Lord / Tar Beast until you have 12 Super Sticky Tar

step "Complete The Apes of Un'Goro" when (quest 4289 is active)
  label: grouped_book0090
  goto "Un'Goro Crater" 60.4 16.7 radius=20 optional when quest 4289 is active
  complete 4289 objective=1 when quest 4289 is active
  complete 4289 objective=2 when quest 4289 is active
  complete 4289 objective=3 when quest 4289 is active
  note: KILL Un'Goro Gorilla until you have 2 Un'Goro Gorilla Pelt; KILL Un'Goro Stomper until you have 2 Un'Goro Stomper Pelt; KILL Un'Goro Thunderers inside Fungal Rock cave for 2 pelts, alongside other ape kills.
  goto "Un'Goro Crater" 63 16 radius=20 optional when quest 4289 is active

step "TURN IN [Chasing A-Me 01] to A-Me 01" when quest 4243 is active
  label: book0074
  goto "Un'Goro Crater" 67.6 16.8 radius=20 optional
  turnin 4243

step "ACCEPT [Chasing A-Me 01] from A-Me 01" when quest 4243 is completed and quest 4244 is not completed and quest 4244 is not active
  label: book0075
  goto "Un'Goro Crater" 67.6 16.8 radius=20 optional
  optional
  accept 4244

step "CHECK that your crafted Mithril Casing is in your bags; do not farm mobs for it."
  label: book0076
  optional

step "TURN IN [Chasing A-Me 01] to A-Me 01" when quest 4244 is active and quest 4244 is complete
  label: book0077
  goto "Un'Goro Crater" 67.6 16.8 radius=20 optional
  optional
  turnin 4244

step "SKIP [Chasing A-Me 01] on the solo route. Cave escort." when quest 4244 is completed and quest 4245 is not completed and quest 4245 is not active
  label: book0078
  goto "Un'Goro Crater" 67.6 16.8 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "TURN IN [Chasing A-Me 01] to Karna Remtravel." when (quest 4245 is active and quest 4245 is complete) and quest 4245 is complete
  label: book0126
  goto "Un'Goro Crater" 46.4 13.4 radius=20 optional
  turnin 4245

step "KILL 10 Pterrordax around (55.3, 10.1) for [Beware of Pterrordax]." when quest 4501 is active
  label: book0079
  goto "Un'Goro Crater" 55.3 10.1 radius=20 optional
  complete 4501 objective=1
  note: Save Webbed Pterrordax Scales from these kills for Shizzle's Flyer.

step "Complete the western Frenzied Pterrordax hunting circuit." when (quest 4503 is active) or (quest 4501 is active)
  label: book0080
  goto "Un'Goro Crater" 36.3 40.3 radius=20 optional
  > Collect 8 Webbed Pterrordax Scales for Shizzle's Flyer.
  complete 4503 objective=2 when quest 4503 is active
  > Kill 15 Frenzied Pterrordax for Beware of Pterrordax.
  complete 4501 objective=2 when quest 4501 is active
  note: Pull individually; avoid King Mosh.

step "ACCEPT [Finding the Source] from Krakle." when quest 974 is not completed and quest 974 is not active
  label: book0082
  goto "Un'Goro Crater" 30.9 50.4 radius=20 optional
  accept 974

step "LOOT 1 Research Equipment from Research Equipment around (38.5, 66.1) for [Expedition Salvation]." when quest 3881 is active
  label: book0084
  goto "Un'Goro Crater" 38.5 66.1 radius=20 optional
  complete 3881 objective=2

step "LOOT 8 Dinosaur Bone from Dinosaur Bone / Elder Diemetradon / Stegodon around (33.1, 73.4) for [Roll the Bones]." when quest 3882 is active
  label: book0085
  goto "Un'Goro Crater" 33.1 73.4 radius=20 optional
  complete 3882
  > LOOT 8 Dinosaur Bone from Dinosaur Bone / Elder Diemetradon / Stegodon

step "KILL Diemetradon / Elder Diemetradon around (48.2, 65.1) until you have 8 Webbed Diemetradon Scale for [Shizzle's Flyer]." when quest 4503 is active
  label: book0086
  goto "Un'Goro Crater" 48.2 65.1 radius=20 optional
  complete 4503 objective=1

step "KILL Gorishi Wasp / Gorishi Worker / Gorishi Reaver around (49.0, 76.2) until you have 1 Gorishi Scent Gland for [Bungle in the Jungle]." when quest 4496 is active
  label: book0087
  goto "Un'Goro Crater" 49 76.2 radius=20 optional
  complete 4496 objective=1

step "USE Scraping Vial on the Gorishi hive wall within the insect chamber for Alien Ecology." when quest 3883 is active
  label: alien
  goto "Un'Goro Crater" 49 76 radius=20 optional
  use 11132
  complete 3883
  > USE Scraping Vial on the Gorishi hive wall within the insect chamber for Alien Ecology

step "KILL Stegodon / Elder Diemetradon / Glutinous Ooze around (36.4, 74.3) until you have 5 Un'Goro Soil for [Bungle in the Jungle]." when quest 4496 is active
  label: book0088
  goto "Un'Goro Crater" 36.4 74.3 radius=20 optional
  complete 4496 objective=2

step "TURN IN [The Apes of Un'Goro] to Torwa Pathfinder" when (quest 4289 is active) and quest 4289 is complete
  label: book0103
  goto "Un'Goro Crater" 71.6 75.9 radius=20 optional
  turnin 4289

step "ACCEPT [Uncanny Crystal] from Torwa Pathfinder." when game is forever and quest 87492 is not active and quest 87492 is not completed and level >= 50
  label: late_uncanny
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  accept 87492

step "Search the small island below Torwa." when game is forever and quest 87492 is active and quest 87492 is not complete
  label: late_blue
  goto "Un'Goro Crater" 66.28 75.2 radius=20 optional
  complete 87492
  > Loot the Damaged Blue Crystal.
  note: This quest crystal is separate from the ordinary blue Power Crystals.

step "TURN IN [Uncanny Crystal] to Torwa Pathfinder." when game is forever and quest 87492 is active and quest 87492 is complete
  label: late_crystal_return
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  turnin 87492

step "1559.a ACCEPT [The Mighty U'cha] from Torwa Pathfinder (Un'Goro south-east entrance, about 71.6, 75.9), only after [The Apes of Un'Goro] is turned in. [CAREFUL: return to the ape cave when safe]" when quest 4301 is not completed and quest 4301 is not active and quest 4289 is completed
  label: book0104
  accept 4301
  optional

step "USE Krakle's Thermometer at the hottest point at the summit of Fire Plume Ridge." when quest 974 is active
  label: book0083
  goto "Un'Goro Crater" 49.7 45.7 radius=20 optional
  use 12472
  complete 974

step "TURN IN [Finding the Source] to Krakle." when (quest 974 is active) and quest 974 is complete
  label: book0110
  goto "Un'Goro Crater" 30.9 50.4 radius=20 optional
  turnin 974

step "ACCEPT [The New Springs] from Krakle. Carry to Donova Snowden (Winterspring, upcoming Winterspring visit)." when quest 980 is not completed and quest 980 is not active and quest 974 is completed
  label: book0111
  goto "Un'Goro Crater" 30.9 50.4 radius=20 optional
  accept 980

step "TURN IN [Lost!] to Ringo." when quest 4492 is active
  label: book0107
  goto "Un'Goro Crater" 51.9 49.8 radius=20 optional
  turnin 4492

step "SKIP [A Little Help From My Friends] on the solo route. Escort with repeated revivals." when quest 4491 is not completed and quest 4491 is not active
  label: book0108
  optional
  goto "Un'Goro Crater" 51.9 49.8 radius=20 optional
  note: Accept manually only if you choose this detour.

step "COLLECT 7 each red, blue, green and yellow Power Crystals throughout the crater; finish any missing colors before returning to J.D. Collie." when quest 4284 is active
  label: book0109
  collect 11186 count=7 for=4284
  collect 11188 count=7 for=4284
  collect 11185 count=7 for=4284
  collect 11184 count=7 for=4284

step "TURN IN [A Little Help From My Friends] to Spraggle Frock." when (quest 4491 is active and quest 4491 is complete) and quest 4491 is complete
  label: book0112
  goto "Un'Goro Crater" 43.6 8.5 radius=20 optional
  turnin 4491

step "TURN IN [Beware of Pterrordax] to Spraggle Frock." when (quest 4501 is active) and quest 4501 is complete
  label: book0120
  goto "Un'Goro Crater" 43.6 8.5 radius=20 optional
  turnin 4501

step "TURN IN [Larion and Muigin] to Larion." when (quest 4145 is active) and quest 4145 is complete
  label: book0114
  goto "Un'Goro Crater" 45.5 8.7 radius=20 optional
  turnin 4145

step "ACCEPT [Marvon's Workshop] from Larion; carry to Liv Rizzlefix at the Ratchet workshop on the next visit." when quest 4145 is completed and quest 4147 is not completed and quest 4147 is not active
  label: afterLarion
  goto "Un'Goro Crater" 45.5 8.7 radius=20 optional
  accept 4147

step "TURN IN [Expedition Salvation] to Williden Marshal." when (quest 3881 is active) and quest 3881 is complete
  label: book0116
  goto "Un'Goro Crater" 43.9 7.1 radius=20 optional
  turnin 3881

step "TURN IN [Williden's Journal] to Williden Marshal. [IF ACCEPTED]" when quest 3884 is active
  label: book0117
  goto "Un'Goro Crater" 43.9 7.1 radius=20 optional
  turnin 3884

step "TURN IN [Roll the Bones] to Spark Nilminer." when (quest 3882 is active) and quest 3882 is complete
  label: book0118
  goto "Un'Goro Crater" 43.5 7.4 radius=20 optional
  turnin 3882

step "TURN IN [Shizzle's Flyer] to Shizzle." when (quest 4503 is active) and quest 4503 is complete
  label: book0119
  goto "Un'Goro Crater" 44.2 11.6 radius=20 optional
  turnin 4503

step "TURN IN [Crystals of Power] to J.D. Collie." when (quest 4284 is active) and quest 4284 is complete
  label: book0121
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  turnin 4284

step "ACCEPT [The Northern Pylon] from J.D. Collie." when quest 4285 is not completed and quest 4285 is not active and quest 4284 is completed
  label: book0122
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  accept 4285

step "ACCEPT [The Eastern Pylon] from J.D. Collie." when quest 4287 is not completed and quest 4287 is not active and quest 4284 is completed
  label: book0123
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  accept 4287

step "ACCEPT [The Western Pylon] from J.D. Collie." when quest 4288 is not completed and quest 4288 is not active and quest 4284 is completed
  label: book0124
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  accept 4288

step "INTERACT with the Northern Crystal Pylon." when quest 4285 is active
  label: book0125
  goto "Un'Goro Crater" 56.5 12.5 radius=20 optional
  complete 4285

step "KILL U'cha in Fungal Rock cave when safe and loot his pelt; defer if unsafe." when quest 4301 is active
  label: 1559.b
  goto "Un'Goro Crater" 63 16 radius=20
  optional
  complete 4301

step "INTERACT with the Eastern Crystal Pylon." when quest 4287 is active
  label: book0129
  goto "Un'Goro Crater" 77.2 50 radius=20 optional
  complete 4287

step "1559.c TURN IN [The Mighty U'cha] to Torwa Pathfinder at the south-east Un'Goro entrance before leaving the crater. [IF COMPLETED]" when quest 4301 is active and quest 4301 is complete
  label: book0106
  turnin 4301
  optional

step "INTERACT with the Western Crystal Pylon." when quest 4288 is active
  label: book0130
  goto "Un'Goro Crater" 23.9 59.1 radius=20 optional
  complete 4288

step "TURN IN [The Northern Pylon] to J.D. Collie. [after visiting the three pylons on your next pass]" when quest 4285 is active
  label: book0127
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  turnin 4285

step "TURN IN [The Eastern Pylon] to J.D. Collie." when quest 4287 is active
  label: book0131
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  turnin 4287

step "TURN IN [The Western Pylon] to J.D. Collie." when quest 4288 is active
  label: book0132
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  turnin 4288

step "ACCEPT [Making Sense of It] (after all three pylons) from J.D. Collie." when quest 4321 is not completed and quest 4321 is not active and quest 4285 is completed and quest 4287 is completed and quest 4288 is completed
  label: book0061
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  accept 4321

step "TURN IN [Making Sense of It] to J.D. Collie." when quest 4321 is active
  label: book0062
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  turnin 4321

step "TURN IN [Alien Ecology] to Hol'anyee Marshal. [IF COMPLETED]" when quest 3883 is active and quest 3883 is complete
  label: book0128
  goto "Un'Goro Crater" 43.9 7.2 radius=20 optional
  turnin 3883

step "Collect remaining Un'Goro Soil before leaving the crater; reserve five extra samples for Bungle in the Jungle." when quest 3761 is active and quest 4496 is active and item 11018 < 25
  label: cp66_soil25
  goto "Un'Goro Crater" 36.4 74.3 radius=20 optional
  collect 11018 count=25
  > Collect soil from ground piles or local beasts.

step "Collect remaining Un'Goro Soil for Ghede before departure." when quest 3761 is active and quest 4496 is not active and item 11018 < 20
  label: cp66_soil20
  goto "Un'Goro Crater" 36.4 74.3 radius=20 optional
  collect 11018 count=20

step "FLY Marshal's Refuge  to  Gadgetzan (45.2, 5.8)."
  label: book0133
  goto "Un'Goro Crater" 45.2 5.8 radius=20 optional
  fly "Gadgetzan"

step "TURN IN [Bungle in the Jungle] to Alchemist Pestlezugg." when (quest 4496 is active) and quest 4496 is complete
  label: book0134
  goto "Tanaris" 50.9 27 radius=20 optional
  turnin 4496

step "TURN IN [Super Sticky] to Tran'rek." when (quest 4504 is active) and quest 4504 is complete
  label: book0135
  goto "Tanaris" 51.6 26.8 radius=20 optional
  turnin 4504

step "ACCEPT [In Good Taste] from Marin Noggenfogger. [Marin Noggenfogger]" when quest 2606 is not completed and quest 2606 is not active and quest 2605 is completed
  label: book0136
  goto "Tanaris" 51.8 28.7 radius=20 optional
  accept 2606

step "TURN IN [In Good Taste] to Sprinkle." when quest 2606 is active
  label: book0137
  goto "Tanaris" 51.1 26.9 radius=20 optional
  turnin 2606

step "ACCEPT [Sprinkle's Secret Ingredient] from Sprinkle." when (quest 2641 is not completed and quest 2641 is not active) and quest 2606 is completed
  label: book0138
  goto "Tanaris" 51.1 26.9 radius=20 optional
  accept 2641

step "CHECK that Violet Tragan was collected in the Hinterlands in Chapter 20; if missing, defer until returning there." when quest 2641 is active
  label: book0143
  optional

step "TURN IN [Sprinkle's Secret Ingredient] to Sprinkle." when (quest 2641 is active) and quest 2641 is complete
  label: book0149
  goto "Tanaris" 51.1 26.9 radius=20 optional
  turnin 2641

step "ACCEPT [Delivery for Marin] from Sprinkle." when (quest 2661 is not completed and quest 2661 is not active) and quest 2641 is completed
  label: book0150
  goto "Tanaris" 51.1 26.9 radius=20 optional
  accept 2661

step "TURN IN [Delivery for Marin] to Marin Noggenfogger." when quest 2661 is active
  label: book0151
  goto "Tanaris" 51.8 28.7 radius=20 optional
  turnin 2661

step "ACCEPT [Noggenfogger Elixir] from Marin Noggenfogger." when (quest 2662 is not completed and quest 2662 is not active) and quest 2661 is completed
  label: spf21_2662_accept
  goto "Tanaris" 51.81 28.66 radius=20 optional
  accept 2662

step "TURN IN [Noggenfogger Elixir] to Marin Noggenfogger." when quest 2662 is active
  label: spf21_2662_turnin
  goto "Tanaris" 51.81 28.66 radius=20 optional
  turnin 2662
]])
