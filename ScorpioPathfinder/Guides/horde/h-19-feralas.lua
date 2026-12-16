ScorpioPathfinder.LoadBundled([[
format 2
names
  item 5945 "Deadmire's Tooth"
  quest 3444 "The Stone Circle"
  quest 3380 "The Sunken Temple"
  quest 5762 "Hemet Nesingwary Jr."
  quest 1106 "Martek the Exiled"
  quest 1178 "Goblin Sponsorship"
  quest 1111 "Wharfmaster Dizzywig"
  quest 1175 "A Bump in the Road"
  quest 1176 "Load Lightening"
  quest 1110 "Rocket Car Parts"
  quest 1105 "Hardened Shells"
  quest 1104 "Salt Flat Venom"
  item 5877 "Cracked Silithid Carapace"
  quest 1148 "Parts of the Swarm"
  quest 1147 "The Swarm Grows"
  quest 1146 "The Swarm Grows"
  quest 1205 "Deadmire"
  quest 3762 "Assisting Arch Druid Runetotem"
  quest 3761 "Un'Goro Soil"
  quest 2981 "A Threat in Feralas"
  quest 1086 "The Flying Machine Airport"
  quest 97538 "Pigments for Paints"
  zone 1443 "Desolace"
  zone 1445 "Dustwallow Marsh"
  zone 1441 "Thousand Needles"
  zone 1444 "Feralas"
  zone 1446 "Tanaris"
  quest 97530 "Dunemaul Dues"
  quest 82 "Noxious Lair Investigation"
  quest 3161 "Gahz'ridian"
  quest 2605 "The Thirsty Goblin"
  quest 2606 "In Good Taste"
  quest 2641 "Sprinkle's Secret Ingredient"
  zone 1456 "Thunder Bluff"
  quest 1112 "Parts for Kravel"
  quest 1114 "Delivery to the Gnomes"
  quest 1115 "The Rumormonger"
  quest 1137 "News for Fizzle"
  quest 1183 "Goblin Sponsorship"
  quest 1186 "The Eighteenth Pilot"
  quest 1187 "Razzeric's Tweaking"
  quest 1188 "Safety First"
  quest 1190 "Keeping Pace"
  quest 1194 "Rizzle's Schematics"
  quest 1373 "Ongeku"
  quest 2766 "Find OOX-22/FE!"
  quest 2767 "Rescue OOX-22/FE!"
  quest 2822 "The Mark of Quality"
  quest 2862 "War on the Woodpaw"
  quest 2863 "Alpha Strike"
  quest 2902 "Woodpaw Investigation"
  quest 2903 "The Battle Plans"
  quest 2973 "A New Cloak's Sheen"
  quest 2974 "A Grim Discovery"
  quest 2975 "The Ogres of Feralas"
  quest 2976 "A Grim Discovery"
  quest 2978 "The Gordunni Scroll"
  quest 2979 "Dark Ceremony"
  quest 2980 "The Ogres of Feralas"
  quest 2987 "Gordunni Cobalt"
  quest 3002 "The Gordunni Orb"
  quest 3121 "A Strange Request"
  quest 3122 "Return to Witch Doctor Uzer'i"
  quest 3123 "Testing the Vessel"
  quest 3128 "Natural Materials"
  quest 3520 "Screecher Spirits"
  quest 7003 "Zapped Giants"
  quest 7721 "Fuel for the Zapping"
  quest 7730 "Zukk'ash Infestation"
  quest 7731 "Stinglasher"
  quest 7732 "Zukk'ash Report"
  quest 7734 "Improved Quality"
  quest 7738 "Perfect Yeti Hide"
  quest 95033 "On the Other Side"
  quest 1276 "The Black Shield"
  quest 1136 "Frostmaw"
  item 5862 "Seaforium Booster"
  item 8705 "OOX-22/FE Distress Beacon"
  item 18972 "Perfect Yeti Hide"
  quest 91737 "Remote Contact"

guide h-19-feralas
title: Chapter 19: Feralas (44-48)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 44-48
version: 19
next: h-20-hinterlands-searing-gorge

step "TURN IN [The Swarm Grows] to Moktar Krin on the northwestern edge of the Shimmering Flats." when quest 1146 is active
  label: cp70_swarm_moktar_turn
  goto "Thousand Needles" 67.6 63.9 radius=20 optional
  turnin 1146
  note: From Gadgetzan travel north into the Flats, then follow the western edge to Moktar's camp.

step "ACCEPT [The Swarm Grows] from Moktar Krin." when quest 1146 is completed and quest 1147 is not active and quest 1147 is not completed
  label: cp70_swarm_hunt_accept
  goto "Thousand Needles" 67.6 63.9 radius=20 optional
  accept 1147

step "Complete [The Swarm Grows] and obtain the quest-starting carapace at Rustmaul Dig Site." when (quest 1147 is active and quest 1147 is not complete) or (quest 1147 is active and quest 1148 is not active and quest 1148 is not completed and item 5877 < 1)
  label: cp70_swarm_hunt
  goto "Thousand Needles" 71.7 83.3 radius=20 optional
  goto "Thousand Needles" 67.9 88.3 radius=20 optional
  goto "Thousand Needles" 66.22 86.18 radius=20 optional
  complete 1147 objective=1 when quest 1147 is active
  > Kill 5 Silithid Searchers.
  complete 1147 objective=2 when quest 1147 is active
  > Kill 5 Silithid Hive Drones.
  complete 1147 objective=3 when quest 1147 is active
  > Kill 5 Silithid Invaders.
  collect 5877 count=1 when quest 1148 is not active and quest 1148 is not completed
  > Collect a Cracked Silithid Carapace.
  note: Pull the Invaders from the cave mouth; Hive Drones call for help at low health. Avoid the rare Ravager.

step "Open the Cracked Silithid Carapace and ACCEPT [Parts of the Swarm]." when quest 1148 is not active and quest 1148 is not completed and item 5877 >= 1
  label: cp70_swarm_parts_accept
  use 5877
  accept 1148

step "Collect the required silithid parts at Rustmaul Dig Site." when quest 1148 is active and quest 1148 is not complete
  label: cp70_swarm_parts_collect
  goto "Thousand Needles" 67.9 88.3 radius=20 optional
  collect 5855 count=1 for=1148
  > Collect 1 Silithid Heart.
  collect 5854 count=5 for=1148
  > Collect 5 Silithid Talons.
  collect 5853 count=3 for=1148
  > Collect 3 Silithid Carapaces.

step "TURN IN [The Swarm Grows] to Moktar Krin on the northwestern edge of the Flats." when quest 1147 is active and quest 1147 is complete
  label: cp70_swarm_hunt_turn
  turnin 1147
  note: Carry Parts of the Swarm to Korran during the Chapter 20 flight stop.

step "GO TO North from Gadgetzan into the Shimmering Flats to the Mirage Raceway (Thousand Needles 79.0, 77.0)."
  label: book0001
  goto "Thousand Needles" 79 77 radius=20

step "ACCEPT [Salt Flat Venom] from Fizzle Brassbolts." when quest 1104 is not completed and quest 1104 is not active and level >= 28
  label: cp28_later_book0059
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  accept 1104

step "ACCEPT [Hardened Shells] from Wizzle Brassbolts." when quest 1105 is not completed and quest 1105 is not active and level >= 28
  label: cp28_later_book0060
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  accept 1105

step "ACCEPT [Rocket Car Parts] from Kravel Koalbeard." when quest 1110 is not completed and quest 1110 is not active and level >= 28
  label: cp28_later_book0061
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  accept 1110

step "ACCEPT [Hemet Nesingwary Jr.] from Kravel Koalbeard." when quest 5762 is not completed and quest 5762 is not active and level >= 28
  label: cp28_later_spf10_5762_accept
  goto "Thousand Needles" 77.79 77.27 radius=20 optional
  accept 5762

step "ACCEPT [Load Lightening] from Pozzik." when quest 1176 is not completed and quest 1176 is not active and level >= 29
  label: cp28_later_book0062
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  accept 1176

step "ACCEPT [A Bump in the Road] from Trackmaster Zherin." when quest 1175 is not completed and quest 1175 is not active and level >= 28
  label: cp28_later_book0074
  goto "Thousand Needles" 81.6 78 radius=20 optional
  accept 1175

step "Salt Flat Venom and nearby quests" when (quest 1104 is active) or (quest 1105 is active) or (quest 1110 is active) or (quest 1176 is active)
  label: cp28_later_grouped_book0064
  goto "Thousand Needles" 74.7 56.4 radius=35 optional when quest 1104 is active
  complete 1104 when quest 1104 is active
  > KILL Scorpid Reaver until you have 6 Salty Scorpid Venom
  goto "Thousand Needles" 74.7 56.4 radius=35 optional when quest 1105 is active
  complete 1105 when quest 1105 is active
  > KILL Sparkleshell Tortoise until you have 9 Hardened Tortoise Shell
  goto "Thousand Needles" 74.7 56.4 radius=35 optional when quest 1110 is active
  complete 1110 when quest 1110 is active
  > LOOT 30 Rocket Car Parts from Rocket Car Rubble / Rocket Car Rubble / Rocket Car Rubble
  goto "Thousand Needles" 80.7 59.5 radius=20 optional when quest 1176 is active
  complete 1176 when quest 1176 is active
  > KILL Salt Flats Vulture / Salt Flats Scavenger until you have 10 Hollow Vulture Bone

step "Shimmering Flats basilisks" when (quest 1175 is active)
  label: cp28_later_flats_basilisks
  goto "Thousand Needles" 77.6 64.9 radius=45 optional when quest 1175 is active
  complete 1175 objective="Saltstone Basilisk" when quest 1175 is active
  > Kill 10 Saltstone Basilisks
  goto "Thousand Needles" 81.9 66.2 radius=45 optional when quest 1175 is active
  complete 1175 objective="Saltstone Crystalhide" when quest 1175 is active
  > Kill 10 Saltstone Crystalhides
  goto "Thousand Needles" 80.6 81.2 radius=45 optional when quest 1175 is active
  complete 1175 objective="Saltstone Gazer" when quest 1175 is active
  > Kill 6 Saltstone Gazers
  note: Avoid the higher-level gazers if unsafe; carry the quest for a later visit.
  note: If the targets are unsafe, use the full Chapter 12 recovery circuit or the later Chapter 19 visit.

step "TURN IN [Salt Flat Venom] to Fizzle Brassbolts." when (quest 1104 is active) and quest 1104 is complete
  label: cp28_later_book0068
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  turnin 1104

step "TURN IN [Hardened Shells] to Wizzle Brassbolts." when (quest 1105 is active) and quest 1105 is complete
  label: cp28_later_book0070
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  turnin 1105

step "ACCEPT [Martek the Exiled] from Fizzle Brassbolts. [carry to Martek, Badlands]" when quest 1104 is completed and quest 1105 is completed and quest 1106 is not completed and quest 1106 is not active and level >= 26
  label: cp28_later_book0069
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  accept 1106

step "TURN IN [Rocket Car Parts] to Kravel Koalbeard." when (quest 1110 is active) and quest 1110 is complete
  label: cp28_later_book0071
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  turnin 1110

step "ACCEPT [Wharfmaster Dizzywig] from Kravel Koalbeard" when quest 1110 is completed and quest 1111 is not completed and quest 1111 is not active and level >= 30
  label: cp28_later_book0063
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  accept 1111

step "TURN IN [Load Lightening] to Pozzik." when (quest 1176 is active) and quest 1176 is complete
  label: cp28_later_book0072
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  turnin 1176

step "ACCEPT [Goblin Sponsorship] from Pozzik" when quest 1176 is completed and quest 1178 is not completed and quest 1178 is not active and level >= 29
  label: cp28_later_book0073
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  accept 1178

step "TURN IN [A Bump in the Road] to Trackmaster Zherin." when quest 1175 is active and quest 1175 is complete
  label: cp28_later_book0078
  goto "Thousand Needles" 81.6 78 radius=20 optional
  turnin 1175

step "TURN IN [Goblin Sponsorship] to Pozzik. [IF CARRIED]" when quest 1183 is active
  label: book0002
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  turnin 1183

step "ACCEPT [The Eighteenth Pilot] from Pozzik." when quest 1186 is not completed and quest 1186 is not active and quest 1183 is completed
  label: book0003
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  accept 1186

step "TURN IN [The Eighteenth Pilot] to Razzeric." when quest 1186 is active
  label: book0004
  goto "Thousand Needles" 80.3 76.1 radius=20 optional
  turnin 1186

step "ACCEPT [Razzeric's Tweaking] from Razzeric." when quest 1187 is not completed and quest 1187 is not active and quest 1186 is completed
  label: book0005
  goto "Thousand Needles" 80.3 76.1 radius=20 optional
  accept 1187

step "TURN IN [News for Fizzle] to Fizzle Brassbolts. [IF CARRIED]" when quest 1137 is active
  label: book0006
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  turnin 1137

step "ACCEPT [Keeping Pace] from Pozzik." when quest 1190 is not completed and quest 1190 is not active and quest 1137 is completed
  label: book0007
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  accept 1190

step "TURN IN [Parts for Kravel] to Kravel Koalbeard. [IF CARRIED]" when quest 1112 is active
  label: book0008
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  turnin 1112

step "ACCEPT [Delivery to the Gnomes] from Kravel Koalbeard." when quest 1114 is not completed and quest 1114 is not active and quest 1112 is completed
  label: book0009
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  accept 1114

step "TURN IN [Delivery to the Gnomes] to Fizzle Brassbolts." when quest 1114 is active
  label: book0010
  goto "Thousand Needles" 78.1 77.1 radius=20 optional
  turnin 1114

step "ACCEPT [The Rumormonger] from Kravel Koalbeard. [carry to Krazek, Booty Bay  -  Chapter 24]" when quest 1115 is not completed and quest 1115 is not active and quest 1114 is completed
  label: book0011
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  accept 1115

step "TALK to Zamek near Mirage Raceway to distract Rizzle. Follow him until Rizzle leaves; then interact with the unguarded plans." when quest 1190 is active
  label: zamek
  goto "Thousand Needles" 80 77 radius=20 optional

step "TURN IN [Keeping Pace] at Rizzle's Unguarded Plans." when quest 1190 is active
  label: book0015
  goto "Thousand Needles" 77.2 77.4 radius=20 optional
  turnin 1190

step "ACCEPT [Rizzle's Schematics] from Rizzle's Unguarded Plans." when quest 1194 is not completed and quest 1194 is not active and quest 1190 is completed
  label: book0016
  goto "Thousand Needles" 77.2 77.4 radius=20 optional
  accept 1194

step "TURN IN [Rizzle's Schematics] to Pozzik." when quest 1194 is active
  label: book0017
  goto "Thousand Needles" 80.2 75.9 radius=20 optional
  turnin 1194

step "GO TO West along the Needles to Freewind Post (Thousand Needles 45.0, 49.1)." when (quest 1187 is active and quest 1187 is not complete) or (game is forever and level >= 42 and quest 1205 is active and quest 1205 is not complete)
  label: book0018
  goto "Thousand Needles" 45 49.1 radius=20

step "Fly from Freewind Post to Brackenwall Village." when (quest 1187 is active and quest 1187 is not complete) or (game is forever and level >= 42 and quest 1205 is active and quest 1205 is not complete)
  label: wreck19
  fly "Brackenwall Village"

step "Open the Gizmorium Shipping Crate at Beezil's Wreck for the Seaforium Booster." when quest 1187 is active and quest 1187 is not complete
  label: book0012
  goto "Dustwallow Marsh" 54.1 55.8 radius=20 optional
  collect 5862 count=1 for=1187

step "KILL Deadmire in the central marsh and loot Deadmire's Tooth." when game is forever and level >= 42 and zone is "Dustwallow Marsh" and quest 1205 is active and quest 1205 is not complete
  label: cp102_deadmire_hunt
  goto "Dustwallow Marsh" 50.2 52.7 radius=20 optional
  collect 5945 count=1 for=1205
  complete 1205 when item 5945 >= 1
  note: Level 45 normal crocolisk. Search along the central marsh waterline; pull nearby normal mobs separately.

step "Return to Brackenwall and fly to Freewind Post." when zone is "Dustwallow Marsh" and (quest 1187 is active or (game is forever and quest 1205 is active))
  label: race19
  goto "Dustwallow Marsh" 35.6 31.8 radius=20 optional
  fly "Freewind Post"

step "RETURN to Mirage Raceway from Freewind Post after retrieving the Booster." when quest 1187 is active and quest 1187 is complete and zone is "Thousand Needles"
  label: flatreturn
  goto "Thousand Needles" 80.3 76.1 radius=20

step "TURN IN [Razzeric's Tweaking] to Razzeric." when quest 1187 is active
  label: book0013
  goto "Thousand Needles" 80.3 76.1 radius=20 optional
  turnin 1187

step "ACCEPT [Safety First] from Razzeric. [carry to Shreev, Gadgetzan  -  Chapter 21]" when quest 1188 is not completed and quest 1188 is not active and quest 1187 is completed
  label: book0014
  goto "Thousand Needles" 80.3 76.1 radius=20 optional
  accept 1188

step "TRAVEL west to Freewind Post, then fly to Thunder Bluff."
  label: book0019
  goto "Thousand Needles" 45 49.1 radius=20 optional
  fly "Thunder Bluff"

step "ACCEPT [A Donation of Silk] from Rumstag Proudstrider. [IF YOU HAVE 60 SILK CLOTH]"
  label: book0020
  goto "Thunder Bluff" 43 42.7 radius=20
  optional

step "TURN IN [A Donation of Silk] to Rumstag Proudstrider. [IF YOU HAVE 60 SILK CLOTH]"
  label: book0021
  goto "Thunder Bluff" 43 42.7 radius=20
  optional

step "ACCEPT [A Donation of Mageweave] from Rumstag Proudstrider. [IF YOU HAVE 60 MAGEWEAVE]"
  label: book0022
  goto "Thunder Bluff" 43 42.7 radius=20
  optional

step "TURN IN [A Donation of Mageweave] to Rumstag Proudstrider. [IF YOU HAVE 60 MAGEWEAVE]"
  label: book0023
  goto "Thunder Bluff" 43 42.7 radius=20
  optional

step "TURN IN [The Black Shield] to Mosarn. [IF CARRIED]" when quest 1276 is active
  label: book0024
  goto "Thunder Bluff" 54 80.8 radius=20 optional
  turnin 1276

step "TURN IN [The Flying Machine Airport] to Apothecary Zamah." when quest 1086 is active
  label: spf19_1086_turnin
  goto "Thunder Bluff" 22.81 20.89 radius=20 optional
  turnin 1086
  > Inside the cave.

step "TURN IN [Pigments for Paints] to Tah Winterhoof." when game is forever and quest 97538 is complete
  label: spf19_97538_turnin
  goto "Thunder Bluff" 54.14 47.00 radius=20 optional
  turnin 97538

step "TURN IN [Frostmaw] to Melor Stonehoof. [IF COMPLETED]" when quest 1136 is active and quest 1136 is complete
  label: book0025
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  turnin 1136

step "TURN IN [Deadmire] to Melor Stonehoof." when quest 1205 is active and quest 1205 is complete
  label: cp67_deadmire_turnin
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  turnin 1205

step "ACCEPT [Remote Contact] from Magatha Grimtotem." when game is forever and level >= 44 and quest 91737 is not active and quest 91737 is not completed and quest 3517 is not active and quest 3517 is not completed
  label: get91737
  goto "Thunder Bluff" 69.9 30.9 radius=20 optional
  accept 91737
  note: Take this introduction to Jediga if offered. Skip if you already have another Remote Contact.

step "ACCEPT [Assisting Arch Druid Runetotem] from Innkeeper Pala if offered." when quest 3762 is not active and quest 3762 is not completed and quest 3761 is not active and quest 3761 is not completed
  label: cp66_pala
  optional
  note: Innkeeper Pala is at the Thunder Bluff inn.
  accept 3762

step "TURN IN [Assisting Arch Druid Runetotem] to Hamuul on Elder Rise." when quest 3762 is active
  label: cp66_hamuul
  goto "Thunder Bluff" 78.6 28.5 radius=20 optional
  turnin 3762

step "ACCEPT [Un'Goro Soil] from Hamuul if offered; collect soil during the later crater expedition." when quest 3761 is not active and quest 3761 is not completed
  label: cp66_soil_accept
  optional
  goto "Thunder Bluff" 78.6 28.5 radius=20 optional
  accept 3761

step "IF Ongeku is active, fly to Shadowprey Village from Thunder Bluff and visit Uthek; follow the offered Gelkis storyline, completing solo-safe stages and deferring elite stages. Then fly or travel to Camp Mojache." when quest 1373 is active
  label: gelkisFlight
  goto "Desolace" 23 78 radius=20

step "TURN IN [Ongeku] to Uthek the Wise" when quest 1373 is active
  label: gelkisTurn
  goto "Desolace" 36.2 79.2 radius=20 optional
  turnin 1373

step "Fly from Shadowprey to Freewind Post." when zone is "Desolace"
  label: shadow19
  goto "Desolace" 21.6 74 radius=20 optional
  fly "Freewind Post"

step "FLY to Freewind Post from Thunder Bluff, or from Shadowprey if you completed the Gelkis detour." when zone is "Thunder Bluff"
  label: book0026
  goto "Thunder Bluff" 47 49.8 radius=20 optional
  fly "Freewind Post"

step "GO TO North-west through the Shimmering Flats and Thousand Needles, then west into Feralas to Camp Mojache (75.0, 44.0)."
  label: book0027
  goto "Feralas" 75 44 radius=20

step "TAKE FP Shyn, Camp Mojache (75.4, 44.3)."
  label: book0028
  goto "Feralas" 75.4 44.3 radius=20 optional
  taxi "Camp Mojache"

step "SET HEARTH Make Camp Mojache your home (74.8, 45.1). [innkeeper  -  field-check]"
  label: book0029
  goto "Feralas" 74.8 45.1 radius=20
  hearth set="Camp Mojache"
  note: SKIP [Lost for Words] while solo. Namida Grimtotem is a group target.

step "ACCEPT [War on the Woodpaw] from Hadoken Swiftstrider." when quest 2862 is not completed and quest 2862 is not active and level >= 39
  label: book0030
  goto "Feralas" 74.9 42.5 radius=20 optional
  accept 2862

step "TURN IN [A Threat in Feralas] to Rok Orhan before accepting The Ogres of Feralas." when quest 2981 is active
  label: cp63_feralas_turn
  goto "Feralas" 75.8 43.6 radius=20 optional
  turnin 2981

step "ACCEPT [The Ogres of Feralas] from Rok Orhan." when quest 2975 is not completed and quest 2975 is not active
  label: book0031
  goto "Feralas" 75.8 43.6 radius=20 optional
  accept 2975

step "ACCEPT [Gordunni Cobalt] from Orwin Gizzmick." when quest 2987 is not completed and quest 2987 is not active
  label: book0032
  goto "Feralas" 75.7 44.3 radius=20 optional
  accept 2987

step "ACCEPT [A New Cloak's Sheen] from Krueg Skullsplitter." when quest 2973 is not completed and quest 2973 is not active
  label: book0033
  goto "Feralas" 75.9 42.7 radius=20 optional
  accept 2973

step "ACCEPT [The Mark of Quality] from Jangdor Swiftstrider." when quest 2822 is not completed and quest 2822 is not active
  label: book0034
  goto "Feralas" 74.4 42.9 radius=20 optional
  accept 2822

step "TURN IN [On the Other Side] to Witch Doctor Uzer'i." when game is forever and quest 95033 is active
  label: spf19_95033_turnin
  goto "Feralas" 74.4 43.4 radius=20 optional
  turnin 95033
  note: Carried from Riverglades (Chapter 16a).

step "ACCEPT [A Strange Request] from Witch Doctor Uzer'i. [carry to Neeru Fireblade, Orgrimmar]" when quest 3121 is not completed and quest 3121 is not active
  label: book0036
  goto "Feralas" 74.4 43.4 radius=20 optional
  accept 3121

step "Fly to Orgrimmar with Uzer'i's request before starting the Feralas circuit." when quest 3121 is active and zone is "Feralas"
  label: cp91_vessel_org
  goto "Feralas" 75.4 44.3 radius=20
  fly "Orgrimmar"

step "TURN IN [A Strange Request] to Neeru Fireblade." when quest 3121 is active
  label: cp91_vessel_request
  goto "Orgrimmar" 49.5 50.6 radius=20
  turnin 3121

step "ACCEPT [Return to Witch Doctor Uzer'i] from Neeru Fireblade." when quest 3121 is completed and quest 3122 is not active and quest 3122 is not completed
  label: cp91_vessel_return_accept
  goto "Orgrimmar" 49.5 50.6 radius=20
  accept 3122

step "Fly back to Camp Mojache with Neeru's reply." when zone is "Orgrimmar" and quest 3122 is active
  label: cp91_vessel_mojache
  goto "Orgrimmar" 45.1 63.9 radius=20
  fly "Camp Mojache"

step "TURN IN [Return to Witch Doctor Uzer'i] to Witch Doctor Uzer'i." when quest 3122 is active
  label: cp91_vessel_return
  goto "Feralas" 74.4 43.4 radius=20
  turnin 3122

step "ACCEPT [Testing the Vessel] from Witch Doctor Uzer'i; save the vessel for the Hinterlands owlbeasts." when quest 3122 is completed and quest 3123 is not active and quest 3123 is not completed
  label: cp91_vessel_accept
  goto "Feralas" 74.4 43.4 radius=20
  accept 3123

step "ACCEPT [Natural Materials] from Witch Doctor Uzer'i." when quest 3122 is completed and quest 3128 is not active and quest 3128 is not completed
  label: cp91_materials_accept
  goto "Feralas" 74.4 43.4 radius=20
  accept 3128
  note: Keep any Natural Materials dropped during the Feralas and Hinterlands circuits.

step "War on the Woodpaw and nearby quests" when (quest 2862 is active) or (quest 2975 is active)
  label: grouped_book0037
  goto "Feralas" 72.5 37.7 radius=20 optional when quest 2862 is active
  complete 2862 when quest 2862 is active
  > KILL Woodpaw Mongrel / Woodpaw Trapper / Woodpaw Brute until you have 10 Woodpaw Gnoll Mane
  goto "Feralas" 76.1 30.7 radius=20 optional when quest 2975 is active
  complete 2975 objective=1 when quest 2975 is active
  > KILL 10 Gordunni Ogre.
  complete 2975 objective=2 when quest 2975 is active
  > KILL 10 Gordunni Ogre Mage.
  complete 2975 objective=3 when quest 2975 is active
  > KILL 5 Gordunni Brute.

step "USE Orwin's Shovel at blue cobalt patches in Gordunni Outpost for 12 Gordunni Cobalt." when quest 2987 is active
  label: book0041
  goto "Feralas" 75 30 radius=20 optional
  use 9466
  collect 9463 count=12 for=2987
  complete 2987

step "SEARCH the ground in Gordunni Outpost near the northern cave for the Gordunni Scroll; loot it or obtain it from ogres, then use it to start the quest." when quest 2978 is not completed and quest 2978 is not active and item 9370 < 1 and level >= 38
  label: book0051
  goto "Feralas" 76 30 radius=20 optional
  collect 9370 count=1

step "ACCEPT [The Gordunni Scroll] by right-clicking Gordunni Scroll in your bags. [IF THE GORDUNNI SCROLL DROPPED]" when quest 2978 is not completed and quest 2978 is not active and item 9370 >= 1 and level >= 38
  label: book0046
  use 9370
  accept 2978

step "KILL Sprite Darter / Captured Sprite Darter around (68.0, 47.5) until you have 10 Iridescent Sprite Darter Wing for [A New Cloak's Sheen]." when quest 2973 is active
  label: book0042
  goto "Feralas" 68 47.5 radius=20 optional
  complete 2973
  > KILL Sprite Darter / Captured Sprite Darter until you have 10 Iridescent Sprite Darter Wing

step "KILL Feral Scar Yeti / Enraged Feral Scar / Hulking Feral Scar around (54.6, 56.7) until you have 10 Thick Yeti Hide for [The Mark of Quality]." when quest 2822 is active
  label: book0044
  goto "Feralas" 54.6 56.7 radius=20 optional
  complete 2822
  > KILL Feral Scar Yeti / Enraged Feral Scar / Hulking Feral Scar until you have 10 Thick Yeti Hide

step "KILL Vale Screechers or Rogue Vale Screechers, use Yeh'kinya's Bramble on corpses, then speak with 3 spirits." when quest 3520 is active
  label: book0045
  goto "Feralas" 55.7 47 radius=20 optional
  use 10699
  complete 3520 objective=1
  > Speak with 3 summoned spirits.
  note: Use the bramble on the corpse before looting.

step "If desired, check for the OOX-22/FE Distress Beacon while already at Feral Scar." when quest 2766 is not active and quest 2766 is not completed and item 8705 < 1
  label: book1380
  optional
  goto "Feralas" 55.9 58.8 radius=20 optional
  collect 8705 count=1
  note: Use natural drops first; skip extra farming if the beacon has not dropped.

step "ACCEPT [Find OOX-22/FE!] by right-clicking OOX-22/FE Distress Beacon in your bags. [WHEN THE BEACON DROPS]" when (quest 2766 is not completed and quest 2766 is not active) and item 8705 >= 1
  label: book0048
  use 8705
  accept 2766

step "TURN IN [Find OOX-22/FE!] to Homing Robot OOX-22/FE." when quest 2766 is active
  label: book0049
  goto "Feralas" 53.4 55.7 radius=20 optional
  turnin 2766
  note: SKIP [Rescue OOX-22/FE!]: mechanical chicken escort.

step "TURN IN [War on the Woodpaw] to Hadoken Swiftstrider." when (quest 2862 is active) and quest 2862 is complete
  label: book0052
  goto "Feralas" 74.9 42.5 radius=20 optional
  turnin 2862

step "TURN IN [The Ogres of Feralas] to Rok Orhan." when (quest 2975 is active) and quest 2975 is complete
  label: book0054
  goto "Feralas" 75.8 43.6 radius=20 optional
  turnin 2975

step "TURN IN [The Gordunni Scroll] to Rok Orhan. [IF ACCEPTED]" when quest 2978 is active
  label: book0058
  goto "Feralas" 75.8 43.6 radius=20 optional
  turnin 2978

step "ACCEPT [The Ogres of Feralas] from Rok Orhan." when quest 2980 is not completed and quest 2980 is not active and quest 2975 is completed
  label: book0055
  goto "Feralas" 75.8 43.6 radius=20 optional
  accept 2980

step "ACCEPT [Dark Ceremony] from Rok Orhan." when quest 2979 is not completed and quest 2979 is not active and quest 2978 is completed
  label: book0059
  goto "Feralas" 75.8 43.6 radius=20 optional
  accept 2979

step "TURN IN [Gordunni Cobalt] to Orwin Gizzmick." when quest 2987 is active
  label: book0056
  goto "Feralas" 75.7 44.3 radius=20 optional
  turnin 2987

step "TURN IN [A New Cloak's Sheen] to Krueg Skullsplitter." when (quest 2973 is active) and quest 2973 is complete
  label: book0057
  goto "Feralas" 75.9 42.7 radius=20 optional
  turnin 2973

step "ACCEPT [A Grim Discovery] from Krueg Skullsplitter." when quest 2974 is not completed and quest 2974 is not active and quest 2973 is completed
  label: book0060
  goto "Feralas" 75.9 42.7 radius=20 optional
  accept 2974

step "TURN IN [The Mark of Quality] to Jangdor Swiftstrider." when (quest 2822 is active) and quest 2822 is complete
  label: book0061
  goto "Feralas" 74.4 42.9 radius=20 optional
  turnin 2822

step "ACCEPT [Improved Quality] from Jangdor Swiftstrider." when quest 7734 is not completed and quest 7734 is not active and quest 2822 is completed
  label: book0062
  goto "Feralas" 74.4 42.9 radius=20 optional
  accept 7734

step "ACCEPT [Alpha Strike] immediately before riding directly to the Woodpaw Alphas; timed quest." when quest 2863 is not completed and quest 2863 is not active and quest 2862 is completed
  label: book0053
  goto "Feralas" 74.9 42.5 radius=20 optional
  accept 2863

step "KILL 5 Woodpaw Alpha around (71.9, 55.7) for [Alpha Strike]." when quest 2863 is active
  label: book0063
  goto "Feralas" 71.9 55.7 radius=20 optional
  complete 2863
  > KILL 5 Woodpaw Alpha

step "TURN IN [Alpha Strike] to Hadoken Swiftstrider." when (quest 2863 is active) and quest 2863 is complete
  label: book0070
  goto "Feralas" 74.9 42.5 radius=20 optional
  turnin 2863

step "ACCEPT [Woodpaw Investigation] from Hadoken Swiftstrider." when quest 2902 is not completed and quest 2902 is not active and quest 2863 is completed
  label: book0071
  goto "Feralas" 74.9 42.5 radius=20 optional
  accept 2902

step "TURN IN [Woodpaw Investigation] at Woodpaw Battle Map." when quest 2902 is active
  label: book0072
  goto "Feralas" 71.6 55.9 radius=20 optional
  turnin 2902

step "ACCEPT [The Battle Plans] from Woodpaw Battle Map." when quest 2903 is not completed and quest 2903 is not active and quest 2902 is completed
  label: book0073
  goto "Feralas" 71.6 55.9 radius=20 optional
  accept 2903

step "TURN IN [The Battle Plans] to Hadoken Swiftstrider." when quest 2903 is active
  label: book0074
  goto "Feralas" 74.9 42.5 radius=20 optional
  turnin 2903

step "ACCEPT [Zukk'ash Infestation] from Hadoken Swiftstrider." when quest 7730 is not completed and quest 7730 is not active and quest 2903 is completed and level >= 39
  label: book0075
  goto "Feralas" 74.9 42.5 radius=20 optional
  accept 7730

step "ACCEPT [Stinglasher] from Hadoken Swiftstrider." when quest 7731 is not completed and quest 7731 is not active and quest 2903 is completed and level >= 39
  label: book0076
  goto "Feralas" 74.9 42.5 radius=20 optional
  accept 7731

step "Zukk'ash Infestation and nearby quests" when (quest 7730 is active) or (quest 7731 is active)
  label: grouped_book0077
  goto "Feralas" 76.6 60.1 radius=20 optional when quest 7730 is active
  complete 7730 when quest 7730 is active
  > KILL Zukk'ash Worker / Zukk'ash Tunneler / Zukk'ash Wasp until you have 20 Zukk'ash Carapace
  goto "Feralas" 75.6 60.9 radius=20 optional when quest 7731 is active
  complete 7731 when quest 7731 is active
  > KILL Stinglasher until you have 1 Stinglasher's Glands

step "TURN IN [Zukk'ash Infestation] to Hadoken Swiftstrider." when (quest 7730 is active) and quest 7730 is complete
  label: book0079
  goto "Feralas" 74.9 42.5 radius=20 optional
  turnin 7730

step "TURN IN [Stinglasher] to Hadoken Swiftstrider." when (quest 7731 is active) and quest 7731 is complete
  label: book0080
  goto "Feralas" 74.9 42.5 radius=20 optional
  turnin 7731

step "ACCEPT [Zukk'ash Report] from Hadoken Swiftstrider. [carry to Zilzibin Drumlore, Orgrimmar]" when quest 7732 is not completed and quest 7732 is not active and quest 7730 is completed and quest 7731 is completed and level >= 39
  label: book0035
  goto "Feralas" 74.9 42.5 radius=20 optional
  accept 7732

step "The Ogres of Feralas and nearby quests" when (quest 2980 is active) or (quest 2979 is active)
  label: grouped_book0064
  goto "Feralas" 60.3 69.2 radius=20 optional when quest 2980 is active
  complete 2980 objective=1 when quest 2980 is active
  > KILL 10 Gordunni Shaman.
  complete 2980 objective=2 when quest 2980 is active
  > KILL 10 Gordunni Warlock.
  complete 2980 objective=3 when quest 2980 is active
  > KILL 5 Gordunni Mauler.
  goto "Feralas" 59.3 68 radius=20 optional when quest 2980 is active
  goto "Feralas" 58.9 65.4 radius=20 optional when quest 2980 is active
  goto "Feralas" 60.3 69.2 radius=20 optional when quest 2979 is active
  complete 2979 when quest 2979 is active
  > KILL Gordunni Mage-Lords or eligible ogre casters for Gordunni Orb during the southern ogre sweep

step "LOOT a Hippogryph Egg from nests in the Frayfeather Highlands and retain it for the Gadgetzan Egg-O-Matic."
  label: 1306.a
  goto "Feralas" 56 76 radius=20 optional

step "KILL Grimtotem Raider / Grimtotem Naturalist / Grimtotem Shaman around (67.1, 47.0) until you have 20 Grimtotem Horn for [A Grim Discovery]." when quest 2974 is active
  label: book0067
  goto "Feralas" 67.1 47 radius=20 optional
  complete 2974
  > KILL Grimtotem Raider / Grimtotem Naturalist / Grimtotem Shaman until you have 20 Grimtotem Horn

step "KILL Ferocious Rage Scar / Elder Rage Scar / Rage Scar Yeti around (53.6, 31.9) until you have 10 Rage Scar Yeti Hide for [Improved Quality]." when quest 7734 is active
  label: book0068
  goto "Feralas" 53.6 31.9 radius=20 optional
  complete 7734
  > KILL Ferocious Rage Scar / Elder Rage Scar / Rage Scar Yeti until you have 10 Rage Scar Yeti Hide

step "Check for a Perfect Yeti Hide after the required Rage Scar hunt; extra hunting is optional." when (quest 7738 is not completed) and quest 7738 is not active and item 18972 < 1
  label: yetiDrop
  optional
  goto "Feralas" 53.6 31.9 radius=20 optional
  collect 18972 count=1

step "ACCEPT [Perfect Yeti Hide] from Perfect Yeti Hide" when (quest 7738 is not completed and quest 7738 is not active) and item 18972 >= 1 and level >= 40
  label: yetiAccept
  use 18972
  use 18972
  accept 7738

step "TURN IN [The Ogres of Feralas] to Rok Orhan." when (quest 2980 is active) and quest 2980 is complete
  label: book0081
  goto "Feralas" 75.8 43.6 radius=20 optional
  turnin 2980

step "TURN IN [Dark Ceremony] to Rok Orhan." when (quest 2979 is active) and quest 2979 is complete
  label: book0084
  goto "Feralas" 75.8 43.6 radius=20 optional
  turnin 2979

step "ACCEPT [The Gordunni Orb] from Rok Orhan. [carry to Uthel'nay, Orgrimmar]" when quest 3002 is not completed and quest 3002 is not active and quest 2979 is completed
  label: book0085
  goto "Feralas" 75.8 43.6 radius=20 optional
  accept 3002

step "TURN IN [A Grim Discovery] to Krueg Skullsplitter." when (quest 2974 is active) and quest 2974 is complete
  label: book0082
  goto "Feralas" 75.9 42.7 radius=20 optional
  turnin 2974

step "ACCEPT [A Grim Discovery] from Krueg Skullsplitter. [carry to Belgrom Rockmaul, Orgrimmar]" when quest 2976 is not completed and quest 2976 is not active and quest 2974 is completed
  label: book0083
  goto "Feralas" 75.9 42.7 radius=20 optional
  accept 2976

step "TURN IN [Improved Quality] to Jangdor Swiftstrider." when (quest 7734 is active) and quest 7734 is complete
  label: book0086
  goto "Feralas" 74.4 42.9 radius=20 optional
  turnin 7734

step "TURN IN [Perfect Yeti Hide] to Jangdor Swiftstrider" when quest 7738 is active
  label: yetiTurn
  goto "Feralas" 74.4 42.9 radius=20 optional
  turnin 7738

step "ACCEPT [Zapped Giants] from Zorbin Fandazzle." when quest 7003 is not completed and quest 7003 is not active and level >= 45
  label: book0087
  goto "Feralas" 44.8 43.4 radius=20 optional
  accept 7003

step "ACCEPT [Fuel for the Zapping] from Zorbin Fandazzle." when quest 7721 is not completed and quest 7721 is not active and level >= 45
  label: book0088
  goto "Feralas" 44.8 43.4 radius=20 optional
  accept 7721

step "USE Zorbin's Ultra-Shrinker on Feralas giants for 15 Miniaturization Residue, [Zapped Giants] (40.9, 25.6)." when quest 7003 is active
  label: book0089
  goto "Feralas" 40.9 25.6 radius=20 optional
  use 18904
  complete 7003
  > USE Zorbin's Ultra-Shrinker on Feralas giants for 15 Miniaturization Residue, [Zapped Giants] (49.0, 30.0)

step "KILL Sea Spray / Sea Elemental around (47.0, 52.3) until you have 10 Water Elemental Core for [Fuel for the Zapping]." when quest 7721 is active
  label: book0090
  goto "Feralas" 47 52.3 radius=20 optional
  complete 7721
  > KILL Sea Spray / Sea Elemental until you have 10 Water Elemental Core

step "TURN IN [Zapped Giants] to Zorbin Fandazzle." when (quest 7003 is active) and quest 7003 is complete
  label: book0091
  goto "Feralas" 44.8 43.4 radius=20 optional
  turnin 7003

step "TURN IN [Fuel for the Zapping] to Zorbin Fandazzle." when (quest 7721 is active) and quest 7721 is complete
  label: book0092
  goto "Feralas" 44.8 43.4 radius=20 optional
  turnin 7721

step "HEARTH to Camp Mojache after the coastal giant and elemental quests so the next chapter begins at the flight master."
  label: campReturn
  hearth

step "ACCEPT [The Sunken Temple] from Witch Doctor Uzer'i; this is a courier quest only." when game is forever and zone is "Feralas" and level >= 46 and quest 3380 is not active and quest 3380 is not completed and quest 3444 is not active and quest 3444 is not completed
  label: cp101_feralas_referral
  goto "Feralas" 74.4 43.4 radius=20 optional
  accept 3380

step "Fly to Gadgetzan to deliver completed Feralas errands and unlock Sprinkle's Hinterlands quest before crossing the ocean." when (quest 1188 is active or (quest 3520 is active and quest 3520 is complete) or (game is forever and quest 97530 is active and quest 97530 is complete) or (level >= 43 and ((quest 82 is active and quest 82 is not complete) or (quest 82 is not completed and quest 992 is completed) or quest 3161 is not completed)) or (level >= 44 and (quest 2605 is not completed or (quest 2605 is completed and quest 2641 is not completed and quest 2641 is not active))))
  label: cp88_tanaris_flight
  goto "Feralas" 75.4 44.3 radius=20 optional
  fly "Gadgetzan"

step "TURN IN [Safety First] to Shreev." when quest 1188 is active
  label: cp88_safety_turn
  goto "Tanaris" 51 27.2 radius=20 optional
  turnin 1188

step "TURN IN [Screecher Spirits] to Yeh'kinya at Steamwheedle Port." when quest 3520 is active and quest 3520 is complete
  label: cp88_screecher_turn
  goto "Tanaris" 67 22.4 radius=20 optional
  turnin 3520

step "TURN IN [Dunemaul Dues] to Security Chief Bilgewhizzle at Steamwheedle Port." when game is forever and quest 97530 is active and quest 97530 is complete
  label: cp88_dues_turn
  goto "Tanaris" 67.06 23.89 radius=20 optional
  turnin 97530

step "ACCEPT [Noxious Lair Investigation] from Senior Surveyor Fizzledowser." when level >= 43 and quest 82 is not completed and quest 82 is not active and quest 992 is completed
  label: cp89_early_book0061
  goto "Tanaris" 50.2 27.5 radius=20 optional
  accept 82

step "KILL Centipaar Wasp around (33.6, 44.6) until you have 5 Centipaar Insect Parts for [Noxious Lair Investigation]." when level >= 43 and quest 82 is active and quest 82 is not complete
  label: cp89_early_book0062
  goto "Tanaris" 33.6 44.6 radius=20 optional
  complete 82
  > KILL Centipaar Wasp until you have 5 Centipaar Insect Parts.
  note: Choose level-47 Wasps on the outer edge; avoid the higher-level Stingers and Swarmers.

step "TURN IN [The Sunken Temple] to Marvon Rivetseeker at the Broken Pillar." when game is forever and zone is "Tanaris" and quest 3380 is active
  label: cp101_early_referral_turn
  goto "Tanaris" 52.7 45.9 radius=20 optional
  turnin 3380

step "ACCEPT [The Stone Circle] from Marvon Rivetseeker." when game is forever and zone is "Tanaris" and level >= 46 and quest 3380 is completed and quest 3444 is not active and quest 3444 is not completed
  label: cp101_early_stone_accept
  goto "Tanaris" 52.7 45.9 radius=20 optional
  accept 3444

step "ACCEPT [Gahz'ridian] from Marvon Rivetseeker." when level >= 43 and (quest 3161 is not completed and quest 3161 is not active)
  label: cp89_early_book0022
  goto "Tanaris" 52.7 45.9 radius=20 optional
  accept 3161

step "LOOT 30 Gahz'ridian Ornament from Gahz'ridian around (45.6, 66.8) for [Gahz'ridian]." when level >= 43 and quest 3161 is active and quest 3161 is not complete
  label: cp89_early_book0067
  goto "Tanaris" 45.6 66.8 radius=20 optional
  complete 3161 objective=1
  > LOOT 30 Gahz'ridian Ornaments from the ground around the ruins.

step "TURN IN [Gahz'ridian] to Marvon Rivetseeker." when (quest 3161 is active) and quest 3161 is complete
  label: cp89_early_book0078
  goto "Tanaris" 52.7 45.9 radius=20 optional
  turnin 3161


step "TURN IN [Noxious Lair Investigation] to Alchemist Pestlezugg." when (quest 82 is active) and quest 82 is complete
  label: cp89_early_book0075
  goto "Tanaris" 50.9 27 radius=20 optional
  turnin 82

step "ACCEPT [The Thirsty Goblin] from Marin Noggenfogger." when level >= 44 and quest 2605 is not active and quest 2605 is not completed
  label: cp88_thirsty_accept
  goto "Tanaris" 51.8 28.7 radius=20 optional
  accept 2605

step "KILL Thistleshrub Dew Collectors for 1 Laden Dew Gland." when level >= 44 and quest 2605 is active and quest 2605 is not complete
  label: cp88_thirsty_obj
  goto "Tanaris" 27.58 67.86 radius=20 optional
  complete 2605
  > LOOT 1 Laden Dew Gland from Thistleshrub Dew Collectors.
  note: Use the northern edge and the lower-level Dew Collectors; avoid Rootshapers.

step "TURN IN [The Thirsty Goblin] to Marin Noggenfogger." when quest 2605 is active and quest 2605 is complete
  label: cp88_thirsty_turn
  goto "Tanaris" 51.8 28.7 radius=20 optional
  turnin 2605

step "ACCEPT [In Good Taste] from Marin Noggenfogger." when quest 2605 is completed and quest 2606 is not active and quest 2606 is not completed
  label: cp88_taste_accept
  goto "Tanaris" 51.8 28.7 radius=20 optional
  accept 2606

step "TURN IN [In Good Taste] to Sprinkle." when quest 2606 is active
  label: cp88_taste_turn
  goto "Tanaris" 51.1 26.9 radius=20 optional
  turnin 2606

step "ACCEPT [Sprinkle's Secret Ingredient] from Sprinkle for the upcoming Hinterlands lake." when quest 2606 is completed and quest 2641 is not active and quest 2641 is not completed
  label: cp88_tragan_accept
  goto "Tanaris" 51.1 26.9 radius=20 optional
  accept 2641

]])

