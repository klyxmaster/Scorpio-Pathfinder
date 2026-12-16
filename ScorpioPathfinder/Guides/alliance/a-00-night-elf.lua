ScorpioPathfinder.LoadBundled([[
format 2
names
  item 8049 "Gnarlpine Necklace"
  item 8050 "Tallonkai's Jewel"
  item 5185 "Crystal Phial"
  item 5619 "Jade Phial"
  item 5621 "Tourmaline Phial"
  item 8149 "Oben's Voodoo Charm"
  item 8155 "Sathrah's Sacrifice"
  item 18152 "Amethyst Phial"
  item 5623 "Amethyst Phial"
  quest 6661 "Deeprun Rat Roundup"
  quest 6662 "Me Brother, Nipsy"
  item 17117 "Rat Catcher's Flute"
  quest 934 "Crown of the Earth"
  item 277198 "Gatehouse Shipment"
  quest 97222 "Gatehouse Goods"
  quest 97220 "Philmor's Favor"
  quest 486 "Ursal the Mauler"
  quest 98403 "Twisted Hatred"
  quest 99053 "Escaping Ban'ethil"
  quest 97979 "The Goddess Provides"
  quest 98067 "Eyes of the Sentinels"
  quest 99050 "The Great Tree Provides"
  quest 99073 "Easing Suffering"
  quest 952 "Grove of the Ancients"
  item 5179 "Moss-twined Heart"
  item 279378 "Lunar Pendant"
  item 3371 "Empty Vial"
  item 159 "Refreshing Spring Water"
  quest 98065 "Crown of the Earth"
  quest 98046 "Crown of the Earth"
  quest 98391 "The Sisterhood of Elune"
  item 277190 "Fang of Githyiss"
  quest 97236 "Fang of Githyiss"
  quest 98025 "WANTED: Jai'vhanel"
  quest 1002 "Buzzbox 323"
  quest 1001 "Buzzbox 411"
  quest 2499 "Oakenscowl"
  quest 2399 "The Sprouted Fronds"
  quest 941 "Planting the Heart"
  quest 927 "The Moss-twined Heart"
  quest 930 "The Glowing Fruit"
  quest 4161 "Recipe of the Kaldorei"
  quest 97977 "Nature's Call"
  quest 87288 "Soft Saber Pelts"
  quest 490 "Bounty: Gnarlpine Furbolg"
  zone 1438 "Teldrassil"
  zone 1457 "Darnassus"
  zone 1439 "Darkshore"
  zone 1437 "Wetlands"
  zone 1432 "Loch Modan"
  zone 1455 "Ironforge"
  zone 1453 "Stormwind City"
  quest 456 "The Balance of Nature"
  quest 457 "The Balance of Nature"
  quest 458 "The Woodland Protector"
  quest 459 "The Woodland Protector"
  quest 475 "A Troubling Breeze"
  quest 476 "Gnarlpine Corruption"
  quest 483 "The Relics of Wakening"
  quest 487 "The Road to Darnassus"
  quest 488 "Zenn's Bidding"
  quest 489 "Seek Redemption!"
  quest 916 "Webwood Venom"
  quest 917 "Webwood Egg"
  quest 918 "Timberling Seeds"
  quest 919 "Timberling Sprouts"
  quest 920 "Tenaron's Summons"
  quest 921 "Crown of the Earth"
  quest 922 "Rellian Greenspyre"
  quest 923 "Tumors"
  quest 928 "Crown of the Earth"
  quest 929 "Crown of the Earth"
  quest 931 "The Shimmering Frond"
  quest 932 "Twisted Hatred"
  quest 933 "Crown of the Earth"
  quest 935 "Crown of the Earth"
  quest 937 "The Enchanted Glade"
  quest 938 "Mist"
  quest 940 "Teldrassil"
  quest 953 "The Fall of Ameth'Aran"
  quest 954 "Bashal'Aran"
  quest 955 "Bashal'Aran"
  quest 956 "Bashal'Aran"
  quest 957 "Bashal'Aran"
  quest 958 "Tools of the Highborne"
  item 5360 "Highborne Relic"
  quest 983 "Buzzbox 827"
  quest 963 "For Love Eternal"
  quest 984 "How Big a Threat?"
  quest 985 "How Big a Threat?"
  quest 997 "Denalan's Earth"
  quest 2118 "Plagued Lands"
  quest 2138 "Cleansing of the Infected"
  quest 2159 "Dolanaar Delivery"
  quest 2438 "The Emerald Dreamcatcher"
  quest 2459 "Ferocitas the Dream Eater"
  quest 2498 "Return to Denalan"
  quest 2518 "Tears of the Moon"
  quest 2519 "The Temple of the Moon"
  quest 2520 "Sathrah's Sacrifice"
  quest 2541 "The Sleeping Druid"
  quest 2561 "Druid of the Claw"
  quest 3519 "A Friend in Need"
  quest 3521 "Iverron's Antidote"
  quest 3522 "Iverron's Antidote"
  quest 3524 "Washed Ashore"
  quest 4495 "A Good Friend"
  quest 4681 "Washed Ashore"
  quest 4761 "Thundris Windweaver"
  quest 4762 "The Cliffspring River"
  quest 4811 "The Red Crystal"
  quest 4812 "As Water Cascades"
  quest 4813 "The Fragments Within"
  quest 6341 "The Bounty of Teldrassil"
  quest 6342 "Flight to Auberdine"
  quest 6343 "Return to Nessa"
  quest 6344 "Nessa Shadowsong"
  quest 7383 "Crown of the Earth"
  quest 98392 "Darkness in the Glade"
  quest 98398 "The Oracle Tree"

  quest 96630 "The Adventurer"
  quest 96606 "The Great Outdoors"
  quest 99046 "The Lost Runner"
  quest 99047 "Not Dead Yet"

guide a-00-night-elf
title: Chapter 00: Night Elf: Teldrassil (1-13)
group: Scorpio Starting
games: classic, forever
faction: alliance
races: nightelf
levels: 1-13
version: 20
next: a-05-westfall

step "ACCEPT [The Balance of Nature] from Conservator Ilthalaine" when quest 456 is not completed and quest 456 is not active
  label: nightelf001
  note: 01 | Shadowglen: eastern clearing and grell circuit
  goto "Teldrassil" 58.7 44.3 radius=20 optional
  accept 456

step "Complete The Balance of Nature" when (quest 456 is active)
  label: grouped_nightelf002
  goto "Teldrassil" 61.6 44.1 radius=20 optional when quest 456 is active
  complete 456 objective=1 when quest 456 is active
  > Kill 7 Young Nightsabers.
  complete 456 objective=2 when quest 456 is active
  > Kill 4 Young Thistle Boars.
  goto "Teldrassil" 58.1 43.1 radius=20 optional when quest 456 is active

step "TURN IN [The Balance of Nature] to Conservator Ilthalaine" when (quest 456 is active) and quest 456 is complete
  label: nightelf004
  goto "Teldrassil" 58.7 44.3 radius=20 optional
  turnin 456

step "ACCEPT [The Balance of Nature] from Conservator Ilthalaine" when (quest 457 is not completed and quest 457 is not active) and quest 456 is completed
  label: nightelf005
  goto "Teldrassil" 58.7 44.3 radius=20 optional
  accept 457

step "ACCEPT [The Goddess Provides] from Shanda" when game is forever and quest 456 is completed and quest 97979 is not completed and quest 97979 is not active
  label: forever97979accept
  goto "Teldrassil" 59.17 40.44 radius=20 optional
  accept 97979
  note: Shanda is upstairs in Aldrassil.

step "Demonstrate the gifts of Elune" when game is forever and quest 97979 is active and quest 97979 is not complete
  label: grouped_forever97979
  goto "Teldrassil" 59.17 40.44 radius=20 optional
  complete 97979 objective=1
  > Cast Elune's Light
  complete 97979 objective=2
  > Use Shadowmeld
  note: Use both racial abilities from your spellbook beside Shanda.

step "TURN IN [The Goddess Provides] to Shanda" when game is forever and quest 97979 is active and quest 97979 is complete
  label: forever97979turnin
  goto "Teldrassil" 59.17 40.44 radius=20 optional
  turnin 97979

step "ACCEPT [The Woodland Protector] from Melithar Staghelm" when quest 458 is not completed and quest 458 is not active
  label: nightelf006
  goto "Teldrassil" 59.9 42.5 radius=20 optional
  accept 458

step "TURN IN [The Woodland Protector] to Tarindrella" when quest 458 is active
  label: nightelf007
  goto "Teldrassil" 57.8 45.2 radius=20 optional
  turnin 458

step "ACCEPT [Nature's Call] from Tarindrella." when game is forever and level >= 1 and quest 458 is completed and quest 97977 is not completed and quest 97977 is not active
  label: forever97977accept
  goto "Teldrassil" 57.8 45.2 radius=20 optional
  accept 97977

step "ACCEPT [The Woodland Protector] from Tarindrella" when (quest 459 is not completed and quest 459 is not active) and quest 458 is completed
  label: nightelf008
  goto "Teldrassil" 57.8 45.2 radius=20 optional
  accept 459

step "Shadowglen Hunting and Collection Circuit" when (game is forever and quest 97977 is active) or (quest 459 is active) or (quest 457 is active)
  label: forever97977objective
  goto "Teldrassil" 56 45 radius=20 optional when game is forever and quest 97977 is active and quest 97977 is not complete
  complete 97977 objective=1 when game is forever and quest 97977 is active
  > Collect 4 Gnarlpine Totems
  goto "Teldrassil" 56 45.7 radius=20 optional when quest 459 is active and quest 459 is not complete
  complete 459 when quest 459 is active
  > Collect 8 Fel Moss from Grell
  goto "Teldrassil" 60.0 35.9 radius=20 optional when quest 457 is active and quest 457 is not complete
  complete 457 objective=1 when quest 457 is active
  > Kill 7 Mangy Nightsabers
  goto "Teldrassil" 62.0 36.3 radius=20 optional when quest 457 is active and quest 457 is not complete
  complete 457 objective=2 when quest 457 is active
  > Kill 7 Thistle Boars
  note: Work on all active objectives together. Collect totems and Fel Moss in the western clearing, and hunt Mangy Nightsabers and Thistle Boars whenever encountered. Finish any missing kills toward the northern glen.

step "TURN IN [Nature's Call] to Tarindrella." when game is forever and level >= 1 and quest 458 is completed and quest 97977 is active and quest 97977 is complete
  label: forever97977turnin
  goto "Teldrassil" 57.8 45.2 radius=20 optional
  turnin 97977

step "TURN IN [The Woodland Protector] to Tarindrella" when (quest 459 is active) and quest 459 is complete
  label: nightelf010
  goto "Teldrassil" 57.8 45.2 radius=20 optional
  turnin 459

step "TURN IN [The Balance of Nature] to Conservator Ilthalaine" when (quest 457 is active) and quest 457 is complete
  label: nightelf015
  goto "Teldrassil" 58.7 44.3 radius=20 optional
  turnin 457

step "ACCEPT [A Good Friend] from Dirania Silvershine" when quest 4495 is not completed and quest 4495 is not active
  label: nightelf012
  goto "Teldrassil" 60.9 42.0 radius=20 optional
  accept 4495

step "LEVEL CHECK: reach level 3 before continuing. Finish safe boars or nightsabers if short." when level < 3
  label: nightelf016
  goto "Teldrassil" 58.7 44.3 radius=20 optional
  grind 3

step "ACCEPT [Webwood Venom] from Gilshalan Windwalker" when quest 916 is not completed and quest 916 is not active
  label: nightelf017
  goto "Teldrassil" 57.8 41.7 radius=20 optional
  accept 916

step "TURN IN [A Good Friend] to Iverron" when quest 4495 is active
  label: nightelf018
  note: 02 | Northern cave and Aldrassil
  goto "Teldrassil" 54.6 33.0 radius=20 optional
  turnin 4495

step "ACCEPT [A Friend in Need] from Iverron" when (quest 3519 is not completed and quest 3519 is not active) and quest 4495 is completed
  label: nightelf019
  goto "Teldrassil" 54.6 33.0 radius=20 optional
  accept 3519

step "KILL Webwood Spiders for 10 Webwood Venom Sacs for [Webwood Venom]" when quest 916 is active
  label: nightelf020
  goto "Teldrassil" 56.9 28.2 radius=20 optional
  complete 916

step "TURN IN [Webwood Venom] to Gilshalan Windwalker" when (quest 916 is active) and quest 916 is complete
  label: nightelf021
  goto "Teldrassil" 57.8 41.7 radius=20 optional
  turnin 916

step "ACCEPT [Webwood Egg] from Gilshalan Windwalker" when (quest 917 is not completed and quest 917 is not active) and quest 916 is completed
  label: nightelf022
  goto "Teldrassil" 57.8 41.7 radius=20 optional
  accept 917

step "TURN IN [A Friend in Need] to Dirania Silvershine" when quest 3519 is active
  label: nightelf023
  goto "Teldrassil" 60.9 42.0 radius=20 optional
  turnin 3519

step "ACCEPT [Iverron's Antidote] from Dirania Silvershine" when (quest 3521 is not completed and quest 3521 is not active) and quest 3519 is completed
  label: nightelf024
  goto "Teldrassil" 60.9 42.0 radius=20 optional
  accept 3521

step "Gather the outdoor Iverron antidote ingredients on the way north." when quest 3521 is active and quest 3521 is not complete
  label: nightelf025
  goto "Teldrassil" 57.8 41.5 radius=20 optional
  complete 3521 objective="Hyacinth Mushroom"
  > Collect 7 Hyacinth Mushrooms
  goto "Teldrassil" 57.8 37.5 radius=20 optional
  complete 3521 objective="Moonpetal Lily"
  > Collect 4 Moonpetal Lilies

step "Enter Shadowthread Cave from the south." when (quest 917 is active and quest 917 is not complete) or (quest 3521 is active and quest 3521 is not complete) or (game is forever and quest 97236 is not active and quest 97236 is not completed and item 277190 < 1)
  label: cp84_shadowthread_mouth
  goto "Teldrassil" 56.69 31.29 radius=10
  note: Approach from Aldrassil, heading north. Enter the actual cave mouth rather than following an arrow through the hill.

step "Collect Webwood Ichor from spiders on the way through the cave." when quest 3521 is active and quest 3521 is not complete
  label: cp84_shadowthread_ichor
  requires: cp84_shadowthread_mouth
  goto "Teldrassil" 56.9 28.2 radius=10 optional
  complete 3521 objective="Webwood Ichor"
  > Collect 1 Webwood Ichor from spiders
  note: Follow the central cave passage. Pull spiders singly.

step "Follow the central passage, then take the left fork uphill to the high ledge." when (quest 917 is active and quest 917 is not complete) or (game is forever and quest 97236 is not active and quest 97236 is not completed and item 277190 < 1)
  label: cp84_shadowthread_ledge
  requires: cp84_shadowthread_mouth
  goto "Teldrassil" 56.8 26.5 radius=8
  note: Stay on the path as it climbs to the upper ledge; the eggs are at the back.

step "LOOT the Webwood Egg on the high ledge." when quest 917 is active and quest 917 is not complete
  label: cp84_shadowthread_egg
  requires: cp84_shadowthread_ledge
  goto "Teldrassil" 56.8 26.5 radius=6 optional
  complete 917
  > Loot the Webwood Egg inside the cave.

step "KILL Githyiss the Vile and LOOT the Fang of Githyiss." when game is forever and quest 97236 is not active and quest 97236 is not completed and item 277190 < 1
  label: spf_full_97236_drop
  goto "Teldrassil" 56.73 26.33 radius=6 optional
  collect 277190
  > KILL Githyiss the Vile upstairs inside Shadowthread Cave, near the Webwood Eggs
  note: Required drop. Clear the spiders on the way up, then pull Githyiss on her own.

step "USE Fang of Githyiss to accept [Fang of Githyiss]" when game is forever and quest 97236 is not active and quest 97236 is not completed and item 277190 >= 1
  label: spf_full_97236_accept
  use 277190
  accept 97236
  > Click the Quest Item Button.

step "Descend from the ledge, retrace the left branch to the central passage and leave Shadowthread Cave." 
  label: cp84_shadowthread_exit
  requires: cp84_shadowthread_mouth
  goto "Teldrassil" 56.69 31.29 radius=10
  note: Follow the passage downhill, then south to the mouth. Do not jump from the ledge.

step "TURN IN [Webwood Egg] to Gilshalan Windwalker" when (quest 917 is active) and quest 917 is complete
  label: nightelf029
  goto "Teldrassil" 57.8 41.7 radius=20 optional
  turnin 917

step "TURN IN [Fang of Githyiss] to Gilshalan Windwalker" when game is forever and quest 97236 is active
  label: spf_full_97236_turnin
  goto "Teldrassil" 57.81 41.65 radius=20 optional
  turnin 97236

step "ACCEPT [Tenaron's Summons] from Gilshalan Windwalker" when (quest 920 is not completed and quest 920 is not active) and quest 917 is completed
  label: nightelf030
  goto "Teldrassil" 57.8 41.7 radius=20 optional
  accept 920

step "TURN IN [Tenaron's Summons] to Tenaron Stormgrip" when quest 920 is active
  label: nightelf034
  goto "Teldrassil" 59.1 39.4 radius=20 optional
  turnin 920
  note: up the tall tree ramp behind the building.

step "ACCEPT [Crown of the Earth] from Tenaron Stormgrip" when (quest 921 is not completed and quest 921 is not active) and quest 920 is completed
  label: nightelf035
  goto "Teldrassil" 59.1 39.4 radius=20 optional
  accept 921

step "TURN IN [Iverron's Antidote] to Dirania Silvershine" when (quest 3521 is active) and quest 3521 is complete
  label: nightelf031
  goto "Teldrassil" 60.9 42.0 radius=20 optional
  turnin 3521

step "ACCEPT [Iverron's Antidote] from Dirania Silvershine" when (quest 3522 is not completed and quest 3522 is not active) and quest 3521 is completed
  label: nightelf032
  goto "Teldrassil" 60.9 42.0 radius=20 optional
  accept 3522
  note: This delivery is timed. Head directly to Iverron before doing the moonwell.

step "TURN IN [Iverron's Antidote] to Iverron" when quest 3522 is active
  label: nightelf033
  goto "Teldrassil" 54.6 33.0 radius=20 optional
  turnin 3522

step "USE Crystal Phial at Shadowglen Moonwell for [Crown of the Earth]" when quest 921 is active
  label: nightelf036
  goto "Teldrassil" 59.9 33.1 radius=20 optional
  use 5185
  complete 921

step "TURN IN [Crown of the Earth] to Tenaron Stormgrip" when (quest 921 is active) and quest 921 is complete
  label: nightelf037
  goto "Teldrassil" 59.1 39.4 radius=20 optional
  turnin 921

step "ACCEPT [Crown of the Earth] from Tenaron Stormgrip" when (quest 928 is not completed and quest 928 is not active) and quest 921 is completed
  label: nightelf038
  goto "Teldrassil" 59.1 39.4 radius=20 optional
  accept 928

step "ACCEPT [The Adventurer] from Lost Journal" when game is forever and quest 921 is completed and quest 96630 is not completed and quest 96630 is not active
  label: spf96630_accept
  goto "Teldrassil" 59.08 39.53 radius=20 optional
  accept 96630
  note: Look in a side room at the top of the tall tree.

step "LEVEL CHECK: reach level 4 only if still short before Zenn's Bidding." when level < 4
  label: nightelf040
  goto "Teldrassil" 60.0 42.0 radius=20 optional
  grind 4

step "ACCEPT [Dolanaar Delivery] from Porthannius" when quest 2159 is not completed and quest 2159 is not active
  label: nightelf041
  goto "Teldrassil" 61.2 47.6 radius=20 optional
  accept 2159

step "ACCEPT [Zenn's Bidding] from Zenn Foulhoof" when quest 488 is not completed and quest 488 is not active
  label: nightelf050
  goto "Teldrassil" 60.4 56.1 radius=20 optional
  accept 488
  note: Save nightsaber fangs, owl feathers and spider silk while traveling through the area.

step "TURN IN [The Adventurer] to Lyreena Duskblade" when game is forever and quest 96630 is active
  label: spf96630_turnin
  goto "Teldrassil" 57.57 56.64 radius=20 optional
  turnin 96630

step "ACCEPT [The Great Outdoors] from Lyreena Duskblade" when game is forever and quest 96606 is not completed and quest 96606 is not active and quest 96630 is completed
  label: spf96606_accept
  optional
  goto "Teldrassil" 57.57 56.64 radius=20 optional
  accept 96606

step "Sit by the campfire until Boosted Rest is granted" when game is forever and quest 96606 is active and quest 96606 is not complete
  label: spf96606_complete
  optional
  goto "Teldrassil" 57.57 56.64 radius=20 optional
  complete 96606 objective=1
  > Sit beside the campfire.
  complete 96606 objective=2
  > Stay seated through the story to gain Boosted Rest.
  note: Listen to the dialogue and use /sit.

step "TURN IN [The Great Outdoors] to Lyreena Duskblade" when game is forever and quest 96606 is active and quest 96606 is complete
  label: spf96606_turnin
  goto "Teldrassil" 57.57 56.64 radius=20 optional
  turnin 96606

step "TURN IN [Dolanaar Delivery] to Innkeeper Keldamyr" when quest 2159 is active
  label: nightelf042
  note: 03 | Dolanaar and Starbreeze Village
  goto "Teldrassil" 55.6 59.8 radius=20 optional
  turnin 2159

step "SET HEARTH at Dolanaar inn."
  label: nightelf043
  goto "Teldrassil" 55.6 59.8 radius=20 optional
  hearth set="Dolanaar"
  note: SKIP [Recipe of the Kaldorei] at Zarrin. It is a Cooking quest.

step "TURN IN [Crown of the Earth] to Corithras Moonrage" when quest 928 is active
  label: nightelf044
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  turnin 928

step "LEVEL CHECK: reach level 5 only if still short after the Dolanaar and Crown deliveries." when level < 5
  label: cp43_nightelf5
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  grind 5

step "ACCEPT [Crown of the Earth] from Corithras Moonrage" when (quest 929 is not completed and quest 929 is not active) and quest 928 is completed
  label: nightelf045
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  accept 929

step "ACCEPT [A Troubling Breeze] from Athridas Bearmantle" when quest 475 is not completed and quest 475 is not active
  label: nightelf046
  goto "Teldrassil" 56.0 57.3 radius=20 optional
  accept 475

step "ACCEPT [The Emerald Dreamcatcher] from Tallonkai Swiftroot" when quest 2438 is not completed and quest 2438 is not active
  label: nightelf047
  goto "Teldrassil" 55.6 56.9 radius=20 optional
  accept 2438

step "ACCEPT [Twisted Hatred] from Tallonkai Swiftroot" when quest 932 is not completed and quest 932 is not active
  label: nightelf066
  goto "Teldrassil" 55.6 56.9 radius=20 optional
  accept 932
  note: Lord Melenas is in Fel Rock. The guide sends you there at level 10, when the cave is easier.

step "ACCEPT [Soft Saber Pelts] from Aldia." when game is forever and level >= 4 and quest 87288 is not completed and quest 87288 is not active
  label: forever87288accept
  goto "Teldrassil" 55.5 57.1 radius=20 optional
  accept 87288

step "ACCEPT [Denalan's Earth] from Syral Bladeleaf" when quest 997 is not completed and quest 997 is not active
  label: nightelf048
  goto "Teldrassil" 56.1 57.7 radius=20 optional
  accept 997

step "ACCEPT [The Sisterhood of Elune] from Laurna Morninglight" when game is forever and quest 98391 is not active and quest 98391 is not completed
  label: spf_full_98391_accept
  goto "Teldrassil" 55.56 56.74 radius=20 optional
  accept 98391

step "ACCEPT [The Lost Runner] from Sentinel Kyra Starsong" when game is forever and quest 99046 is not completed and quest 99046 is not active
  label: spf99046_accept
  goto "Teldrassil" 56.0 59.52 radius=20 optional
  accept 99046

step "ACCEPT [The Road to Darnassus] from Moon Priestess Amara (patrolling)" when quest 487 is not completed and quest 487 is not active
  label: nightelf049
  goto "Teldrassil" 55.9 58.8 radius=20 optional
  accept 487
  note: Amara patrols the road between Dolanaar and Darnassus.

step "Collect Zenn's offerings and Soft Saber Pelts" when (quest 488 is active) or (game is forever and quest 87288 is active)
  label: grouped_nightelf051
  goto "Teldrassil" 58.3 58.4 radius=20 optional when game is forever and quest 87288 is active and quest 87288 is not complete
  complete 87288 objective=1 when game is forever and quest 87288 is active
  > Collect 6 Soft Nightsaber Pelts
  goto "Teldrassil" 60.1 60.3 radius=20 optional when quest 488 is active
  complete 488 objective=1 when quest 488 is active
  > Collect 3 Nightsaber Fangs
  complete 488 objective=2 when quest 488 is active
  > Collect 3 Strigid Owl Feathers
  goto "Teldrassil" 64.2 61.6 radius=20 optional when quest 488 is active and quest 488 is not complete
  complete 488 objective=3 when quest 488 is active
  > Collect 3 Webwood Spider Silk from Webwood Lurkers.
  note: Hunt Webwood Lurkers at the lakeside approach for silk. Hunt on the way toward Lake Al'Ameth; finish missing fangs, feathers and silk before returning from Starbreeze. Save spider legs only if doing the cooking quest.

step "TURN IN [Denalan's Earth] to Denalan" when quest 997 is active
  label: nightelf070
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  turnin 997

step "ACCEPT [Timberling Seeds] from Denalan" when (quest 918 is not completed and quest 918 is not active) and quest 997 is completed
  label: nightelf071
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  accept 918
  note: Wait until he is done with planting the seed. Then this quest will appear.

step "ACCEPT [Timberling Sprouts] from Denalan" when quest 919 is not completed and quest 919 is not active
  label: nightelf072
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  accept 919

step "Lake Al'Ameth collections" when (quest 918 is active) or (quest 919 is active)
  label: grouped_nightelf073
  goto "Teldrassil" 58.9 67.2 radius=20 optional when quest 918 is active
  complete 918 when quest 918 is active
  > Collect 8 Timberling Seeds
  goto "Teldrassil" 57.3 69.7 radius=20 optional when quest 919 is active
  complete 919 when quest 919 is active
  > Collect 12 Timberling Sprouts
  note: Gather sprouts and kill timberlings together near the lake; return to Denalan when both objectives are finished.

step "TURN IN [Timberling Seeds] to Denalan" when (quest 918 is active) and quest 918 is complete
  label: nightelf076
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  turnin 918

step "ACCEPT [Rellian Greenspyre] from Denalan" when (quest 922 is not completed and quest 922 is not active) and quest 918 is completed
  label: nightelf077
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  accept 922

step "TURN IN [Timberling Sprouts] to Denalan" when (quest 919 is active) and quest 919 is complete
  label: nightelf078
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  turnin 919

step "USE Jade Phial at Starbreeze Moonwell for [Crown of the Earth]" when quest 929 is active
  label: nightelf054
  goto "Teldrassil" 63.4 58.1 radius=20 optional
  use 5619
  complete 929

step "TURN IN [A Troubling Breeze] to Gaerolas Talvethren" when quest 475 is active
  label: nightelf055
  goto "Teldrassil" 66.3 58.5 radius=20 optional
  turnin 475

step "ACCEPT [Gnarlpine Corruption] from Gaerolas Talvethren" when (quest 476 is not completed and quest 476 is not active) and quest 475 is completed
  label: nightelf056
  goto "Teldrassil" 66.3 58.5 radius=20 optional
  accept 476

step "LOOT Tallonkai's Dresser in Starbreeze Village for [The Emerald Dreamcatcher]" when quest 2438 is active
  label: nightelf057
  goto "Teldrassil" 68.0 59.7 radius=20 optional
  complete 2438

step "TURN IN [Zenn's Bidding] to Zenn Foulhoof" when (quest 488 is active) and quest 488 is complete
  label: nightelf058
  goto "Teldrassil" 60.4 56.1 radius=20 optional
  turnin 488

step "ACCEPT [Seek Redemption!] from Syral Bladeleaf" when (quest 489 is not completed and quest 489 is not active) and quest 488 is completed
  label: nightelf065
  goto "Teldrassil" 56.1 57.7 radius=20 optional
  accept 489

step "TURN IN [Gnarlpine Corruption] to Athridas Bearmantle" when quest 476 is active
  label: nightelf061
  goto "Teldrassil" 56.0 57.3 radius=20 optional
  turnin 476

step "ACCEPT [The Relics of Wakening] from Athridas Bearmantle" when (quest 483 is not completed and quest 483 is not active) and quest 476 is completed
  label: nightelf062
  goto "Teldrassil" 56.0 57.3 radius=20 optional
  accept 483

step "TURN IN [The Emerald Dreamcatcher] to Tallonkai Swiftroot" when (quest 2438 is active) and quest 2438 is complete
  label: nightelf063
  goto "Teldrassil" 55.6 56.9 radius=20 optional
  turnin 2438

step "ACCEPT [Ferocitas the Dream Eater] from Tallonkai Swiftroot" when (quest 2459 is not completed and quest 2459 is not active) and quest 2438 is completed
  label: nightelf064
  goto "Teldrassil" 55.6 56.9 radius=20 optional
  accept 2459

step "TURN IN [Soft Saber Pelts] to Aldia." when game is forever and level >= 4 and quest 87288 is active and quest 87288 is complete
  label: forever87288turnin
  goto "Teldrassil" 55.5 57.1 radius=20 optional
  turnin 87288

step "TURN IN [Crown of the Earth] to Corithras Moonrage" when (quest 929 is active) and quest 929 is complete
  label: nightelf059
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  turnin 929

step "ACCEPT [Crown of the Earth] from Corithras Moonrage" when (quest 933 is not completed and quest 933 is not active) and quest 929 is completed
  label: nightelf060
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  accept 933

step "Kill the Gnarlpine Mystics at Starbreeze" when (quest 2459 is active and quest 2459 is not complete)
  label: grouped_nightelf068
  goto "Teldrassil" 69.1 52.6 radius=45 optional when quest 2459 is active and quest 2459 is not complete
  complete 2459 objective=1 when quest 2459 is active
  > Kill 7 Gnarlpine Mystics

step "KILL Ferocitas the Dream Eater and loot the Gnarlpine Necklace." when quest 2459 is active and quest 2459 is not complete and item 8049 < 1 and item 8050 < 1
  label: cp124_ferocitas_loot
  goto "Teldrassil" 69.4 53.4 radius=20 optional
  collect 8049 for=2459
  note: Pull Ferocitas separately from the surrounding mystics.

step "USE the Gnarlpine Necklace to retrieve Tallonkai's Jewel." when quest 2459 is active and item 8049 >= 1 and item 8050 < 1
  label: cp124_ferocitas_use
  use 8049
  complete 2459 objective=2
  > Click the Quest Item Button.

step "Collect Fel Cones on the way back to Dolanaar." when quest 489 is active and quest 489 is not complete
  label: cp124_felcones
  goto "Teldrassil" 66.7 53.4 radius=45 optional when quest 489 is active and quest 489 is not complete
  complete 489 when quest 489 is active
  > Collect 3 Fel Cones
  note: Save cones until last, work your way back to Dolanaar. Search at the bases of trees on the eastern outing.

step "Finish any missing Fel Cones" when quest 489 is active and quest 489 is not complete
  label: nightelf075
  goto "Teldrassil" 66.7 53.4 radius=45 optional
  complete 489
  note: Only needed if the cones were not collected during the eastern outing.

step "TURN IN [Seek Redemption!] to Zenn Foulhoof" when (quest 489 is active) and quest 489 is complete
  label: nightelf079
  goto "Teldrassil" 60.4 56.1 radius=20 optional
  turnin 489

step "TURN IN [Ferocitas the Dream Eater] to Tallonkai Swiftroot" when (quest 2459 is active) and quest 2459 is complete
  label: nightelf080
  goto "Teldrassil" 55.6 56.9 radius=20 optional
  turnin 2459

step "TURN IN [The Emerald Dreamcatcher] to Tallonkai Swiftroot" when quest 2438 is active and quest 2438 is complete
  label: catch2438
  goto "Teldrassil" 55.6 56.9 radius=20 optional
  turnin 2438
  note: Only shown if this earlier turn-in is still pending.

step "ACCEPT [Ferocitas the Dream Eater] from Tallonkai Swiftroot" when quest 2438 is completed and quest 2459 is not active and quest 2459 is not completed
  label: catch2459
  goto "Teldrassil" 55.6 56.9 radius=20 optional
  accept 2459

step "TURN IN [Gnarlpine Corruption] to Athridas Bearmantle" when quest 476 is active and quest 476 is complete
  label: catch476
  goto "Teldrassil" 56.0 57.3 radius=20 optional
  turnin 476
  note: Only shown if this earlier turn-in is still pending.

step "ACCEPT [The Relics of Wakening] from Athridas Bearmantle" when quest 476 is completed and quest 483 is not active and quest 483 is not completed
  label: catch483
  goto "Teldrassil" 56.0 57.3 radius=20 optional
  accept 483

step "TURN IN [Soft Saber Pelts] to Aldia." when game is forever and quest 87288 is active and quest 87288 is complete
  label: catch87288
  goto "Teldrassil" 55.5 57.1 radius=20 optional
  turnin 87288
  note: Only shown if this earlier turn-in is still pending.

step "TURN IN [Dolanaar Delivery] to Innkeeper Keldamyr" when quest 2159 is active and quest 2159 is complete
  label: catch2159
  goto "Teldrassil" 55.6 59.8 radius=20 optional
  turnin 2159
  note: Only shown if the delivery is still in your log.

step "TURN IN [Crown of the Earth] to Corithras Moonrage" when quest 928 is active and quest 928 is complete
  label: catch928
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  turnin 928
  note: Only shown if the earlier phial delivery is still pending.

step "ACCEPT [Crown of the Earth] from Corithras Moonrage" when quest 928 is completed and quest 929 is not active and quest 929 is not completed
  label: catch929accept
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  accept 929

step "Fill the Jade Phial if still needed" when quest 929 is active and quest 929 is not complete
  label: catch929complete
  goto "Teldrassil" 63.4 58.1 radius=15 optional
  use 5619
  complete 929

step "TURN IN [Crown of the Earth] to Corithras Moonrage" when quest 929 is active and quest 929 is complete
  label: catch929
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  turnin 929
  note: Only shown if this earlier turn-in is still pending.

step "ACCEPT [Crown of the Earth] from Corithras Moonrage" when quest 929 is completed and quest 933 is not active and quest 933 is not completed
  label: catch933
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  accept 933

step "Finish Ferocitas if missed on the eastern outing" when quest 2459 is active and quest 2459 is not complete
  label: catch2459complete
  goto "Teldrassil" 69.1 52.6 radius=45 optional
  complete 2459 objective=1
  > Defeat seven Gnarlpine Mystics.
  note: Only needed if you picked up Ferocitas late. Kill 7 mystics.

step "KILL Ferocitas the Dream Eater and loot the Gnarlpine Necklace." when quest 2459 is active and quest 2459 is not complete and item 8049 < 1 and item 8050 < 1
  label: cp124_ferocitas_loot_retry
  goto "Teldrassil" 69.4 53.4 radius=20 optional
  collect 8049 for=2459
  note: Pull Ferocitas separately from the surrounding mystics.

step "USE the Gnarlpine Necklace to retrieve Tallonkai's Jewel." when quest 2459 is active and item 8049 >= 1 and item 8050 < 1
  label: cp124_ferocitas_use_retry
  use 8049
  complete 2459 objective=2
  > Click the Quest Item Button.

step "TURN IN [Ferocitas the Dream Eater] to Tallonkai Swiftroot" when quest 2459 is active and quest 2459 is complete
  label: catch2459turn
  goto "Teldrassil" 55.6 56.9 radius=20 optional
  turnin 2459

step "Clear the western road" when quest 487 is active and quest 487 is not complete
  label: nightelf085
  goto "Teldrassil" 46.3 53.4 radius=45 optional
  complete 487
  > Kill 6 Gnarlpine Ambushers
  note: The Forever bounty starts farther west at Sentinel Shayla; finish the fangs during the Ban'ethil circuit after accepting it.

step "TURN IN [The Road to Darnassus] to Moon Priestess Amara" when (quest 487 is active) and quest 487 is complete
  label: nightelf099
  goto "Teldrassil" 49.8 53.9 radius=20 optional
  turnin 487
  note: Amara patrols the road between Dolanaar and Darnassus; follow the road to meet her.

step "LEVEL CHECK: reach level 8 only if still short after the western road quest, before entering Ban’ethil." when level < 8
  label: nightelf081
  goto "Teldrassil" 46.3 53.4 radius=20 optional
  grind 8

step "ACCEPT [Bounty: Gnarlpine Furbolg] from Sentinel Shayla Nightbreeze." when game is forever and level >= 5 and quest 490 is not completed and quest 490 is not active
  label: forever490accept
  goto "Teldrassil" 40.5 50.7 radius=20 optional
  accept 490

step " ACCEPT [Escaping Ban'ethil] from Sentinel Lynessa Duskblossom" when game is forever and quest 99053 is not active and quest 99053 is not completed
  label: forever99053accept
  optional
  goto "Teldrassil" 44.4 57.8 radius=20 optional
  accept 99053
  note: Optional escort quest. Clear nearby enemies before accepting. Skip if unsafe.

step " Escort Sentinel Lynessa out of Ban'ethil" when game is forever and quest 99053 is active and quest 99053 is not complete
  label: forever99053complete
  optional
  complete 99053
  note: Stay close to Lynessa and protect her until she reaches safety.

step "Enter Ban'ethil Barrow Den" when (quest 483 is active and quest 483 is not complete) or (quest 2541 is active and quest 2541 is not complete) or (quest 2561 is active and quest 2561 is not complete)
  label: banethil_entrance
  goto "Teldrassil" 44.3 57.9 radius=8
  note: Enter the barrow building on its north-east side, south of the road. Proceed down the entrance ramp.

step "Follow the entrance tunnel" when (quest 483 is active and quest 483 is not complete) or (quest 2541 is active and quest 2541 is not complete) or (quest 2561 is active and quest 2561 is not complete)
  label: banethil_tunnel
  goto "Teldrassil" 44.28 58.08 radius=10
  note: Continue downhill through the entrance tunnel until you reach the chamber with two bridges. Facing into the den, take the left bridge.

step "Cross the left bridge" when quest 483 is active and quest 483 is not complete
  label: banethil_bridge_left
  goto "Teldrassil" 44.4 60.7 radius=5
  note: Cross the left bridge into the far chamber. The Rune of Nesting is on this level, not underneath the bridge.

step "LOOT the Rune of Nesting" when quest 483 is active and quest 483 is not complete
  label: banethil_rune
  goto "Teldrassil" 44.4 60.7 radius=6 optional
  complete 483 objective=4

step "Return to the junction and cross the other bridge to the left" when quest 483 is active and quest 483 is not complete
  label: banethil_bridge_right
  goto "Teldrassil" 43.7 61.2 radius=10
  note: Turn around, retrace the first bridge to the junction, take a left, then immediately go up the other bridge.

step "LOOT the Black Feather Quill" when quest 483 is active and quest 483 is not complete
  label: banethil_quill
  goto "Teldrassil" 43.7 61.2 radius=6 optional
  complete 483 objective=2

step "Reach the descending tunnel junction" when (quest 483 is active and quest 483 is not complete) or (quest 2541 is active and quest 2541 is not complete) or (quest 2561 is active and quest 2561 is not complete)
  label: banethil_descent_junction
  goto "Teldrassil" 43.9 59.5 radius=10
  note: Retrace the second bridge toward the entrance side of the chamber. Take the right-hand descending tunnel toward Oben Rageclaw.

step "Descend to the next bridge chamber" when (quest 483 is active and quest 483 is not complete) or (quest 2541 is active and quest 2541 is not complete) or (quest 2561 is active and quest 2561 is not complete)
  label: banethil_lower_bridge
  goto "Teldrassil" 45.0 61.5 radius=10
  note: Descend the tunnel (do not cross the upper bridges again) to the lower bridge chamber. Oben is in the room at 44.9,61.6.

step " ACCEPT [The Sleeping Druid] from Oben Rageclaw" when quest 2541 is not completed and quest 2541 is not active
  label: nightelf087
  requires: banethil_entrance
  goto "Teldrassil" 44.9 61.6 radius=6 optional
  accept 2541

step "Follow the ramp below the bridge - taking right hand turn" when quest 483 is active and quest 483 is not complete
  label: banethil_lower_room
  goto "Teldrassil" 44.7 62.4 radius=10
  note: Take the ramp down below the bridge, turn right into the lower room. Watch for Greenpaw.

step "LOOT the Sapphire of Sky" when quest 483 is active and quest 483 is not complete
  label: banethil_sapphire
  goto "Teldrassil" 44.7 62.4 radius=6 optional
  complete 483 objective=3

step "Collect a Voodoo Charm" when quest 2541 is active and quest 2541 is not complete
  label: nightelf091
  requires: banethil_entrance
  goto "Teldrassil" 44.6 61.2 radius=10 optional
  complete 2541
  > KILL Gnarlpine Shaman until you have 1 Shaman Voodoo Charm.
  note: Hunt the level 7-8 Shamans in the lower passage; avoid pulling groups.

step "TURN IN [The Sleeping Druid] to Oben Rageclaw" when quest 2541 is active and quest 2541 is complete
  label: nightelf092
  goto "Teldrassil" 44.9 61.6 radius=6 optional
  turnin 2541

step " ACCEPT [Druid of the Claw] from Oben Rageclaw" when quest 2541 is completed and quest 2561 is not active and quest 2561 is not completed
  label: nightelf093
  requires: banethil_entrance
  goto "Teldrassil" 44.9 61.6 radius=6 optional
  accept 2561

step "Continue toward the circular chamber" when (quest 483 is active and quest 483 is not complete) or (quest 2541 is active and quest 2541 is not complete) or (quest 2561 is active and quest 2561 is not complete)
  label: banethil_circular
  goto "Teldrassil" 45.51 58.96 radius=10
  note: Follow the connecting passage toward the chamber with the central pillar.

step " Defeat Rageclaw" when quest 2561 is active and quest 2561 is not complete
  label: nightelf094
  requires: banethil_entrance
  goto "Teldrassil" 45.5 58.6 radius=10 optional
  use 8149
  complete 2561
  > KILL 1 Rageclaw and use Oben's Voodoo Charm on his body.
  note: Rageclaw patrols the circular chamber. He is level 10 and normal rank. Pull him alone.

step "Follow the upper passage toward the terrace" when quest 483 is active and quest 483 is not complete
  label: banethil_upper_passage
  goto "Teldrassil" 46.22 58.21 radius=10
  note: Use the ascending ramp and connecting bridges, not the ground beneath the terrace.

step "Reach the Raven Claw terrace" when quest 483 is active and quest 483 is not complete
  label: banethil_terrace
  goto "Teldrassil" 45.7 57.4 radius=10

step "LOOT the Raven Claw Talisman" when quest 483 is active and quest 483 is not complete
  label: nightelf086
  goto "Teldrassil" 45.7 57.4 radius=6 optional
  complete 483 objective=1

step "Leave the terrace"
  label: banethil_exit01
  requires: banethil_terrace
  goto "Teldrassil" 46.22 58.21 radius=10
  note: Retrace your route through the upper passage.

step "Return to the circular chamber"
  label: banethil_exit02
  requires: banethil_terrace
  goto "Teldrassil" 45.51 58.96 radius=10

step "Return through the connecting passage to the lower bridge chamber."
  label: cp84_banethil_exit_lower
  requires: banethil_entrance
  goto "Teldrassil" 45.0 61.5 radius=10
  note: Retrace the passage toward Oben, not the upper bridges.

step "TURN IN [Druid of the Claw] to Oben Rageclaw" when quest 2561 is active and quest 2561 is complete
  label: nightelf095
  goto "Teldrassil" 44.9 61.6 radius=6 optional
  turnin 2561

step "Climb back to the entrance-side junction."
  label: cp84_banethil_exit_junction
  requires: banethil_entrance
  goto "Teldrassil" 43.9 59.5 radius=10
  note: Reverse the descending tunnel; take the ascending passage toward the entrance rather than the relic bridges.

step "Return to the cave entrance"
  label: banethil_exit03
  requires: banethil_entrance
  goto "Teldrassil" 44.28 58.08 radius=10
  note: Follow the ascending tunnels back toward the entrance.

step "Exit Ban'ethil Barrow Den"
  label: banethil_exit04
  requires: banethil_entrance
  goto "Teldrassil" 44.3 57.9 radius=8
  note: Ascend the entrance ramp and step outside the building.

step "USE Tourmaline Phial at Pools of Arlithrien Moonwell for [Crown of the Earth]" when quest 933 is active
  label: nightelf096
  goto "Teldrassil" 42.4 67.1 radius=20 optional
  use 5621
  complete 933

step "ACCEPT [The Glowing Fruit] from the Strange Fruited Plant southwest of the Pools of Arlithrien." when (quest 930 is not completed and quest 930 is not active) and quest 918 is completed
  label: nightelf113a
  goto "Teldrassil" 42.7 76.1 radius=20 optional
  note: If the nearby plant does not offer the quest yet, check after Timberling Seeds and Sprouts are complete.
  accept 930

step "Finish the Gnarlpine bounty" when game is forever and quest 490 is active and quest 490 is not complete
  label: forever490finish
  goto "Teldrassil" 41.5 77.2 radius=45 optional
  complete 490
  note: Collect the remaining Gnarlpine Fangs, 15 total, from isolated Gnarlpine furbolgs. Do not pull groups.

step "HEARTH or return to Dolanaar."
  label: nightelf097
  optional
  goto "Teldrassil" 56.0 57.3 radius=20
  use 6948
  note: Use your Hearthstone only if bound to Dolanaar and ready; otherwise take the road back. This step completes when you arrive, whether you hearth or travel.

step "TURN IN [The Relics of Wakening] to Athridas Bearmantle" when quest 483 is active and quest 483 is complete
  label: nightelf098
  goto "Teldrassil" 56.0 57.3 radius=20 optional
  turnin 483

step " ACCEPT [Ursal the Mauler] from Athridas Bearmantle" when level >= 10 and quest 483 is completed and quest 486 is not active and quest 486 is not completed
  label: nightelf486accept
  optional
  goto "Teldrassil" 56.0 57.3 radius=20 optional
  accept 486
  note: A separate southern detour for a difficult named mob. Skip if underleveled or solo and unsafe. Ursal is at 38.8, 78.9; the main route does not require this quest.

step "TURN IN [Escaping Ban'ethil] to Sentinel Kyra Starsong" when game is forever and quest 99053 is active and quest 99053 is complete
  label: forever99053turn
  goto "Teldrassil" 56.0 59.52 radius=20 optional
  turnin 99053
  note: Only if you completed the optional escort.

step "TURN IN [Crown of the Earth] to Corithras Moonrage" when (quest 933 is active) and quest 933 is complete
  label: nightelf100
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  turnin 933

step "ACCEPT [Crown of the Earth] from Corithras Moonrage" when (quest 7383 is not completed and quest 7383 is not active) and quest 933 is completed and quest 934 is not active and quest 934 is not completed
  label: nightelf101
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  accept 7383 934 any

step "TURN IN [Bounty: Gnarlpine Furbolg] to Sentinel Shayla Nightbreeze." when game is forever and level >= 5 and quest 490 is active and quest 490 is complete
  label: forever490turnin
  goto "Teldrassil" 40.5 50.7 radius=20 optional
  turnin 490

step "TURN IN [The Sisterhood of Elune] to Sister Aquinne" when game is forever and quest 98391 is active
  label: spf_full_98391_turnin
  goto "Darnassus" 28.93 45.8 radius=20 optional
  turnin 98391

step "ACCEPT [The Temple of the Moon] from Sister Aquinne" when quest 2519 is not completed and quest 2519 is not active
  label: nightelf104
  goto "Darnassus" 29.0 45.8 radius=20 optional
  accept 2519

step "ACCEPT [Eyes of the Sentinels] from Sentinel Dalia Sunblade" when game is forever and quest 98067 is not completed and quest 98067 is not active
  label: forever98067accept
  goto "Darnassus" 39.65 89.54 radius=20 optional
  accept 98067

step "TURN IN [The Temple of the Moon] to Priestess A'moora" when quest 2519 is active
  label: nightelf105
  goto "Darnassus" 36.7 85.9 radius=20 optional
  turnin 2519
  note: go to the back and take ramp up.

step "ACCEPT [Tears of the Moon] from Priestess A'moora" when (quest 2518 is not completed and quest 2518 is not active) and quest 2519 is completed
  label: nightelf106
  goto "Darnassus" 36.7 85.9 radius=20 optional
  accept 2518

step "Place a Sentinel Owl at the bank" when game is forever and quest 98067 is active
  label: forever98067bank
  goto "Darnassus" 40.73 42.72 radius=20 optional
  use 279378
  complete 98067 objective=2
    note: Stop here and use the Lunar Pendant near the bank.

step "TURN IN [Rellian Greenspyre] to Rellian Greenspyre" when quest 922 is active
  label: nightelf102
  note: 06 | Darnassus pickups and Oracle Glade
  goto "Darnassus" 38.3 21.6 radius=20 optional
  turnin 922

step "ACCEPT [Tumors] from Rellian Greenspyre" when (quest 923 is not completed and quest 923 is not active) and quest 922 is completed
  label: nightelf103
  goto "Darnassus" 38.3 21.6 radius=20 optional
  accept 923

step "Place a Sentinel Owl at the Cenarion Hold tunnel entrance" when game is forever and quest 98067 is active
  label: forever98067cenarion
  goto "Darnassus" 33.19 16.12 radius=20 optional
  use 279378
  complete 98067 objective=1
  note: Stop here and use the Lunar Pendant near the tunnel entrance.

step "Place a Sentinel Owl at the Craftsman's Terrace Inn" when game is forever and quest 98067 is active
  label: forever98067inn
  goto "Darnassus" 66.97 15.70 radius=20 optional
  use 279378
  complete 98067 objective=3
  note: Stop here and use the Lunar Pendant near the inn.

step "SET HEARTH at the Darnassus inn."
  label: nightelfDarnassusHearth
  goto "Darnassus" 66.97 15.70 radius=20 optional
  hearth set="Darnassus"
  note: Speak to Innkeeper Saelienne.

step "Place a Sentinel Owl at the Darnassus city gate" when game is forever and quest 98067 is active
  label: forever98067gate
  goto "Teldrassil" 35.75 54.32 radius=20 optional
  use 279378
  complete 98067 objective=4
  note: Stop here and use the Lunar Pendant near the city gate.

step "KILL Timberling Tramplers and Mire Beasts for 5 Mossy Tumors (50%; about 10 kills) for [Tumors]" when quest 923 is active
  label: nightelf107
  goto "Teldrassil" 43.8 42.2 radius=20 optional
  complete 923

step " Optional: Search for Blackmoss the Fetid" when quest 927 is not completed and quest 927 is not active and item 5179 < 1
  label: nightelf107a
  optional
  goto "Teldrassil" 42 28 radius=20 optional
  collect 5179
  note: Search Wellspring Lake and its stream for the rare. Skip if absent or unsafe.

step "ACCEPT [The Moss-twined Heart] from the dropped heart" when quest 927 is not completed and quest 927 is not active and item 5179 >= 1
  label: nightelf107b
  use 5179
  accept 927

step "ACCEPT [The Enchanted Glade] from Sentinel Arynia Cloudsbreak" when quest 937 is not completed and quest 937 is not active
  label: nightelf108
  goto "Teldrassil" 38.3 34.4 radius=20 optional
  accept 937

step "USE Amethyst Phial at the Oracle Glade Moonwell." when quest 7383 is active and quest 7383 is not complete
  label: cp129_phial7383
  goto "Teldrassil" 38.4 34.1 radius=20 optional
  use 18152
  complete 7383

step "USE Amethyst Phial at the Oracle Glade Moonwell." when quest 934 is active and quest 934 is not complete
  label: cp129_phial934
  goto "Teldrassil" 38.4 34.1 radius=20 optional
  use 5623
  complete 934

step "Kill Bloodfeather harpies and collect 6 Bloodfeather Belts." when quest 937 is active and quest 937 is not complete
  label: grouped_nightelf109
  goto "Teldrassil" 36.2 38.4 radius=20 optional
  complete 937
  note: Hunt ordinary harpies southwest of the moonwell.

step "TURN IN [The Lost Runner] to Sentinel Eralya Leafshadow" when game is forever and quest 99046 is active
  label: spf99046_turnin
  goto "Teldrassil" 37.54 36.81 radius=20 optional
  turnin 99046

step "ACCEPT [Not Dead Yet] from Sentinel Eralya Leafshadow" when game is forever and quest 99047 is not completed and quest 99047 is not active and quest 99046 is completed
  label: spf99047_accept
  goto "Teldrassil" 37.54 36.81 radius=20 optional
  accept 99047

step "TURN IN [The Enchanted Glade] to Sentinel Arynia Cloudsbreak" when quest 937 is active and quest 937 is complete
  label: nightelf111
  goto "Teldrassil" 38.3 34.4 radius=20 optional
  turnin 937

step "ACCEPT [Teldrassil] from Sentinel Arynia Cloudsbreak" when (quest 940 is not completed and quest 940 is not active and quest 937 is completed) and game is classic
  label: nightelf112
  goto "Teldrassil" 38.3 34.4 radius=20 optional
  accept 940

step "ACCEPT [Darkness in the Glade] from Sentinel Arynia Cloudsbreak" when game is forever and quest 98392 is not completed and quest 98392 is not active and quest 937 is completed
  label: foreverDarknessAccept
  goto "Teldrassil" 37.4 34.4 radius=20 optional
  accept 98392

step "KILL and LOOT harpy leaders for [Darkness in the Glade]" when game is forever and quest 98392 is active and quest 98392 is not complete
  label: grouped_foreverGlade
  goto "Teldrassil" 35.05 39.28 radius=20 optional
  complete 98392 objective=1
  > KILL Hatescreech and loot the Amulet (0/1)
  goto "Teldrassil" 33.18 36.10 radius=20 optional
  complete 98392 objective=2
  > KILL Windmistress Gaedress and loot the Amulet (0/1)
  goto "Teldrassil" 34.24 27.92 radius=20 optional
  complete 98392 objective=3
  > KILL Witchmother Arysa and loot the Amulet (0/1)
  note: Kill nearby harpies for additional XP. Pull each leader away from the other harpies.

step "TURN IN [Darkness in the Glade] to Sentinel Arynia Cloudsbreak" when game is forever and quest 98392 is active and quest 98392 is complete
  label: foreverDarknessTurn
  goto "Teldrassil" 38.25 34.38 radius=20 optional
  turnin 98392

step "ACCEPT [The Oracle Tree] from Sentinel Arynia Cloudsbreak" when game is forever and quest 98398 is not completed and quest 98398 is not active and quest 98392 is completed
  label: foreverOracleAccept
  goto "Teldrassil" 37.4 34.4 radius=20 optional
  accept 98398

step "TURN IN [The Oracle Tree] at the Oracle Tree Bark" when game is forever and quest 98398 is active
  label: foreverOracleTurn
  goto "Teldrassil" 36.96 34.04 radius=20 optional
  turnin 98398

step "ACCEPT [Teldrassil] from the Oracle Tree Bark" when game is forever and quest 98398 is completed and quest 940 is not completed and quest 940 is not active
  label: forever940accept
  goto "Teldrassil" 36.96 34.04 radius=20 optional
  accept 940

step "ACCEPT [The Shimmering Frond] from Strange Fronded Plant" when quest 931 is not completed and quest 931 is not active
  label: nightelf113
  goto "Teldrassil" 34.6 28.8 radius=20 optional
  accept 931

step "ACCEPT [Mist] from Mist" when quest 938 is not completed and quest 938 is not active
  label: nightelf114
  optional
  goto "Teldrassil" 31.5 31.6 radius=20 optional
  accept 938

step "ESCORT Mist to Arynia only if path is safe for [Mist]" when quest 938 is active
  label: nightelf115
  optional
  goto "Teldrassil" 38.3 34.4 radius=20 optional
  complete 938

step "TURN IN [Mist] to Sentinel Arynia Cloudsbreak" when (quest 938 is active) and quest 938 is complete
  label: nightelf116
  optional
  goto "Teldrassil" 38.3 34.4 radius=20 optional
  turnin 938
  note: Wait through conversation for the q

step " Check for [Teldrassil] from Arynia if the Oracle Tree chain was skipped" when game is forever and quest 937 is completed and quest 98398 is not completed and quest 940 is not completed and quest 940 is not active
  label: forever940fallback
  optional
  goto "Teldrassil" 38.3 34.4 radius=20 optional
  accept 940
  note: Skip if the quest is not offered.

step "KILL Lady Sathrah and loot spinnerets; avoid additional spiders for [Tears of the Moon]" when quest 2518 is active
  label: nightelf117
  goto "Teldrassil" 47.5 25.1 radius=20 optional
  complete 2518

step "HEARTH to Darnassus."
  label: nightelfDarnassusReturn
  optional
  goto "Darnassus" 38.3 21.6 radius=20
  use 6948
  note: Confirm your Hearthstone is bound to Darnassus and ready; otherwise return by road. This step completes when you arrive, whether you hearth or travel.

step "TURN IN [Tumors] to Rellian Greenspyre" when (quest 923 is active) and quest 923 is complete
  label: nightelf124
  note: 07 | Darnassus turn-ins and final Dolanaar quests
  goto "Darnassus" 38.3 21.6 radius=20 optional
  turnin 923

step "ACCEPT [Return to Denalan] from Rellian Greenspyre" when (quest 2498 is not completed and quest 2498 is not active) and quest 923 is completed
  label: nightelf125
  goto "Darnassus" 38.3 21.6 radius=20 optional
  accept 2498

step "TURN IN [Teldrassil] to Arch Druid Fandral Staghelm" when quest 940 is active
  label: nightelf126
  goto "Darnassus" 34.9 9.2 radius=20 optional
  turnin 940
  note: UP the ramp!

step "ACCEPT [Grove of the Ancients] from Arch Druid Fandral Staghelm" when quest 940 is completed and quest 952 is not completed and quest 952 is not active
  label: nightelf952accept
  goto "Darnassus" 34.9 9.2 radius=20 optional
  accept 952
  note: Carry this for the southern Darkshore trip.

step "Return to Dolanaar by road."
  label: nightelf118
  goto "Teldrassil" 55.6 59.8 radius=25

step "TURN IN [Not Dead Yet] to Byancie" when game is forever and quest 99047 is active
  label: spf99047_turnin
  goto "Teldrassil" 55.29 56.82 radius=20 optional
  turnin 99047

step "ACCEPT [The Great Tree Provides] from Byancie" when game is forever and quest 99047 is completed and quest 99050 is not completed and quest 99050 is not active
  label: forever99050accept
  goto "Teldrassil" 55.29 56.82 radius=20 optional
  accept 99050
  note: Buy an Empty Vial and Refreshing Spring Water in town before leaving.

step "TURN IN [Crown of the Earth] to Corithras Moonrage" when (quest 7383 is active) and quest 7383 is complete
  label: nightelf119
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  turnin 7383

step "TURN IN [Crown of the Earth] to Corithras Moonrage." when quest 934 is active and quest 934 is complete
  label: spf14_934_return
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  turnin 934

step "ACCEPT [Crown of the Earth] from Corithras Moonrage" when (quest 935 is not completed and quest 935 is not active) and (quest 7383 is completed or quest 934 is completed)
  label: nightelf120
  goto "Teldrassil" 56.1 61.7 radius=20 optional
  accept 935

step "TURN IN [The Adventurer] to Lyreena Duskblade" when game is forever and quest 96630 is active
  label: forever96630early
  goto "Teldrassil" 57.57 56.64 radius=20 optional
  turnin 96630

step "TURN IN [The Great Outdoors] to Lyreena Duskblade" when game is forever and quest 96606 is active and quest 96606 is complete
  label: forever96606early
  goto "Teldrassil" 57.57 56.64 radius=20 optional
  turnin 96606
  note: SKIP [Camping 101: Cooking] and other Camping 101 profession lessons; use the profession guide.

step "BUY an Empty Vial from Narret Shadowgrove" when game is forever and quest 99050 is active and item 3371 < 1
  label: forever99050vial
  goto "Teldrassil" 55.3 57.2 radius=20 optional
  collect 3371
  note: Upstairs in the tower near Byancie.

step "BUY Refreshing Spring Water from Innkeeper Keldamyr." when game is forever and quest 99050 is active and item 159 < 1
  label: cp21_99050_water
  goto "Teldrassil" 55.6 59.8 radius=20 optional
  collect 159 count=1 for=99050
  note: Keep the water and empty vial for Byancie; do not drink the last water.

step "Collect ingredients for Eralya's remedy" when game is forever and quest 99050 is active and quest 99050 is not complete
  label: grouped_forever99050
  goto "Teldrassil" 56.6 68.9 radius=20 optional
  complete 99050 objective=1
  > Collect 6 Dewy Lasher Fronds
  complete 99050 objective=2
  > Obtain an Empty Vial
  complete 99050 objective=3
  > Obtain Refreshing Spring Water
  > KILL Lasher Sproutlings and loot 6 Dewy Lasher Fronds

step " Defeat Ursal the Mauler" when quest 486 is active and quest 486 is not complete
  label: nightelf486complete
  optional
  goto "Teldrassil" 38.8 78.9 radius=30 optional
  complete 486
  note: Only if you accepted this quest and can safely defeat Ursal. This is a long detour west of the lake.

step "TURN IN [The Shimmering Frond] to Denalan" when quest 931 is active
  label: nightelf121
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  turnin 931

step "TURN IN [The Glowing Fruit] to Denalan." when quest 930 is active
  label: nightelf121c
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  turnin 930

step "TURN IN [The Moss-twined Heart] to Denalan." when quest 927 is active
  label: nightelf121d
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  turnin 927

step "TURN IN [Return to Denalan] to Denalan." when quest 2498 is active
  label: nightelf131b
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  turnin 2498
  note: SKIP [Oakenscowl]. Elite target; not part of solo progression.

step "ACCEPT [Planting the Heart] from Denalan." when quest 927 is completed and quest 941 is not completed and quest 941 is not active
  label: nightelf121e
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  accept 941

step "TURN IN [Planting the Heart] at Denalan's Planter beside him." when quest 941 is active
  label: nightelf121f
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  turnin 941

step "ACCEPT [The Sprouted Fronds] from the sprouts that grow in Denalan's planter." when quest 931 is completed and quest 2399 is not completed and quest 2399 is not active
  label: nightelf121a
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  accept 2399

step "TURN IN [The Sprouted Fronds] at the sprouted frond." when quest 2399 is active
  label: nightelf121b
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  turnin 2399

step "KILL Oakenscowl in his cave on the southern bank and loot the Gargantuan Tumor." when quest 2499 is active
  label: nightelf131d
  optional
  goto "Teldrassil" 53.9 74 radius=20 optional
  note: Attempt only when safe; it is a tough named mob.
  complete 2499

step "TURN IN [Oakenscowl] to Denalan if complete." when ((quest 2499 is active) and quest 2499 is complete) and quest 2499 is complete
  label: nightelf131e
  optional
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  turnin 2499

step "LEVEL CHECK: reach level 10 before continuing. Finish safe deferred objectives or isolated timberlings." when level < 10
  label: nightelf122
  goto "Teldrassil" 58.9 67.2 radius=20 optional
  grind 10

step "GO TO the Fel Rock cave entrance." when level >= 10 and quest 932 is active and quest 932 is not complete
  label: nightelf083_path01
  goto "Teldrassil" 54.59 52.12 radius=10

step "KILL Lord Melenas in Fel Rock and LOOT Melenas' Head for [Twisted Hatred]" when level >= 10 and quest 932 is active and quest 932 is not complete
  label: nightelf083
  goto "Teldrassil" 51.22 50.81 radius=20 optional
  complete 932
  > Follow the cave west to the back chamber at 51.22,50.81. Clear the satyrs one at a time before pulling Melenas.

step "LEAVE Fel Rock by the entrance." when quest 932 is active and quest 932 is complete and subzone is "Fel Rock"
  label: nightelf083_exit01
  goto "Teldrassil" 54.59 52.12 radius=10

step "TURN IN [Twisted Hatred] to Tallonkai Swiftroot" when (quest 932 is active) and quest 932 is complete
  label: nightelf084
  goto "Teldrassil" 55.6 56.9 radius=20 optional
  turnin 932
  note: The Forever follow-up is an elite quest with extra travel. It stays out of this guide. SKIP the second [Twisted Hatred] if offered. Xethorr is elite.

step "TURN IN [Twisted Hatred] to Tallonkai Swiftroot" when game is forever and quest 98403 is active and quest 98403 is complete 
  label: forever98403turn
  goto "Teldrassil" 55.6 56.9 radius=20 optional
  turnin 98403
  note: Only if you independently completed the elite follow-up.

step "TURN IN [Ursal the Mauler] to Athridas Bearmantle" when quest 486 is active and quest 486 is complete
  label: nightelf486turn
  goto "Teldrassil" 56.0 57.3 radius=20 optional
  turnin 486
  note: Only if you chose to complete the optional quest.

step "TURN IN [The Great Tree Provides] to Byancie" when game is forever and quest 99050 is active and quest 99050 is complete
  label: forever99050turnin
  goto "Teldrassil" 55.29 56.82 radius=20 optional
  turnin 99050

step "ACCEPT [Easing Suffering] from Byancie" when game is forever and quest 99050 is completed and quest 99073 is not completed and quest 99073 is not active
  label: forever99073accept
  goto "Teldrassil" 55.29 56.82 radius=20 optional
  accept 99073

step "TURN IN [Easing Suffering] to Sentinel Eralya Leafshadow" when game is forever and quest 99073 is active
  label: forever99073turnin
  goto "Teldrassil" 37.54 36.81 radius=20 optional
  turnin 99073
  note: Deliver the Lashwater Salve received from Byancie.

step "ACCEPT [Nessa Shadowsong] from Mydrannul" when quest 6344 is not completed and quest 6344 is not active
  label: nightelf132
  goto "Darnassus" 70.8 45.3 radius=20 optional
  accept 6344
  note: Skip if Mydrannul does not offer this quest.

step "HEARTH to Darnassus."
  label: nightelfDarnassusReturnFinal
  optional
  goto "Darnassus" 34.9 9.2 radius=20
  use 6948
  note: Confirm your Hearthstone is bound to Darnassus and ready; otherwise return by road. This step completes when you arrive, whether you hearth or travel.

step "TURN IN [Crown of the Earth] to Arch Druid Fandral Staghelm" when quest 935 is active
  label: nightelf127
  goto "Darnassus" 34.9 9.2 radius=20 optional
  turnin 935

step "ACCEPT [Crown of the Earth] from Arch Druid Fandral Staghelm" when game is forever and quest 98046 is not active and quest 98046 is not completed and quest 935 is completed
  label: spf_full_98046_accept
  goto "Darnassus" 34.8 9.24 radius=20 optional
  accept 98046

step "TURN IN [Crown of the Earth] to Lariia" when game is forever and quest 98046 is active
  label: spf_full_98046_turnin
  goto "Darnassus" 40.34 88.69 radius=20 optional
  turnin 98046

step "ACCEPT [Crown of the Earth] from Lariia" when game is forever and quest 98065 is not active and quest 98065 is not completed and quest 98046 is completed
  label: spf_full_98065_accept
  goto "Darnassus" 40.34 88.69 radius=20 optional
  accept 98065

step "TURN IN [Eyes of the Sentinels] to Sentinel Dalia Sunblade" when game is forever and quest 98067 is active and quest 98067 is complete
  label: forever98067turnin
  goto "Darnassus" 39.65 89.54 radius=20 optional
  turnin 98067

step "TURN IN [Tears of the Moon] to Priestess A'moora" when (quest 2518 is active) and quest 2518 is complete
  label: nightelf128
  goto "Darnassus" 36.7 85.9 radius=20 optional
  turnin 2518

step "ACCEPT [Sathrah's Sacrifice] from Priestess A'moora" when (quest 2520 is not completed and quest 2520 is not active) and quest 2518 is completed
  label: nightelf129
  goto "Darnassus" 36.7 85.9 radius=20 optional
  accept 2520  
  note: A'moora gives you Sathrah's Sacrifice, the quest item needed at the fountain.

step "TURN IN [Crown of the Earth] to Tyrande Whisperwind" when game is forever and quest 98065 is active
  label: spf_full_98065_turnin
  goto "Darnassus" 39.09 81.59 radius=20 optional
  turnin 98065
  note: Top of the ramp in this building.

step "USE [Sathrah's Sacrifice] at the Temple of the Moon fountain" when quest 2520 is active
  label: nightelf130
  goto "Darnassus" 39.0 85.0 radius=20 optional
  use 8155
  complete 2520
  note: Stand in the fountain and use Sathrah's Sacrifice from your bags, then return to A'moora.

step "TURN IN [Sathrah's Sacrifice] to Priestess A'moora" when quest 2520 is active
  label: nightelf131
  goto "Darnassus" 36.7 85.9 radius=20 optional
  turnin 2520

step "Return to Denalan only if his delivery remains pending" when quest 2498 is active
  label: nightelf131a
  goto "Teldrassil" 60.9 68.5 radius=20 optional
  turnin 2498
  note: Normally completed on the previous lake visit.

step "GO TO the pink portal near the Darnassus bank and enter Rut'theran Village."
  label: nightelf133
  goto "Darnassus" 30.0 41.5 radius=20 optional
  enter "Teldrassil"

step "TURN IN [Nessa Shadowsong] to Nessa Shadowsong" when quest 6344 is active
  label: nightelf134
  goto "Teldrassil" 56.3 92.4 radius=20 optional
  turnin 6344

step "ACCEPT [The Bounty of Teldrassil] from Nessa Shadowsong" when (quest 6341 is not completed and quest 6341 is not active) and quest 6344 is completed
  label: nightelf135
  goto "Teldrassil" 56.3 92.4 radius=20 optional
  accept 6341

step "TAKE FP Rut'theran Village from Vesprystus."
  label: nightelf_rutheran_fp
  goto "Teldrassil" 58.4 94.0 radius=20 optional
  taxi "Rut'theran Village"

step "TURN IN [The Bounty of Teldrassil] to Vesprystus" when quest 6341 is active
  label: nightelf136
  goto "Teldrassil" 58.4 94.0 radius=20 optional
  turnin 6341

step "ACCEPT [Flight to Auberdine] from Vesprystus" when (quest 6342 is not completed and quest 6342 is not active) and quest 6341 is completed
  label: nightelf137
  goto "Teldrassil" 58.4 94.0 radius=20 optional
  accept 6342

step "Fly to Auberdine from Vesprystus." when quest 6342 is active and zone is not "Darkshore"
  label: nightelf_flight_auberdine
  goto "Teldrassil" 58.4 94.0 radius=20 optional
  fly "Auberdine"

step "Arrive in Darkshore."
  label: nightelf141
  enter "Darkshore"
  note: Take the boat from Rut'theran Village if not on the quest delivery flight.

step "TAKE FP Auberdine from Caylais Moonfeather."
  label: nightelf144
  goto "Darkshore" 36.3 45.5 radius=20 optional
  taxi "Auberdine"

step "TURN IN [Flight to Auberdine] to Laird" when quest 6342 is active
  label: nightelf139
  goto "Darkshore" 36.7 44.2 radius=20 optional
  turnin 6342

step "ACCEPT [Return to Nessa] from Laird" when (quest 6343 is not completed and quest 6343 is not active) and quest 6342 is completed
  label: nightelf140
  goto "Darkshore" 36.7 44.2 radius=20 optional
  accept 6343

step "FLY Auberdine to Rut'theran Village for Return to Nessa." when quest 6343 is active and zone is "Darkshore"
  label: nightelf_nessa_flight
  goto "Darkshore" 36.3 45.5 radius=20 optional
  fly "Rut'theran Village"

step "Arrive in Teldrassil before delivering the quest." when quest 6343 is active
  label: nightelf_nessa_arrival
  enter "Teldrassil"

step "TURN IN [Return to Nessa] to Nessa Shadowsong" when quest 6343 is active
  label: nightelf142
  goto "Teldrassil" 56.3 92.4 radius=20 optional
  turnin 6343

step "FLY back to Auberdine." when zone is "Teldrassil"
  label: nightelf_auberdine_return
  goto "Teldrassil" 58.4 94.0 radius=20 optional
  fly "Auberdine"

step "Arrive at Auberdine."
  label: nightelf_auberdine_return_arrival
  enter "Darkshore"

step "SET HEARTH at Auberdine inn."
  label: nightelf_auberdine_hearth
  goto "Darkshore" 37.0 44.1 radius=20 optional
  hearth set="Auberdine"

step "ACCEPT [Buzzbox 827] from Wizbang Cranktoggle upstairs in the inn." when game is forever and level < 13 and quest 983 is not completed and quest 983 is not active
  label: ne_early_983_accept
  goto "Darkshore" 36.98 44.14 radius=20 optional
  accept 983

step "ACCEPT [Tools of the Highborne] from Thundris Windweaver." when quest 958 is not completed and quest 958 is not active and level >= 9
  label: cp21_spf10_958_accept
  goto "Darkshore" 37.40 40.13 radius=20 optional
  accept 958

step "ACCEPT [How Big a Threat?] from Terenthis." when quest 984 is not completed and quest 984 is not active and level >= 10
  label: cp21_book0429
  goto "Darkshore" 39.3 43.4 radius=20 optional
  accept 984

step "ACCEPT [Washed Ashore] from Gwennyth Bly'Leggonde." when quest 3524 is not completed and quest 3524 is not active
  label: nightelf_washed_accept
  goto "Darkshore" 36.6 45.5 radius=20 optional
  accept 3524

step "LOOT Sea Creature Bones from the beached creature south of Auberdine." when quest 3524 is active and quest 3524 is not complete
  label: nightelf_south_beach
  goto "Darkshore" 36.37 50.92 radius=20 optional
  complete 3524 objective=1
  note: Follow the beach south from Auberdine to the large beached carcass. Return along the same shore.

step "LOOT 6 Crawler Legs along the south shore for [Buzzbox 827]." when game is forever and quest 983 is active and item 5385 < 6
  label: ne_early_983_legs
  goto "Darkshore" 35.6 47.1 radius=20 optional
  collect 5385 count=6 for=983
  > LOOT 6 Crawler Legs from nearby Tide Crawlers.

step "TURN IN [Buzzbox 827] at the Buzzbox south of Auberdine." when game is forever and quest 983 is active and item 5385 >= 6
  label: ne_early_983_turnin
  goto "Darkshore" 36.66 46.26 radius=20 optional
  turnin 983

step "ACCEPT [Buzzbox 411] from the Buzzbox." when game is forever and quest 983 is completed and quest 1001 is not completed and quest 1001 is not active
  label: ne_early_1001_accept
  goto "Darkshore" 36.66 46.26 radius=20 optional
  accept 1001
  note: Carry this quest into Chapter 10 Darkshore; do not make a separate northern expedition now.

step "Follow the road south to scout the Blackwood camp for [How Big a Threat?]." when quest 984 is active and quest 984 is not complete
  label: cp21_threat_scout
  goto "Darkshore" 38.82 53.78 radius=20 optional
  complete 984
  note: Approach until discovery registers; no need to fight the furbolgs yet.

step "ACCEPT [The Fall of Ameth'Aran] from Sentinel Tysha Moonblade." when quest 953 is not completed and quest 953 is not active and level >= 9
  label: cp21_spf10_953_accept
  goto "Darkshore" 40.30 59.73 radius=20 optional
  accept 953

step "Read the two Ameth'Aran tablets and collect relics from nearby Highborne ghosts." when (quest 953 is active and quest 953 is not complete) or (quest 958 is active and quest 958 is not complete)
  label: cp21_ametharan
  goto "Darkshore" 43.31 58.70 radius=20 optional when quest 953 is active and quest 953 is not complete
  complete 953 objective=1 when quest 953 is active
  > Read the Lay of Ameth'Aran tablet.
  goto "Darkshore" 42.67 63.10 radius=20 optional when quest 953 is active and quest 953 is not complete
  complete 953 objective=2 when quest 953 is active
  > Read the Fall of Ameth'Aran tablet.
  goto "Darkshore" 42.68 60.39 radius=20 optional when quest 958 is active and quest 958 is not complete
  collect 5360 count=7 for=958 when quest 958 is active
  > Loot seven Highborne Relics from the ghosts.
  note: Fight single ghosts and avoid crowded camps. Chapter 10 retains the full later recovery circuit.

step "TURN IN [The Fall of Ameth'Aran] to Sentinel Tysha Moonblade." when quest 953 is active and quest 953 is complete
  label: cp21_spf10_953_turnin
  goto "Darkshore" 40.30 59.73 radius=20 optional
  turnin 953

step "Return along the road to Terenthis in Auberdine." when quest 984 is active and quest 984 is complete
  label: cp21_threat_return
  goto "Darkshore" 39.3 43.4 radius=20 optional
  turnin 984

step "ACCEPT [How Big a Threat?] from Terenthis." when (quest 985 is not completed and quest 985 is not active) and quest 984 is completed and level >= 10
  label: cp21_book0451
  goto "Darkshore" 39.3 43.4 radius=20 optional
  accept 985

step "ACCEPT [Thundris Windweaver] from Terenthis." when (quest 4761 is not completed and quest 4761 is not active) and quest 984 is completed
  label: cp21_book0474
  goto "Darkshore" 39.3 43.4 radius=20 optional
  accept 4761

step "TURN IN [Thundris Windweaver] to Thundris Windweaver." when quest 4761 is active
  label: cp21_thundris_delivery
  goto "Darkshore" 37.40 40.13 radius=20 optional
  turnin 4761
  note: Carry the furbolg combat follow-up for Chapter 10.

step "TURN IN [Tools of the Highborne] to Thundris Windweaver." when quest 958 is active and item 5360 >= 7
  label: cp21_spf10_958_turnin
  goto "Darkshore" 37.40 40.13 radius=20 optional
  turnin 958

step "TURN IN [Washed Ashore] to Gwennyth Bly'Leggonde." when (quest 3524 is active) and quest 3524 is complete
  label: nightelf_washed_turnin
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 3524

step "ACCEPT [Washed Ashore] follow-up from Gwennyth." when quest 3524 is completed and quest 4681 is not completed and quest 4681 is not active
  label: nightelf_washed2_accept
  goto "Darkshore" 36.6 45.5 radius=20 optional
  accept 4681

step "LOOT Sea Turtle Remains from the sunken carcass." when quest 4681 is active
  label: nightelf_washed2_collect
  goto "Darkshore" 31.84 46.30 radius=20 optional
  complete 4681 objective="Sea Turtle Remains"
  note: Swim out from the shore; watch your breath and return to the surface.

step "TURN IN [Washed Ashore] to Gwennyth." when (quest 4681 is active) and quest 4681 is complete
  label: nightelf_washed2_turnin
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 4681

step "ACCEPT [For Love Eternal] from Cerellean Whiteclaw" when level >= 11 and quest 963 is not completed and quest 963 is not active
  label: nightelf963accept
  goto "Darkshore" 35.7 43.6 radius=20 optional
  accept 963
  note: Carry this quest for the later Darkshore chapter; Anaya is a higher-level target.

step "Check your departure level before leaving Darkshore."
  label: nightelf_departure_check
  note: On Forever, aim for at least level 12 (preferably 13) before leaving for Westfall. Finish suitable nearby quest objectives first; avoid higher-level camps. If still short, record the level and XP for testing. On Classic, aim for level 13. Keep [For Love Eternal] for Chapter 10. The route visits Anaya on the first Ameth’Aran circuit.

step "TAKE the boat from Auberdine to Stormwind Harbor." when game is forever
  label: nightelf200
  goto "Darkshore" 30.5 40.9 radius=20 optional
  enter "Stormwind City"
  note: Verify that the boat is going to Stormwind before boarding.

step "ACCEPT [Philmor's Favor] from Manifest Clerk Philmor." when game is forever and zone is "Stormwind City" and level >= 9 and quest 97222 is not completed and quest 97220 is not active and quest 97220 is not completed
  label: a00_philmor
  goto "Stormwind City" 30.49 28.75 radius=20 optional
  accept 97220
  note: Philmor is on the harbor level. Keep the shipment for Elaine Trias in the Trade District.

step "TURN IN [Philmor's Favor] to Elaine Trias." when game is forever and zone is "Stormwind City" and quest 97220 is active
  label: a00_philmor_elaine
  goto "Stormwind City" 66.56 73.35 radius=20 optional
  turnin 97220
  note: Take the harbor ramps up to the city and follow the streets and canal bridges to the Trade District. Enter Trias' cheese shop.

step "ACCEPT [Gatehouse Goods] from Elaine Trias." when game is forever and zone is "Stormwind City" and quest 97220 is completed and level >= 9 and quest 97222 is not active and quest 97222 is not completed
  label: a00_philmor_goods
  goto "Stormwind City" 66.56 73.35 radius=20 optional
  accept 97222

step "Carry the shipment upstairs to the Gatehouse Door." when game is forever and zone is "Stormwind City" and quest 97222 is active and quest 97222 is not complete
  label: a00_philmor_door
  goto "Stormwind City" 66.42 74.61 radius=20 optional
  use 277198
  complete 97222 objective=1
  > Leave the shipment outside the upstairs door.

step "TURN IN [Gatehouse Goods] to Elaine Trias." when game is forever and zone is "Stormwind City" and quest 97222 is complete and quest 97222 is active
  label: a00_philmor_done
  goto "Stormwind City" 66.56 73.35 radius=20 optional
  turnin 97222
  note: Go back downstairs to Elaine.

step "TAKE the boat to Menethil Harbor." when game is classic
  label: nightelf201
  goto "Darkshore" 32.3 44.1 radius=20 optional
  enter "Wetlands"

step "TAKE FP Menethil Harbor." when game is classic
  label: nightelf202
  goto "Wetlands" 9.6 59.6 radius=20 optional
  taxi "Menethil Harbor"

step "Follow the Wetlands road toward Dun Algaz (1/7)." when game is classic and zone is "Wetlands"
  label: nightelf_wetlands_road
  goto "Wetlands" 11.29 53.52 radius=20
  note: Stay on the road and avoid high-level mobs.

step "Follow the Wetlands road toward Dun Algaz (2/7)." when game is classic and zone is "Wetlands"
  label: nightelf_wetlands_road_2
  goto "Wetlands" 23.13 43.43 radius=20
  note: Stay on the road and avoid high-level mobs.

step "Follow the Wetlands road toward Dun Algaz (3/7)." when game is classic and zone is "Wetlands"
  label: nightelf_wetlands_road_3
  goto "Wetlands" 37.35 36.79 radius=20
  note: Stay on the road and avoid high-level mobs.

step "Follow the Wetlands road toward Dun Algaz (4/7)." when game is classic and zone is "Wetlands"
  label: nightelf_wetlands_road_4
  goto "Wetlands" 49.79 39.21 radius=20
  note: Stay on the road and avoid high-level mobs.

step "Follow the Wetlands road toward Dun Algaz (5/7)." when game is classic and zone is "Wetlands"
  label: nightelf_wetlands_road_5
  goto "Wetlands" 56.26 52.75 radius=20
  note: Stay on the road and avoid high-level mobs.

step "Follow the Wetlands road toward Dun Algaz (6/7)." when game is classic and zone is "Wetlands"
  label: nightelf_wetlands_road_6
  goto "Wetlands" 57.71 69.11 radius=20
  note: Stay on the road and avoid high-level mobs.

step "Follow the Wetlands road toward Dun Algaz (7/7)." when game is classic and zone is "Wetlands"
  label: nightelf_wetlands_road_7
  goto "Wetlands" 54.39 72.04 radius=20
  note: Stay on the road and avoid high-level mobs.

step "Enter Loch Modan through Dun Algaz." when game is classic
  label: nightelf_loch_arrival
  enter "Loch Modan"

step "TAKE FP Thelsamar from Thorgrum Borrelson." when game is classic
  label: nightelf_thelsamar_fp
  goto "Loch Modan" 33.9 51.0 radius=20 optional
  taxi "Thelsamar"

step "Follow the road through the South Gate Pass to Dun Morogh." when game is classic
  label: nightelf_dun_morogh_road
  enter "Dun Morogh"
  note: Travel south from Thelsamar to South Gate Pass, then stay on the road west toward Ironforge.

step "TAKE FP Ironforge from Gryth Thurden." when game is classic
  label: nightelf_ironforge_fp
  goto "Ironforge" 55.5 47.7 radius=20 optional
  taxi "Ironforge"

step "Travel to Ironforge and take the Deeprun Tram to Stormwind." when game is classic
  label: nightelf204
  goto "Ironforge" 76.5 51.2 radius=20 optional
  leave "Ironforge"

step "ACCEPT [Deeprun Rat Roundup] from Monty." when game is classic and level >= 10 and quest 6661 is not active and quest 6661 is not completed
  label: ne6661_accept
  accept 6661
  > Find Monty on the middle platform near the wall, on the Ironforge side of the tram.

step "USE the Rat Catcher's Flute to capture 5 Deeprun Rats." when game is classic and quest 6661 is active and quest 6661 is not complete
  label: ne6661_collect
  use 17117
  complete 6661
  > Target the small grey rats on the Ironforge platform and use the flute (Quest Item Button) until 5 are captured.

step "TURN IN [Deeprun Rat Roundup] to Monty." when game is classic and quest 6661 is active and quest 6661 is complete
  label: ne6661_turnin
  turnin 6661

step "ACCEPT [Me Brother, Nipsy] from Monty." when game is classic and quest 6661 is completed and quest 6662 is not completed and quest 6662 is not active
  label: ne6662_accept
  accept 6662

step "Ride the Deeprun Tram to Stormwind and TURN IN [Me Brother, Nipsy]." when game is classic and quest 6662 is active
  label: ne6662_turnin
  turnin 6662
  note: Board the tram and ride to the Stormwind platform. Find Nipsy on the middle platform near the wall.

step "Ride the Deeprun Tram and enter Stormwind City." when game is classic
  label: nightelf204_arrival
  enter "Stormwind City"

step "TAKE FP Stormwind City from Dungar Longdrink."
  label: nightelf205
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 optional when game is forever
  taxi "Stormwind City"

step "HANDOFF: Continue with Chapter 05 Westfall (13-16)."
  label: nightelf206
  enter "Stormwind City"
  note: Congratulations! You have finished the Night Elf starting route. Continue with the shared Alliance leveling guide.
]])
