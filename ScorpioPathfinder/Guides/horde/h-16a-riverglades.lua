ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1458 "Undercity"
  item 271629 "Wood Bundle"
  quest 97884 "Armory of Sunnyglade"
  item 278868 "Tremayne Family Blacksmithing Techniques"
  zone 2548 "Riverglades"
  zone 1418 "Badlands"
  quest 93786 "A Message in Blood"
  quest 93787 "Food for the Taking"
  quest 93788 "Borrowed Blades"
  quest 93971 "Farholde Scouting Report"
  quest 93976 "The Goblin Trader"
  quest 94480 "A Gift From Our Enemies"
  quest 94481 "A Serving of Strength"
  quest 94483 "Show Them How It's Done"
  quest 94532 "Gnoll Infestation"
  quest 94535 "Bristle Hills Bandits"
  quest 94556 "Jom-jom's Escape"
  quest 94672 "Encroaching Twilight"
  quest 94680 "Twilight Missives"
  quest 94727 "Digging for Answers"
  quest 94895 "Lost Shipping Crate"
  quest 94930 "Lost Shipping Crate"
  quest 94961 "Biting the Hand"
  quest 94963 "Biting the Hand"
  quest 95033 "On the Other Side"
  quest 95062 "Frazzlespark's Crate"
  quest 95118 "Saltwater Savages"
  quest 95119 "Unfriendly Competition"
  quest 95121 "A Taste of the Sea"
  quest 95122 "Unchecked Expansion"
  quest 95123 "A Blast Ye Scurvy Dogs!"
  quest 95124 "Admiral Lamora"
  quest 95141 "Report to Rog'mar"
  quest 95143 "Finding Tan'jani"
  quest 95144 "Overseas Delivery"
  quest 95162 "Paletusk Harvesting"
  quest 95163 "Drive Them Back"
  quest 95165 "See Ya, Scallywags!"
  quest 95183 "Step One: Rock"
  quest 95254 "WANTED: Trapclaw"
  quest 95260 "Terrors From the Deep"
  quest 95261 "It Takes Guts"
  quest 95267 "The Monster Surfaces"
  quest 95288 "Smuggler's Paradise"
  quest 95293 "Smuggler's Special"
  quest 95294 "Smuggler's Bargain"
  quest 95295 "I Know a Guy"
  quest 95296 "Shipping and Handling"
  quest 95417 "The Purple Ones"
  quest 95418 "Spread the Word"
  quest 95420 "Land of Giants"
  quest 95424 "Might Makes Right"
  quest 95425 "Unworthy Champion"
  quest 95427 "Twilight No More!"
  quest 95428 "Clugfist's Decree"
  quest 95601 "The Purple Ones"
  quest 95602 "Sickening Lights"
  quest 95792 "Clear 'em Out"
  quest 95934 "Proof of Profit"
  quest 95951 "Fetch 'n' Fletch"
  quest 95955 "Stick 'Em"
  quest 96063 "Gaseous Gold"
  quest 96067 "Rock 'em and Sock 'em"
  quest 96103 "A Feast for Buzzards"
  quest 96104 "Song of the Strider"
  quest 96107 "Feathers for Fletching"
  quest 96108 "Poison Tips"
  quest 96109 "A Hunter's Quiver"
  quest 97332 "Twice Misplaced Trust"
  item 268647 "Big Ball o' Bait"
  item 268505 "Remote Explosive Charge"
  item 268632 "Beast Entrails"
  item 268664 "Rotflesh Mushroom"
  item 268506 "Lamora's Loot"
  item 268633 "Sea Monster's Head"

guide h-16a-riverglades
title: Chapter 16a: Riverglades (38-43)
group: Scorpio Leveling
games: forever
faction: horde
levels: 38-43
version: 15
next: h-17-stranglethorn

step "FLY Kargath to Undercity to pick up Armory of Sunnyglade before entering Riverglades." when game is forever and level >= 36 and zone is "Badlands" and quest 97884 is not active and quest 97884 is not completed
  label: cp100_armory_depart
  goto "Badlands" 4 44.8 radius=20 optional
  fly "Undercity"

step "ACCEPT [Armory of Sunnyglade] from Mirelle Tremayne in the War Quarter." when game is forever and level >= 36 and quest 97884 is not active and quest 97884 is not completed
  label: cp100_armory_accept
  requires: cp100_armory_depart
  goto "Undercity" 61.6 28.9 radius=20 optional
  accept 97884

step "FLY Undercity to Kargath, then follow the normal Riverglades route." when game is forever and level >= 36
  label: cp100_armory_return
  requires: cp100_armory_depart
  goto "Undercity" 63.3 48.6 radius=20 optional
  fly "Kargath"

step "FLY Kargath to Rog'mar if the Riverglades flight path is already known" when zone is "Badlands" and taxi "Rog'mar" is known
  label: cp31_fly_rogmar
  goto "Badlands" 4.0 44.8 radius=20 optional
  fly "Rog'mar"

step "Leave Kargath for the Riverglades." when taxi "Rog'mar" is not known
  label: rgh_entry01
  note: QUEST LOG: this chapter adds up to about 11 quests at once on top of what you carry in. Hand in completed quests first. Preserve planned deliveries and prerequisites; do not abandon them merely to create space. Walk west out of Kargath and follow the canyon trail north-west into the Riverglades highlands. It is a long ride (about 3,500 yards); Rog'mar has no flight path you know yet.
  goto "Riverglades" 12.3 5.9 radius=25

step "Ride to Rog'mar." when taxi "Rog'mar" is not known
  label: rgh_entry02
  goto "Riverglades" 21.3 18.2 radius=25

step "Ride to Rog'mar." when taxi "Rog'mar" is not known
  label: rgh_entry03
  goto "Riverglades" 27.5 20.9 radius=25

step "Ride to Rog'mar." when taxi "Rog'mar" is not known
  label: rgh_entry04
  goto "Riverglades" 31.7 30.1 radius=25

step "Ride to Rog'mar." when taxi "Rog'mar" is not known
  label: rgh_entry05
  goto "Riverglades" 32.3 39.5 radius=25
  note: Take the slope down from the highlands here. Do not jump from the cliffs further south.

step "Ride to Rog'mar." when taxi "Rog'mar" is not known
  label: rgh_entry06
  goto "Riverglades" 37.1 45.5 radius=25

step "Ride to Rog'mar." when taxi "Rog'mar" is not known
  label: rgh_entry07
  goto "Riverglades" 43.5 46.4 radius=25
  note: Sunnyglade is just south of this trail. Ride past the Twilight cultists for now; you come back for them.

step "Ride to Rog'mar." when taxi "Rog'mar" is not known
  label: rgh_entry08
  goto "Riverglades" 49.5 47.8 radius=25

step "Ride to Rog'mar." when taxi "Rog'mar" is not known
  label: rgh_entry09
  goto "Riverglades" 55.6 47.1 radius=25

step "TAKE FP Rog'mar from Grakna." when taxi "Rog'mar" is not known
  label: rgh_fp_rogmar
  goto "Riverglades" 59.1 45.5 radius=20 optional
  taxi "Rog'mar"

step "SET HEARTH with Innkeeper Toka."
  label: rgh_hearth_rogmar
  goto "Riverglades" 58.0 45.1 radius=20 optional
  hearth set
  note: Keep the hearthstone bound here for the whole chapter. You hearth back from Powderfuse Port at the end.

step "TURN IN [Report to Rog'mar] to Krom'rosh." when quest 95141 is active
  label: rgh_95141_turnin
  > SKIP [Eye of Mugg] if Krom'rosh offers it: it is a Krol'dok Stronghold dungeon quest.
  goto "Riverglades" 59.4 45.7 radius=20 optional
  turnin 95141

step "ACCEPT [A Message in Blood] from Krom'rosh." when quest 93786 is not completed and quest 93786 is not active
  label: rgh_93786_accept
  > SKIP [WANTED: Scoutmaster Vargas] and [WANTED: Ghostmaw] on the Rog'mar boards. Both targets are elite group targets.
  goto "Riverglades" 59.4 45.7 radius=20 optional
  accept 93786

step "Ride to the Meadowsbrook farm first if you are level 35." when level >= 35 and level < 36 and quest 93786 is active and quest 93786 is not complete
  label: cp81_meadow_in1
  goto "Riverglades" 55.0 64.0 radius=25
  note: Use the plains approach rather than passing the Alliance Southern Watch.

step "Follow the river approach to the farm." when level >= 35 and level < 36 and quest 93786 is active and quest 93786 is not complete
  label: cp81_meadow_in2
  goto "Riverglades" 50.8 72.7 radius=25

step "KILL 12 Meadowsbrook Farmhands for [A Message in Blood]." when level >= 35 and level < 36 and quest 93786 is active and quest 93786 is not complete
  label: cp81_meadow_kill
  goto "Riverglades" 45.5 79.8 radius=20 optional
  goto "Riverglades" 45.5 81.5 radius=20 optional
  complete 93786 objective=1
  > KILL 12 Meadowsbrook Farmhands.
  note: Level 35-36 targets. Avoid Alliance guards.

step "Return northeast across the river." when quest 93786 is active and quest 93786 is complete
  label: cp81_meadow_out1
  requires: cp81_meadow_in1
  goto "Riverglades" 50.8 72.7 radius=25

step "Continue to the plains and Rog'mar." when quest 93786 is active and quest 93786 is complete
  label: cp81_meadow_out2
  requires: cp81_meadow_in1
  goto "Riverglades" 55.0 64.0 radius=25

step "TURN IN [A Message in Blood] to Krom'rosh after the early farm circuit." when quest 93786 is active and quest 93786 is complete
  label: cp81_meadow_turn
  requires: cp81_meadow_in1
  goto "Riverglades" 59.4 45.7 radius=20 optional
  turnin 93786

step "ACCEPT [Food for the Taking] from Krom'rosh." when quest 93787 is not completed and quest 93787 is not active
  label: rgh_93787_accept
  goto "Riverglades" 59.4 45.7 radius=20 optional
  accept 93787

step "ACCEPT [A Gift From Our Enemies] from Krom'rosh." when quest 94480 is not completed and quest 94480 is not active
  label: rgh_94480_accept
  > SKIP [Hail the Dragonslayer] if you find the item that starts it. Scaldaron is an elite group target.
  goto "Riverglades" 59.4 45.7 radius=20 optional
  accept 94480

step "TURN IN [A Gift From Our Enemies] to Gorg." when quest 94480 is active
  label: rgh_94480_turnin
  goto "Riverglades" 58.6 44.6 radius=20 optional
  turnin 94480

step "ACCEPT [A Serving of Strength] from Gorg." when quest 94481 is not completed and quest 94481 is not active and quest 94480 is completed
  label: rgh_94481_accept
  goto "Riverglades" 58.6 44.6 radius=20 optional
  accept 94481

step "ACCEPT [Borrowed Blades] from Kreza Darkthorn." when quest 93788 is not completed and quest 93788 is not active
  label: rgh_93788_accept
  > SKIP [Key Ingredients] if Kreza offers it: it follows [Krol'dok Moulding], which drops from the elite Tunk in Krol'dok Stronghold.
  goto "Riverglades" 60.0 46.0 radius=20 optional
  accept 93788

step "ACCEPT [Bristle Hills Bandits] from Kreza Darkthorn." when quest 94535 is not completed and quest 94535 is not active
  label: rgh_94535_accept
  goto "Riverglades" 60.0 46.0 radius=20 optional
  accept 94535

step "TURN IN [Finding Tan'jani] to Tan'jani." when quest 95143 is active
  label: rgh_95143_turnin
  goto "Riverglades" 58.2 45.3 radius=20 optional
  turnin 95143

step "ACCEPT [Fetch 'n' Fletch] from Tan'jani." when quest 95951 is not completed and quest 95951 is not active
  label: rgh_95951_accept
  goto "Riverglades" 58.2 45.3 radius=20 optional
  accept 95951

step "ACCEPT [On the Other Side] from Tan'jani." when quest 95033 is not completed and quest 95033 is not active and level >= 40
  label: rgh_95033_accept
  goto "Riverglades" 58.2 45.3 radius=20 optional
  accept 95033
  note: Keep [On the Other Side]. You hand it in at Camp Mojache, Feralas, in chapter 19.

step "ACCEPT [Gnoll Infestation] from Neza Bloodsnout." when quest 94532 is not completed and quest 94532 is not active
  label: rgh_94532_accept
  > SKIP [Snargl's Snout]. Snargl is an elite group target.
  goto "Riverglades" 60.5 47.9 radius=20 optional
  accept 94532
  note: Neza Bloodsnout stands on the upper level of her hut. Take the ramp at 60.5, 47.7; the arrow cannot show floors.

step "ACCEPT [Feathers for Fletching] from Neza Bloodsnout." when quest 96107 is not completed and quest 96107 is not active
  label: rgh_96107_accept
  goto "Riverglades" 60.5 47.9 radius=20 optional
  accept 96107

step "Feed the trainees at the training grounds north of Rog'mar." when quest 94481 is active and quest 94481 is not complete
  label: rgh_94481_obj
  use 265066 when quest 94481 is active
  goto "Riverglades" 59.6 37.9 radius=20 optional
  goto "Riverglades" 60.4 35.0 radius=20 optional
  complete 94481 objective=1 when quest 94481 is active
  > USE the feed on 8 Rog'mar Trainees.
  note: Stay east of 57, 34: Krek the Noxious (elite) stands at the western camp. Blademaster Kaijo (elite) patrols near 58.5, 39.8.

step "TURN IN [A Serving of Strength] to Gorg." when (quest 94481 is active) and quest 94481 is complete
  label: rgh_94481_turnin
  goto "Riverglades" 58.6 44.6 radius=20 optional
  turnin 94481

step "ACCEPT [Gaseous Gold] from Sleebo Fizzlespout." when quest 96063 is not completed and quest 96063 is not active
  label: rgh_96063_accept
  goto "Riverglades" 68.1 48.6 radius=20 optional
  accept 96063

step "Kill Low Plains Buzzards east of Rog'mar." when quest 96107 is active and quest 96107 is not complete
  label: rgh_96107_obj
  goto "Riverglades" 65.5 45.4 radius=20 optional
  goto "Riverglades" 65.9 48.4 radius=20 optional
  complete 96107 objective=1 when quest 96107 is active
  > KILL Low Plains Buzzards and LOOT 6 Plains Buzzard Feathers.
  note: Only a few buzzards circle here; more fly over the southern plains at 64-68, 62-66.

step "ACCEPT [A Feast for Buzzards] from the Picked Carcass." when quest 96103 is not completed and quest 96103 is not active
  label: rgh_96103_accept
  goto "Riverglades" 61.7 58.9 radius=20 optional
  accept 96103

step "Gather Marsh Gas Vials at the vents." when quest 96063 is active and quest 96063 is not complete
  label: rgh_96063_obj
  goto "Riverglades" 61.0 59.0 radius=20 optional
  complete 96063 objective=1 when quest 96063 is active
  > LOOT 8 Marsh Gas Vials from Marsh Gas Vents at the water's edge.

step "Finish the buzzard feathers on the southern plains." when quest 96107 is active and quest 96107 is not complete
  label: rgh_96107_obj2
  goto "Riverglades" 64.3 62.5 radius=20 optional
  goto "Riverglades" 65.5 63.3 radius=20 optional
  complete 96107 objective=1 when quest 96107 is active
  > KILL Low Plains Buzzards and LOOT 6 Plains Buzzard Feathers.

step "TURN IN [Gaseous Gold] to Sleebo Fizzlespout." when (quest 96063 is active) and quest 96063 is complete
  label: rgh_96063_turnin
  goto "Riverglades" 68.1 48.6 radius=20 optional
  turnin 96063

step "ACCEPT [Rock 'em and Sock 'em] from Sleebo Fizzlespout." when quest 96067 is not completed and quest 96067 is not active and quest 96063 is completed
  label: rgh_96067_accept
  goto "Riverglades" 68.1 48.6 radius=20 optional
  accept 96067

step "Help Sleebo test his creation." when quest 96067 is active and quest 96067 is not complete
  label: rgh_96067_obj
  goto "Riverglades" 68.1 48.6 radius=20 optional
  complete 96067 when quest 96067 is active
  > Fight Sleebo's mechanical creation when he starts the test.

step "TURN IN [Rock 'em and Sock 'em] to Sleebo Fizzlespout." when quest 96067 is active
  label: rgh_96067_turnin
  goto "Riverglades" 68.1 48.6 radius=20 optional
  turnin 96067

step "TURN IN [Feathers for Fletching] to Neza Bloodsnout." when (quest 96107 is active) and quest 96107 is complete
  label: rgh_96107_turnin
  goto "Riverglades" 60.5 47.9 radius=20 optional
  turnin 96107
  note: Neza Bloodsnout stands on the upper level of her hut. Take the ramp at 60.5, 47.7; the arrow cannot show floors.

step "TURN IN [A Feast for Buzzards] to Neza Bloodsnout." when quest 96103 is active
  label: rgh_96103_turnin
  goto "Riverglades" 60.5 47.9 radius=20 optional
  turnin 96103

step "ACCEPT [Poison Tips] from Neza Bloodsnout." when quest 96108 is not completed and quest 96108 is not active and quest 96107 is completed
  label: rgh_96108_accept
  goto "Riverglades" 60.5 47.9 radius=20 optional
  accept 96108

step "ACCEPT [Song of the Strider] from Neza Bloodsnout." when quest 96104 is not completed and quest 96104 is not active and quest 96103 is completed
  label: rgh_96104_accept
  > SKIP [King of the Wild Plains] later. Ombassa is an elite group target.
  goto "Riverglades" 60.5 47.9 radius=20 optional
  accept 96104

step "Ride south-west along the river toward Turner's Logging Camp." when quest 93788 is active and quest 93788 is not complete
  label: rgh_sw1
  goto "Riverglades" 55.6 52.0 radius=25
  note: Freshwater crocolisks sit along this river. You come back for them with spears.

step "Ride south-west along the river toward Turner's Logging Camp." when quest 93788 is active and quest 93788 is not complete
  label: rgh_sw2
  goto "Riverglades" 49.0 55.0 radius=25

step "Turner's Logging Camp: axes and wood." when (quest 93788 is active and quest 93788 is not complete) or (quest 95951 is active and quest 95951 is not complete)
  label: rgh_turner
  goto "Riverglades" 42.2 58.3 radius=20 optional
  goto "Riverglades" 38.7 62.5 radius=20 optional
  complete 93788 objective=1 when quest 93788 is active
  > KILL Turner's Mill Lumberjacks and LOOT 10 Woodworker's Axes.
  use 271629 when quest 95951 is active and quest 95951 is not complete
  complete 95951 when quest 95951 is active
  > LOOT wood from the woodpiles around the camp and fletch it into 20 Makeshift Stickin' Spears.
  note: The woodpiles lie around the camp, mostly at 37.5-41.3, 60-66.

step "Kill gnolls in the Bristle Hills." when (quest 94532 is active and quest 94532 is not complete) or (quest 94535 is active and quest 94535 is not complete)
  label: rgh_gnolls
  goto "Riverglades" 30.8 62.8 radius=20 optional
  goto "Riverglades" 31.2 60.9 radius=20 optional
  goto "Riverglades" 23.4 66.6 radius=20 optional
  complete 94532 objective=1 when quest 94532 is active
  > KILL 8 Redridge Mystics.
  complete 94532 objective=2 when quest 94532 is active
  > KILL 8 Redridge Trappers.
  complete 94532 objective=3 when quest 94532 is active
  > KILL 6 Redridge Brutes.
  complete 94535 objective=1 when quest 94535 is active
  > LOOT 40 Stolen Ore from Redridge Mystics, Trappers, Brutes or Scouts; count the earlier kill objectives toward this collection.
  note: Mystics and trappers hold the hill camp; brutes patrol the western slope.

step "ACCEPT [Clear 'em Out] from Gelinda Coppergleam." when quest 95792 is not completed and quest 95792 is not active
  label: rgh_95792_accept
  goto "Riverglades" 30.2 68.9 radius=20 optional
  accept 95792

step "ACCEPT [Proof of Profit] from Gelinda Coppergleam." when quest 95934 is not completed and quest 95934 is not active
  label: rgh_95934_accept
  goto "Riverglades" 30.2 68.9 radius=20 optional
  accept 95934

step "Kill Cinderscale whelps and warriors and take the Cubic Draconia." when (quest 95792 is active and quest 95792 is not complete) or (quest 95934 is active and quest 95934 is not complete)
  label: rgh_cinderscale
  goto "Riverglades" 29.6 72.4 radius=20 optional
  goto "Riverglades" 30.1 73.4 radius=20 optional
  complete 95792 objective=1 when quest 95792 is active
  > KILL 8 Cinderscale Whelps.
  complete 95792 objective=2 when quest 95792 is active
  > KILL 4 Cinderscale Warriors.
  complete 95934 objective=1 when quest 95934 is active
  > LOOT the Cubic Draconia in the dragon den.

step "TURN IN [Clear 'em Out] to Gelinda Coppergleam." when (quest 95792 is active) and quest 95792 is complete
  label: rgh_95792_turnin
  goto "Riverglades" 30.2 68.9 radius=20 optional
  turnin 95792

step "TURN IN [Proof of Profit] to Gelinda Coppergleam." when (quest 95934 is active) and quest 95934 is complete
  label: rgh_95934_turnin
  goto "Riverglades" 30.2 68.9 radius=20 optional
  turnin 95934

step "Ride east to the Meadowsbrook farm." when (quest 93786 is active and quest 93786 is not complete) or (quest 93787 is active and quest 93787 is not complete)
  label: rgh_meadow_approach
  goto "Riverglades" 38.0 74.0 radius=25
  note: Alliance guards from the Southern Watch stand near 39.4, 74.8. Pass south of them.

step "Raid the Meadowsbrook farm." when (quest 93786 is active and quest 93786 is not complete) or (quest 93787 is active and quest 93787 is not complete)
  label: rgh_meadow
  goto "Riverglades" 45.5 79.8 radius=20 optional
  goto "Riverglades" 45.5 81.5 radius=20 optional
  complete 93786 objective=1 when quest 93786 is active
  > KILL 12 Meadowsbrook Farmhands.
  complete 93787 objective=1 when quest 93787 is active
  > LOOT 6 Feed Satchels around the farm.

step "Ride north-east across the river toward the plains." when (quest 93786 is active and quest 93786 is complete) or (quest 93787 is active and quest 93787 is complete)
  label: rgh_meadow_back1
  goto "Riverglades" 50.8 72.7 radius=25

step "Ride north-east across the river toward the plains." when (quest 93786 is active and quest 93786 is complete) or (quest 93787 is active and quest 93787 is complete)
  label: rgh_meadow_back2
  goto "Riverglades" 55.0 64.0 radius=25

step "Vipers and tallstriders on the plains." when (quest 96104 is active and quest 96104 is not complete) or (quest 96108 is active and quest 96108 is not complete)
  label: rgh_vipers
  goto "Riverglades" 62.3 59.2 radius=20 optional
  goto "Riverglades" 65.6 52.0 radius=20 optional
  complete 96108 objective=1 when quest 96108 is active
  > KILL Glade Vipers and LOOT 4 Glade Viper Venom.
  complete 96104 objective=1 when quest 96104 is active
  > KILL Roving Tallstriders and LOOT an Intact Tallstrider Beak.

step "TURN IN [A Message in Blood] to Krom'rosh." when (quest 93786 is active) and quest 93786 is complete
  label: rgh_93786_turnin
  goto "Riverglades" 59.4 45.7 radius=20 optional
  turnin 93786

step "TURN IN [Food for the Taking] to Krom'rosh." when (quest 93787 is active) and quest 93787 is complete
  label: rgh_93787_turnin
  goto "Riverglades" 59.4 45.7 radius=20 optional
  turnin 93787

step "ACCEPT [Show Them How It's Done] from Krom'rosh." when quest 94483 is not completed and quest 94483 is not active and quest 93786 is completed
  label: rgh_94483_accept
  goto "Riverglades" 59.4 45.7 radius=20 optional
  accept 94483

step "TURN IN [Borrowed Blades] to Kreza Darkthorn." when (quest 93788 is active) and quest 93788 is complete
  label: rgh_93788_turnin
  goto "Riverglades" 60.0 46.0 radius=20 optional
  turnin 93788

step "TURN IN [Bristle Hills Bandits] to Kreza Darkthorn." when (quest 94535 is active) and quest 94535 is complete
  label: rgh_94535_turnin
  goto "Riverglades" 60.0 46.0 radius=20 optional
  turnin 94535

step "ACCEPT [The Goblin Trader] from Kreza Darkthorn." when quest 93976 is not completed and quest 93976 is not active and quest 93788 is completed
  label: rgh_93976_accept
  goto "Riverglades" 60.0 46.0 radius=20 optional
  accept 93976

step "TURN IN [Fetch 'n' Fletch] to Tan'jani." when quest 95951 is active
  label: rgh_95951_turnin
  goto "Riverglades" 58.2 45.3 radius=20 optional
  turnin 95951

step "ACCEPT [Stick 'Em] from Tan'jani." when quest 95955 is not completed and quest 95955 is not active and quest 95951 is completed
  label: rgh_95955_accept
  goto "Riverglades" 58.2 45.3 radius=20 optional
  accept 95955

step "TURN IN [Gnoll Infestation] to Neza Bloodsnout." when (quest 94532 is active) and quest 94532 is complete
  label: rgh_94532_turnin
  goto "Riverglades" 60.5 47.9 radius=20 optional
  turnin 94532
  note: Neza Bloodsnout stands on the upper level of her hut. Take the ramp at 60.5, 47.7; the arrow cannot show floors.

step "TURN IN [Poison Tips] to Neza Bloodsnout." when (quest 96108 is active) and quest 96108 is complete
  label: rgh_96108_turnin
  goto "Riverglades" 60.5 47.9 radius=20 optional
  turnin 96108

step "TURN IN [Song of the Strider] to Neza Bloodsnout." when (quest 96104 is active) and quest 96104 is complete
  label: rgh_96104_turnin
  goto "Riverglades" 60.5 47.9 radius=20 optional
  turnin 96104

step "ACCEPT [A Hunter's Quiver] from Neza Bloodsnout." when quest 96109 is not completed and quest 96109 is not active and quest 96108 is completed
  label: rgh_96109_accept
  goto "Riverglades" 60.5 47.9 radius=20 optional
  accept 96109

step "Spear crocolisks along the river." when quest 95955 is active and quest 95955 is not complete
  label: rgh_95955_obj
  use 271639 when quest 95955 is active
  goto "Riverglades" 57.0 43.5 radius=20 optional
  goto "Riverglades" 54.8 49.5 radius=20 optional
  goto "Riverglades" 53.6 51.2 radius=20 optional
  complete 95955 objective=1 when quest 95955 is active
  > USE the Makeshift Stickin' Spears on 10 Freshwater Crocolisks.

step "Hunt lions on the central plains." when quest 96109 is active and quest 96109 is not complete
  label: rgh_96109_obj
  goto "Riverglades" 59.5 54.6 radius=20 optional
  goto "Riverglades" 58.3 52.4 radius=20 optional
  complete 96109 objective=1 when quest 96109 is active
  > KILL Wildplains Patriarchs or Huntresses and LOOT 6 Prized Lion Hides.

step "TURN IN [Stick 'Em] to Tan'jani." when (quest 95955 is active) and quest 95955 is complete
  label: rgh_95955_turnin
  goto "Riverglades" 58.2 45.3 radius=20 optional
  turnin 95955

step "TURN IN [A Hunter's Quiver] to Neza Bloodsnout." when (quest 96109 is active) and quest 96109 is complete
  label: rgh_96109_turnin
  goto "Riverglades" 60.5 47.9 radius=20 optional
  turnin 96109
  note: Neza Bloodsnout stands on the upper level of her hut. Take the ramp at 60.5, 47.7; the arrow cannot show floors.

step "Ride south across the plains toward the priests' camp." when quest 94483 is active and quest 94483 is not complete
  label: rgh_show1
  goto "Riverglades" 55.0 60.0 radius=25

step "Ride south across the plains toward the priests' camp." when quest 94483 is active and quest 94483 is not complete
  label: rgh_show2
  goto "Riverglades" 52.5 66.0 radius=25

step "Kill Farholde priests and scouts north of Farholde." when quest 94483 is active and quest 94483 is not complete
  label: rgh_94483_obj
  goto "Riverglades" 51.3 70.4 radius=20 optional
  goto "Riverglades" 52.1 69.9 radius=20 optional
  goto "Riverglades" 48.5 68.4 radius=20 optional
  complete 94483 objective=1 when quest 94483 is active
  > KILL 8 Farholde Priests.
  complete 94483 objective=2 when quest 94483 is active
  > KILL 12 Farholde Scouts.
  note: Stay north of 60, 78: Farholde town and its guards are Alliance. Keep any Farholde Scouting Report that drops; Krom'rosh takes it.

step "TURN IN [Show Them How It's Done] to Krom'rosh." when (quest 94483 is active) and quest 94483 is complete
  label: rgh_94483_turnin
  goto "Riverglades" 59.4 45.7 radius=20 optional
  turnin 94483

step "TURN IN [Farholde Scouting Report] to Krom'rosh." when quest 93971 is active
  label: rgh_93971_turnin
  goto "Riverglades" 59.4 45.7 radius=20 optional
  turnin 93971

step "ACCEPT [Encroaching Twilight] from Tran'gul." when quest 94672 is not completed and quest 94672 is not active and quest 94483 is completed
  label: rgh_94672_accept
  > SKIP [Tome of Twilight] if Tran'gul offers it: it is a Krol'dok Stronghold dungeon quest.
  goto "Riverglades" 59.6 44.0 radius=20 optional
  accept 94672

step "ACCEPT [Twilight Missives] from Tran'gul." when quest 94680 is not completed and quest 94680 is not active and quest 94483 is completed
  label: rgh_94680_accept
  goto "Riverglades" 59.6 44.0 radius=20 optional
  accept 94680

step "Ride west to Sunnyglade." when quest 94672 is active and quest 94672 is not complete
  label: rgh_sunny_approach
  goto "Riverglades" 55.6 47.1 radius=25

step "ACCEPT [Biting the Hand] from Fuzzle." when quest 94961 is not completed and quest 94961 is not active
  label: rgh_94961_accept
  goto "Riverglades" 47.4 51.5 radius=20 optional
  accept 94961

step "Kill Twilight cultists in Sunnyglade." when (quest 94672 is active and quest 94672 is not complete) or (quest 94680 is active and quest 94680 is not complete) or (quest 94961 is active and quest 94961 is not complete)
  label: rgh_sunny_kill
  goto "Riverglades" 50.0 49.6 radius=20 optional
  goto "Riverglades" 47.6 48.0 radius=20 optional
  goto "Riverglades" 47.1 48.4 radius=20 optional
  complete 94672 objective=1 when quest 94672 is active
  > KILL 8 Twilight Raiders.
  complete 94672 objective=2 when quest 94672 is active
  > KILL 8 Twilight Shadowmancers.
  complete 94672 objective=3 when quest 94672 is active
  > KILL 8 Twilight Neophytes.
  complete 94680 objective=1 when quest 94680 is active
  > LOOT 3 Twilight Missives from Shadowmancers.
  complete 94961 objective=1 when quest 94961 is active
  > LOOT 20 Twilight Finger Bones from Twilight Raiders, Shadowmancers or Neophytes; reuse the required cultist kills.

step "Recover the Tremayne family blacksmithing book from the Sunnyglade forge" when game is forever and quest 97884 is active and quest 97884 is not complete
  label: cp30_armory_book
  goto "Riverglades" 46.9 49.9 radius=20 optional
  collect 278868 count=1 for=97884
  complete 97884 when item 278868 >= 1
  note: The supplied Forever Combo locates the book in the forge west of the ritual circles. Carry it to Undercity in Chapter 20.

step "TURN IN [Biting the Hand] to Fuzzle." when (quest 94961 is active) and quest 94961 is complete
  label: rgh_94961_turnin
  goto "Riverglades" 47.4 51.5 radius=20 optional
  turnin 94961

step "ACCEPT [Biting the Hand] from Fuzzle." when quest 94963 is not completed and quest 94963 is not active and quest 94961 is completed
  label: rgh_94963_accept
  goto "Riverglades" 47.4 51.5 radius=20 optional
  accept 94963

step "ESCORT Fuzzle west from his cage to his treasure at the edge of Sunnyglade." when quest 94963 is active and quest 94963 is not complete
  label: rgh_94963_obj
  goto "Riverglades" 47.2 51.2 radius=20 optional
  > Follow Fuzzle west; defend him from Twilight cultists. Do not attack Fuzzle.
  goto "Riverglades" 41.6 47.7 radius=20 optional
  complete 94963 objective=1 when quest 94963 is active
  note: Stay with Fuzzle until the escort objective completes at his treasure.

step "TURN IN [Biting the Hand] to Fuzzle's Treasure." when (quest 94963 is active) and quest 94963 is complete
  label: rgh_94963_turnin
  goto "Riverglades" 41.6 47.7 radius=20 optional
  turnin 94963

step "TURN IN [Encroaching Twilight] to Tran'gul." when (quest 94672 is active) and quest 94672 is complete
  label: rgh_94672_turnin
  goto "Riverglades" 59.6 44.0 radius=20 optional
  turnin 94672

step "TURN IN [Twilight Missives] to Tran'gul." when (quest 94680 is active) and quest 94680 is complete
  label: rgh_94680_turnin
  goto "Riverglades" 59.6 44.0 radius=20 optional
  turnin 94680

step "ACCEPT [Digging for Answers] from Tran'gul." when quest 94727 is not completed and quest 94727 is not active and quest 94680 is completed
  label: rgh_94727_accept
  goto "Riverglades" 59.6 44.0 radius=20 optional
  accept 94727

step "Find Clubtoe at the cave mouth in Sunnyglade." when quest 94727 is active and quest 94727 is not complete
  label: rgh_94727_obj
  goto "Riverglades" 50.0 47.0 radius=20 optional
  complete 94727 objective=1 when quest 94727 is active
  > Defeat Clubtoe; he gives up and talks.

step "TURN IN [Digging for Answers] to Clubtoe." when (quest 94727 is active) and quest 94727 is complete
  label: rgh_94727_turnin
  goto "Riverglades" 50.0 47.0 radius=20 optional
  turnin 94727
  note: Clubtoe stands just inside the cave mouth, below the hilltop. Walk in at 49.9, 46.2.

step "ACCEPT [The Purple Ones] from Clubtoe." when quest 95417 is not completed and quest 95417 is not active and quest 94727 is completed
  label: rgh_95417_accept
  goto "Riverglades" 50.0 47.0 radius=20 optional
  accept 95417

step "ACCEPT [Sickening Lights] from Clubtoe." when quest 95602 is not completed and quest 95602 is not active and quest 94727 is completed and level >= 36
  label: rgh_95602_accept
  goto "Riverglades" 50.0 47.0 radius=20 optional
  accept 95602
  note: Verified level 36 and prerequisite Digging for Answers. Pick up beside The Purple Ones before entering the ritual chambers.

step "Enter the cave under Sunnyglade." when (quest 95417 is active) or (quest 95601 is active and quest 95601 is not complete) or (quest 95602 is active and quest 95602 is not complete)
  label: rgh_cave_in1
  goto "Riverglades" 49.9 46.2 radius=10
  note: The tunnel spirals down. Follow these waypoints; the arrow is flat and cannot show depth.

step "Follow the tunnel down." when (quest 95417 is active) or (quest 95601 is active and quest 95601 is not complete) or (quest 95602 is active and quest 95602 is not complete)
  label: rgh_cave_in2
  goto "Riverglades" 49.9 47.4 radius=10

step "Follow the tunnel down." when (quest 95417 is active) or (quest 95601 is active and quest 95601 is not complete) or (quest 95602 is active and quest 95602 is not complete)
  label: rgh_cave_in3
  goto "Riverglades" 49.6 47.6 radius=10

step "Enter the upper chamber." when (quest 95417 is active) or (quest 95601 is active and quest 95601 is not complete) or (quest 95602 is active and quest 95602 is not complete)
  label: rgh_cave_in4
  goto "Riverglades" 48.6 48.8 radius=10

step "TURN IN [The Purple Ones] to a Twilight Brute." when quest 95417 is active
  label: rgh_95417_turnin
  goto "Riverglades" 48.0 47.7 radius=20 optional
  turnin 95417
  note: The quest ends at one of the Twilight Brutes in the upper chamber of the cave.

step "ACCEPT [The Purple Ones] from the Twilight Brute." when quest 95601 is not completed and quest 95601 is not active and quest 95417 is completed
  label: rgh_95601_accept
  goto "Riverglades" 48.0 47.7 radius=20 optional
  accept 95601

step "Continue down to the ritual chambers." when (quest 95417 is active) or (quest 95601 is active and quest 95601 is not complete) or (quest 95602 is active and quest 95602 is not complete)
  label: rgh_cave_in5
  goto "Riverglades" 48.9 49.7 radius=10

step "Ritual chambers: brutes, ritualists and ritual circles." when (quest 95601 is active and quest 95601 is not complete) or (quest 95602 is active and quest 95602 is not complete)
  label: rgh_cave_obj
  goto "Riverglades" 48.7 49.7 radius=20 optional
  goto "Riverglades" 47.0 52.3 radius=20 optional
  complete 95601 objective=1 when quest 95601 is active
  > KILL 5 Empowered Brutes.
  complete 95601 objective=2 when quest 95601 is active
  > KILL 10 Twilight Ritualists.
  complete 95602 when quest 95602 is active
  > DESTROY 5 Twilight Ritual Circles in the lowest chambers.

step "Climb back out of the cave." when (quest 95601 is active and quest 95601 is complete) or (quest 95602 is active and quest 95602 is complete)
  label: rgh_cave_out1
  goto "Riverglades" 48.9 49.7 radius=10

step "Climb back out of the cave." when (quest 95601 is active and quest 95601 is complete) or (quest 95602 is active and quest 95602 is complete)
  label: rgh_cave_out2
  goto "Riverglades" 48.6 48.8 radius=10

step "Climb back through the connecting tunnel." when (quest 95601 is active and quest 95601 is complete) or (quest 95602 is active and quest 95602 is complete)
  label: cp31_cave_out_middle
  goto "Riverglades" 49.6 47.6 radius=10

step "Climb back out of the cave." when (quest 95601 is active and quest 95601 is complete) or (quest 95602 is active and quest 95602 is complete)
  label: rgh_cave_out3
  goto "Riverglades" 49.9 47.4 radius=10

step "Climb back out of the cave." when (quest 95601 is active and quest 95601 is complete) or (quest 95602 is active and quest 95602 is complete)
  label: rgh_cave_out4
  goto "Riverglades" 49.9 46.2 radius=10

step "TURN IN [The Purple Ones] to Clubtoe." when (quest 95601 is active) and quest 95601 is complete
  label: rgh_95601_turnin
  goto "Riverglades" 50.0 47.0 radius=20 optional
  turnin 95601
  note: SKIP [Twilight No More!]: elite Chogg’Zac. Its dependent Clugfist campaign is not baseline solo XP; manually accepted group content retains the existing route.

step "TURN IN [Sickening Lights] to Clubtoe." when quest 95602 is active and quest 95602 is complete
  label: rgh_95602_turnin
  goto "Riverglades" 50.0 47.0 radius=20 optional
  turnin 95602
  note: SKIP [Twilight No More!] if offered: elite cave encounter.

step "Go back into the Sunnyglade cave for Chogg'Zac." when quest 95427 is active and quest 95427 is not complete
  label: rgh_tnm_in1
  goto "Riverglades" 49.9 46.2 radius=10

step "Follow the tunnel down." when quest 95427 is active and quest 95427 is not complete
  label: rgh_tnm_in2
  goto "Riverglades" 49.9 47.4 radius=10

step "Follow the tunnel down." when quest 95427 is active and quest 95427 is not complete
  label: rgh_tnm_in3
  goto "Riverglades" 49.6 47.6 radius=10

step "Through the upper chamber." when quest 95427 is active and quest 95427 is not complete
  label: rgh_tnm_in4
  goto "Riverglades" 48.6 48.8 radius=10

step "Down to the ritual chambers." when quest 95427 is active and quest 95427 is not complete
  label: rgh_tnm_in5
  goto "Riverglades" 48.9 49.7 radius=10

step "KILL Chogg'Zac at the far end of the cave." when quest 95427 is active and quest 95427 is not complete
  label: rgh_95427_obj
  goto "Riverglades" 47.0 52.3 radius=20 optional
  complete 95427 objective=2 when quest 95427 is active
  > LOOT Chogg's Head.
  complete 95427 objective=1 when quest 95427 is active
  > LOOT Zac's Head (it does not always drop; kill him again after his respawn if needed).
  note: Chogg'Zac waits at the far end of the cave, beyond the ritual chambers. Clear the ritualists first; a rock on the right side of the last chamber blocks line of sight to the casters. Zac's Head does not always drop. If he is too strong for you, ABANDON [Twilight No More!] in your quest log and walk back out the way you came in: these cave steps disappear and the guide carries on to the coast.

step "Climb back out of the cave." when quest 95427 is active and quest 95427 is complete
  label: rgh_tnm_out1
  goto "Riverglades" 48.9 49.7 radius=10

step "Climb back out of the cave." when quest 95427 is active and quest 95427 is complete
  label: rgh_tnm_out2
  goto "Riverglades" 48.6 48.8 radius=10

step "Climb back out of the cave." when quest 95427 is active and quest 95427 is complete
  label: rgh_tnm_out3
  goto "Riverglades" 49.9 47.4 radius=10

step "Climb back out of the cave." when quest 95427 is active and quest 95427 is complete
  label: rgh_tnm_out4
  goto "Riverglades" 49.9 46.2 radius=10

step "TURN IN [Twilight No More!] to Clubtoe." when (quest 95427 is active and quest 95427 is complete) and quest 95427 is complete
  label: rgh_95427_turnin
  goto "Riverglades" 50.0 47.0 radius=20 optional
  turnin 95427

step "ACCEPT [Spread the Word] from Clubtoe." when quest 95418 is not completed and quest 95418 is not active and quest 95427 is completed
  label: rgh_95418_accept
  goto "Riverglades" 50.0 47.0 radius=20 optional
  accept 95418

step "TURN IN [Spread the Word] to Tran'gul." when quest 95418 is active
  label: rgh_95418_turnin
  goto "Riverglades" 59.6 44.0 radius=20 optional
  turnin 95418
  note: Rog'mar is on your way east from Sunnyglade.

step "ACCEPT [Land of Giants] from Tran'gul." when quest 95420 is not completed and quest 95420 is not active and quest 95418 is completed
  label: rgh_95420_accept
  goto "Riverglades" 59.6 44.0 radius=20 optional
  accept 95420
  note: Keep [Land of Giants]: you hand Chogg's Head to Clugfist at Bolder'ok on the Eastsea trip.

step "Ride south-east across the plains toward the coast." when quest 95260 is not completed and quest 95260 is not active and quest 95118 is not completed and quest 95118 is not active
  label: rgh_east1
  goto "Riverglades" 64.0 52.0 radius=25

step "Ride south-east across the plains toward the coast." when quest 95260 is not completed and quest 95260 is not active and quest 95118 is not completed and quest 95118 is not active
  label: rgh_east2
  goto "Riverglades" 70.0 58.0 radius=25

step "ACCEPT [Terrors From the Deep] from the Painted Hide." when quest 95260 is not completed and quest 95260 is not active and level >= 38
  label: rgh_95260_accept
  goto "Riverglades" 72.4 61.9 radius=20 optional
  accept 95260
  note: The hide lies on the shore rocks.

step "TURN IN [Terrors From the Deep] to Argo Brinewhistle." when quest 95260 is active
  label: rgh_95260_turnin
  goto "Riverglades" 79.9 52.6 radius=20 optional
  turnin 95260

step "ACCEPT [It Takes Guts] from Argo Brinewhistle." when quest 95261 is not completed and quest 95261 is not active and quest 95260 is completed
  label: rgh_95261_accept
  goto "Riverglades" 79.9 52.6 radius=20 optional
  accept 95261

step "TURN IN [Twice Misplaced Trust] to Wharfmaster Whizzbuzz." when quest 97332 is active
  label: rgh_97332_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 97332

step "ACCEPT [Saltwater Savages] from Wharfmaster Whizzbuzz." when quest 95118 is not completed and quest 95118 is not active
  label: rgh_95118_accept
  goto "Riverglades" 79.5 52.7 radius=20 optional
  accept 95118

step "ACCEPT [Unfriendly Competition] from Wharfmaster Whizzbuzz." when quest 95119 is not completed and quest 95119 is not active and level >= 38
  label: rgh_95119_accept
  goto "Riverglades" 79.5 52.7 radius=20 optional
  accept 95119

step "ACCEPT [A Taste of the Sea] from Fimbo Greasemitz." when quest 95121 is not completed and quest 95121 is not active
  label: rgh_95121_accept
  > SKIP [Not My Circus] if it is offered at the port. It is a Cooking quest.
  goto "Riverglades" 78.8 54.0 radius=20 optional
  accept 95121

step "ACCEPT [WANTED: Trapclaw] from the WANTED! board." when quest 95254 is not completed and quest 95254 is not active
  label: rgh_95254_accept
  > SKIP [WANTED: Old Rot-Chum] on the same board. He is an elite group target.
  goto "Riverglades" 78.5 53.9 radius=20 optional
  accept 95254

step "TURN IN [The Goblin Trader] to Friz Frazzlespark." when quest 93976 is active
  label: rgh_93976_turnin
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 93976

step "TURN IN [Overseas Delivery] to Friz Frazzlespark." when quest 95144 is active
  label: rgh_95144_turnin
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95144

step "TURN IN [Lost Shipping Crate] to Friz Frazzlespark." when quest 94895 is active
  label: rgh_94895_turnin
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 94895

step "TURN IN [Lost Shipping Crate] to Friz Frazzlespark." when quest 94930 is active
  label: rgh_94930_turnin
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 94930

step "ACCEPT [Smuggler's Paradise] from Friz Frazzlespark." when quest 95288 is not completed and quest 95288 is not active and quest 93976 is completed and level >= 38
  label: rgh_95288_accept
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95288
  note: For the Horde this follows [The Goblin Trader] (Borrowed Blades, The Goblin Trader, Smuggler's Paradise).

step "ACCEPT [Frazzlespark's Crate] from Friz Frazzlespark." when quest 95062 is not completed and quest 95062 is not active
  label: rgh_95062_accept
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95062

step "ACCEPT [I Know a Guy] from Friz Frazzlespark." when quest 95295 is not completed and quest 95295 is not active and quest 95294 is completed
  label: rgh_95295_accept
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95295
  note: Keep [I Know a Guy]. You hand it in at Booty Bay in chapter 17.

step "AS YOU GO: Beast Entrails for [It Takes Guts]." when quest 95261 is active and quest 95261 is not complete
  label: rgh_95261_carry
  sticky
  complete 95261 objective=1
  > LOOT 15 Beast Entrails from beasts as you follow the route.
  note: Reuse Mature Paletusk kills for Paletusk Harvesting; if short, finish on Young Paletusks and Plains Prowlers at the later marked ridge.

step "Hunt Trapclaw and the shore crawler by the docks." when (quest 95121 is active and quest 95121 is not complete) or (quest 95254 is active and quest 95254 is not complete)
  label: rgh_docks
  goto "Riverglades" 79.5 53.5 radius=20 optional
  goto "Riverglades" 78.5 49.6 radius=20 optional
  complete 95254 objective=1 when quest 95254 is active
  > KILL Trapclaw under the Powderfuse docks and LOOT Trapclaw's Pincer.
  complete 95121 objective=2 when quest 95121 is active
  > LOOT Sand Crawler Meat from crawlers.
  note: Trapclaw lurks at the water line under the docks (79.5, 53.5).

step "TURN IN [WANTED: Trapclaw] to Fimbo Greasemitz." when (quest 95254 is active) and quest 95254 is complete
  label: rgh_95254_turnin
  goto "Riverglades" 78.8 54.0 radius=20 optional
  turnin 95254

step "Murlocs and crawlers on the Eastwind shore." when (quest 95118 is active and quest 95118 is not complete) or (quest 95121 is active and quest 95121 is not complete)
  label: rgh_se_shore
  goto "Riverglades" 74.5 68.8 radius=20 optional
  goto "Riverglades" 66.1 74.6 radius=20 optional
  complete 95118 objective=1 when quest 95118 is active
  > KILL 8 Murloc Warriors.
  complete 95118 objective=2 when quest 95118 is active
  > KILL 8 Murloc Oracles.
  complete 95121 objective=1 when quest 95121 is active
  > LOOT 12 Saltwater Murloc Eyes from Murloc Warriors or Oracles; reuse the required murloc kills.
  complete 95121 objective=2 when quest 95121 is active
  > LOOT 6 Sand Crawler Meat from Sand Crawlers.

step "TURN IN [Saltwater Savages] to Wharfmaster Whizzbuzz." when (quest 95118 is active) and quest 95118 is complete
  label: rgh_95118_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 95118

step "TURN IN [A Taste of the Sea] to Fimbo Greasemitz." when (quest 95121 is active) and quest 95121 is complete
  label: rgh_95121_turnin
  goto "Riverglades" 78.8 54.0 radius=20 optional
  turnin 95121

step "LEVEL CHECK: the next Powderfuse circuit requires level 38." when level < 38 and quest 95260 is not completed and quest 95260 is not active
  label: cp84_coast_level38
  note: Remaining level-38 quest circuit is deferred until eligible. Development checkpoint: no verified additional route is yet available at this gate.

step "ACCEPT [Terrors From the Deep] from the Painted Hide." when quest 95260 is not completed and quest 95260 is not active and level >= 38
  label: cp84_late_rgh_95260_accept
  goto "Riverglades" 72.4 61.9 radius=20 optional
  accept 95260
  note: After finishing the shore quests, take the path back to the painted hide if it was not available on arrival.

step "TURN IN [Terrors From the Deep] to Argo Brinewhistle." when quest 95260 is active
  label: cp84_late_rgh_95260_turnin
  goto "Riverglades" 79.9 52.6 radius=20 optional
  turnin 95260

step "ACCEPT [It Takes Guts] from Argo Brinewhistle." when quest 95261 is not completed and quest 95261 is not active and quest 95260 is completed
  label: cp84_late_rgh_95261_accept
  goto "Riverglades" 79.9 52.6 radius=20 optional
  accept 95261

step "ACCEPT [Unfriendly Competition] from Wharfmaster Whizzbuzz." when quest 95119 is not completed and quest 95119 is not active and level >= 38
  label: cp84_late_rgh_95119_accept
  goto "Riverglades" 79.5 52.7 radius=20 optional
  accept 95119

step "ACCEPT [Smuggler's Paradise] from Friz Frazzlespark." when quest 95288 is not completed and quest 95288 is not active and quest 93976 is completed and level >= 38
  label: cp84_late_rgh_95288_accept
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95288
  note: For the Horde this follows [The Goblin Trader] (Borrowed Blades, The Goblin Trader, Smuggler's Paradise).

step "Follow the coast north toward the Eastsea camp." when quest 95119 is active and quest 95119 is not complete
  label: rgh_north1
  goto "Riverglades" 80.8 41.5 radius=25

step "Ride north-west up to Bolder'ok." when quest 95420 is active
  label: rgh_bolderok_up
  goto "Riverglades" 72.0 32.0 radius=25
  note: Twilight Maulers and Firecallers hold the slope below the ogre camp. You come back through them with Clugfist's quest.

step "ACCEPT [Drive Them Back] from Na'zok." when level >= 38 and quest 95163 is not completed and quest 95163 is not active and quest 95420 is active
  label: rgh_95163_accept
  goto "Riverglades" 70.5 27.9 radius=20 optional
  accept 95163
  note: Na'zok's farm is on the way up.

step "ACCEPT [Paletusk Harvesting] from Na'zok." when level >= 38 and quest 95162 is not completed and quest 95162 is not active and quest 95420 is active
  label: rgh_95162_accept
  goto "Riverglades" 70.5 27.9 radius=20 optional
  accept 95162

step "TURN IN [Land of Giants] to Clugfist." when quest 95420 is active
  label: rgh_95420_turnin
  > SKIP [Bloodmaster's Ring] and [Pay to Play] (Jezap Jinglesprocket): they lead into elite arena fights. Gobam's [Our Ogre Friend], [A Boar's Delight] and [A Treat for a Friend] belong to the same arena chain.
  goto "Riverglades" 64.5 14.6 radius=20 optional
  turnin 95420
  note: Clugfist is the ogre chieftain at the top of Bolder'ok.

step "ACCEPT [Might Makes Right] from Clugfist." when quest 95424 is not completed and quest 95424 is not active and quest 95420 is completed
  label: rgh_95424_accept
  goto "Riverglades" 64.5 14.6 radius=20 optional
  accept 95424

step "ACCEPT [Unworthy Champion] from Clugfist." when quest 95425 is not completed and quest 95425 is not active and quest 95420 is completed
  label: rgh_95425_accept
  goto "Riverglades" 64.5 14.6 radius=20 optional
  accept 95425

step "Bolder'ok slope: Twilight Maulers and Firecallers." when quest 95424 is active and quest 95424 is not complete
  label: rgh_bolderok_kill
  goto "Riverglades" 71.9 33.4 radius=20 optional
  goto "Riverglades" 76.0 30.5 radius=20 optional
  complete 95424 objective=1 when quest 95424 is active
  > KILL 7 Twilight Maulers.
  complete 95424 objective=2 when quest 95424 is active
  > KILL 7 Twilight Firecallers.
  note: Maulers: 66-79, 31-35. Firecallers: 74-79, 26-31, further up the slope toward the pirate camp. Kill any Mature Paletusk you pass for Na'zok's meat; the guide finishes the paletusks on the way back.

step "Eastsea pirate camp." when (quest 95119 is active and quest 95119 is not complete) or (quest 95261 is active and quest 95261 is not complete) or (quest 95288 is active and quest 95288 is not complete) or (quest 95425 is active and quest 95425 is not complete)
  label: rgh_eastsea
  goto "Riverglades" 78.7 27.5 radius=20 optional
  goto "Riverglades" 74.5 25.8 radius=20 optional
  complete 95119 objective=1 when quest 95119 is active
  > KILL 10 Eastsea Buccaneers.
  complete 95119 objective=2 when quest 95119 is active
  > KILL 10 Eastsea Musketeers.
  complete 95288 objective=1 when quest 95288 is active
  > LOOT 8 Smuggled Goods from Buccaneers and Musketeers.
  complete 95261 objective=2 when quest 95261 is active
  > LOOT 8 Rotflesh Mushrooms west of the camp (73.5-75.7, 24.5-27).
  complete 95425 objective=1 when quest 95425 is active
  > KILL Klunk, who wanders the camp (74.8, 26.1), and LOOT his trophy (it does not always drop).
  note: Smuggled Goods drop slowly; the island between the two ships (89.3, 28.5) is a good spot. Without [Unworthy Champion] leave Klunk alone.

step "Gather Rotflesh Mushrooms west of the camp." when quest 95261 is active and quest 95261 is not complete and item 268664 < 8
  label: rgh_mushrooms
  goto "Riverglades" 74.5 25.8 radius=20 optional
  collect 268664 count=8 for=95261
  > Loot 8 Rotflesh Mushrooms.
  note: Search the ground from 73.5, 24.5 to 75.7, 27.0.

step "ACCEPT [Drive Them Back] from Na'zok." when level >= 38 and quest 95163 is not completed and quest 95163 is not active
  label: rgh_95163_accept_late
  goto "Riverglades" 70.5 27.9 radius=20 optional
  accept 95163
  note: Na'zok's farm is 200 yards west of the mushrooms.

step "ACCEPT [Paletusk Harvesting] from Na'zok." when level >= 38 and quest 95162 is not completed and quest 95162 is not active
  label: rgh_95162_accept_late
  goto "Riverglades" 70.5 27.9 radius=20 optional
  accept 95162

step "Paletusks around Na'zok's farm." when (quest 95162 is active and quest 95162 is not complete) or (quest 95163 is active and quest 95163 is not complete)
  label: rgh_nazok_late
  use 268521 when quest 95163 is active
  goto "Riverglades" 69.1 32.7 radius=20 optional
  goto "Riverglades" 72.0 38.0 radius=20 optional
  complete 95162 objective=1 when quest 95162 is active
  > KILL Mature Paletusks and LOOT 10 Chunks of Boar Meat (the small ones give none).
  complete 95163 objective=1 when quest 95163 is active
  > USE the Swineherd's Staff on 10 Young Paletusks (around 72, 38). If one turns enraged, kill it or run away; it gives no credit.
  note: Mature Paletusks: 66.7 30.7, 69.1 32.7, 69.9 33.5; wait for respawns. The meat drops slowly; Chunks of Boar Meat are also sold on the Auction House. Look for Young Paletusks around 72, 38. Do not cross south to Farholde for them: it is Alliance ground.

step "TURN IN [Paletusk Harvesting] to Na'zok." when quest 95162 is active and quest 95162 is complete
  label: rgh_95162_turnin
  goto "Riverglades" 70.5 27.9 radius=20 optional
  turnin 95162

step "TURN IN [Drive Them Back] to Na'zok." when quest 95163 is active and quest 95163 is complete
  label: rgh_95163_turnin
  goto "Riverglades" 70.5 27.9 radius=20 optional
  turnin 95163
  note: SKIP [Jom-jom’s Escape]: optional cave escort at 73.4, 24.6. If manually accepted, its existing completion and turn-in remain available.

step "ESCORT Jom-jom up to Clugfist." when quest 94556 is active and quest 94556 is not complete
  label: rgh_94556_escort
  goto "Riverglades" 64.5 14.6 radius=20 optional
  optional
  complete 94556
  > Stay close to Jom-jom and fight off anything that attacks him.
  note: If the escort fails, abandon [Jom-jom's Escape] and take it again from Jom-jom (73.4, 24.6), or leave it out.

step "TURN IN [Jom-jom's Escape] to Clugfist." when (quest 94556 is active and quest 94556 is complete) and quest 94556 is complete
  label: rgh_94556_turnin
  goto "Riverglades" 64.5 14.6 radius=20 optional
  turnin 94556

step "TURN IN [Might Makes Right] to Clugfist." when quest 95424 is active and quest 95424 is complete
  label: rgh_95424_turnin
  goto "Riverglades" 64.5 14.6 radius=20 optional
  turnin 95424

step "TURN IN [Unworthy Champion] to Clugfist." when quest 95425 is active and quest 95425 is complete
  label: rgh_95425_turnin
  goto "Riverglades" 64.5 14.6 radius=20 optional
  turnin 95425

step "ACCEPT [Clugfist's Decree] from Clugfist." when quest 95428 is not completed and quest 95428 is not active and quest 95424 is completed
  label: rgh_95428_accept
  goto "Riverglades" 64.5 14.6 radius=20 optional
  accept 95428
  note: Keep [Clugfist's Decree]: Krom'rosh takes it at Rog'mar when you hearth back at the end of the chapter.

step "ACCEPT [Step One: Rock] from Hamur." when quest 95183 is not completed and quest 95183 is not active and quest 95424 is completed and quest 95425 is completed and level >= 38
  label: rgh_95183_accept
  goto "Riverglades" 67.1 21.5 radius=20 optional
  accept 95183
  note: Hamur stands at the Bolder'ok river edge; this quest requires both Clugfist quests.

step "LOOT Good Rocks from the Rock Piles by the river." when quest 95183 is active and quest 95183 is not complete
  label: rgh_95183_obj
  goto "Riverglades" 65.3 24.9 radius=20 optional
  complete 95183 objective=1 when quest 95183 is active
  > LOOT 10 Good Rocks from the big Rock Piles (about one Good Rock per two Bad Rocks; destroy the Bad Rocks).
  note: Rock Piles line the shallow river edge near Hamur (one at 65.3, 24.9).

step "TURN IN [Step One: Rock] to Hamur." when quest 95183 is active and quest 95183 is complete
  label: rgh_95183_turnin
  > SKIP [Step Two: More Rock]: it needs 10 Heavy Weightstones (Blacksmithing).
  goto "Riverglades" 67.1 21.5 radius=20 optional
  turnin 95183

step "Ride back south along the coast to Powderfuse Port." when quest 95119 is active and quest 95119 is complete
  label: rgh_south1
  goto "Riverglades" 80.8 41.5 radius=25

step "TURN IN [Unfriendly Competition] to Wharfmaster Whizzbuzz." when (quest 95119 is active) and quest 95119 is complete
  label: rgh_95119_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 95119

step "ACCEPT [Unchecked Expansion] from Wharfmaster Whizzbuzz." when quest 95122 is not completed and quest 95122 is not active and quest 95119 is completed
  label: rgh_95122_accept
  goto "Riverglades" 79.5 52.7 radius=20 optional
  accept 95122

step "ACCEPT [A Blast Ye Scurvy Dogs!] from Wharfmaster Whizzbuzz." when quest 95123 is not completed and quest 95123 is not active and quest 95119 is completed
  label: rgh_95123_accept
  goto "Riverglades" 79.5 52.7 radius=20 optional
  accept 95123

step "TURN IN [Smuggler's Paradise] to Friz Frazzlespark." when (quest 95288 is active) and quest 95288 is complete
  label: rgh_95288_turnin
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95288

step "ACCEPT [Smuggler's Special] from Friz Frazzlespark." when quest 95293 is not completed and quest 95293 is not active and quest 95288 is completed
  label: rgh_95293_accept
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95293

step "Finish gathering Beast Entrails before returning to Argo." when quest 95261 is active and quest 95261 is not complete
  label: rgh_entrails
  goto "Riverglades" 72.4 39.9 radius=20 optional
  goto "Riverglades" 72.7 40.5 radius=20 optional
  goto "Riverglades" 73.0 40.45 radius=20 optional
  goto "Riverglades" 73.0 41.0 radius=20 optional
  collect 268632 count=15 for=95261
  complete 95261 objective=1
  > KILL Young Paletusks and Plains Prowlers until you have 15 Beast Entrails.
  note: The ridge stays away from the port bruisers and the roaming rare elite Gul'gash.

step "TURN IN [It Takes Guts] to Argo Brinewhistle." when quest 95261 is active and quest 95261 is complete
  label: rgh_95261_turnin
  goto "Riverglades" 79.9 52.6 radius=20 optional
  turnin 95261

step "ACCEPT [The Monster Surfaces] from Argo Brinewhistle." when quest 95267 is not completed and quest 95267 is not active and quest 95261 is completed and level >= 38
  label: rgh_95267_accept
  goto "Riverglades" 79.9 52.6 radius=20 optional
  accept 95267
  note: Keep the bait in your bags for the wreckage south of the port.

step "Use the bait at fresh wreckage near the murloc islands." when quest 95267 is active and quest 95267 is not complete
  label: rgh_monster
  goto "Riverglades" 74.4 72.4 radius=20 optional
  use 268647
  complete 95267
  > KILL the level-42 Monstrous Threshadon and LOOT the Sea Monster's Head.
  note: Use the Big Ball o' Bait in the water. Keep it and the head for Argo.

step "TURN IN [The Monster Surfaces] to Argo Brinewhistle." when (quest 95267 is active) and quest 95267 is complete
  label: rgh_95267_turnin
  goto "Riverglades" 79.9 52.6 radius=20 optional
  turnin 95267

step "Complete the second Eastsea pirate circuit: kegs, bombardiers and raiders." when (quest 95122 is active and quest 95122 is not complete) or (quest 95123 is active and quest 95123 is not complete)
  label: rgh_kegs
  goto "Riverglades" 79.5 30.9 radius=20 optional
  goto "Riverglades" 80.1 33.0 radius=20 optional
  complete 95123 objective=1 when quest 95123 is active
  > LOOT 5 Eastsea Powder Kegs.
  complete 95122 objective=2 when quest 95122 is active
  > KILL 8 Eastsea Bombardiers.
  goto "Riverglades" 78.7 27.5 radius=20 optional when quest 95122 is active
  complete 95122 objective=1 when quest 95122 is active
  > KILL 8 Eastsea Raiders. when quest 95122 is active
  note: Avoid Gul'gash, the roaming rare elite, and pull pirates individually.

step "TURN IN [Unchecked Expansion] to Wharfmaster Whizzbuzz." when (quest 95122 is active) and quest 95122 is complete
  label: rgh_95122_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 95122

step "TURN IN [A Blast Ye Scurvy Dogs!] to Wharfmaster Whizzbuzz." when (quest 95123 is active) and quest 95123 is complete
  label: rgh_95123_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 95123

step "ACCEPT [Admiral Lamora] from Wharfmaster Whizzbuzz." when quest 95124 is not completed and quest 95124 is not active and quest 95122 is completed and quest 95123 is completed and level >= 38
  label: rgh_95124_accept
  goto "Riverglades" 79.5 52.7 radius=20 optional
  accept 95124

step "ACCEPT [See Ya, Scallywags!] from Wharfmaster Whizzbuzz." when quest 95165 is not completed and quest 95165 is not active and quest 95122 is completed and quest 95123 is completed and level >= 38
  label: rgh_95165_accept
  goto "Riverglades" 79.5 52.7 radius=20 optional
  accept 95165
  note: Board the southern ship first, then the middle and northern ships. The quest log lists them in reverse order.

step "Swim out to the smugglers' ship." when quest 95293 is active or (quest 95165 is active and quest 95165 is not complete) or (quest 95124 is active and quest 95124 is not complete)
  label: rgh_ship_approach
  goto "Riverglades" 86.4 42.1 radius=20
  note: Swim east from the shore. Visit Bentcoin and Haynes on the southern ship before continuing north.

step "TURN IN [Smuggler's Special] to Captain Bentcoin." when quest 95293 is active
  label: rgh_95293_turnin
  goto "Riverglades" 91.3 39.7 radius=20 optional
  turnin 95293

step "ACCEPT [Smuggler's Bargain] from Captain Haynes." when quest 95294 is not completed and quest 95294 is not active and quest 95293 is completed
  label: rgh_95294_accept
  goto "Riverglades" 91.3 39.8 radius=20 optional
  accept 95294

step "Board the southern Eastsea ship." when quest 95165 is active and quest 95165 is not complete
  label: rgh_ship_south
  goto "Riverglades" 91.0 39.5 radius=20 optional
  use 268505
  complete 95165 objective="Third Ship"
  > Third Ship Charge planted.
  note: Use the quest item beside the cannonballs below the top deck. If the English objective label does not advance, check credit before choosing Next.

step "Board the middle Eastsea ship." when quest 95165 is active and quest 95165 is not complete
  label: rgh_ship_center
  goto "Riverglades" 90.6 29.2 radius=20 optional
  use 268505
  complete 95165 objective="Second Ship"
  > Second Ship Charge planted.
  note: Check the cannonball pile by the cannons below the top deck.

step "Defeat Admiral Lamora on the middle ship." when quest 95124 is active and quest 95124 is not complete
  label: rgh_lamora
  goto "Riverglades" 90.5 29.5 radius=20 optional
  complete 95124 objective="Admiral Lamora"
  > Defeat Admiral Lamora.
  note: Take Lamora's Key before opening the chest.

step "Open the Admiral's Treasure Chest." when quest 95124 is active and quest 95124 is not complete
  label: rgh_lamora_chest
  goto "Riverglades" 90.6 29.1 radius=20 optional
  collect 268506 count=1 for=95124
  > Loot Lamora's Loot.

step "Board the northern Eastsea ship." when quest 95165 is active and quest 95165 is not complete
  label: rgh_ship_north
  goto "Riverglades" 88.5 25.7 radius=20 optional
  use 268505
  complete 95165 objective="First Ship"
  > First Ship Charge planted.
  note: Check all three ship credits before returning to Powderfuse.

step "TURN IN [Admiral Lamora] to Wharfmaster Whizzbuzz." when quest 95124 is active and quest 95124 is complete
  label: rgh_95124_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 95124

step "TURN IN [See Ya, Scallywags!] to Wharfmaster Whizzbuzz." when quest 95165 is active and quest 95165 is complete
  label: rgh_95165_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 95165

step "TURN IN [Smuggler's Bargain] to Friz Frazzlespark." when quest 95294 is active
  label: rgh_95294_turnin
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95294

step "ACCEPT [I Know a Guy] from Friz Frazzlespark." when quest 95295 is not completed and quest 95295 is not active and quest 95294 is completed
  label: cp84_late_rgh_95295_accept
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95295
  note: Keep [I Know a Guy]. You hand it in at Booty Bay in chapter 17.

step "ACCEPT [Shipping and Handling] from Friz Frazzlespark." when quest 95296 is not completed and quest 95296 is not active and quest 95294 is completed
  label: rgh_95296_accept
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95296
  note: Keep [Shipping and Handling]. You hand it in at Steamwheedle Port in chapter 18.

step "TURN IN [It Takes Guts] to Argo Brinewhistle." when quest 95261 is active and quest 95261 is complete
  label: rgh_95261_turnin_late
  goto "Riverglades" 79.9 52.6 radius=20 optional
  turnin 95261

step "ACCEPT [The Monster Surfaces] from Argo Brinewhistle." when quest 95267 is not completed and quest 95267 is not active and quest 95261 is completed and level >= 38
  label: cp31_rgh_95267_accept
  goto "Riverglades" 79.9 52.6 radius=20 optional
  accept 95267
  note: Keep the bait in your bags for the wreckage south of the port.

step "Use the bait at fresh wreckage near the murloc islands." when quest 95267 is active and quest 95267 is not complete
  label: cp31_rgh_monster
  goto "Riverglades" 74.4 72.4 radius=20 optional
  use 268647
  complete 95267
  > KILL the level-42 Monstrous Threshadon and LOOT the Sea Monster's Head.
  note: Use the Big Ball o' Bait in the water. Keep it and the head for Argo.

step "TURN IN [The Monster Surfaces] to Argo Brinewhistle." when (quest 95267 is active) and quest 95267 is complete
  label: cp31_rgh_95267_turnin
  goto "Riverglades" 79.9 52.6 radius=20 optional
  turnin 95267

step "HEARTH to Rog'mar." when zone is "Riverglades"
  label: rgh_hearth_back
  optional
  hearth
  note: If the hearthstone is on cooldown, ride west across the plains (about 1,000 yards).
  note: Return to Rog’mar even if Frazzlespark’s Crate is not active. If hearthstone is unavailable, ride west via the central plains and resume at the Rog’mar flight master.

step "TURN IN [Frazzlespark's Crate] to Krom'rosh." when quest 95062 is active
  label: rgh_95062_turnin
  goto "Riverglades" 59.4 45.7 radius=20 optional
  turnin 95062

step "TURN IN [Clugfist's Decree] to Krom'rosh." when quest 95428 is active
  label: rgh_95428_turnin
  > SKIP [The Wayward Warrior] that follows: it sends you to Da'grosh in the far west (33.5, 37.9) to start a level 43-46 chain in Twilight's Shroud ([Carving a Path], [Rumblings of Discontent], [Rise Up!]) that ends at the elite Overlord Kilgar and the Krol'dok Stronghold dungeon. It does not fit this chapter's 38-43 range or its exit.
  goto "Riverglades" 59.4 45.7 radius=20 optional
  turnin 95428

step "TURN IN [Farholde Scouting Report] to Krom'rosh." when quest 93971 is active
  label: rgh_93971_turnin_late
  goto "Riverglades" 59.4 45.7 radius=20 optional
  turnin 93971

step "FLY from Rog'mar to Kargath."
  label: rgh_fly_kargath
  goto "Riverglades" 59.1 45.5 radius=20 optional
  fly "Kargath"
  note: Before you leave, check that you still carry [I Know a Guy] (chapter 17), [Shipping and Handling] (chapter 18) and [On the Other Side] (chapter 19). Chapter 17 starts at the Kargath flight master.

step "Arrive at Kargath."
  label: rgh_arrive_kargath
  requires: rgh_fly_kargath
  goto "Badlands" 4.0 44.8 radius=30
]])
