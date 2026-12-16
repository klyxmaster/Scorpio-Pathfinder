ScorpioPathfinder.LoadBundled([[
format 2
names
  item 4702 "Prospector's Pick"
  item 5411 "Winterhoof Cleansing Totem"
  item 5415 "Thunderhorn Cleansing Totem"
  item 5416 "Wildmane Cleansing Totem"
  item 287505 "Tender Strider Meat"
  quest 886 "The Barrens Oases"
  quest 860 "Sergra Darkthorn"
  quest 99411 "Kyle's Gone Missing!"
  quest 99108 "Sparring Match"
  quest 96130 "Chakuyak"
  quest 98430 "The Longwalkers"
  quest 98424 "Fizsprocket's Notes"
  quest 99082 "The High Chieftain"
  quest 99080 "Drive Them Out"
  quest 99101 "Our Ancient Enemy"
  quest 99081 "Grim Tidings"
  quest 95805 "Grace of An'she and Mu'sha"
  zone 1412 "Mulgore"
  zone 1456 "Thunder Bluff"
  zone 1413 "The Barrens"
  quest 743 "Dangers of the Windfury"
  quest 744 "Preparation for Ceremony"
  quest 745 "Sharing the Land"
  quest 746 "Dwarven Digging"
  quest 747 "The Hunt Begins"
  quest 748 "Poison Water"
  quest 749 "The Ravaged Caravan"
  quest 750 "The Hunt Continues"
  quest 751 "The Ravaged Caravan"
  quest 752 "A Humble Task"
  quest 753 "A Humble Task"
  quest 754 "Winterhoof Cleansing"
  quest 755 "Rites of the Earthmother"
  quest 756 "Thunderhorn Totem"
  quest 757 "Rite of Strength"
  quest 758 "Thunderhorn Cleansing"
  quest 759 "Wildmane Totem"
  quest 760 "Wildmane Cleansing"
  quest 761 "Swoop Hunting"
  quest 763 "Rites of the Earthmother"
  quest 764 "The Venture Co."
  quest 765 "Supervisor Fizsprocket"
  quest 766 "Mazzranache"
  quest 767 "Rite of Vision"
  quest 770 "The Demon Scarred Cloak"
  quest 96659 "The Adventurer"
  quest 96605 "The Great Outdoors"
  quest 97485 "Traditions of the Bluff"
  quest 98435 "Thunderhorn's Report"
  item 278079 "Bundle of Herbs"
  item 278080 "Bundle of Dried Cedar Twigs"
  item 278081 "Sinew Thread"
  item 278083 "Ceremonial Flint and Tinder"
  item 278078 "Prepared Incense"
  item 4851 "Dirt-stained Map"
  quest 771 "Rite of Vision"
  quest 772 "Rite of Vision"
  quest 773 "Rite of Wisdom"
  quest 775 "Journey into Thunder Bluff"
  quest 776 "Rites of the Earthmother"
  quest 780 "The Battleboars"
  quest 781 "Attack on Camp Narache"
  quest 833 "A Sacred Burial"
  quest 854 "Journey to the Crossroads"
  quest 844 "Plainstrider Menace"
  quest 861 "The Hunter's Way"
  quest 1656 "A Task Unfinished"
  quest 3376 "Break Sharptusk!"
  quest 99079 "Longwalker Malah"
  item 281031 "Mulgore Expansion Plans"
  item 4854 "Demon Scarred Cloak"

guide h-00-tauren
title: Chapter 00: Tauren: Mulgore (1-12)
group: Scorpio Starting
games: classic, forever
faction: horde
races: tauren
levels: 1-12
version: 10
next: h-03-barrens

step "ACCEPT [The Hunt Begins] from Grull Hawkwind" when quest 747 is not completed and quest 747 is not active
  label: tauren001
  note: 01 | Camp Narache and Red Cloud Mesa, target 1-3
  goto "Mulgore" 44.5 77.5 radius=20 optional
  accept 747

step "ACCEPT [A Humble Task] from Chief Hawkwind" when quest 752 is not completed and quest 752 is not active
  label: tauren002
  goto "Mulgore" 43.9 76.7 radius=20 optional
  accept 752

step "Red Cloud Mesa hunting" when (quest 747 is active and quest 747 is not complete)
  label: grouped_tauren003
  goto "Mulgore" 47.5 81.5 radius=45 optional when quest 747 is active and quest 747 is not complete
  complete 747 objective=1 when quest 747 is active
  > Collect 7 Plainstrider Feathers
  complete 747 objective=2 when quest 747 is active
  > Collect 7 Plainstrider Meat
  note: Hunt plainstriders on the way to the well.

step "TURN IN [A Humble Task] to Greatmother Hawkwind" when quest 752 is active
  label: tauren004
  goto "Mulgore" 48.8 80.9 radius=20 optional
  turnin 752

step "ACCEPT [A Humble Task] from Greatmother Hawkwind" when quest 752 is completed and quest 753 is not completed and quest 753 is not active
  label: tauren005
  goto "Mulgore" 48.8 80.9 radius=20 optional
  accept 753

step "LOOT Water Pitcher beside the well for [A Humble Task]" when quest 753 is active
  label: tauren006
  goto "Mulgore" 49.0 81.1 radius=20 optional
  complete 753

step "TURN IN [A Humble Task] to Chief Hawkwind" when (quest 753 is active) and quest 753 is complete
  label: tauren007
  goto "Mulgore" 43.9 76.7 radius=20 optional
  turnin 753

step "ACCEPT [Rites of the Earthmother] from Chief Hawkwind" when quest 753 is completed and quest 755 is not completed and quest 755 is not active
  label: tauren008
  goto "Mulgore" 43.9 76.7 radius=20 optional
  accept 755

step "TURN IN [The Hunt Begins] to Grull Hawkwind" when (quest 747 is active) and quest 747 is complete
  label: tauren009
  goto "Mulgore" 44.5 77.5 radius=20 optional
  turnin 747

step "ACCEPT [The Hunt Continues] from Grull Hawkwind" when quest 747 is completed and quest 750 is not completed and quest 750 is not active
  label: tauren010
  goto "Mulgore" 44.5 77.5 radius=20 optional
  accept 750
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "KILL Mountain Cougars until 10 Mountain Cougar Pelts for [The Hunt Continues]" when quest 750 is active
  label: tauren012
  goto "Mulgore" 47.5 88.7 radius=20 optional
  complete 750
  note: SKIP class introductions [Simple Note], [Etched Note], [Rune-Inscribed Note], [Verdant Note]. Use the separate class guide.

step "TURN IN [Rites of the Earthmother] to Seer Graytongue" when quest 755 is active
  label: tauren013
  goto "Mulgore" 42.5 90.1 radius=20 optional
  turnin 755

step "ACCEPT [Rite of Strength] from Seer Graytongue" when quest 755 is completed and quest 757 is not completed and quest 757 is not active
  label: tauren014
  goto "Mulgore" 42.5 90.1 radius=20 optional
  accept 757

step "ACCEPT [Grace of An'she and Mu'sha] from Seer Graytongue; this is a ten-minute timed delivery" when game is forever and quest 755 is completed and quest 95805 is not completed and quest 95805 is not active
  label: forever95805accept
  goto "Mulgore" 42.5 90.1 radius=20 optional
  accept 95805

step "TURN IN [Grace of An'she and Mu'sha] to the Ritual Fire in the southeastern hills; do not cross water" when game is forever and quest 95805 is active
  label: forever95805turnin
  goto "Mulgore" 56.6 88.7 radius=20 optional
  turnin 95805
  note: Go directly to the fire along dry ground before other objectives. Do not cross water; the incense must be delivered within ten minutes.

step "TURN IN [The Hunt Continues] to Grull Hawkwind" when (quest 750 is active) and quest 750 is complete
  label: tauren015
  goto "Mulgore" 44.5 77.5 radius=20 optional
  turnin 750

step "ACCEPT [The Battleboars] from Grull Hawkwind" when quest 750 is completed and quest 780 is not completed and quest 780 is not active
  label: tauren016
  goto "Mulgore" 44.5 77.5 radius=20 optional
  accept 780

step "LEVEL CHECK: reach level 3 before continuing. Finish isolated cougars if short." when level < 3
  label: tauren017
  goto "Mulgore" 47.5 88.7 radius=20 optional
  grind 3

step "ACCEPT [Break Sharptusk!] from Brave Windfeather" when quest 3376 is not completed and quest 3376 is not active
  label: tauren018
  goto "Mulgore" 44.2 77.0 radius=20 optional
  accept 3376

step "Brambleblade Ravine quests" when (quest 780 is active and quest 780 is not complete) or (quest 757 is active and quest 757 is not complete)
  label: grouped_tauren019
  goto "Mulgore" 53.5 82.5 radius=45 optional when quest 780 is active and quest 780 is not complete
  complete 780 objective=1 when quest 780 is active
  > Collect 8 Battleboar Snouts
  complete 780 objective=2 when quest 780 is active
  > Collect 8 Battleboar Flanks
  goto "Mulgore" 58.1 79.1 radius=45 optional when quest 757 is active and quest 757 is not complete
  complete 757 when quest 757 is active
  > Collect 12 Bristleback Belts from Bristleback Quilboar and Bristleback Shamans
  note: Hunt battleboars and quilboar together throughout the ravine.

step "KILL Chief Sharptusk Thornmantle and loot his head for [Break Sharptusk!]" when quest 3376 is active and quest 3376 is not complete
  label: tauren022
  goto "Mulgore" 61.0 78.0 radius=20 optional
  complete 3376
  > Loot 1 Chief Sharptusk Thornmantle's Head; pull his guards one at a time before attacking the chief

step "LOOT the Dirt-stained Map in the small cave southeast of Chief Sharptusk's tent." when quest 781 is not completed and quest 781 is not active and item 4851 < 1
  label: tauren023
  goto "Mulgore" 59.77 82.20 radius=20 optional
  collect 4851
  > Click the map inside the small cave. Wait for it to respawn if another player took it.

step "USE the Dirt-stained Map to accept [Attack on Camp Narache]." when quest 781 is not completed and quest 781 is not active and item 4851 >= 1
  label: tauren023_accept
  use 4851
  accept 781
  > Click the Quest Item Button.

step "TURN IN [The Battleboars] to Grull Hawkwind" when (quest 780 is active) and quest 780 is complete
  label: tauren025
  goto "Mulgore" 44.5 77.5 radius=20 optional
  turnin 780

step "TURN IN [Break Sharptusk!] to Brave Windfeather" when quest 3376 is active and quest 3376 is complete
  label: tauren026
  goto "Mulgore" 44.2 77.0 radius=20 optional
  turnin 3376

step "TURN IN [Rite of Strength] to Chief Hawkwind" when (quest 757 is active) and quest 757 is complete
  label: tauren024
  goto "Mulgore" 43.9 76.7 radius=20 optional
  turnin 757

step "TURN IN [Attack on Camp Narache] to Chief Hawkwind" when quest 781 is active
  label: tauren027
  goto "Mulgore" 43.9 76.7 radius=20 optional
  turnin 781

step "ACCEPT [Rites of the Earthmother] from Chief Hawkwind" when quest 757 is completed and quest 763 is not completed and quest 763 is not active
  label: tauren028
  goto "Mulgore" 43.9 76.7 radius=20 optional
  accept 763

step "LEVEL CHECK: reach level 4 only if still short after the ravine quest rewards, before accepting The Adventurer." when game is forever and level < 4 and quest 96659 is not completed and quest 96659 is not active
  label: cp44_tauren4
  goto "Mulgore" 46 76.8 radius=20 optional
  grind 4

step "ACCEPT [The Adventurer] from Chief Hawkwind." when game is forever and quest 757 is completed and quest 96659 is not completed and quest 96659 is not active
  label: spf96659_accept
  goto "Mulgore" 43.89 76.66 radius=20 optional
  accept 96659
  > Deliver this to Kaga Wildhoof at the Stonebull Lake campfire on the road to Bloodhoof Village.
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "ACCEPT [A Task Unfinished] from Antur Fallow" when quest 1656 is not completed and quest 1656 is not active
  label: tauren030
  goto "Mulgore" 39.2 81.2 radius=20 optional
  accept 1656

step "FOLLOW the road north out of Red Cloud Mesa to the Stonebull Lake campfire." when game is forever and quest 96659 is active
  label: spf96659_path01
  goto "Mulgore" 46.18 67.22 radius=20

step "TURN IN [The Adventurer] to Kaga Wildhoof." when game is forever and quest 96659 is active
  label: spf96659_turnin
  goto "Mulgore" 46.18 67.22 radius=20 optional
  turnin 96659

step "ACCEPT [The Great Outdoors] from Kaga Wildhoof." when game is forever and quest 96659 is completed and quest 96605 is not completed and quest 96605 is not active
  label: spf96605_accept
  goto "Mulgore" 46.18 67.22 radius=20 optional
  accept 96605

step "Sit beside Kaga's campfire until Boosted Rest is granted." when game is forever and quest 96605 is active and quest 96605 is not complete
  label: spf96605_complete
  goto "Mulgore" 46.18 67.22 radius=20 optional
  complete 96605
  > Listen to Kaga's story, then type /sit near the campfire and wait about 1 minute for Boosted Rest

step "TURN IN [The Great Outdoors] to Kaga Wildhoof." when game is forever and quest 96605 is active and quest 96605 is complete
  label: spf96605_turnin
  goto "Mulgore" 46.18 67.22 radius=20 optional
  turnin 96605
  note: SKIP [Camping 101: Cooking], [Camping 101: Herbalism] and [Camping 101: First Aid]. Profession training.

step "FOLLOW the road north out of Red Cloud Mesa toward Bloodhoof Village."
  label: tauren032
  goto "Mulgore" 46.7 63.4 radius=20

step "TURN IN [A Task Unfinished] to Innkeeper Kauth" when quest 1656 is active
  label: tauren036
  goto "Mulgore" 45.9 64.2 radius=20 optional
  turnin 1656

step "TURN IN [Rites of the Earthmother] to Baine Bloodhoof" when quest 763 is active
  label: tauren033
  note: 03 | Bloodhoof Village pickup circuit, target 5-7
  goto "Mulgore" 46.7 63.4 radius=20 optional
  turnin 763

step "LEVEL CHECK: reach level 5 only if still short after the Bloodhoof deliveries" when game is classic and level < 5
  label: tauren031
  goto "Mulgore" 46.7 63.4 radius=20 optional
  grind 5

step "LEVEL CHECK: reach level 5 only if still short after the campfire and Bloodhoof deliveries." when game is forever and level < 5
  label: cp44_tauren5
  goto "Mulgore" 46.7 63.4 radius=20 optional
  grind 5

step "ACCEPT [Rite of Vision] from Baine Bloodhoof" when quest 763 is completed and quest 767 is not completed and quest 767 is not active
  label: tauren034
  goto "Mulgore" 46.7 63.4 radius=20 optional
  accept 767

step "ACCEPT [Sharing the Land] from Baine Bloodhoof" when quest 745 is not completed and quest 745 is not active
  label: tauren035
  goto "Mulgore" 46.7 63.4 radius=20 optional
  accept 745

step "SET HEARTH at Innkeeper Kauth."
  label: tauren037
  goto "Mulgore" 45.9 64.2 radius=20 optional
  hearth set="Bloodhoof Village"

step "ACCEPT [Poison Water] from Mull Thunderhorn" when quest 748 is not completed and quest 748 is not active
  label: tauren038
  goto "Mulgore" 47.5 63.6 radius=20 optional
  accept 748

step "ACCEPT [Swoop Hunting] from Harken Windtotem" when quest 761 is not completed and quest 761 is not active
  label: tauren039
  goto "Mulgore" 47.7 62.7 radius=20 optional
  accept 761

step "ACCEPT [Dangers of the Windfury] from Ruul Eagletalon" when quest 743 is not completed and quest 743 is not active
  label: tauren040
  goto "Mulgore" 46.5 64.9 radius=20 optional
  accept 743

step "ACCEPT [Mazzranache] from Maur Raincaller" when quest 766 is not completed and quest 766 is not active
  label: tauren041
  goto "Mulgore" 46.2 60.8 radius=20 optional
  accept 766

step "TURN IN [Rite of Vision] to Zarlman Two-Moons" when quest 767 is active
  label: tauren042
  goto "Mulgore" 46.9 61.2 radius=20 optional
  turnin 767

step "ACCEPT [Rite of Vision] from Zarlman Two-Moons" when quest 767 is completed and quest 771 is not completed and quest 771 is not active
  label: tauren043
  goto "Mulgore" 46.9 61.2 radius=20 optional
  accept 771

step "ACCEPT [Longwalker Malah] from Brave Wildrunner" when game is forever and quest 99079 is not completed and quest 99079 is not active
  label: forever99079accept
  goto "Mulgore" 46.7 63.8 radius=20 optional
  accept 99079

step "ACCEPT [Sparring Match] from Krang Stonehoof" when game is forever and quest 99108 is not completed and quest 99108 is not active
  label: forever99108accept
  goto "Mulgore" 48.4 63.7 radius=20 optional
  accept 99108
  note: Fight Novice Warriors in the arena if offered; no player duels required.

step "Defeat three Novice Warriors in the arena" when game is forever and quest 99108 is active and quest 99108 is not complete
  label: forever99108complete
  goto "Mulgore" 48.4 63.7 radius=20 optional
  complete 99108

step "TURN IN [Sparring Match] to Krang Stonehoof" when game is forever and quest 99108 is active and quest 99108 is complete
  label: forever99108turn
  goto "Mulgore" 48.4 63.7 radius=20 optional
  turnin 99108

step "ACCEPT [Dwarven Digging] from Baine Bloodhoof" when level >= 6 and quest 746 is not completed and quest 746 is not active
  label: tauren047
  goto "Mulgore" 46.7 63.4 radius=20 optional
  accept 746
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "ACCEPT [Kyle's Gone Missing!] from Ahab Wheathoof" when game is forever and quest 99411 is not completed and quest 99411 is not active
  label: forever99411accept
  goto "Mulgore" 47.3 57.7 radius=20 optional
  accept 99411
  note: Look for Tender Strider Meat while hunting striders.

step "ACCEPT [Chakuyak] from Yaw Sharpmane" when game is forever and quest 96130 is not completed and quest 96130 is not active
  label: forever96130accept
  goto "Mulgore" 47.0 59.6 radius=20 optional
  accept 96130
  note: A dangerous roaming wolf. Only attempt if comfortable or with help.

step "Collect Ambercorn" when (quest 771 is active and quest 771 is not complete)
  label: grouped_tauren066
  goto "Mulgore" 47.3 61.3 radius=45 optional when quest 771 is active and quest 771 is not complete
  complete 771 objective=2 when quest 771 is active
  > Collect 2 Ambercorn

step "Western plains wildlife" when (quest 748 is active and quest 748 is not complete) or (quest 766 is active and quest 766 is not complete) or (quest 761 is active and quest 761 is not complete)
  label: grouped_tauren051
  goto "Mulgore" 40.0 68.2 radius=45 optional when quest 748 is active and quest 748 is not complete
  complete 748 objective=1 when quest 748 is active
  > Collect 6 Prairie Wolf Paws
  goto "Mulgore" 40.0 68.2 radius=45 optional when quest 766 is active and quest 766 is not complete
  complete 766 objective=1 when quest 766 is active
  > Collect a Prairie Wolf Heart
  goto "Mulgore" 40.0 68.5 radius=45 optional when quest 761 is active and quest 761 is not complete
  complete 761 when quest 761 is active
  > Collect 8 Trophy Swoop Quills
  goto "Mulgore" 40.0 68.5 radius=45 optional when quest 766 is active and quest 766 is not complete
  complete 766 objective=4 when quest 766 is active
  > Collect a Swoop Gizzard
  note: Hunt wolves and swoops together; keep all Mazzranache parts.

step "Find Chakuyak west of Stonebull Lake" when game is forever and quest 96130 is active and quest 96130 is not complete
  label: forever96130complete
  goto "Mulgore" 39.6 65.8 radius=20 optional
  complete 96130
  note: Roams between trees. Do not force an unsafe fight.

step "Palemane gnoll camp" when (quest 745 is active and quest 745 is not complete)
  label: grouped_tauren048
  goto "Mulgore" 36.8 66.1 radius=45 optional when quest 745 is active and quest 745 is not complete
  complete 745 objective=1 when quest 745 is active
  > Kill 10 Palemane Tanners
  goto "Mulgore" 36.3 66.1 radius=45 optional when quest 745 is active and quest 745 is not complete
  complete 745 objective=2 when quest 745 is active
  > Kill 8 Palemane Skinners
  goto "Mulgore" 33.0 64.8 radius=45 optional when quest 745 is active and quest 745 is not complete
  complete 745 objective=3 when quest 745 is active
  > Kill 5 Palemane Poachers
  note: Work through the camp and take isolated pulls.
  note: Forever: SKIP [The Longwalkers] (escort) at Palemane Rock; use the optional recovery only if you choose to accept it.

step "ESCORT Perith Stormhoof to safety outside Palemane Rock" when game is forever and quest 98430 is active
  label: forever98430complete
  optional
  goto "Mulgore" 37.2 64.6 radius=20 optional
  complete 98430

step "Plainstriders returning to Bloodhoof" when (quest 748 is active and quest 748 is not complete) or (quest 766 is active and quest 766 is not complete)
  label: grouped_tauren052
  goto "Mulgore" 41.1 61.6 radius=45 optional when quest 748 is active and quest 748 is not complete
  complete 748 objective=2 when quest 748 is active
  > Collect 4 Plainstrider Talons from Adult Plainstriders
  goto "Mulgore" 41.1 61.6 radius=45 optional when quest 766 is active and quest 766 is not complete
  complete 766 objective=3 when quest 766 is active
  > Collect a Plainstrider Scale
  note: Collect both items from the same wildlife.

step "TURN IN [Sharing the Land] to Baine Bloodhoof" when (quest 745 is active) and quest 745 is complete
  label: tauren057
  goto "Mulgore" 46.7 63.4 radius=20 optional
  turnin 745

step "TURN IN [Poison Water] to Mull Thunderhorn" when (quest 748 is active) and quest 748 is complete
  label: tauren058
  goto "Mulgore" 47.5 63.6 radius=20 optional
  turnin 748

step "ACCEPT [Winterhoof Cleansing] from Mull Thunderhorn" when quest 748 is completed and quest 754 is not completed and quest 754 is not active
  label: tauren059
  goto "Mulgore" 47.5 63.6 radius=20 optional
  accept 754

step "TURN IN [Swoop Hunting] to Harken Windtotem" when (quest 761 is active) and quest 761 is complete
  label: tauren060
  goto "Mulgore" 47.7 62.7 radius=20 optional
  turnin 761

step "Feed Kyle the Frenzied" when game is forever and quest 99411 is active and quest 99411 is not complete
  label: forever99411feed
  goto "Mulgore" 47.3 57.7 radius=20 optional
  use 287505
  complete 99411
  note: Use Tender Strider Meat near Kyle as he runs around the village.

step "TURN IN [Kyle's Gone Missing!] to Ahab Wheathoof" when game is forever and quest 99411 is active and quest 99411 is complete
  label: forever99411turn
  goto "Mulgore" 47.3 57.7 radius=20 optional
  turnin 99411

step "TURN IN [Chakuyak] to Yaw Sharpmane" when game is forever and quest 96130 is active and quest 96130 is complete
  label: forever96130turn
  goto "Mulgore" 47.0 59.6 radius=20 optional
  turnin 96130

step "LEVEL CHECK: reach level 6 for Dwarven Digging only if still short after the western quest rewards." when level < 6
  label: tauren046
  goto "Mulgore" 46.7 63.4 radius=20 optional
  grind 6

step "ACCEPT [Dwarven Digging] from Baine Bloodhoof" when quest 746 is not completed and quest 746 is not active
  label: cp45_digging_recovery
  goto "Mulgore" 46.7 63.4 radius=20 optional
  accept 746
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "ACCEPT [The Ravaged Caravan] from Morin Cloudstalker" when quest 749 is not completed and quest 749 is not active
  label: tauren044
  goto "Mulgore" 50.3 62.9 radius=20 optional
  accept 749

step "USE Winterhoof Cleansing Totem at the well; clear any summoned enemies safely for [Winterhoof Cleansing]" when quest 754 is active
  label: tauren061
  goto "Mulgore" 51.9 68.5 radius=20 optional
  use 5411
  complete 754

step "KILL Windfury Harpies and Wind Witches for 8 Windfury Talons for [Dangers of the Windfury]" when quest 743 is active
  label: tauren062
  goto "Mulgore" 59.5 71.1 radius=20 optional
  complete 743

step "TURN IN [Longwalker Malah] to Malah Longwind." when game is forever and quest 99079 is active
  label: forever99079turnin
  goto "Mulgore" 57.6 63.2 radius=20 optional
  turnin 99079

step "ACCEPT [Grim Tidings] from Malah's body" when game is forever and quest 99079 is completed and quest 99081 is not completed and quest 99081 is not active
  label: forever99081accept
  goto "Mulgore" 57.6 63.2 radius=20 optional
  accept 99081

step "TURN IN [Dangers of the Windfury] to Ruul Eagletalon" when (quest 743 is active) and quest 743 is complete
  label: tauren063
  goto "Mulgore" 46.5 64.9 radius=20 optional
  turnin 743

step "TURN IN [Winterhoof Cleansing] to Mull Thunderhorn" when quest 754 is active
  label: tauren064
  goto "Mulgore" 47.5 63.6 radius=20 optional
  turnin 754

step "ACCEPT [Thunderhorn Totem] from Mull Thunderhorn" when quest 754 is completed and quest 756 is not completed and quest 756 is not active
  label: tauren065
  goto "Mulgore" 47.5 63.6 radius=20 optional
  accept 756

step "TURN IN [Grim Tidings] to Brave Wildrunner" when game is forever and quest 99081 is active
  label: forever99081turnin
  goto "Mulgore" 46.7 63.8 radius=20 optional
  turnin 99081

step "ACCEPT [Our Ancient Enemy] from Brave Wildrunner" when game is forever and quest 99081 is completed and quest 99101 is not completed and quest 99101 is not active
  label: forever99101accept
  goto "Mulgore" 46.7 63.8 radius=20 optional
  accept 99101

step "TURN IN [Our Ancient Enemy] to Baine Bloodhoof" when game is forever and quest 99101 is active
  label: forever99101turnin
  goto "Mulgore" 46.7 63.4 radius=20 optional
  turnin 99101

step "ACCEPT [Drive Them Out] from Baine Bloodhoof" when game is forever and quest 99101 is completed and quest 99080 is not completed and quest 99080 is not active
  label: forever99080accept
  goto "Mulgore" 46.7 63.4 radius=20 optional
  accept 99080

step "Central plains and Thunderhorn Well" when (quest 771 is active and quest 771 is not complete) or (quest 756 is active and quest 756 is not complete) or (quest 766 is active and quest 766 is not complete)
  label: grouped_tauren067
  goto "Mulgore" 44.4 51.2 radius=45 optional when quest 771 is active and quest 771 is not complete
  complete 771 objective=1 when quest 771 is active
  > Collect 2 Well Stones
  goto "Mulgore" 48.3 50.8 radius=45 optional when quest 756 is active and quest 756 is not complete
  complete 756 objective=1 when quest 756 is active
  > Collect 6 Stalker Claws from Prairie Stalkers
  goto "Mulgore" 48.8 47.5 radius=45 optional when quest 756 is active and quest 756 is not complete
  complete 756 objective=2 when quest 756 is active
  > Collect 6 Cougar Claws from Flatland Cougars
  goto "Mulgore" 48.8 47.5 radius=45 optional when quest 766 is active and quest 766 is not complete
  complete 766 objective=2 when quest 766 is active
  > Collect a Flatland Cougar Femur
  note: Collect stones at the well and hunt stalkers and cougars as you travel north.

step "TURN IN [The Ravaged Caravan] to Sealed Supply Crate" when quest 749 is active
  label: tauren071
  goto "Mulgore" 51.9 53.4 radius=20 optional
  turnin 749

step "ACCEPT [The Ravaged Caravan] from Sealed Supply Crate" when quest 749 is completed and quest 751 is not completed and quest 751 is not active
  label: tauren072
  goto "Mulgore" 51.9 53.4 radius=20 optional
  accept 751

step "TURN IN [The Ravaged Caravan] to Morin Cloudstalker" when quest 751 is active
  label: tauren075
  goto "Mulgore" 50.3 62.9 radius=20 optional
  turnin 751

step "ACCEPT [The Venture Co.] from Morin Cloudstalker" when quest 751 is completed and quest 764 is not completed and quest 764 is not active
  label: tauren076
  goto "Mulgore" 50.3 62.9 radius=20 optional
  accept 764

step "ACCEPT [Supervisor Fizsprocket] from Morin Cloudstalker" when quest 751 is completed and quest 765 is not completed and quest 765 is not active
  label: tauren077
  goto "Mulgore" 50.3 62.9 radius=20 optional
  accept 765

step "TURN IN [Mazzranache] to Maur Raincaller" when (quest 766 is active) and quest 766 is complete
  label: tauren079
  goto "Mulgore" 46.2 60.8 radius=20 optional
  turnin 766

step "TURN IN [Thunderhorn Totem] to Mull Thunderhorn" when (quest 756 is active) and quest 756 is complete
  label: tauren080
  goto "Mulgore" 47.5 63.6 radius=20 optional
  turnin 756

step "ACCEPT [Thunderhorn Cleansing] from Mull Thunderhorn" when quest 756 is completed and quest 758 is not completed and quest 758 is not active
  label: tauren081
  goto "Mulgore" 47.5 63.6 radius=20 optional
  accept 758

step "TURN IN [Rite of Vision] to Zarlman Two-Moons" when (quest 771 is active) and quest 771 is complete
  label: tauren082
  goto "Mulgore" 46.9 61.2 radius=20 optional
  turnin 771

step "ACCEPT [Rite of Vision] from Zarlman Two-Moons" when quest 771 is completed and quest 772 is not completed and quest 772 is not active
  label: tauren083
  goto "Mulgore" 46.9 61.2 radius=20 optional
  accept 772
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "USE Water of the Seers at the village tribal fire and follow the vision to the cave; do not take a shortcut across cliffs for [Rite of Vision]" when quest 772 is active
  label: tauren085
  goto "Mulgore" 46.9 61.2 radius=20 optional

step "TURN IN [Rite of Vision] to Seer Wiserunner" when quest 772 is active
  label: tauren086
  goto "Mulgore" 34.3 43.3 radius=20 optional
  turnin 772

step "ACCEPT [Rite of Wisdom] from Seer Wiserunner" when quest 772 is completed and quest 773 is not completed and quest 773 is not active
  label: tauren087
  goto "Mulgore" 34.3 43.3 radius=20 optional
  accept 773

step "Collect Prospector's Picks and break them at the Bael'dun forge for [Dwarven Digging]." when quest 746 is active and quest 746 is not complete
  label: tauren073
  goto "Mulgore" 33.1 54.75 radius=20 optional
  use 4702
  complete 746
  > Kill Bael'dun Diggers and Appraisers around 33.6, 54.0 for Prospector's Picks. Right-click each pick at the nearby forge until you have 5 Broken Tools.
  note: Count existing Broken Tools toward the total; you do not need 5 additional picks if you have already made some.

step "USE Thunderhorn Cleansing Totem at Thunderhorn Water Well for [Thunderhorn Cleansing]" when quest 758 is active
  label: tauren088
  goto "Mulgore" 44.4 51.2 radius=20 optional
  use 5415
  complete 758

step "TURN IN [Thunderhorn Cleansing] to Mull Thunderhorn" when quest 758 is active
  label: tauren089
  goto "Mulgore" 47.5 63.6 radius=20 optional
  turnin 758

step "ACCEPT [Wildmane Totem] from Mull Thunderhorn" when quest 758 is completed and quest 759 is not completed and quest 759 is not active
  label: tauren090
  goto "Mulgore" 47.5 63.6 radius=20 optional
  accept 759

step "TURN IN [Dwarven Digging] to Baine Bloodhoof" when (quest 746 is active) and quest 746 is complete
  label: tauren078
  goto "Mulgore" 46.7 63.4 radius=20 optional
  turnin 746

step "Venture Co. mine" when (quest 764 is active and quest 764 is not complete) or (quest 765 is active and quest 765 is not complete)
  label: grouped_tauren091
  goto "Mulgore" 59.2 47.3 radius=45 optional when quest 764 is active and quest 764 is not complete
  complete 764 objective=1 when quest 764 is active
  > Kill 14 Venture Co. Workers
  goto "Mulgore" 58.4 46.2 radius=45 optional when quest 764 is active and quest 764 is not complete
  complete 764 objective=2 when quest 764 is active
  > Kill 6 Venture Co. Supervisors
  goto "Mulgore" 61.2 49.3 radius=45 optional when quest 765 is active and quest 765 is not complete
  complete 765 when quest 765 is active
  > Kill Supervisor Fizsprocket and loot 1 Fizsprocket's Clipboard
  note: Clear workers and supervisors on the approach; loot the expansion plans if they drop from Fizsprocket.

step "Kill Supervisor Fizsprocket for the Mulgore Expansion Plans." when game is forever and quest 98424 is not active and quest 98424 is not completed and item 281031 < 1
  label: hunt98424
  goto "Mulgore" 60.7 49.9 radius=20 optional
  collect 281031 count=1
  note: Loot the plans before gathering the papers.

step "Use the item to ACCEPT [Fizsprocket's Notes]." when game is forever and quest 98424 is not active and quest 98424 is not completed and item 281031 >= 1
  label: forever98424accept
  use 281031
  accept 98424

step "Fizsprocket papers inside the mine" when (game is forever and quest 98424 is active and quest 98424 is not complete)
  label: grouped_forever98424note1
  goto "Mulgore" 61.7 47.3 radius=45 optional when game is forever and quest 98424 is active and quest 98424 is not complete
  complete 98424 objective=1 when game is forever and quest 98424 is active
  > Loot Barrens Operations Best Practices
  goto "Mulgore" 59.0 46.4 radius=45 optional when game is forever and quest 98424 is active and quest 98424 is not complete
  complete 98424 objective=2 when game is forever and quest 98424 is active
  > Loot One Gerenzo, of Stonetalon
  goto "Mulgore" 58.6 47.3 radius=45 optional when game is forever and quest 98424 is active and quest 98424 is not complete
  complete 98424 objective=3 when game is forever and quest 98424 is active
  > Loot Shredder Operation Instructions
  note: Only continue into the mine if you can clear the pulls safely.

step "LEVEL CHECK: reach level 7 before Red Rocks if still below eligibility." when level < 7
  label: tauren094
  goto "Mulgore" 48.8 47.5 radius=20 optional
  grind 7

step "KILL Prairie Wolf Alphas for 8 Prairie Alpha Teeth for [Wildmane Totem]" when quest 759 is active
  label: tauren095
  goto "Mulgore" 52.6 37.1 radius=20 optional
  complete 759

step "ACCEPT [A Sacred Burial] from Lorekeeper Raintotem" when quest 833 is not completed and quest 833 is not active
  label: tauren096
  goto "Mulgore" 57.0 34.5 radius=20 optional when game is forever
  goto "Mulgore" 59.9 25.6 radius=20 optional when game is classic
  accept 833

step "KILL 8 Bristleback Interlopers at Red Rocks for [A Sacred Burial]" when quest 833 is active
  label: tauren097
  goto "Mulgore" 57.4 31.5 radius=35 optional when game is forever
  goto "Mulgore" 61.6 22.6 radius=35 optional when game is classic
  complete 833

step "TURN IN [Rite of Wisdom] to Ancestral Spirit" when quest 773 is active
  label: tauren098
  goto "Mulgore" 58.3 30.7 radius=20 optional
  turnin 773

step "ACCEPT [Journey into Thunder Bluff] from Ancestral Spirit" when quest 773 is completed and quest 775 is not completed and quest 775 is not active
  label: tauren099
  goto "Mulgore" 58.3 30.7 radius=20 optional
  accept 775

step "TURN IN [A Sacred Burial] to Lorekeeper Raintotem" when (quest 833 is active) and quest 833 is complete
  label: tauren100
  goto "Mulgore" 57.0 34.5 radius=20 optional when game is forever
  goto "Mulgore" 59.9 25.6 radius=20 optional when game is classic
  turnin 833

step "HEARTH back to Bloodhoof if available; otherwise return by road."
  label: tauren101
  goto "Mulgore" 45.9 64.2 radius=20

step "TURN IN [The Venture Co.] to Morin Cloudstalker" when (quest 764 is active) and quest 764 is complete
  label: tauren102
  goto "Mulgore" 50.3 62.9 radius=20 optional
  turnin 764

step "TURN IN [Supervisor Fizsprocket] to Morin Cloudstalker" when (quest 765 is active) and quest 765 is complete
  label: tauren103
  goto "Mulgore" 50.3 62.9 radius=20 optional
  turnin 765

step "TURN IN [Fizsprocket's Notes] to Morin Cloudstalker; the follow-up Ceasing Operations is elite, outside this solo route" when game is forever and quest 98424 is active and quest 98424 is complete
  label: forever98424turnin
  goto "Mulgore" 50.3 62.9 radius=20 optional
  turnin 98424
  note: SKIP [Ceasing Operations]. Elite shredder.

step "TURN IN [Wildmane Totem] to Mull Thunderhorn" when (quest 759 is active) and quest 759 is complete
  label: tauren104
  goto "Mulgore" 47.5 63.6 radius=20 optional
  turnin 759

step "ACCEPT [Wildmane Cleansing] from Mull Thunderhorn" when quest 759 is completed and quest 760 is not completed and quest 760 is not active
  label: tauren105
  goto "Mulgore" 47.5 63.6 radius=20 optional
  accept 760

step "Galak eastern camp" when (game is forever and quest 99080 is active and quest 99080 is not complete)
  label: grouped_forever99080kill1
  goto "Mulgore" 60.1 61.2 radius=45 optional when game is forever and quest 99080 is active and quest 99080 is not complete
  complete 99080 objective=1 when game is forever and quest 99080 is active
  > Kill 6 Galak Centaurs
  complete 99080 objective=2 when game is forever and quest 99080 is active
  > Kill 4 Galak Outrunners
  goto "Mulgore" 60.6 59.4 radius=45 optional when game is forever and quest 99080 is active and quest 99080 is not complete
  complete 99080 objective=3 when game is forever and quest 99080 is active
  > Loot Herak's Head
  note: Pull Herak separately. Skip if the camp is unsafe.

step "TURN IN [Drive Them Out] to Baine Bloodhoof" when game is forever and quest 99080 is active and quest 99080 is complete
  label: forever99080turnin
  goto "Mulgore" 46.7 63.4 radius=20 optional
  turnin 99080

step "ACCEPT [The High Chieftain] from Baine Bloodhoof" when game is forever and quest 99080 is completed and quest 99082 is not completed and quest 99082 is not active
  label: forever99082accept
  goto "Mulgore" 46.7 63.4 radius=20 optional
  accept 99082

step "ACCEPT [The Hunter's Way] from Skorn Whitecloud" when level >= 10 and quest 861 is not completed and quest 861 is not active
  label: tauren107
  goto "Mulgore" 46.0 63.4 radius=20 optional
  accept 861

step "TALK to Skorn Whitecloud and ask him to tell the story of Ghost Howl before searching for the rare wolf" when quest 770 is not completed
  label: tauren107a
  optional
  goto "Mulgore" 46.0 63.4 radius=20 optional
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "TRAVEL north to Thunder Bluff and take the lift to the city; do not jump off the bluff."
  label: tauren109
  goto "Mulgore" 40.8 43.4 radius=20

step "LEARN the Thunder Bluff flight path from Tal."
  label: tauren110
  goto "Thunder Bluff" 47.0 49.8 radius=20 optional
  taxi "Thunder Bluff"

step "TURN IN [Journey into Thunder Bluff] to Cairne Bloodhoof" when quest 775 is active
  label: tauren111
  goto "Thunder Bluff" 60.3 51.7 radius=20 optional
  turnin 775

step "TURN IN [The Longwalkers] to Cairne Bloodhoof" when (game is forever and quest 98430 is active and quest 98430 is complete) and quest 98430 is complete
  label: forever98430turnin
  optional
  goto "Thunder Bluff" 60.3 51.7 radius=20 optional
  turnin 98430

step "ACCEPT [Rites of the Earthmother] from Cairne Bloodhoof" when quest 775 is completed and quest 776 is not completed and quest 776 is not active
  label: tauren112
  goto "Thunder Bluff" 60.3 51.7 radius=20 optional
  accept 776

step "TURN IN [The High Chieftain] to Cairne Bloodhoof" when game is forever and quest 99082 is active
  label: forever99082turnin
  goto "Thunder Bluff" 60.3 51.7 radius=20 optional
  turnin 99082

step "ACCEPT [Preparation for Ceremony] from Eyahn Eagletalon" when (game is not forever or level >= 7) and quest 744 is not completed and quest 744 is not active
  label: tauren113
  goto "Thunder Bluff" 37.7 59.6 radius=20 optional
  accept 744

step "ACCEPT [Traditions of the Bluff] from Eylah Sunhorn near the lift landing." when game is forever and quest 97485 is not completed and quest 97485 is not active
  label: spf97485_accept
  goto "Thunder Bluff" 38.06 55.97 radius=20 optional
  accept 97485

step "BUY Sinew Thread from Mahu inside the building." when game is forever and quest 97485 is active and quest 97485 is not complete and item 278081 < 1
  label: spf97485_buy1
  goto "Thunder Bluff" 43.81 45.09 radius=20 optional
  collect 278081

step "BUY a Bundle of Dried Cedar Twigs from Nata Dawnstrider." when game is forever and quest 97485 is active and quest 97485 is not complete and item 278080 < 1
  label: spf97485_buy2
  goto "Thunder Bluff" 45.01 38.78 radius=20 optional
  collect 278080

step "BUY a Bundle of Herbs from Nida Winterhoof." when game is forever and quest 97485 is active and quest 97485 is not complete and item 278079 < 1
  label: spf97485_buy3
  goto "Thunder Bluff" 49.55 39.57 radius=20 optional
  collect 278079

step "BUY Ceremonial Flint and Tinder from Naal Mistrunner." when game is forever and quest 97485 is active and quest 97485 is not complete and item 278083 < 1 and item 278078 < 1
  label: spf97485_buy4
  goto "Thunder Bluff" 51.01 52.43 radius=20 optional
  collect 278083

step "USE Ceremonial Flint and Tinder to create the incense for [Traditions of the Bluff]." when game is forever and quest 97485 is active and item 278078 < 1
  label: spf97485_create
  use 278083
  complete 97485 objective=1
  > Click the Quest Item Button once you have all three supplies

step "USE the Prepared Incense on Hunter Rise for [Traditions of the Bluff]." when game is forever and quest 97485 is active and quest 97485 is not complete
  label: spf97485_spread
  goto "Thunder Bluff" 53.14 87.88 radius=20 optional
  use 278078
  complete 97485 objective=2
  > Cross the rope bridge to Hunter Rise, stand at the waypoint and click the Quest Item Button

step "TURN IN [Traditions of the Bluff] to Eylah Sunhorn." when game is forever and quest 97485 is active and quest 97485 is complete
  label: spf97485_turnin
  goto "Thunder Bluff" 38.06 55.97 radius=20 optional
  turnin 97485

step "LEAVE Thunder Bluff using the lift; follow the northern road."
  label: tauren114
  note: 07 | Northern Mulgore: Wildmane and Arra'chea
  goto "Mulgore" 40.8 43.4 radius=20

step "USE Wildmane Cleansing Totem at Wildmane Water Well for [Wildmane Cleansing]" when quest 760 is active
  label: tauren115
  goto "Mulgore" 42.7 24.9 radius=20 optional
  use 5416
  complete 760

step "Northern Windfury harpies" when (quest 744 is active and quest 744 is not complete)
  label: grouped_tauren116
  goto "Mulgore" 36.9 26.6 radius=45 optional when quest 744 is active and quest 744 is not complete
  complete 744 objective=1 when quest 744 is active
  > Collect 6 Azure Feathers from Windfury Sorceresses
  goto "Mulgore" 36.4 26.5 radius=45 optional when quest 744 is active and quest 744 is not complete
  complete 744 objective=2 when quest 744 is active
  > Collect 6 Bronze Feathers from Windfury Matriarchs
  note: Pull one harpy at a time, particularly at level 9. Hunt both types in the same circuit.

step "KILL Flatland Prowlers for 4 Flatland Prowler Claws for [The Hunter's Way]" when quest 861 is active
  label: tauren118
  goto "Mulgore" 48.8 28.7 radius=20 optional
  complete 861

step "KILL Arra'chea and loot the horn; patrol the northern plains if not at the waypoint for [Rites of the Earthmother]" when quest 776 is active
  label: tauren119
  goto "Mulgore" 51.2 24.8 radius=20 optional
  complete 776
  > Loot 1 Horn of Arra'chea. Pull the level 11 kodo alone.

step "Hunt Ghost Howl for the Demon Scarred Cloak." when quest 770 is not active and quest 770 is not completed and item 4854 < 1
  label: hunt770
  optional
  goto "Mulgore" 38.1 25 radius=20 optional
  collect 4854 count=1
  note: Check the patrol later if the rare wolf is absent.

step "Use the item to ACCEPT [The Demon Scarred Cloak]." when quest 770 is not active and quest 770 is not completed and item 4854 >= 1
  label: tauren120
  use 4854
  accept 770

step "RETURN to Thunder Bluff by lift."
  label: tauren121
  goto "Mulgore" 40.8 43.4 radius=20

step "TURN IN [Rites of the Earthmother] to Cairne Bloodhoof" when (quest 776 is active) and quest 776 is complete
  label: tauren122
  goto "Thunder Bluff" 60.3 51.7 radius=20 optional
  turnin 776

step "TURN IN [Preparation for Ceremony] to Eyahn Eagletalon" when (quest 744 is active) and quest 744 is complete
  label: tauren123
  goto "Thunder Bluff" 37.7 59.6 radius=20 optional
  turnin 744

step "TURN IN [The Hunter's Way] to Melor Stonehoof" when (quest 861 is active) and quest 861 is complete
  label: tauren124
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  turnin 861

step "ACCEPT [Sergra Darkthorn] from Melor Stonehoof" when quest 861 is completed and quest 860 is not completed and quest 860 is not active and quest 844 is not active and quest 844 is not completed
  label: tauren860accept
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  accept 860

step "ACCEPT [The Barrens Oases] from Hamuul Runetotem" when level >= 10 and quest 886 is not completed and quest 886 is not active
  label: tauren886accept
  goto "Thunder Bluff" 78.6 28.5 radius=20 optional
  accept 886
  note: If offered on Elder Rise, carry to the Crossroads.
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "HEARTH or travel by road to Bloodhoof Village."
  label: tauren126
  goto "Mulgore" 45.9 64.2 radius=20

step "TURN IN [Wildmane Cleansing] to Mull Thunderhorn" when quest 760 is active
  label: tauren127
  goto "Mulgore" 47.5 63.6 radius=20 optional
  turnin 760

step "ACCEPT [Thunderhorn's Report] from Mull Thunderhorn." when game is forever and quest 760 is completed and quest 98435 is not completed and quest 98435 is not active
  label: spf98435_accept
  goto "Mulgore" 47.5 63.6 radius=20 optional
  accept 98435
  > Deliver this to Arch Druid Hamuul Runetotem on Elder Rise in Thunder Bluff (78.3, 28.6). Pathfinder carries it to the Chapter 04 Thunder Bluff visit.

step "TURN IN [The Demon Scarred Cloak] to Skorn Whitecloud" when quest 770 is active
  label: tauren128
  optional
  goto "Mulgore" 46.0 63.4 radius=20 optional
  turnin 770
  note: Train available combat abilities when convenient; class quests are in the separate class guide.

step "LEVEL CHECK: finish the remaining Mulgore quests before The Hunter's Way; only top up to level 10 if still short." when level < 10
  label: cp58_tauren10
  goto "Mulgore" 52.6 58.0 radius=20 optional
  grind 10

step "ACCEPT [The Hunter's Way] from Skorn Whitecloud if it was not available earlier." when level >= 10 and quest 861 is not completed and quest 861 is not active
  label: cp58_hunter_accept
  goto "Mulgore" 46.0 63.4 radius=20 optional
  accept 861

step "Follow the north road past Thunder Bluff to the Flatland Prowler hunting grounds." when quest 861 is active and quest 861 is not complete
  label: cp58_hunter_road
  goto "Mulgore" 40.8 43.4 radius=20
  goto "Mulgore" 48.8 28.7 radius=20

step "KILL Flatland Prowlers for 4 Flatland Prowler Claws for [The Hunter's Way]." when quest 861 is active and quest 861 is not complete
  label: cp58_hunter_complete
  goto "Mulgore" 48.8 28.7 radius=20 optional
  complete 861

step "Return to Thunder Bluff by the lift to deliver the claws." when quest 861 is active and quest 861 is complete
  label: cp58_hunter_lift
  goto "Mulgore" 40.8 43.4 radius=20

step "TURN IN [The Hunter's Way] to Melor Stonehoof." when quest 861 is active and quest 861 is complete
  label: cp58_hunter_turnin
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  turnin 861

step "ACCEPT [Sergra Darkthorn] from Melor Stonehoof if not already collected." when quest 861 is completed and quest 860 is not completed and quest 860 is not active and quest 844 is not active and quest 844 is not completed
  label: cp58_sergra_accept
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  accept 860

step "ACCEPT [The Barrens Oases] from Hamuul Runetotem if not picked up earlier." when level >= 10 and quest 886 is not completed and quest 886 is not active
  label: cp58_oases_accept
  goto "Thunder Bluff" 78.6 28.5 radius=20 optional
  accept 886
  note: Leave via the lift and follow the road through Bloodhoof, never jump off the bluff.

step "FOLLOW the east road from Bloodhoof through the mountain pass into the Barrens."
  label: tauren131
  note: 08 | Camp Taurajo and Crossroads handoff
  note: If returning from Thunder Bluff, use the lift and follow the road back to Bloodhoof first.
  goto "Mulgore" 45.9 64.2 radius=20
  goto "Mulgore" 71.6 63.7 radius=20
  goto "The Barrens" 41.9 58.6 radius=20

step "ACCEPT [Journey to the Crossroads] from Kirge Sternhorn" when quest 854 is not completed and quest 854 is not active
  label: tauren132
  goto "The Barrens" 44.9 58.6 radius=20 optional
  accept 854

step "LEARN the Camp Taurajo flight path from Omusa Thunderhorn."
  label: tauren133
  goto "The Barrens" 44.5 59.1 radius=20 optional
  taxi "Camp Taurajo"

step "FOLLOW the Gold Road north to Crossroads; avoid off-road high-level mobs."
  label: tauren134
  goto "The Barrens" 52.0 30.0 radius=20

step "TURN IN [Journey to the Crossroads] to Thork" when quest 854 is active
  label: tauren135
  goto "The Barrens" 51.5 30.9 radius=20 optional
  turnin 854

step "LEARN Crossroads flight path from Devrak."
  label: tauren136
  goto "The Barrens" 51.5 30.3 radius=20 optional
  taxi "Crossroads"

step "SET HEARTH at the Crossroads inn."
  label: tauren137
  goto "The Barrens" 52.0 29.9 radius=20 optional
  hearth set="Crossroads"

step "TURN IN [Sergra Darkthorn] to Sergra Darkthorn" when quest 860 is active
  label: tauren860turn
  goto "The Barrens" 52.2 31 radius=20 optional
  turnin 860

step "TURN IN [The Barrens Oases] to Tonga Runetotem" when quest 886 is active
  label: tauren886turn
  goto "The Barrens" 52.3 31.9 radius=20 optional
  turnin 886

step "HANDOFF: Chapter 03 Northern Barrens; begin with the local Crossroads pickups, not the Durotar deliveries."
  label: tauren138
  goto "The Barrens" 52.2 31.0 radius=20
  note: Begin with local quests available at level 10. Pull isolated targets; Harpy Raiders is picked up only at level 12, before its later hunting circuit.
]])
