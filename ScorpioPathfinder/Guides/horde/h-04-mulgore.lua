ScorpioPathfinder.LoadBundled([[
format 2
names
  item 4702 "Prospector's Pick"
  quest 99108 "Sparring Match"
  quest 761 "Swoop Hunting"
  quest 860 "Sergra Darkthorn"
  quest 844 "Plainstrider Menace"
  zone 1412 "Mulgore"
  zone 1413 "The Barrens"
  zone 1456 "Thunder Bluff"
  quest 264 "Until Death Do Us Part"
  quest 743 "Dangers of the Windfury"
  quest 744 "Preparation for Ceremony"
  quest 746 "Dwarven Digging"
  quest 749 "The Ravaged Caravan"
  quest 751 "The Ravaged Caravan"
  quest 764 "The Venture Co."
  quest 765 "Supervisor Fizsprocket"
  quest 766 "Mazzranache"
  quest 770 "The Demon Scarred Cloak"
  quest 853 "Apothecary Zamah"
  quest 98435 "Thunderhorn's Report"
  quest 98424 "Fizsprocket's Notes"
  quest 833 "A Sacred Burial"
  quest 861 "The Hunter's Way"
  quest 962 "Serpentbloom"
  quest 97485 "Traditions of the Bluff"
  item 278081 "Sinew Thread"
  item 278080 "Bundle of Dried Cedar Twigs"
  item 278079 "Bundle of Herbs"
  item 278083 "Ceremonial Flint and Tinder"
  item 278078 "Prepared Incense"
  quest 98427 "Ceasing Operations"
  quest 98430 "The Longwalkers"
  quest 99079 "Longwalker Malah"
  quest 99081 "Grim Tidings"
  quest 99101 "Our Ancient Enemy"
  quest 99080 "Drive Them Out"
  quest 99082 "The High Chieftain"
  quest 99411 "Kyle's Gone Missing!"
  item 281031 "Mulgore Expansion Plans"
  item 4854 "Demon Scarred Cloak"

guide h-04-mulgore
title: Chapter 04: Mulgore & Thunder Bluff (12-14)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 12-14
version: 12
next: h-05-barrens

step "TRAVEL to Thunder Bluff; deliver Apothecary Zamah if you have the quest"
  label: book0001
  note: Fly if known, otherwise follow the road into Mulgore and ride the lift. If already in Thunder Bluff, continue.

step "Fly to Thunder Bluff immediately if the route is known." when zone is "The Barrens" and taxi "Thunder Bluff" is known
  label: zamahFly
  goto "The Barrens" 51.5 30.3 radius=20 optional
  fly "Thunder Bluff"

step "Follow the south road to Camp Taurajo, then head west into Mulgore." when zone is "The Barrens" and taxi "Thunder Bluff" is not known
  label: zamahRoad
  goto "The Barrens" 44.6 59.3 radius=20

step "Ride the lift into Thunder Bluff. Go straight to the Pools of Vision."
  label: tbArrive
  enter "Thunder Bluff"

step "TURN IN [Apothecary Zamah] to Apothecary Zamah" when quest 853 is active
  label: book0028
  goto "Thunder Bluff" 22.8 20.9 radius=20 optional
  turnin 853
  note: SKIP [Serpentbloom] (962) from Apothecary Zamah: Wailing Caverns dungeon quest (server QuestInfoID 81), not part of the solo route.

step "ACCEPT [Until Death Do Us Part] from Clarice Foster" when level >= 12 and quest 264 is not completed and quest 264 is not active
  label: book0033
  goto "Thunder Bluff" 28.9 26.4 radius=20 optional
  accept 264
  note: Follow the building interior, cross the bridge, then turn right into the cave. Clarice patrols nearby. Save for Silverpine.

step "LEARN the Thunder Bluff flight path from Tal"
  label: book0027
  goto "Thunder Bluff" 47 49.8 radius=20 optional
  taxi "Thunder Bluff"

step "TURN IN [Thunderhorn's Report] to Arch Druid Hamuul Runetotem on Elder Rise." when game is forever and quest 98435 is active
  label: spf98435_turnin
  goto "Thunder Bluff" 78.3 28.6 radius=20 optional
  turnin 98435
  note: Tauren carry this from Bloodhoof Village. Hamuul is on Elder Rise, east side of Thunder Bluff.

step "ACCEPT [Preparation for Ceremony] from Eyahn Eagletalon" when level >= 7 and quest 744 is not completed and quest 744 is not active
  label: book0029
  goto "Thunder Bluff" 37.7 59.6 radius=20 optional
  accept 744
  note: Take the ramp to the bottom floor.

step "ACCEPT [Traditions of the Bluff] from Eylah Sunhorn" when game is forever and quest 97485 is not completed and quest 97485 is not active
  label: traditions_accept
  optional
  goto "Thunder Bluff" 38 55.9 radius=20 optional
  accept 97485
  note: If not offered, continue.

step "BUY Sinew Thread from Mahu" when game is forever and quest 97485 is active and quest 97485 is not complete and item 278078 < 1
  label: traditions_mahu
  goto "Thunder Bluff" 43.8 45.1 radius=20 optional
  collect 278081 count=1 for=97485
  note: 2nd floor, in tent to the left as you exit. Only one is needed.

step "BUY Bundle of Dried Cedar Twigs from Nata Dawnstrider" when game is forever and quest 97485 is active and quest 97485 is not complete and item 278078 < 1
  label: traditions_nata
  goto "Thunder Bluff" 45 38.8 radius=20 optional
  collect 278080 count=1 for=97485
  note: Only one is needed.

step "BUY Bundle of Herbs from Nida Winterhoof" when game is forever and quest 97485 is active and quest 97485 is not complete and item 278078 < 1
  label: traditions_nida
  goto "Thunder Bluff" 49.6 39.6 radius=20 optional
  collect 278079 count=1 for=97485
  note: Only one is needed.

step "BUY Ceremonial Flint and Tinder from Naal Mistrunner" when game is forever and quest 97485 is active and quest 97485 is not complete and item 278078 < 1
  label: traditions_naal
  goto "Thunder Bluff" 51 52.5 radius=20 optional
  collect 278083 count=1 for=97485
  note: Only one is needed.

step "COMBINE the four ingredients to make incense" when game is forever and quest 97485 is active
  label: traditions_craft
  goto "Thunder Bluff" 51 52.5 radius=20 optional
  use 278079
  complete 97485 objective=1

step "SPREAD the incense at the ceremonial site on Hunter Rise" when game is forever and quest 97485 is active
  label: traditions_spread
  goto "Thunder Bluff" 53 87.8 radius=20 optional
  use 278078
  complete 97485
  note: Use the incense by the mat and burner on the south-facing cliff.

step "TURN IN [Traditions of the Bluff] to Eylah Sunhorn" when (game is forever and quest 97485 is active) and quest 97485 is complete
  label: traditions_turnin
  goto "Thunder Bluff" 38 55.9 radius=20 optional
  turnin 97485

step "RIDE the lift down and travel to Bloodhoof Village" when race in (orc, troll, undead, skyborne)
  label: book0002
  goto "Mulgore" 46.2 62.4 radius=20
  note: Keep Crossroads as your hearth if already set there.

step "ACCEPT [Kyle's Gone Missing!] from Ahab Wheathoof" when game is forever and quest 99411 is not completed and quest 99411 is not active
  label: kyle_accept
  goto "Mulgore" 47.3 57.7 radius=20 optional
  accept 99411
  note: Collect Tender Strider Meat while hunting on the plains.

step "ACCEPT [Sparring Match] from Krang Stonehoof" when game is forever and race in (orc, troll, undead, skyborne) and quest 99108 is not completed and quest 99108 is not active
  label: cp69_sparring_accept
  goto "Mulgore" 48.4 63.7 radius=20 optional
  accept 99108
  note: Fight Novice Warriors in the arena if offered; no player duels required.

step "Defeat three Novice Warriors in the arena" when game is forever and race in (orc, troll, undead, skyborne) and quest 99108 is active and quest 99108 is not complete
  label: cp69_sparring_complete
  goto "Mulgore" 48.4 63.7 radius=20 optional
  complete 99108

step "TURN IN [Sparring Match] to Krang Stonehoof" when game is forever and race in (orc, troll, undead, skyborne) and quest 99108 is active and quest 99108 is complete
  label: cp69_sparring_turn
  goto "Mulgore" 48.4 63.7 radius=20 optional
  turnin 99108


step "ACCEPT [Mazzranache] from Maur Raincaller" when race in (orc, troll, undead, skyborne) and quest 766 is not completed and quest 766 is not active
  label: book0006
  goto "Mulgore" 46.2 60.8 radius=20 optional when game is forever
  goto "Mulgore" 47 57.1 radius=20 optional when game is classic
  accept 766

step "ACCEPT [Swoop Hunting] from Harken Windtotem" when race in (orc, troll, undead, skyborne) and quest 761 is not active and quest 761 is not completed
  label: cp69_swoop_accept
  goto "Mulgore" 47.7 62.7 radius=20 optional when game is forever
  goto "Mulgore" 48.7 59.3 radius=20 optional when game is classic
  accept 761

step "ACCEPT [Dwarven Digging] from Baine Bloodhoof" when race in (orc, troll, undead, skyborne) and quest 746 is not completed and quest 746 is not active
  label: book0004
  goto "Mulgore" 46.7 63.4 radius=20 optional when game is forever
  goto "Mulgore" 47.5 60.2 radius=20 optional when game is classic
  accept 746

step "ACCEPT [Dangers of the Windfury] from Ruul Eagletalon" when race in (orc, troll, undead, skyborne) and quest 743 is not completed and quest 743 is not active
  label: book0003
  goto "Mulgore" 46.6 64.9 radius=20 optional when game is forever
  goto "Mulgore" 47.4 62 radius=20 optional when game is classic
  accept 743

step "TALK to Skorn Whitecloud about Ghost Howl" when race in (orc, troll, undead, skyborne) and quest 770 is not completed
  label: ghoststory
  optional
  goto "Mulgore" 46 63.4 radius=20 optional

step "ACCEPT [The Hunter's Way] from Skorn Whitecloud" when level >= 10 and quest 861 is not completed and quest 861 is not active
  label: hunter_accept
  goto "Mulgore" 46 63.4 radius=20 optional
  accept 861
  note: Collect 4 claws from Flatland Prowlers in the northern plains.

step "ACCEPT [Longwalker Malah] from Brave Wildrunner" when game is forever and quest 99079 is not completed and quest 99079 is not active
  label: malah_accept
  goto "Mulgore" 46.7 63.8 radius=20 optional
  accept 99079
  note: Brave Wildrunner patrols Bloodhoof Village.

step "ACCEPT [The Ravaged Caravan] from Morin Cloudstalker" when race in (orc, troll, undead, skyborne) and quest 749 is not completed and quest 749 is not active
  label: book0005
  goto "Mulgore" 50.3 62.9 radius=20 optional when game is forever
  goto "Mulgore" 51.9 59.6 radius=20 optional when game is classic
  accept 749
  note: Morin patrols the road east of Bloodhoof Village.

step "TURN IN [Longwalker Malah] to Malah Longwind" when game is forever and quest 99079 is active
  label: malah_turnin
  goto "Mulgore" 57.6 63.2 radius=20 optional
  turnin 99079

step "ACCEPT [Grim Tidings] from Malah Longwind (use the report if offered as an item quest)" when game is forever and quest 99079 is completed and quest 99081 is not completed and quest 99081 is not active
  label: grim_accept
  goto "Mulgore" 57.6 63.2 radius=20 optional
  accept 99081

step "TURN IN [The Ravaged Caravan] to the Sealed Supply Crate" when quest 749 is active
  label: book0007
  goto "Mulgore" 51.9 53.4 radius=20 optional when game is forever
  goto "Mulgore" 53.7 48.2 radius=20 optional when game is classic
  turnin 749

step "ACCEPT [The Ravaged Caravan] from the Sealed Supply Crate" when quest 749 is completed and quest 751 is not completed and quest 751 is not active
  label: book0008
  goto "Mulgore" 51.9 53.4 radius=20 optional when game is forever
  goto "Mulgore" 53.7 48.2 radius=20 optional when game is classic
  accept 751

step "Collect animal parts for Mazzranache" when quest 766 is active or quest 761 is active
  label: mazzranache_parts
  goto "Mulgore" 48.5 48.7 radius=20 optional when game is forever and quest 766 is active
  goto "Mulgore" 49.7 42.6 radius=20 optional when game is classic and quest 766 is active
  complete 766 objective=1 count=1 when quest 766 is active
  > Collect a Prairie Wolf Heart
  goto "Mulgore" 50.7 45.9 radius=20 optional when game is forever and quest 766 is active
  goto "Mulgore" 52.3 39.2 radius=20 optional when game is classic and quest 766 is active
  complete 766 objective=2 count=1 when quest 766 is active
  > Collect a Flatland Cougar Femur
  goto "Mulgore" 49.7 48.5 radius=20 optional when (quest 766 is active) and (game is forever)
  goto "Mulgore" 51.1 42.3 radius=20 optional when (quest 766 is active) and (game is classic)
  complete 766 objective=3 count=1 when quest 766 is active
  > KILL Plainstriders for a Plainstrider Scale
  goto "Mulgore" 50.3 47.2 radius=20 optional when (quest 766 is active) and (game is forever)
  goto "Mulgore" 51.9 40.8 radius=20 optional when (quest 766 is active) and (game is classic)
  complete 766 objective=4 count=1 when quest 766 is active
  > KILL Swoops for a Swoop Gizzard
  goto "Mulgore" 50.3 47.2 radius=45 optional when game is forever and quest 761 is active
  goto "Mulgore" 51.9 40.8 radius=45 optional when game is classic and quest 761 is active
  complete 761 when quest 761 is active
  > Collect 8 Trophy Swoop Quills from the same Swoops; continue hunting nearby Swoops until done.
  note: Hunt all four species while exploring; finish only the missing parts.

step "TURN IN [Grim Tidings] to Brave Wildrunner" when game is forever and quest 99081 is active
  label: grim_turnin
  goto "Mulgore" 46.7 63.8 radius=20 optional
  turnin 99081

step "ACCEPT [Our Ancient Enemy] from Brave Wildrunner (use the report if offered as an item quest)" when game is forever and quest 99081 is completed and quest 99101 is not completed and quest 99101 is not active
  label: enemy_accept
  goto "Mulgore" 46.7 63.8 radius=20 optional
  accept 99101

step "TURN IN [Our Ancient Enemy] to Baine Bloodhoof" when game is forever and quest 99101 is active
  label: enemy_turnin
  goto "Mulgore" 46.7 63.4 radius=20 optional
  turnin 99101

step "ACCEPT [Drive Them Out] from Baine Bloodhoof" when game is forever and quest 99101 is completed and quest 99080 is not completed and quest 99080 is not active
  label: drive_accept
  goto "Mulgore" 46.7 63.4 radius=20 optional
  accept 99080

step "TURN IN [The Ravaged Caravan] to Morin Cloudstalker" when race in (orc, troll, undead, skyborne) and quest 751 is active
  label: book0015
  goto "Mulgore" 50.3 62.9 radius=20 optional when game is forever
  goto "Mulgore" 51.9 59.6 radius=20 optional when game is classic
  turnin 751

step "ACCEPT [The Venture Co.] from Morin Cloudstalker" when race in (orc, troll, undead, skyborne) and quest 751 is completed and quest 764 is not completed and quest 764 is not active
  label: book0016
  goto "Mulgore" 50.3 62.9 radius=20 optional when game is forever
  goto "Mulgore" 51.9 59.6 radius=20 optional when game is classic
  accept 764

step "ACCEPT [Supervisor Fizsprocket] from Morin Cloudstalker" when race in (orc, troll, undead, skyborne) and quest 751 is completed and quest 765 is not completed and quest 765 is not active
  label: book0017
  goto "Mulgore" 50.3 62.9 radius=20 optional when game is forever
  goto "Mulgore" 51.9 59.6 radius=20 optional when game is classic
  accept 765

step "KILL 6 Galak Centaurs and 4 Galak Outrunners; defeat Herak the Pillager and loot his head" when game is forever and quest 99080 is active
  label: drive_complete
  goto "Mulgore" 62.9 60.8 radius=20 optional
  complete 99080 objective=1
  > Kill 6 Galak Centaurs
  complete 99080 objective=2
  > Kill 4 Galak Outrunners
  complete 99080 objective=3
  > Loot Herak the Pillager's head
  note: Search for Herak around (58.7, 60.7).

step "The Venture Co. and nearby quests" when (quest 764 is active) or (quest 765 is active)
  label: grouped_book0020
  goto "Mulgore" 61.2 49.3 radius=20 optional when quest 764 is active
  complete 764 objective=1 count=14 when quest 764 is active
  > KILL 14 Venture Co. Workers at the mine east of the ravaged caravan
  complete 764 objective=2 when quest 764 is active
  > KILL 6 Venture Co. Supervisors at the mine
  goto "Mulgore" 61.2 49.3 radius=20 optional when quest 765 is active
  complete 765 when quest 765 is active
  > KILL Supervisor Fizsprocket inside the Venture Co. mine and loot his Clipboard

step "Kill Supervisor Fizsprocket and loot the Mulgore Expansion Plans." when game is forever and race in (orc, troll, undead, skyborne) and quest 98424 is not completed and quest 98424 is not active and item 281031 < 1
  label: hunt98424
  goto "Mulgore" 60.7 49.9 radius=20 optional
  collect 281031 count=1
  note: Loot him before leaving the mine.

step "Use the item in your bags to ACCEPT [Fizsprocket's Notes]." when game is forever and race in (orc, troll, undead, skyborne) and quest 98424 is not completed and quest 98424 is not active and item 281031 >= 1
  label: fiznotes
  use 281031
  accept 98424

step "Complete Fizsprocket's Notes" when (game is forever and quest 98424 is active)
  label: grouped_forever98424note1
  goto "Mulgore" 61.7 47.3 radius=20 optional when game is forever and quest 98424 is active
  complete 98424 objective=2 when game is forever and quest 98424 is active
  > LOOT Barrens Operations Best Practices inside the mine
  goto "Mulgore" 59.0 46.4 radius=20 optional when game is forever and quest 98424 is active
  complete 98424 objective=3 when game is forever and quest 98424 is active
  > LOOT One Gerenzo, of Stonetalon inside the mine
  goto "Mulgore" 58.6 47.3 radius=20 optional when game is forever and quest 98424 is active
  complete 98424 objective=1 when game is forever and quest 98424 is active
  > LOOT Shredder Operation Instructions inside the mine

step "TURN IN [The Venture Co.] to Morin Cloudstalker" when race in (orc, troll, undead, skyborne) and quest 764 is active
  label: book0023
  goto "Mulgore" 50.3 62.9 radius=20 optional when game is forever
  goto "Mulgore" 51.9 59.6 radius=20 optional when game is classic
  turnin 764

step "TURN IN [Supervisor Fizsprocket] to Morin Cloudstalker" when race in (orc, troll, undead, skyborne) and quest 765 is active
  label: book0024
  goto "Mulgore" 50.3 62.9 radius=20 optional when game is forever
  goto "Mulgore" 51.9 59.6 radius=20 optional when game is classic
  turnin 765

step "TURN IN [Fizsprocket's Notes] to Morin Cloudstalker" when (game is forever and quest 98424 is active) and quest 98424 is complete
  label: fizturn
  goto "Mulgore" 50.3 62.9 radius=20 optional
  turnin 98424
  note: SKIP [Ceasing Operations] while solo. The shredder is elite.

step "OPTIONAL: ACCEPT [Ceasing Operations] from Morin Cloudstalker" when game is forever and quest 98424 is completed and quest 98427 is not completed and quest 98427 is not active and grouped
  label: ceasing_accept
  optional
  goto "Mulgore" 50.3 62.9 radius=20 optional
  accept 98427
  note: Elite quest. Skip unless you have a group and want the extra challenge.

step "OPTIONAL: Defeat the level 12 elite Venture Co. shredder and recover the Clearcutter Key" when game is forever and quest 98427 is active
  label: ceasing_complete
  optional
  goto "Mulgore" 56.8 42.8 radius=20 optional
  complete 98427
  note: Skip if you cannot defeat it safely.

step "OPTIONAL: TURN IN [Ceasing Operations] to Morin Cloudstalker" when (game is forever and quest 98427 is active) and quest 98427 is complete
  label: ceasing_turnin
  optional
  goto "Mulgore" 50.3 62.9 radius=20 optional
  turnin 98427
  note: Only turn in if you have the key.

step "TURN IN [Drive Them Out] to Baine Bloodhoof" when (game is forever and quest 99080 is active) and quest 99080 is complete
  label: drive_turnin
  goto "Mulgore" 46.7 63.4 radius=20 optional
  turnin 99080

step "ACCEPT [The High Chieftain] from Baine Bloodhoof" when game is forever and quest 99080 is completed and quest 99082 is not completed and quest 99082 is not active
  label: chieftain_accept
  goto "Mulgore" 46.7 63.4 radius=20 optional
  accept 99082

step "TURN IN [Mazzranache] to Maur Raincaller" when race in (orc, troll, undead, skyborne) and quest 766 is active
  label: book0025
  goto "Mulgore" 46.2 60.8 radius=20 optional when game is forever
  goto "Mulgore" 47 57.1 radius=20 optional when game is classic
  turnin 766

step "TURN IN [Swoop Hunting] to Harken Windtotem" when quest 761 is active and quest 761 is complete
  label: cp69_swoop_turnin
  goto "Mulgore" 47.7 62.7 radius=20 optional when game is forever
  goto "Mulgore" 48.7 59.3 radius=20 optional when game is classic
  turnin 761

step "FEED Kyle the Frenzied with Tender Strider Meat" when game is forever and quest 99411 is active
  label: kyle_feed
  goto "Mulgore" 47.3 57.7 radius=20 optional
  use 287505
  complete 99411
  note: If you still need meat, kill striders east of town. Place the meat near Kyle as he runs around the village.

step "TURN IN [Kyle's Gone Missing!] to Ahab Wheathoof" when (game is forever and quest 99411 is active) and quest 99411 is complete
  label: kyle_turnin
  goto "Mulgore" 47.3 57.7 radius=20 optional
  turnin 99411

step "ESCORT Perith Stormhoof out of Palemane Rock" when game is forever and quest 98430 is active
  label: longwalkers_complete
  optional
  goto "Mulgore" 37.2 64.6 radius=20 optional
  complete 98430
  note: Stay with Perith and protect him until the escort completes.

step "KILL Bael'dun Diggers and Appraisers for 5 Prospector's Picks; use the forge at 33.1, 54.75 to convert them into Broken Tools" when quest 746 is active and quest 746 is not complete
  label: book0014
  goto "Mulgore" 33.1 54.75 radius=20 optional
  > Kill Bael'dun Diggers and Appraisers for Prospector's Picks. Right-click each pick at the forge until you have 5 Broken Tools.
  note: Count existing Broken Tools toward the total; no need for five additional picks if some tools are already made.
  use 4702
  complete 746
  note: SKIP [The Longwalkers] in Forever: optional escort at Palemane Rock (33.1, 65.9). If already accepted, use the optional escort step.

step "KILL Windfury Harpies and Windfury Wind Witches for 8 Windfury Talons" when quest 743 is active
  label: book0013
  goto "Mulgore" 34.1 48.1 radius=20 optional when game is forever
  goto "Mulgore" 32.5 41.9 radius=20 optional when game is classic
  complete 743

step "Hunt Ghost Howl for the Demon Scarred Cloak." when race in (orc, troll, undead, skyborne) and quest 770 is not completed and quest 770 is not active and item 4854 < 1
  label: hunt770
  optional
  goto "Mulgore" 38.1 25 radius=20 optional
  collect 4854 count=1
  note: Search along the patrol. If absent, continue and check on your return.

step "Use the item in your bags to ACCEPT [The Demon Scarred Cloak]." when race in (orc, troll, undead, skyborne) and quest 770 is not completed and quest 770 is not active and item 4854 >= 1
  label: ghostaccept
  use 4854
  accept 770

step "Windfury feather collection" when quest 744 is active
  label: grouped_windfury_feathers
  goto "Mulgore" 36.9 26.6 radius=45 optional when game is forever
  goto "Mulgore" 36.3 12 radius=45 optional when game is classic
  complete 744 objective=1
  > Collect 6 Azure Feathers from Windfury Sorceresses
  goto "Mulgore" 36.4 26.5 radius=45 optional when game is forever
  goto "Mulgore" 35.2 12.8 radius=45 optional when game is classic
  complete 744 objective=2
  > Collect 6 Bronze Feathers from Windfury Matriarchs

step "KILL Flatland Prowlers for 4 Flatland Prowler Claws" when quest 861 is active
  label: hunter_complete
  goto "Mulgore" 51.8 22.6 radius=35 optional when game is forever
  goto "Mulgore" 44.9 13 radius=20 optional when game is classic
  complete 861

step "ACCEPT [A Sacred Burial] from Lorekeeper Raintotem" when level >= 7 and quest 833 is not completed and quest 833 is not active
  label: burial_accept
  goto "Mulgore" 57 34.5 radius=20 optional when game is forever
  goto "Mulgore" 59.9 25.6 radius=20 optional when game is classic
  accept 833

step "KILL 8 Bristleback Interlopers at Red Rocks" when quest 833 is active
  label: burial_complete
  goto "Mulgore" 57.4 31.5 radius=35 optional when game is forever
  goto "Mulgore" 59.9 25.6 radius=20 optional when game is classic
  complete 833
  note: Follow the accessible path north of the quest giver.

step "TURN IN [A Sacred Burial] to Lorekeeper Raintotem" when quest 833 is active
  label: burial_turnin
  goto "Mulgore" 57 34.5 radius=20 optional when game is forever
  goto "Mulgore" 59.9 25.6 radius=20 optional when game is classic
  turnin 833

step "TURN IN [Dangers of the Windfury] to Ruul Eagletalon" when race in (orc, troll, undead, skyborne) and quest 743 is active
  label: book0018
  goto "Mulgore" 46.6 64.9 radius=20 optional when game is forever
  goto "Mulgore" 47.4 62 radius=20 optional when game is classic
  turnin 743

step "TURN IN [Dwarven Digging] to Baine Bloodhoof" when race in (orc, troll, undead, skyborne) and quest 746 is active
  label: book0019
  goto "Mulgore" 46.7 63.4 radius=20 optional when game is forever
  goto "Mulgore" 47.5 60.2 radius=20 optional when game is classic
  turnin 746

step "TURN IN [The Demon Scarred Cloak] to Skorn Whitecloud" when quest 770 is active
  label: ghostturn
  goto "Mulgore" 46 63.4 radius=20 optional
  turnin 770

step "RETURN to Thunder Bluff by the lift" when zone is "Mulgore"
  label: book0026
  goto "Thunder Bluff" 30 60 radius=20

step "TURN IN [Preparation for Ceremony] to Eyahn Eagletalon" when (quest 744 is active) and quest 744 is complete
  label: book0032
  goto "Thunder Bluff" 37.7 59.6 radius=20 optional
  turnin 744

step "TURN IN [The Hunter's Way] to Melor Stonehoof" when (quest 861 is active) and quest 861 is complete
  label: hunter_turnin
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  turnin 861

step "ACCEPT [Sergra Darkthorn] from Melor Stonehoof if the introduction is still available" when quest 861 is completed and quest 860 is not completed and quest 860 is not active and quest 844 is not completed and quest 844 is not active
  label: cp25_sergra_accept
  optional
  goto "Thunder Bluff" 61.5 80.9 radius=20 optional
  accept 860
  note: Deliver at the Crossroads; no additional travel beyond the next chapter.

step "TURN IN [The High Chieftain] to Cairne Bloodhoof" when game is forever and quest 99082 is active
  label: chieftain_turnin
  goto "Thunder Bluff" 60.9 51.7 radius=20 optional
  turnin 99082

step "TURN IN [The Longwalkers] to Cairne Bloodhoof" when (game is forever and quest 98430 is active) and quest 98430 is complete
  label: longwalkers_turnin
  optional
  goto "Thunder Bluff" 60.9 51.7 radius=20 optional
  turnin 98430

step "TRAVEL to the Crossroads"
  label: book0034
  goto "Thunder Bluff" 47 49.8 radius=20
  note: Fly if the flight path is known; otherwise follow the road east into the Barrens and north to the Crossroads. Continue with Guide 05 The Barrens (Central) & Ratchet.
  note: Train available abilities before leaving if desired; class quests are in the separate class guide.

step "Fly to the Crossroads." when taxi "Crossroads" is known and zone is "Thunder Bluff"
  label: backCross
  fly "Crossroads"

step "Arrive in the Barrens. If walking, leave Mulgore via Camp Taurajo."
  label: backBarrens
  enter "The Barrens"
]])
