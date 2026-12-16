ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 860 "Sergra Darkthorn"
  quest 1489 "Hamuul Runetotem"
  zone 1413 "The Barrens"
  quest 819 "Chen's Empty Keg"
  quest 821 "Chen's Empty Keg"
  quest 822 "Chen's Empty Keg"
  quest 850 "Kolkar Leaders"
  quest 851 "Verog the Dervish"
  quest 852 "Hezrul Bloodmark"
  quest 855 "Centaur Bracers"
  quest 858 "Ignition"
  quest 863 "The Escape"
  quest 865 "Raptor Horns"
  quest 867 "Harpy Raiders"
  quest 875 "Harpy Lieutenants"
  quest 876 "Serena Bloodfeather"
  quest 877 "The Stagnant Oasis"
  quest 880 "Altered Beings"
  quest 881 "Echeyakee"
  quest 3301 "Mura Runetotem"
  quest 887 "Southsea Freebooters"
  quest 888 "Stolen Booty"
  quest 890 "The Missing Shipment"
  quest 892 "The Missing Shipment"
  quest 894 "Samophlange"
  quest 895 "WANTED: Baron Longshore"
  quest 896 "Miner's Fortune"
  quest 900 "Samophlange"
  quest 901 "Samophlange"
  quest 902 "Samophlange"
  quest 903 "Prowlers of the Barrens"
  quest 905 "The Angry Scytheclaws"
  quest 1069 "Deepmoss Spider Eggs"
  quest 1492 "Wharfmaster Dizzywig"
  quest 3281 "Stolen Silver"
  quest 3921 "Wenikee Boltbucket"
  quest 3922 "Nugget Slugs"
  quest 3923 "Rilli Greasygob"
  quest 95494 "Bruised Pride and Lion Hides"
  quest 95495 "The Hermit Tanner"
  quest 95507 "Vrang's Game"
  quest 95508 "Unwelcome Guests"
  quest 95621 "Trouble in the Valley"
  quest 97253 "Parts and Pieces"
  item 4926 "Chen's Empty Keg"

guide h-05-barrens
title: Chapter 05: The Barrens, Central & Ratchet (14-19)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 14-19
version: 12
next: h-06-silverpine

step "TURN IN [Sergra Darkthorn] to Sergra Darkthorn" when quest 860 is active
  label: cp25_sergra_turn
  goto "The Barrens" 52.2 31 radius=20 optional
  turnin 860

step "ACCEPT [Harpy Raiders] from Darsok Swiftdagger" when level >= 12 and quest 867 is not completed and quest 867 is not active
  label: harpy_raiders_catchup
  goto "The Barrens" 51.6 30.9 radius=20 optional
  accept 867
  note: If already carrying this quest from Guide 03, continue.
  note: SKIP [Chol'aruk the Ravener] if offered. Elite target.

step "Pick up Chen's Empty Keg if missed on the first circuit." when quest 819 is not active and quest 819 is not completed and item 4926 < 1
  label: checkKeg05
  goto "The Barrens" 55.7 27.3 radius=20 optional
  collect 4926 count=1
  note: Check the other spawn at 54.71, 37.21 if needed.

step "Use Chen's Empty Keg to start the quest." when level >= 11 and quest 819 is not active and quest 819 is not completed and item 4926 >= 1
  label: book0009
  use 4926
  accept 819

step "GO TO East along the road to Ratchet (62.5, 37.5)."
  label: book0003
  goto "The Barrens" 62.5 37.5 radius=20

step "TAKE FP Bragok, Ratchet (63.1, 37.2)."
  label: book0004
  goto "The Barrens" 63.1 37.2 radius=20 optional
  taxi "Ratchet"

step "TURN IN [Wharfmaster Dizzywig] to Wharfmaster Dizzywig" when quest 1492 is active
  label: wharfturn
  goto "The Barrens" 63.4 38.5 radius=20 optional
  turnin 1492

step "ACCEPT [Miner's Fortune] from Wharfmaster Dizzywig." when level >= 13 and quest 896 is not completed and quest 896 is not active
  label: book0010
  goto "The Barrens" 63.4 38.5 radius=20 optional
  accept 896

step "ACCEPT [Parts and Pieces] from Wrenix the Wretched." when game is forever and level >= 9 and quest 97253 is not completed and quest 97253 is not active
  label: forever97253accept
  goto "The Barrens" 63.1 36.3 radius=20 optional
  accept 97253

step "ACCEPT [Southsea Freebooters] from Gazlowe." when quest 887 is not completed and quest 887 is not active
  label: book0005
  goto "The Barrens" 62.7 36.2 radius=20 optional
  accept 887

step "ACCEPT [Samophlange] from Sputtervalve" when quest 894 is not completed and quest 894 is not active
  label: book0006
  goto "The Barrens" 63 37.2 radius=20 optional
  accept 894

step "ACCEPT [Raptor Horns] from Mebok Mizzyrix." when level >= 13 and quest 865 is not completed and quest 865 is not active
  label: book0007
  goto "The Barrens" 62.4 37.6 radius=20 optional
  accept 865

step "ACCEPT [Deepmoss Spider Eggs] from Mebok Mizzyrix" when level >= 15 and quest 1069 is not completed and quest 1069 is not active
  label: book0011
  goto "The Barrens" 62.4 37.6 radius=20 optional
  accept 1069

step "SKIP Deepmoss Spider Eggs until level 15" when level < 15 and quest 1069 is not active and quest 1069 is not completed
  label: cp54_eggs_low
  note: Requires level 15. Recheck Mebok when returning the raptor horns.

step "ACCEPT [WANTED: Baron Longshore] from WANTED." when quest 895 is not completed and quest 895 is not active
  label: book0008
  goto "The Barrens" 62.6 37.5 radius=20 optional
  accept 895
  note: SKIP [WANTED: Bruuz] at this board. Elite target.

step "TURN IN [Chen's Empty Keg] to Brewmaster Drohn" when quest 819 is active
  label: kegturn
  goto "The Barrens" 62.3 38.4 radius=20 optional
  turnin 819

step "ACCEPT [Chen's Empty Keg] from Brewmaster Drohn" when quest 819 is completed and quest 821 is not completed and quest 821 is not active
  label: keg2
  goto "The Barrens" 62.3 38.4 radius=20 optional
  accept 821

step "Southsea Freebooters and nearby quests" when (quest 887 is active) or (game is forever and quest 97253 is active)
  label: grouped_book0012
  goto "The Barrens" 63.8 46.4 radius=20 optional when quest 887 is active
  complete 887 objective=1 when quest 887 is active
  > KILL 12 Southsea Brigands
  complete 887 objective=2 when quest 887 is active
  > KILL 6 Southsea Cannoneers
  goto "The Barrens" 63.6 47.5 radius=20 optional when quest 887 is active
  goto "The Barrens" 62 44 radius=20 optional when game is forever and quest 97253 is active
  complete 97253 when game is forever and quest 97253 is active
  > COLLECT Handfuls of Complicated Parts from the relevant mobs while on the pirate sweep; finish the required quantity

step "TURN IN [Parts and Pieces] to Wrenix the Wretched." when (game is forever and quest 97253 is active) and quest 97253 is complete
  label: forever97253turnin
  goto "The Barrens" 63.1 36.3 radius=20 optional
  turnin 97253

step "TURN IN [Southsea Freebooters] to Gazlowe." when (quest 887 is active) and quest 887 is complete
  label: book0014
  goto "The Barrens" 62.7 36.2 radius=20 optional
  turnin 887

step "ACCEPT [The Missing Shipment] from Gazlowe" when quest 887 is completed and quest 890 is not completed and quest 890 is not active
  label: book0015
  goto "The Barrens" 62.7 36.2 radius=20 optional
  accept 890

step "TURN IN [The Missing Shipment] to Wharfmaster Dizzywig" when quest 890 is active
  label: book0016
  goto "The Barrens" 63.4 38.5 radius=20 optional
  turnin 890

step "ACCEPT [The Missing Shipment] from Wharfmaster Dizzywig" when quest 890 is completed and quest 892 is not completed and quest 892 is not active
  label: book0017
  goto "The Barrens" 63.4 38.5 radius=20 optional
  accept 892

step "TURN IN [The Missing Shipment] to Gazlowe" when quest 892 is active
  label: book0018
  goto "The Barrens" 62.7 36.2 radius=20 optional
  turnin 892

step "ACCEPT [Stolen Booty] from Gazlowe." when quest 892 is completed and quest 888 is not completed and quest 888 is not active
  label: book0019
  goto "The Barrens" 62.7 36.2 radius=20 optional
  accept 888

step "Complete Stolen Booty" when (quest 888 is active)
  label: grouped_book0020
  goto "The Barrens" 62.6 49.6 radius=20 optional when quest 888 is active
  complete 888 objective=1 when quest 888 is active
  complete 888 objective=2 when quest 888 is active
  note: LOOT 1 Shipment of Boots from Drizzlik's Emporium; LOOT 1 Telescopic Lens from Fragile - Do Not Drop.
  goto "The Barrens" 63.6 49.3 radius=20 optional when quest 888 is active

step "KILL Baron Longshore and loot his head during the Stolen Booty visit" when quest 895 is active and quest 895 is not complete
  label: cp28_baron
  goto "The Barrens" 63.5 48.7 radius=20 optional
  complete 895
  > Kill Baron Longshore for 1 Baron's head; loot 1 Baron Longshore's Head.

step "TURN IN [Stolen Booty] to Gazlowe." when (quest 888 is active) and quest 888 is complete
  label: book0023
  goto "The Barrens" 62.7 36.2 radius=20 optional
  turnin 888

step "TURN IN [WANTED: Baron Longshore] to Gazlowe." when (quest 895 is active) and quest 895 is complete
  label: book0024
  goto "The Barrens" 62.7 36.2 radius=20 optional
  turnin 895

step "ACCEPT [Miner's Fortune] if level 13 after the pirate rewards." when level >= 13 and quest 896 is not completed and quest 896 is not active
  label: cp59_miner_after_pirates
  goto "The Barrens" 63.4 38.5 radius=20 optional
  accept 896

step "ACCEPT [Raptor Horns] if level 13 after the pirate rewards." when level >= 13 and quest 865 is not completed and quest 865 is not active
  label: cp59_raptor_after_pirates
  goto "The Barrens" 62.4 37.6 radius=20 optional
  accept 865

step "Raptor Horns and nearby quests" when (quest 865 is active) or (quest 3281 is active)
  label: grouped_book0049
  goto "The Barrens" 54.4 50.4 radius=20 optional when quest 865 is active
  complete 865 when quest 865 is active
  > KILL Sunscale Scytheclaw until you have 5 Intact Raptor Horn
  goto "The Barrens" 58.0 53.9 radius=20 optional when quest 3281 is active
  complete 3281 when quest 3281 is active
  > LOOT Stolen Silver from the crate in the raptor grounds

step "LOOT 5 Plainstrider Kidneys through the Barrens while traveling" when quest 821 is active
  label: kegkidney
  goto "The Barrens" 52 36 radius=20 optional
  collect 4894 count=5 for=821

step "USE Test the Dried Seeds (55.6, 42.7) for [The Stagnant Oasis]." when quest 877 is active
  label: book0048
  goto "The Barrens" 55.6 42.7 radius=20 optional
  use 5068
  complete 877
  > USE Test the Dried Seeds (55.6, 42.7)

step "LOOT 1 Thunder Lizard Horn from ordinary thunder lizards; finish any remaining tusks and kidneys" when quest 821 is active
  label: keghorn
  goto "The Barrens" 47.0 50.0 radius=20 optional
  complete 821 objective=1
  complete 821 objective=2
  complete 821 objective=3

step "KILL Savannah Prowler around (43.1, 33.7) until you have 7 Prowler Claws for [Prowlers of the Barrens]." when quest 903 is active
  label: book0045
  goto "The Barrens" 43.1 33.7 radius=20 optional
  complete 903
  > KILL Savannah Prowler until you have 7 Prowler Claws

step "LOOT 5 Savannah Lion Tusks while killing prowlers and lion hides" when quest 821 is active
  label: kegtusk
  goto "The Barrens" 43.1 33.7 radius=20 optional
  collect 4893 count=5 for=821

step "ACCEPT [Centaur Bracers] from Regthar Deathgate." when quest 855 is not completed and quest 855 is not active
  label: book0001
  goto "The Barrens" 45.3 28.4 radius=20 optional
  accept 855

step "ACCEPT [Kolkar Leaders] from Regthar Deathgate." when quest 850 is not completed and quest 850 is not active
  label: book0002
  goto "The Barrens" 45.3 28.4 radius=20 optional
  accept 850

step "Centaur Bracers and nearby quests" when (quest 855 is active) or (quest 850 is active) or (quest 867 is active and quest 867 is not complete)
  label: grouped_book0046
  goto "The Barrens" 44.8 24 radius=20 optional when quest 855 is active
  complete 855 when quest 855 is active
  > KILL Kolkar Wrangler / Kolkar Stormer / Barak Kodobane until you have 15 Centaur Bracers
  goto "The Barrens" 42.8 23.5 radius=20 optional when quest 850 is active
  complete 850 when quest 850 is active
  > KILL Barak Kodobane until you have 1 Barak's Head
  goto "The Barrens" 40.3 19.6 radius=45 optional when quest 867 is active and quest 867 is not complete
  complete 867 when quest 867 is active and quest 867 is not complete
  > Kill Witchwing Harpy or Witchwing Roguefeather until you have 8 Witchwing Talon.
  note: Approach the harpy grounds from the south. In Forever, avoid the Kul Tiras soldiers and pull harpies one at a time. Patrol locations may vary.

step "TURN IN [Centaur Bracers] to Regthar Deathgate." when (quest 855 is active) and quest 855 is complete
  label: book0057
  goto "The Barrens" 45.3 28.4 radius=20 optional
  turnin 855

step "TURN IN [Kolkar Leaders] to Regthar Deathgate." when (quest 850 is active) and quest 850 is complete
  label: book0058
  goto "The Barrens" 45.3 28.4 radius=20 optional
  turnin 850

step "ACCEPT [Verog the Dervish] from Regthar Deathgate." when quest 851 is not completed and quest 851 is not active and quest 850 is completed
  label: book0059
  goto "The Barrens" 45.3 28.4 radius=20 optional
  accept 851

step "TURN IN [Harpy Raiders] to Darsok Swiftdagger" when quest 867 is active and quest 867 is complete
  label: harpy_raiders_deferred_turn
  goto "The Barrens" 51.6 30.9 radius=20 optional
  turnin 867

step "ACCEPT [Harpy Lieutenants] from Darsok Swiftdagger" when quest 867 is completed and quest 875 is not completed and quest 875 is not active
  label: harpy_lieutenants_catchup
  goto "The Barrens" 51.6 30.9 radius=20 optional
  accept 875

step "TURN IN [Prowlers of the Barrens] to Sergra Darkthorn." when (quest 903 is active) and quest 903 is complete
  label: book0051
  goto "The Barrens" 52.2 31 radius=20 optional
  turnin 903

step "ACCEPT [Echeyakee] from Sergra Darkthorn." when quest 881 is not completed and quest 881 is not active and quest 903 is completed
  label: book0052
  goto "The Barrens" 52.2 31 radius=20 optional
  accept 881

step "TURN IN [The Stagnant Oasis] to Tonga Runetotem." when (quest 877 is active) and quest 877 is complete
  label: book0053
  goto "The Barrens" 52.3 31.9 radius=20 optional
  turnin 877

step "ACCEPT [Altered Beings] from Tonga Runetotem." when quest 880 is not completed and quest 880 is not active and quest 877 is completed
  label: book0054
  goto "The Barrens" 52.3 31.9 radius=20 optional
  accept 880

step "TURN IN [Stolen Silver] to Gazrog" when (quest 3281 is active) and quest 3281 is complete
  label: silverturn
  goto "The Barrens" 51.9 30.3 radius=20 optional
  turnin 3281

step "Altered Beings and nearby quests" when (quest 880 is active) or (quest 851 is active)
  label: grouped_book0066
  goto "The Barrens" 46.8 39.7 radius=20 optional when quest 880 is active
  complete 880 when quest 880 is active
  > KILL Oasis Snapjaw until you have 8 Altered Snapjaw Shell
  goto "The Barrens" 53.1 41.7 radius=20 optional when quest 851 is active
  complete 851 when quest 851 is active
  > Kill Verog the Dervish and loot 1 Verog's Head.
  > KILL Kolkar at the Stagnant Oasis until Verog spawns; defeat him and loot his head

step "TURN IN [Altered Beings] to Tonga Runetotem." when (quest 880 is active) and quest 880 is complete
  label: book0071
  goto "The Barrens" 52.3 31.9 radius=20 optional
  turnin 880

step "ACCEPT [Hamuul Runetotem] from Tonga Runetotem" when level >= 12 and quest 880 is completed and quest 1489 is not completed and quest 1489 is not active
  label: cp25_hamuul_accept
  goto "The Barrens" 52.3 31.9 radius=20 optional
  accept 1489
  note: Carry to Elder Rise on the scheduled Thunder Bluff visit in Chapter 09. No dungeon entry required.

step "ACCEPT [Mura Runetotem] from Tonga Runetotem" when quest 880 is completed and quest 3301 is not completed and quest 3301 is not active
  label: book0072
  goto "The Barrens" 52.3 31.9 radius=20 optional
  accept 3301

step "TURN IN [Verog the Dervish] to Regthar Deathgate." when (quest 851 is active) and quest 851 is complete
  label: book0074
  goto "The Barrens" 45.3 28.4 radius=20 optional
  turnin 851

step "ACCEPT [Hezrul Bloodmark] from Regthar Deathgate." when quest 852 is not completed and quest 852 is not active and quest 851 is completed
  label: book0075
  goto "The Barrens" 45.3 28.4 radius=20 optional
  accept 852

step "USE the Horn of Echeyakee at the large bones northeast of the Crossroads; kill Echeyakee and loot his hide" when quest 881 is active
  label: book0060
  goto "The Barrens" 55.7 17.3 radius=20 optional
  use 10327
  complete 881
  > Kill Echeyakee and loot 1 Echeyakee's Hide.

step "GO TO Sludge Fen  -  find the Samophlange control console (52.1, 11.8)." when quest 894 is active or quest 900 is active or quest 901 is active
  label: book0025
  goto "The Barrens" 52.1 11.8 radius=20

step "TURN IN [Samophlange] to Control Console" when quest 894 is active
  label: book0026
  goto "The Barrens" 52.4 11.6 radius=20 optional
  turnin 894

step "ACCEPT [Samophlange] from Control Console" when quest 894 is completed and quest 900 is not completed and quest 900 is not active
  label: book0027
  goto "The Barrens" 52.4 11.6 radius=20 optional
  accept 900

step "USE Shut off Main Control Valve (52.3, 11.6) for [Samophlange]." when quest 900 is active and quest 900 is not complete
  label: book0028
  goto "The Barrens" 52.3 11.6 radius=20 optional
  complete 900 objective=1

step "USE Shut off Fuel Control Valve (52.4, 11.4) for [Samophlange]." when quest 900 is active and quest 900 is not complete
  label: book0029
  goto "The Barrens" 52.4 11.4 radius=20 optional
  complete 900 objective=2

step "CLOSE regulator valve; verify all three valves shut" when quest 900 is active
  label: book0030
  goto "The Barrens" 52.3 11.4 radius=20 optional
  complete 900 objective=3

step "TURN IN [Samophlange] to Control Console" when (quest 900 is active) and quest 900 is complete
  label: book0031
  goto "The Barrens" 52.4 11.6 radius=20 optional
  turnin 900

step "ACCEPT [Samophlange] from Control Console" when quest 900 is completed and quest 901 is not completed and quest 901 is not active
  label: book0032
  goto "The Barrens" 52.4 11.6 radius=20 optional
  accept 901

step "KILL Tinkerer Sniggles and loot Console Key" when quest 901 is active
  label: book0033
  goto "The Barrens" 52.8 10.4 radius=20 optional
  complete 901
  > Kill Tinkerer Sniggles and loot 1 Console Key.

step "TURN IN [Samophlange] to Control Console" when (quest 901 is active) and quest 901 is complete
  label: book0034
  goto "The Barrens" 52.4 11.6 radius=20 optional
  turnin 901

step "ACCEPT [Samophlange] from Control Console" when quest 901 is completed and quest 902 is not completed and quest 902 is not active
  label: book0035
  goto "The Barrens" 52.4 11.6 radius=20 optional
  accept 902

step "ACCEPT [Ignition] from Wizzlecrank's Shredder." when quest 858 is not completed and quest 858 is not active
  label: book0036
  goto "The Barrens" 56.5 7.5 radius=20 optional
  accept 858

step "KILL Supervisor Lugwizzle around (56.3, 8.6) until you have 1 Ignition Key for [Ignition]." when quest 858 is active
  label: book0037
  goto "The Barrens" 56.3 8.6 radius=20 optional
  complete 858
  > KILL Supervisor Lugwizzle until you have 1 Ignition Key

step "TURN IN [Ignition] to Wizzlecrank's Shredder." when (quest 858 is active) and quest 858 is complete
  label: book0039
  goto "The Barrens" 56.5 7.5 radius=20 optional
  turnin 858

step "ACCEPT [The Escape] from Wizzlecrank's Shredder; clear the path before starting" when quest 858 is completed and quest 863 is not completed and quest 863 is not active
  label: book0040
  optional
  goto "The Barrens" 56.5 7.5 radius=20 optional
  accept 863

step "ESCORT Wizzlecrank's Shredder until the objective is credited; do not leave the escort early" when quest 863 is active
  label: escapecomplete
  optional
  goto "The Barrens" 56.5 7.5 radius=20 optional
  complete 863

step "KILL Venture Co. Overseer / Venture Co. Enforcer / Boss Copperplug around (60.8, 4.0) until you have 1 Cats Eye Emerald for [Miner's Fortune]. [Cats Eye Emerald drops from Venture Co. in Boulder Lode Mine]" when quest 896 is active
  label: book0038
  goto "The Barrens" 60.8 4 radius=20 optional
  complete 896
  > KILL Venture Co. Overseer / Venture Co. Enforcer / Boss Copperplug until you have 1 Cats Eye Emerald

step "TURN IN [Echeyakee] to Sergra Darkthorn." when (quest 881 is active) and quest 881 is complete
  label: book0069
  goto "The Barrens" 52.2 31 radius=20 optional
  turnin 881

step "ACCEPT [The Angry Scytheclaws] from Sergra Darkthorn." when quest 905 is not completed and quest 905 is not active and quest 881 is completed
  label: book0070
  goto "The Barrens" 52.2 31 radius=20 optional
  accept 905

step "TURN IN [The Escape] to Sputtervalve." when quest 863 is active and quest 863 is complete
  label: book0041
  goto "The Barrens" 63 37.2 radius=20 optional
  turnin 863

step "TURN IN [Samophlange] to Sputtervalve" when quest 902 is active
  label: book0042
  goto "The Barrens" 63 37.2 radius=20 optional
  turnin 902

step "ACCEPT [Wenikee Boltbucket] from Sputtervalve." when quest 902 is completed and quest 3921 is not completed and quest 3921 is not active
  label: book0044
  goto "The Barrens" 63 37.2 radius=20 optional
  accept 3921

step "ACCEPT [Miner's Fortune] if it was unavailable on the first visit." when level >= 13 and quest 896 is not completed and quest 896 is not active
  label: cp59_miner_final_ratchet
  goto "The Barrens" 63.4 38.5 radius=20 optional
  accept 896

step "TURN IN [Miner's Fortune] to Wharfmaster Dizzywig." when (quest 896 is active) and quest 896 is complete
  label: book0043
  goto "The Barrens" 63.4 38.5 radius=20 optional
  turnin 896

step "ACCEPT [Deepmoss Spider Eggs] from Mebok Mizzyrix on the Ratchet return" when level >= 15 and quest 1069 is not completed and quest 1069 is not active
  label: cp54_eggs_recovery
  goto "The Barrens" 62.4 37.6 radius=20 optional
  accept 1069

step "ACCEPT [Raptor Horns] if it was unavailable on the first visit." when level >= 13 and quest 865 is not completed and quest 865 is not active
  label: cp59_raptor_final_ratchet
  goto "The Barrens" 62.4 37.6 radius=20 optional
  accept 865

step "KILL Sunscale Scytheclaws for 5 Intact Raptor Horns if the quest was picked up late." when quest 865 is active and quest 865 is not complete
  label: cp59_raptor_late_hunt
  goto "The Barrens" 54.4 50.4 radius=20 optional
  complete 865
  note: Pull isolated raptors; return by road to Ratchet.

step "TURN IN [Raptor Horns] to Mebok Mizzyrix." when (quest 865 is active) and quest 865 is complete
  label: book0076
  goto "The Barrens" 62.4 37.6 radius=20 optional
  turnin 865

step "TURN IN [Chen's Empty Keg] to Brewmaster Drohn" when (quest 821 is active) and quest 821 is complete
  label: keg2turn
  goto "The Barrens" 62.3 38.4 radius=20 optional
  turnin 821

step "ACCEPT the final Chen's Empty Keg ingredients quest; carry to the later southern Barrens circuit (higher-level thunderhawks and stormhides)." when quest 821 is completed and quest 822 is not completed and quest 822 is not active
  label: keg3
  goto "The Barrens" 62.3 38.4 radius=20 optional
  accept 822

step "TURN IN [Wenikee Boltbucket] to Wenikee Boltbucket." when quest 3921 is active
  label: book0061
  goto "The Barrens" 49.1 11.2 radius=20 optional
  turnin 3921

step "ACCEPT [Nugget Slugs] from Wenikee Boltbucket." when quest 3921 is completed and quest 3922 is not completed and quest 3922 is not active
  label: book0062
  goto "The Barrens" 49.1 11.2 radius=20 optional
  accept 3922

step "LOOT 15 Nugget Slug from Tool Bucket around (56.3, 8.3) for [Nugget Slugs]." when quest 3922 is active
  label: book0063
  goto "The Barrens" 56.3 8.3 radius=20 optional
  complete 3922
  > LOOT 15 Nugget Slug from Tool Bucket

step "KILL Venture Co. Overseer / Venture Co. Enforcer / Boss Copperplug around (60.8, 4.0) until you have 1 Cats Eye Emerald for [Miner's Fortune]. [Cats Eye Emerald drops from Venture Co. in Boulder Lode Mine]" when quest 896 is active and quest 896 is not complete
  label: cp59_miner_late_hunt
  goto "The Barrens" 60.8 4 radius=20 optional
  complete 896
  > KILL Venture Co. Overseer / Venture Co. Enforcer / Boss Copperplug until you have 1 Cats Eye Emerald

step "TURN IN [Nugget Slugs] to Wenikee Boltbucket." when (quest 3922 is active) and quest 3922 is complete
  label: book0064
  goto "The Barrens" 49.1 11.2 radius=20 optional
  turnin 3922

step "ACCEPT [Rilli Greasygob] from Wenikee Boltbucket" when quest 3922 is completed and quest 3923 is not completed and quest 3923 is not active
  label: book0065
  goto "The Barrens" 49.1 11.2 radius=20 optional
  accept 3923

step "ACCEPT [Bruised Pride and Lion Hides] from Vrang Wildgore." when game is forever and level >= 14 and quest 95494 is not completed and quest 95494 is not active
  label: forever95494accept
  goto "The Barrens" 43.8 12.2 radius=20 optional
  accept 95494

step "ACCEPT [Vrang's Game] from Vrang Wildgore." when game is forever and level >= 14 and quest 95507 is not completed and quest 95507 is not active
  label: forever95507accept
  goto "The Barrens" 43.8 12.2 radius=20 optional
  accept 95507

step "Bruised Pride and Lion Hides and nearby quests" when (game is forever and quest 95494 is active) or (game is forever and quest 95507 is active)
  label: grouped_vranghide
  goto "The Barrens" 45 14.5 radius=20 optional when game is forever and quest 95494 is active
  complete 95494 when game is forever and quest 95494 is active
  > LOOT 6 Savannah Lion Hides from Savannah Matriarchs and Patriarchs; hunt the plains east of Vrang
  goto "The Barrens" 44 13 radius=20 optional when game is forever and quest 95507 is active
  complete 95507 when game is forever and quest 95507 is active
  > LOOT 8 Trapped Game from sprung traps beside trees

step "KILL Witchwing Slayers until 6 Harpy Lieutenant Rings are collected" when quest 875 is active
  label: book0050
  goto "The Barrens" 38.9 14.5 radius=20 optional
  complete 875
  note: Avoid stealthed ambushers and the elite harpy patrol.

step "TURN IN [Bruised Pride and Lion Hides] to Vrang Wildgore." when (game is forever and quest 95494 is active) and quest 95494 is complete
  label: forever95494turnin
  goto "The Barrens" 43.8 12.2 radius=20 optional
  turnin 95494

step "TURN IN [Vrang's Game] to Vrang Wildgore." when (game is forever and quest 95507 is active) and quest 95507 is complete
  label: forever95507turnin
  goto "The Barrens" 43.8 12.2 radius=20 optional
  turnin 95507

step "ACCEPT [The Hermit Tanner] from Vrang Wildgore" when game is forever and quest 95507 is completed and quest 95495 is not completed and quest 95495 is not active
  label: hermitaccept
  goto "The Barrens" 43.8 12.2 radius=20 optional
  accept 95495

step "TURN IN [The Hermit Tanner] to Walton" when game is forever and quest 95495 is active
  label: hermitturn
  goto "The Barrens" 42 11.4 radius=20 optional
  turnin 95495

step "ACCEPT [Trouble in the Valley] from Walton" when game is forever and quest 95495 is completed and quest 95621 is not completed and quest 95621 is not active
  label: valleyaccept
  goto "The Barrens" 42 11.4 radius=20 optional
  accept 95621

step "Loot Benedict's Orders from Corporal Adamore near the caravan." when game is forever and quest 95621 is active
  label: valleycomplete
  goto "The Barrens" 41.4 14.8 radius=20 optional
  complete 95621
  note: Also check 40.6, 16.0. Pull the nearby soldiers separately.

step "TURN IN [Trouble in the Valley] to Walton" when (game is forever and quest 95621 is active) and quest 95621 is complete
  label: valleyturn
  goto "The Barrens" 42 11.4 radius=20 optional
  turnin 95621
  note: SKIP [Unwelcome Guests] alone. Scripted defense against Terry and several marines.

step "ACCEPT [Unwelcome Guests] from Walton" when game is forever and grouped and quest 95621 is completed and quest 95508 is not completed and quest 95508 is not active
  label: guestsaccept
  optional
  goto "The Barrens" 42 11.4 radius=20 optional
  accept 95508

step "DEFEND Walton during the scripted encounter; prioritize Terry Longdrink" when game is forever and grouped and quest 95508 is active
  label: guestscomplete
  optional
  goto "The Barrens" 42 11.4 radius=20 optional
  complete 95508

step "TURN IN [Unwelcome Guests] to Walton" when (game is forever and quest 95508 is active) and quest 95508 is complete
  label: gueststurn
  optional
  goto "The Barrens" 42 11.4 radius=20 optional
  turnin 95508

step "TURN IN [Harpy Lieutenants] to Darsok Swiftdagger." when (quest 875 is active) and quest 875 is complete
  label: book0055
  goto "The Barrens" 51.6 30.9 radius=20 optional
  turnin 875

step "ACCEPT [Serena Bloodfeather] from Darsok Swiftdagger." when quest 875 is completed and quest 876 is not completed and quest 876 is not active
  label: book0056
  goto "The Barrens" 51.6 30.9 radius=20 optional
  accept 876

step "KILL Serena Bloodfeather around (39.2, 12.2) until you have 1 Serena's Head for [Serena Bloodfeather]." when quest 876 is active
  label: book0067
  goto "The Barrens" 39.2 12.2 radius=20 optional
  complete 876
  > KILL Serena Bloodfeather until you have 1 Serena's Head

step "TURN IN [Serena Bloodfeather] to Darsok Swiftdagger." when (quest 876 is active) and quest 876 is complete
  label: book0073
  goto "The Barrens" 51.6 30.9 radius=20 optional
  turnin 876
step "FLY to Ratchet to deliver Miner's Fortune if completed during the second Sludge Fen circuit." when quest 896 is active and quest 896 is complete
  label: cp59_miner_late_fly
  goto "The Barrens" 51.5 30.3 radius=20 optional
  fly "Ratchet"

step "TURN IN [Miner's Fortune] to Wharfmaster Dizzywig." when quest 896 is active and quest 896 is complete
  label: cp59_miner_late_turn
  goto "The Barrens" 63.4 38.5 radius=20 optional
  turnin 896

step "FLY back to the Crossroads after the late delivery." when subzone is "Ratchet" and quest 896 is completed
  label: cp59_miner_late_return
  goto "The Barrens" 63.1 37.2 radius=20 optional
  fly "Crossroads"
]])
