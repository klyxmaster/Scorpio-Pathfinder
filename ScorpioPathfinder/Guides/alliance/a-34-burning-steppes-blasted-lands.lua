ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 4493 "March of the Silithid"
  quest 162 "Rise of the Silithid"
  quest 669 "Sunken Treasure"
  item 6091 "Crate of Power Stones"
  quest 5762 "Hemet Nesingwary"
  quest 91882 "The Grand Alliance"
  quest 83934 "Show Me the Money!"
  quest 78830 "Terror of the Desert Skies"
  quest 1271 "Feast at the Blue Recluse"
  quest 95194 "Our Man in Theramore"
  quest 1118 "Back to Booty Bay"
  quest 594 "Message in a Bottle"
  quest 1363 "Mazen's Behest"
  quest 1477 "Vital Supplies"
  item 277198 "Gatehouse Shipment"
  quest 97222 "Gatehouse Goods"
  quest 97220 "Philmor's Favor"
  quest 3701 "The Smoldering Ruins of Thaurissan"
  quest 3785 "Morrowgrain Research"
  quest 3781 "Morrowgrain Research"
  quest 3764 "Un'Goro Soil"
  quest 96798 "Into the Darkness"
  quest 1183 "Goblin Sponsorship"
  quest 1182 "Goblin Sponsorship"
  quest 1181 "Goblin Sponsorship"
  quest 1180 "Goblin Sponsorship"
  quest 98459 "A Lack of Virtue"
  quest 98463 "Talk of the Town"
  quest 6762 "Rabine Saturna"
  quest 6761 "The New Frontier"
  quest 1047 "The New Frontier"
  quest 1019 "The New Frontier"
  quest 1015 "The New Frontier"
  quest 979 "Find Ranshalla"
  quest 978 "Moontouched Wildkin"
  quest 610 "\"Pretty Boy\" Duncan"
  quest 603 "Ansirem's Key"
  quest 95326 "The Big Payback"
  quest 95325 "We've Been Robbed!"
  quest 95322 "Get the Goods"
  quest 95295 "I Know a Guy"
  quest 580 "Whiskey Slim's Lost Grog"
  quest 648 "Rescue OOX-17/TN!"
  quest 836 "Rescue OOX-09/HL!"
  quest 1122 "Report Back to Fizzlebub"
  quest 1364 "Mazen's Behest"
  quest 1395 "Supplies for Nethergarde"
  quest 1423 "The Lost Supplies"
  quest 1425 "Deliver the First Shipment"
  quest 2521 "To Serve Kum'isha"
  quest 2581 "Snickerfang Jowls"
  quest 2583 "A Boar's Vitality"
  quest 2585 "The Decisive Striker"
  quest 2601 "The Basilisk's Bite"
  quest 2603 "Vulture's Vigor"
  quest 2681 "The Stones That Bind Us"
  quest 2701 "Heroes of Old"
  quest 2702 "Heroes of Old"
  quest 2767 "Rescue OOX-22/FE!"
  quest 2783 "Petty Squabbles"
  quest 2801 "A Tale of Sorrow"
  quest 2874 "Deliver to MacKinley"
  quest 2990 "Thadius Grimshade"
  quest 2992 "The Divination"
  quest 3501 "Everything Counts In Large Amounts"
  quest 3721 "An OOX of Your Own"
  quest 3823 "Extinguish the Firegut"
  quest 3824 "Gor'tesh the Brute Lord"
  quest 3825 "Ogre Head On A Stick = Party"
  quest 4022 "A Taste of Flame"
  quest 4283 "FIFTY! YEP!"
  quest 4296 "Tablet of the Seven"
  quest 4726 "Broodling Essence"
  quest 4808 "Felnok Steelspring"
  quest 4810 "Return to Tinkee"
  quest 4907 "Tinkee Steamboil"
  quest 7794 "A Donation of Mageweave"
  quest 7795 "A Donation of Runecloth"
  quest 81900 "The Burning Beast"
  quest 81917 "Chains That Bind"
  quest 87295 "Deflective Surface"
  quest 93572 "To Serve The Draenei"
  quest 93678 "Abridged Notes on Draenethyst"
  quest 93679 "Visions of Another"
  quest 93684 "The Found One"
  quest 93685 "To Serve Kum'isha"
  quest 96797 "The Orphan"
  quest 96799 "A Heavy Responsibility"
  quest 96811 "Escaping the Shadows"
  quest 96812 "Thicker Than Water"
  zone 1450 "Moonglade"
  zone 1433 "Redridge Mountains"
  zone 1431 "Duskwood"
  zone 1430 "Deadwind Pass"
  zone 1435 "Swamp of Sorrows"
  zone 1419 "Blasted Lands"
  zone 1428 "Burning Steppes"
  zone 1439 "Darkshore"
  zone 1453 "Stormwind City"
  zone 1434 "Stranglethorn Vale"
  zone 1437 "Wetlands"
  zone 1452 "Winterspring"

guide a-34-burning-steppes-blasted-lands
title: Chapter 34: Burning Steppes to Blasted Lands (52-55)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 52-55
version: 17
next: a-35-western-plaguelands

step "Go to Sindrayl south of Nighthaven." when zone is "Moonglade"
  label: moon
  goto "Moonglade" 48 67.3 radius=20

step "FLY to Auberdine."
  label: moon_boat
  requires: moon
  fly "Auberdine" when zone is not "Darkshore"
  enter "Darkshore"

step "Take the north pier for Rut'theran Village." when (zone is "Darkshore" and ((quest 978 is complete or (quest 978 is completed and quest 979 is not active and quest 979 is not completed)) or (level >= 54 and quest 6762 is not completed and quest 6762 is not active))) or (zone is "Darkshore" and (level >= 50 and quest 162 is completed and quest 4493 is not active and quest 4493 is not completed))
  label: a34_rut_dock
  goto "Darkshore" 33.2 40.2 radius=20

step "Sail to Rut'theran Village and leave the boat."
  label: a34_rut_land
  requires: a34_rut_dock
  enter "Teldrassil"

step "TURN IN [Moontouched Wildkin] to Erelas Ambersky." when zone is "Teldrassil" and quest 978 is complete and quest 978 is active
  label: a34_snow_turn
  goto "Teldrassil" 55.5 92.04 radius=20 optional
  turnin 978

step "ACCEPT [Find Ranshalla] from Erelas Ambersky." when zone is "Teldrassil" and level >= 52 and quest 978 is completed and quest 979 is not active and quest 979 is not completed
  label: a34_ranshalla_pick
  goto "Teldrassil" 55.5 92.04 radius=20 optional
  accept 979

step "Take the pink portal into Darnassus." when (zone is "Teldrassil" and (level >= 54 and quest 6762 is not completed and quest 6762 is not active)) or (zone is "Teldrassil" and (level >= 50 and quest 162 is completed and quest 4493 is not active and quest 4493 is not completed))
  label: a34_darn_enter
  goto "Teldrassil" 55.9 89.6 radius=20 optional
  enter "Darnassus"

step "ACCEPT [March of the Silithid] from Gracina Spiritmight." when zone is "Darnassus" and (level >= 50 and quest 162 is completed and quest 4493 is not active and quest 4493 is not completed)
  label: cp131_march_a34
  goto "Darnassus" 41.8 85.6 radius=20 optional
  accept 4493
  note: If the first crater visit is finished, deliver in Gadgetzan and finish the follow-up during the scheduled Silithus journey in Chapter 37.

step "ACCEPT [The New Frontier] from Herald Moonstalker." when zone is "Darnassus" and level >= 54 and quest 1015 is not active and quest 1019 is not active and quest 1015 is not completed and quest 1019 is not completed and quest 6761 is not active and quest 6761 is not completed and quest 1047 is not active and quest 1047 is not completed
  label: a34_herald
  goto "Darnassus" 47.8 81.95 radius=20 optional
  accept 1047
  note: Look for the herald on patrol by the Temple Gardens.

step "TURN IN [The New Frontier] to Arch Druid Fandral Staghelm." when zone is "Darnassus" and quest 1047 is active
  label: a34_fandral_1047
  goto "Darnassus" 34.81 9.26 radius=20 optional
  turnin 1047
  note: Climb the spiral ramp to Fandral at the top of the tree.

step "TURN IN [The New Frontier] to Arch Druid Fandral Staghelm." when zone is "Darnassus" and quest 1015 is active
  label: a34_fandral_1015
  goto "Darnassus" 34.81 9.26 radius=20 optional
  turnin 1015
  note: Climb the spiral ramp to Fandral at the top of the tree.

step "TURN IN [The New Frontier] to Arch Druid Fandral Staghelm." when zone is "Darnassus" and quest 1019 is active
  label: a34_fandral_1019
  goto "Darnassus" 34.81 9.26 radius=20 optional
  turnin 1019
  note: Climb the spiral ramp to Fandral at the top of the tree.

step "ACCEPT [The New Frontier] from Arch Druid Fandral Staghelm." when zone is "Darnassus" and (quest 1047 is completed or quest 1015 is completed or quest 1019 is completed) and level >= 54 and quest 6761 is not active and quest 6761 is not completed
  label: a34_bearwalker_pick
  goto "Darnassus" 34.81 9.26 radius=20 optional
  accept 6761

step "TURN IN [The New Frontier] to Mathrengyl Bearwalker." when zone is "Darnassus" and quest 6761 is active
  label: a34_bearwalker_turn
  goto "Darnassus" 35.37 8.4 radius=20 optional
  turnin 6761
  note: Descend to the lower level of the same tree.

step "ACCEPT [Rabine Saturna] from Mathrengyl Bearwalker." when zone is "Darnassus" and quest 6761 is completed and level >= 54 and quest 6762 is not active and quest 6762 is not completed
  label: a34_rabine_pick
  goto "Darnassus" 35.37 8.4 radius=20 optional
  accept 6762

step "ACCEPT [Un'Goro Soil] from Arch Druid Fandral Staghelm." when zone is "Darnassus" and level >= 47 and quest 3764 is not active and quest 3764 is not completed
  label: a34_soil_accept
  goto "Darnassus" 34.81 9.26 radius=20 optional
  accept 3764

step "TURN IN [Un'Goro Soil] to Jenal." when zone is "Darnassus" and item 11018 >= 20 and quest 3764 is active
  label: a34_soil_turn
  goto "Darnassus" 31.5 8.26 radius=20 optional
  turnin 3764

step "ACCEPT [Morrowgrain Research] from Arch Druid Fandral Staghelm." when zone is "Darnassus" and quest 3764 is completed and quest 3781 is not active and quest 3781 is not completed
  label: a34_pouch_voucher
  goto "Darnassus" 34.81 9.26 radius=20 optional
  accept 3781

step "TURN IN [Morrowgrain Research] to Mathrengyl Bearwalker." when zone is "Darnassus" and quest 3781 is active
  label: a34_voucher_turn
  goto "Darnassus" 35.37 8.4 radius=20 optional
  turnin 3781

step "ACCEPT [Morrowgrain Research] from Mathrengyl Bearwalker." when zone is "Darnassus" and quest 3781 is completed and quest 3785 is not active and quest 3785 is not completed
  label: a34_pouch
  optional
  goto "Darnassus" 35.37 8.4 radius=20 optional
  accept 3785
  note: Optional. Keep the pouch in your bags. Use it with two spare soil and one Packet of Tharlendris Seeds, then open the casing. It can yield ordinary herbs instead of Morrowgrain. Continue the route while it cools down.

step "TURN IN [Morrowgrain Research] to Mathrengyl Bearwalker." when zone is "Darnassus" and item 11040 >= 10 and quest 3785 is active
  label: a34_pouch_turn
  optional
  goto "Darnassus" 35.37 8.4 radius=20 optional
  turnin 3785

step "Return through the pink portal to Rut'theran." when zone is "Darnassus"
  label: a34_rut_back
  goto "Darnassus" 30 41 radius=20 optional
  enter "Teldrassil"

step "Return to Auberdine." when zone is "Teldrassil"
  label: a34_darkshore_back
  goto "Teldrassil" 58.4 94 radius=20 optional when taxi "Auberdine" is known
  fly "Auberdine" when taxi "Auberdine" is known
  enter "Darkshore"
  note: If the flight is unavailable, take the return boat from the village dock.

step "Follow the southern pier to the Menethil boat." when zone is "Darkshore"
  label: book1765
  goto "Darkshore" 32.3 44.1 radius=20
  note: Check the destination with the dock crew before boarding.

step "BOAT Sail to Menethil Harbor. Leave the boat in Wetlands."
  label: book1766
  requires: book1765
  enter "Wetlands"
  note: Disembark at the northern Menethil dock and head inland to the gryphons.

step "TURN IN [A Lack of Virtue] to Bart Tidewater." when game is forever and quest 98459 is active and zone is "Wetlands"
  label: a34_bart_delivery
  goto "Wetlands" 9.4 59 radius=20 optional
  turnin 98459

step "Go to Shellei Brondir at Menethil Harbor." when zone is "Wetlands"
  label: harbor
  goto "Wetlands" 9.6 59.6 radius=20

step "FLY to Morgan's Vigil." when taxi "Morgan's Vigil" is known
  label: direct
  requires: harbor
  fly "Morgan's Vigil" when zone is not "Burning Steppes"
  enter "Burning Steppes"

step "FLY to Lakeshire." when taxi "Morgan's Vigil" is not known
  label: book1767
  requires: harbor
  fly "Lakeshire" when zone is not "Redridge Mountains"
  enter "Redridge Mountains"
  note: Change at Stormwind if needed.

step "Cross the Lakeshire bridge and ride north through Blackrock Pass." when zone is "Redridge Mountains"
  label: pass
  enter "Burning Steppes"
  note: Stay on the road north of town through the mountains. Turn east once you reach the lava fields.

step "Climb the trail to Morgan's Vigil." when zone is "Burning Steppes"
  label: book1768
  goto "Burning Steppes" 84.3 68.3 radius=20
  note: Follow the ridge to the Alliance camp. SKIP [Dragonkin Menace] for elites and [Overmaster Pyron] for the dungeon chain.

step "Learn the flight path from Borgus Stoutarm." when taxi "Morgan's Vigil" is not known
  label: book1769
  goto "Burning Steppes" 84.3 68.3 radius=20 optional
  taxi "Morgan's Vigil"
  note: SKIP [Put Her Down] and [Doomrigger's Clasp]. Both need Blackrock Spire.

step "ACCEPT [Extinguish the Firegut] from Oralius." when quest 3823 is not active and quest 3823 is not completed
  label: book1770
  goto "Burning Steppes" 84.6 68.7 radius=20 optional
  accept 3823

step "ACCEPT [FIFTY! YEP!] from Oralius." when quest 4283 is not active and quest 4283 is not completed
  label: book1771
  goto "Burning Steppes" 84.6 68.7 radius=20 optional
  accept 4283
  note: Keep Blackrock Medallions from orcs and worgs. Save the Thaurissan relic quest for the same ruins circuit if active. SKIP [The Good Stuff]. It requires Blackrock Depths.

step "Approach the cave in the northeast mountains." when (quest 3481 is completed and item 10575 >= 1 and quest 4022 is not active and quest 4022 is not completed and quest 4023 is not active and quest 4023 is not completed and level >= 52) or quest 4022 is active
  label: molt_in
  goto "Burning Steppes" 94 31 radius=20
  note: Avoid the dragonkin patrols. Enter only if the approach is clear.

step "ACCEPT [A Taste of Flame] from Cyrus Therepentous." when quest 4022 is not active and quest 4022 is not completed and quest 4023 is not active and quest 4023 is not completed and level >= 52 and quest 3481 is completed and item 10575 >= 1
  label: molt
  optional
  goto "Burning Steppes" 95.1 31.5 radius=20 optional
  accept 4022
  note: Show him the Black Dragonflight Molt.

step "Speak to Cyrus again and show him the Black Dragonflight Molt." when quest 4022 is active and quest 4022 is not complete
  label: a34_cyrus_proof
  goto "Burning Steppes" 95.1 31.5 radius=20 optional
  complete 4022
  > Show Cyrus the molt from Velarok Windblade.
  note: Choose the dialogue about your proof. SKIP the other [A Taste of Flame] offer if shown. That version requires defeating an elite dragon.

step "TURN IN [A Taste of Flame] to Cyrus Therepentous." when quest 4022 is active and quest 4022 is complete
  label: molt_end
  goto "Burning Steppes" 95.1 31.5 radius=20 optional
  turnin 4022
  note: SKIP the follow-up [A Taste of Flame]. It requires Bael'Gar in Blackrock Depths.

step "Leave by the same cave mouth."
  label: molt_exit
  requires: molt_end
  goto "Burning Steppes" 94 31 radius=20

step "Clear the Firegut camps around Dreadmaul Rock." when quest 3823 is active and quest 3823 is not complete
  label: grouped_book1772
  goto "Burning Steppes" 79.8 43.7 radius=20 optional
  complete 3823 objective=1
  > KILL 15 Firegut Ogre Mages.
  complete 3823 objective=2
  > KILL 7 Firegut Ogres.
  complete 3823 objective=3
  > KILL 7 Firegut Brutes.
  note: Circle the lower slopes. Save the bridge and summit for the return trip.

step "TURN IN [Extinguish the Firegut] to Oralius." when quest 3823 is active
  label: book1775
  goto "Burning Steppes" 84.6 68.7 radius=20 optional
  turnin 3823

step "ACCEPT [Gor'tesh the Brute Lord] from Oralius." when quest 3824 is not active and quest 3824 is not completed and quest 3823 is completed
  label: book1776
  goto "Burning Steppes" 84.6 68.7 radius=20 optional
  accept 3824

step "Ride northwest to Flame Crest." when (quest 4726 is not active and quest 4726 is not completed) or (quest 4296 is not active and quest 4296 is not completed) or quest 4810 is active or quest 4907 is active
  label: crest
  goto "Burning Steppes" 65.2 24 radius=20
  note: Pass west of Dreadmaul Rock. Follow the path up to the neutral goblin camp.

step "TURN IN [Return to Tinkee] to Tinkee Steamboil." when quest 4810 is active
  label: tink4810
  goto "Burning Steppes" 65.2 24 radius=20 optional
  turnin 4810

step "TURN IN [Tinkee Steamboil] to Tinkee Steamboil." when quest 4907 is active
  label: tink4907
  goto "Burning Steppes" 65.2 24 radius=20 optional
  turnin 4907

step "ACCEPT [Broodling Essence] from Tinkee Steamboil." when quest 4726 is not active and quest 4726 is not completed
  label: essence
  goto "Burning Steppes" 65.2 24 radius=20 optional
  accept 4726
  note: Take the Draco-Incarcinatrix 900. SKIP [Egg Freezing] and [Egg Collection]. Both require Blackrock Spire.

step "ACCEPT [Tablet of the Seven] from Maxwort Uberglint." when quest 4296 is not active and quest 4296 is not completed
  label: tablet
  goto "Burning Steppes" 65.2 23.9 radius=20 optional
  accept 4296
  note: SKIP [The Heart of the Mountain]. It requires Blackrock Depths.

step "Read the Tablet of the Seven in the ruins." when quest 4296 is active and quest 4296 is not complete
  label: transcript
  goto "Burning Steppes" 54.1 40.8 radius=20 optional
  complete 4296
  > Copy the inscription for the Tablet Transcript.
  note: Look for the tablet beside the ruined walls. Loot medallions from nearby Blackrock patrols.

step "Examine twelve Thaurissan Relics among the ruined walls." when quest 3701 is active and quest 3701 is not complete and zone is "Burning Steppes"
  label: a34_relics
  goto "Burning Steppes" 58.1 39.59 radius=20 optional
  complete 3701 objective=1
  > Recover twelve pieces of relic information.
  note: Search the open rubble west to east toward 66.2, 38.2. Give War Reavers, grouped mobs and Thauris Balgarr room. Small relics also lie on the western edge near 54.7, 37.2.

step "Find Gor'tesh by the western bunker." when quest 3824 is active and quest 3824 is not complete
  label: gortesh
  goto "Burning Steppes" 39.3 55.3 radius=20 optional
  complete 3824
  > KILL Gor'tesh and LOOT his head.
  note: Clear nearby orcs first. Check along the road if he is away from the building.

step "Sweep the southern edge of Blackrock Stronghold." when quest 4283 is active and quest 4283 is not complete
  label: grouped_book1777
  goto "Burning Steppes" 46.8 54.6 radius=20 optional
  collect 11467 count=50 for=4283
  > LOOT 50 Blackrock Medallions.
  note: Hunt Blackrock Soldiers, Slayers, Sorcerers and worgs. Pull individuals away from the groups.

step "Target a living Scalding Broodling at close range." when quest 4726 is active and quest 4726 is not complete
  label: draco
  goto "Burning Steppes" 57.6 45.3 radius=20 optional
  use 12284
  collect 12283 count=8 for=4726
  > LOOT 8 Broodling Essences.
  note: USE the device before each kill. Click the red crystal on the ground afterward. Avoid elite dragons.

step "TURN IN [Tablet of the Seven] to Maxwort Uberglint." when quest 4296 is active
  label: tablet_end
  goto "Burning Steppes" 65.2 23.9 radius=20 optional
  turnin 4296

step "TURN IN [Broodling Essence] to Tinkee Steamboil." when quest 4726 is active
  label: essence_end
  goto "Burning Steppes" 65.2 24 radius=20 optional
  turnin 4726

step "ACCEPT [Felnok Steelspring] from Tinkee Steamboil." when quest 4808 is not active and quest 4808 is not completed and quest 4726 is completed
  label: letter
  optional
  goto "Burning Steppes" 65.2 24 radius=20 optional
  accept 4808
  note: Optional delivery to Felnok in Everlook on your next visit. No Winterspring detour here.

step "TURN IN [FIFTY! YEP!] to Oralius." when quest 4283 is active
  label: book1783
  goto "Burning Steppes" 84.6 68.7 radius=20 optional
  turnin 4283

step "TURN IN [Gor'tesh the Brute Lord] to Oralius." when quest 3824 is active
  label: book1779
  goto "Burning Steppes" 84.6 68.7 radius=20 optional
  turnin 3824

step "ACCEPT [Ogre Head On A Stick = Party] from Oralius." when quest 3825 is not active and quest 3825 is not completed and quest 3824 is completed
  label: book1780
  goto "Burning Steppes" 84.6 68.7 radius=20 optional
  accept 3825

step "Approach the western bridge up Dreadmaul Rock." when quest 3825 is active and quest 3825 is not complete
  label: bridge
  goto "Burning Steppes" 75 37 radius=20
  note: Climb the outside trail and cross the rope bridge. Stay above the caves.

step "Plant the head on the summit of Dreadmaul Rock." when quest 3825 is active and quest 3825 is not complete
  label: book1781
  goto "Burning Steppes" 81 46.8 radius=20 optional
  complete 3825
  > Click the Soft Dirt Mound.
  note: Face the cave and check the ledge to its right. Retrace the bridge to descend.

step "TURN IN [Ogre Head On A Stick = Party] to Oralius." when quest 3825 is active
  label: book1782
  goto "Burning Steppes" 84.6 68.7 radius=20 optional
  turnin 3825

step "Return to Borgus Stoutarm." when zone is "Burning Steppes" and ((quest 7794 is active and item 4338 >= 60) or (quest 7795 is active and item 14047 >= 60) or (quest 7794 is not active and quest 7794 is not completed and item 4338 >= 60) or (quest 7795 is not active and quest 7795 is not completed and quest 7791 is completed and quest 7793 is completed and quest 7794 is completed and item 14047 >= 60))
  label: vigil_out
  goto "Burning Steppes" 84.3 68.3 radius=20

step "FLY to Stormwind City." when (quest 7794 is active and item 4338 >= 60) or (quest 7795 is active and item 14047 >= 60) or (quest 7794 is not active and quest 7794 is not completed and item 4338 >= 60) or (quest 7795 is not active and quest 7795 is not completed and quest 7791 is completed and quest 7793 is completed and quest 7794 is completed and item 14047 >= 60)
  label: book1784
  requires: vigil_out
  fly "Stormwind City" when zone is not "Stormwind City"
  enter "Stormwind City"

step "ACCEPT [A Donation of Mageweave] from Clavicus Knavingham." when zone is "Stormwind City" and quest 7794 is not active and quest 7794 is not completed and item 4338 >= 60
  label: book1792
  optional
  goto "Stormwind City" 44.3 74 radius=20 optional when game is classic
  goto "Stormwind City" 54 81 radius=20 optional when game is forever
  accept 7794
  note: Optional reputation turn-in in the Mage Quarter.

step "TURN IN 60 Mageweave to Clavicus Knavingham." when zone is "Stormwind City" and quest 7794 is active and item 4338 >= 60
  label: book1793
  optional
  goto "Stormwind City" 44.3 74 radius=20 optional when game is classic
  goto "Stormwind City" 54 81 radius=20 optional when game is forever
  turnin 7794

step "ACCEPT [A Donation of Runecloth] from Clavicus Knavingham." when zone is "Stormwind City" and quest 7795 is not active and quest 7795 is not completed and item 14047 >= 60 and quest 7791 is completed and quest 7793 is completed and quest 7794 is completed
  label: book1794
  optional
  goto "Stormwind City" 44.3 74 radius=20 optional when game is classic
  goto "Stormwind City" 54 81 radius=20 optional when game is forever
  accept 7795
  note: Optional reputation turn-in in the Mage Quarter.

step "TURN IN 60 Runecloth to Clavicus Knavingham." when zone is "Stormwind City" and quest 7795 is active and item 14047 >= 60
  label: book1795
  optional
  goto "Stormwind City" 44.3 74 radius=20 optional when game is classic
  goto "Stormwind City" 54 81 radius=20 optional when game is forever
  turnin 7795

step "Check with Angus Stern at the Blue Recluse for [Feast at the Blue Recluse]." when zone is "Stormwind City" and quest 1222 is completed and quest 1258 is completed and quest 1271 is not active and quest 1271 is not completed
  label: spf17_feast
  complete-with: next
  goto "Stormwind City" 51.79 93.64 radius=20 optional when game is forever
  goto "Stormwind City" 41.6 89.2 radius=20 optional when game is classic
  accept 1271
  note: If Angus is holding the feast, speak with him and help yourself at the tables.

step "TURN IN [Feast at the Blue Recluse] to Angus Stern." when zone is "Stormwind City" and quest 1271 is active
  label: spf17_feast_reward
  goto "Stormwind City" 51.79 93.64 radius=20 optional when game is forever
  goto "Stormwind City" 41.6 89.2 radius=20 optional when game is classic
  turnin 1271

step "ACCEPT [Vital Supplies] from High Sorcerer Andromath." when zone is "Stormwind City" and level >= 40 and quest 1477 is not active and quest 1477 is not completed and quest 1395 is not active and quest 1395 is not completed
  label: spf14_34_1477
  goto "Stormwind City" 48.71 87.64 radius=20 optional when game is forever
  goto "Stormwind City" 37.5 81.7 radius=20 optional when game is classic
  accept 1477
  note: Climb the Mage Quarter tower and pass through the portal into the Sanctum. Speak to Sorigal the next time you visit Darkshire.

step "ACCEPT [Mazen's Behest] from Mazen Mac’Nadir." when zone is "Stormwind City" and level >= 37 and quest 1363 is not active and quest 1363 is not completed and quest 1364 is not active and quest 1364 is not completed
  label: spf14_34_1363
  goto "Stormwind City" 51.79 74.26 radius=20 optional when game is forever
  goto "Stormwind City" 41.5 64.4 radius=20 optional when game is classic
  accept 1363
  note: Find him inside the academy by the Mage Quarter canal.

step "TURN IN [Mazen's Behest] to Acolyte Dellis." when zone is "Stormwind City" and quest 1363 is active
  label: spf14_34_dellis
  goto "Stormwind City" 51.39 73.83 radius=20 optional when game is forever
  goto "Stormwind City" 41.0 63.8 radius=20 optional when game is classic
  turnin 1363

step "ACCEPT [Mazen's Behest] from Acolyte Dellis." when zone is "Stormwind City" and level >= 37 and quest 1363 is completed and quest 1364 is not active and quest 1364 is not completed
  label: spf14_34_1364
  goto "Stormwind City" 51.39 73.83 radius=20 optional when game is forever
  goto "Stormwind City" 41.0 63.8 radius=20 optional when game is classic
  accept 1364

step "ACCEPT [Our Man in Theramore] from Master Mathias Shaw." when game is forever and zone is "Stormwind City" and level >= 48 and quest 95194 is not active and quest 95194 is not completed
  label: spf16_a95194
  goto "Stormwind City" 78.3 70.72 radius=20 optional
  accept 95194
  note: Find Shaw upstairs at SI:7 in Old Town. Keep this for the Theramore landing.

step "TURN IN [Philmor's Favor] to Elaine Trias." when game is forever and zone is "Stormwind City" and quest 97220 is active
  label: a34_philmor_elaine
  goto "Stormwind City" 66.56 73.35 radius=20 optional
  turnin 97220

step "ACCEPT [Gatehouse Goods] from Elaine Trias." when game is forever and zone is "Stormwind City" and quest 97220 is completed and level >= 9 and quest 97222 is not active and quest 97222 is not completed
  label: a34_philmor_goods
  goto "Stormwind City" 66.56 73.35 radius=20 optional
  accept 97222

step "Carry the shipment upstairs to the Gatehouse Door." when game is forever and zone is "Stormwind City" and quest 97222 is active and quest 97222 is not complete
  label: a34_philmor_door
  goto "Stormwind City" 66.42 74.61 radius=20 optional
  use 277198
  complete 97222 objective=1
  > Leave the shipment outside the upstairs door.

step "TURN IN [Gatehouse Goods] to Elaine Trias." when game is forever and zone is "Stormwind City" and quest 97222 is complete and quest 97222 is active
  label: a34_philmor_done
  goto "Stormwind City" 66.56 73.35 radius=20 optional
  turnin 97222
  note: Go back downstairs to Elaine.

step "Speak to Dungar for the flight to Booty Bay." when (quest 669 is active or quest 1180 is active or quest 603 is active or quest 610 is active or quest 580 is complete or (game is forever and (quest 98463 is active or quest 95295 is active or quest 95322 is active or quest 95325 is active or quest 95326 is active)) or quest 2767 is complete or quest 648 is complete or quest 836 is complete or quest 2874 is active or quest 1122 is active or quest 3721 is active or (quest 2767 is completed and quest 648 is completed and quest 836 is completed and quest 3721 is not active and quest 3721 is not completed)) and zone is "Stormwind City"
  label: depart_1785
  goto "Stormwind City" 66.3 62.1 radius=20 when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 when game is forever

step "FLY to Booty Bay."
  label: book1785
  requires: depart_1785
  fly "Booty Bay" when zone is not "Stranglethorn Vale"
  enter "Stranglethorn Vale"
  note: Use connecting flights if necessary.

step "Go to Borgus Stoutarm for Booty Bay." when (quest 669 is active or quest 1180 is active or quest 603 is active or quest 610 is active or quest 580 is complete or (game is forever and (quest 98463 is active or quest 95295 is active or quest 95322 is active or quest 95325 is active or quest 95326 is active)) or quest 2767 is complete or quest 648 is complete or quest 836 is complete or quest 2874 is active or quest 1122 is active or quest 3721 is active or (quest 2767 is completed and quest 648 is completed and quest 836 is completed and quest 3721 is not active and quest 3721 is not completed)) and zone is "Burning Steppes"
  label: depart_bay_direct
  goto "Burning Steppes" 84.3 68.3 radius=20

step "FLY to Booty Bay."
  label: bay_direct
  requires: depart_bay_direct
  fly "Booty Bay" when zone is not "Stranglethorn Vale"
  enter "Stranglethorn Vale"
  note: Use connecting flights if necessary.

step "TURN IN [Rescue OOX-22/FE!] to Oglethorpe Obnoticus." when quest 2767 is active and quest 2767 is complete
  label: book1786
  goto "Stranglethorn Vale" 28.4 76.4 radius=20 optional
  turnin 2767

step "TURN IN [Rescue OOX-17/TN!] to Oglethorpe Obnoticus." when quest 648 is active and quest 648 is complete
  label: book1787
  goto "Stranglethorn Vale" 28.4 76.4 radius=20 optional
  turnin 648

step "TURN IN [Rescue OOX-09/HL!] to Oglethorpe Obnoticus." when quest 836 is active and quest 836 is complete
  label: book1788
  goto "Stranglethorn Vale" 28.4 76.4 radius=20 optional
  turnin 836

step "ACCEPT [An OOX of Your Own] from Oglethorpe Obnoticus." when quest 3721 is not active and quest 3721 is not completed and quest 2767 is completed and quest 648 is completed and quest 836 is completed
  label: book1789
  optional
  goto "Stranglethorn Vale" 28.4 76.4 radius=20 optional
  accept 3721
  note: All three rescue quests must be turned in.

step "TURN IN [An OOX of Your Own] to Oglethorpe Obnoticus." when quest 3721 is active
  label: book1790
  goto "Stranglethorn Vale" 28.4 76.4 radius=20 optional
  turnin 3721

step "TURN IN [Sunken Treasure] to Fleet Master Seahorn." when quest 669 is active
  label: cp126_sunken_delivery
  goto "Stranglethorn Vale" 27.2 77.0 radius=20 optional
  turnin 669

step "TURN IN [Deliver to MacKinley] to Sea Wolf MacKinley." when quest 2874 is active
  label: book1788a
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  turnin 2874
  note: Bring Stoley's Bottle to his house above the docks.

step "TURN IN [Talk of the Town] to Nixxrax Fillamug." when game is forever and zone is "Stranglethorn Vale" and quest 98463 is active
  label: cp16_98463_turnin
  goto "Stranglethorn Vale" 27.04 77.2 radius=20 optional
  turnin 98463

step "TURN IN [Back to Booty Bay] to Crank Fizzlebub." when zone is "Stranglethorn Vale" and quest 1118 is active
  label: spf16_t1118
  goto "Stranglethorn Vale" 27.12 77.21 radius=20 optional
  turnin 1118

step "TURN IN [Report Back to Fizzlebub] to Crank Fizzlebub." when quest 1122 is active
  label: book1788b
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  turnin 1122

step "TURN IN [Goblin Sponsorship] to Wharfmaster Lozgil." when quest 1180 is active
  label: a34_lozgil_ship
  goto "Stranglethorn Vale" 26.35 73.56 radius=20 optional
  turnin 1180

step "ACCEPT [Goblin Sponsorship] from Wharfmaster Lozgil." when quest 1180 is completed and zone is "Stranglethorn Vale" and quest 1181 is not active and quest 1181 is not completed
  label: a34_revilgaz
  goto "Stranglethorn Vale" 26.35 73.56 radius=20 optional
  accept 1181

step "TURN IN [Whiskey Slim's Lost Grog] to Whiskey Slim." when quest 580 is active and quest 580 is complete
  label: qc_return_580
  goto "Stranglethorn Vale" 27.14 77.45 radius=20 optional
  turnin 580

step "TURN IN [Ansirem's Key] to Catelyn the Blade." when quest 603 is active
  label: spf_603_turnin
  goto "Stranglethorn Vale" 27.28 77.53 radius=20 optional
  turnin 603

step "ACCEPT [Pretty Boy Duncan] from Catelyn the Blade." when quest 603 is completed and level >= 32 and quest 610 is not active and quest 610 is not completed
  label: spf_610_accept
  goto "Stranglethorn Vale" 27.28 77.53 radius=20 optional
  accept 610

step "TURN IN [Goblin Sponsorship] to Baron Revilgaz." when quest 1181 is active
  label: a34_baron
  goto "Stranglethorn Vale" 27.23 76.87 radius=20 optional
  turnin 1181

step "ACCEPT [Goblin Sponsorship] from Baron Revilgaz." when quest 1181 is completed and zone is "Stranglethorn Vale" and quest 1182 is not active and quest 1182 is not completed
  label: a34_blueprints
  goto "Stranglethorn Vale" 27.23 76.87 radius=20 optional
  accept 1182

step "TURN IN [I Know a Guy] to Caravaneer Ruzzgot." when game is forever and quest 95295 is active
  label: qc34_95295_turnin
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  turnin 95295

step "ACCEPT [Get the Goods] from Caravaneer Ruzzgot." when game is forever and quest 95295 is completed and quest 95322 is not completed and quest 95322 is not active
  label: qc34_95322_accept
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  accept 95322

step "Leave Booty Bay through the land tunnel for the Wild Shore." when zone is "Stranglethorn Vale" and (quest 594 is active or (quest 594 is not completed and quest 594 is not active and level >= 45))
  label: a34_bottle_tunnel
  goto "Stranglethorn Vale" 28 74 radius=20
  note: Follow the road out, then turn southeast toward the Wild Shore.

step "Follow the Wild Shore to the water opposite Jaguero Isle." when zone is "Stranglethorn Vale" and (quest 594 is active or (quest 594 is not completed and quest 594 is not active and level >= 45))
  label: a34_bottle_shore
  goto "Stranglethorn Vale" 34.29 73.78 radius=20
  note: Look for teal bottles along the sand. Stay clear of the pirate ships.

step "Open Half-Buried Bottles until you find a Carefully Folded Note." when zone is "Stranglethorn Vale" and item 4098 < 1 and level >= 45 and quest 594 is not active and quest 594 is not completed
  label: a34_bottle_find
  goto "Stranglethorn Vale" 34.29 73.78 radius=20 optional
  collect 4098 count=1
  note: Check nearby beach spawns at 33.79, 77.68 and 36.56, 77.10.

step "USE the Carefully Folded Note in your bags to ACCEPT [Message in a Bottle]." when zone is "Stranglethorn Vale" and item 4098 >= 1 and level >= 45 and quest 594 is not active and quest 594 is not completed
  label: a34_bottle_read
  use 4098
  accept 594

step "Swim southeast to the Jaguero Isle beach." when zone is "Stranglethorn Vale" and quest 594 is active
  label: a34_bottle_cross
  goto "Stranglethorn Vale" 36.11 80.47 radius=20
  note: Come ashore on the western beach. The princess is inland to the east.

step "TURN IN [Message in a Bottle] to Princess Poobah." when zone is "Stranglethorn Vale" and quest 594 is active
  label: a34_bottle_return
  goto "Stranglethorn Vale" 38.53 80.58 radius=20 optional
  turnin 594
  note: SKIP the second [Message in a Bottle]. Elite rescue.

step "Swim northwest from Jaguero Isle to the Wild Shore."
  label: a34_bottle_shore_back
  requires: a34_bottle_shore
  goto "Stranglethorn Vale" 34.29 73.78 radius=20
  note: Follow the coast northwest toward Booty Bay.

step "Leave Booty Bay by the north tunnel and follow the west shore." when (quest 610 is active and quest 610 is not complete)
  label: spf_610_road
  goto "Stranglethorn Vale" 28 74 radius=20
  note: Outside the tunnel turn west to the Bloodsail camp.

step "Defeat Duncan at the shore camp and recover Catelyn’s blade." when (quest 610 is active and quest 610 is not complete)
  label: spf_610_hunt
  goto "Stranglethorn Vale" 27.4 69.4 radius=20 optional
  complete 610 objective=1

step "EXAMINE the Bloodsail Trunk on the hill for [Get the Goods]." when (quest 95322 is active and quest 95322 is not complete) and game is forever
  label: qc34_95322_obj
  goto "Stranglethorn Vale" 29.9 71.1 radius=15
  complete 95322 objective=1
  note: The trunk is at 29.9, 71.1. Two pirates (about level 36) may attack when you open it.

step "TURN IN [Pretty Boy Duncan] to Catelyn the Blade." when quest 610 is complete and quest 610 is active
  label: spf_610_give
  goto "Stranglethorn Vale" 27.28 77.53 radius=20 optional
  turnin 610
  note: SKIP [The Curse of the Tides]. Its target, Gazban, is elite.
  note: SKIP [Show Me the Money!] at Pix Xizzix unless you already carry a Tarnished Undermine Real from a dungeon.

step "At Booty Bay, redeem a Tarnished Undermine Real if you carry one." when game is forever and level >= 55 and item 226404 >= 1 and quest 83934 is not active and quest 83934 is not completed
  label: spf17_reals
  complete-with: next
  goto "Stranglethorn Vale" 28.52 75.86 radius=20 optional
  accept 83934

step "TURN IN [Show Me the Money!] to Pix Xizzix." when game is forever and quest 83934 is active and quest 83934 is complete
  label: spf17_reals_back
  goto "Stranglethorn Vale" 28.52 75.86 radius=20 optional
  turnin 83934

step "TURN IN [Get the Goods] to Caravaneer Ruzzgot." when ((quest 95322 is active) and game is forever) and quest 95322 is complete
  label: qc34_95322_turnin
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  turnin 95322

step "ACCEPT [We've Been Robbed!] from Caravaneer Ruzzgot." when (quest 95322 is completed and quest 95325 is not completed and quest 95325 is not active) and game is forever
  label: qc34_95325_accept
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  accept 95325
  note: The ledger is far north. Use the road and avoid the Horde base at Grom’gol.

step "Follow the main road north toward Lake Nazferiti. Stay east of Grom’gol." when quest 1182 is active or (game is forever and quest 95325 is active)
  label: qc_lake
  goto "Stranglethorn Vale" 39.3 29.9 radius=20

step "Climb the Venture Co. tower for Cozzle's Key." when (quest 1182 is active and quest 1182 is not complete) and item 5851 < 1
  label: a34_cozzle_key
  goto "Stranglethorn Vale" 42.64 18.35 radius=20 optional
  collect 5851 count=1 for=1182
  note: Defeat Foreman Cozzle at the top. Keep the key for his footlocker.

step "TURN IN [We've Been Robbed!] at the Venture Co. Ledger in the Venture camp at Lake Nezferiti." when (quest 95325 is active) and game is forever
  label: qc34_95325_turnin
  goto "Stranglethorn Vale" 42.7 18.5 radius=15 optional
  turnin 95325

step "ACCEPT [The Big Payback] from the Venture Co. Ledger." when (quest 95325 is completed and quest 95326 is not completed and quest 95326 is not active) and game is forever
  label: qc34_95326_accept
  goto "Stranglethorn Vale" 42.7 18.5 radius=15 optional
  accept 95326

step "KILL the Venture Co. Agent for Ruzzgot's Shipment for [The Big Payback]." when (quest 95326 is active and quest 95326 is not complete) and game is forever
  label: qc34_95326_obj
  goto "Stranglethorn Vale" 42.7 18.5 radius=25 optional
  complete 95326 objective=1
  note: Check the building beside the ledger. Wait for the agent to respawn and loot the shipment.

step "Use Cozzle's Key on his footlocker." when (quest 1182 is active and quest 1182 is not complete)
  label: a34_venture_road
  goto "Stranglethorn Vale" 43.36 20.36 radius=20 optional
  complete 1182 objective=1
  note: Leave the tower and look in the nearby house. Take the Fuel Regulator Blueprints.

step "TURN IN [Hemet Nesingwary] to Hemet Nesingwary if carrying Kravel's Crate." when quest 5762 is active
  label: cp62_5762_turnin
  optional
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 5762

step "TURN IN [Terror of the Desert Skies] to Hemet Nesingwary." when game is forever and quest 78830 is active and quest 78830 is complete and quest 78830 is active and quest 78830 is complete
  label: spf17_t78830
  goto "Stranglethorn Vale" 35.66 10.81 radius=20 optional
  turnin 78830
  note: Return south along the main road with the rest of the Booty Bay deliveries.

step "Return south on the road to Booty Bay." when quest 1182 is complete or (game is forever and quest 95326 is complete)
  label: qc_bay
  goto "Stranglethorn Vale" 39.3 29.9 radius=20

step "TURN IN [The Big Payback] to Caravaneer Ruzzgot." when ((quest 95326 is active) and game is forever) and quest 95326 is complete
  label: qc34_95326_turnin
  goto "Stranglethorn Vale" 27.4 74.1 radius=20 optional
  turnin 95326
  > SKIP [All's Well That Ends Well]: it goes back to Friz in the Riverglades, which this route does not revisit. Take it only if you plan to go back.

step "TURN IN [Goblin Sponsorship] to Baron Revilgaz." when quest 1182 is complete and quest 1182 is active
  label: a34_plans_back
  goto "Stranglethorn Vale" 27.23 76.87 radius=20 optional
  turnin 1182

step "ACCEPT [Goblin Sponsorship] from Baron Revilgaz." when zone is "Stranglethorn Vale" and quest 1182 is completed and quest 1183 is not active and quest 1183 is not completed
  label: a34_pozzik
  goto "Stranglethorn Vale" 27.23 76.87 radius=20 optional
  accept 1183

step "Go to the flight master for Southshore." when game is forever and level >= 45 and quest 96797 is not active and quest 96797 is not completed and zone in ("Stranglethorn Vale", "Stormwind City", "Burning Steppes")
  label: a34_aria_fp
  goto "Stranglethorn Vale" 27.5 77.8 radius=20 when zone is "Stranglethorn Vale"
  goto "Stormwind City" 71.2 72.4 radius=20 when zone is "Stormwind City"
  goto "Burning Steppes" 84.3 68.3 radius=20 when zone is "Burning Steppes"
  note: Collect Aria’s letter before the scheduled visit to Nethergarde.

step "Fly to Southshore."
  label: a34_aria_fly
  requires: a34_aria_fp
  fly "Southshore" when zone is not "Hillsbrad Foothills"
  enter "Hillsbrad Foothills"

step "Ride northwest from Southshore to the Dalaran road." when game is forever and level >= 45 and quest 96797 is not active and quest 96797 is not completed and zone is "Hillsbrad Foothills"
  label: a34_aria_road
  goto "Hillsbrad Foothills" 36 46 radius=20
  goto "Hillsbrad Foothills" 27.5 24.8 radius=20
  note: Keep west of Tarren Mill and follow the road toward Dalaran.

step "ACCEPT [The Orphan] from Orphan Matron Aria." when game is forever and level >= 45 and quest 96797 is not active and quest 96797 is not completed and zone in ("Hillsbrad Foothills", "Alterac Mountains")
  label: a34_aria_pick
  goto "Alterac Mountains" 21.62 73.18 radius=20 optional
  accept 96797
  note: Take the letter to Lieutenant Connar in Nethergarde Keep.

step "Return southeast on the same road to Southshore." when game is forever and quest 96797 is active and zone in ("Alterac Mountains", "Hillsbrad Foothills")
  label: a34_aria_back
  goto "Hillsbrad Foothills" 27.5 24.8 radius=20
  goto "Hillsbrad Foothills" 36 46 radius=20

step "Speak to Darla Harris at Southshore." when game is forever and quest 96797 is active and zone is "Hillsbrad Foothills"
  label: a34_aria_return_fp
  goto "Hillsbrad Foothills" 49.3 52.3 radius=20

step "Fly to Nethergarde Keep." when taxi "Nethergarde Keep" is known and quest 1477 is not active and (quest 1477 is not completed or quest 1395 is active or quest 1395 is completed)
  label: a34_aria_keep
  requires: a34_aria_return_fp
  fly "Nethergarde Keep" when zone is not "Blasted Lands"
  enter "Blasted Lands"

step "Fly to Darkshire for the road to Nethergarde." when (taxi "Nethergarde Keep" is not known or (quest 1477 is active or (quest 1477 is completed and quest 1395 is not active and quest 1395 is not completed)))
  label: a34_aria_dark
  requires: a34_aria_return_fp
  fly "Darkshire" when zone is not "Duskwood"
  enter "Duskwood"

step "Go to Borgus Stoutarm for Nethergarde Keep." when zone is "Burning Steppes" and taxi "Nethergarde Keep" is known and quest 1477 is not active and (quest 1477 is not completed or quest 1395 is active or quest 1395 is completed)
  label: depart_vigil_keep
  goto "Burning Steppes" 84.3 68.3 radius=20

step "FLY to Nethergarde Keep."
  label: vigil_keep
  requires: depart_vigil_keep
  fly "Nethergarde Keep" when zone is not "Blasted Lands"
  enter "Blasted Lands"
  note: Change flights at Stormwind if needed.

step "Go to Borgus Stoutarm for Darkshire." when zone is "Burning Steppes" and (taxi "Nethergarde Keep" is not known or (quest 1477 is active or (quest 1477 is completed and quest 1395 is not active and quest 1395 is not completed)))
  label: depart_vigil_dark
  goto "Burning Steppes" 84.3 68.3 radius=20

step "FLY to Darkshire."
  label: vigil_dark
  requires: depart_vigil_dark
  fly "Darkshire" when zone is not "Duskwood"
  enter "Duskwood"

step "Speak to Dungar for the flight to Nethergarde Keep." when zone is "Stormwind City" and taxi "Nethergarde Keep" is known and quest 1477 is not active and (quest 1477 is not completed or quest 1395 is active or quest 1395 is completed)
  label: depart_1796
  goto "Stormwind City" 66.3 62.1 radius=20 when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 when game is forever

step "FLY to Nethergarde Keep."
  label: book1796
  requires: depart_1796
  fly "Nethergarde Keep" when zone is not "Blasted Lands"
  enter "Blasted Lands"
  note: Change flights at Stormwind if needed.

step "Speak to Dungar for the flight to Darkshire." when zone is "Stormwind City" and (taxi "Nethergarde Keep" is not known or (quest 1477 is active or (quest 1477 is completed and quest 1395 is not active and quest 1395 is not completed)))
  label: depart_sw_dark
  goto "Stormwind City" 66.3 62.1 radius=20 when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 when game is forever

step "FLY to Darkshire."
  label: sw_dark
  requires: depart_sw_dark
  fly "Darkshire" when zone is not "Duskwood"
  enter "Duskwood"

step "Climb above the inn to Gyll for Nethergarde Keep." when zone is "Stranglethorn Vale" and taxi "Nethergarde Keep" is known and quest 1477 is not active and (quest 1477 is not completed or quest 1395 is active or quest 1395 is completed)
  label: book1791
  goto "Stranglethorn Vale" 27.5 77.8 radius=20

step "FLY to Nethergarde Keep."
  label: bay_keep
  requires: book1791
  fly "Nethergarde Keep" when zone is not "Blasted Lands"
  enter "Blasted Lands"
  note: Change flights at Stormwind if needed.

step "Climb above the inn to Gyll for Darkshire." when zone is "Stranglethorn Vale" and (taxi "Nethergarde Keep" is not known or (quest 1477 is active or (quest 1477 is completed and quest 1395 is not active and quest 1395 is not completed)))
  label: depart_bay_dark
  goto "Stranglethorn Vale" 27.5 77.8 radius=20

step "FLY to Darkshire."
  label: bay_dark
  requires: depart_bay_dark
  fly "Darkshire" when zone is not "Duskwood"
  enter "Duskwood"

step "TURN IN [Vital Supplies] to Watchmaster Sorigal." when zone is "Duskwood" and quest 1477 is active
  label: spf14_34_sorigal
  goto "Duskwood" 75.77 46.16 radius=20 optional
  turnin 1477

step "ACCEPT [Supplies for Nethergarde] from Watchmaster Sorigal." when zone is "Duskwood" and level >= 40 and quest 1477 is completed and quest 1395 is not active and quest 1395 is not completed
  label: spf14_34_crate
  goto "Duskwood" 75.77 46.16 radius=20 optional
  accept 1395
  note: The supplied crate lasts one hour. Travel directly to Quartermaster Lungertz; do not stop for other objectives. If the crate expires, return to Sorigal for a fresh one.

step "Go to Felicia Maline for the direct delivery." when zone is "Duskwood" and quest 1395 is active and taxi "Nethergarde Keep" is known
  label: spf14_34_crate_fp
  goto "Duskwood" 77.5 44.3 radius=20

step "Fly straight to Nethergarde Keep."
  label: spf14_34_crate_fly
  requires: spf14_34_crate_fp
  fly "Nethergarde Keep" when zone is not "Blasted Lands"
  enter "Blasted Lands"

step "Take the east road out of Darkshire." when zone is "Duskwood"
  label: deadwind
  enter "Deadwind Pass"

step "Follow the upper road east into the swamp." when zone is "Deadwind Pass"
  label: swamp
  enter "Swamp of Sorrows"
  note: Keep east at the fork. The south road leads to Karazhan.

step "Take the south road to Nethergarde Keep." when zone is "Swamp of Sorrows"
  label: keep_road
  goto "Blasted Lands" 65.5 24.3 radius=20
  note: Turn south before Stonard. Follow the left branch inside the Blasted Lands to the keep.

step "TURN IN [Supplies for Nethergarde] to Quartermaster Lungertz." when quest 1395 is active and item 6091 >= 1
  label: supply1395
  goto "Blasted Lands" 66.5 21.4 radius=20 optional
  turnin 1395

step "Learn Nethergarde Keep from Alexandra Constantine." when taxi "Nethergarde Keep" is not known
  label: keep_taxi
  goto "Blasted Lands" 65.5 24.3 radius=20 optional
  taxi "Nethergarde Keep"

step "ACCEPT [The Grand Alliance] from Ambassador Ardalan." when game is forever and level >= 55 and quest 91882 is not active and quest 91882 is not completed
  label: spf17_a91882
  goto "Blasted Lands" 67.58 19.29 radius=20 optional
  accept 91882

step "TURN IN [The Lost Supplies] to Quartermaster Lungertz." when quest 1423 is active and quest 1423 is complete
  label: supply1423
  goto "Blasted Lands" 66.5 21.4 radius=20 optional
  turnin 1423

step "TURN IN [Deliver the First Shipment] to Quartermaster Lungertz." when quest 1425 is active and quest 1425 is complete
  label: supply1425
  goto "Blasted Lands" 66.5 21.4 radius=20 optional
  turnin 1425

step "TURN IN [Mazen's Behest] to Watcher Mahar Ba." when quest 1364 is active and quest 1364 is complete
  label: mazen
  goto "Blasted Lands" 67.6 19.2 radius=20 optional
  turnin 1364

step "TURN IN [Thadius Grimshade] to Thadius Grimshade." when quest 2990 is active and quest 2990 is complete
  label: grimshade
  goto "Blasted Lands" 66.9 19.5 radius=20 optional
  turnin 2990
  note: SKIP [Nekrum's Medallion]. It requires Zul'Farrak.

step "TURN IN [The Divination] to Thadius Grimshade." when quest 2992 is active and quest 2992 is complete
  label: divination
  goto "Blasted Lands" 66.9 19.5 radius=20 optional
  turnin 2992
  note: SKIP [Return to the Hinterlands]. Elite quest chain.

step "TURN IN [The Orphan] to Lieutenant Connar." when game is forever and quest 96797 is active
  label: orphan
  goto "Blasted Lands" 66 19.2 radius=20 optional
  turnin 96797
  note: Accept the short [Into the Darkness] delivery below. SKIP [Escaping the Shadows], the long escort.

step "ACCEPT [Into the Darkness] from Lieutenant Connar." when game is forever and quest 96797 is completed and level >= 45 and quest 96798 is not active and quest 96798 is not completed
  label: a34_into_dark
  goto "Blasted Lands" 66.07 19.4 radius=20 optional
  accept 96798

step "TURN IN [Escaping the Shadows] to Lieutenant Connar." when game is forever and quest 96811 is active and quest 96811 is complete
  label: escort
  goto "Blasted Lands" 66 19.2 radius=20 optional
  turnin 96811

step "ACCEPT [A Heavy Responsibility] from Lieutenant Connar." when game is forever and quest 96799 is not active and quest 96799 is not completed and quest 96811 is completed
  label: nephew
  goto "Blasted Lands" 66 19.2 radius=20 optional
  accept 96799

step "Speak with Sergeant Danneth inside Nethergarde Keep." when game is forever and quest 96799 is active and quest 96799 is not complete
  label: talk_danneth
  goto "Blasted Lands" 65.2 15.4 radius=20 optional
  complete 96799
  > Tell Danneth about his nephew.

step "TURN IN [A Heavy Responsibility] to Sergeant Danneth." when game is forever and quest 96799 is active
  label: nephew_end
  goto "Blasted Lands" 65.2 15.4 radius=20 optional
  turnin 96799

step "ACCEPT [Thicker Than Water] from Sergeant Danneth." when game is forever and quest 96812 is not active and quest 96812 is not completed and quest 96799 is completed
  label: family
  optional
  goto "Blasted Lands" 65.2 15.4 radius=20 optional
  accept 96812
  note: Deliver the news to Orphan Matron Aria on the way from Southshore to Chillwind Camp in Chapter 35.

step "ACCEPT [Deflective Surface] from Bernie Heisten." when game is forever and quest 87295 is not active and quest 87295 is not completed and (level >= 46)
  label: forever87295accept
  goto "Blasted Lands" 63.5 17 radius=20 optional
  accept 87295
  note: Gather the scales alongside Basilisk Brains during the hunting circuit.


step "ACCEPT [Petty Squabbles] from Ambassador Ardalan." when quest 2783 is not active and quest 2783 is not completed and quest 2801 is not active and quest 2801 is not completed and quest 2681 is not active and quest 2681 is not completed
  label: ardalan
  goto "Blasted Lands" 67.6 19.3 radius=20 optional
  accept 2783

step "ACCEPT [Snickerfang Jowls] from Bloodmage Drazial." when quest 2581 is not active and quest 2581 is not completed
  label: book1797
  goto "Blasted Lands" 50.6 14.2 radius=20 optional
  accept 2581
  note: Accept all five hunts. Keep 5 jowls, 6 lungs, 6 pincers, 11 brains and 14 gizzards for the full set. Follow the counters for a partial set.

step "ACCEPT [A Boar's Vitality] from Bloodmage Drazial." when quest 2583 is not active and quest 2583 is not completed
  label: book1798
  goto "Blasted Lands" 50.6 14.2 radius=20 optional
  accept 2583

step "ACCEPT [The Decisive Striker] from Bloodmage Drazial." when quest 2585 is not active and quest 2585 is not completed
  label: book1799
  goto "Blasted Lands" 50.6 14.2 radius=20 optional
  accept 2585

step "ACCEPT [The Basilisk's Bite] from Bloodmage Lynnore." when quest 2601 is not active and quest 2601 is not completed
  label: book1800
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  accept 2601

step "ACCEPT [Vulture's Vigor] from Bloodmage Lynnore." when quest 2603 is not active and quest 2603 is not completed
  label: book1801
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  accept 2603

step "TURN IN [The Burning Beast] to Bloodmage Lynnore." when game is forever and quest 81900 is active
  label: etch
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  turnin 81900

step "ACCEPT [Chains That Bind] from Bloodmage Lynnore." when game is forever and quest 81917 is not active and quest 81917 is not completed and quest 81900 is completed
  label: links
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  accept 81917

step "TURN IN [Petty Squabbles] to Fallen Hero of the Horde." when quest 2783 is active
  label: petty
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 2783
  note: Take the road north across the zone line. The Fallen Hero stands beside the road and speaks to Alliance players.

step "ACCEPT [A Tale of Sorrow] from Fallen Hero of the Horde." when quest 2801 is not active and quest 2801 is not completed and quest 2783 is completed
  label: tale
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  accept 2801

step "Hear the Fallen Hero out." when quest 2801 is active and quest 2801 is not complete
  label: listen
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  complete 2801
  > Choose each story option until the conversation ends.
  note: If the dialogue ends, speak to him again to finish the story.

step "TURN IN [A Tale of Sorrow] to Fallen Hero of the Horde." when quest 2801 is active
  label: story
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 2801

step "ACCEPT [The Stones That Bind Us] from Fallen Hero of the Horde." when quest 2681 is not active and quest 2681 is not completed and quest 2801 is completed
  label: stones
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  accept 2681
  note: Fight each servant beside its stone. At low health it becomes immune. Immediately click the stone to free it.

step "TURN IN [Abridged Notes on Draenethyst] to Magtoor." when game is forever and quest 93678 is active
  label: notes
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  turnin 93678

step "ACCEPT [Visions of Another] from Magtoor." when game is forever and quest 93679 is not active and quest 93679 is not completed and quest 93678 is completed
  label: vision
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  accept 93679

step "Watch Onku's vision at the Harborage." when game is forever and quest 93679 is active and quest 93679 is not complete
  label: onku
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  complete 93679
  > Stay beside Magtoor until the event finishes.

step "TURN IN [Visions of Another] to Magtoor." when game is forever and quest 93679 is active
  label: vision_end
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  turnin 93679

step "ACCEPT [The Found One] from Magtoor." when game is forever and quest 93684 is not active and quest 93684 is not completed and quest 93679 is completed
  label: found
  goto "Swamp of Sorrows" 26 31.4 radius=20 optional
  accept 93684

step "Follow the road through the north pass into the swamp." when zone is "Blasted Lands" and quest 1364 is active and quest 1364 is not complete
  label: spf14_34_swamp
  enter "Swamp of Sorrows"
  note: From Nethergarde, stay on the road through the pass west of Stonard.

step "Loot Khadgar’s essays from the swamp walkers." when zone is "Swamp of Sorrows" and quest 1364 is active and quest 1364 is not complete
  label: spf14_34_essays
  goto "Swamp of Sorrows" 57.33 50.3 radius=20 optional
  complete 1364
  note: Follow the road east, keeping clear of Stonard. Hunt Tangled Horrors near the eastern pools. Swampwalkers farther north also carry the essays.

step "Take the north pass into the swamp for Jarquia." when zone is "Blasted Lands" and quest 4450 is active and quest 4450 is not complete and item 11723 < 1
  label: coast
  enter "Swamp of Sorrows"

step "Find Jarquia along the eastern shoreline." when quest 4450 is active and quest 4450 is not complete and item 11723 < 1
  label: book1813a
  goto "Swamp of Sorrows" 95 56 radius=20 optional
  collect 11723 count=1 for=4450
  > LOOT Goodsteel's Balanced Flameberge.
  note: Pass north of Stonard. Search the shore from 94, 51 to 93, 62 for the murloc with a sword. Keep the sword, ledger, package and 20 leg shafts for Gadgetzan in Chapter 37.

step "Return to the southern pass west of Stonard." when zone is "Swamp of Sorrows" and item 11723 >= 1 and quest 4450 is active
  label: south_pass
  requires: book1813a
  goto "Swamp of Sorrows" 34.3 66.1 radius=20
  note: Stay clear of the Horde guards and follow the road south toward Nethergarde.

step "Return through the southern pass into Blasted Lands for the hunting circuit." when zone is "Swamp of Sorrows"
  label: cp18_swamp_return
  waypoint "Swamp of Sorrows" 34.3 66.1 radius=20
  enter "Blasted Lands"
  note: Stay on the main road west of Stonard. The bloodmage hunting circuit begins on the northwest flats.

step "Hunt Starving Snickerfangs on the northwest flats." when quest 2581 is active or quest 2603 is active
  label: book1802
  goto "Blasted Lands" 48.6 22.4 radius=20 optional
  collect 8391 count=5 when quest 2581 is active and quest 2603 is active
  > LOOT Snickerfang Jowls for all active hunts.
  collect 8391 count=3 when quest 2581 is active and quest 2603 is not active
  > LOOT Snickerfang Jowls for all active hunts.
  collect 8391 count=2 when quest 2581 is not active and quest 2603 is active
  > LOOT Snickerfang Jowls for all active hunts.
  note: Loot scorpions, boars, basilisks and Black Slayers as you go. Save Draenethyst drops for Kum'isha.

step "Sweep south for Scorpok Stingers." when quest 2581 is active or quest 2583 is active or quest 2585 is active
  label: book1803
  goto "Blasted Lands" 50.5 27.8 radius=20 optional
  collect 8393 count=6 when quest 2581 is active and quest 2583 is active and quest 2585 is active
  > LOOT Scorpok Pincers for all active hunts.
  collect 8393 count=3 when quest 2581 is active and quest 2583 is active and quest 2585 is not active
  > LOOT Scorpok Pincers for all active hunts.
  collect 8393 count=4 when quest 2581 is active and quest 2583 is not active and quest 2585 is active
  > LOOT Scorpok Pincers for all active hunts.
  collect 8393 count=5 when quest 2581 is not active and quest 2583 is active and quest 2585 is active
  > LOOT Scorpok Pincers for all active hunts.
  collect 8393 count=1 when quest 2581 is active and quest 2583 is not active and quest 2585 is not active
  > LOOT Scorpok Pincers for all active hunts.
  collect 8393 count=2 when quest 2581 is not active and quest 2583 is active and quest 2585 is not active
  > LOOT Scorpok Pincers for all active hunts.
  collect 8393 count=3 when quest 2581 is not active and quest 2583 is not active and quest 2585 is active
  > LOOT Scorpok Pincers for all active hunts.

step "Hunt Black Slayers across the central flats." when quest 2585 is active or quest 2601 is active or quest 2603 is active
  label: book1804
  goto "Blasted Lands" 53.4 29.3 radius=20 optional
  collect 8396 count=14 when quest 2585 is active and quest 2601 is active and quest 2603 is active
  > LOOT Vulture Gizzards for all active hunts.
  collect 8396 count=4 when quest 2585 is active and quest 2601 is active and quest 2603 is not active
  > LOOT Vulture Gizzards for all active hunts.
  collect 8396 count=12 when quest 2585 is active and quest 2601 is not active and quest 2603 is active
  > LOOT Vulture Gizzards for all active hunts.
  collect 8396 count=12 when quest 2585 is not active and quest 2601 is active and quest 2603 is active
  > LOOT Vulture Gizzards for all active hunts.
  collect 8396 count=2 when quest 2585 is active and quest 2601 is not active and quest 2603 is not active
  > LOOT Vulture Gizzards for all active hunts.
  collect 8396 count=2 when quest 2585 is not active and quest 2601 is active and quest 2603 is not active
  > LOOT Vulture Gizzards for all active hunts.
  collect 8396 count=10 when quest 2585 is not active and quest 2601 is not active and quest 2603 is active
  > LOOT Vulture Gizzards for all active hunts.
  note: These are the vultures circling over the flats. Continue east as you hunt.

step "Hunt Ashmane Boars among the basilisks." when quest 2581 is active or quest 2583 is active or quest 2585 is active
  label: book1808
  goto "Blasted Lands" 58.5 29.7 radius=20 optional
  collect 8392 count=6 when quest 2581 is active and quest 2583 is active and quest 2585 is active
  > LOOT Blasted Boar Lungs for all active hunts.
  collect 8392 count=5 when quest 2581 is active and quest 2583 is active and quest 2585 is not active
  > LOOT Blasted Boar Lungs for all active hunts.
  collect 8392 count=3 when quest 2581 is active and quest 2583 is not active and quest 2585 is active
  > LOOT Blasted Boar Lungs for all active hunts.
  collect 8392 count=4 when quest 2581 is not active and quest 2583 is active and quest 2585 is active
  > LOOT Blasted Boar Lungs for all active hunts.
  collect 8392 count=2 when quest 2581 is active and quest 2583 is not active and quest 2585 is not active
  > LOOT Blasted Boar Lungs for all active hunts.
  collect 8392 count=3 when quest 2581 is not active and quest 2583 is active and quest 2585 is not active
  > LOOT Blasted Boar Lungs for all active hunts.
  collect 8392 count=1 when quest 2581 is not active and quest 2583 is not active and quest 2585 is active
  > LOOT Blasted Boar Lungs for all active hunts.
  note: Helboars farther south also drop lungs.

step "Hunt Redstone Basilisks for brains and scales." when quest 2583 is active or quest 2601 is active or (game is forever and quest 87295 is active and quest 87295 is not complete)
  label: book1806
  goto "Blasted Lands" 58.5 29.8 radius=20 optional
  collect 8394 count=11 when quest 2583 is active and quest 2601 is active
  > LOOT Basilisk Brains for all active hunts.
  collect 8394 count=1 when quest 2583 is active and quest 2601 is not active
  > LOOT Basilisk Brains for all active hunts.
  collect 8394 count=10 when quest 2583 is not active and quest 2601 is active
  > LOOT Basilisk Brains for all active hunts.
  note: Redstone Crystalhides south of the road also drop brains.

  collect 280181 count=10 for=87295 when game is forever and quest 87295 is active
  > LOOT 10 Redstone Basilisk Scales.
  note: Redstone Crystalhides near 51, 47 also drop scales.

step "Hunt Shadowsworn cultists in the southeast." when game is forever and quest 81917 is active and quest 81917 is not complete
  label: chain_links
  goto "Blasted Lands" 62.6 41.4 radius=20 optional
  collect 220214 count=5 for=81917
  complete 81917
  > LOOT 5 Infernal Chain Links.
  note: Pull from the edge and avoid Calefactus.

step "Free the Servants of Allistarj." when quest 2681 is active and quest 2681 is not complete
  label: stone3
  goto "Blasted Lands" 63.4 40.9 radius=20 optional
  complete 2681 objective=3
  > Free 3 Servants of Allistarj.
  note: At Spirit Shock, click the nearby stone immediately. Check the eastern slope north and south of the camp.

step "Free the Servants of Razelikh." when quest 2681 is active and quest 2681 is not complete
  label: stone1
  goto "Blasted Lands" 55 48.6 radius=20 optional
  complete 2681 objective=1
  > Free 9 Servants of Razelikh.
  note: At Spirit Shock, click the nearby stone immediately. Sweep south along the rim toward 52, 57. Repeat safe spawns away from elite patrols.

step "Free the Servants of Grol." when quest 2681 is active and quest 2681 is not complete
  label: stone2
  goto "Blasted Lands" 49.4 43.6 radius=20 optional
  complete 2681 objective=2
  > Free 3 Servants of Grol.
  note: At Spirit Shock, click the nearby stone immediately. Use the isolated spawn again after it returns. Two more are near 41, 14 and 43, 11.

step "Free the Servants of Sevine." when quest 2681 is active and quest 2681 is not complete
  label: stone4
  goto "Blasted Lands" 41 40.1 radius=20 optional
  complete 2681 objective=4
  > Free 3 Servants of Sevine.
  note: At Spirit Shock, click the nearby stone immediately. Search northwest toward 38, 34 and east toward 43, 41.

step "TURN IN [The Found One] to Kum'isha the Collector." when game is forever and quest 93684 is active
  label: found_end
  goto "Blasted Lands" 52 35.7 radius=20 optional
  turnin 93684

step "ACCEPT [Everything Counts In Large Amounts] from Kum'isha the Collector." when quest 3501 is not active and quest 3501 is not completed
  label: fragment
  optional
  goto "Blasted Lands" 52 35.7 radius=20 optional
  accept 3501
  note: Save the first Imperfect Draenethyst Fragment. SKIP [One Draenei's Junk...], a repeatable exchange. On Forever, [To Serve Kum'isha] follows [The Found One].
  note: Optional early pickup; collect the fragment during normal hunts, not a required farm.

step "ACCEPT [To Serve Kum'isha] from Kum'isha the Collector." when quest 2521 is not active and quest 2521 is not completed and game is classic
  label: sphere
  optional
  goto "Blasted Lands" 52 35.7 radius=20 optional
  accept 2521
  note: Optional rare drop hunt. Skip if you do not want to farm for the sphere.

step "ACCEPT [To Serve Kum'isha] from Kum'isha the Collector." when game is forever and quest 93685 is not active and quest 93685 is not completed and quest 93684 is completed
  label: forever_sphere
  optional
  goto "Blasted Lands" 52 35.7 radius=20 optional
  accept 93685
  note: The Flawless Draenethyst Sphere is rare. Keep one if it dropped during the hunts.

step "Hunt ordinary beasts around the collector." when quest 3501 is active and quest 3501 is not complete
  label: fragment_hunt
  optional
  goto "Blasted Lands" 53.4 29.3 radius=20 optional
  collect 10593 count=1 for=3501
  > LOOT an Imperfect Draenethyst Fragment.

step "ACCEPT [Everything Counts In Large Amounts] when carrying an Imperfect Draenethyst Fragment." when quest 3501 is not active and quest 3501 is not completed and item 10593 >= 1
  label: cp49_fragment_carried
  goto "Blasted Lands" 52 35.7 radius=20 optional
  accept 3501

step "TURN IN [Everything Counts In Large Amounts] to Kum'isha the Collector." when quest 3501 is active and quest 3501 is complete
  label: fragment_end
  goto "Blasted Lands" 52 35.7 radius=20 optional
  turnin 3501

step "Hunt beasts for the rare sphere." when quest 2521 is active and quest 2521 is not complete and game is classic
  label: rare2521
  goto "Blasted Lands" 53.4 29.3 radius=20 optional
  collect 8244 count=1 for=2521
  > LOOT a Flawless Draenethyst Sphere.
  note: Any local beast can drop it. Avoid elite patrols.

step "TURN IN [To Serve Kum'isha] to Kum'isha the Collector." when quest 2521 is active and quest 2521 is complete
  label: serve2521
  goto "Blasted Lands" 52 35.7 radius=20 optional
  turnin 2521

step "Hunt beasts for the rare sphere." when quest 93685 is active and quest 93685 is not complete and game is forever
  label: rare93685
  optional
  goto "Blasted Lands" 53.4 29.3 radius=20 optional
  collect 8244 count=1 for=93685
  > LOOT a Flawless Draenethyst Sphere.
  note: Any local beast can drop it. Avoid elite patrols.

step "ACCEPT [To Serve Kum'isha] if a Flawless Draenethyst Sphere dropped during normal hunts." when game is forever and quest 93684 is completed and quest 93685 is not active and quest 93685 is not completed and item 8244 >= 1
  label: cp50_sphere_carried
  goto "Blasted Lands" 52 35.7 radius=20 optional
  accept 93685

step "TURN IN [To Serve Kum'isha] to Kum'isha the Collector." when game is forever and quest 93685 is active and quest 93685 is complete
  label: serve93685
  goto "Blasted Lands" 52 35.7 radius=20 optional
  turnin 93685

step "ACCEPT [To Serve The Draenei] from Kum'isha the Collector." when game is forever and quest 93572 is not active and quest 93572 is not completed and quest 93685 is completed
  label: rift
  optional
  goto "Blasted Lands" 52 35.7 radius=20 optional
  accept 93572
  note: Optional defense event. Start only if you can protect every refugee.

step "Defend the refugees beside the rift." when game is forever and quest 93572 is active and quest 93572 is not complete
  label: rift_defend
  optional
  goto "Blasted Lands" 52 35.7 radius=20 optional
  complete 93572
  > Keep every refugee alive until they escape.
  note: Prioritize enemies attacking refugees. If the event fails, retry with help or defer it.

step "TURN IN [To Serve The Draenei] to Kum'isha the Collector." when game is forever and quest 93572 is active and quest 93572 is complete
  label: rift_end
  goto "Blasted Lands" 52 35.7 radius=20 optional
  turnin 93572

step "TURN IN [Snickerfang Jowls] to Bloodmage Drazial." when quest 2581 is active and quest 2581 is complete
  label: book1809
  goto "Blasted Lands" 50.6 14.2 radius=20 optional
  turnin 2581
  note: SKIP [Rage of Ages], [Spirit of the Boar] and [Salt of the Scorpok]. These repeat the hunts for buffs.

step "TURN IN [A Boar's Vitality] to Bloodmage Drazial." when quest 2583 is active and quest 2583 is complete
  label: book1810
  goto "Blasted Lands" 50.6 14.2 radius=20 optional
  turnin 2583

step "TURN IN [The Decisive Striker] to Bloodmage Drazial." when quest 2585 is active and quest 2585 is complete
  label: book1811
  goto "Blasted Lands" 50.6 14.2 radius=20 optional
  turnin 2585

step "TURN IN [The Basilisk's Bite] to Bloodmage Lynnore." when quest 2601 is active and quest 2601 is complete
  label: book1812
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  turnin 2601
  note: SKIP [Infallible Mind] and [Spiritual Domination]. These are repeatable buff exchanges.

step "TURN IN [Vulture's Vigor] to Bloodmage Lynnore." when quest 2603 is active and quest 2603 is complete
  label: book1813
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  turnin 2603

step "TURN IN [Chains That Bind] to Bloodmage Lynnore." when game is forever and quest 81917 is active and quest 81917 is complete
  label: links_end
  goto "Blasted Lands" 50.6 14.3 radius=20 optional
  turnin 81917
  note: SKIP [Brought to Heel]. Calefactus is elite.

step "TURN IN [The Stones That Bind Us] to Fallen Hero of the Horde." when quest 2681 is active
  label: stones_end
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 2681
  note: Stay beside the hero for the summoned corporal.

step "ACCEPT [Heroes of Old] from Fallen Hero of the Horde." when quest 2702 is not active and quest 2702 is not completed and quest 2681 is completed
  label: old
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  accept 2702

step "TURN IN [Heroes of Old] to Corporal Thund Splithoof." when quest 2702 is active
  label: thund
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 2702
  note: Wait for the corporal to appear beside the Fallen Hero.

step "ACCEPT [Heroes of Old] from Corporal Thund Splithoof." when quest 2701 is not active and quest 2701 is not completed and quest 2702 is completed
  label: chest
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  accept 2701

step "TURN IN [Heroes of Old] to the Spectral Lockbox." when quest 2701 is active
  label: chest_end
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 2701
  note: Open the chest here before leaving. SKIP [Kirith]. Elite cave encounter.

step "Return by the south pass to Nethergarde Keep." when zone is "Swamp of Sorrows"
  label: spf14_34_pass
  waypoint "Swamp of Sorrows" 34.3 66.1 radius=20
  enter "Blasted Lands"

step "TURN IN [Mazen's Behest] to Watcher Mahar Ba." when quest 1364 is active and quest 1364 is complete
  label: spf14_34_mahar
  goto "Blasted Lands" 67.65 19.18 radius=20 optional
  turnin 1364

step "Follow the road south from Nethergarde to the mouth of Serpent's Coil." when game is forever and quest 96798 is active
  label: a34_danneth_in
  enter "Serpent's Coil" subzone
  note: Stay at the north end of the caverns. Take the passage to the sergeant just inside.

step "TURN IN [Into the Darkness] to Sergeant Danneth." when game is forever and quest 96798 is active
  label: a34_danneth_found
  goto "Blasted Lands" 66.73 31.67 radius=20 optional
  turnin 96798
  note: SKIP [Escaping the Shadows]. It is an escort from the caverns to Nethergarde Keep.

step "Leave by the same passage and take the road north to Nethergarde." when game is forever and quest 96798 is completed and subzone is "Serpent's Coil"
  label: a34_danneth_out
  goto "Blasted Lands" 65.5 24.3 radius=20
  note: Retrace the entrance passage. Avoid the deeper chambers.

step "TURN IN [Deflective Surface] to Bernie Heisten." when game is forever and quest 87295 is active and quest 87295 is complete
  label: forever87295turnin
  goto "Blasted Lands" 63.5 17 radius=20 optional
  turnin 87295

step "ACCEPT [The Grand Alliance] from Ambassador Ardalan." when game is forever and level >= 55 and quest 91882 is not active and quest 91882 is not completed
  label: cp18_grand_retry
  goto "Blasted Lands" 67.58 19.29 radius=20 optional
  accept 91882

step "Return to Alexandra Constantine at Nethergarde Keep."
  label: next_fp
  goto "Blasted Lands" 65.5 24.3 radius=20
  note: Chapter 35 starts here. Keep the Everlook Report for Chillwind Camp.
]])
