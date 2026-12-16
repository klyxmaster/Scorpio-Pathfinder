ScorpioPathfinder.LoadBundled([[
format 2
names
  item 5059 "Digging Claw"
  item 5165 "Sunscale Feather"
  quest 3923 "Rilli Greasygob"
  quest 3924 "Samophlange Manual"
  item 11147 "Samophlange Manual Cover"
  item 11148 "Samophlange Manual Page"
  item 11149 "Samophlange Manual"
  quest 235 "The Ashenvale Hunt"
  quest 742 "The Ashenvale Hunt"
  quest 6562 "Trouble in the Deeps"
  quest 6382 "The Ashenvale Hunt"
  quest 1061 "The Spirits of Stonetalon"
  quest 1068 "Shredding Machines"
  zone 1413 "The Barrens"
  zone 1420 "Tirisfal Glades"
  zone 1442 "Stonetalon Mountains"
  zone 1454 "Orgrimmar"
  quest 822 "Chen's Empty Keg"
  quest 843 "Gann's Reclamation"
  quest 846 "Revenge of Gann"
  quest 849 "Revenge of Gann"
  quest 852 "Hezrul Bloodmark"
  quest 868 "Egg Hunt"
  quest 878 "Tribes at War"
  quest 879 "Betrayal from Within"
  quest 883 "Lakota'mani"
  quest 884 "Owatanka"
  quest 885 "Washte Pawne"
  quest 891 "The Guns of Northwatch"
  quest 893 "Weapons of Choice"
  quest 897 "The Harvester"
  quest 898 "Free From the Hold"
  quest 899 "Consumed by Hatred"
  quest 905 "The Angry Scytheclaws"
  quest 906 "Betrayal from Within"
  quest 1058 "Jin'Zil's Forest Magic"
  quest 1060 "Letter to Jin'Zil"
  quest 1062 "Goblin Invaders"
  quest 1063 "The Elder Crone"
  quest 1069 "Deepmoss Spider Eggs"
  quest 1087 "Cenarius' Legacy"
  quest 1090 "Gerenzo's Orders"
  quest 1092 "Gerenzo's Orders"
  quest 1093 "Super Reaper 6000"
  quest 1094 "Further Instructions"
  quest 1095 "Further Instructions"
  quest 1358 "Sample for Helbrim"
  quest 1483 "Ziz Fizziks"
  quest 3261 "Jorn Skyseer"
  quest 4021 "Counterattack!"
  quest 4921 "Lost in Battle"
  quest 5052 "Blood Shards of Agamaggan"
  quest 5881 "Calling in the Reserves"
  quest 6282 "Harpies Threaten"
  quest 6301 "Cycle of Rebirth"
  quest 6381 "New Life"
  quest 6393 "Elemental War"
  quest 6401 "Kaya's Alive"
  quest 6421 "Boulderslide Ravine"
  quest 6461 "Blood Feeders"
  quest 6523 "Protect Kaya"
  quest 6548 "Avenge My Village"
  quest 6629 "Kill Grundig Darkcloud"
  quest 86576 "Bloodfury Trinkets"
  quest 97250 "Wrongly Blamed, Justly Corrected"
  quest 98093 "Field to Clear"

  quest 95774 "Her Name Is Olgra"

guide h-08-barrens-stonetalon
title: Chapter 08: The Barrens, South to Stonetalon Mountains (21-25)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 21-25
version: 15
next: h-09-ashenvale

step "ZEPPELIN Undercity zeppelin tower  to  Durotar (Tirisfal Glades 60.7, 58.8). [tower location approximate]"
  label: book0001
  goto "Tirisfal Glades" 60.7 58.8 radius=20

step "Stay on the Orgrimmar zeppelin until you reach Durotar."
  label: arrival08
  enter "Durotar"

step "ACCEPT [The Spirits of Stonetalon] from Zor Lonetree." when quest 1061 is not completed and quest 1061 is not active
  label: spf08_1061_accept
  goto "Orgrimmar" 38.93 38.38 radius=20 optional
  accept 1061
  > Inside the building.

step "ACCEPT [The Ashenvale Hunt]" when quest 235 is not completed and quest 235 is not active and level >= 20 and quest 6382 is not active and quest 6382 is not completed and quest 742 is not active and quest 742 is not completed and quest 6383 is not active and quest 6383 is not completed
  label: cp27_hunt_org
  goto "Orgrimmar" 37.7 75.2 radius=20 optional
  accept 235

step "ACCEPT [Samophlange Manual] from Rilli Greasygob; carry the quest for the return to the Barrens." when level >= 10 and quest 3923 is completed and quest 3924 is not completed and quest 3924 is not active
  label: cp66_manual_retry
  goto "Orgrimmar" 76.5 24.4 radius=20 optional
  accept 3924

step "FLY Orgrimmar  to  the Crossroads (Orgrimmar 45.1, 63.9)."
  label: book0002
  goto "Orgrimmar" 45.1 63.9 radius=20 optional
  fly "Crossroads"

step "Follow the road north from the Crossroads toward Boulder Lode Mine." when quest 3924 is active and quest 3924 is not complete
  label: cp66_manual_road
  goto "The Barrens" 51.5 12.2 radius=20
  goto "The Barrens" 60.8 4.0 radius=30
  note: Approach along the track; do not climb the steep hills directly.

step "KILL Venture Co. Enforcers for 5 Samophlange Manual Pages, then Boss Copperplug for the cover." when quest 3924 is active and quest 3924 is not complete
  label: cp66_manual_hunt
  goto "The Barrens" 61.1 4.5 radius=30 optional when item 11148 < 5
  collect 11148 count=5 when item 11148 < 5
  goto "The Barrens" 60.0 4.1 radius=20 optional when item 11147 < 1
  collect 11147 count=1 when item 11147 < 1
  use 11147 when item 11147 >= 1 and item 11148 >= 5
  complete 3924
  > Combine the five pages and the cover to form the Samophlange Manual.
  note: Clear the ordinary enforcers one at a time. Copperplug is level 19; pull him separately.

step "Leave the mine by the entrance and follow the road back to the Crossroads." when quest 3924 is active and quest 3924 is complete
  label: cp66_manual_return
  goto "The Barrens" 60.8 4.0 radius=30
  goto "The Barrens" 51.5 30.3 radius=20
  note: Carry the completed manual to Rilli on the Chapter 11 Orgrimmar visit.

step "FLY to Ratchet if Deepmoss Spider Eggs was unavailable in Chapter 5" when level >= 15 and quest 1069 is not completed and quest 1069 is not active
  label: cp54_eggs_fly
  goto "The Barrens" 51.5 30.3 radius=20 optional
  fly "Ratchet"

step "ACCEPT [Deepmoss Spider Eggs] from Mebok Mizzyrix before the Stonetalon circuit" when level >= 15 and quest 1069 is not completed and quest 1069 is not active
  label: cp54_eggs_pre_stonetalon
  goto "The Barrens" 62.4 37.6 radius=20 optional
  accept 1069

step "FLY back to the Crossroads if you made the Ratchet pickup" when subzone is "Ratchet" and quest 1069 is active
  label: cp54_eggs_fly_back
  goto "The Barrens" 63.1 37.2 radius=20 optional
  fly "Crossroads"

step "TURN IN [Sample for Helbrim] to Apothecary Helbrim. [IF CARRIED]" when quest 1358 is active
  label: book0003
  goto "The Barrens" 51.4 30.2 radius=20 optional
  turnin 1358

step "ACCEPT [Lost in Battle] from Mankrik." when quest 4921 is not completed and quest 4921 is not active
  label: book0005
  goto "The Barrens" 52 31.6 radius=20 optional
  accept 4921

step "ACCEPT [Consumed by Hatred] from Mankrik." when quest 899 is not completed and quest 899 is not active
  label: book0006
  goto "The Barrens" 52 31.6 radius=20 optional
  accept 899

step "ACCEPT [Egg Hunt] from Korran." when level >= 17 and quest 868 is not completed and quest 868 is not active
  label: book0007
  goto "The Barrens" 51.1 29.6 radius=20 optional
  accept 868

step "ACCEPT [Letter to Jin'Zil] from Darsok Swiftdagger." when quest 1060 is not completed and quest 1060 is not active
  label: book0009
  goto "The Barrens" 51.6 30.9 radius=20 optional
  accept 1060

step "KILL Hezrul Bloodmark and loot his head as he patrols with two Kolkar near Lushwater Oasis; separate the guards if possible" when quest 852 is active
  label: hezrul
  goto "The Barrens" 46 39 radius=20 optional
  complete 852
  > Kill Hezrul Bloodmark and loot 1 Hezrul's Head.

step "TURN IN [Hezrul Bloodmark] to Regthar Deathgate. [IF COMPLETED]" when quest 852 is active and quest 852 is complete
  label: book0004
  goto "The Barrens" 45.3 28.4 radius=20 optional
  turnin 852

step "ACCEPT [Counterattack!] from Regthar Deathgate" when quest 852 is completed and quest 4021 is not completed and quest 4021 is not active
  label: book0010
  goto "The Barrens" 45.3 28.4 radius=20 optional
  optional
  accept 4021

step "OPTIONAL ELITE: defend against centaur waves and loot Krom'zar's Banner only if safely soloable" when quest 4021 is active
  label: book0011
  goto "The Barrens" 45.3 28.4 radius=20
  optional

step "TURN IN [Counterattack!] to Regthar Deathgate" when quest 4021 is active and quest 4021 is complete
  label: book0012
  goto "The Barrens" 45.3 28.4 radius=20 optional
  optional
  turnin 4021

step "ACCEPT [Egg Hunt] from Korran if level 17 after Hezrul's reward." when level >= 17 and quest 868 is not completed and quest 868 is not active
  label: cp59_egg_after_hezrul
  goto "The Barrens" 51.1 29.6 radius=20 optional
  accept 868

step "ACCEPT [Ziz Fizziks] from Sputtervalve. Carry to Ziz Fizziks (Stonetalon)." when quest 1483 is not completed and quest 1483 is not active
  label: book0008
  goto "The Barrens" 63 37.2 radius=20 optional
  accept 1483

step "The Angry Scytheclaws and nearby quests" when (quest 905 is active) or (quest 4921 is active)
  label: grouped_book0017
  goto "The Barrens" 52.6 46.1 radius=20 optional when quest 905 is active
  use 5165 when quest 905 is active and quest 905 is not complete
  complete 905 objective=1 when quest 905 is active
  complete 905 objective=2 when quest 905 is active
  complete 905 objective=3 when quest 905 is active
  note: KILL Sunscale raptors for Sunscale Feathers; use a feather at the Blue Raptor Nest; USE Visit Yellow Raptor Nest (52.0, 46.5); USE Visit Red Raptor Nest (52.5, 46.6).
  goto "The Barrens" 52 46.5 radius=20 optional when quest 905 is active
  goto "The Barrens" 52.5 46.6 radius=20 optional when quest 905 is active
  goto "The Barrens" 49.3 50.3 radius=20 optional when quest 4921 is active
  complete 4921 when quest 4921 is active
  > FIND Mankrik's wife: interact with the Beaten Corpse near the hut west of the road

step "GO TO South along the Southern Gold Road to Camp Taurajo (45.0, 59.0)."
  label: book0013
  goto "The Barrens" 45 59 radius=20

step "TAKE FP Omusa Thunderhorn, Camp Taurajo (44.5, 59.1)."
  label: book0014
  goto "The Barrens" 44.5 59.1 radius=20 optional
  taxi "Camp Taurajo"

step "ACCEPT [Tribes at War] from Mangletooth." when quest 878 is not completed and quest 878 is not active
  label: book0015
  goto "The Barrens" 44.5 59.3 radius=20 optional
  accept 878
  note: Forever: SKIP [Wrongly Blamed, Justly Corrected], elite encounter at the Dustwallow border.

step "ACCEPT [Weapons of Choice] from Tatternack Steelforge." when quest 893 is not completed and quest 893 is not active
  label: book0016
  goto "The Barrens" 45.1 57.7 radius=20 optional
  accept 893

step "Tribes at War and nearby quests" when (quest 878 is active) or (quest 899 is active)
  label: grouped_book0020
  goto "The Barrens" 47.5 54.4 radius=20 optional when quest 878 is active
  complete 878 objective=1 when quest 878 is active
  > KILL 6 Bristleback Water Seeker
  complete 878 objective=2 when quest 878 is active
  > KILL 12 Bristleback Thornweaver
  complete 878 objective=3 when quest 878 is active
  > KILL 12 Bristleback Geomancer
  goto "The Barrens" 49.6 53.9 radius=20 optional when quest 878 is active
  goto "The Barrens" 52.4 54.9 radius=20 optional when quest 878 is active
  goto "The Barrens" 49.6 53.9 radius=20 optional when quest 899 is active
  complete 899 when quest 899 is active
  > KILL Bristleback Thornweaver / Bristleback Water Seeker / Bristleback Geomancer until you have 60 Bristleback Quilboar Tusk
  note: Keep at least one Blood Shard for Mangletooth’s next quest; do not sell it.

step "SEARCH for Lakota'mani along its patrol; defeat it when safely soloable and USE Hoof of Lakota'mani to begin [Lakota'mani]. If absent, recheck on the return trip." when quest 883 is not completed and quest 883 is not active
  label: drop418
  goto "The Barrens" 46 49 radius=20 optional
  optional
  use 5099
  accept 883

step "SEARCH for Owatanka along its patrol; defeat it when safely soloable and USE Owatanka's Tailspike to begin [Owatanka]. If absent, recheck on the return trip." when quest 884 is not completed and quest 884 is not active
  label: drop419
  goto "The Barrens" 47 63 radius=20 optional
  optional
  use 5102
  accept 884

step "TURN IN [Tribes at War] to Mangletooth." when (quest 878 is active) and quest 878 is complete
  label: book0025
  goto "The Barrens" 44.5 59.3 radius=20 optional
  turnin 878

step "ACCEPT [Blood Shards of Agamaggan] from Mangletooth." when quest 5052 is not completed and quest 5052 is not active
  label: book0026
  goto "The Barrens" 44.5 59.3 radius=20 optional
  accept 5052

step "If no Blood Shard was saved from the Bristleback circuit, collect one; otherwise use the shard already in your bag" when quest 5052 is active
  label: book0027
  goto "The Barrens" 47.5 54.4 radius=20 optional
  complete 5052

step "TURN IN [Blood Shards of Agamaggan] to Mangletooth." when (quest 5052 is active) and quest 5052 is complete
  label: book0028
  goto "The Barrens" 44.5 59.3 radius=20 optional
  turnin 5052

step "ACCEPT [Betrayal from Within] from Mangletooth." when quest 879 is not completed and quest 879 is not active and quest 878 is completed
  label: book0029
  goto "The Barrens" 44.5 59.3 radius=20 optional
  accept 879

step "ACCEPT [Field to Clear] from Sulhasa." when game is forever and level >= 18 and quest 98093 is not completed and quest 98093 is not active
  label: forever98093accept
  goto "The Barrens" 47.9 77.6 radius=20 optional
  accept 98093

step "ACCEPT [Gann's Reclamation] from Gann Stonespire." when quest 843 is not completed and quest 843 is not active
  label: book0030
  goto "The Barrens" 45.9 77 radius=20 optional
  accept 843

step "WORK ON [Wrongly Blamed, Justly Corrected]: Encroaching Soldier. Check quest log for remaining targets." when (game is forever and quest 97250 is active) and quest 97250 is not complete
  label: forever97250target1
  optional
  goto "The Barrens" 49 77 radius=20

step "Kill two Encroaching Soldiers and one Outraged Pillager." when game is forever and quest 97250 is active
  label: forever97250complete
  optional
  goto "The Barrens" 49 77 radius=20 optional
  complete 97250 objective=1
  > Kill 2 Encroaching Soldiers
  complete 97250 objective=2
  > Kill the Outraged Pillager

step "WORK ON [Field to Clear]: Hecklefang Stalker. Check quest log for remaining targets." when game is forever and quest 98093 is active
  label: forever98093target1
  goto "The Barrens" 47 77 radius=20

step "COMPLETE [Field to Clear]: Hecklefang Stalker, Stormhide. Check quest log for required quantities." when game is forever and quest 98093 is active
  label: forever98093complete
  goto "The Barrens" 47 77 radius=20 optional
  complete 98093 objective=1
  > Kill 7 Stormhide lizards
  complete 98093 objective=2
  > Kill 7 Hecklefang Stalkers

step "COLLECT 5 Lightning Glands, 1 Thunderhawk Saliva Gland and 1 Kodo Liver from southern Barrens beasts" when quest 822 is active
  label: chen3kill
  goto "The Barrens" 47 77 radius=20 optional
  complete 822 objective=1
  > Collect 5 Lightning Glands from Stormhides
  complete 822 objective=2
  > Collect 1 Thunderhawk Saliva Gland from Greater Thunderhawks
  complete 822 objective=3
  > Collect 1 Kodo Liver from Barrens Kodos

step "SEARCH for Washte Pawne along its patrol; defeat it when safely soloable and USE Washte Pawne's Feather to begin [Washte Pawne]. If absent, recheck on the return trip." when quest 885 is not completed and quest 885 is not active
  label: drop420
  goto "The Barrens" 44 76 radius=20 optional
  optional
  use 5103
  accept 885

step "TURN IN [Field to Clear] to Sulhasa." when (game is forever and quest 98093 is active) and quest 98093 is complete
  label: forever98093turnin
  goto "The Barrens" 47.9 77.6 radius=20 optional
  turnin 98093

step "Complete Gann's Reclamation" when (quest 843 is active)
  label: grouped_book0031
  goto "The Barrens" 47.6 85.2 radius=20 optional when quest 843 is active
  complete 843 objective=1 when quest 843 is active
  > KILL 15 Bael'dun Excavator
  complete 843 objective=2 when quest 843 is active
  > KILL Prospector Khazgorm until you have 1 Khazgorm's Journal
  complete 843 objective=3 when quest 843 is active
  > KILL 5 Bael'dun Foreman
  goto "The Barrens" 48.1 86.1 radius=20 optional when quest 843 is active

step "TURN IN [Gann's Reclamation] to Gann Stonespire." when (quest 843 is active) and quest 843 is complete
  label: book0034
  goto "The Barrens" 45.9 77 radius=20 optional
  turnin 843

step "ACCEPT [Revenge of Gann] from Gann Stonespire." when quest 846 is not completed and quest 846 is not active and quest 843 is completed
  label: book0035
  goto "The Barrens" 45.9 77 radius=20 optional
  accept 846

step "Complete Revenge of Gann" when (quest 846 is active)
  label: grouped_book0036
  goto "The Barrens" 49.1 84.2 radius=20 optional when quest 846 is active
  complete 846 objective=1 when quest 846 is active
  > KILL Bael'dun Rifleman / Bael'dun Soldier / Bael'dun Officer until you have 6 Nitroglycerin
  complete 846 objective=2 when quest 846 is active
  > KILL Bael'dun Rifleman / Bael'dun Soldier / Bael'dun Officer until you have 6 Wood Pulp
  complete 846 objective=3 when quest 846 is active
  > KILL Bael'dun Rifleman / Bael'dun Soldier / Bael'dun Officer until you have 6 Sodium Nitrate

step "TURN IN [Revenge of Gann] to Gann Stonespire." when (quest 846 is active) and quest 846 is complete
  label: book0039
  goto "The Barrens" 45.9 77 radius=20 optional
  turnin 846

step "ACCEPT [Revenge of Gann] from Gann Stonespire." when quest 849 is not completed and quest 849 is not active and quest 846 is completed
  label: book0040
  goto "The Barrens" 45.9 77 radius=20 optional
  accept 849

step "USE Bael Modan Flying Machine destroyed (47.0, 85.6) for [Revenge of Gann]." when quest 849 is active
  label: book0041
  goto "The Barrens" 47 85.6 radius=20 optional
  use 5021
  complete 849
  > USE Bael Modan Flying Machine destroyed (47.0, 85.6)

step "TURN IN [Revenge of Gann] to Gann Stonespire." when (quest 849 is active) and quest 849 is complete
  label: book0042
  goto "The Barrens" 45.9 77 radius=20 optional
  turnin 849

step "Betrayal from Within and nearby quests" when (quest 879 is active) or (quest 893 is active)
  label: grouped_book0043
  goto "The Barrens" 45.1 80.1 radius=20 optional when quest 879 is active
  complete 879 objective=1 when quest 879 is active
  > KILL Kuz until you have 1 Kuz's Skull
  complete 879 objective=2 when quest 879 is active
  > KILL Nak until you have 1 Nak's Skull
  complete 879 objective=3 when quest 879 is active
  > KILL Lok Orcbane until you have 1 Lok's Skull
  goto "The Barrens" 43.8 83.3 radius=20 optional when quest 879 is active
  goto "The Barrens" 40.1 80.5 radius=20 optional when quest 879 is active
  goto "The Barrens" 43.4 82.5 radius=20 optional when quest 893 is active
  complete 893 objective=1 when quest 893 is active
  > KILL Razormane Stalker / Razormane Pathfinder until you have 1 Razormane Backstabber
  complete 893 objective=2 when quest 893 is active
  > KILL Razormane Seer until you have 1 Charred Razormane Wand
  complete 893 objective=3 when quest 893 is active
  > KILL Razormane Warfrenzy until you have 1 Razormane War Shield
  goto "The Barrens" 42.1 81 radius=20 optional when quest 893 is active
  goto "The Barrens" 41.6 80.3 radius=20 optional when quest 893 is active

step "LOOT 12 Silithid Egg from Silithid Mound around (44.9, 70.7) for [Egg Hunt]." when quest 868 is active
  label: book0057
  goto "The Barrens" 44.9 70.7 radius=20 optional
  use 5059
  complete 868 objective=1

step "SEARCH for The Harvester along its patrol; defeat it when safely soloable and USE Harvester's Head to begin [The Harvester]. If absent, recheck on the return trip." when quest 897 is not completed and quest 897 is not active
  label: drop421
  goto "The Barrens" 44.9 70.7 radius=20 optional
  optional
  use 5138
  accept 897

step "SEARCH for the four roaming named beasts while doing the southern Barrens loop; loot every quest-starting item, not merely the normal loot"
  label: book0049
  goto "The Barrens" 46 60 radius=20
  optional
  note: Do not make a separate search if the rare beasts are absent.

step "TURN IN [Wrongly Blamed, Justly Corrected] to Grunt Logmar." when (game is forever and quest 97250 is active) and quest 97250 is complete
  label: forever97250turnin
  goto "The Barrens" 44.6 59.3 radius=20 optional
  turnin 97250

step "TURN IN [Weapons of Choice] to Tatternack Steelforge." when (quest 893 is active) and quest 893 is complete
  label: book0050
  goto "The Barrens" 45.1 57.7 radius=20 optional
  turnin 893

step "TURN IN [Lakota'mani] to Jorn Skyseer" when quest 883 is active
  label: book0051
  goto "The Barrens" 44.9 59.1 radius=20 optional
  turnin 883

step "TURN IN [Owatanka] to Jorn Skyseer" when quest 884 is active
  label: book0052
  goto "The Barrens" 44.9 59.1 radius=20 optional
  turnin 884

step "TURN IN [Washte Pawne] to Jorn Skyseer" when quest 885 is active
  label: book0053
  goto "The Barrens" 44.9 59.1 radius=20 optional
  turnin 885

step "TURN IN [The Harvester] to Jorn Skyseer" when quest 897 is active
  label: book0054
  goto "The Barrens" 44.9 59.1 radius=20 optional
  turnin 897

step "ACCEPT [The Ashenvale Hunt] from Jorn Skyseer if offered." when quest 6382 is not active and quest 6382 is not completed and level >= 20 and quest 882 is completed and quest 235 is not active and quest 235 is not completed and quest 742 is not active and quest 742 is not completed and quest 6383 is not active and quest 6383 is not completed
  label: cp61_6382_accept
  optional
  goto "The Barrens" 44.9 59.1 radius=20 optional
  accept 6382
  note: Carry to Senani Thunderheart in Chapter 09.

step "TURN IN [Betrayal from Within] to Mangletooth." when (quest 879 is active) and quest 879 is complete
  label: book0055
  goto "The Barrens" 44.5 59.3 radius=20 optional
  turnin 879

step "ACCEPT [Betrayal from Within] from Mangletooth. Carry to Thork (the Crossroads)." when quest 906 is not completed and quest 906 is not active and quest 879 is completed
  label: book0056
  goto "The Barrens" 44.5 59.3 radius=20 optional
  accept 906

step "FLY Camp Taurajo  to  the Crossroads (44.5, 59.1)."
  label: book0058
  goto "The Barrens" 44.5 59.1 radius=20 optional
  fly "Crossroads"

step "TURN IN [Betrayal from Within] to Thork." when quest 906 is active
  label: book0059
  goto "The Barrens" 51.5 30.9 radius=20 optional
  turnin 906

step "TURN IN [Lost in Battle] to Mankrik." when (quest 4921 is active) and quest 4921 is complete
  label: book0060
  goto "The Barrens" 52 31.6 radius=20 optional
  turnin 4921

step "TURN IN [Consumed by Hatred] to Mankrik. [IF COMPLETED]" when quest 899 is active and quest 899 is complete
  label: book0061
  goto "The Barrens" 52 31.6 radius=20 optional
  turnin 899

step "ACCEPT [Her Name Is Olgra] from Mankrik" when game is forever and quest 4921 is completed and quest 95774 is not completed and quest 95774 is not active
  label: olgra_accept
  goto "The Barrens" 52 31.6 radius=20 optional
  accept 95774

step "TURN IN [The Angry Scytheclaws] to Sergra Darkthorn." when (quest 905 is active) and quest 905 is complete
  label: book0062
  goto "The Barrens" 52.2 31 radius=20 optional
  turnin 905

step "ACCEPT [Jorn Skyseer] from Sergra Darkthorn." when quest 3261 is not completed and quest 3261 is not active and quest 905 is completed
  label: book0063
  goto "The Barrens" 52.2 31 radius=20 optional
  accept 3261

step "TURN IN [Egg Hunt] to Korran." when (quest 868 is active) and quest 868 is complete
  label: book0064
  goto "The Barrens" 51.1 29.6 radius=20 optional
  turnin 868

step "ACCEPT [Egg Hunt] from Korran if it became available during the southern Barrens circuit." when level >= 17 and quest 868 is not completed and quest 868 is not active
  label: cp59_egg_late_accept
  goto "The Barrens" 51.1 29.6 radius=20 optional
  accept 868

step "FLY to Camp Taurajo for late Egg Hunt or Olgra’s Adornments." when (quest 868 is active and quest 868 is not complete) or (game is forever and quest 95774 is active and quest 95774 is not complete)
  label: cp59_egg_late_fly
  goto "The Barrens" 51.5 30.3 radius=20 optional
  fly "Camp Taurajo"

step "Collect 4 of Olgra's Adornments" when game is forever and quest 95774 is active and quest 95774 is not complete
  label: olgra_collect
  goto "The Barrens" 48.0 53.3 radius=20 optional
  complete 95774
  > Kill Razormane Raiders (quilboars) until 4 Olgra's Adornments drop.

step "Follow the Gold Road south to the silithid mounds and collect 12 Silithid Eggs." when quest 868 is active and quest 868 is not complete
  label: cp59_egg_late_complete
  goto "The Barrens" 44.9 70.7 radius=20 optional
  use 5059
  complete 868 objective=1

step "Return by road to Camp Taurajo and fly to Crossroads with the completed southern quests." when (quest 868 is active and quest 868 is complete) or (game is forever and quest 95774 is active and quest 95774 is complete)
  label: cp59_egg_late_return
  goto "The Barrens" 44.5 59.1 radius=20 optional
  fly "Crossroads"

step "TURN IN [Egg Hunt] to Korran." when (quest 868 is active) and quest 868 is complete
  label: cp59_egg_late_turn
  goto "The Barrens" 51.1 29.6 radius=20 optional
  turnin 868

step "TURN IN [Her Name Is Olgra] to Mankrik" when game is forever and quest 95774 is active and quest 95774 is complete
  label: olgra_turnin
  goto "The Barrens" 52 31.6 radius=20 optional
  turnin 95774

step "TURN IN [The Spirits of Stonetalon] to Seereth Stonebreak." when quest 1061 is active
  label: spf08_1061_turnin
  goto "The Barrens" 35.26 27.88 radius=20 optional
  turnin 1061
  > Run around the mountain.

step "ACCEPT [Goblin Invaders] from Seereth Stonebreak." when quest 1062 is not completed and quest 1062 is not active and quest 1061 is completed and level >= 13
  label: book0076
  goto "The Barrens" 35.3 27.9 radius=20 optional
  accept 1062

step "ACCEPT [Avenge My Village] from Makaba Flathoof." when quest 6548 is not completed and quest 6548 is not active
  label: book0065
  goto "The Barrens" 35.2 27.8 radius=20 optional
  accept 6548

step "Complete Avenge My Village" when (quest 6548 is active)
  label: grouped_book0068
  goto "Stonetalon Mountains" 81 88 radius=20 optional when quest 6548 is active
  complete 6548 objective=1 when quest 6548 is active
  > KILL 8 Grimtotem Ruffian
  complete 6548 objective=2 when quest 6548 is active
  > KILL 6 Grimtotem Mercenary

step "TURN IN [Avenge My Village] to Makaba Flathoof." when (quest 6548 is active) and quest 6548 is complete
  label: book0070
  goto "The Barrens" 35.2 27.8 radius=20 optional
  turnin 6548

step "ACCEPT [Kill Grundig Darkcloud] from Makaba Flathoof." when quest 6629 is not completed and quest 6629 is not active and quest 6548 is completed
  label: book0071
  goto "The Barrens" 35.2 27.8 radius=20 optional
  accept 6629

step "Complete Kill Grundig Darkcloud" when (quest 6629 is active)
  label: grouped_book0072
  goto "Stonetalon Mountains" 73 86 radius=20 optional when quest 6629 is active
  complete 6629 objective=1 when quest 6629 is active
  > KILL 1 Grundig Darkcloud
  complete 6629 objective=2 when quest 6629 is active
  > KILL 6 Grimtotem Brute
  goto "Stonetalon Mountains" 76.3 86.2 radius=20 optional when quest 6629 is active
  note: SKIP [Protect Kaya]: escort through Camp Aparaje, optional if chosen manually.

step "ESCORT Kaya back to Camp Aparaje; follow until credit appears" when quest 6523 is active
  label: kayescort
  optional
  goto "Stonetalon Mountains" 73 86 radius=20 optional
  complete 6523

step "TURN IN [Protect Kaya] to Makaba Flathoof." when (quest 6523 is active and quest 6523 is complete) and quest 6523 is complete
  label: book0067
  goto "The Barrens" 35.2 27.8 radius=20 optional
  turnin 6523

step "TURN IN [Kill Grundig Darkcloud] to Makaba Flathoof." when (quest 6629 is active) and quest 6629 is complete
  label: book0074
  goto "The Barrens" 35.2 27.8 radius=20 optional
  turnin 6629

step "ACCEPT [Kaya's Alive] from Makaba Flathoof." when quest 6401 is not completed and quest 6401 is not active and quest 6523 is completed
  label: book0075
  goto "The Barrens" 35.2 27.8 radius=20 optional
  accept 6401

step "Follow the road west past Seereth into Stonetalon Mountains toward Malaka'jin."
  label: book0083
  goto "The Barrens" 35.3 27.9 radius=20
  note: Jin'Zil is below ground in Malaka'jin at the foot of the Webwinder Path.

step "TURN IN [Letter to Jin'Zil] to Witch Doctor Jin'Zil." when quest 1060 is active
  label: book0077
  goto "Stonetalon Mountains" 74.9 97.8 radius=20 optional
  turnin 1060
  note: Jin'Zil is below ground in Malaka'jin; use the cave entrance.

step "ACCEPT [Jin'Zil's Forest Magic] from Witch Doctor Jin'Zil." when level >= 20 and quest 1058 is not completed and quest 1058 is not active
  label: book0078
  goto "Stonetalon Mountains" 74.9 97.8 radius=20 optional
  accept 1058
  note: Jin'Zil is below ground in Malaka'jin; use the cave entrance.

step "ACCEPT [Blood Feeders] from Xen'Zilla." when quest 6461 is not completed and quest 6461 is not active
  label: book0079
  goto "Stonetalon Mountains" 73.3 94.9 radius=20 optional
  accept 6461

step "Complete Blood Feeders" when (quest 6461 is active)
  label: grouped_book0088
  goto "Stonetalon Mountains" 57.5 76.1 radius=20 optional when quest 6461 is active
  complete 6461 objective=1 when quest 6461 is active
  > KILL 10 Deepmoss Creeper
  complete 6461 objective=2 when quest 6461 is active
  > KILL 7 Deepmoss Venomspitter
  goto "Stonetalon Mountains" 53.3 73.9 radius=20 optional when quest 6461 is active

step "TURN IN [Ziz Fizziks] to Ziz Fizziks." when quest 1483 is active
  label: book0084
  goto "Stonetalon Mountains" 59 62.6 radius=20 optional
  turnin 1483

step "ACCEPT [Super Reaper 6000] from Ziz Fizziks." when quest 1093 is not completed and quest 1093 is not active
  label: book0086
  goto "Stonetalon Mountains" 59 62.6 radius=20 optional
  accept 1093

step "Goblin Invaders and nearby quests" when (quest 1062 is active) or (quest 1093 is active) or (quest 1069 is active)
  label: grouped_book0087
  goto "Stonetalon Mountains" 65 51.5 radius=20 optional when quest 1062 is active
  complete 1062 when quest 1062 is active
  > KILL 15 Venture Co. Logger
  goto "Stonetalon Mountains" 64 51.9 radius=20 optional when quest 1093 is active
  complete 1093 when quest 1093 is active
  > KILL Venture Co. Operator until you have 1 Super Reaper 6000 Blueprints
  goto "Stonetalon Mountains" 60.7 48.3 radius=20 optional when quest 1069 is active
  complete 1069 when quest 1069 is active
  > LOOT 15 Deepmoss Egg from Deepmoss Eggs

step "ACCEPT [Gerenzo's Orders] from Piznik." when quest 1090 is not completed and quest 1090 is not active and level >= 17
  label: book0080
  optional
  goto "Stonetalon Mountains" 71.9 60.0 radius=20 optional
  accept 1090

step "ENTER the mine at 73.7,59.3 and DEFEND Piznik through his mining event until the quest completes; recover between waves" when quest 1090 is active
  label: pizdefend
  optional
  goto "Stonetalon Mountains" 71.9 60.0 radius=20 optional
  complete 1090

step "TURN IN [Gerenzo's Orders] to Piznik." when quest 1090 is active and quest 1090 is complete
  label: book0081
  optional
  goto "Stonetalon Mountains" 71.9 60.0 radius=20 optional
  turnin 1090

step "ACCEPT [Gerenzo's Orders] from Piznik." when quest 1092 is not completed and quest 1092 is not active and quest 1090 is completed
  label: book0082
  optional
  goto "Stonetalon Mountains" 71.9 60.0 radius=20 optional
  accept 1092

step "TURN IN [Gerenzo's Orders] to Ziz Fizziks." when quest 1092 is active
  label: book0085
  optional
  goto "Stonetalon Mountains" 59 62.6 radius=20 optional
  turnin 1092

step "TURN IN [Super Reaper 6000] to Ziz Fizziks." when (quest 1093 is active) and quest 1093 is complete
  label: book0096
  goto "Stonetalon Mountains" 59 62.6 radius=20 optional
  turnin 1093

step "ACCEPT [Further Instructions] from Ziz Fizziks. [carry to Sputtervalve, Ratchet]" when quest 1094 is not completed and quest 1094 is not active and quest 1093 is completed
  label: book0097
  goto "Stonetalon Mountains" 59 62.6 radius=20 optional
  accept 1094

step "ACCEPT [Jin'Zil's Forest Magic] if level 20 after the early Stonetalon quests." when level >= 20 and quest 1058 is not completed and quest 1058 is not active
  label: cp60_jinzil_after_ziz
  goto "Stonetalon Mountains" 74.9 97.8 radius=20 optional
  accept 1058
  note: Jin'Zil is below ground in Malaka'jin; use the cave entrance.
  note: Return along the road toward Sun Rock Retreat.

step "GO TO Up the road to Sun Rock Retreat (Stonetalon Mountains 47.0, 61.0)."
  label: book0098
  goto "Stonetalon Mountains" 47 61 radius=20

step "TAKE FP Tharm, Sun Rock Retreat (Stonetalon Mountains 45.2, 59.9)."
  label: book0099
  goto "Stonetalon Mountains" 45.2 59.9 radius=20 optional
  taxi "Sun Rock Retreat"

step "TURN IN [Kaya's Alive] to Tammra Windfield." when quest 6401 is active
  label: book0100
  goto "Stonetalon Mountains" 47.5 58.4 radius=20 optional
  turnin 6401

step "ACCEPT [Cycle of Rebirth] from Tammra Windfield." when quest 6301 is not completed and quest 6301 is not active
  label: book0101
  goto "Stonetalon Mountains" 47.5 58.4 radius=20 optional
  accept 6301

step "ACCEPT [Elemental War] from Tsunaman." when level >= 19 and quest 6393 is not completed and quest 6393 is not active
  label: book0102
  goto "Stonetalon Mountains" 47.4 64.3 radius=20 optional
  accept 6393

step "ACCEPT [Trouble in the Deeps]" when quest 6562 is not completed and quest 6562 is not active and level >= 17
  label: cp27_deeps_accept
  goto "Stonetalon Mountains" 47.4 64.2 radius=20 optional
  accept 6562

step "ACCEPT [Bloodfury Trinkets] from Maggran Earthbinder." when game is forever and level >= 18 and quest 86576 is not completed and quest 86576 is not active
  label: forever86576accept
  goto "Stonetalon Mountains" 47.2 61.2 radius=20 optional
  accept 86576

step "ACCEPT [Harpies Threaten] from Maggran Earthbinder." when quest 6282 is not completed and quest 6282 is not active
  label: book0103
  goto "Stonetalon Mountains" 47.2 61.2 radius=20 optional
  accept 6282

step "ACCEPT [Calling in the Reserves] from Maggran Earthbinder." when level >= 23 and quest 5881 is not completed and quest 5881 is not active
  label: book0106
  goto "Stonetalon Mountains" 47.2 61.2 radius=20 optional
  accept 5881
  note: Carry the letter to Grish Longrunner at the base of the Great Lift on the Chapter 10 route.

step "ACCEPT [Boulderslide Ravine] from Mor'rogal." when quest 6421 is not completed and quest 6421 is not active
  label: book0104
  goto "Stonetalon Mountains" 47.2 64 radius=20 optional
  accept 6421

step "ACCEPT [Cenarius' Legacy] from Braelyn Firehand." when level >= 20 and quest 1087 is not completed and quest 1087 is not active
  label: book0105
  goto "Stonetalon Mountains" 45.9 60.4 radius=20 optional
  accept 1087

step "LOOT 10 Gaea Seed from Gaea Seed around (Stonetalon Mountains 48.8, 40.7) for [Cycle of Rebirth]." when quest 6301 is active
  label: book0107
  goto "Stonetalon Mountains" 48.8 40.7 radius=20 optional
  complete 6301
  > LOOT 10 Gaea Seed from Gaea Seed

step "KILL Sap Beast around (Stonetalon Mountains 46.8, 29.5) until you have 5 Stonetalon Sap for [Jin'Zil's Forest Magic]." when quest 1058 is active
  label: book0092
  goto "Stonetalon Mountains" 46.8 29.5 radius=20 optional
  complete 1058 objective=1

step "KILL Twilight Runner around (Stonetalon Mountains 39.3, 14.9) until you have 5 Twilight Whisker for [Jin'Zil's Forest Magic]." when quest 1058 is active
  label: book0093
  goto "Stonetalon Mountains" 39.3 14.9 radius=20 optional
  complete 1058 objective=2

step "KILL Antlered Courser / Great Courser around (Stonetalon Mountains 40.0, 9.6) until you have 30 Courser Eye for [Jin'Zil's Forest Magic]." when quest 1058 is active
  label: book0094
  goto "Stonetalon Mountains" 40 9.6 radius=20 optional
  complete 1058 objective=3

step "KILL Fey Dragon / Wily Fey Dragon around (Stonetalon Mountains 39.8, 13.8) until you have 1 Fey Dragon Scale for [Jin'Zil's Forest Magic]." when quest 1058 is active
  label: book0095
  goto "Stonetalon Mountains" 39.8 13.8 radius=20 optional
  complete 1058 objective=4

step "Complete Cenarius' Legacy" when (quest 1087 is active)
  label: grouped_book0114
  goto "Stonetalon Mountains" 36.5 12.7 radius=20 optional when quest 1087 is active
  complete 1087 objective=1 when quest 1087 is active
  > KILL 4 Son of Cenarius
  complete 1087 objective=2 when quest 1087 is active
  > KILL 4 Daughter of Cenarius
  complete 1087 objective=3 when quest 1087 is active
  > KILL 4 Cenarion Botanist
  goto "Stonetalon Mountains" 36.4 13.2 radius=20 optional when quest 1087 is active
  goto "Stonetalon Mountains" 36 13.4 radius=20 optional when quest 1087 is active

step "TURN IN [Cycle of Rebirth] to Tammra Windfield." when (quest 6301 is active) and quest 6301 is complete
  label: book0117
  goto "Stonetalon Mountains" 47.5 58.4 radius=20 optional
  turnin 6301

step "ACCEPT [New Life] from Tammra Windfield." when quest 6381 is not completed and quest 6381 is not active and quest 6301 is completed
  label: book0118
  goto "Stonetalon Mountains" 47.5 58.4 radius=20 optional
  accept 6381

step "TURN IN [Cenarius' Legacy] to Braelyn Firehand." when (quest 1087 is active) and quest 1087 is complete
  label: book0124
  goto "Stonetalon Mountains" 45.9 60.4 radius=20 optional
  turnin 1087

step "ACCEPT [Elemental War] from Tsunaman." when level >= 19 and quest 6393 is not completed and quest 6393 is not active
  label: cp60_elemental_recovery
  goto "Stonetalon Mountains" 47.4 64.3 radius=20 optional
  accept 6393

step "KILL Rogue Flame Spirit around (Stonetalon Mountains 44.0, 41.0) until you have 10 Incendrites for [Elemental War]." when quest 6393 is active
  label: book0108
  goto "Stonetalon Mountains" 44 41 radius=20 optional
  complete 6393
  > KILL Rogue Flame Spirit until you have 10 Incendrites

step "Complete Harpies Threaten" when (quest 6282 is active) or (game is forever and quest 86576 is active)
  label: grouped_book0110
  goto "Stonetalon Mountains" 32.2 62.4 radius=20 optional when quest 6282 is active
  complete 6282 objective=1 when quest 6282 is active
  > Kill 7 Bloodfury Harpies
  complete 6282 objective=2 when quest 6282 is active
  > Kill 7 Bloodfury Ambushers
  complete 6282 objective=3 when quest 6282 is active
  > Kill 7 Bloodfury Slayers
  complete 6282 objective=4 when quest 6282 is active
  > Kill 7 Bloodfury Roguefeathers
  goto "Stonetalon Mountains" 31.4 69 radius=20 optional when quest 6282 is active
  goto "Stonetalon Mountains" 37 66 radius=20 optional when game is forever and quest 86576 is active
  complete 86576 when game is forever and quest 86576 is active
  > Collect 15 Glittering Sunstones (Forever)

step "PLANT 10 Gaea Seeds at Gaea Dirt Mounds (Stonetalon Mountains 35.2, 63.7) for [New Life]." when quest 6381 is active
  label: book0119
  goto "Stonetalon Mountains" 35.2 63.7 radius=20 optional
  use 16208
  complete 6381 objective=1

step "TURN IN [New Life] to Tammra Windfield." when quest 6381 is active and quest 6381 is complete
  label: book0120
  goto "Stonetalon Mountains" 47.5 58.4 radius=20 optional
  turnin 6381

step "TURN IN [Elemental War] to Tsunaman." when (quest 6393 is active) and quest 6393 is complete
  label: book0121
  goto "Stonetalon Mountains" 47.4 64.3 radius=20 optional
  turnin 6393

step "TURN IN [Harpies Threaten] to Maggran Earthbinder." when (quest 6282 is active) and quest 6282 is complete
  label: book0123
  goto "Stonetalon Mountains" 47.2 61.2 radius=20 optional
  turnin 6282

step "ACCEPT [Calling in the Reserves] from Maggran Earthbinder if newly level 23." when level >= 23 and quest 5881 is not completed and quest 5881 is not active
  label: cp72_reserves_late
  goto "Stonetalon Mountains" 47.2 61.2 radius=20 optional
  accept 5881
  note: Carry for the Chapter 10 Great Lift crossing.

step "TURN IN [Bloodfury Trinkets] to Mor'rogal." when (game is forever and quest 86576 is active) and quest 86576 is complete
  label: forever86576turnin
  goto "Stonetalon Mountains" 47.2 64 radius=20 optional
  turnin 86576

step "EXPLORE the Boulderslide Ravine cave and loot 10 Resonite Crystals; complete both objectives" when quest 6421 is active
  label: resonite
  goto "Stonetalon Mountains" 59.3 90.7 radius=20 optional
  complete 6421 objective=1
  > Explore Boulderslide Ravine
  complete 6421 objective=2
  > Collect 10 Resonite Crystals

step "TURN IN [Boulderslide Ravine] to Mor'rogal." when (quest 6421 is active) and quest 6421 is complete
  label: book0122
  goto "Stonetalon Mountains" 47.2 64 radius=20 optional
  turnin 6421

step "ACCEPT [Calling in the Reserves] from Maggran Earthbinder after Boulderslide if now level 23." when level >= 23 and quest 5881 is not completed and quest 5881 is not active
  label: cp85_reserves_post_boulderslide
  goto "Stonetalon Mountains" 47.2 61.2 radius=20 optional
  accept 5881
  note: Maggran is just north of Mor'rogal. Deliver at the Great Lift in Chapter 10.

step "ACCEPT [Cenarius' Legacy] from Braelyn Firehand." when level >= 20 and quest 1087 is not completed and quest 1087 is not active
  label: cp60_cenarius_late_accept
  goto "Stonetalon Mountains" 45.9 60.4 radius=20 optional
  accept 1087

step "TURN IN [Jin'Zil's Forest Magic] to Witch Doctor Jin'Zil." when (quest 1058 is active) and quest 1058 is complete
  label: book0127
  goto "Stonetalon Mountains" 74.9 97.8 radius=20 optional
  turnin 1058
  note: Jin'Zil is below ground in Malaka'jin; use the cave entrance.

step "TURN IN [Blood Feeders] to Xen'Zilla." when (quest 6461 is active) and quest 6461 is complete
  label: book0128
  goto "Stonetalon Mountains" 73.3 94.9 radius=20 optional
  turnin 6461

step "TURN IN [Goblin Invaders] to Seereth Stonebreak. [on the way back]" when (quest 1062 is active) and quest 1062 is complete
  label: book0125
  goto "The Barrens" 35.3 27.9 radius=20 optional
  turnin 1062

step "ACCEPT [The Elder Crone] from Seereth Stonebreak. [carry to Magatha, Thunder Bluff]" when quest 1063 is not completed and quest 1063 is not active and quest 1062 is completed and level >= 13
  label: book0126
  goto "The Barrens" 35.3 27.9 radius=20 optional
  accept 1063

step "ACCEPT [Shredding Machines]" when quest 1068 is not completed and quest 1068 is not active and quest 1062 is completed and level >= 13
  label: cp27_shred_accept
  goto "The Barrens" 35.3 27.9 radius=20 optional
  accept 1068

step "ACCEPT [Jin'Zil's Forest Magic] from Witch Doctor Jin'Zil." when level >= 20 and quest 1058 is not completed and quest 1058 is not active
  label: cp60_jinzil_final_accept
  goto "Stonetalon Mountains" 74.9 97.8 radius=20 optional
  accept 1058
  note: Jin'Zil is below ground in Malaka'jin; use the cave entrance.

step "Follow the Webwinder Path back north for the late Stonetalon quests." when (quest 1058 is active and quest 1058 is not complete) or (quest 1087 is active and quest 1087 is not complete)
  label: cp60_late_webwinder
  goto "Stonetalon Mountains" 59 62.6 radius=20
  goto "Stonetalon Mountains" 47 61 radius=20
  note: Follow the road via Ziz Fizziks and Sun Rock Retreat. Pull isolated mobs in the north; several are higher level.

step "KILL Sap Beast around (Stonetalon Mountains 46.8, 29.5) until you have 5 Stonetalon Sap for [Jin'Zil's Forest Magic]." when quest 1058 is active and quest 1058 is not complete
  label: cp60_late_book0092
  goto "Stonetalon Mountains" 46.8 29.5 radius=20 optional
  complete 1058 objective=1

step "KILL Twilight Runner around (Stonetalon Mountains 39.3, 14.9) until you have 5 Twilight Whisker for [Jin'Zil's Forest Magic]." when quest 1058 is active and quest 1058 is not complete
  label: cp60_late_book0093
  goto "Stonetalon Mountains" 39.3 14.9 radius=20 optional
  complete 1058 objective=2

step "KILL Antlered Courser / Great Courser around (Stonetalon Mountains 40.0, 9.6) until you have 30 Courser Eye for [Jin'Zil's Forest Magic]." when quest 1058 is active and quest 1058 is not complete
  label: cp60_late_book0094
  goto "Stonetalon Mountains" 40 9.6 radius=20 optional
  complete 1058 objective=3

step "KILL Fey Dragon / Wily Fey Dragon around (Stonetalon Mountains 39.8, 13.8) until you have 1 Fey Dragon Scale for [Jin'Zil's Forest Magic]." when quest 1058 is active and quest 1058 is not complete
  label: cp60_late_book0095
  goto "Stonetalon Mountains" 39.8 13.8 radius=20 optional
  complete 1058 objective=4

step "Complete Cenarius' Legacy" when quest 1087 is active and quest 1087 is not complete
  label: cp60_late_grouped_book0114
  goto "Stonetalon Mountains" 36.5 12.7 radius=20 optional when quest 1087 is active and quest 1087 is not complete
  complete 1087 objective=1 when quest 1087 is active and quest 1087 is not complete
  > KILL 4 Son of Cenarius
  complete 1087 objective=2 when quest 1087 is active and quest 1087 is not complete
  > KILL 4 Daughter of Cenarius
  complete 1087 objective=3 when quest 1087 is active and quest 1087 is not complete
  > KILL 4 Cenarion Botanist
  goto "Stonetalon Mountains" 36.4 13.2 radius=20 optional when quest 1087 is active and quest 1087 is not complete
  goto "Stonetalon Mountains" 36 13.4 radius=20 optional when quest 1087 is active and quest 1087 is not complete

step "TURN IN [Cenarius' Legacy] to Braelyn Firehand." when (quest 1087 is active) and quest 1087 is complete
  label: cp60_cenarius_late_turn
  goto "Stonetalon Mountains" 45.9 60.4 radius=20 optional
  turnin 1087

step "TURN IN [Jin'Zil's Forest Magic] to Witch Doctor Jin'Zil." when (quest 1058 is active) and quest 1058 is complete
  label: cp60_jinzil_late_turn
  goto "Stonetalon Mountains" 74.9 97.8 radius=20 optional
  turnin 1058
  note: Jin'Zil is below ground in Malaka'jin; use the cave entrance.

step "FLY Crossroads  to  Ratchet (51.5, 30.3)."
  label: book0129
  goto "The Barrens" 51.5 30.3 radius=20 optional
  fly "Ratchet"

step "TURN IN [Deepmoss Spider Eggs] to Mebok Mizzyrix." when (quest 1069 is active) and quest 1069 is complete
  label: book0130
  goto "The Barrens" 62.4 37.6 radius=20 optional
  turnin 1069

step "TURN IN [Further Instructions] to Sputtervalve." when quest 1094 is active
  label: book0131
  goto "The Barrens" 63 37.2 radius=20 optional
  turnin 1094

step "ACCEPT [Further Instructions] from Sputtervalve. [carry to Ziz Fizziks  -  Chapter 12]" when quest 1095 is not completed and quest 1095 is not active and quest 1094 is completed
  label: book0132
  goto "The Barrens" 63 37.2 radius=20 optional
  accept 1095

step "TURN IN [Chen's Empty Keg] to Brewmaster Drohn" when (quest 822 is active) and quest 822 is complete
  label: chen3turn
  goto "The Barrens" 62.3 38.4 radius=20 optional
  turnin 822

step "ACCEPT [The Guns of Northwatch] from Captain Thalo'thas Brightsun." when quest 891 is not completed and quest 891 is not active
  label: book0133
  goto "The Barrens" 62.3 39 radius=20 optional
  accept 891

step "Complete The Guns of Northwatch" when (quest 891 is active)
  label: grouped_book0134
  goto "The Barrens" 61.8 54.7 radius=20 optional when quest 891 is active
  complete 891 objective=1 when quest 891 is active
  > KILL 1 Captain Fairmount
  complete 891 objective=2 when quest 891 is active
  > KILL Theramore Marine / Theramore Preserver / Captain Fairmount until you have 10 Theramore Medal
  complete 891 objective=3 when quest 891 is active
  > KILL 1 Cannoneer Whessan
  complete 891 objective=4 when quest 891 is active
  > KILL 1 Cannoneer Smythe
  goto "The Barrens" 61.6 54.5 radius=20 optional when quest 891 is active
  goto "The Barrens" 60.4 54.8 radius=20 optional when quest 891 is active
  goto "The Barrens" 63.2 56.6 radius=20 optional when quest 891 is active
  note: SKIP [Free From the Hold]: long Northwatch escort; accept manually only if desired.

step "ESCORT Gilthares Firebough through Northwatch and along the road to Ratchet; wait for credit" when quest 898 is active
  label: gilthares
  optional
  goto "The Barrens" 62 55 radius=20 optional
  complete 898

step "TURN IN [Free From the Hold] to Captain Thalo'thas Brightsun." when (quest 898 is active and quest 898 is complete) and quest 898 is complete
  label: book0139
  goto "The Barrens" 62.3 39 radius=20 optional
  turnin 898

step "TURN IN [The Guns of Northwatch] to Captain Thalo'thas Brightsun." when (quest 891 is active) and quest 891 is complete
  label: book0140
  goto "The Barrens" 62.3 39 radius=20 optional
  turnin 891

step "TURN IN [Miner's Fortune] to Wharfmaster Dizzywig if completed during the second Sludge Fen circuit." when quest 896 is active and quest 896 is complete
  label: cp59_miner_late_turn
  goto "The Barrens" 63.4 38.5 radius=20 optional
  turnin 896

step "FLY Ratchet  to  the Crossroads (63.1, 37.2)."
  label: book0141
  goto "The Barrens" 63.1 37.2 radius=20 optional
  fly "Crossroads"
]])
