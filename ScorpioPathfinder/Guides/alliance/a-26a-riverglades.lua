ScorpioPathfinder.LoadBundled([[
format 2
names
  item 211527 "Cozy Sleeping Bag"
  quest 79976 "This Must Be The Place"
  quest 94929 "Deliver the Second Shipment"
  quest 95295 "I Know a Guy"
  zone 2548 "Riverglades"
  zone 1432 "Loch Modan"
  zone 1433 "Redridge Mountains"
  quest 93443 "Lost Shipping Crate"
  quest 94613 "My Kingdom for a Horse"
  quest 94614 "Freshwater Fiends"
  quest 94615 "Foal Play"
  quest 94617 "Coyote Huntin'"
  quest 94618 "Wheeler's Fleeing Steeds"
  quest 94678 "Gnoll Infestation"
  quest 94829 "What We Lost"
  quest 94841 "Lost Shipping Crate"
  quest 94842 "Unsavory Plant Food"
  quest 94843 "From Seed to Sprout"
  quest 94857 "If a Tree Falls, and No One Hears..."
  quest 94858 "All That's Left"
  quest 94861 "Helping Hands"
  quest 94877 "Saving Sunnyglade"
  quest 94879 "Scraps of Knowledge"
  quest 94881 "Curious Trinkets"
  quest 94884 "An Unsettling Discovery"
  quest 94885 "Field Marshal's Log"
  quest 94886 "The Western Front"
  quest 94887 "Saving Marshal Ryan"
  quest 94888 "No Soldier Left Behind"
  quest 94889 "Carving a Path"
  quest 94892 "Dying Wish"
  quest 94893 "Delivering Closure"
  quest 94907 "A Small Favor"
  quest 94923 "Hats Off"
  quest 94924 "Hunting the Hunters"
  quest 94925 "A Fur Trade"
  quest 94927 "Dunston Checks Out"
  quest 94928 "A Few Furs for Friz"
  quest 94931 "Stolen Saws"
  quest 94961 "Biting the Hand"
  quest 94963 "Biting the Hand"
  quest 94992 "Rescue Roundup"
  quest 94999 "Eyes for the Watchman"
  quest 95059 "Frazzlespark's Crate"
  quest 95064 "Preventative Measures"
  quest 95066 "The Rog'mar Situation"
  quest 95118 "Saltwater Savages"
  quest 95119 "Unfriendly Competition"
  quest 95121 "A Taste of the Sea"
  quest 95122 "Unchecked Expansion"
  quest 95123 "A Blast Ye Scurvy Dogs!"
  quest 95124 "Admiral Lamora"
  quest 95144 "Overseas Delivery"
  quest 95147 "The Lost Scout"
  quest 95148 "Southern Watch Gnoll Report"
  quest 95156 "Stuff 'Em and Stick 'Em"
  quest 95165 "See Ya, Scallywags!"
  quest 95219 "From Port to Port"
  quest 95254 "WANTED: Trapclaw"
  quest 95260 "Terrors From the Deep"
  quest 95261 "It Takes Guts"
  quest 95267 "The Monster Surfaces"
  quest 95288 "Smuggler's Paradise"
  quest 95293 "Smuggler's Special"
  quest 95294 "Smuggler's Bargain"
  quest 95296 "Shipping and Handling"
  quest 95315 "The Riverglades Report"
  quest 95329 "Out in the Field"
  quest 95330 "Love Thy Neighbor"
  quest 95426 "Rog'mar Supplies"
  quest 95561 "Apple of My Eye"
  quest 95603 "Bats in the Belfry"
  quest 95613 "Keeping the Light On"
  quest 95615 "In Memoriam"
  quest 95642 "Abominable Magics"
  quest 95643 "Indiscriminate Purge"
  quest 95792 "Clear 'em Out"
  quest 95913 "Fit for a Princess"
  quest 95934 "Proof of Profit"
  quest 95943 "Foreman's Plight"
  quest 95957 "Drink Up!"
  quest 95961 "Stepped Out"
  quest 95975 "Her World"
  quest 95983 "A Feast for Buzzards"
  quest 95984 "Song of the Strider"
  quest 95988 "Goes Down Smooth"
  quest 96009 "High Stakes"
  quest 96015 "A Miner Problem"
  quest 96063 "Gaseous Gold"
  quest 96067 "Rock 'em and Sock 'em"
  quest 96081 "Wound Dressings"
  quest 96082 "Doctor's Orderly"
  quest 96083 "Clerical Quarantine"
  quest 96084 "Something's in the Water"
  quest 96125 "In Need of Relief"
  quest 96126 "An Ogre's Captive"
  quest 97332 "Twice Misplaced Trust"
  item 269990 "Crystal Catalyst"
  item 268646 "Amberhall's Soulstone"
  item 268647 "Big Ball o' Bait"
  item 268505 "Remote Explosive Charge"
  item 268632 "Beast Entrails"
  item 268664 "Rotflesh Mushroom"
  item 271823 "Wildflower"
  item 271657 "Fresh Chum"
  item 271653 "Goblin Degreaser"
  item 271654 "Expired Poison"
  item 266156 "Fresh Manure"
  item 266157 "Jumbo Crawfish Shell"
  item 267266 "Mudfin Murloc Head"
  item 266148 "Farmers' Memento"
  item 266251 "Discarded Doll"
  item 266252 "Damaged Locket"
  item 268633 "Sea Monster's Head"
  item 268506 "Lamora's Loot"
  item 4338 "Mageweave Cloth"
  item 266427 "Field Marshal's Log"
  item 281228 "Filled Freshwater Phial"
  item 281229 "Empty Phial"

guide a-26a-riverglades
title: Chapter 26a: Riverglades (38-43)
group: Scorpio Leveling
games: forever
faction: alliance
levels: 38-43
version: 13
next: a-27-tanaris

step "FLY from Thelsamar to Lakeshire." when zone is "Loch Modan"
  label: rga_fly_lakeshire
  fly "Lakeshire"
  enter "Redridge Mountains"
  note: Leave room for overlapping quests. Bring 20 Mageweave Cloth if available. Otherwise save cloth from Sunnyglade.

step "Arrive at Lakeshire."
  label: rga_arrive_lakeshire
  requires: rga_fly_lakeshire
  goto "Redridge Mountains" 30.6 59.4 radius=30

step "Follow the road north out of Lakeshire toward the Riverglades." when zone is "Redridge Mountains"
  label: rga_entry01
  goto "Redridge Mountains" 32.8 51.6 radius=20

step "Follow the road north out of Lakeshire toward the Riverglades." when zone is "Redridge Mountains"
  label: rga_entry02
  goto "Redridge Mountains" 39.5 41.7 radius=20

step "Follow the road north out of Lakeshire toward the Riverglades." when zone is "Redridge Mountains"
  label: rga_entry03
  goto "Redridge Mountains" 46.5 32.5 radius=20

step "Follow the road north out of Lakeshire toward the Riverglades." when zone is "Redridge Mountains"
  label: rga_entry04
  goto "Redridge Mountains" 47.5 23.6 radius=20

step "Follow the road north out of Lakeshire toward the Riverglades." when zone is "Redridge Mountains"
  label: rga_entry05
  goto "Redridge Mountains" 47.5 14.6 radius=20

step "Follow the trail east through the Bristle Hills to the Southern Watch." when zone is "Riverglades" or zone is "Redridge Mountains"
  label: rga_entry06
  goto "Riverglades" 16.2 68.6 radius=20

step "Follow the trail east through the Bristle Hills to the Southern Watch." when zone is "Riverglades" or zone is "Redridge Mountains"
  label: rga_entry07
  goto "Riverglades" 22.4 67.2 radius=20

step "Follow the trail east through the Bristle Hills to the Southern Watch." when zone is "Riverglades" or zone is "Redridge Mountains"
  label: rga_entry08
  goto "Riverglades" 26.7 62.1 radius=20
  note: Gnolls camp along this trail. You come back for them with Dalton's quest; for now just pass through.

step "Follow the trail east through the Bristle Hills to the Southern Watch." when zone is "Riverglades" or zone is "Redridge Mountains"
  label: rga_entry09
  goto "Riverglades" 30.4 62.9 radius=20

step "Follow the trail east through the Bristle Hills to the Southern Watch." when zone is "Riverglades" or zone is "Redridge Mountains"
  label: rga_entry10
  goto "Riverglades" 33.6 67.6 radius=20

step "Follow the trail east through the Bristle Hills to the Southern Watch." when zone is "Riverglades" or zone is "Redridge Mountains"
  label: rga_entry11
  goto "Riverglades" 36.2 72.5 radius=20

step "ACCEPT [Gnoll Infestation] from Cedric Dalton." when quest 94678 is not completed and quest 94678 is not active and level >= 36
  label: rga_94678_accept
  > SKIP [Snargl's Snout]. Its target Snargl is an elite group target.
  > SKIP [Hail the Dragonslayer] if you loot the item that starts it. Scaldaron is an elite group target.
  goto "Riverglades" 39.4 74.8 radius=20 optional
  accept 94678

step "ACCEPT [Eyes for the Watchman] from Eleanor Holmsby." when quest 94999 is not completed and quest 94999 is not active and level >= 36
  label: rga_94999_accept
  goto "Riverglades" 43.4 82.7 radius=20 optional
  accept 94999

step "ACCEPT [Hats Off] from Robbie Holmsby." when quest 94923 is not completed and quest 94923 is not active and level >= 36
  label: rga_94923_accept
  goto "Riverglades" 43.4 82.9 radius=20 optional
  accept 94923
  note: Robbie stands on the raised porch of the Holmsby house, a few yards above the ground.

step "ACCEPT [If a Tree Falls, and No One Hears...] from Curly." when quest 94857 is not completed and quest 94857 is not active and level >= 36
  label: rga_94857_accept
  goto "Riverglades" 45.9 71.2 radius=20 optional
  accept 94857

step "TURN IN [If a Tree Falls, and No One Hears...] to Hurley." when quest 94857 is active
  label: rga_94857_turnin
  goto "Riverglades" 41.2 64.7 radius=20 optional
  turnin 94857
  > SKIP [Helping Hands] (escort). If accepted manually, stay with Curly and Hurley to Halligan.

step "Escort Curly and Hurley to Halligan Turner." when quest 94861 is active and quest 94861 is not complete
  label: rga_94861_obj
  optional
  goto "Riverglades" 41.0 62.7 radius=20 optional
  complete 94861 when quest 94861 is active
  > Stay close until the escort completes.
  note: If the escort fails, abandon it and carry on.

step "TURN IN [Helping Hands] to Halligan Turner." when quest 94861 is active and quest 94861 is complete
  label: rga_94861_turnin
  goto "Riverglades" 41.0 62.7 radius=20 optional
  turnin 94861

step "ACCEPT [Unsavory Plant Food] from Halligan Turner." when quest 94842 is not completed and quest 94842 is not active and level >= 36
  label: rga_94842_accept
  goto "Riverglades" 41.0 62.7 radius=20 optional
  accept 94842

step "ACCEPT [Stolen Saws] from Halligan Turner." when quest 94931 is not completed and quest 94931 is not active and level >= 36
  label: rga_94931_accept
  goto "Riverglades" 41.0 62.7 radius=20 optional
  accept 94931

step "Mudfins at the river bend below the camp." when quest 94842 is active and quest 94842 is not complete
  label: rga_mudfin_north
  optional
  goto "Riverglades" 43.7 58.5 radius=20 optional
  collect 267266 count=8 for=94842 when quest 94842 is active
  > KILL Mudfin murlocs and LOOT 8 Mudfin Murloc Heads.
  note: Kill the murlocs on the river below the logging camp while you pass. The rest drop at Meadowsbrook later.

step "Kill gnolls in the Bristle Hills." when quest 94678 is active and quest 94678 is not complete
  label: rga_gnolls
  goto "Riverglades" 30.8 62.8 radius=20 optional
  goto "Riverglades" 31.2 60.9 radius=20 optional
  goto "Riverglades" 23.4 66.6 radius=20 optional
  complete 94678 objective=1 when quest 94678 is active
  > KILL 8 Redridge Mystics.
  complete 94678 objective=2 when quest 94678 is active
  > KILL 8 Redridge Trappers.
  complete 94678 objective=3 when quest 94678 is active
  > KILL 6 Redridge Brutes.
  note: Mystics and trappers hold the hill camp; brutes patrol the western slope toward the saw camp.

step "Recover the stolen saws from the western gnoll camp." when quest 94931 is active and quest 94931 is not complete
  label: rga_saws
  goto "Riverglades" 17.1 72.0 radius=20 optional
  complete 94931 objective=1 when quest 94931 is active
  > LOOT 8 Saw Blades from the piles of stolen tools.

step "Climb from the saw camp toward Scout Bolain." when quest 95147 is not completed and quest 95147 is not active
  label: rga_bolain_approach
  goto "Riverglades" 22.5 69.2 radius=20
  note: Bolain stands on a high ledge. Climb up from this side (22.5, 69.2) or from the ridge to the north-east (27.0, 62.7); the valley floor has no way up.

step "ACCEPT [The Lost Scout] from Scout Bolain." when quest 95147 is not completed and quest 95147 is not active and level >= 36
  label: rga_95147_accept
  goto "Riverglades" 23.8 68.2 radius=20 optional
  accept 95147
  note: If the arrow points into a cliff face, stay on the high ground and walk around to the ledge.

step "Follow the ridge north-east toward the gnoll hill." when quest 95792 is not completed and quest 95792 is not active
  label: rga_gelinda_approach1
  goto "Riverglades" 27.0 62.7 radius=20

step "Walk down to Gelinda Coppergleam." when quest 95792 is not completed and quest 95792 is not active
  label: rga_gelinda_approach2
  goto "Riverglades" 30.4 62.9 radius=20

step "ACCEPT [Clear 'em Out] from Gelinda Coppergleam." when quest 95792 is not completed and quest 95792 is not active and level >= 36
  label: rga_95792_accept
  goto "Riverglades" 30.2 68.9 radius=20 optional
  accept 95792

step "ACCEPT [Proof of Profit] from Gelinda Coppergleam." when quest 95934 is not completed and quest 95934 is not active and level >= 36
  label: rga_95934_accept
  goto "Riverglades" 30.2 68.9 radius=20 optional
  accept 95934

step "Kill Cinderscale whelps and warriors and take the Cubic Draconia." when (quest 95792 is active and quest 95792 is not complete) or (quest 95934 is active and quest 95934 is not complete)
  label: rga_cinderscale
  goto "Riverglades" 29.6 72.4 radius=20 optional
  goto "Riverglades" 30.1 73.4 radius=20 optional
  complete 95792 objective=1 when quest 95792 is active
  > KILL 8 Cinderscale Whelps.
  complete 95792 objective=2 when quest 95792 is active
  > KILL 4 Cinderscale Warriors.
  complete 95934 objective=1 when quest 95934 is active
  > LOOT the Cubic Draconia in the dragon den.
  note: The whelps and warriors share the den south of Gelinda; the Cubic Draconia sits on the upper shelf.

step "TURN IN [Clear 'em Out] to Gelinda Coppergleam." when quest 95792 is active
  label: rga_95792_turnin
  goto "Riverglades" 30.2 68.9 radius=20 optional
  turnin 95792

step "TURN IN [Proof of Profit] to Gelinda Coppergleam." when quest 95934 is active
  label: rga_95934_turnin
  goto "Riverglades" 30.2 68.9 radius=20 optional
  turnin 95934

step "Walk down to Watcher Fredericks." when quest 94999 is active or quest 95147 is active
  label: rga_fred_approach
  goto "Riverglades" 35.8 73.4 radius=20

step "TURN IN [Eyes for the Watchman] to Watcher Fredericks." when quest 94999 is active
  label: rga_94999_turnin
  goto "Riverglades" 36.4 76.0 radius=20 optional
  turnin 94999

step "TURN IN [The Lost Scout] to Cedric Dalton." when quest 95147 is active
  label: rga_95147_turnin
  goto "Riverglades" 39.4 74.8 radius=20 optional
  turnin 95147

step "TURN IN [Gnoll Infestation] to Cedric Dalton." when quest 94678 is active
  label: rga_94678_turnin
  goto "Riverglades" 39.4 74.8 radius=20 optional
  turnin 94678

step "ACCEPT [Southern Watch Gnoll Report] from Cedric Dalton." when quest 95148 is not completed and quest 95148 is not active and quest 95147 is completed and level >= 36
  label: rga_95148_accept
  goto "Riverglades" 39.4 74.8 radius=20 optional
  accept 95148

step "Cross Meadowsbrook to Benjy Wheeler." when quest 94614 is not completed and quest 94614 is not active
  label: rga_benjy_approach
  goto "Riverglades" 47.0 73.5 radius=20

step "ACCEPT [Freshwater Fiends] from Benjy Wheeler." when quest 94614 is not completed and quest 94614 is not active and level >= 36
  label: rga_94614_accept
  goto "Riverglades" 55.1 73.0 radius=20 optional
  accept 94614

step "Mudfins, Robbie's hat and crawfish along the Meadowsbrook river." when (quest 94614 is active and quest 94614 is not complete) or (quest 94842 is active and quest 94842 is not complete) or (quest 94923 is active and quest 94923 is not complete)
  label: rga_meadow_river
  goto "Riverglades" 50.3 76.3 radius=20 optional
  goto "Riverglades" 49.3 78.8 radius=20 optional
  complete 94614 objective=1 when quest 94614 is active
  > KILL 8 Mudfin Warriors.
  complete 94614 objective=2 when quest 94614 is active
  > KILL 8 Mudfin Oracles.
  complete 94923 objective=1 when quest 94923 is active
  > LOOT Robbie's Hat from the Hollow Clam Shell at 49.3, 78.8.
  collect 267266 count=8 for=94842 when quest 94842 is active
  > LOOT 8 Mudfin Murloc Heads.
  collect 266157 count=4 for=94842 when quest 94842 is active
  > KILL Jumbo Crawfish and LOOT 4 Jumbo Crawfish Shells.
  note: Crawfish also sit at 53.8, 82.5 and 55.4, 82.2 if the river runs dry of them.

step "Collect Fresh Manure at the Meadowsbrook farm." when quest 94842 is active and quest 94842 is not complete
  label: rga_manure
  goto "Riverglades" 45.5 81.0 radius=20 optional
  collect 266156 count=4 for=94842 when quest 94842 is active
  > LOOT 4 Fresh Manure from the farm pens.

step "TURN IN [Hats Off] to Robbie Holmsby." when quest 94923 is active
  label: rga_94923_turnin
  goto "Riverglades" 43.4 82.9 radius=20 optional
  turnin 94923

step "TURN IN [Freshwater Fiends] to Benjy Wheeler." when quest 94614 is active
  label: rga_94614_turnin
  goto "Riverglades" 55.1 73.0 radius=20 optional
  turnin 94614

step "TAKE FP Farholde from Gretchen Mayberry." when taxi "Farholde" is not known
  label: rga_fp_farholde
  goto "Riverglades" 60.7 81.9 radius=20 optional
  taxi "Farholde"

step "USE the Cozy Sleeping Bag if the Well Rested XP bonus has expired." when game is forever and quest 79976 is completed and item 211527 >= 1
  label: cp150_farholde_refresh
  optional
  use 211527
  note: On safe outdoor ground, dismount and remain on the bag for three minutes. Skip if the bonus is active or the item is on cooldown.

step "SET HEARTH with Barracks Master Harlan."
  label: rga_hearth_farholde1
  goto "Riverglades" 64.7 84.5 radius=20 optional
  hearth set
  note: Keep Farholde as home until the western circuit is finished.

step "TURN IN [The Riverglades Report] to Demar Brant." when quest 95315 is active
  label: rga_95315_turnin
  goto "Riverglades" 66.6 81.1 radius=20 optional
  turnin 95315
  note: Demar Brant and Ashe Amberhall stand inside Farholde Keep at ground level. Go in through the door at 66.4, 80.8; do not climb to the floors above.

step "TURN IN [Deliver the Second Shipment] to Demar Brant." when game is forever and quest 94929 is active
  label: spf15_demar_shipment
  goto "Riverglades" 66.67 81.01 radius=20 optional
  turnin 94929

step "TURN IN [Southern Watch Gnoll Report] to Demar Brant." when quest 95148 is active
  label: rga_95148_turnin
  > SKIP [The Twilight Threat]. It needs the head of Overlord Kilgar, an elite group target.
  goto "Riverglades" 66.6 81.1 radius=20 optional
  turnin 95148
  note: Demar Brant and Ashe Amberhall stand inside Farholde Keep at ground level. Go in through the door at 66.4, 80.8; do not climb to the floors above.

step "ACCEPT [My Kingdom for a Horse] from Demar Brant." when quest 94613 is not completed and quest 94613 is not active and level >= 36
  label: rga_94613_accept
  > SKIP [Eye of Mugg] if Demar offers it: it is a Krol'dok Stronghold dungeon quest.
  goto "Riverglades" 66.6 81.1 radius=20 optional
  accept 94613

step "ACCEPT [Saving Sunnyglade] from Demar Brant." when quest 94877 is not completed and quest 94877 is not active and level >= 36
  label: rga_94877_accept
  goto "Riverglades" 66.6 81.1 radius=20 optional
  accept 94877

step "ACCEPT [Scraps of Knowledge] from Ashe Amberhall." when quest 94879 is not completed and quest 94879 is not active and level >= 36
  label: rga_94879_accept
  > SKIP [Tome of Twilight] and, later, [Curios of Curiosity] if Ashe offers them: both belong to the Krol'dok Stronghold dungeon.
  goto "Riverglades" 66.7 81.3 radius=20 optional
  accept 94879

step "ACCEPT [Curious Trinkets] from Ashe Amberhall." when quest 94881 is not completed and quest 94881 is not active and level >= 36
  label: rga_94881_accept
  goto "Riverglades" 66.7 81.3 radius=20 optional
  accept 94881

step "ACCEPT [Stuff 'Em and Stick 'Em] from Ember Bladewhisper." when quest 95156 is not completed and quest 95156 is not active and level >= 36
  label: rga_95156_accept
  > SKIP [WANTED: Blademaster Kaijo] and [WANTED: Ghostmaw] on the board outside. Both are elite group targets.
  goto "Riverglades" 66.1 79.8 radius=20 optional
  accept 95156

step "ACCEPT [Foreman's Plight] from Bertrand Ironbrow." when quest 95943 is not completed and quest 95943 is not active and level >= 36
  label: rga_95943_accept
  goto "Riverglades" 63.5 80.6 radius=20 optional
  accept 95943

step "ACCEPT [Love Thy Neighbor] from Cassandra Wheeler." when quest 95330 is not completed and quest 95330 is not active and level >= 36
  label: rga_95330_accept
  goto "Riverglades" 64.7 83.1 radius=20 optional
  accept 95330

step "ACCEPT [Bats in the Belfry] from Sister Rowland." when quest 95603 is not completed and quest 95603 is not active and level >= 36
  label: rga_95603_accept
  goto "Riverglades" 61.9 83.5 radius=20 optional
  accept 95603

step "Kill duskbats in the bell tower." when quest 95603 is active and quest 95603 is not complete
  label: rga_95603_obj
  goto "Riverglades" 61.3 85.3 radius=20 optional
  complete 95603 objective=1 when quest 95603 is active
  > KILL 5 Roosting Duskbats.

step "TURN IN [Bats in the Belfry] to Sister Rowland." when quest 95603 is active
  label: rga_95603_turnin
  goto "Riverglades" 61.9 83.5 radius=20 optional
  turnin 95603

step "ACCEPT [Keeping the Light On] from Sister Rowland." when quest 95613 is not completed and quest 95613 is not active and quest 95603 is completed and level >= 36
  label: rga_95613_accept
  goto "Riverglades" 61.9 83.5 radius=20 optional
  accept 95613

step "BUY 5 Holy Candles from Marla Bell." when quest 95613 is active and quest 95613 is not complete
  label: rga_95613_obj
  goto "Riverglades" 62.3 86.3 radius=20 optional
  complete 95613 objective=1 when quest 95613 is active
  > BUY 5 Holy Candles from Marla Bell in the house beside the church.

step "TURN IN [Keeping the Light On] to Sister Rowland." when quest 95613 is active
  label: rga_95613_turnin
  goto "Riverglades" 61.9 83.5 radius=20 optional
  turnin 95613

step "ACCEPT [In Memoriam] from Sister Rowland." when quest 95615 is not completed and quest 95615 is not active and quest 95613 is completed and level >= 36
  label: rga_95615_accept
  goto "Riverglades" 61.9 83.5 radius=20 optional
  accept 95615

step "Light the memorial candles on the chapel graves." when quest 95615 is active and quest 95615 is not complete
  label: rga_95615_obj
  use 269997 when quest 95615 is active
  goto "Riverglades" 61.7 83.8 radius=20 optional
  complete 95615 when quest 95615 is active
  > USE the candle on 3 Burned Memorial Candles in the churchyard.

step "TURN IN [In Memoriam] to Sister Rowland." when quest 95615 is active
  label: rga_95615_turnin
  goto "Riverglades" 61.9 83.5 radius=20 optional
  turnin 95615
  note: Keep 20 Mageweave in your bags for Brother Lowley on the return visit.

step "Leave Farholde northwest toward the Wheeler farm." when quest 94613 is active
  label: rga_benjy_return
  goto "Riverglades" 58.7 75.9 radius=25

step "TURN IN [My Kingdom for a Horse] to Benjy Wheeler." when quest 94613 is active
  label: rga_94613_turnin
  goto "Riverglades" 55.1 73.0 radius=20 optional
  turnin 94613

step "ACCEPT [Foal Play] from Benjy Wheeler." when quest 94615 is not completed and quest 94615 is not active and quest 94613 is completed and level >= 36
  label: rga_94615_accept
  goto "Riverglades" 55.1 73.0 radius=20 optional
  accept 94615

step "Gather hay bales at the Wheeler farm." when quest 95156 is active and quest 95156 is not complete
  label: rga_hay
  goto "Riverglades" 55.0 75.0 radius=20 optional
  complete 95156 objective=1 when quest 95156 is active
  > LOOT 3 Bundles of Hay from the hay bales.

step "Trace the tracks south of the farm." when quest 94615 is active and quest 94615 is not complete
  label: rga_94615_obj
  goto "Riverglades" 54.6 78.3 radius=20 optional
  complete 94615 objective=1 when quest 94615 is active
  > Inspect the tracks to make a Pawprint Tracing.

step "TURN IN [Foal Play] to Benjy Wheeler." when quest 94615 is active
  label: rga_94615_turnin
  goto "Riverglades" 55.1 73.0 radius=20 optional
  turnin 94615

step "ACCEPT [Coyote Huntin'] from Benjy Wheeler." when quest 94617 is not completed and quest 94617 is not active and quest 94615 is completed and level >= 36
  label: rga_94617_accept
  goto "Riverglades" 55.1 73.0 radius=20 optional
  accept 94617
  note: Sootfur waits for a later trip, when you also need coyote pelts in the same hills.

step "ACCEPT [Wheeler's Fleeing Steeds] from Benjy Wheeler." when quest 94618 is not completed and quest 94618 is not active and quest 94615 is completed and level >= 36
  label: rga_94618_accept
  goto "Riverglades" 55.1 73.0 radius=20 optional
  accept 94618
  note: If Benjy does not offer it yet, choose Next. Check again when you return from Sootfur.

step "TURN IN [Wheeler's Fleeing Steeds] to the Lost Horse." when quest 94618 is active
  label: rga_94618_turnin
  goto "Riverglades" 53.5 66.6 radius=20 optional
  turnin 94618
  note: Speak to the Lost Horse with the feed. Wait for it to respawn if another player is leading it.

step "ACCEPT [Rescue Roundup] from the Lost Horse." when quest 94992 is not completed and quest 94992 is not active and quest 94618 is completed and level >= 36
  label: rga_94992_accept
  goto "Riverglades" 53.5 66.6 radius=20 optional
  accept 94992

step "Lead the Lost Horse back to Benjy Wheeler." when quest 94992 is active and quest 94992 is not complete
  label: rga_94992_obj
  goto "Riverglades" 55.1 73.0 radius=20 optional
  complete 94992 when quest 94992 is active
  > Walk slowly and keep the horse close.
  note: Stay beside the horse. Wait for credit before talking to Benjy.

step "TURN IN [Rescue Roundup] to Benjy Wheeler." when quest 94992 is active and quest 94992 is complete
  label: rga_94992_turnin
  goto "Riverglades" 55.1 73.0 radius=20 optional
  turnin 94992

step "Pick up the Foreman's Crate." when quest 95943 is active and quest 95943 is not complete
  label: rga_95943_obj
  goto "Riverglades" 51.1 57.3 radius=20 optional
  complete 95943 objective=1 when quest 95943 is active
  > LOOT the Foreman's Crate.

step "ACCEPT [Biting the Hand] from Fuzzle." when quest 94961 is not completed and quest 94961 is not active and level >= 36
  label: rga_94961_accept
  goto "Riverglades" 47.4 51.5 radius=20 optional
  accept 94961

step "ACCEPT [Abominable Magics] from Apprentice Claire." when quest 95642 is not completed and quest 95642 is not active and level >= 36
  label: rga_95642_accept
  > SKIP [Cut Off the Heads]. Chogg'Zac is an elite group target.
  goto "Riverglades" 47.7 47.2 radius=20 optional
  accept 95642

step "ACCEPT [Indiscriminate Purge] from Apprentice Claire." when quest 95643 is not completed and quest 95643 is not active and level >= 36
  label: rga_95643_accept
  goto "Riverglades" 47.7 47.2 radius=20 optional
  accept 95643

step "ACCEPT [What We Lost] from Farmer Elbrim." when quest 94829 is not completed and quest 94829 is not active and level >= 36
  label: rga_94829_accept
  goto "Riverglades" 52.9 42.4 radius=20 optional
  accept 94829

step "AS YOU GO: Field Marshal's Log from Twilight Neophytes and Raiders." when quest 94885 is not completed and quest 94885 is not active and item 266427 < 1
  label: rga_94885_asyougo
  sticky
  optional
  collect 266427 count=1 for=94885
  > Every Twilight cultist you kill in Sunnyglade can drop it. Keep it; it starts [Field Marshal's Log].
  note: Loot Twilight Neophytes, Raiders and Shadowmancers for the log. Keep it for Demar.

step "Kill Twilight cultists in Sunnyglade." when (quest 94829 is active and quest 94829 is not complete) or (quest 94877 is active and quest 94877 is not complete) or (quest 94881 is active and quest 94881 is not complete) or (quest 94961 is active and quest 94961 is not complete)
  label: rga_sunny_kill
  goto "Riverglades" 50.0 49.6 radius=20 optional
  goto "Riverglades" 47.6 48.0 radius=20 optional
  complete 94877 objective=1 when quest 94877 is active
  > KILL 8 Twilight Raiders.
  complete 94877 objective=2 when quest 94877 is active
  > KILL 8 Twilight Shadowmancers.
  complete 94877 objective=3 when quest 94877 is active
  > KILL 8 Twilight Neophytes.
  complete 94881 objective=1 when quest 94881 is active
  > LOOT 25 Twilight Charms from Shadowmancers and Neophytes.
  complete 94961 objective=1 when quest 94961 is active
  > LOOT 20 Twilight Finger Bones from any Twilight cultist.
  collect 266148 count=5 for=94829 when quest 94829 is active
  > LOOT 5 Farmers' Mementos from Twilight Raiders.
  note: Any of these cultists can drop the Field Marshal's Log (it starts a quest chain); keep it.

step "Bury the mementos at the graves west of Elbrim's farm." when quest 94829 is active and quest 94829 is not complete
  label: rga_graves
  use 266148 when quest 94829 is active
  goto "Riverglades" 47.9 44.0 radius=20 optional
  complete 94829 when quest 94829 is active
  > USE the mementos on 5 mounds of Loose Soil.

step "Collect Twilight Pages in the south of Sunnyglade." when quest 94879 is active and quest 94879 is not complete
  label: rga_pages
  goto "Riverglades" 45.5 51.5 radius=20 optional
  goto "Riverglades" 44.1 50.3 radius=20 optional
  complete 94879 objective=1 when quest 94879 is active
  > LOOT 5 Twilight Pages from the ground.

step "TURN IN [What We Lost] to Farmer Elbrim." when quest 94829 is active
  label: rga_94829_turnin
  goto "Riverglades" 52.9 42.4 radius=20 optional
  turnin 94829

step "ACCEPT [All That's Left] from Farmer Elbrim." when quest 94858 is not completed and quest 94858 is not active and quest 94829 is completed and level >= 36
  label: rga_94858_accept
  goto "Riverglades" 52.9 42.4 radius=20 optional
  accept 94858

step "Recover the doll and the locket." when quest 94858 is active and quest 94858 is not complete
  label: rga_94858_obj
  goto "Riverglades" 53.1 44.2 radius=20 optional
  goto "Riverglades" 53.8 44.8 radius=20 optional
  collect 266252 count=1 for=94858 when quest 94858 is active
  > KILL Converted Farmers and LOOT the Damaged Locket.
  collect 266251 count=1 for=94858 when quest 94858 is active
  > LOOT the Discarded Doll in the barn at 53.8, 44.8.
  note: Keep all Mageweave Cloth. Converted Farmers here can drop it.

step "TURN IN [All That's Left] to Farmer Elbrim." when quest 94858 is active
  label: rga_94858_turnin
  goto "Riverglades" 52.9 42.4 radius=20 optional
  turnin 94858

step "Gather 20 Mageweave Cloth for Brother Lowley." when quest 96081 is not completed and quest 96082 is not completed and quest 96082 is not active and item 4338 < 20 and (quest 94877 is active or quest 94877 is completed)
  label: rga_mageweave
  goto "Riverglades" 53.4 44.2 radius=20 optional
  collect 4338 count=20
  note: Hunt Converted Farmers near the barn until you have 20 total. Keep the cloth for Brother Lowley.

step "Enter the cave under Sunnyglade." when (quest 95642 is active and quest 95642 is not complete) or (quest 95643 is active and quest 95643 is not complete)
  label: rga_cave_in1
  goto "Riverglades" 49.9 46.2 radius=10
  note: Follow the descending spiral from the entrance. Stay on the tunnel floor.

step "Follow the tunnel down." when (quest 95642 is active and quest 95642 is not complete) or (quest 95643 is active and quest 95643 is not complete)
  label: rga_cave_in2
  goto "Riverglades" 49.9 47.4 radius=10

step "Follow the tunnel down." when (quest 95642 is active and quest 95642 is not complete) or (quest 95643 is active and quest 95643 is not complete)
  label: rga_cave_in3
  goto "Riverglades" 49.6 47.6 radius=10

step "Enter the upper chamber." when (quest 95642 is active and quest 95642 is not complete) or (quest 95643 is active and quest 95643 is not complete)
  label: rga_cave_in4
  goto "Riverglades" 48.6 48.8 radius=10

step "Continue down to the ritual chambers." when (quest 95642 is active and quest 95642 is not complete) or (quest 95643 is active and quest 95643 is not complete)
  label: rga_cave_in5
  goto "Riverglades" 48.9 49.7 radius=10

step "Ritual chambers: absorb the magic and purge the ritualists." when (quest 95642 is active and quest 95642 is not complete) or (quest 95643 is active and quest 95643 is not complete)
  label: rga_cave_obj
  goto "Riverglades" 48.4 51.6 radius=20 optional
  goto "Riverglades" 47.0 52.3 radius=20 optional
  use 269990 when quest 95642 is active and quest 95642 is not complete
  complete 95642 when quest 95642 is active
  > USE the Crystal Catalyst near Twilight cultists and Ritual Circles to absorb 25 samples.
  complete 95643 objective=1 when quest 95643 is active
  > KILL 5 Empowered Brutes.
  complete 95643 objective=2 when quest 95643 is active
  > KILL 5 Twilight Ritualists.
  note: Ritual circles line the lowest chambers at 45-48, 50-52.

step "Climb back out of the cave."
  label: rga_cave_out1
  requires: rga_cave_in1
  goto "Riverglades" 48.9 49.7 radius=10

step "Climb back out of the cave."
  label: rga_cave_out2
  requires: rga_cave_in1
  goto "Riverglades" 48.6 48.8 radius=10

step "Retrace the bend toward the entrance."
  label: rga_cave_reverse
  requires: rga_cave_in1
  goto "Riverglades" 49.6 47.6 radius=10

step "Climb back out of the cave."
  label: rga_cave_out3
  requires: rga_cave_in1
  goto "Riverglades" 49.9 47.4 radius=10

step "Climb back out of the cave."
  label: rga_cave_out4
  requires: rga_cave_in1
  goto "Riverglades" 49.9 46.2 radius=10

step "TURN IN [Abominable Magics] to Apprentice Claire." when quest 95642 is active
  label: rga_95642_turnin
  goto "Riverglades" 47.7 47.2 radius=20 optional
  turnin 95642

step "TURN IN [Indiscriminate Purge] to Apprentice Claire." when quest 95643 is active
  label: rga_95643_turnin
  goto "Riverglades" 47.7 47.2 radius=20 optional
  turnin 95643
  note: SKIP [Cut Off the Heads]. Chogg'Zac is elite. [An Unsettling Discovery] requires that fight.

step "ACCEPT [An Unsettling Discovery] from Apprentice Claire." when (quest 94884 is not completed and quest 94884 is not active and quest 95642 is completed and level >= 36) and quest 95643 is completed and quest 95562 is completed
  label: rga_94884_accept
  optional
  goto "Riverglades" 47.7 47.2 radius=20 optional
  accept 94884

step "GRIND Twilight cultists around Sunnyglade until the Field Marshal's Log drops." when quest 94885 is not completed and quest 94885 is not active and item 266427 < 1
  label: rga_94885_grind
  optional
  loop
  goto "Riverglades" 46.2 45.9 radius=15 optional
  goto "Riverglades" 48.3 46.4 radius=15 optional
  goto "Riverglades" 50.2 48.3 radius=15 optional
  goto "Riverglades" 49.4 50.9 radius=15 optional
  goto "Riverglades" 47.3 50.6 radius=15 optional
  goto "Riverglades" 45.8 48.4 radius=15 optional
  collect 266427 count=1 for=94885
  > Loot 1 Field Marshal's Log.
  note: Stay on the surface. Loot every Twilight Neophyte, Raider and Shadowmancer. The log starts the Marshal Ryan chain. This extra hunt is optional if the rare drop takes too long; preserve the starter if found later.

step "ACCEPT [Field Marshal's Log] from the log in your bags." when item 266427 >= 1 and quest 94885 is not completed and quest 94885 is not active and level >= 36
  label: rga_94885_accept
  use 266427
  accept 94885
  > RIGHT-CLICK the Field Marshal's Log in your bags.

step "TURN IN [Biting the Hand] to Fuzzle." when quest 94961 is active
  label: rga_94961_turnin
  goto "Riverglades" 47.4 51.5 radius=20 optional
  turnin 94961

step "ACCEPT [Biting the Hand] from Fuzzle." when quest 94963 is not completed and quest 94963 is not active and quest 94961 is completed and level >= 36
  label: rga_94963_accept
  goto "Riverglades" 47.4 51.5 radius=20 optional
  accept 94963

step "Fuzzle turns on you. Kill him." when quest 94963 is active and quest 94963 is not complete
  label: rga_94963_obj
  goto "Riverglades" 47.4 51.5 radius=20 optional
  complete 94963 objective=1 when quest 94963 is active
  > KILL Fuzzle.

step "TURN IN [Biting the Hand] to Fuzzle's Treasure." when quest 94963 is active
  label: rga_94963_turnin
  goto "Riverglades" 41.7 47.7 radius=20 optional
  turnin 94963

step "Walk south to Turner's Logging Camp." when quest 94931 is active or quest 95330 is active
  label: rga_turner_back
  goto "Riverglades" 42.6 57.5 radius=20

step "Finish the Mudfin heads at the river below the camp." when quest 94842 is active and quest 94842 is not complete
  label: rga_mudfin_finish
  goto "Riverglades" 43.7 58.5 radius=20 optional
  collect 267266 count=8 for=94842 when quest 94842 is active
  > LOOT 8 Mudfin Murloc Heads.
  collect 266157 count=4 for=94842 when quest 94842 is active
  > LOOT 4 Jumbo Crawfish Shells (crawfish at 45.1, 60.8 and 41.9, 66.4).
  collect 266156 count=4 for=94842 when quest 94842 is active
  > LOOT 4 Fresh Manure at the Meadowsbrook farm (45.5, 81.0).

step "TURN IN [Unsavory Plant Food] to Halligan Turner." when quest 94842 is active
  label: rga_94842_turnin
  goto "Riverglades" 41.0 62.7 radius=20 optional
  turnin 94842

step "TURN IN [Stolen Saws] to Halligan Turner." when quest 94931 is active
  label: rga_94931_turnin
  goto "Riverglades" 41.0 62.7 radius=20 optional
  turnin 94931

step "TURN IN [Love Thy Neighbor] to Halligan Turner." when quest 95330 is active
  label: rga_95330_turnin
  goto "Riverglades" 41.0 62.7 radius=20 optional
  turnin 95330

step "ACCEPT [From Seed to Sprout] from Halligan Turner." when quest 94843 is not completed and quest 94843 is not active and quest 94842 is completed and level >= 36
  label: rga_94843_accept
  goto "Riverglades" 41.0 62.7 radius=20 optional
  accept 94843

step "Plant the saplings in the loamy soil." when quest 94843 is active and quest 94843 is not complete
  label: rga_94843_obj
  use 266161 when quest 94843 is active
  goto "Riverglades" 38.2 65.3 radius=20 optional
  complete 94843 when quest 94843 is active
  > USE the sprouting kit on 5 patches of Loamy Soil.

step "TURN IN [From Seed to Sprout] to Halligan Turner." when quest 94843 is active
  label: rga_94843_turnin
  goto "Riverglades" 41.0 62.7 radius=20 optional
  turnin 94843

step "Ride back southeast along the river to Farholde." when quest 94877 is active and quest 94877 is complete
  label: rga_f2_return1
  goto "Riverglades" 43.7 69.4 radius=25
  note: Keep your hearthstone: the Twilight's Shroud trip ends with it.

step "Ride back southeast along the river to Farholde." when quest 94877 is active and quest 94877 is complete
  label: rga_f2_return2
  goto "Riverglades" 50.8 72.7 radius=25

step "Ride back southeast along the river to Farholde." when quest 94877 is active and quest 94877 is complete
  label: rga_f2_return3
  goto "Riverglades" 58.7 75.9 radius=25

step "TURN IN [Saving Sunnyglade] to Demar Brant." when quest 94877 is active
  label: rga_94877_turnin
  goto "Riverglades" 66.6 81.1 radius=20 optional
  turnin 94877
  note: Demar Brant and Ashe Amberhall stand inside Farholde Keep at ground level. Go in through the door at 66.4, 80.8; do not climb to the floors above.

step "TURN IN [Field Marshal's Log] to Demar Brant." when quest 94885 is active
  label: rga_94885_turnin
  goto "Riverglades" 66.6 81.1 radius=20 optional
  turnin 94885

step "ACCEPT [Saving Marshal Ryan] from Demar Brant." when quest 94887 is not completed and quest 94887 is not active and quest 94885 is completed and level >= 36
  label: rga_94887_accept
  goto "Riverglades" 66.6 81.1 radius=20 optional
  accept 94887

step "ACCEPT [Out in the Field] from Demar Brant." when quest 95329 is not completed and quest 95329 is not active and quest 94877 is completed and level >= 36
  label: rga_95329_accept
  goto "Riverglades" 66.6 81.1 radius=20 optional
  accept 95329

step "TURN IN [Scraps of Knowledge] to Ashe Amberhall." when quest 94879 is active
  label: rga_94879_turnin
  goto "Riverglades" 66.7 81.3 radius=20 optional
  turnin 94879

step "TURN IN [Curious Trinkets] to Ashe Amberhall." when quest 94881 is active
  label: rga_94881_turnin
  goto "Riverglades" 66.7 81.3 radius=20 optional
  turnin 94881

step "TURN IN [An Unsettling Discovery] to Ashe Amberhall." when quest 94884 is active
  label: rga_94884_turnin
  goto "Riverglades" 66.7 81.3 radius=20 optional
  turnin 94884

step "ACCEPT [A Small Favor] from Ashe Amberhall." when quest 94907 is not completed and quest 94907 is not active and quest 94881 is completed and level >= 36
  label: rga_94907_accept
  goto "Riverglades" 66.7 81.3 radius=20 optional
  accept 94907

step "ACCEPT [The Western Front] from Demar Brant." when quest 94886 is not completed and quest 94886 is not active and quest 94879 is completed and level >= 38
  label: rga_94886_accept
  goto "Riverglades" 66.6 81.1 radius=20 optional
  accept 94886

step "TURN IN [Stuff 'Em and Stick 'Em] to Ember Bladewhisper." when quest 95156 is active
  label: rga_95156_turnin
  > SKIP [The Sharpest of Blades]. It needs 8 Solid Sharpening Stones (Blacksmithing).
  goto "Riverglades" 66.1 79.8 radius=20 optional
  turnin 95156

step "ACCEPT [Wound Dressings] from Brother Lowley." when quest 96081 is not completed and quest 96081 is not active and quest 94877 is completed and item 4338 >= 20 and level >= 36
  label: rga_96081_accept
  goto "Riverglades" 65.5 79.0 radius=20 optional
  accept 96081
  note: Give all 20 Mageweave to Brother Lowley before taking the bandages.

step "TURN IN [Wound Dressings] to Brother Lowley." when quest 96081 is active and quest 96081 is complete
  label: rga_96081_turnin
  goto "Riverglades" 65.5 79.0 radius=20 optional
  turnin 96081

step "ACCEPT [Doctor's Orderly] from Brother Lowley." when quest 96082 is not completed and quest 96082 is not active and quest 96081 is completed and level >= 36
  label: rga_96082_accept
  goto "Riverglades" 65.5 79.0 radius=20 optional
  accept 96082

step "Bandage the wounded soldiers." when quest 96082 is active and quest 96082 is not complete
  label: rga_96082_obj
  use 272126 when quest 96082 is active
  goto "Riverglades" 65.5 79.6 radius=20 optional
  complete 96082 when quest 96082 is active
  > USE the bandages on 3 Wounded Soldiers lying in the yard.

step "TURN IN [Doctor's Orderly] to Brother Lowley." when quest 96082 is active
  label: rga_96082_turnin
  goto "Riverglades" 65.5 79.0 radius=20 optional
  turnin 96082

step "ACCEPT [Clerical Quarantine] from Brother Lowley." when quest 96083 is not completed and quest 96083 is not active and quest 96082 is completed and level >= 36
  label: rga_96083_accept
  goto "Riverglades" 65.5 79.0 radius=20 optional
  accept 96083

step "TURN IN [Foreman's Plight] to Bertrand Ironbrow." when quest 95943 is active
  label: rga_95943_turnin
  goto "Riverglades" 63.5 80.6 radius=20 optional
  turnin 95943

step "ACCEPT [High Stakes] from Bertrand Ironbrow." when quest 96009 is not completed and quest 96009 is not active and quest 95943 is completed and level >= 36
  label: rga_96009_accept
  goto "Riverglades" 63.5 80.6 radius=20 optional
  accept 96009

step "ACCEPT [Apple of My Eye] from Tessa Dawnbright." when quest 95561 is not completed and quest 95561 is not active and quest 94877 is completed and level >= 36
  label: rga_95561_accept
  goto "Riverglades" 63.9 82.5 radius=20 optional
  accept 95561

step "Pick fresh apples in the Farholde orchard." when quest 95561 is active and quest 95561 is not complete
  label: rga_95561_obj
  goto "Riverglades" 64.3 82.8 radius=20 optional
  complete 95561 objective=1 when quest 95561 is active
  > LOOT 6 Fresh Apples from the trees.

step "TURN IN [Apple of My Eye] to Tessa Dawnbright." when quest 95561 is active
  label: rga_95561_turnin
  goto "Riverglades" 63.9 82.5 radius=20 optional
  turnin 95561

step "ACCEPT [Fit for a Princess] from Tessa Dawnbright." when quest 95913 is not completed and quest 95913 is not active and quest 95561 is completed and level >= 36
  label: rga_95913_accept
  goto "Riverglades" 63.9 82.5 radius=20 optional
  accept 95913

step "TURN IN [Clerical Quarantine] to Sister Rowland." when quest 96083 is active
  label: rga_96083_turnin
  goto "Riverglades" 61.9 83.5 radius=20 optional
  turnin 96083

step "ACCEPT [Something's in the Water] from Sister Rowland." when quest 96083 is completed and quest 96084 is not completed and quest 96084 is not active and level >= 36
  label: rga_96084_accept
  goto "Riverglades" 61.9 83.5 radius=20 optional
  accept 96084
  note: Keep the Empty Phial for the large pond north of the watchtower on the plains circuit.

step "Leave Farholde west toward the coyote hills." when quest 95913 is active and quest 95913 is not complete
  label: rga_coyote_approach
  goto "Riverglades" 58.7 80.0 radius=25

step "Hunt coyotes and Sootfur in the hills southwest of Farholde." when (quest 94617 is active and quest 94617 is not complete) or (quest 95913 is active and quest 95913 is not complete)
  label: rga_coyotes
  goto "Riverglades" 53.6 83.9 radius=20 optional
  goto "Riverglades" 54.9 85.5 radius=20 optional
  complete 95913 objective=1 when quest 95913 is active
  > KILL Plains Coyotes and LOOT 3 Coyote Pelts.
  complete 94617 objective=1 when quest 94617 is active
  > KILL Sootfur and LOOT Sootfur's Pelt.

step "TURN IN [Coyote Huntin'] to Benjy Wheeler." when quest 94617 is active
  label: rga_94617_turnin
  goto "Riverglades" 55.1 73.0 radius=20 optional
  turnin 94617

step "ACCEPT [Wheeler's Fleeing Steeds] from Benjy Wheeler." when quest 94618 is not completed and quest 94618 is not active and quest 94615 is completed and level >= 36
  label: rga_94618_accept_retry
  goto "Riverglades" 55.1 73.0 radius=20 optional
  accept 94618
  note: Choose Next if Benjy has no offer after the coyote hunt.

step "TURN IN [Wheeler's Fleeing Steeds] to the Lost Horse." when quest 94618 is active
  label: rga_94618_turnin_retry
  goto "Riverglades" 53.5 66.6 radius=20 optional
  turnin 94618
  note: Speak to the Lost Horse with the feed. Wait for it to respawn if another player is leading it.

step "ACCEPT [Rescue Roundup] from the Lost Horse." when quest 94992 is not completed and quest 94992 is not active and quest 94618 is completed and level >= 36
  label: rga_94992_accept_retry
  goto "Riverglades" 53.5 66.6 radius=20 optional
  accept 94992

step "Lead the Lost Horse back to Benjy Wheeler." when quest 94992 is active and quest 94992 is not complete
  label: rga_94992_obj_retry
  goto "Riverglades" 55.1 73.0 radius=20 optional
  complete 94992 when quest 94992 is active
  > Walk slowly and keep the horse close.
  note: Stay beside the horse. Wait for credit before talking to Benjy.

step "TURN IN [Rescue Roundup] to Benjy Wheeler." when quest 94992 is active and quest 94992 is complete
  label: rga_94992_turnin_retry
  goto "Riverglades" 55.1 73.0 radius=20 optional
  turnin 94992

step "Follow the river path west toward Turner's Logging Camp." when quest 96009 is active and quest 96009 is not complete
  label: rga_w3_turner1
  goto "Riverglades" 50.8 72.7 radius=20

step "Follow the river path west toward Turner's Logging Camp." when quest 96009 is active and quest 96009 is not complete
  label: rga_w3_turner2
  goto "Riverglades" 43.7 69.4 radius=20

step "Gather wood bundles at Turner's Logging Camp." when quest 96009 is active and quest 96009 is not complete
  label: rga_96009_obj
  goto "Riverglades" 38.7 62.5 radius=20 optional
  complete 96009 objective=1 when quest 96009 is active
  > LOOT 10 Wood Bundles from the stacks around the camp.

step "Head northwest toward Sergeant Riftan." when quest 94886 is active
  label: rga_w3_riftan1
  goto "Riverglades" 42.1 52.0 radius=20
  note: The path climbs west past the edge of Sunnyglade onto the high plains.

step "Head northwest toward Sergeant Riftan." when quest 94886 is active
  label: rga_w3_riftan2
  goto "Riverglades" 36.7 46.1 radius=20

step "TURN IN [The Western Front] to Sergeant Riftan." when quest 94886 is active
  label: rga_94886_turnin
  > SKIP [Twilight Mementos] and its follow-up [Lingering Essence] if Riftan offers them: they belong to the Krol'dok Stronghold dungeon.
  goto "Riverglades" 30.4 49.0 radius=20 optional
  turnin 94886

step "ACCEPT [Carving a Path] from Sergeant Riftan." when quest 94889 is not completed and quest 94889 is not active and quest 94886 is completed and level >= 38
  label: rga_94889_accept
  goto "Riverglades" 30.4 49.0 radius=20 optional
  accept 94889

step "ACCEPT [No Soldier Left Behind] from Sergeant Riftan." when quest 94888 is not completed and quest 94888 is not active and quest 94886 is completed and level >= 38
  label: rga_94888_accept
  goto "Riverglades" 30.4 49.0 radius=20 optional
  accept 94888

step "ACCEPT [A Miner Problem] from Sergeant Riftan." when quest 96015 is not completed and quest 96015 is not active and quest 94886 is completed and level >= 38
  label: rga_96015_accept
  > SKIP [Drop the Hammer] if it is offered: it is an elite quest.
  > SKIP [Bring Me His Head]. Overlord Kilgar is an elite group target, so [News to Farholde] and [The Twilight Threat] are skipped too.
  goto "Riverglades" 30.4 49.0 radius=20 optional
  accept 96015

step "Fight through Twilight's Shroud." when (quest 94888 is active and quest 94888 is not complete) or (quest 94889 is active and quest 94889 is not complete) or (quest 94907 is active and quest 94907 is not complete)
  label: rga_shroud
  goto "Riverglades" 30.4 47.9 radius=20 optional
  goto "Riverglades" 29.8 47.5 radius=20 optional
  goto "Riverglades" 31.0 46.4 radius=20 optional
  complete 94889 objective=1 when quest 94889 is active
  > KILL 8 Twilight Corrupters.
  complete 94889 objective=2 when quest 94889 is active
  > KILL 8 Twilight Fanatics.
  complete 94889 objective=3 when quest 94889 is active
  > KILL 8 Twilight Champions.
  complete 94888 when quest 94888 is active
  > FREE 5 captured Farholde Scouts.
  use 268646 when quest 94907 is active and quest 94907 is not complete
  complete 94907 when quest 94907 is active
  > USE Amberhall's Soulstone at the Twilight conduit (26.7, 47.8) to capture a Twilight Thrall.
  note: The conduit sits at the western edge of the camp, at 26.7, 47.8 and 27.6, 48.0.

step "Walk north through the Shroud toward Marshal Ryan." when quest 94887 is active or (quest 96015 is active and quest 96015 is not complete)
  label: rga_ryan_approach
  goto "Riverglades" 28.8 42.8 radius=20

step "Find Marshal Ryan inside the Shroud." when quest 94887 is active and quest 94887 is not complete
  label: rga_find_ryan
  goto "Riverglades" 26.2 40.8 radius=20 optional
  complete 94887
  > Find Marshal Ryan.
  note: Speak to Ryan and wait for credit.

step "TURN IN [Saving Marshal Ryan] to Marshal Ryan." when quest 94887 is active
  label: rga_94887_turnin
  goto "Riverglades" 26.2 40.8 radius=20 optional
  turnin 94887

step "ACCEPT [Dying Wish] from Marshal Ryan." when quest 94892 is not completed and quest 94892 is not active and quest 94887 is completed and level >= 36
  label: rga_94892_accept
  goto "Riverglades" 26.2 40.8 radius=20 optional
  accept 94892

step "Kill the subjugators outside the mine." when quest 96015 is active and quest 96015 is not complete
  label: rga_96015_out
  goto "Riverglades" 28.0 38.5 radius=20 optional
  goto "Riverglades" 29.2 37.2 radius=20 optional
  complete 96015 objective="Twilight Subjugator" when quest 96015 is active
  > KILL 5 Twilight Subjugators.

step "Enter the ogre mine." when quest 96015 is active and quest 96015 is not complete
  label: rga_mine_in1
  goto "Riverglades" 27.5 36.5 radius=10
  note: Use the opening at the base of the mountains. Avoid Crag'rog outside.

step "Follow the mine tunnel." when quest 96015 is active and quest 96015 is not complete
  label: rga_mine_in2
  goto "Riverglades" 27.1 35.7 radius=10

step "Kill the ogre miners." when quest 96015 is active and quest 96015 is not complete
  label: rga_96015_in
  goto "Riverglades" 26.7 35.0 radius=20 optional
  complete 96015 objective="Ogre Miner" when quest 96015 is active
  > KILL 5 Ogre Miners.

step "Return through the mine tunnel."
  label: rga_mine_reverse
  requires: rga_mine_in2
  goto "Riverglades" 27.1 35.7 radius=10

step "Leave the mine."
  label: rga_mine_out
  requires: rga_mine_in1
  goto "Riverglades" 27.5 36.5 radius=10

step "TURN IN [Carving a Path] to Sergeant Riftan." when quest 94889 is active
  label: rga_94889_turnin
  goto "Riverglades" 30.4 49.0 radius=20 optional
  turnin 94889

step "TURN IN [No Soldier Left Behind] to Sergeant Riftan." when quest 94888 is active
  label: rga_94888_turnin
  goto "Riverglades" 30.4 49.0 radius=20 optional
  turnin 94888
  > SKIP [Bring Me His Head] (elite Overlord Kilgar); News to Farholde and The Twilight Threat require this kill.

step "TURN IN [A Miner Problem] to Sergeant Riftan." when quest 96015 is active
  label: rga_96015_turnin
  goto "Riverglades" 30.4 49.0 radius=20 optional
  turnin 96015

step "HEARTH to Farholde." when quest 94886 is completed and quest 94889 is completed
  label: rga_hearth2
  goto "Riverglades" 66.6 81.1 radius=20
  note: If on cooldown, return via Riftan, Turner's Logging Camp and Meadowsbrook. Choose Next when back in Farholde. This step completes when you arrive, whether you hearth or travel.

step "TURN IN [Dying Wish] to Demar Brant." when quest 94892 is active
  label: rga_94892_turnin
  goto "Riverglades" 66.6 81.1 radius=20 optional
  turnin 94892
  note: Demar Brant and Ashe Amberhall stand inside Farholde Keep at ground level. Go in through the door at 66.4, 80.8; do not climb to the floors above.

step "ACCEPT [Delivering Closure] from Demar Brant." when quest 94893 is not completed and quest 94893 is not active and quest 94892 is completed and level >= 36
  label: rga_94893_accept
  goto "Riverglades" 66.6 81.1 radius=20 optional
  accept 94893
  note: Keep [Delivering Closure]. The guide flies you to Stormwind at the end of this chapter to hand it in (start of chapter 27).

step "TURN IN [A Small Favor] to Ashe Amberhall." when quest 94907 is active
  label: rga_94907_turnin
  > SKIP [Tome of Twilight] if offered. It is a dungeon quest.
  goto "Riverglades" 66.7 81.3 radius=20 optional
  turnin 94907

step "TURN IN [High Stakes] to Bertrand Ironbrow." when quest 96009 is active
  label: rga_96009_turnin
  goto "Riverglades" 63.5 80.6 radius=20 optional
  turnin 96009

step "TURN IN [Fit for a Princess] to Tessa Dawnbright." when quest 95913 is active
  label: rga_95913_turnin
  goto "Riverglades" 63.9 82.5 radius=20 optional
  turnin 95913

step "ACCEPT [Stepped Out] from Tessa Dawnbright." when quest 95961 is not completed and quest 95961 is not active and quest 95913 is completed and level >= 36
  label: rga_95961_accept
  goto "Riverglades" 63.9 82.5 radius=20 optional
  accept 95961

step "Walk north out of Farholde to Watcher Cornelius." when quest 94924 is not completed and quest 94924 is not active
  label: rga_terral_approach
  goto "Riverglades" 61.8 72.0 radius=20

step "TURN IN [Out in the Field] to Watcher Cornelius." when quest 95329 is active
  label: rga_95329_turnin
  goto "Riverglades" 59.5 63.9 radius=20 optional
  turnin 95329

step "ACCEPT [Hunting the Hunters] from Watcher Cornelius." when quest 94924 is not completed and quest 94924 is not active and level >= 36
  label: rga_94924_accept
  goto "Riverglades" 59.5 63.9 radius=20 optional
  accept 94924

step "ACCEPT [A Fur Trade] from Watcher Cornelius." when quest 94925 is not completed and quest 94925 is not active and level >= 36
  label: rga_94925_accept
  goto "Riverglades" 59.5 63.9 radius=20 optional
  accept 94925

step "ACCEPT [A Feast for Buzzards] from the Picked Carcass." when quest 95983 is not completed and quest 95983 is not active and level >= 36
  label: rga_95983_accept
  goto "Riverglades" 61.7 58.9 radius=20 optional
  accept 95983

step "Hunt poachers and lions on the plains." when (quest 94924 is active and quest 94924 is not complete) or (quest 94925 is active and quest 94925 is not complete)
  label: rga_plains
  > SKIP [King of the Wild Plains] later. Ombassa, who roams here, is an elite group target.
  goto "Riverglades" 58.1 52.0 radius=20 optional
  goto "Riverglades" 59.5 54.6 radius=20 optional
  complete 94924 objective=1 when quest 94924 is active
  > KILL 12 Rog'mar Poachers.
  complete 94925 objective=1 when quest 94925 is active
  > KILL ordinary Wildplains Huntresses or Patriarchs and LOOT 8 Prized Lion Hides.

step "ACCEPT [Gaseous Gold] from Sleebo Fizzlespout." when quest 96063 is not completed and quest 96063 is not active and level >= 36
  label: rga_96063_accept
  goto "Riverglades" 68.1 48.6 radius=20 optional
  accept 96063

step "Gather Marsh Gas Vials at the vents." when quest 96063 is active and quest 96063 is not complete
  label: rga_96063_obj
  goto "Riverglades" 61.0 59.0 radius=20 optional
  complete 96063 objective=1 when quest 96063 is active
  > Loot 8 Marsh Gas Vials from Marsh Gas Vents at the water's edge.

step "FILL the Empty Phial at the Freshwater Spout in the big pond." when quest 96084 is active and quest 96084 is not complete
  label: rga_96084_obj
  goto "Riverglades" 62.0 56.2 radius=15 optional
  use 281229
  complete 96084 objective=1
  > The Freshwater Spout sits on the bottom of the largest pond north of the broken watchtower; bubbles rise from it. Swim down and USE the Empty Phial on it.
  note: The Freshwater Spout (the quest text calls it a Freshwater Fissure) is at 62.0, 56.2.

step "TURN IN [A Feast for Buzzards] to Watcher Cornelius." when quest 95983 is active
  label: rga_95983_turnin
  goto "Riverglades" 59.5 63.9 radius=20 optional
  turnin 95983

step "TURN IN [Hunting the Hunters] to Watcher Cornelius." when quest 94924 is active
  label: rga_94924_turnin
  goto "Riverglades" 59.5 63.9 radius=20 optional
  turnin 94924

step "TURN IN [A Fur Trade] to Watcher Cornelius." when quest 94925 is active
  label: rga_94925_turnin
  goto "Riverglades" 59.5 63.9 radius=20 optional
  turnin 94925

step "ACCEPT [Song of the Strider] from Watcher Cornelius." when quest 95984 is not completed and quest 95984 is not active and quest 95983 is completed and level >= 36
  label: rga_95984_accept
  goto "Riverglades" 59.5 63.9 radius=20 optional
  accept 95984

step "ACCEPT [A Few Furs for Friz] from Watcher Cornelius." when quest 94928 is not completed and quest 94928 is not active and quest 94925 is completed and level >= 36
  label: rga_94928_accept
  goto "Riverglades" 59.5 63.9 radius=20 optional
  accept 94928

step "ACCEPT [Preventative Measures] from Watcher Cornelius." when quest 95064 is not completed and quest 95064 is not active and quest 94924 is completed and level >= 36
  label: rga_95064_accept
  goto "Riverglades" 59.5 63.9 radius=20 optional
  accept 95064

step "ACCEPT [Rog'mar Supplies] from Watcher Cornelius." when quest 95426 is not completed and quest 95426 is not active and quest 94924 is completed and level >= 36
  label: rga_95426_accept
  goto "Riverglades" 59.5 63.9 radius=20 optional
  accept 95426

step "ACCEPT [In Need of Relief] from Watcher Cornelius." when quest 96125 is not completed and quest 96125 is not active and quest 94924 is completed and level >= 38
  label: rga_96125_accept
  goto "Riverglades" 59.5 63.9 radius=20 optional
  accept 96125

step "Kill tallstriders for an intact beak." when quest 95984 is active and quest 95984 is not complete
  label: rga_95984_obj
  goto "Riverglades" 65.6 52.0 radius=20 optional
  complete 95984 objective=1 when quest 95984 is active
  > KILL Roving Tallstriders and LOOT an Intact Tallstrider Beak.

step "TURN IN [Gaseous Gold] to Sleebo Fizzlespout." when quest 96063 is active
  label: rga_96063_turnin
  goto "Riverglades" 68.1 48.6 radius=20 optional
  turnin 96063

step "ACCEPT [Rock 'em and Sock 'em] from Sleebo Fizzlespout." when quest 96067 is not completed and quest 96067 is not active and quest 96063 is completed and level >= 36
  label: rga_96067_accept
  goto "Riverglades" 68.1 48.6 radius=20 optional
  accept 96067

step "Help Sleebo test his creation." when quest 96067 is active and quest 96067 is not complete
  label: rga_96067_obj
  goto "Riverglades" 68.1 48.6 radius=20 optional
  complete 96067 when quest 96067 is active
  > Fight Sleebo's mechanical creation when he starts the test.

step "TURN IN [Rock 'em and Sock 'em] to Sleebo Fizzlespout." when quest 96067 is active
  label: rga_96067_turnin
  goto "Riverglades" 68.1 48.6 radius=20 optional
  turnin 96067

step "ACCEPT [Terrors From the Deep] from the Painted Hide." when quest 95260 is not completed and quest 95260 is not active and level >= 38
  label: rga_95260_accept
  goto "Riverglades" 72.4 61.9 radius=20 optional
  accept 95260
  note: The hide lies on the shore rocks.

step "TURN IN [Terrors From the Deep] to Argo Brinewhistle." when quest 95260 is active
  label: rga_95260_turnin
  goto "Riverglades" 79.9 52.6 radius=20 optional
  turnin 95260

step "ACCEPT [It Takes Guts] from Argo Brinewhistle." when quest 95261 is not completed and quest 95261 is not active and quest 95260 is completed and level >= 38
  label: rga_95261_accept
  goto "Riverglades" 79.9 52.6 radius=20 optional
  accept 95261
  note: Save 15 Beast Entrails from nearby beasts. The mushrooms are north of the port. Argo gives you the bait after this turn-in.

step "TURN IN [Twice Misplaced Trust] to Wharfmaster Whizzbuzz." when quest 97332 is active
  label: rga_97332_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 97332

step "ACCEPT [Saltwater Savages] from Wharfmaster Whizzbuzz." when quest 95118 is not completed and quest 95118 is not active and level >= 36
  label: rga_95118_accept
  goto "Riverglades" 79.5 52.7 radius=20 optional
  accept 95118

step "ACCEPT [Unfriendly Competition] from Wharfmaster Whizzbuzz." when quest 95119 is not completed and quest 95119 is not active and level >= 38
  label: rga_95119_accept
  goto "Riverglades" 79.5 52.7 radius=20 optional
  accept 95119

step "ACCEPT [A Taste of the Sea] from Fimbo Greasemitz." when quest 95121 is not completed and quest 95121 is not active and level >= 36
  label: rga_95121_accept
  > SKIP [Not My Circus] if it is offered at the port. It is a Cooking quest.
  goto "Riverglades" 78.8 54.0 radius=20 optional
  accept 95121

step "ACCEPT [WANTED: Trapclaw] from the WANTED! board." when quest 95254 is not completed and quest 95254 is not active and level >= 36
  label: rga_95254_accept
  > SKIP [WANTED: Old Rot-Chum] on the same board. He is an elite group target.
  goto "Riverglades" 78.5 53.9 radius=20 optional
  accept 95254

step "TURN IN [Overseas Delivery] to Friz Frazzlespark." when quest 95144 is active
  label: rga_95144_turnin
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95144

step "TURN IN [Lost Shipping Crate] to Friz Frazzlespark." when quest 94841 is active
  label: rga_94841_turnin
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 94841

step "TURN IN [Lost Shipping Crate] to Friz Frazzlespark." when quest 93443 is active
  label: rga_93443_turnin
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 93443

step "TURN IN [A Few Furs for Friz] to Friz Frazzlespark." when quest 94928 is active
  label: rga_94928_turnin
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 94928

step "ACCEPT [Smuggler's Paradise] from Friz Frazzlespark." when quest 95288 is not completed and quest 95288 is not active and quest 94928 is completed and level >= 38
  label: rga_95288_accept
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95288

step "ACCEPT [Frazzlespark's Crate] from Friz Frazzlespark." when quest 95059 is not completed and quest 95059 is not active and level >= 36
  label: rga_95059_accept
  note: I Know a Guy becomes available after Smuggler's Bargain. Pick it up later for the planned Chapter 34 Booty Bay circuit.
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95059

step "ACCEPT [From Port to Port] from Friz Frazzlespark." when quest 95219 is not completed and quest 95219 is not active and level >= 40
  label: rga_95219_accept
  > SKIP [Lost Shipping Crate] unless you already carry the crate from another zone; then hand it in to Friz.
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95219
  note: Keep [From Port to Port]. You deliver it at Feathermoon Stronghold in chapter 28.

step "TURN IN [Stepped Out] to Gray Dawnbright." when quest 95961 is active
  label: rga_95961_turnin
  goto "Riverglades" 78.9 54.1 radius=20 optional
  turnin 95961

step "ACCEPT [Goes Down Smooth] from Innkeeper Zizplink." when quest 95988 is not completed and quest 95988 is not active and quest 95961 is completed and level >= 36
  label: rga_95988_accept
  goto "Riverglades" 78.9 54.1 radius=20 optional
  accept 95988

step "SET HEARTH with Innkeeper Zizplink."
  label: rga_hearth_powderfuse
  goto "Riverglades" 78.9 54.1 radius=20 optional
  hearth set
  note: Bind here for the return from Cornelius. If still hunting entrails, the route walks back instead.

step "Buy Fresh Chum from Gritta Chumwater." when quest 95988 is active and quest 95988 is not complete and item 271657 < 1
  label: rga_95988_buy
  goto "Riverglades" 78.5 55.1 radius=20 optional
  collect 271657 count=1 for=95988
  > BUY Fresh Chum from Gritta Chumwater.

step "Buy Goblin Degreaser from Kor'gar." when quest 95988 is active and quest 95988 is not complete and item 271653 < 1
  label: rga_degreaser
  goto "Riverglades" 77.6 50.8 radius=20 optional
  collect 271653 count=1 for=95988

step "Buy Expired Poison from Krikshank." when quest 95988 is active and quest 95988 is not complete and item 271654 < 1
  label: rga_poison
  goto "Riverglades" 76.9 51.1 radius=20 optional
  collect 271654 count=1 for=95988

step "Hunt Trapclaw and shore crawlers by the docks." when (quest 95254 is active and quest 95254 is not complete) or (quest 95988 is active and quest 95988 is not complete)
  label: rga_docks
  goto "Riverglades" 79.5 53.5 radius=20 optional
  goto "Riverglades" 78.5 49.6 radius=20 optional
  complete 95254 objective=1 when quest 95254 is active
  > KILL Trapclaw under the Powderfuse docks and LOOT its claw.
  goto "Riverglades" 84.07 45.77 radius=20 optional when quest 95988 is active
  complete 95988 objective=1 when quest 95988 is active
  > KILL Shore Crawlers and LOOT 3 of their parts.

  note: Trapclaw is under the docks. Loot Shore Crawlers to the north for parts and save any Sand Crawler Meat for Fimbo.

step "TURN IN [WANTED: Trapclaw] to Fimbo Greasemitz." when quest 95254 is active
  label: rga_95254_turnin
  goto "Riverglades" 78.8 54.0 radius=20 optional
  turnin 95254

step "TURN IN [Goes Down Smooth] to Innkeeper Zizplink." when quest 95988 is active
  label: rga_95988_turnin
  goto "Riverglades" 78.9 54.1 radius=20 optional
  turnin 95988

step "ACCEPT [Drink Up!] from Innkeeper Zizplink." when quest 95957 is not completed and quest 95957 is not active and quest 95988 is completed and level >= 36
  label: rga_95957_accept
  goto "Riverglades" 78.9 54.1 radius=20 optional
  accept 95957

step "TURN IN [Drink Up!] to Gray Dawnbright." when quest 95957 is active
  label: rga_95957_turnin
  goto "Riverglades" 78.9 54.1 radius=20 optional
  turnin 95957

step "ACCEPT [Her World] from Gray Dawnbright." when quest 95975 is not completed and quest 95975 is not active and quest 95957 is completed and level >= 36
  label: rga_95975_accept
  goto "Riverglades" 78.9 54.1 radius=20 optional
  accept 95975

step "AS YOU GO: Beast Entrails for [It Takes Guts]." when quest 95261 is active and quest 95261 is not complete
  label: rga_95261_carry
  sticky
  complete 95261 objective=1
  > KILL Mature Paletusks, Roving Tallstriders and High Plains Buzzards and LOOT 15 Beast Entrails.
  note: Prioritize High Plains Buzzards and Mature Paletusks (ordinary level 38–39). Loot the crawlers during the dock quests too.

step "AS YOU GO: wildflowers for [Her World]." when quest 95975 is active and quest 95975 is not complete
  label: rga_95975_carry
  sticky
  complete 95975 objective=1
  > LOOT 20 Wildflowers on the plains between the port and Farholde.

step "Follow the coast north toward the Eastsea camp." when (quest 95119 is active and quest 95119 is not complete) or (quest 95288 is active and quest 95288 is not complete) or (quest 95261 is active and quest 95261 is not complete and item 268664 < 8)
  label: rga_north1
  goto "Riverglades" 80.8 41.5 radius=20

step "Eastsea pirate camp." when (quest 95119 is active and quest 95119 is not complete) or (quest 95288 is active and quest 95288 is not complete)
  label: rga_eastsea
  goto "Riverglades" 78.7 27.5 radius=20 optional
  complete 95119 objective=1 when quest 95119 is active
  > KILL 10 Eastsea Buccaneers.
  complete 95119 objective=2 when quest 95119 is active
  > KILL 10 Eastsea Musketeers.
  complete 95288 objective=1 when quest 95288 is active
  > LOOT 8 Smuggled Goods from Buccaneers and Musketeers.

step "Gather Rotflesh Mushrooms west of the camp." when quest 95261 is active and quest 95261 is not complete and item 268664 < 8
  label: rga_mushrooms
  goto "Riverglades" 74.5 25.8 radius=20 optional
  collect 268664 count=8 for=95261
  > Loot 8 Rotflesh Mushrooms.
  note: Search the ground from 73.5, 24.5 to 75.7, 27.0.

step "Head west to the ogre camp at Bolder'ok." when quest 96125 is active
  label: rga_dunston_approach
  goto "Riverglades" 72.0 29.5 radius=20
  note: Follow the camp road uphill along the northeastern edge of Bolder'ok. Dunston is shackled in the shelter at the north end. Avoid Clugfist on the central hill.

step "TURN IN [In Need of Relief] to Dunston Willis." when quest 96125 is active
  label: rga_96125_turnin
  goto "Riverglades" 68.55 12.75 radius=20 optional
  turnin 96125

step "ACCEPT [An Ogre's Captive] from Dunston Willis." when quest 96126 is not completed and quest 96126 is not active and quest 96125 is completed and level >= 38
  label: rga_96126_accept
  goto "Riverglades" 68.55 12.75 radius=20 optional
  accept 96126

step "Kill Gronok the Butcher for the key." when quest 96126 is active and quest 96126 is not complete
  label: rga_96126_obj
  goto "Riverglades" 67.7 19.1 radius=20 optional
  complete 96126 objective=1 when quest 96126 is active
  > KILL Gronok the Butcher and LOOT Gronok's Key.
  note: Come back down the camp road to the large ogre building. Check the fire and the lanes just outside.

step "TURN IN [An Ogre's Captive] to Dunston Willis." when quest 96126 is active
  label: rga_96126_turnin
  goto "Riverglades" 68.55 12.75 radius=20 optional
  turnin 96126
  note: Retrace the road north to Dunston with the key.
  > SKIP [Dunston Checks Out] (contested ogre escort). If accepted manually, stay with him to safety.

step "Escort Dunston out of Bolder'ok." when quest 94927 is active and quest 94927 is not complete
  label: rga_94927_obj
  optional
  goto "Riverglades" 66.0 30.7 radius=20 optional
  complete 94927 when quest 94927 is active
  > Stay with Dunston until he is safe.
  note: Stay close until credit appears. If he dies, abandon the failed escort and continue.

step "Training camps north of Rog'mar." when (quest 95064 is active and quest 95064 is not complete) or (quest 95426 is active and quest 95426 is not complete)
  label: rga_camps
  goto "Riverglades" 60.4 35.0 radius=20 optional
  goto "Riverglades" 61.1 35.9 radius=20 optional
  goto "Riverglades" 59.6 37.9 radius=20 optional
  complete 95064 objective=1 when quest 95064 is active
  > KILL 12 Rog'mar Trainees.
  complete 95426 objective=1 when quest 95426 is active
  > LOOT 8 Rog'mar Supply Crates.
  note: Stay east of 57, 34: Krek the Noxious (elite) stands at the western camp. Blademaster Kaijo (elite) patrols near 58.5, 39.8. Do not enter Rog'mar itself; Horde guards stand there.

step "Skirt east of Rog'mar on the way back to Cornelius." when quest 95064 is complete or quest 95426 is complete or quest 94927 is complete
  label: rga_skirt1
  goto "Riverglades" 66.0 44.0 radius=20

step "Skirt east of Rog'mar on the way back to Cornelius." when quest 95064 is complete or quest 95426 is complete or quest 94927 is complete
  label: rga_skirt2
  goto "Riverglades" 64.0 52.0 radius=20

step "TURN IN [Preventative Measures] to Watcher Cornelius." when quest 95064 is active
  label: rga_95064_turnin
  goto "Riverglades" 59.5 63.9 radius=20 optional
  turnin 95064

step "TURN IN [Rog'mar Supplies] to Watcher Cornelius." when quest 95426 is active
  label: rga_95426_turnin
  goto "Riverglades" 59.5 63.9 radius=20 optional
  turnin 95426

step "TURN IN [Song of the Strider] to Watcher Cornelius." when quest 95984 is active
  label: rga_95984_turnin
  > SKIP [King of the Wild Plains] that follows. Ombassa is an elite group target.
  goto "Riverglades" 59.5 63.9 radius=20 optional
  turnin 95984

step "TURN IN [Dunston Checks Out] to Watcher Cornelius." when quest 94927 is active and quest 94927 is complete
  label: rga_94927_turnin
  goto "Riverglades" 59.5 63.9 radius=20 optional
  turnin 94927

step "ACCEPT [The Rog'mar Situation] from Watcher Cornelius." when quest 95066 is not completed and quest 95066 is not active and quest 95426 is completed and quest 95064 is completed and level >= 36
  label: rga_95066_accept
  goto "Riverglades" 59.5 63.9 radius=20 optional
  accept 95066

step "Finish gathering Beast Entrails before returning to Argo." when quest 95261 is active and quest 95261 is not complete and item 268632 < 15
  label: rga_entrails
  goto "Riverglades" 69.3 66.7 radius=20 optional
  collect 268632 count=15 for=95261
  > Loot 15 Beast Entrails.
  note: Hunt Mature Paletusks toward 75.3, 60.5. Gather Wildflowers between pulls.

step "HEARTH to Powderfuse Port." when quest 95119 is active and quest 95261 is not active
  label: rga_hearth3
  goto "Riverglades" 75.3 60.5 radius=20
  note: If on cooldown, walk east to the port and choose Next there. This step completes when you arrive, whether you hearth or travel.

step "Return east to Powderfuse Port." when quest 95261 is active
  label: rga_port_back
  goto "Riverglades" 75.3 60.5 radius=20
  note: Head northeast into the port. Visit Friz and Whizzbuzz before Argo.

step "TURN IN [Smuggler's Paradise] to Friz Frazzlespark." when quest 95288 is active
  label: rga_95288_turnin
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95288

step "ACCEPT [Smuggler's Special] from Friz Frazzlespark." when quest 95293 is not completed and quest 95293 is not active and quest 95288 is completed and level >= 38
  label: rga_95293_accept
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95293

step "TURN IN [Unfriendly Competition] to Wharfmaster Whizzbuzz." when quest 95119 is active
  label: rga_95119_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 95119
  note: Take both Windstead jobs now. Return here after the kegs and pirates before sailing out to the ships.

step "ACCEPT [Unchecked Expansion] from Wharfmaster Whizzbuzz." when quest 95122 is not completed and quest 95122 is not active and quest 95119 is completed and level >= 38
  label: rga_95122_accept
  goto "Riverglades" 79.5 52.7 radius=20 optional
  accept 95122

step "ACCEPT [A Blast Ye Scurvy Dogs!] from Wharfmaster Whizzbuzz." when quest 95123 is not completed and quest 95123 is not active and quest 95119 is completed and level >= 38
  label: rga_95123_accept
  goto "Riverglades" 79.5 52.7 radius=20 optional
  accept 95123

step "TURN IN [It Takes Guts] to Argo Brinewhistle." when quest 95261 is active and quest 95261 is complete
  label: rga_95261_turnin
  goto "Riverglades" 79.9 52.6 radius=20 optional
  turnin 95261
  note: Take [The Monster Surfaces] from Argo now. The bait comes with that quest.

step "ACCEPT [The Monster Surfaces] from Argo Brinewhistle." when quest 95267 is not completed and quest 95267 is not active and quest 95261 is completed and level >= 38
  label: rga_95267_accept
  goto "Riverglades" 79.9 52.6 radius=20 optional
  accept 95267
  note: Keep the bait in your bags for the wreckage south of the port.

step "Murlocs and crawlers on the Eastwind shore." when (quest 95118 is active and quest 95118 is not complete) or (quest 95121 is active and quest 95121 is not complete)
  label: rga_se_shore
  goto "Riverglades" 74.5 68.8 radius=20 optional
  goto "Riverglades" 66.1 74.6 radius=20 optional
  goto "Riverglades" 74.5 72.1 radius=20 optional
  complete 95118 objective=1 when quest 95118 is active
  > KILL 8 Murloc Warriors.
  complete 95118 objective=2 when quest 95118 is active
  > KILL 8 Murloc Oracles.
  complete 95121 objective=1 when quest 95121 is active
  > LOOT 12 Saltwater Murloc Eyes from murlocs.
  complete 95121 objective=2 when quest 95121 is active
  > LOOT 6 Sand Crawler Meat from Sand Crawlers.

step "Use the bait at fresh wreckage near the murloc islands." when quest 95267 is active and quest 95267 is not complete
  label: rga_monster
  goto "Riverglades" 74.4 72.6 radius=20 optional
  use 268647
  complete 95267
  > Loot the Sea Monster's Head from the Monstrous Threshadon.
  note: Use the Big Ball o' Bait in the water. Keep it and the head for Argo.

step "TURN IN [The Monster Surfaces] to Argo Brinewhistle." when quest 95267 is active
  label: rga_95267_turnin
  goto "Riverglades" 79.9 52.6 radius=20 optional
  turnin 95267

step "TURN IN [Saltwater Savages] to Wharfmaster Whizzbuzz." when quest 95118 is active
  label: rga_95118_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 95118

step "TURN IN [A Taste of the Sea] to Fimbo Greasemitz." when quest 95121 is active
  label: rga_95121_turnin
  goto "Riverglades" 78.8 54.0 radius=20 optional
  turnin 95121

step "Complete the second Eastsea pirate circuit: kegs, bombardiers and raiders." when (quest 95122 is active and quest 95122 is not complete) or (quest 95123 is active and quest 95123 is not complete)
  label: rga_kegs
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

step "TURN IN [Unchecked Expansion] to Wharfmaster Whizzbuzz." when quest 95122 is active and quest 95122 is complete
  label: rga_95122_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 95122

step "TURN IN [A Blast Ye Scurvy Dogs!] to Wharfmaster Whizzbuzz." when quest 95123 is active and quest 95123 is complete
  label: rga_95123_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 95123
  note: Check Whizzbuzz for both ship quests before leaving the port.

step "ACCEPT [Admiral Lamora] from Wharfmaster Whizzbuzz." when quest 95124 is not completed and quest 95124 is not active and quest 95122 is completed and quest 95123 is completed and level >= 38
  label: rga_95124_accept
  goto "Riverglades" 79.5 52.7 radius=20 optional
  accept 95124

step "ACCEPT [See Ya, Scallywags!] from Wharfmaster Whizzbuzz." when quest 95165 is not completed and quest 95165 is not active and quest 95122 is completed and quest 95123 is completed and level >= 38
  label: rga_95165_accept
  goto "Riverglades" 79.5 52.7 radius=20 optional
  accept 95165
  note: Board the southern ship first, then the middle and northern ships. The quest log lists them in reverse order.

step "Swim out to the smugglers' ship." when quest 95293 is active or (quest 95165 is active and quest 95165 is not complete) or (quest 95124 is active and quest 95124 is not complete)
  label: rga_ship_approach
  goto "Riverglades" 86.4 42.1 radius=20
  note: Swim east from the shore. Visit Bentcoin and Haynes on the southern ship before continuing north.

step "TURN IN [Smuggler's Special] to Captain Bentcoin." when quest 95293 is active
  label: rga_95293_turnin
  goto "Riverglades" 91.3 39.7 radius=20 optional
  turnin 95293

step "ACCEPT [Smuggler's Bargain] from Captain Haynes." when quest 95294 is not completed and quest 95294 is not active and quest 95293 is completed and level >= 38
  label: rga_95294_accept
  goto "Riverglades" 91.3 39.8 radius=20 optional
  accept 95294

step "Board the southern Eastsea ship." when quest 95165 is active and quest 95165 is not complete
  label: rga_ship_south
  goto "Riverglades" 91.0 39.5 radius=20 optional
  use 268505
  complete 95165 objective="Third Ship"
  > Third Ship Charge planted.
  note: Use the quest item beside the cannonballs below the top deck. If the English objective label does not advance, check credit before choosing Next.

step "Board the middle Eastsea ship." when quest 95165 is active and quest 95165 is not complete
  label: rga_ship_center
  goto "Riverglades" 90.6 29.2 radius=20 optional
  use 268505
  complete 95165 objective="Second Ship"
  > Second Ship Charge planted.
  note: Check the cannonball pile by the cannons below the top deck.

step "Defeat Admiral Lamora on the middle ship." when quest 95124 is active and quest 95124 is not complete
  label: rga_lamora
  goto "Riverglades" 90.5 29.5 radius=20 optional
  complete 95124 objective="Admiral Lamora"
  > Defeat Admiral Lamora.
  note: Take Lamora's Key before opening the chest.

step "Open the Admiral's Treasure Chest." when quest 95124 is active and quest 95124 is not complete
  label: rga_lamora_chest
  goto "Riverglades" 90.6 29.1 radius=20 optional
  collect 268506 count=1 for=95124
  > Loot Lamora's Loot.

step "Board the northern Eastsea ship." when quest 95165 is active and quest 95165 is not complete
  label: rga_ship_north
  goto "Riverglades" 88.5 25.7 radius=20 optional
  use 268505
  complete 95165 objective="First Ship"
  > First Ship Charge planted.
  note: Check all three ship credits before returning to Powderfuse.

step "TURN IN [Admiral Lamora] to Wharfmaster Whizzbuzz." when quest 95124 is active and quest 95124 is complete
  label: rga_95124_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 95124

step "TURN IN [See Ya, Scallywags!] to Wharfmaster Whizzbuzz." when quest 95165 is active and quest 95165 is complete
  label: rga_95165_turnin
  goto "Riverglades" 79.5 52.7 radius=20 optional
  turnin 95165

step "TURN IN [Smuggler's Bargain] to Friz Frazzlespark." when quest 95294 is active
  label: rga_95294_turnin
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95294

step "ACCEPT [I Know a Guy] from Friz Frazzlespark." when (quest 95295 is not completed and quest 95295 is not active) and quest 95294 is completed and level >= 36
  label: rga_95295_accept
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95295
  note: Carry for the planned Chapter 34 Booty Bay visit; its route includes the follow-up shipment.

step "ACCEPT [Shipping and Handling] from Friz Frazzlespark." when quest 95296 is not completed and quest 95296 is not active and quest 95294 is completed and level >= 36
  label: rga_95296_accept
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95296
  note: Keep [Shipping and Handling]. You hand it in at Steamwheedle Port in chapter 27.

step "ACCEPT [From Port to Port] from Friz Frazzlespark." when quest 95219 is not completed and quest 95219 is not active and level >= 40
  label: rga_95219_accept_last
  goto "Riverglades" 77.1 52.9 radius=20 optional
  accept 95219
  note: If you just reached 40, pick up the cask now for Chapter 28. Choose Next if unavailable.

step "TURN IN [It Takes Guts] to Argo Brinewhistle." when quest 95261 is active and quest 95261 is complete
  label: rga_95261_turnin_late
  goto "Riverglades" 79.9 52.6 radius=20 optional
  turnin 95261
  note: If you finished collecting entrails late, take the follow-up now.

step "ACCEPT [The Monster Surfaces] from Argo Brinewhistle." when quest 95267 is not completed and quest 95267 is not active and quest 95261 is completed and level >= 38
  label: cp14_95267_accept_late
  goto "Riverglades" 79.9 52.6 radius=20 optional
  accept 95267
  note: Keep the bait in your bags for the wreckage south of the port.

step "Use the bait at fresh wreckage near the murloc islands." when quest 95267 is active and quest 95267 is not complete
  label: cp14_95267_obj_late
  goto "Riverglades" 74.4 72.6 radius=20 optional
  use 268647
  complete 95267
  > Loot the Sea Monster's Head from the Monstrous Threshadon.
  note: Use the Big Ball o' Bait in the water. Keep it and the head for Argo.

step "TURN IN [The Monster Surfaces] to Argo Brinewhistle." when quest 95267 is active and quest 95267 is complete
  label: cp14_95267_turn_late
  goto "Riverglades" 79.9 52.6 radius=20 optional
  turnin 95267

step "Walk southwest across the plains to Farholde, picking wildflowers." when quest 95066 is active or quest 95059 is active or quest 95975 is active
  label: rga_home1
  goto "Riverglades" 73.0 57.0 radius=25

step "Finish collecting Wildflowers before leaving the plains." when quest 95975 is active and quest 95975 is not complete
  label: rga_flower_finish
  goto "Riverglades" 70.8 58.0 radius=20 optional
  collect 271823 count=20 for=95975
  > Loot 20 Wildflowers.
  note: Sweep west through 68.4, 61.6 and 65.7, 60.2. Check around the ponds if needed.

step "Walk southwest across the plains to Farholde, picking wildflowers." when quest 95066 is active or quest 95059 is active or quest 95975 is active
  label: rga_home2
  goto "Riverglades" 67.0 61.0 radius=25

step "Walk southwest across the plains to Farholde, picking wildflowers." when quest 95066 is active or quest 95059 is active or quest 95975 is active
  label: rga_home3
  goto "Riverglades" 62.0 70.0 radius=25

step "TURN IN [Frazzlespark's Crate] to Demar Brant." when quest 95059 is active
  label: rga_95059_turnin
  goto "Riverglades" 66.6 81.1 radius=20 optional
  turnin 95059
  note: Demar Brant and Ashe Amberhall stand inside Farholde Keep at ground level. Go in through the door at 66.4, 80.8; do not climb to the floors above.

step "TURN IN [The Rog'mar Situation] to Demar Brant." when quest 95066 is active
  label: rga_95066_turnin
  goto "Riverglades" 66.6 81.1 radius=20 optional
  turnin 95066

step "TURN IN [Her World] to Tessa Dawnbright." when quest 95975 is active and quest 95975 is complete
  label: rga_95975_turnin
  goto "Riverglades" 63.9 82.5 radius=20 optional
  turnin 95975

step "TURN IN [Something's in the Water] to Sister Rowland." when quest 96084 is active and quest 96084 is complete
  label: rga_96084_turnin
  > SKIP [Upstream Contamination], her follow-up: its target Krek the Noxious (59.4, 29.4) is an elite.
  goto "Riverglades" 61.9 83.5 radius=20 optional
  turnin 96084

step "FLY from Farholde to Stormwind to hand in [Delivering Closure]." when quest 94893 is active
  label: rga_fly_stormwind
  goto "Riverglades" 60.7 81.9 radius=20 optional
  fly "Stormwind"
  note: Chapter 27 starts with Abigail Lawson in Cathedral Square. Save the stash for Steamwheedle and any cask for Feathermoon.

step "FLY from Farholde to Thelsamar." when quest 94893 is not active
  label: rga_fly_thelsamar
  goto "Riverglades" 60.7 81.9 radius=20 optional
  fly "Thelsamar"
  note: Chapter 27 flies you from Thelsamar to Menethil Harbor. Keep any deliveries for Steamwheedle and Feathermoon.
]])
