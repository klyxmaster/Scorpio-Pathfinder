ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 4294 "... and a Batch of Ooze"
  quest 4293 "A Sample of Slime..."
  quest 793 "Broken Alliances"
  quest 782 "Broken Alliances"
  zone 1413 "The Barrens"
  quest 1184 "Parts of the Swarm"
  quest 1148 "Parts of the Swarm"
  quest 3568 "Seeping Corruption"
  quest 566 "WANTED: Baron Vardus"
  quest 508 "Taretha's Gift"
  quest 507 "Lord Aliden Perenolde"
  zone 1416 "Alterac Mountains"
  quest 580 "Whiskey Slim's Lost Grog"
  quest 96989 "Your First Riding Raptor"
  quest 96994 "Your First Riding Wolf"
  item 279913 "Ti'ik's Head"
  quest 98203 "Witch Doctor Ti'ik"
  quest 7841 "Message to the Wildhammer"
  quest 7842 "Another Message to the Wildhammer"
  zone 1435 "Swamp of Sorrows"
  zone 1411 "Durotar"
  zone 1418 "Badlands"
  zone 1424 "Hillsbrad Foothills"
  zone 1425 "Hinterlands"
  zone 1427 "Searing Gorge"
  zone 1444 "Feralas"
  zone 1454 "Orgrimmar"
  zone 1458 "Undercity"
  quest 32 "Rise of the Silithid"
  quest 77 "A Sticky Situation"
  quest 81 "Ripple Delivery"
  quest 232 "Errand for Apothecary Zinge"
  quest 238 "Errand for Apothecary Zinge"
  quest 243 "Into the Field"
  quest 485 "Find OOX-09/HL!"
  quest 626 "Cortello's Riddle"
  quest 649 "Ripple Recovery"
  quest 650 "Ripple Recovery"
  quest 836 "Rescue OOX-09/HL!"
  quest 1164 "To Steal From Thieves"
  quest 1262 "Report to Zor"
  quest 2641 "Sprinkle's Secret Ingredient"
  quest 2742 "Rin'ji is Trapped!"
  quest 2782 "Rin'ji's Secret"
  quest 2932 "Grim Message"
  quest 2933 "Venom Bottles"
  quest 2976 "A Grim Discovery"
  quest 2995 "Lines of Communication"
  quest 3002 "The Gordunni Orb"
  quest 3121 "A Strange Request"
  quest 3122 "Return to Witch Doctor Uzer'i"
  quest 3123 "Testing the Vessel"
  quest 3128 "Natural Materials"
  quest 3441 "Divine Retribution"
  quest 3442 "The Flawless Flame"
  quest 3443 "Forging the Shaft"
  quest 4449 "Caught!"
  quest 4450 "Ledger from Tanaris"
  quest 4451 "The Key to Freedom"
  quest 7541 "Service to the Horde"
  quest 7722 "What the Flux?"
  quest 7723 "Curse These Fat Fingers"
  quest 7724 "Fiery Menace!"
  quest 7727 "Incendosaurs? Whateverosaur is More Like It"
  quest 7728 "STOLEN: Smithing Tuyere and Lookout's Spyglass"
  quest 7729 "JOB OPPORTUNITY: Culling the Competition"
  quest 7732 "Zukk'ash Report"
  quest 7815 "Snapjaws, Mon!"
  quest 7828 "Stalking the Stalkers"
  quest 7829 "Hunt the Savages"
  quest 7830 "Avenging the Fallen"
  quest 7839 "Vilebranch Hooligans"
  quest 7840 "Lard Lost His Lunch"
  quest 7844 "Cannibalistic Cousins"
  quest 8273 "Oran's Gratitude"
  item 8704 "OOX-09/HL Distress Beacon"
  item 9594 "Wildkin Muisek"
  item 11727 "Goodsteel Ledger"
  item 11725 "Solid Crystal Leg Shaft"
  item 11723 "Goodsteel's Balanced Flameberge"
  quest 1418 "Neeka Bloodscar"

guide h-20-hinterlands-searing-gorge
title: Chapter 20: The Hinterlands to Searing Gorge (47-51)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 47-51
version: 18
next: h-21-tanaris-ungoro

step "Fly from Camp Mojache to the Crossroads for Korran's completed delivery." when quest 1148 is active and quest 1148 is complete and zone is not "The Barrens"
  label: cp70_swarm_crossroads
  fly "Crossroads"

step "TURN IN [Parts of the Swarm] to Korran." when quest 1148 is active and quest 1148 is complete
  label: cp70_swarm_parts_turn
  goto "The Barrens" 51.1 29.6 radius=20 optional
  turnin 1148

step "ACCEPT [Parts of the Swarm] from Korran for Belgrom." when zone is "The Barrens" and quest 1148 is completed and quest 1184 is not active and quest 1184 is not completed
  label: cp70_swarm_final_accept
  goto "The Barrens" 51.1 29.6 radius=20 optional
  accept 1184

step "Fly from the Crossroads to Orgrimmar." when zone is "The Barrens"
  label: cp70_swarm_org
  goto "The Barrens" 51.5 30.3 radius=20 optional
  fly "Orgrimmar"

step "FLY Camp Mojache  to  Orgrimmar (Feralas 75.4, 44.3)." when zone is not "Orgrimmar"
  label: book0001
  goto "Feralas" 75.4 44.3 radius=20 optional
  fly "Orgrimmar"

step "TURN IN [Report to Zor] to Zor Lonetree." when quest 1262 is active
  label: book0002
  goto "Orgrimmar" 38.9 38.4 radius=20 optional
  turnin 1262

step "ACCEPT [Service to the Horde] from Zor Lonetree." when quest 7541 is not completed and quest 7541 is not active and quest 1262 is completed
  label: book0003
  goto "Orgrimmar" 38.9 38.4 radius=20 optional
  accept 7541

step "TURN IN [Service to the Horde] to Zor Lonetree." when quest 7541 is active
  label: book0004
  goto "Orgrimmar" 38.9 38.4 radius=20 optional
  turnin 7541

step "ACCEPT [Your First Riding Wolf] from Ogunaro Wolfrunner in the Valley of Honor. [ORC]" when race is orc and level >= 40 and game is forever and quest 96994 is not completed and quest 96994 is not active
  label: forever96994accept
  goto "Orgrimmar" 69.4 12.3 radius=20 optional
  optional
  accept 96994

step "CHOOSE one of the riding wolves in the pen, then TURN IN [Your First Riding Wolf] to Ogunaro Wolfrunner." when game is forever and quest 96994 is active
  label: forever96994turnin
  goto "Orgrimmar" 69.4 12.3 radius=20 optional
  turnin 96994

step "TURN IN [Rise of the Silithid] to Zilzibin Drumlore. [IF CARRIED]" when quest 32 is active
  label: book0005
  goto "Orgrimmar" 56.3 46.7 radius=20 optional
  turnin 32

step "TURN IN [Zukk'ash Report] to Zilzibin Drumlore." when quest 7732 is active
  label: book0006
  goto "Orgrimmar" 56.3 46.7 radius=20 optional
  turnin 7732

step "TURN IN [Parts of the Swarm] to Belgrom Rockmaul during the existing Valley of Honor visit." when quest 1184 is active and quest 1184 is complete
  label: cp70_swarm_final_turn
  goto "Orgrimmar" 75.2 34.2 radius=20 optional
  turnin 1184

step "TURN IN [A Grim Discovery] to Belgrom Rockmaul." when quest 2976 is active
  label: book0007
  goto "Orgrimmar" 75.2 34.2 radius=20 optional
  turnin 2976

step "TURN IN [The Gordunni Orb] to Uthel'nay." when quest 3002 is active
  label: book0008
  goto "Orgrimmar" 39.2 86.3 radius=20 optional
  turnin 3002

step "TURN IN [A Strange Request] to Neeru Fireblade." when quest 3121 is active
  label: book0009
  goto "Orgrimmar" 49.5 50.6 radius=20 optional
  turnin 3121

step "ACCEPT [Return to Witch Doctor Uzer'i] from Neeru Fireblade. [carry back to Uzer'i  -  Chapter 21]" when quest 3122 is not completed and quest 3122 is not active and quest 3121 is completed
  label: book0010
  goto "Orgrimmar" 49.5 50.6 radius=20 optional
  accept 3122

step "Set your hearthstone at the Orgrimmar inn." when quest 3122 is active
  label: inn20
  hearth set="Orgrimmar"

step "Fly to Camp Mojache for the vessel chain." when quest 3122 is active
  label: vesselFlight
  goto "Orgrimmar" 45.1 63.9 radius=20 optional
  fly "Camp Mojache"

step "TURN IN [Return to Witch Doctor Uzer'i] to Witch Doctor Uzer'i" when quest 3122 is active
  label: vesselReturn
  goto "Feralas" 74.4 43.4 radius=20 optional
  turnin 3122

step "ACCEPT [Testing the Vessel] from Witch Doctor Uzer'i" when quest 3122 is completed and quest 3123 is not completed and quest 3123 is not active
  label: vesselStart
  goto "Feralas" 74.4 43.4 radius=20 optional
  accept 3123

step "ACCEPT [Natural Materials] from Witch Doctor Uzer'i" when quest 3122 is completed and quest 3128 is not completed and quest 3128 is not active
  label: materialStart
  goto "Feralas" 74.4 43.4 radius=20 optional
  accept 3128

step "HEARTH to Orgrimmar for the zeppelin after picking up the Feralas quests." when zone is "Feralas"
  label: vesselHearth
  hearth

step "ACCEPT [A Donation of Mageweave] from Rashona Straglash. [IF YOU HAVE 60 MAGEWEAVE]"
  label: book0011
  goto "Orgrimmar" 63.6 51.2 radius=20 optional

step "TURN IN [A Donation of Mageweave] to Rashona Straglash. [IF YOU HAVE 60 MAGEWEAVE]"
  label: book0012
  goto "Orgrimmar" 63.6 51.2 radius=20 optional

step "ACCEPT [A Donation of Mageweave] from Vehena. [Darkspear donation  -  IF YOU HAVE 60 MAGEWEAVE]"
  label: book0013
  goto "Orgrimmar" 37.7 87.9 radius=20 optional

step "TURN IN [A Donation of Mageweave] to Vehena. [IF YOU HAVE 60 MAGEWEAVE]"
  label: book0014
  goto "Orgrimmar" 37.7 87.9 radius=20 optional

step "ACCEPT [Ripple Recovery] from Dran Droffers." when quest 649 is not completed and quest 649 is not active
  label: book0015
  goto "Orgrimmar" 59.5 36.6 radius=20 optional
  accept 649

step "TURN IN [Ripple Recovery] to Malton Droffers." when quest 649 is active
  label: book0016
  goto "Orgrimmar" 59.6 36.9 radius=20 optional
  turnin 649

step "ACCEPT [Ripple Recovery] from Malton Droffers. [carry to Gilveradin Sunchaser, Hinterlands]" when quest 650 is not completed and quest 650 is not active and quest 649 is completed
  label: book0017
  goto "Orgrimmar" 59.6 36.9 radius=20 optional
  accept 650

step "ACCEPT [Your First Riding Raptor] from Zjolnir at Sen'jin Village before taking the zeppelin. [TROLL]" when race is troll and level >= 40 and game is forever and quest 96989 is not completed and quest 96989 is not active
  label: forever96989accept
  goto "Durotar" 55.2 75.6 radius=20 optional
  optional
  accept 96989

step "CHOOSE your riding raptor, then TURN IN [Your First Riding Raptor] to Zjolnir." when game is forever and quest 96989 is active
  label: forever96989turnin
  goto "Durotar" 55.2 75.6 radius=20 optional
  turnin 96989

step "ZEPPELIN Durotar zeppelin tower  to  Undercity (Durotar 50.6, 12.6). [tower location approximate]"
  label: book0018
  goto "Durotar" 50.6 12.6 radius=20

step "Stay on board to Tirisfal Glades."
  label: land20
  enter "Tirisfal Glades"

step "TURN IN [To Steal From Thieves] to Genavie Callow. [IF COMPLETED]" when quest 1164 is active and quest 1164 is complete
  label: book0019
  goto "Undercity" 63.8 49.5 radius=20 optional
  turnin 1164

step "ACCEPT [A Donation of Silk] from Ralston Farnsley. [IF YOU HAVE 60 SILK CLOTH]"
  label: book0020
  goto "Undercity" 71.7 29.2 radius=20 optional

step "TURN IN [A Donation of Silk] to Ralston Farnsley. [IF YOU HAVE 60 SILK CLOTH]"
  label: book0021
  goto "Undercity" 71.7 29.2 radius=20 optional

step "ACCEPT [A Donation of Mageweave] from Ralston Farnsley. [IF YOU HAVE 60 MAGEWEAVE]"
  label: book0022
  goto "Undercity" 71.7 29.2 radius=20 optional

step "TURN IN [A Donation of Mageweave] to Ralston Farnsley. [IF YOU HAVE 60 MAGEWEAVE]"
  label: book0023
  goto "Undercity" 71.7 29.2 radius=20 optional

step "ACCEPT [Lines of Communication] from Oran Snakewrithe." when quest 2995 is not completed and quest 2995 is not active
  label: book0024
  goto "Undercity" 73.1 32.8 radius=20 optional
  accept 2995

step "ACCEPT [Errand for Apothecary Zinge] from Apothecary Zinge." when quest 232 is not completed and quest 232 is not active
  label: book0025
  goto "Undercity" 50.1 68 radius=20 optional
  accept 232

step "TURN IN [Errand for Apothecary Zinge] to Alessandro Luca." when quest 232 is active
  label: book0026
  goto "Undercity" 58.6 54.7 radius=20 optional
  turnin 232

step "ACCEPT [Errand for Apothecary Zinge] from Alessandro Luca." when quest 238 is not completed and quest 238 is not active and quest 232 is completed
  label: book0027
  goto "Undercity" 58.6 54.7 radius=20 optional
  accept 238

step "TURN IN [Errand for Apothecary Zinge] to Apothecary Zinge." when quest 238 is active
  label: book0028
  goto "Undercity" 50.1 68 radius=20 optional
  turnin 238

step "ACCEPT [Into the Field] from Apothecary Zinge. [carry to Chief Engineer Bilgewhizzle, Gadgetzan  -  Chapter 21]" when quest 243 is not completed and quest 243 is not active and quest 238 is completed
  label: book0029
  goto "Undercity" 50.1 68 radius=20 optional
  accept 243

step "ACCEPT [A Sample of Slime...] from Chemist Fuely in the Apothecarium if offered." when level >= 48 and quest 4293 is not active and quest 4293 is not completed
  label: cp71_felwood_accept
  goto "Undercity" 47.85 73.48 radius=20 optional
  optional
  accept 4293
  note: Carry into Chapter 22; sample conversion is random, so keep spare raw samples.

step "ACCEPT [... and a Batch of Ooze] from Chemist Fuely at the same stop if offered." when level >= 48 and quest 4294 is not active and quest 4294 is not completed
  label: cp71_ungoro_accept
  goto "Undercity" 47.85 73.48 radius=20 optional
  optional
  accept 4294
  note: Carry into Chapter 21.

step "ACCEPT [Seeping Corruption] from Chemist Cuely in the Apothecarium; carry the vial box to Azshara." when level >= 48 and quest 3568 is not active and quest 3568 is not completed
  label: cp69_seeping_accept
  optional
  accept 3568

step "FLY Undercity  to  Tarren Mill (Undercity 63.3, 48.6)."
  label: book0030
  goto "Undercity" 63.3 48.6 radius=20 optional
  fly "Tarren Mill"

step "ACCEPT [Lord Aliden Perenolde] from Krusk in Tarren Mill." when quest 506 is completed and quest 507 is not active and quest 507 is not completed
  label: cp68_aliden_accept
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  optional
  accept 507

step "ACCEPT [WANTED: Baron Vardus] from the wanted poster in Tarren Mill if offered." when quest 566 is not active and quest 566 is not completed
  label: cp68_vardus_accept
  optional
  accept 566

step "Ride north past the Ruins of Alterac to the Syndicate camp on Strahnbrad's northwestern ridge; defeat Lord Aliden Perenolde." when quest 507 is active and quest 507 is not complete
  label: cp68_aliden_kill
  goto "Alterac Mountains" 39.3 14.6 radius=20 optional
  complete 507

step "TURN IN [Lord Aliden Perenolde] to Elysa beside the camp." when quest 507 is active and quest 507 is complete
  label: cp68_aliden_turnin
  goto "Alterac Mountains" 39.3 14.6 radius=20 optional
  turnin 507

step "ACCEPT [Taretha's Gift] from Elysa." when quest 507 is completed and quest 508 is not active and quest 508 is not completed
  label: cp68_taretha_accept
  goto "Alterac Mountains" 39.3 14.6 radius=20 optional
  optional
  accept 508

step "Hunt Baron Vardus among the Syndicate camps east of Aliden's camp; collect his head." when quest 566 is active and quest 566 is not complete
  label: cp68_vardus_kill
  goto "Alterac Mountains" 53.7 20.4 radius=20 optional
  collect 3626 count=1 for=566
  note: Vardus can be at other nearby Syndicate camps; check the Uplands if absent.

step "TURN IN [Taretha's Gift] to Krusk in Tarren Mill." when quest 508 is active and quest 508 is complete
  label: cp68_taretha_turnin
  goto "Hillsbrad Foothills" 63.2 20.7 radius=20 optional
  turnin 508

step "TURN IN [WANTED: Baron Vardus] to High Executor Darthalia in Tarren Mill." when quest 566 is active and quest 566 is complete
  label: cp68_vardus_turnin
  turnin 566

step "TURN IN [Ripple Recovery] to Gilveradin Sunchaser." when quest 650 is active
  label: book0041
  goto "Hinterlands" 26.7 48.6 radius=20 optional
  turnin 650

step "ACCEPT [A Sticky Situation] from Gilveradin Sunchaser." when quest 77 is not completed and quest 77 is not active and quest 650 is completed
  label: book0042
  goto "Hinterlands" 26.7 48.6 radius=20 optional
  accept 77

step "TRAVEL east through the Hinterlands from Tarren Mill to Revantusk Village; collect flight path and local quests."
  label: book0031
  goto "Hinterlands" 79 80 radius=20

step "TAKE FP Gorkas, Revantusk Village (81.7, 81.9)."
  label: book0032
  goto "Hinterlands" 81.7 81.9 radius=20 optional
  taxi "Revantusk Village"

step "ACCEPT [Message to the Wildhammer] from Otho Moji'ko." when quest 7841 is not completed and quest 7841 is not active
  label: spf20_7841_accept
  goto "Hinterlands" 79.40 79.09 radius=20 optional
  accept 7841
  > Inside the building.

step "ACCEPT [Stalking the Stalkers] from Huntsman Markhor." when quest 7828 is not completed and quest 7828 is not active
  label: book0033
  goto "Hinterlands" 79.2 79.5 radius=20 optional
  accept 7828

step "ACCEPT [Hunt the Savages] from Huntsman Markhor." when quest 7829 is not completed and quest 7829 is not active
  label: book0034
  goto "Hinterlands" 79.2 79.5 radius=20 optional
  accept 7829

step "ACCEPT [Avenging the Fallen] from Huntsman Markhor." when quest 7830 is not completed and quest 7830 is not active
  label: book0035
  goto "Hinterlands" 79.2 79.5 radius=20 optional
  accept 7830

step "ACCEPT [Vilebranch Hooligans] from Smith Slagtree." when quest 7839 is not completed and quest 7839 is not active
  label: book0036
  goto "Hinterlands" 77.5 80.4 radius=20 optional
  accept 7839

step "ACCEPT [Cannibalistic Cousins] from Mystic Yayo'jin." when quest 7844 is not completed and quest 7844 is not active
  label: book0037
  goto "Hinterlands" 78.8 78.2 radius=20 optional
  accept 7844

step "ACCEPT [Lard Lost His Lunch] from Lard." when quest 7840 is not completed and quest 7840 is not active
  label: book0038
  goto "Hinterlands" 78.1 81.4 radius=20 optional
  accept 7840

step "ACCEPT [Snapjaws, Mon!] from Katoom the Angler." when quest 7815 is not completed and quest 7815 is not active
  label: book0039
  goto "Hinterlands" 80.3 81.5 radius=20 optional
  accept 7815

step "ACCEPT [Witch Doctor Ti'ik] from Qujo." when game is forever and quest 98203 is not completed and quest 98203 is not active
  label: forever98203accept
  goto "Hinterlands" 77.8 78.0 radius=20 optional
  accept 98203

step "KILL 15 Saltwater Snapjaw around (77.8, 69.4) for [Snapjaws, Mon!]." when quest 7815 is active
  label: book0046
  goto "Hinterlands" 77.8 69.4 radius=20 optional
  complete 7815
  > KILL 15 Saltwater Snapjaw

step "Collect washed-up bottles along the northern shoreline for Whiskey Slim's Lost Grog." when quest 580 is active and quest 580 is not complete
  label: cp64_grog_collect
  goto "Hinterlands" 81.9 52.9 radius=20 optional
  collect 3900 count=12 for=580
  > Collect 12 bottles of Pupellyverbos Port along the waterline from 77.7, 62.6 to 81.7, 49.3.
  note: Follow the beach north from the Snapjaw hunting area. Carry the bottles to Booty Bay in Chapter 24.

step "INTERACT with Lard's Picnic Basket on the island; defeat the three summoned trolls and loot Lard's Lunch." when quest 7840 is active
  label: book0047
  goto "Hinterlands" 84.4 41 radius=20 optional
  complete 7840 when quest 7840 is active

step "TURN IN [Cortello's Riddle] to submerged treasure beneath the waterfall" when quest 626 is active
  label: cortello626turn
  goto "Hinterlands" 80.8 46.8 radius=20 optional
  turnin 626

step "Vilebranch Hooligans and nearby quests" when (quest 7839 is active) or (quest 7844 is active)
  label: grouped_book0049
  goto "Hinterlands" 70 48.8 radius=20 optional when quest 7839 is active
  complete 7839 when quest 7839 is active
  > LOOT 1 Slagtree's Lost Tools from Slagtree's Lost Tools
  goto "Hinterlands" 69.4 46.7 radius=20 optional when quest 7844 is active
  complete 7844 objective=1 when quest 7844 is active
  complete 7844 objective=2 when quest 7844 is active
  note: KILL 30 Vilebranch Scalper; KILL 15 Vilebranch Soothsayer.
  goto "Hinterlands" 69.1 46.9 radius=20 optional when quest 7844 is active

step "KILL 15 Silvermane Stalker around (68.0, 53.4) for [Stalking the Stalkers]." when quest 7828 is active
  label: book0044
  goto "Hinterlands" 68 53.4 radius=20 optional
  complete 7828 objective=1

step "Complete the Savage Owlbeast and Wildkin Muisek objectives together." when (quest 7829 is active) or (quest 3123 is active)
  label: book0048
  goto "Hinterlands" 65.6 57.8 radius=20 optional
  > Kill 20 Savage Owlbeasts for Hunt the Savages.
  complete 7829 when quest 7829 is active
  > Use the Wildkin Muisek Vessel on dead owlbeasts and collect 10 Wildkin Muisek.
  use 9618 when quest 3123 is active
  collect 9594 count=10 for=3123 when quest 3123 is active
  note: Save Natural Materials drops too.

step "KILL Razorbeak Skylord around (63.8, 51.9) until you have 1 Skylord Plume for [Avenging the Fallen]." when quest 7830 is active
  label: book0052
  goto "Hinterlands" 63.8 51.9 radius=20 optional
  complete 7830
  > KILL Razorbeak Skylord until you have 1 Skylord Plume
  note: Keep Long Elegant Feathers for Another Message to the Wildhammer.

step "LOOT 10 Hinterlands Honey Ripple from Horde Supply Crates at Skulk Rock." when quest 77 is active
  label: book0053
  goto "Hinterlands" 58.2 41.8 radius=20 optional
  complete 77
  > LOOT 10 Hinterlands Honey Ripple from Horde Supply Crates at Skulk Rock

step "KILL 15 Silvermane Howler around (50.7, 58.8) for [Stalking the Stalkers]." when quest 7828 is active
  label: book0045
  goto "Hinterlands" 50.7 58.8 radius=20 optional
  complete 7828 objective=2

step "ACCEPT [Venom Bottles] from Venom Bottle. [Venom Bottle  -  on the ground in the Witherbark camps]" when quest 2933 is not completed and quest 2933 is not active
  label: book0043
  goto "Hinterlands" 23.5 58.8 radius=20 optional
  accept 2933

step "KILL Witch Doctor Ti'ik and LOOT Ti'ik's Head for [Witch Doctor Ti'ik]." when game is forever and quest 98203 is active and item 279913 < 1
  label: forever98203complete
  goto "Hinterlands" 24.9 65.7 radius=20 optional
  collect 279913 count=1 for=98203
  note: Single spawn at 24.9 65.7, south of the Witherbark camps. Check the target frame before pulling.

step "KILL Witherbark trolls for 20 skulls, use Nimboya's Pike to combine them, then plant the pike inside the Witherbark village. Carry to Nimboya in Grom'gol on the next Stranglethorn visit." when quest 2932 is active
  label: grimMessage
  goto "Hinterlands" 31 58 radius=20 optional
  complete 2932

step "LOOT Violet Tragan underwater at the lake near the Witherbark villages for Sprinkle's Secret Ingredient; keep for Gadgetzan." when quest 2641 is active
  label: violetTragan
  goto "Hinterlands" 40 59 radius=20 optional
  complete 2641
  > LOOT Violet Tragan underwater at the lake near the Witherbark villages for Sprinkle's Secret Ingredient; keep for Gadgetzan

step "ACCEPT [Find OOX-09/HL!] by right-clicking OOX-09/HL Distress Beacon in your bags. [WHEN THE BEACON DROPS]" when (quest 485 is not completed and quest 485 is not active) and item 8704 >= 1
  label: book0058
  use 8704
  accept 485

step "TURN IN [Find OOX-09/HL!] to Homing Robot OOX-09/HL." when quest 485 is active
  label: book0059
  goto "Hinterlands" 49.4 37.7 radius=20 optional
  turnin 485

step "SKIP [Rescue OOX-09/HL!] on the solo route. Chicken escort." when quest 485 is completed and quest 836 is not completed and quest 836 is not active
  label: book0060
  goto "Hinterlands" 49.4 37.7 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "KILL 15 Highvale Scout for [Message to the Wildhammer]." when quest 7841 is active and quest 7841 is not complete
  label: spf20_7841_obj1
  goto "Hinterlands" 32.20 50.60 radius=20 optional
  complete 7841 objective=1

step "KILL 15 Highvale Outrunner for [Message to the Wildhammer]." when quest 7841 is active and quest 7841 is not complete
  label: spf20_7841_obj2
  goto "Hinterlands" 32.20 51.00 radius=20 optional
  complete 7841 objective=2

step "KILL 15 Highvale Ranger for [Message to the Wildhammer]." when quest 7841 is active and quest 7841 is not complete
  label: spf20_7841_obj3
  goto "Hinterlands" 32.40 50.40 radius=20 optional
  complete 7841 objective=3

step "KILL 15 Highvale Marksman for [Message to the Wildhammer]." when quest 7841 is active and quest 7841 is not complete
  label: spf20_7841_obj4
  goto "Hinterlands" 31.74 49.40 radius=20 optional
  complete 7841 objective=4

step "SKIP [Rin'ji is Trapped!] on the solo route. Escort through the lodge." when quest 2742 is not completed and quest 2742 is not active
  label: book0040
  goto "Hinterlands" 30.7 46.9 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "Complete Lines of Communication" when (quest 2995 is active)
  label: grouped_book0054
  goto "Hinterlands" 32 46.8 radius=20 optional when quest 2995 is active
  complete 2995 objective=1 when quest 2995 is active
  complete 2995 objective=2 when quest 2995 is active
  complete 2995 objective=3 when quest 2995 is active
  note: USE Burn the Highvale Records (32.0, 46.8); USE Burn the Highvale Notes (29.6, 48.7); USE Burn the Highvale Report (28.6, 46.0).
  goto "Hinterlands" 29.6 48.7 radius=20 optional when quest 2995 is active
  goto "Hinterlands" 28.6 46 radius=20 optional when quest 2995 is active

step "TURN IN [A Sticky Situation] to Gilveradin Sunchaser. [on the way out  -  Gilveradin Sunchaser]" when (quest 77 is active) and quest 77 is complete
  label: book0069
  goto "Hinterlands" 26.7 48.6 radius=20 optional
  turnin 77

step "ACCEPT [Ripple Delivery] from Gilveradin Sunchaser. [carry to Dran Droffers, Orgrimmar]" when quest 81 is not completed and quest 81 is not active and quest 77 is completed
  label: book0070
  goto "Hinterlands" 26.7 48.6 radius=20 optional
  accept 81

step "TURN IN [Rin'ji is Trapped!] at Rin'ji's Secret (tablet on the coastal island)." when (quest 2742 is active and quest 2742 is complete) and quest 2742 is complete
  label: book0068
  goto "Hinterlands" 86.3 59 radius=20 optional
  turnin 2742

step "ACCEPT [Rin'ji's Secret] from Rin'ji's Secret. [IF Rin'ji's Secret was found]" when (quest 2782 is not completed and quest 2782 is not active) and quest 2742 is completed
  label: book0071
  goto "Hinterlands" 86.3 59 radius=20 optional
  accept 2782

step "TURN IN [Stalking the Stalkers] to Huntsman Markhor." when (quest 7828 is active) and quest 7828 is complete
  label: book0061
  goto "Hinterlands" 79.2 79.5 radius=20 optional
  turnin 7828

step "TURN IN [Hunt the Savages] to Huntsman Markhor." when (quest 7829 is active) and quest 7829 is complete
  label: book0062
  goto "Hinterlands" 79.2 79.5 radius=20 optional
  turnin 7829

step "TURN IN [Avenging the Fallen] to Huntsman Markhor." when (quest 7830 is active) and quest 7830 is complete
  label: book0063
  goto "Hinterlands" 79.2 79.5 radius=20 optional
  turnin 7830

step "TURN IN [Witch Doctor Ti'ik] to Qujo." when game is forever and quest 98203 is active and quest 98203 is complete
  label: forever98203turnin
  goto "Hinterlands" 77.8 78.0 radius=20 optional
  turnin 98203

step "TURN IN [Message to the Wildhammer] to Otho Moji'ko." when (quest 7841 is active) and quest 7841 is complete
  label: spf20_7841_turnin
  goto "Hinterlands" 79.40 79.08 radius=20 optional
  turnin 7841
  > Inside the building.
  note: SKIP Another Message to the Wildhammer (7842) unless you already carry 10 Long Elegant Feathers; collect feathers from Razorbeak Skylords during the earlier hunting circuit.

step "ACCEPT [Another Message to the Wildhammer] from Otho Moji'ko." when quest 7842 is not completed and quest 7842 is not active and item 4589 >= 10 and quest 7841 is completed
  label: spf20_7842_accept
  goto "Hinterlands" 79.40 79.08 radius=20 optional
  accept 7842
  > Inside the building.
  note: Needs 10 Long Elegant Feathers already in your bags (Razorbeak Skylords, Feralas hippogryphs or the Auction House). Without them the step stays hidden.

step "TURN IN [Another Message to the Wildhammer] to Otho Moji'ko." when quest 7842 is active
  label: spf20_7842_turnin
  goto "Hinterlands" 79.40 79.08 radius=20 optional
  turnin 7842
  > Inside the building.

step "TURN IN [Vilebranch Hooligans] to Smith Slagtree." when (quest 7839 is active) and quest 7839 is complete
  label: book0064
  goto "Hinterlands" 77.5 80.4 radius=20 optional
  turnin 7839

step "TURN IN [Cannibalistic Cousins] to Mystic Yayo'jin." when (quest 7844 is active) and quest 7844 is complete
  label: book0065
  goto "Hinterlands" 78.8 78.2 radius=20 optional
  turnin 7844

step "TURN IN [Lard Lost His Lunch] to Lard." when (quest 7840 is active) and quest 7840 is complete
  label: book0066
  goto "Hinterlands" 78.1 81.4 radius=20 optional
  turnin 7840

step "TURN IN [Snapjaws, Mon!] to Katoom the Angler." when (quest 7815 is active) and quest 7815 is complete
  label: book0067
  goto "Hinterlands" 80.3 81.5 radius=20 optional
  turnin 7815

step "FLY Revantusk Village to Tarren Mill after all coastal turn-ins."
  label: book0072
  goto "Hinterlands" 81.7 81.9 radius=20 optional
  fly "Tarren Mill"

step "TURN IN [Venom Bottles] to Apothecary Lydon." when quest 2933 is active
  label: book0073
  goto "Hillsbrad Foothills" 61.4 19.1 radius=20 optional
  turnin 2933

step "FLY Tarren Mill  to  Undercity (Hillsbrad Foothills 60.2, 18.8)."
  label: book0074
  goto "Hillsbrad Foothills" 60.2 18.8 radius=20 optional
  fly "Undercity"

step "TURN IN [Lines of Communication] to Oran Snakewrithe." when (quest 2995 is active) and quest 2995 is complete
  label: book0075
  goto "Undercity" 73.1 32.8 radius=20 optional
  turnin 2995

step "TURN IN [Rin'ji's Secret] to Oran Snakewrithe. [IF ACCEPTED]" when quest 2782 is active
  label: book0076
  goto "Undercity" 73.1 32.8 radius=20 optional
  turnin 2782

step "ACCEPT [Oran's Gratitude] from Oran Snakewrithe. [IF OFFERED]" when quest 8273 is not completed and quest 8273 is not active and quest 2782 is completed
  label: book0077
  goto "Undercity" 73.1 32.8 radius=20 optional
  accept 8273

step "TURN IN [Oran's Gratitude] to Oran Snakewrithe. [IF ACCEPTED]" when quest 8273 is active
  label: book0078
  goto "Undercity" 73.1 32.8 radius=20 optional
  turnin 8273

step "FLY Undercity  to  Kargath (multi-hop) (Undercity 63.3, 48.6)."
  label: book0079
  goto "Undercity" 63.3 48.6 radius=20 optional
  fly "Kargath"

step "TURN IN [Neeka Bloodscar] to Neeka Bloodscar. [IF CARRIED  -  Neeka's delivery]" when quest 1418 is active
  label: book0091
  goto "Badlands" 6.5 47.2 radius=20 optional
  turnin 1418

step "ACCEPT [Broken Alliances] from Gorn inside Kargath." when level >= 42 and quest 782 is not active and quest 782 is not completed
  label: cp70_broken_accept
  optional
  note: Gorn is inside the Horde fortress at Kargath.
  accept 782

step "Follow the southwestern Badlands approach to Boss Tho'grun and collect the Sign of the Earth." when quest 782 is active and quest 782 is not complete
  label: cp70_broken_collect
  goto "Badlands" 12.5 67.5 radius=20 optional
  collect 4640 count=1 for=782
  note: Use accessible paths through the western hills; Boss Tho'grun is the required target.

step "Return to Kargath and TURN IN [Broken Alliances] to Gorn." when quest 782 is active and quest 782 is complete
  label: cp70_broken_turn
  turnin 782

step "SKIP the follow-up [Broken Alliances]: elite encounter." when quest 782 is completed and quest 793 is not active and quest 793 is not completed
  label: cp70_broken_skip
  optional
  note: Continue to Searing Gorge.

step "GO west from Kargath through the Badlands road into Searing Gorge; pick up the outhouse quests first near the entrance."
  label: book0080
  goto "Searing Gorge" 65.6 62.2 radius=20

step "ACCEPT [Caught!] from Wooden Outhouse." when quest 4449 is not completed and quest 4449 is not active
  label: book0097
  goto "Searing Gorge" 65.6 62.2 radius=20 optional
  accept 4449

step "Complete Caught!" when (quest 4449 is active)
  label: grouped_book0098
  goto "Searing Gorge" 63 60.2 radius=20 optional when quest 4449 is active
  complete 4449 objective=1 when quest 4449 is active
  complete 4449 objective=2 when quest 4449 is active
  note: KILL 8 Dark Iron Geologist; KILL Dark Iron Watchman / Dark Iron Geologist until you have 15 Silk Cloth.

step "TURN IN [Caught!] at Wooden Outhouse." when (quest 4449 is active) and quest 4449 is complete
  label: book0100
  goto "Searing Gorge" 65.6 62.2 radius=20 optional
  turnin 4449

step "ACCEPT [Ledger from Tanaris] from Wooden Outhouse. [carry to Krinkle Goodsteel, Gadgetzan  -  Chapter 21]" when quest 4450 is not completed and quest 4450 is not active and quest 4449 is completed
  label: book0101
  goto "Searing Gorge" 65.6 62.2 radius=20 optional
  accept 4450

step "LOOT Goodsteel Ledger on the ground outside the outhouse." when (quest 4450 is active) and item 11727 < 1
  label: ledgerLoot
  goto "Searing Gorge" 65.5 62.5 radius=20 optional
  collect 11727 count=1 for=4450

step "KILL Glassweb Spiders for 20 Solid Crystal Leg Shafts. Save the remaining ledger objectives for Swamp of Sorrows and Dustwallow." when (quest 4450 is active) and item 11725 < 20
  label: ledgerSpiders
  goto "Searing Gorge" 65.8 46 radius=20 optional
  collect 11725 count=20 for=4450

step "Learn the Thorium Point flight path from Grisha."
  label: book0081
  goto "Searing Gorge" 34.8 30.9 radius=20 optional
  taxi "Thorium Point"

step "ACCEPT [STOLEN: Smithing Tuyere and Lookout's Spyglass] from Wanted/Missing/Lost & Found." when quest 7728 is not completed and quest 7728 is not active
  label: book0082
  goto "Searing Gorge" 37.6 26.5 radius=20 optional
  accept 7728

step "ACCEPT [JOB OPPORTUNITY: Culling the Competition] from Wanted/Missing/Lost & Found." when quest 7729 is not completed and quest 7729 is not active
  label: book0083
  goto "Searing Gorge" 37.6 26.5 radius=20 optional
  accept 7729

step "ACCEPT [Curse These Fat Fingers] from Hansel Heavyhands." when quest 7723 is not completed and quest 7723 is not active
  label: book0084
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  accept 7723

step "ACCEPT [Fiery Menace!] from Hansel Heavyhands." when quest 7724 is not completed and quest 7724 is not active
  label: book0085
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  accept 7724

step "ACCEPT [Incendosaurs? Whateverosaur is More Like It] from Hansel Heavyhands." when quest 7727 is not completed and quest 7727 is not active
  label: book0086
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  accept 7727

step "ACCEPT [What the Flux?] from Master Smith Burninate." when quest 7722 is not completed and quest 7722 is not active
  label: book0087
  goto "Searing Gorge" 38.8 28.5 radius=20 optional
  accept 7722
  optional

step "ACCEPT [Divine Retribution] from Kalaran Windblade." when quest 3441 is not completed and quest 3441 is not active
  label: book0088
  goto "Searing Gorge" 39.1 39 radius=20 optional
  accept 3441

step "TURN IN [Divine Retribution] to Kalaran Windblade." when quest 3441 is active
  label: book0089
  goto "Searing Gorge" 39.1 39 radius=20 optional
  turnin 3441

step "ACCEPT [The Flawless Flame] from Kalaran Windblade." when quest 3442 is not completed and quest 3442 is not active and quest 3441 is completed
  label: book0090
  goto "Searing Gorge" 39.1 39 radius=20 optional
  accept 3442

step "Complete JOB OPPORTUNITY: Culling the Competition" when (quest 7729 is active)
  label: grouped_book0092
  goto "Searing Gorge" 43.2 34.2 radius=20 optional when quest 7729 is active
  complete 7729 objective=1 when quest 7729 is active
  complete 7729 objective=2 when quest 7729 is active
  note: KILL 15 Dark Iron Taskmaster; KILL 15 Dark Iron Slaver.

step "KEEP killing Dark Iron dwarves until Grimesilt Outhouse Key drops; check the keyring. Use it to start The Key to Freedom." when quest 4451 is not completed
  label: book0094
  goto "Searing Gorge" 44 31 radius=20

step "ACCEPT [The Key to Freedom] by right-clicking Grimesilt Outhouse Key in your bags. [WHEN THE KEY DROPS]" when quest 4451 is not completed and quest 4451 is not active
  label: book0095
  accept 4451

step "LOOT 1 Secret Plans: Fiery Flux from Secret Plans: Fiery Flux around (Searing Gorge 40.4, 35.7) for [What the Flux?]." when quest 7722 is active
  label: book0102
  goto "Searing Gorge" 40.4 35.7 radius=20
  complete 7722
  optional

step "Complete STOLEN: Smithing Tuyere and Lookout's Spyglass" when (quest 7728 is active)
  label: grouped_book0103
  goto "Searing Gorge" 39.9 50.1 radius=20 optional when quest 7728 is active
  complete 7728 objective=1 when quest 7728 is active
  complete 7728 objective=2 when quest 7728 is active
  note: KILL Dark Iron Steamsmith until you have 1 Smithing Tuyere; KILL Dark Iron Lookout until you have 1 Lookout's Spyglass.
  goto "Searing Gorge" 34.1 56.3 radius=20 optional when quest 7728 is active

step "Complete The Flawless Flame" when (quest 3442 is active)
  label: grouped_book0105
  goto "Searing Gorge" 53.5 49.8 radius=20 optional when quest 3442 is active
  complete 3442 objective=1 when quest 3442 is active
  complete 3442 objective=2 when quest 3442 is active
  note: KILL Magma Elemental / Scald / Blazing Elemental until you have 4 Heart of Flame; KILL Magma Elemental / Heavy War Golem until you have 4 Golem Oil.

step "KILL 20 Heavy War Golem around (Searing Gorge 42.3, 42.8) for [Curse These Fat Fingers]." when quest 7723 is active
  label: book0107
  goto "Searing Gorge" 42.3 42.8 radius=20 optional
  complete 7723
  > KILL 20 Heavy War Golem

step "KILL 20 Incendosaur around (Searing Gorge 47.4, 24.6) for [Incendosaurs? Whateverosaur is More Like It]." when quest 7727 is active
  label: book0108
  goto "Searing Gorge" 47.4 24.6 radius=20 optional
  complete 7727
  > KILL 20 Incendosaur

step "KILL 20 Greater Lava Spider around (Searing Gorge 26.9, 74.1) for [Fiery Menace!]." when quest 7724 is active
  label: book0109
  goto "Searing Gorge" 26.9 74.1 radius=20 optional
  complete 7724
  > KILL 20 Greater Lava Spider

step "TURN IN [The Key to Freedom] at Wooden Outhouse." when quest 4451 is active
  label: book0096
  goto "Searing Gorge" 65.6 62.2 radius=20 optional
  turnin 4451

step "TURN IN [JOB OPPORTUNITY: Culling the Competition] to Taskmaster Scrange." when (quest 7729 is active) and quest 7729 is complete
  label: book0110
  goto "Searing Gorge" 39 27.5 radius=20 optional
  turnin 7729

step "TURN IN [STOLEN: Smithing Tuyere and Lookout's Spyglass] to Taskmaster Scrange." when (quest 7728 is active) and quest 7728 is complete
  label: book0111
  goto "Searing Gorge" 39 27.5 radius=20 optional
  turnin 7728

step "TURN IN [Curse These Fat Fingers] to Hansel Heavyhands." when (quest 7723 is active) and quest 7723 is complete
  label: book0112
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  turnin 7723

step "TURN IN [Fiery Menace!] to Hansel Heavyhands." when (quest 7724 is active) and quest 7724 is complete
  label: book0113
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  turnin 7724

step "TURN IN [Incendosaurs? Whateverosaur is More Like It] to Hansel Heavyhands." when (quest 7727 is active) and quest 7727 is complete
  label: book0114
  goto "Searing Gorge" 38.6 27.8 radius=20 optional
  turnin 7727

step "TURN IN [What the Flux?] to Master Smith Burninate." when (quest 7722 is active) and quest 7722 is complete
  label: book0115
  goto "Searing Gorge" 38.8 28.5 radius=20 optional
  turnin 7722
  optional

step "TURN IN [The Flawless Flame] to Kalaran Windblade." when (quest 3442 is active) and quest 3442 is complete
  label: book0116
  goto "Searing Gorge" 39.1 39 radius=20 optional
  turnin 3442

step "ACCEPT [Forging the Shaft] from Kalaran Windblade." when quest 3443 is not completed and quest 3443 is not active and quest 3442 is completed
  label: book0117
  goto "Searing Gorge" 39.1 39 radius=20 optional
  accept 3443

step "KILL Dark Iron Slaver / Dark Iron Taskmaster / Slave Worker around (Searing Gorge 43.2, 34.2) until you have 8 Thorium Plated Dagger for [Forging the Shaft]." when quest 3443 is active
  label: book0118
  goto "Searing Gorge" 43.2 34.2 radius=20 optional
  complete 3443
  > KILL Dark Iron Slaver / Dark Iron Taskmaster / Slave Worker until you have 8 Thorium Plated Dagger

step "TURN IN [Forging the Shaft] to Kalaran Windblade." when (quest 3443 is active) and quest 3443 is complete
  label: book0119
  goto "Searing Gorge" 39.1 39 radius=20 optional
  turnin 3443

step "Fly to Stonard for the sword." when quest 4450 is active and item 11723 < 1 and zone is "Searing Gorge"
  label: ledgerTaxi
  goto "Searing Gorge" 34.8 30.9 radius=20 optional
  fly "Stonard"

step "Kill Jarquia on the eastern shore for Goodsteel's Balanced Flameberge." when (quest 4450 is active) and item 11723 < 1
  label: ledgerSwamp
  goto "Swamp of Sorrows" 91 66 radius=20 optional
  collect 11723 count=1 for=4450
]])
