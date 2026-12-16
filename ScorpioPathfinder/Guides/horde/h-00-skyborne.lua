ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 842 "Crossroads Conscription"
  quest 840 "Conscript of the Horde"
  quest 816 "Lost But Not Forgotten"
  zone 2521 "Zephras Isle"
  zone 1412 "Mulgore"
  zone 1454 "Orgrimmar"
  zone 1411 "Durotar"
  zone 1456 "Thunder Bluff"
  quest 834 "Winds in the Desert"
  quest 835 "Securing the Lines"
  quest 97281 "A Simmering Storm"
  quest 97282 "Stormy Potential"
  item 277661 "Dull Storm Orb"
  zone 1413 "The Barrens"
  quest 92460 "Coming of Age"
  quest 92461 "Harmony in Balance"
  quest 92462 "Infestation Investigation"
  quest 92463 "The Cirrusfly Queen"
  quest 92464 "Elemental Unrest"
  quest 92465 "Agitators"
  quest 92469 "Return to Rorian"
  quest 92470 "Foul Matriarch"
  quest 92471 "Aetheen of the Gales"
  quest 92472 "The Next Step"
  quest 92473 "Aggressive Encroachment"
  quest 92474 "Falling With Style"
  quest 92514 "Welcome to Shen'dar Village"
  quest 92515 "The Problem With Prideclaws"
  quest 92516 "Hippogryph Harassment"
  quest 92517 "The Criminal Element"
  quest 92528 "Among the Faithful"
  quest 92529 "Falaath Village"
  quest 92544 "Al'Aketh Thugs"
  quest 92550 "Havoc in the Highlands"
  quest 92553 "Restocking the Larders"
  quest 92579 "To Valanaar"
  quest 92595 "The Windshapers"
  quest 92598 "The Gift of Skysight"
  quest 92640 "Desperate Times"
  quest 92642 "Disrupting Logistics"
  quest 92643 "The Turncoat"
  quest 92644 "Unfortunate News"
  quest 92645 "Breaking the Breaker"
  quest 92646 "Confront Lorthuna"
  quest 92679 "Blood Tithe"
  quest 92682 "Make Yourself Useful"
  quest 92683 "Flutterfly Dust"
  quest 92684 "Ornery Ornery Galestriders"
  quest 92685 "The Hills Have Eyes"
  quest 92693 "Standing Our Ground"
  quest 92698 "What Is My Purpose?"
  quest 92700 "The Grand Skyseer"
  quest 92703 "Deliver the News"
  quest 92708 "A Grand Adventure"
  quest 92871 "In Service of Zephras"
  quest 92880 "Return to Valanaar"
  quest 92881 "The High Elder's Request"
  quest 92947 "Making Our Move"
  quest 93036 "Infiltrating the Cult"
  quest 93065 "Prepare for Battle"
  quest 93090 "What Comes Next"
  quest 93159 "The Strange Hermit"
  quest 93160 "The Forest's Bounty"
  quest 93161 "The Ancient Hilt"
  quest 93165 "Mercy Falls on Deaf Ears"
  quest 93172 "Free the Hollows"
  quest 93174 "The Malfunctioning Construct"
  quest 93317 "Crab Season"
  quest 93319 "Pilfered Windstones"
  quest 93320 "Tower Defense"
  quest 93552 "Harvesting Windstones"
  quest 93735 "The Broken Construct"
  quest 93736 "Unwelcome Spirits"
  quest 93737 "The Broken Construct"
  quest 93738 "The Broken Construct"
  quest 93740 "Blood for Blood"
  quest 93746 "A Firm Response"
  quest 93836 "The Fate of Zephras"
  quest 93926 "The Western Watch"
  quest 93927 "A Last Request"
  quest 93948 "Deliver the Signet"
  quest 93951 "A Little Beauty"
  quest 93958 "The Inner Sanctum"
  quest 94411 "Meddlesome Mages"
  quest 94414 "The Anchors of Zephras"
  quest 94484 "Unnerving Silence"
  quest 94485 "Tears of the Lady"
  quest 94486 "Feathers for Binding"
  quest 94487 "Unwanted and Unworthy"
  quest 94488 "The Ties That Bind"
  quest 94489 "The Wounds of Betrayal"
  quest 94490 "Ripped Missive"
  quest 94491 "The Fate of the Den"
  quest 94493 "A Sacrifice in Vain"
  quest 94568 "The Cult's True Plans"
  quest 94896 "Aid For The Refugees"
  quest 94897 "The Fate of a Loved One"
  quest 95349 "The Earthen Ring"
  quest 95350 "Welcome to Azeroth"
  quest 96101 "The Great Outdoors"
  quest 96638 "The Adventurer"
  quest 98024 "Journey to the Crossroads"
  quest 98512 "Al'Aketh Assassins"
  item 253666 "Flutterfly Swatter"
  item 265476 "Ripped Missive"
  item 260880 "Air Construct Core"
  item 260881 "Crystallized Lightning"
  item 260883 "Enchanted Gyrozephyr"
  quest 92551 "Stolen Supplies"
  quest 93949 "Bugged"
  quest 93459 "More Al'Aketh Ears"

guide h-00-skyborne
title: Chapter 00: Skyborne: Zephras Isle (1-13)
group: Scorpio Starting
games: forever
faction: horde
races: skyborne
levels: 1-13
version: 10
next: h-03-barrens

step "ACCEPT [Coming of Age] from Ailee Farheart (42.8, 23.4)." when (quest 92460 is not completed) and quest 92460 is not active
  label: skyborne001
  goto "Zephras Isle" 42.8 23.4 radius=20 optional
  accept 92460
  note: Train available combat abilities in town as you level; class and profession quests belong in separate guides.

step "TURN IN [Coming of Age] to Rorian the Dayseeker (42.1, 23.5)." when (quest 92460 is active)
  label: skyborne002
  goto "Zephras Isle" 42.1 23.5 radius=20 optional
  turnin 92460

step "ACCEPT [Harmony in Balance] from Rorian the Dayseeker (42.1, 23.5)." when (quest 92461 is not completed) and quest 92461 is not active
  label: skyborne003
  goto "Zephras Isle" 42.1 23.5 radius=20 optional
  accept 92461

step "ACCEPT [Infestation Investigation] from Elatrell Featherlight (43.4, 24.8)." when (quest 92462 is not completed) and quest 92462 is not active
  label: skyborne004
  goto "Zephras Isle" 43.4 24.8 radius=20 optional
  accept 92462

step "KILL 8 Juvenile Vuldren and 8 Pesky Cirrusflies (lvl 1) in Thendal Grove." when (quest 92461 is active) or (quest 92462 is active)
  label: skyborne273
  goto "Zephras Isle" 43.2 25.4 radius=20 optional when (quest 92461 is active) and (quest 92461 is not complete)
  complete 92461 objective=1 count=8 when quest 92461 is active
    > Kill Juvenile Vuldren
  goto "Zephras Isle" 46.2 26.7 radius=20 optional when (quest 92462 is active) and (quest 92462 is not complete)
  complete 92462 objective=1 count=8 when quest 92462 is active
    > Kill Pesky Cirrusfly
  note: Both mobs share the same general area. Kill either as you encounter it, and finish both objectives before returning to the quest givers.

step "TURN IN [Infestation Investigation] to Elatrell Featherlight (43.4, 24.8)." when ((quest 92462 is active)) and quest 92462 is complete
  label: skyborne007
  goto "Zephras Isle" 43.4 24.8 radius=20 optional
  turnin 92462

step "ACCEPT [The Cirrusfly Queen] from Elatrell Featherlight (43.4, 24.8)." when (quest 92463 is not completed) and quest 92463 is not active
  label: skyborne008
  goto "Zephras Isle" 43.4 24.8 radius=20 optional
  accept 92463

step "TURN IN [Harmony in Balance] to Rorian the Dayseeker (42.1, 23.5)." when ((quest 92461 is active)) and quest 92461 is complete
  label: skyborne009
  goto "Zephras Isle" 42.1 23.5 radius=20 optional
  turnin 92461

step "ACCEPT [Elemental Unrest] from Rorian the Dayseeker (42.1, 23.5)." when (quest 92464 is not completed) and quest 92464 is not active
  label: skyborne010
  goto "Zephras Isle" 42.1 23.5 radius=20 optional
  accept 92464
  note: SKIP class introductions [The Warrior's Path], [The Way of the Hunter], [At Home in the Shadows], [Embracing the Elements], [A Student of Nature]. Use the separate class guide.

step "ACCEPT [Falling With Style] from Myriaal Mistwake (43.7, 24.1)." when (quest 92474 is not completed) and quest 92474 is not active
  label: skyborne011
  goto "Zephras Isle" 43.7 24.1 radius=20 optional
  accept 92474

step "ACCEPT [The Anchors of Zephras] from Halaan Hawk-Eye (43.8, 24.1)." when (quest 94414 is not completed) and quest 94414 is not active
  label: skyborne012
  goto "Zephras Isle" 43.8 24.1 radius=20 optional
  accept 94414

step "TALK to Halaan Hawk-Eye and select Please lend me your gift for [The Anchors of Zephras] (43.8, 24.1)." when (quest 94414 is active)
  label: skyborne016
  goto "Zephras Isle" 43.8 24.1 radius=20 optional
  gossip "Please lend me your gift" npc=257554 when (quest 94414 is not complete)
  complete 94414 objective=1
    > Select "Halaan, Please lend me your gift."
  note: Stay at the top of the watchtower. View the anchor pylon; press Escape if still in the view. When the yellow question mark appears, turn in to Halaan. No jump is required for this quest.

step "ACCEPT [Harvesting Windstones] from Dalia the Collector (43.4, 24.0)." when (quest 93552 is not completed) and quest 93552 is not active
  label: skyborne013
  goto "Zephras Isle" 43.4 24.0 radius=20 optional
  accept 93552

step "ACCEPT [The Gift of Skysight] from Ventaari Brightwish (42.6, 24.4)." when (quest 92598 is not completed) and quest 92598 is not active
  label: skyborne015
  goto "Zephras Isle" 42.6 24.4 radius=20 optional
  accept 92598
  note: Pick this up before leaving Thendal Village for Yala Windwatcher.

step "TURN IN [The Anchors of Zephras] to Halaan Hawk-Eye (43.8, 24.1)." when (quest 94414 is active)
  label: skyborne017
  goto "Zephras Isle" 43.8 24.1 radius=20 optional
  turnin 94414
  note: Finish this quest before jumping for Falling With Style.

step "JUMP from the top of the watchtower and use Walk on Air for [Falling With Style] (43.7, 24.1)." when (quest 92474 is active)
  label: skyborne274
  goto "Zephras Isle" 43.7 24.1 radius=20 optional
  complete 92474 objective=1
  note: Activate the racial ability while falling; do not jump without it.

step "TURN IN [Falling With Style] to Rorian the Dayseeker (42.1, 23.5)." when (quest 92474 is active)
  label: skyborne018
  goto "Zephras Isle" 42.1 23.5 radius=20 optional
  turnin 92474

step "TURN IN [Elemental Unrest] to Yala Windwatcher (47.3, 22.0)." when (quest 92464 is active)
  label: skyborne019
  goto "Zephras Isle" 47.3 22.0 radius=20 optional
  turnin 92464

step "ACCEPT [Agitators] from Yala Windwatcher (47.3, 22.0)." when (quest 92465 is not completed) and quest 92465 is not active
  label: skyborne020
  goto "Zephras Isle" 47.3 22.0 radius=20 optional
  accept 92465

step "KILL 7 Al'Aketh Converts (lvl 3) and 6 Roiling Winds (lvl 3) for [Agitators] (47.9, 19.9)." when (quest 92465 is active)
  label: skyborne021
  goto "Zephras Isle" 47.9 19.9 radius=20 optional
  complete 92465 objective="Al'Aketh Convert" count=7
  complete 92465 objective="Roiling Wind" count=6
  note: Roiling Winds are also found around (47.1, 19.9). Pull one at a time.

step "USE Skysight at the Elemental Convergence for [The Gift of Skysight] (48.3, 20.4)." when (quest 92598 is active)
  label: skyborne023
  goto "Zephras Isle" 48.3 20.4 radius=20 optional
  complete 92598 objective=1

step "TURN IN [Agitators] to Yala Windwatcher (47.3, 22.0)." when ((quest 92465 is active)) and quest 92465 is complete
  label: skyborne024
  goto "Zephras Isle" 47.3 22.0 radius=20 optional
  turnin 92465

step "ACCEPT [Return to Rorian] from Yala Windwatcher (47.3, 22.0)." when (quest 92469 is not completed) and quest 92469 is not active
  label: skyborne025
  goto "Zephras Isle" 47.3 22.0 radius=20 optional
  accept 92469

step "Collect Windstone Clusters and defeat the Cirrusfly Queen in Thendal Grove." when (quest 93552 is active) or (quest 92463 is active)
  label: skyborne-thendal-queen-stones
  goto "Zephras Isle" 46.7 26.5 radius=20 optional when (quest 93552 is active) and (quest 93552 is not complete)
  complete 93552 objective=1 count=15 when (quest 93552 is active)
    > Collect 15 Windstone Clusters
  goto "Zephras Isle" 48.4 28.4 radius=20 optional when (quest 92463 is active) and (quest 92463 is not complete)
  complete 92463 objective=1 count=1 when (quest 92463 is active)
    > Kill the Cirrusfly Queen
  note: Gather raw stones as you travel through the valley; no gathering profession is required. Clear nearby Cirrusfly Soldiers before fighting the Queen.

step "TURN IN [The Cirrusfly Queen] to Elatrell Featherlight (43.4, 24.8)." when ((quest 92463 is active)) and quest 92463 is complete
  label: skyborne028
  goto "Zephras Isle" 43.4 24.8 radius=20 optional
  turnin 92463

step "TURN IN [Harvesting Windstones] to Dalia the Collector (43.4, 24.0)." when ((quest 93552 is active)) and quest 93552 is complete
  label: skyborne030
  goto "Zephras Isle" 43.4 24.0 radius=20 optional
  turnin 93552
  note: Choose one gathering reward. Mining for Dummies teaches Mining, Wild Harvest teaches Herbalism and Pelt Collecting for Beginners teaches Skinning.

step "TURN IN [The Gift of Skysight] to Ventaari Brightwish (42.6, 24.4)." when (quest 92598 is active)
  label: skyborne031
  goto "Zephras Isle" 42.6 24.4 radius=20 optional
  turnin 92598

step "TURN IN [Return to Rorian] to Rorian the Dayseeker (42.1, 23.5)." when (quest 92469 is active)
  label: skyborne032
  goto "Zephras Isle" 42.1 23.5 radius=20 optional
  turnin 92469
  note: SKIP [Call of Earth] (Shaman class chain); use the separate class guide. Train combat abilities when convenient.

step "ACCEPT [Aetheen of the Gales] from Rorian the Dayseeker (42.1, 23.5)." when (quest 92471 is not completed) and quest 92471 is not active
  label: skyborne035
  goto "Zephras Isle" 42.1 23.5 radius=20 optional
  accept 92471
  note: Requires level 4. If still below level 4, finish available Thendal quests or fight safe green/yellow enemies before proceeding.

step "TURN IN [Aetheen of the Gales] to Aetheen of the Gales (42.8, 23.7)." when (quest 92471 is active)
  label: skyborne036
  goto "Zephras Isle" 42.8 23.7 radius=20 optional
  turnin 92471

step "ACCEPT [Foul Matriarch] from Aetheen of the Gales (42.8, 23.7)." when (quest 92470 is not completed) and quest 92470 is not active
  label: skyborne037
  goto "Zephras Isle" 42.8 23.7 radius=20 optional
  accept 92470

step "ACCEPT [Aggressive Encroachment] from Valreaa Valewind (42.4, 25.2)." when (quest 92473 is not completed) and quest 92473 is not active
  label: skyborne038
  goto "Zephras Isle" 42.4 25.2 radius=20 optional
  accept 92473

step "Collect Ursera Claws and kill Ursera Scavengers in western Thendal Grove." when (quest 92473 is active) or (quest 92470 is active)
  label: skyborne-thendal-ursera
  goto "Zephras Isle" 39.0 26.7 radius=20 optional when (quest 92473 is active) and (quest 92473 is not complete)
  complete 92473 objective=1 count=6 when (quest 92473 is active)
    > Collect 6 Scrawny Ursera Claws
  goto "Zephras Isle" 37.5 25.4 radius=20 optional when (quest 92470 is active) and (quest 92470 is not complete)
  complete 92470 objective="Ursera Scavenger" count=8 when (quest 92470 is active)
    > Kill 8 Ursera Scavengers
  note: Hunt both bear types as you encounter them. Wait until level 5 or higher; fast respawns and linked bears require careful pulls.

step "ENTER the Ursera cave for Urs'anah (38.3, 27.3)." when (quest 92470 is active) and (quest 92470 is not complete)
  label: spf92470_path01
  goto "Zephras Isle" 38.3 27.3 radius=20
  note: Cave entrance. Dugi routes through (37.3, 24.5) and (35.7, 23.2) inside.

step "KILL Urs'anah (lvl 5) and loot her head for [Foul Matriarch] (35.7, 25.3)." when (quest 92470 is active)
  label: skyborne040
  goto "Zephras Isle" 35.7 25.3 radius=20 optional
  complete 92470 objective="Urs'anah" count=1
  note: Urs'anah is around (35.7, 25.3) inside the cave. Story quest: if unsafe, gain a level on outdoor mobs before returning.

step "LEAVE the Ursera cave by the way you came in (38.3, 27.3)." when (quest 92470 is complete) and (subzone == "Thendal Cave")
  label: spf92470_exit01
  goto "Zephras Isle" 38.3 27.3 radius=20
  note: Head east back to Thendal Village for the turn-ins.

step "TURN IN [Aggressive Encroachment] to Valreaa Valewind (42.4, 25.2)." when ((quest 92473 is active)) and quest 92473 is complete
  label: skyborne041
  goto "Zephras Isle" 42.4 25.2 radius=20 optional
  turnin 92473

step "TURN IN [Foul Matriarch] to Aetheen of the Gales (42.8, 23.7)." when ((quest 92470 is active)) and quest 92470 is complete
  label: skyborne042
  goto "Zephras Isle" 42.8 23.7 radius=20 optional
  turnin 92470

step "ACCEPT [The Next Step] from Aetheen of the Gales (42.8, 23.7)." when (quest 92472 is not completed) and quest 92472 is not active
  label: skyborne043
  goto "Zephras Isle" 42.8 23.7 radius=20 optional
  accept 92472
  note: This is a quest title. Accept both this quest and The Adventurer from Aetheen before leaving.

step "ACCEPT [The Adventurer] from Aetheen of the Gales (42.8, 23.7)." when (quest 96638 is not completed) and quest 96638 is not active
  label: skyborne-adventurer-accept
  goto "Zephras Isle" 42.8 23.7 radius=20 optional
  accept 96638
  note: Requires level 4 and completion of Foul Matriarch. Accept this before leaving Thendal Village.

step "ACCEPT [Al'Aketh Thugs] from Hanaa Nightwind (38.3, 30.2)." when (quest 92544 is not completed) and quest 92544 is not active
  label: skyborne045
  goto "Zephras Isle" 38.3 30.2 radius=20 optional
  accept 92544

step "KILL 6 Al'Aketh Brutes and 4 Al'Aketh Neophytes (lvl 4) for [Al'Aketh Thugs] (37.2, 32.9)." when (quest 92544 is active)
  label: skyborne046
  goto "Zephras Isle" 37.2 32.9 radius=20 optional
  complete 92544 objective="Al'Aketh Brute" count=6
  complete 92544 objective="Al'Aketh Neophyte" count=4

step "KILL Malduko Cloudcrush for [Al'Aketh Thugs] (36, 33.5)." when (quest 92544 is active)
  label: skyborne276
  goto "Zephras Isle" 36 33.5 radius=20 optional
  complete 92544 objective="Malduko Cloudcrush" count=1
  note: Ruined temple search area. Clear guards before attempting the named mob.

step "TURN IN [Al'Aketh Thugs] to Hanaa Nightwind (38.3, 30.2)." when ((quest 92544 is active)) and quest 92544 is complete
  label: skyborne047
  goto "Zephras Isle" 38.3 30.2 radius=20 optional
  turnin 92544

step "TURN IN [The Adventurer] to Raan Wildwind (41.7, 44.8)." when (quest 96638 is active)
  label: skyborne-adventurer-turnin
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  turnin 96638
  note: Raan camps on the western side of Shen'dar Village. Stop here on the way to Constable Aonda.

step "ACCEPT [The Great Outdoors] from Raan Wildwind (41.7, 44.8)." when (quest 96101 is not completed) and (quest 96638 is completed) and quest 96101 is not active
  label: skyborne-outdoors-accept
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  accept 96101

step "SIT near Raan's Basic Campfire until you gain Boosted Rest for [The Great Outdoors] (41.7, 44.8)." when (quest 96101 is active)
  label: skyborne-outdoors-objective
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  complete 96101 objective="Boosted Rest" count=1
    > Gain the Boosted Rest buff
  note: Type /sit near the fire and wait for the buff. Sitting is an optional objective; Boosted Rest is required. If the buff does not register on this client, verify in the quest log.

step "TURN IN [The Great Outdoors] to Raan Wildwind (41.7, 44.8)." when (quest 96101 is active)
  label: skyborne-outdoors-turnin
  goto "Zephras Isle" 41.7 44.8 radius=20 optional
  turnin 96101
  note: SKIP [Camping 101] profession lessons. Use the separate profession guide.

step "TURN IN [The Next Step] to Constable Aonda (45.7, 45.5)." when (quest 92472 is active)
  label: skyborne048
  goto "Zephras Isle" 45.7 45.5 radius=20 optional
  turnin 92472

step "ACCEPT [Welcome to Shen'dar Village] from Constable Aonda (45.7, 45.5)." when (quest 92514 is not completed) and quest 92514 is not active
  label: skyborne051
  goto "Zephras Isle" 45.7 45.5 radius=20 optional
  accept 92514

step "TALK to Illaya Amberwind for [Welcome to Shen'dar Village] (43.5, 44.8)." when (quest 92514 is active)
  label: skyborne278
  goto "Zephras Isle" 43.5 44.8 radius=20 optional
  complete 92514 objective="Illaya Amberwind"

step "TALK to Innkeeper Coriella Calmbreeze for [Welcome to Shen'dar Village]; set your Hearthstone here (43.1, 43.3)."
  label: skyborne279
  goto "Zephras Isle" 43.1 43.3 radius=20 optional
  complete 92514 objective="Coriella Calmbreeze" when (quest 92514 is active)

step "TURN IN [Welcome to Shen'dar Village] to Constable Aonda (45.7, 45.5)." when (quest 92514 is active)
  label: skyborne053
  goto "Zephras Isle" 45.7 45.5 radius=20 optional
  turnin 92514
  note: Return to Aonda and hand in the quest, not the innkeeper. This unlocks the village follow-ups.

step "ACCEPT [The Criminal Element] from Constable Aonda (45.7, 45.5)." when quest 92514 is completed and quest 92517 is not completed and quest 92517 is not active
  label: skyborne-aonda-criminal-accept
  goto "Zephras Isle" 45.7 45.5 radius=20 optional
  accept 92517
  note: If she does not offer it, finish Welcome to Shen'dar Village first.

step "ACCEPT [Pilfered Windstones] from Teeri Wellwind (44.5, 45.0)." when (quest 93319 is not completed) and quest 93319 is not active
  label: skyborne054
  goto "Zephras Isle" 44.5 45.0 radius=20 optional
  accept 93319
  note: If Teeri has no quests, return to Aonda (45.7, 45.5) and finish Welcome to Shen'dar Village first.
  note: SKIP [WANTED: Vulgara the Insatiable]. Elite bounty.

step "ACCEPT [Hippogryph Harrassment] from Teeri Wellwind (44.5, 45.0)." when (quest 92516 is not completed) and quest 92516 is not active
  label: skyborne055
  goto "Zephras Isle" 44.5 45.0 radius=20 optional
  accept 92516
  note: Teeri cannot offer this quest until Welcome to Shen'dar Village is handed in to Constable Aonda.

step "ACCEPT [The Problem With Prideclaws] from Indari Sunseam (44.7, 44.5)." when (quest 92515 is not completed) and quest 92515 is not active
  label: skyborne056
  goto "Zephras Isle" 44.7 44.5 radius=20 optional
  accept 92515

step "ACCEPT [A Little Beauty] from Taleen Shimmerthread (44.9, 44.3)." when (quest 93951 is not completed) and quest 93951 is not active
  label: skyborne057
  goto "Zephras Isle" 44.9 44.3 radius=20 optional
  accept 93951

step "ACCEPT [Restocking the Larders] from Zerril Softbreeze (43.9, 43.8)." when (quest 92553 is not completed) and quest 92553 is not active
  label: skyborne058
  goto "Zephras Isle" 43.9 43.8 radius=20 optional
  accept 92553

step "ACCEPT [The Windshapers] from Illaya Amberwind (43.5, 44.8)." when (quest 92595 is not completed) and quest 92595 is not active
  label: skyborne063
  goto "Zephras Isle" 43.5 44.8 radius=20 optional
  accept 92595

step "Listen to Illaya Amberwind for [The Windshapers] (43.5, 44.8)." when (quest 92595 is active)
  label: skyborne064
  goto "Zephras Isle" 43.5 44.8 radius=20 optional
  complete 92595 objective=1
  note: Stay with Illaya and listen to her dialogue until the quest objective is credited, then turn it in before leaving.

step "TURN IN [The Windshapers] to Illaya Amberwind (43.5, 44.8)." when ((quest 92595 is active)) and quest 92595 is complete
  label: skyborne065
  goto "Zephras Isle" 43.5 44.8 radius=20 optional
  turnin 92595

step "ACCEPT [Meddlesome Mages] from Illaya Amberwind (43.5, 44.8)." when (quest 94411 is not completed) and quest 94411 is not active
  label: skyborne066
  goto "Zephras Isle" 43.5 44.8 radius=20 optional
  accept 94411

step "COLLECT Prideclaw Pelts, Strider Meat and Small Eggs in Shen'dar Highlands." when (quest 92515 is active) or (quest 92553 is active)
  label: skyborne-highlands-wildlife
  goto "Zephras Isle" 42.8 39.2 radius=20 optional when (quest 92515 is active) and (quest 92515 is not complete)
  complete 92515 objective=1 count=10 when (quest 92515 is active)
    > Collect 10 Prideclaw Pelts
  goto "Zephras Isle" 40.4 45.6 radius=20 optional when (quest 92553 is active) and (quest 92553 is not complete)
  complete 92553 objective="Strider Meat" count=8 when (quest 92553 is active)
    > Collect 8 Strider Meat
  complete 92553 objective="Small Egg" count=3 when (quest 92553 is active)
    > Collect 3 Small Eggs
  note: Hunt Prideclaws and Galestriders together as you encounter them. Loot each kill. Finish all three objectives before moving on; the hunting area overlaps, as confirmed in field testing.

step "Kill Highlands Bandits and recover Pilfered Windstones." when (quest 92517 is active) or (quest 93319 is active)
  label: skyborne-bandit-loot
  goto "Zephras Isle" 49.2 37.3 radius=20 optional
  complete 92517 objective="Highlands Bandit" count=10 when (quest 92517 is active)
    > Kill 10 Highlands Bandits
  complete 93319 objective=1 count=10 when (quest 93319 is active)
    > Collect 10 Pilfered Windstones
  note: Loot each bandit for windstones while completing The Criminal Element. Clear the cave carefully before facing Bennic.

step "ENTER the Bandit Hideout behind the waterfall (48.8, 36.5)." when (quest 92517 is active) and (quest 92517 is not complete)
  label: spf92517_path01
  goto "Zephras Isle" 48.8 36.5 radius=20

step "KILL 'Badwind' Bennic for [The Criminal Element] (50.7, 33.9)." when (quest 92517 is active)
  label: skyborne072
  goto "Zephras Isle" 50.7 33.9 radius=20 optional
  complete 92517 objective="Bennic" count=1
  note: Bennic is inside the cave near (50.7, 33.9). Clear the path one enemy at a time. If underleveled or overwhelmed, return after completing safer quests; do not attempt an unsafe pull.

step "LEAVE the Bandit Hideout through the waterfall (48.8, 36.5)." when (quest 92517 is complete) and (subzone == "Bandit Hideout")
  label: spf92517_exit01
  goto "Zephras Isle" 48.8 36.5 radius=20

step "KILL 6 High Order Apprentices (lvl 6) for [Meddlesome Mages] (46.5, 39.5)." when (quest 94411 is active)
  label: skyborne073
  goto "Zephras Isle" 46.5 39.5 radius=20 optional
  complete 94411 objective=1 count=6

step "Kill Hippogryphs and collect feathers in Shen'dar Highlands." when (quest 92516 is active) or (quest 93951 is active)
  label: skyborne-highlands-hippogryphs
  goto "Zephras Isle" 38.3 55.4 radius=20 optional when (quest 92516 is active) and (quest 92516 is not complete)
  complete 92516 objective="Hippogryph Youth" count=8 when (quest 92516 is active)
    > Kill 8 Hippogryph Youths
  complete 92516 objective="Hippogryph Protector" count=6 when (quest 92516 is active)
    > Kill 6 Hippogryph Protectors
  goto "Zephras Isle" 36.0 54.3 radius=20 optional when (quest 93951 is active) and (quest 93951 is not complete)
  complete 93951 objective=1 count=8 when (quest 93951 is active)
    > Collect 8 Hippogryph Down
  note: Hippogryph Protectors also roam around (35.9, 53.5). Pick up feathers from the ground while hunting. Feather spots also include (35.1, 54.1) and the safer southern spot (36.6, 59.1).

step "KILL the Hippogryph Matriarch (lvl 7) for [Hippogryph Harrassment] (35, 54.2)." when (quest 92516 is active)
  label: skyborne077
  goto "Zephras Isle" 35 54.2 radius=20 optional
  complete 92516 objective="Hippogryph Matriarch" count=1
  note: Clear nearby Protectors first; wait until the named mob is safe.

step "TURN IN [Restocking the Larders] to Zerril Softbreeze (43.9, 43.8)." when ((quest 92553 is active)) and quest 92553 is complete
  label: skyborne079
  goto "Zephras Isle" 43.9 43.8 radius=20 optional
  turnin 92553

step "TURN IN [A Little Beauty] to Taleen Shimmerthread (44.9, 44.3)." when ((quest 93951 is active)) and quest 93951 is complete
  label: skyborne080
  goto "Zephras Isle" 44.9 44.3 radius=20 optional
  turnin 93951

step "TURN IN [The Problem With Prideclaws] to Indari Sunseam (44.7, 44.5)." when ((quest 92515 is active)) and quest 92515 is complete
  label: skyborne081
  goto "Zephras Isle" 44.7 44.5 radius=20 optional
  turnin 92515

step "TURN IN [Pilfered Windstones] to Teeri Wellwind (44.5, 45.0)." when ((quest 93319 is active)) and quest 93319 is complete
  label: skyborne082
  goto "Zephras Isle" 44.5 45.0 radius=20 optional
  turnin 93319

step "TURN IN [Hippogryph Harrassment] to Teeri Wellwind (44.5, 45.0)." when ((quest 92516 is active)) and quest 92516 is complete
  label: skyborne083
  goto "Zephras Isle" 44.5 45.0 radius=20 optional
  turnin 92516

step "TURN IN [Meddlesome Mages] to Illaya Amberwind (43.5, 44.8)." when ((quest 94411 is active)) and quest 94411 is complete
  label: skyborne085
  goto "Zephras Isle" 43.5 44.8 radius=20 optional
  turnin 94411

step "TURN IN [The Criminal Element] to Constable Aonda (45.7, 45.5)." when ((quest 92517 is active)) and quest 92517 is complete
  label: skyborne087
  goto "Zephras Isle" 45.7 45.5 radius=20 optional
  turnin 92517

step "ACCEPT [Infiltrating the Cult] from Constable Aonda (45.7, 45.5)." when (quest 93036 is not completed) and quest 93036 is not active
  label: skyborne088
  goto "Zephras Isle" 45.7 45.5 radius=20 optional
  accept 93036

step "TURN IN [Infiltrating the Cult] to Sania Silverstream (44.9, 45.5)." when (quest 93036 is active)
  label: skyborne089
  goto "Zephras Isle" 44.9 45.5 radius=20 optional
  turnin 93036

step "ACCEPT [Falaath Village] from Sania Silverstream (44.9, 45.5)." when (quest 92529 is not completed) and quest 92529 is not active
  label: skyborne090
  goto "Zephras Isle" 44.9 45.5 radius=20 optional
  accept 92529

step "KEEP the Mark of Akir disguise active before entering Falaath Village (44.9, 45.5)."
  label: skyborne091
  goto "Zephras Isle" 44.9 45.5 radius=20
  note: Speak to Sania again if you lose the effect.

step "TURN IN [Falaath Village] to Missionary Jasaan (46.9, 56.2)." when (quest 92529 is active)
  label: skyborne092
  goto "Zephras Isle" 46.9 56.2 radius=20 optional
  turnin 92529

step "ACCEPT [Among the Faithful] from Missionary Jasaan (46.9, 56.2)." when (quest 92528 is not completed) and quest 92528 is not active
  label: skyborne093
  goto "Zephras Isle" 46.9 56.2 radius=20 optional
  accept 92528

step "USE the wardrobe upstairs to eavesdrop for [Among the Faithful] (48.9, 53.8)." when (quest 92528 is active)
  label: skyborne094
  goto "Zephras Isle" 48.9 53.8 radius=20 optional
  complete 92528 objective=1

step "TURN IN [Among the Faithful] to Constable Aonda (45.7, 45.5)." when ((quest 92528 is active)) and quest 92528 is complete
  label: skyborne095
  goto "Zephras Isle" 45.7 45.5 radius=20 optional
  turnin 92528

step "ACCEPT [Havoc in the Highlands] from Constable Aonda (45.7, 45.5)." when (quest 92550 is not completed) and quest 92550 is not active
  label: skyborne096
  goto "Zephras Isle" 45.7 45.5 radius=20 optional
  accept 92550

step "ACCEPT [The Western Watch] from Constable Aonda (45.7, 45.5)." when (quest 93926 is not completed) and quest 93926 is not active
  label: skyborne097
  goto "Zephras Isle" 45.7 45.5 radius=20 optional
  accept 93926

step "ACCEPT [Stolen Supplies] from Danarii Bellowveil (45.2, 45.2)." when quest 92551 is not completed and quest 92551 is not active and level >= 5 and quest 92528 is completed
  label: skyborne098
  optional
  goto "Zephras Isle" 45.2 45.2 radius=20 optional
  accept 92551
  note: Accept if offered. The reference routes this before the elite bounty turn-in; the database lists that bounty as a prerequisite. Do not detour for the elite.

step "TURN IN [The Western Watch] to Peacekeeper Vaaniel (42.3, 62)." when (quest 93926 is active)
  label: skyborne099
  goto "Zephras Isle" 42.3 62 radius=20 optional
  turnin 93926
  note: Follow the road south toward the western watchtower before heading to Falaath Village.

step "ACCEPT [A Last Request] from Peacekeeper Vaaniel (42.3, 62)." when (quest 93927 is not completed) and quest 93927 is not active
  label: skyborne100
  goto "Zephras Isle" 42.3 62 radius=20 optional
  accept 93927

step "READ the Bloody Note beside Vaaniel for [A Last Request] (42.3, 62)." when (quest 93927 is active)
  label: skyborne101
  goto "Zephras Isle" 42.3 62 radius=20 optional
  note: Collect and read the note before continuing to the tower.

step "Confront Skypriest Aanders (lvl 8) and recover the signet and feather at the western watchtower for [A Last Request] (41.1, 64.2)." when (quest 93927 is active)
  label: skyborne285
  goto "Zephras Isle" 41.1 64.2 radius=20 optional
  complete 93927 objective="Aanders"
  complete 93927 objective="Lucky Feather" count=1
  complete 93927 objective="Family Signet" count=1
  note: Clear guards and use stairs. Search for Arvensus Shadowsong and Raani Windgazer to recover their belongings.

step "Defeat Stormcallers and Living Lightnings and recover stolen supplies in Falaath Village." when (quest 92550 is active) or (quest 92551 is active)
  label: skyborne-falaath-supplies
  goto "Zephras Isle" 48.9 54.2 radius=20 optional when (quest 92550 is active) and (quest 92550 is not complete)
  complete 92550 objective="Al'Aketh Stormcaller" count=6 when (quest 92550 is active)
    > Kill 6 Al'Aketh Stormcallers
  complete 92550 objective="Living Lightning" count=4 when (quest 92550 is active)
    > Kill 4 Living Lightnings
  goto "Zephras Isle" 48.5 55.8 radius=20 optional when (quest 92551 is active) and (quest 92551 is not complete)
  complete 92551 objective=1 count=10 when (quest 92551 is active)
    > Collect 10 Stolen Shen'dar Supplies
  note: From the western watchtower, follow the road toward Falaath Village. Loot Stormcallers and search supply caches while fighting. Other caches: (49.0, 53.6), (49.4, 57.1), (49.9, 56.0).

step "KILL Commander Cyclas (lvl 8) and loot his head for [Havoc in the Highlands] (50.4, 56.9)." when (quest 92550 is active)
  label: skyborne104
  goto "Zephras Isle" 50.4 56.9 radius=20 optional
  complete 92550 objective="Cyclas" count=1

step "TURN IN [Stolen Supplies] to Danarii Bellowveil (45.2, 45.2)." when ((quest 92551 is active)) and quest 92551 is complete
  label: skyborne107
  goto "Zephras Isle" 45.2 45.2 radius=20 optional
  turnin 92551
  note: Return north to Shen'dar Village by the road and bridge. Turn in to Danarii before visiting Aonda.

step "TURN IN [Havoc in the Highlands] to Constable Aonda (45.7, 45.5)." when ((quest 92550 is active)) and quest 92550 is complete
  label: skyborne105
  goto "Zephras Isle" 45.7 45.5 radius=20 optional
  turnin 92550
  note: Aonda is in the same building as Danarii. Finish both quests here before leaving for Valanaar.

step "TURN IN [A Last Request] to Constable Aonda (45.7, 45.5)." when ((quest 93927 is active)) and quest 93927 is complete
  label: skyborne106
  goto "Zephras Isle" 45.7 45.5 radius=20 optional
  turnin 93927

step "ACCEPT [Deliver the Signet] from Constable Aonda (45.7, 45.5)." when (quest 93948 is not completed) and quest 93948 is not active
  label: skyborne108
  goto "Zephras Isle" 45.7 45.5 radius=20 optional
  accept 93948

step "ACCEPT [To Valanaar] from Constable Aonda (45.7, 45.5)." when (quest 92579 is not completed) and quest 92579 is not active
  label: skyborne110
  goto "Zephras Isle" 45.7 45.5 radius=20 optional
  accept 92579

step "ACCEPT [Crab Season] from Nyalah Brightfire (60.6, 72.7)." when (quest 93317 is not completed) and quest 93317 is not active
  label: skyborne111
  goto "Zephras Isle" 60.6 72.7 radius=20 optional
  accept 93317

step "ACCEPT [Blood Tithe] from Alvarion Windfield (62.1, 73.3)." when (quest 92679 is not completed) and quest 92679 is not active
  label: skyborne112
  goto "Zephras Isle" 62.1 73.3 radius=20 optional
  note: Updstairs in the Inn
  accept 92679

step "SPEAK with Alvarion Windfield and complete the dialogue or challenge required for [Blood Tithe] (62.1, 73.3)." when (quest 92679 is active)
  label: skyborne286
  goto "Zephras Isle" 62.1 73.3 radius=20 optional
  complete 92679 objective="Alvarion Windfield"
  note: Check the quest tracker before leaving for the orchard.

step "SET HEARTHSTONE with Donaal Downbreeze at Calmbreeze Inn, Valanaar (62.2, 72.7)."
  label: skyborne-valanaar-home
  goto "Zephras Isle" 62.2 72.7 radius=20 optional
  hearth set

step "ACCEPT [Unnerving Silence] from Lotheluum Starbreeze (64.0, 75.1)." when (quest 94484 is not completed) and (quest 94493 is not completed) and (quest 94493 is not active) and quest 94484 is not active
  label: skyborne113
  goto "Zephras Isle" 64.0 75.1 radius=20 optional
  note: Lotheluum is on the hill outside.
  accept 94484

step "ACCEPT [Aid For The Refugees] from Ealaane Nimbuswalker (66.0, 74.3)." when (quest 94896 is not completed) and quest 94896 is not active
  label: skyborne114
  goto "Zephras Isle" 66.0 74.3 radius=20 optional
  accept 94896

step "ACCEPT [The Fate of a Loved One] from Ealaane Nimbuswalker (66.0, 74.3)." when (quest 94897 is not completed) and quest 94897 is not active
  label: skyborne115
  goto "Zephras Isle" 66.0 74.3 radius=20 optional
  accept 94897

step "TURN IN [Deliver the Signet] to Talaanis Shadowsong (66.2, 76.6)." when (quest 93948 is active)
  label: skyborne117
  goto "Zephras Isle" 66.2 76.6 radius=20 optional
  note: Take the ramp up to the top of the tower.
  turnin 93948

step "TURN IN [To Valanaar] to Valennia Stormfist (66.1, 76.6)." when (quest 92579 is active)
  label: skyborne119
  goto "Zephras Isle" 66.1 76.6 radius=20 optional
  turnin 92579

step "ACCEPT [The Grand Skyseer] from Valennia Stormfist (66.1, 76.6)." when (quest 92700 is not completed) and quest 92700 is not active
  label: skyborne125
  goto "Zephras Isle" 66.1 76.6 radius=20 optional
  note: Valennia can be found under the dock.
  accept 92700

step "ACCEPT [Bugged] from Valennia Stormfist (66.1, 76.6)." when (quest 93949 is not completed) and quest 93949 is not active
  label: skyborne122
  goto "Zephras Isle" 66.1 76.6 radius=20 optional
  accept 93949

step "TURN IN [The Grand Skyseer] to Ayessa Dawnsinger (59.2, 79.8)." when (quest 92700 is active)
  label: skyborne126
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  turnin 92700

step "ACCEPT [The Broken Construct] from Ayessa Dawnsinger (59.2, 79.8)." when (quest 93735 is not completed) and quest 93735 is not active
  label: skyborne127
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  accept 93735

step "TURN IN [The Broken Construct] to Riaani Nightwind (59.1, 73)." when (quest 93735 is active)
  label: skyborne128
  goto "Zephras Isle" 59.1 73 radius=20 optional
  turnin 93735

step "ACCEPT [The Broken Construct] from Riaani Nightwind (59.1, 73)." when ((quest 93737 is not completed)) and quest 93735 is completed and quest 93737 is not active
  label: skyborne129
  goto "Zephras Isle" 59.1 73 radius=20 optional
  accept 93737
  note: Speak with Riaani again and listen until the three parts appear in your quest log.

step "STAY beside Riaani until his dialogue finishes before gathering the three components" when quest 93737 is active
  label: skyborne129b
  goto "Zephras Isle" 59.1 73 radius=20

step "ACCEPT [Unwelcome Spirits] from Endaria Mistgaze (58.1, 78.3)." when (quest 93736 is not completed) and quest 93736 is not active
  label: skyborne130
  goto "Zephras Isle" 58.1 78.3 radius=20 optional
  accept 93736

step "ACCEPT [A Grand Adventure] from Ayessa Dawnsinger (59.2, 79.8)." when (quest 92708 is not completed) and quest 92708 is not active
  label: skyborne288
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  accept 92708

step "LISTEN to your faction leader for [A Grand Adventure] (59.2, 79.8)." when (quest 92708 is active)
  label: skyborne290
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  complete 92708 objective=1

step "TURN IN [A Grand Adventure] to your faction leader (59.2, 79.8)." when ((quest 92708 is active)) and quest 92708 is complete
  label: skyborne292
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  turnin 92708

step "KILL Skyhoppers (lvl 8) until 8 Enchanted Skyhoppers are credited for [Bugged] (62.5, 75.9)." when (quest 93949 is active)
  label: skyborne134
  goto "Zephras Isle" 62.5 75.9 radius=20 optional
  note: They look like blue flies. (Yellow) non aggressive.
  complete 93949 objective=1 count=8

step "TURN IN [Bugged] to Valennia Stormfist (66.1, 76.6)." when ((quest 93949 is active)) and quest 93949 is complete
  label: skyborne181
  goto "Zephras Isle" 66.1 76.6 radius=20 optional
  note: Top of the tower, take spiral ramp up.
  turnin 93949

step "ENTER the Shriekling Den (51.4, 68.9)." when (quest 93737 is active) and (quest 93737 is not complete)
  label: spf_den_path01
  goto "Zephras Isle" 51.4 68.9 radius=20

step "COLLECT Crystallized Lightning from the Construct Parts inside the Shriekling Den (51.9, 65.6)." when (quest 93737 is active)
  label: skyborne140
  goto "Zephras Isle" 51.9 65.6 radius=20 optional
  collect 260881 count=1 for=93737
  note: Search Construct Parts along the cave walls near. Low drop.

step "LEAVE the Shriekling Den (51.4, 68.9)." when (subzone == "Shriekling Den") and (item 260881 >= 1)
  label: spf_den_exit01
  goto "Zephras Isle" 51.4 68.9 radius=20

step "COLLECT Air Construct Core from Construct Parts in the bandit camp (45.1, 73.5)." when (quest 93737 is active)
  label: skyborne141
  goto "Zephras Isle" 45.1 73.5 radius=20 optional
  note: Search Construct Parts along the cave walls near. Low drop.
  collect 260880 count=1 for=93737

step "COLLECT 6 Windsong Crawler Meat from Windsong Crawlers (lvl 8-9) for [Crab Season] (53.1, 76.4)." when (quest 93317 is active)
  label: skyborne143
  goto "Zephras Isle" 53.1 76.4 radius=20 optional
  complete 93317 objective=1 count=6
  note: Collect the crawler meat on your way toward Gustberry Lowlands.

step "TURN IN [Blood Tithe] to Aamelia Windfield (46.7, 82.0)." when ((quest 92679 is active)) and quest 92679 is complete
  label: skyborne144
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  turnin 92679

step "ACCEPT [Make Yourself Useful] from Aamelia Windfield (46.7, 82.0)." when (quest 92682 is not completed) and quest 92682 is not active
  label: skyborne145
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  accept 92682

step "ACCEPT [Flutterfly Dust] from Aamelia Windfield (46.7, 82.0)." when (quest 92683 is not completed) and quest 92683 is not active
  label: skyborne146
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  accept 92683

step "ACCEPT [Ornery Ornery Galestriders] from Aamelia Windfield (46.7, 82.0)." when (quest 92684 is not completed) and quest 92684 is not active
  label: skyborne147
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  accept 92684

step "Gather food, defeat bandits and collect Flutterfly Dust in Gustberry Lowlands." when (quest 92682 is active) or (quest 92684 is active) or (quest 92683 is active)
  label: skyborne-orchard-gathering
  goto "Zephras Isle" 46.4 80.2 radius=20 optional when (quest 92682 is active) and (quest 92682 is not complete)
  complete 92682 objective="Ripe Stormapple" count=10 when (quest 92682 is active)
    > Collect 10 Ripe Stormapples 
  complete 92682 objective="Hungry Bandit" count=5 when (quest 92682 is active)
    > Kill 5 Hungry Bandits
  goto "Zephras Isle" 45.6 81.0 radius=20 optional when (quest 92684 is active) and (quest 92684 is not complete)
  complete 92684 objective=1 count=7 when (quest 92684 is active)
    > Collect 7 Lowlands Galestrider Tenderloin
  goto "Zephras Isle" 51.7 82.7 radius=20 optional when (quest 92683 is active) and (quest 92683 is not complete)
  complete 92683 objective=1 count=5 when (quest 92683 is active)
    > Collect 5 Flutterfly Dust
  use 253666
  note: Collect apples from the ground, loot Ornery Galestriders and use the Flutterfly Swatter (Quest Item Button) on Flutterflies before looting the dust that drops to the ground. Hungry Bandits can be stealthed; fight carefully.

step "ACCEPT [What Is My Purpose?] from Malfunctioning Cyclone Construct (48.9, 78.3)." when (quest 92698 is not completed) and quest 92698 is not active
  label: skyborne151
  goto "Zephras Isle" 48.9 78.3 radius=20 optional
  accept 92698

step "ENGINEERS: accept The Malfunctioning Construct from the construct if offered." when quest 93174 is not completed and quest 93174 is not active
  label: skyborne151b
  goto "Zephras Isle" 48.9 78.3 radius=20 optional
  optional
  accept 93174

step "COMPLETE the construct interaction according to the quest log" when quest 92698 is active
  label: skyborne152
  goto "Zephras Isle" 48.9 78.3 radius=20 optional
  complete 92698

step "TURN IN [What Is My Purpose?] to Aamelia Windfield (46.7, 82.0)." when (quest 92698 is active)
  label: skyborne153
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  turnin 92698

step "TURN IN [Make Yourself Useful] to Aamelia Windfield (46.7, 82.0)." when ((quest 92682 is active)) and quest 92682 is complete
  label: skyborne154
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  turnin 92682

step "TURN IN [Flutterfly Dust] to Aamelia Windfield (46.7, 82.0)." when ((quest 92683 is active)) and quest 92683 is complete
  label: skyborne155
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  turnin 92683

step "TURN IN [Ornery Ornery Galestriders] to Aamelia Windfield (46.7, 82.0)." when ((quest 92684 is active)) and quest 92684 is complete
  label: skyborne156
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  turnin 92684

step "ACCEPT [The Hills Have Eyes] from Aamelia Windfield (46.7, 82.0)." when (quest 92685 is not completed) and quest 92685 is not active
  label: skyborne157
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  accept 92685

step "COLLECT 7 Blood-Stained Bandit Masks from Bandit Highwaymen (lvl 9) (45, 75.9)." when (quest 92685 is active)
  label: skyborne158
  goto "Zephras Isle" 45 75.9 radius=20 optional
  complete 92685 objective=1 count=7

step "TURN IN [The Hills Have Eyes] to Aamelia Windfield (46.7, 82.0)." when ((quest 92685 is active)) and quest 92685 is complete
  label: skyborne159
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  turnin 92685

step "ACCEPT [Standing Our Ground] from Aamelia Windfield (46.7, 82.0)." when (quest 92693 is not completed) and quest 92693 is not active
  label: skyborne160
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  accept 92693

step "SPEAK with Aamelia and follow her to confront the bandit leader for [Standing Our Ground] (46.7, 82.0)." when (quest 92693 is active)
  label: skyborne161
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  complete 92693 objective=1

step "TURN IN [Standing Our Ground] to Aamelia Windfield (46.7, 82.0)." when ((quest 92693 is active)) and quest 92693 is complete
  label: skyborne162
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  turnin 92693

step "ACCEPT [Deliver the News] from Aamelia Windfield (46.7, 82.0)." when (quest 92703 is not completed) and quest 92703 is not active
  label: skyborne163
  goto "Zephras Isle" 46.7 82.0 radius=20 optional
  accept 92703

step "COLLECT Enchanted Gyrozephyr from submerged Construct Parts in Windsong Lake (52.9, 51.7)." when (quest 93737 is active)
  label: skyborne142
  goto "Zephras Isle" 52.9 51.7 radius=20 optional
  collect 260883 count=1 for=93737
  note: Search Construct Parts along the cave walls. The part can take several tries. Watch your breath.

step "TURN IN [Crab Season] to Nyalah Brightfire (60.6, 72.7)." when ((quest 93317 is active)) and quest 93317 is complete
  label: skyborne164
  goto "Zephras Isle" 60.6 72.7 radius=20 optional
  turnin 93317

step "ENGINEERS: speak with Riaani Nightwind about the malfunctioning construct" when quest 93174 is active
  label: skyborne164b
  optional
  goto "Zephras Isle" 59.1 73 radius=20

step "TURN IN [Deliver the News] to Alvarion Windfield (62.1, 73.3)." when (quest 92703 is active)
  label: skyborne165
  goto "Zephras Isle" 62.1 73.3 radius=20 optional
  turnin 92703

step "TURN IN [The Broken Construct] to Riaani Nightwind (59.1, 73)." when (quest 93737 is active)
  label: skyborne175
  goto "Zephras Isle" 59.1 73 radius=20 optional
  note: Back under the dock.
  turnin 93737

step "ACCEPT [The Broken Construct] from Riaani Nightwind (59.1, 73)." when (quest 93738 is not completed) and quest 93738 is not active
  label: skyborne176
  goto "Zephras Isle" 59.1 73 radius=20 optional
  accept 93738

step "TURN IN [The Broken Construct] to Ayessa Dawnsinger (59.2, 79.8)." when (quest 93738 is active)
  label: skyborne177
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  note: Listen to the full conversation. 
  turnin 93738

step "ACCEPT [A Firm Response] from Ayessa Dawnsinger (59.2, 79.8)." when (quest 93746 is not completed) and quest 93746 is not active
  label: skyborne178
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  accept 93746

step "INTERRUPT the meeting at Belathaan Brightwish and defeat the Living Storms for [A Firm Response] (60, 57)." when (quest 93746 is active)
  label: skyborne179
  goto "Zephras Isle" 60 57 radius=20 optional
  complete 93746 objective=1

step "TURN IN [A Firm Response] to Ayessa Dawnsinger (59.2, 79.8)." when ((quest 93746 is active)) and quest 93746 is complete
  label: skyborne294
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  turnin 93746

step "ACCEPT [Blood for Blood] from Ayessa Dawnsinger (59.2, 79.8)." when (quest 93740 is not completed) and quest 93740 is not active
  label: skyborne180
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  accept 93740

step "ACCEPT [In Service of Zephras] from Ayessa Dawnsinger (59.2, 79.8)." when (quest 92871 is not completed) and quest 92871 is not active
  label: skyborne295
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  accept 92871

step "TURN IN [In Service of Zephras] to Valennia Stormfist (66.1, 76.6)." when (quest 92871 is active)
  label: skyborne296
  goto "Zephras Isle" 66.1 76.6 radius=20 optional
  note: Back up the ramp to top of the building.
  turnin 92871

step "ACCEPT [Tower Defense] from Valennia Stormfist (66.1, 76.6)." when (quest 93320 is not completed) and quest 93320 is not active
  label: skyborne183
  goto "Zephras Isle" 66.1 76.6 radius=20 optional
  accept 93320

step "TURN IN [Tower Defense] to Yorana Windyreed (69.7, 67.1)." when (quest 93320 is active)
  label: skyborne184
  goto "Zephras Isle" 69.7 67.1 radius=20 optional
  turnin 93320

step "ACCEPT [Disrupting Logistics] from Yorana Windyreed (69.7, 67.1)." when (quest 92642 is not completed) and quest 92642 is not active
  label: skyborne185
  goto "Zephras Isle" 69.7 67.1 radius=20 optional
  accept 92642

step "ACCEPT [Breaking the Breaker] from Yorana Windyreed (69.7, 67.1)." when (quest 92645 is not completed) and quest 92645 is not active
  label: skyborne186
  goto "Zephras Isle" 69.7 67.1 radius=20 optional
  accept 92645

step "KILL 4 Al'Aketh Healers and 8 Al'Aketh Brawlers for [Disrupting Logistics] (65.7, 67)." when (quest 92642 is active)
  label: skyborne187
  goto "Zephras Isle" 65.7 67 radius=20 optional
  complete 92642 objective="Al'Aketh Healer" count=4
  complete 92642 objective="Al'Aketh Brawler" count=8

step "KILL Commander Belguilos (lvl 10) for [Breaking the Breaker] (65.5, 65.6)." when (quest 92645 is active)
  label: skyborne188
  goto "Zephras Isle" 65.5 65.6 radius=20 optional
  complete 92645 objective=1 count=1

step "TURN IN [Disrupting Logistics] to Yorana Windyreed (69.7, 67.1)." when ((quest 92642 is active)) and quest 92642 is complete
  label: skyborne189
  goto "Zephras Isle" 69.7 67.1 radius=20 optional
  turnin 92642

step "TURN IN [Breaking the Breaker] to Yorana Windyreed (69.7, 67.1)." when ((quest 92645 is active)) and quest 92645 is complete
  label: skyborne190
  goto "Zephras Isle" 69.7 67.1 radius=20 optional
  turnin 92645

step "ACCEPT [Return to Valanaar] from Yorana Windyreed (69.7, 67.1)." when (quest 92880 is not completed) and quest 92880 is not active
  label: skyborne191
  goto "Zephras Isle" 69.7 67.1 radius=20 optional
  note: Back up the ramp to top of the building.
  accept 92880

step "TURN IN [Return to Valanaar] to Valennia Stormfist (66.1, 76.6)." when (quest 92880 is active)
  label: skyborne192
  goto "Zephras Isle" 66.1 76.6 radius=20 optional
  turnin 92880

step "ACCEPT [The High Elder's Request] from Valennia Stormfist (66.1, 76.6)." when (quest 92881 is not completed) and quest 92881 is not active
  label: skyborne193
  goto "Zephras Isle" 66.1 76.6 radius=20 optional
  accept 92881

step "TURN IN [The High Elder's Request] to Talaanis Shadowsong (66.2, 76.5)." when (quest 92881 is active)
  label: skyborne194
  goto "Zephras Isle" 66.2 76.5 radius=20 optional
  turnin 92881

step "ACCEPT [The Turncoat] from Talaanis Shadowsong (66.2, 76.5)." when (quest 92643 is not completed) and quest 92643 is not active
  label: skyborne195
  goto "Zephras Isle" 66.2 76.5 radius=20 optional
  accept 92643

step "ACCEPT [Al'Aketh Assassins] from Fendaal Windstone (56.8, 61.1)." when (quest 98512 is not completed) and quest 98512 is not active
  label: skyborne196
  goto "Zephras Isle" 56.8 61.1 radius=20 optional
  accept 98512

step "FIND the secluded house and inspect the Dead Cultist for [The Turncoat] (56.0, 58.8)." when (quest 92643 is active)
  label: skyborne-turncoat-discovery
  goto "Zephras Isle" 56.0 58.8 radius=20 optional
  complete 92643 objective=1 count=1
  complete 92643 objective=2 count=1
  note: Approach the house carefully, clear any nearby assassins, and interact with the body inside.

step "TURN IN [The Turncoat] to Dead Cultist (56.0, 58.8)." when ((quest 92643 is active)) and quest 92643 is complete
  label: skyborne197
  goto "Zephras Isle" 56.0 58.8 radius=20 optional
  turnin 92643

step "ACCEPT [Unfortunate News] from Dead Cultist (56.0, 58.8)." when (quest 92644 is not completed) and quest 92644 is not active
  label: skyborne198
  goto "Zephras Isle" 56.0 58.8 radius=20 optional
  accept 92644

step "KILL 10 Al'Aketh Assassins (lvl 10) near the house (55.9, 59.7)." when (quest 98512 is active)
  label: skyborne199
  goto "Zephras Isle" 55.9 59.7 radius=20 optional
  complete 98512 objective=1 count=10

step "TURN IN [Al'Aketh Assassins] to Fendaal Windstone (56.8, 61.1)." when ((quest 98512 is active)) and quest 98512 is complete
  label: skyborne200
  goto "Zephras Isle" 56.8 61.1 radius=20 optional
  turnin 98512

step "GO TO Strange Hermit."
  label: skyborne201
  note: 08 Northern forest and Nightclaw Den
  goto "Zephras Isle" 54 38.9 radius=20

step "ACCEPT [The Strange Hermit] from Strange Hermit (54, 38.9)." when (quest 93159 is not completed) and quest 93159 is not active
  label: skyborne202
  goto "Zephras Isle" 54 38.9 radius=20 optional
  accept 93159
  note: Continue north from the secluded house through the highlands. Carry Unfortunate News back to Valanaar after the forest quests.

step "LISTEN to the Strange Hermit to unlock the forest quests (54, 38.9)." when (quest 93159 is active)
  label: skyborne203
  goto "Zephras Isle" 54 38.9 radius=20 optional
  note: Click the conversation to progress it.
  complete 93159 objective=1

step "ENGINEERS: speak with the Strange Hermit about the malfunctioning construct" when quest 93174 is active
  label: skyborne203b
  optional
  goto "Zephras Isle" 54 38.9 radius=20 optional
  complete 93174

step "ENGINEERS: turn in The Malfunctioning Construct at the quest log indicated NPC when complete." when quest 93174 is active
  label: skyborne203c
  goto "Zephras Isle" 54 38.9 radius=20 optional
  optional
  turnin 93174

step "TURN IN [The Strange Hermit] to Strange Hermit (54, 38.9)." when ((quest 93159 is active)) and quest 93159 is complete
  label: skyborne204
  goto "Zephras Isle" 54 38.9 radius=20 optional
  turnin 93159

step "ACCEPT [The Forest's Bounty] from Strange Hermit (54, 38.9)." when (quest 93160 is not completed) and quest 93160 is not active
  label: skyborne205
  goto "Zephras Isle" 54 38.9 radius=20 optional
  accept 93160

step "ACCEPT [Free the Hollows] from Strange Hermit (54, 38.9)." when (quest 93172 is not completed) and quest 93172 is not active
  label: skyborne206
  goto "Zephras Isle" 54 38.9 radius=20 optional
  accept 93172

step "TURN IN [Unnerving Silence] to Elegael Thornpaw (61.7, 39.2)." when (quest 94484 is active)
  label: skyborne212
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  turnin 94484
  note: Stay with Elegael and accept Tears of the Lady, Feathers for Binding and Unwanted and Unworthy before leaving. A Sacrifice in Vain is an alternative to this quest, not a follow-up.

step "ACCEPT [A Sacrifice in Vain] from Elegael Thornpaw only if you missed Unnerving Silence (61.7, 39.2)." when (quest 94493 is not completed) and (quest 94484 is not completed) and (quest 94484 is not active) and quest 94493 is not active
  label: skyborne302
  optional
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  accept 94493

step "TURN IN [A Sacrifice in Vain] to Elegael Thornpaw (61.7, 39.2)." when (quest 94493 is active) and (quest 94484 is not completed)
  label: skyborne303
  optional
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  turnin 94493

step "ACCEPT [Tears of the Lady] from Elegael Thornpaw (61.7, 39.2)." when (quest 94485 is not completed) and quest 94485 is not active
  label: skyborne213
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  accept 94485

step "ACCEPT [Feathers for Binding] from Elegael Thornpaw (61.7, 39.2)." when (quest 94486 is not completed) and quest 94486 is not active
  label: skyborne214
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  accept 94486

step "ACCEPT [Unwanted and Unworthy] from Elegael Thornpaw (61.7, 39.2)." when (quest 94487 is not completed) and quest 94487 is not active
  label: skyborne215
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  accept 94487

step "ACCEPT [Mercy Falls on Deaf Ears] from Vayn Moongaze (63.8, 35.9)." when (quest 93165 is not completed) and quest 93165 is not active
  label: skyborne216
  goto "Zephras Isle" 63.8 35.9 radius=20 optional
  accept 93165

step "Complete active farming and recovery objectives throughout Shadowgale Forest and the Ruins of Ban'aethal." when (quest 93160 is active) or (quest 94485 is active) or (quest 94486 is active) or (quest 93172 is active) or (quest 94896 is active) or (quest 94487 is active) or (quest 93165 is active) or (quest 93736 is active) or (quest 93740 is active)
  label: skyborne207
  goto "Zephras Isle" 63.8 36.8 radius=20 optional when ((quest 94487 is active) and (quest 94487 is not complete)) or ((quest 93740 is active) and (quest 93740 is not complete)) or ((quest 93165 is active) and (quest 93165 is not complete))
  complete 94487 objective=1 count=10 when (quest 94487 is active)
    > Collect 10 Bloody Heirlooms
  complete 93740 objective=1 count=10 when (quest 93740 is active)
    > Collect 10 Al'Aketh Windstone Charms
  complete 93165 objective=1 count=5 when (quest 93165 is active)
    > Collect 5 Al'Aketh Cultist's Ears
  goto "Zephras Isle" 61 38.4 radius=20 optional when (quest 94486 is active) and (quest 94486 is not complete)
  complete 94486 objective=1 count=20 when (quest 94486 is active)
    > Collect 20 Pristine Shriekling Feathers
  goto "Zephras Isle" 58.7 40.2 radius=20 optional when (quest 94485 is active) and (quest 94485 is not complete)
  complete 94485 objective=1 count=8 when (quest 94485 is active)
    > Collect 8 Lady's Tear Moss
  goto "Zephras Isle" 55.7 39.2 radius=20 optional when (quest 93160 is active) and (quest 93160 is not complete)
  complete 93160 objective=1 count=8 when (quest 93160 is active)
    > Collect 8 Zephyrseeds
  goto "Zephras Isle" 57.8 31.5 radius=20 optional when ((quest 93172 is active) and (quest 93172 is not complete)) or ((quest 93736 is active) and (quest 93736 is not complete))
  complete 93172 objective=1 count=10 when (quest 93172 is active)
    > Kill 10 Wind Hollows
  complete 93736 objective=1 count=10 when (quest 93736 is active)
    > Collect 10 Wind Hollow Essences
  goto "Zephras Isle" 56.9 29.4 radius=20 optional when (quest 94896 is active) and (quest 94896 is not complete)
  complete 94896 objective=1 count=8 when (quest 94896 is active)
    > Recover 8 Abandoned Belongings
  note: Complete objectives in any order as you explore. Loot Al'Aketh Footsoldiers and Stormchasers for heirlooms, charms and ears; loot Shadowgale Shrieklings for feathers and Alliance talons. Gather seeds from Zephyrseed Cones near trees and moss from trunks. Free Wind Hollows and loot essences if Horde. Recover abandoned belongings as you explore the ruins up north.

step "FIND Resaan Nimbuswalker and retrieve his heirloom for [The Fate of a Loved One] (57.1, 29.4)." when (quest 94897 is active)
  label: skyborne-resaan-heirloom
  goto "Zephras Isle" 57.1 29.4 radius=20 optional
  complete 94897 objective=1 count=1
    > Retrieve Resaan's Heirloom
  note: Find Resaan's body outside a ruined building in the northwest part of the ruins. Clear nearby enemies, interact with him and choose Retrieve the heirloom.

step "SECRET: If you already have the Night Watchman's Torch from Duskwood, use it at the Ancient Hilt and accept the quest. Otherwise return later; this secret weapon chain is not leveling XP." when quest 93161 is not completed and quest 93161 is not active
  label: skyborne209b
  goto "Zephras Isle" 58.2 24 radius=20 optional
  optional
  accept 93161

step "TURN IN [The Forest's Bounty] to Strange Hermit (54, 38.9)." when ((quest 93160 is active)) and quest 93160 is complete
  label: skyborne210
  goto "Zephras Isle" 54 38.9 radius=20 optional
  turnin 93160

step "TURN IN [Free the Hollows] to Strange Hermit (54, 38.9)." when ((quest 93172 is active)) and quest 93172 is complete
  label: skyborne211
  goto "Zephras Isle" 54 38.9 radius=20 optional
  turnin 93172

step "TURN IN [Tears of the Lady] to Elegael Thornpaw (61.7, 39.2)." when ((quest 94485 is active)) and quest 94485 is complete
  label: skyborne221
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  turnin 94485

step "TURN IN [Feathers for Binding] to Elegael Thornpaw (61.7, 39.2)." when ((quest 94486 is active)) and quest 94486 is complete
  label: skyborne222
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  turnin 94486

step "TURN IN [Unwanted and Unworthy] to Elegael Thornpaw (61.7, 39.2)." when ((quest 94487 is active)) and quest 94487 is complete
  label: skyborne223
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  turnin 94487

step "ACCEPT [The Ties That Bind] from Elegael Thornpaw (61.7, 39.2)." when (quest 94488 is not completed) and quest 94488 is not active
  label: skyborne224
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  accept 94488

step "ACCEPT [The Wounds of Betrayal] from Elegael Thornpaw (61.7, 39.2)." when (quest 94489 is not completed) and quest 94489 is not active
  label: skyborne225
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  accept 94489

step "TURN IN [Mercy Falls on Deaf Ears] to Vayn Moongaze (63.8, 35.9)." when ((quest 93165 is active)) and quest 93165 is complete
  label: skyborne233
  goto "Zephras Isle" 63.8 35.9 radius=20 optional
  turnin 93165

step "OPTIONAL: ACCEPT [More Al'Aketh Ears] from Vayn Moongaze (63.8, 35.9)." when (quest 93165 is completed) and (quest 93459 is not completed) and quest 93459 is not active
  label: skyborne-more-ears-accept
  optional
  goto "Zephras Isle" 63.8 35.9 radius=20 optional
  accept 93459
  note: Repeatable Nightclaw Druids reputation quest. Collect ears from nearby cultists while completing the cavern quests; do not stop to farm extra ears unless you want reputation.

step "ENTER Nightclaw Cavern (63.7, 36.2)." when (quest 94489 is active) and (quest 94489 is not complete)
  label: spf94489_path01
  goto "Zephras Isle" 63.7 36.2 radius=20

step "FIND Jorel Windsinger in Nightclaw Cavern for [The Wounds of Betrayal] (64.5, 34.7)." when (quest 94489 is active)
  label: skyborne-find-jorel
  goto "Zephras Isle" 64.48 34.74 radius=20 optional
  complete 94489 objective=2 count=1
    > Find Jorel Windsinger
  note: Speak with Jorel inside the cavern. Heal injured druids and loot cultist ears along the way.

step "Heal 7 injured druids in Nightclaw Cavern and collect cultist ears." when (quest 94489 is active)
  label: skyborne226
  goto "Zephras Isle" 64.00 31.97 radius=20 optional
  complete 94489 objective="druid" count=7
  complete 93459 objective=1 count=5 when (quest 93459 is active) and (quest 94489 is not complete)
    > Collect 5 Al'Aketh Cultist's Ears
  note: Finish healing any remaining druids along the cavern paths, including the upper level. Loot cultists for ears along the way; continue to Haalien once the druids are healed.

step "LEAVE Nightclaw Cavern (63.7, 36.4)." when (quest 94489 is complete) and (subzone == "Nightclaw Cavern")
  label: spf94489_exit01
  goto "Zephras Isle" 63.7 36.4 radius=20
  note: Commander Haalien is outside, east of the entrance.

step "KILL Commander Haalien (lvl 10) and loot his severed head for [The Ties That Bind] (65.5, 36.3)." when (quest 94488 is active)
  label: skyborne227
  goto "Zephras Isle" 65.5 36.3 radius=20 optional
  complete 94488 objective=1 count=1
  note: Clear nearby cultists first. Loot the Ripped Missive from Haalien as well.

step "LOOT the Ripped Missive from Commander Haalien and USE it to start [Ripped Missive] (65.5, 36.3)." when (quest 94490 is not completed) and quest 94490 is not active
  label: skyborne228
  goto "Zephras Isle" 65.5 36.3 radius=20 optional
  collect 265476 count=1
  use 265476
  accept 94490
  note: The Ripped Missive drops from Haalien with his head. Click it on the Quest Item Button to start the quest. If it did not drop, kill him again after he respawns.

step "OPTIONAL: TURN IN [More Al'Aketh Ears] to Vayn Moongaze (63.8, 35.9)." when (quest 93459 is active) and (quest 93459 is complete)
  label: skyborne-more-ears-turnin
  optional
  goto "Zephras Isle" 63.8 35.9 radius=20 optional
  turnin 93459
  note: Turn in on your way out of the cavern if ready. No need to repeat the quest or farm extra ears.

step "TURN IN [The Ties That Bind] to Elegael Thornpaw (61.7, 39.2)." when ((quest 94488 is active)) and quest 94488 is complete
  label: skyborne229
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  turnin 94488

step "TURN IN [The Wounds of Betrayal] to Elegael Thornpaw (61.7, 39.2)." when ((quest 94489 is active)) and quest 94489 is complete
  label: skyborne230
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  turnin 94489

step "TURN IN [Ripped Missive] to Elegael Thornpaw (61.7, 39.2)." when (quest 94490 is active)
  label: skyborne231
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  turnin 94490

step "ACCEPT [The Fate of the Den] from Elegael Thornpaw (61.7, 39.2)." when (quest 94491 is not completed) and quest 94491 is not active
  label: skyborne232
  goto "Zephras Isle" 61.7 39.2 radius=20 optional
  accept 94491

step "OPTIONAL: HEARTH to Valanaar after finishing Shadowgale Forest." when (quest 94491 is active) or (quest 94896 is active) or (quest 94897 is active) or (quest 92741 is active) or (quest 93736 is active) or (quest 92834 is active) or (quest 93740 is active) or (quest 92644 is active)
  label: skyborne-valanaar-return-forest
  optional
  hearth
  note: Finish your forest objectives and local turn-ins before leaving. Use your Hearthstone only if bound to Valanaar and ready; otherwise click Next and return by road.

step "TURN IN [The Fate of the Den] to Lotheluum Starbreeze (64.0, 75.1)." when (quest 94491 is active)
  label: skyborne234
  goto "Zephras Isle" 64.0 75.1 radius=20 optional
  turnin 94491

step "TURN IN [Aid For The Refugees] to Ealaane Nimbuswalker (66.0, 74.3)." when ((quest 94896 is active)) and quest 94896 is complete
  label: skyborne235
  goto "Zephras Isle" 66.0 74.3 radius=20 optional
  turnin 94896

step "TURN IN [The Ancient Hilt] to Ealaane Nimbuswalker" when quest 93161 is active
  label: skyborne116
  goto "Zephras Isle" 66 74.3 radius=20 optional
  turnin 93161

step "TURN IN [The Fate of a Loved One] to Ealaane Nimbuswalker (66.0, 74.3)." when ((quest 94897 is active)) and quest 94897 is complete
  label: skyborne236
  goto "Zephras Isle" 66.0 74.3 radius=20 optional
  turnin 94897

step "TURN IN [Unwelcome Spirits] to Endaria Mistgaze (58.1, 78.3)." when ((quest 93736 is active)) and quest 93736 is complete
  label: skyborne237
  goto "Zephras Isle" 58.1 78.3 radius=20 optional
  turnin 93736

step "TURN IN [Unfortunate News] to Talaanis Shadowsong (66.2, 76.5)." when (quest 92644 is active)
  label: skyborne242
  goto "Zephras Isle" 66.2 76.5 radius=20 optional
  turnin 92644

step "ACCEPT [The Cult's True Plans] from Talaanis Shadowsong (66.2, 76.5)." when (quest 94568 is not completed) and quest 94568 is not active
  label: skyborne243
  goto "Zephras Isle" 66.2 76.5 radius=20 optional
  accept 94568

step "LISTEN to Talaanis Shadowsong and Valennia Stormfist for [The Cult's True Plans] (66.2, 76.5)." when (quest 94568 is active)
  label: skyborne244
  goto "Zephras Isle" 66.2 76.5 radius=20 optional
  complete 94568 objective=1

step "TURN IN [The Cult's True Plans] to Talaanis Shadowsong (66.2, 76.5)." when ((quest 94568 is active)) and quest 94568 is complete
  label: skyborne245
  goto "Zephras Isle" 66.2 76.5 radius=20 optional
  turnin 94568

step "ACCEPT [Desperate Times] from Talaanis Shadowsong (66.2, 76.5)." when (quest 92640 is not completed) and quest 92640 is not active
  label: skyborne246
  goto "Zephras Isle" 66.2 76.5 radius=20 optional
  accept 92640

step "SPEAK with Valennia Stormfist for [Desperate Times] (66.1, 76.6)." when (quest 92640 is active)
  label: skyborne-desperate-valennia
  goto "Zephras Isle" 66.1 76.6 radius=20 optional
  complete 92640 objective=1 count=1
    > Speak with Valennia Stormfist
  note: On the upper council platform, tell Valennia that Elder Shadowsong sent you. Continue the conversation and acknowledge her plan before leaving.

step "RECRUIT Ayessa Dawnsinger for [Desperate Times] (59.2, 79.8)." when (quest 92640 is active)
  label: skyborne247
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  complete 92640 objective=2 count=1
    > Recruit the Windshapers
  note: Explain Valennia's plan to Ayessa and acknowledge her response. If the recruitment dialogue is missing, confirm that the conversation with Valennia is complete.

step "RECRUIT Elaadrin Evengale for [Desperate Times] (66.6, 79.9)." when (quest 92640 is active)
  label: skyborne248
  goto "Zephras Isle" 66.6 79.9 radius=20 optional
  complete 92640 objective=3 count=1
    > Recruit the High Order
  note: Explain Valennia's plan to Elaadrin inside the High Order building and acknowledge his response.

step "TURN IN [Desperate Times] to Valennia Stormfist (66.1, 76.6)." when ((quest 92640 is active)) and quest 92640 is complete
  label: skyborne249
  goto "Zephras Isle" 66.1 76.6 radius=20 optional
  turnin 92640

step "ACCEPT [Prepare for Battle] from Valennia Stormfist (66.1, 76.6)." when (quest 93065 is not completed) and quest 93065 is not active
  label: skyborne250
  goto "Zephras Isle" 66.1 76.6 radius=20 optional
  accept 93065

step "TURN IN [Prepare for Battle] to Valennia Stormfist (61.2, 70.9)." when (quest 93065 is active)
  label: skyborne251
  goto "Zephras Isle" 61.2 70.9 radius=20 optional
  turnin 93065

step "ACCEPT [Making Our Move] from Valennia Stormfist (61.2, 70.9)." when (quest 92947 is not completed) and quest 92947 is not active
  label: skyborne252
  goto "Zephras Isle" 61.2 70.9 radius=20 optional
  accept 92947

step "KILL 7 Al'Aketh Guardians, 7 Spiritcallers and 7 Blademasters at Shrine of Akir (60.2, 50.4)." when (quest 92947 is active)
  label: skyborne253
  goto "Zephras Isle" 60.2 50.4 radius=20 optional
  complete 92947 objective="Al'Aketh Guardian" count=7
  complete 92947 objective="Al'Aketh Spiritcaller" count=7
  complete 92947 objective="Al'Aketh Blademaster" count=7

step "TURN IN [Making Our Move] to Hyusaa Quickbreeze (63.8, 50.5)." when ((quest 92947 is active)) and quest 92947 is complete
  label: skyborne254
  goto "Zephras Isle" 63.8 50.5 radius=20 optional
  turnin 92947

step "ACCEPT [The Inner Sanctum] from Hyusaa Quickbreeze (63.8, 50.5)." when (quest 93958 is not completed) and quest 93958 is not active
  label: skyborne255
  goto "Zephras Isle" 63.8 50.5 radius=20 optional
  accept 93958

step "TURN IN [The Inner Sanctum] to Valennia Stormfist (65.2, 50.4)." when (quest 93958 is active)
  label: skyborne256
  goto "Zephras Isle" 65.2 50.4 radius=20 optional
  note: Go to the back wall and take the ramp up.
  turnin 93958

step "ACCEPT [Confront Lorthuna] from Valennia Stormfist (65.2, 50.4)." when (quest 92646 is not completed) and quest 92646 is not active
  label: skyborne307
  goto "Zephras Isle" 65.2 50.4 radius=20 optional
  accept 92646

step "ENTER the portal beside Valennia and follow the path up to the Peacekeeper (65.2, 50.4)." when (quest 92646 is active) and (quest 92646 is not complete)
  label: skyborne257
  goto "Zephras Isle" 65.2 50.4 radius=20
  note: Take the portal to Rohashi Spires. Follow the path up and around the platform. Wait for the actual wind bridge; jumping before the wind appears can be fatal. Click Next to continue.

step "WAIT for the wind bridge and cross to the next spire (70.9, 50.5)." when (quest 92646 is active) and (quest 92646 is not complete)
  label: skyborne258
  goto "Zephras Isle" 70.9 50.5 radius=20 optional
  note: Follow the platform around to the Peacekeeper at (70.9, 50.5). Speak with him and wait for the wind current to appear before crossing to the next spire. Do not jump across the gap without the wind current. Click Next after landing on the next spire.

step "SPEAK with your faction leader and complete [Confront Lorthuna] at Rohashi Spires (74.1, 52.5)." when (quest 92646 is active)
  label: skyborne-lorthuna-encounter
  goto "Zephras Isle" 74.1 52.5 radius=20 optional
  complete 92646 objective=1 count=1 when (quest 92646 is active)
    > Confront Lorthuna
  note: Speak with Elaadrin if Alliance or Ayessa if Horde. Follow the group up the spire and participate in the encounter until the quest objective is complete. Do not use the return portal before receiving quest credit.

step "TURN IN [Confront Lorthuna] to Ayessa Dawnsinger (59.2, 79.8)." when ((quest 92646 is active)) and quest 92646 is complete
  label: skyborne260
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  turnin 92646
  note: After completing the confrontation, use the return portal to Valanaar before turning in the quest.

step "TURN IN [Blood for Blood] to Ayessa Dawnsinger (59.2, 79.8)." when ((quest 93740 is active)) and quest 93740 is complete
  label: skyborne240
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  turnin 93740

step "ACCEPT [The Fate of Zephras] from your faction leader (59.2, 79.8)." when (quest 93836 is not completed) and quest 93836 is not active
  label: skyborne311
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  accept 93836

step "TURN IN [The Fate of Zephras] to Talaanis Shadowsong (66.2, 76.5)." when (quest 93836 is active)
  label: skyborne312
  goto "Zephras Isle" 66.2 76.5 radius=20 optional
  turnin 93836

step "ACCEPT [What Comes Next] from Talaanis Shadowsong (66.2, 76.5)." when (quest 93090 is not completed) and quest 93090 is not active
  label: skyborne313
  goto "Zephras Isle" 66.2 76.5 radius=20 optional
  accept 93090

step "TURN IN What Comes Next to Ayessa (59.2, 79.8)." when (quest 93090 is active)
  label: skyborne264
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  turnin 93090

step "ACCEPT The Earthen Ring from Ayessa (59.2, 79.8)." when (quest 95349 is not completed) and quest 95349 is not active
  label: skyborne266
  goto "Zephras Isle" 59.2 79.8 radius=20 optional
  accept 95349

step "BOARD the Horde skycutter to Mulgore at Windshapers Dock (57.89, 80.97)." when (quest 95349 is active)
  label: skyborne315
  goto "Zephras Isle" 57.89 80.97 radius=20

step "Stay on the skycutter until Mulgore." when quest 95349 is active
  label: skyLandMul
  enter "Mulgore"

step "TURN IN [The Earthen Ring] to Alaana Stormwalker (33.4, 22.6)." when (quest 95349 is active)
  label: skyborne269
  goto "Mulgore" 33.4 22.6 radius=20 optional
  turnin 95349

step "ACCEPT [Welcome to Azeroth] from Alaana Stormwalker (33.4, 22.6)." when ((quest 95350 is not completed)) and quest 95349 is completed and quest 95350 is not active
  label: skyborne317
  goto "Mulgore" 33.4 22.6 radius=20 optional
  accept 95350
  note: Turn this in to Thrall in Orgrimmar at the end of this guide.

step "FOLLOW the northeast path to the mountain turnoff (37.76, 14.62)." when (subzone == "Skywatcher Plateau")
  label: skyborne-plateau-turnoff
  goto "Mulgore" 37.76 14.62 radius=10 z=165.42
  note: Leave camp along the northeast path. At the waypoint, turn onto the descending trail between the hills. Do not jump from the dock or glide off cliffs.

step "LEARN the Thunder Bluff flight path from Tal (47.0, 49.8)."
  label: skyborne-orgrimmar-flight
  goto "Thunder Bluff" 46.98 49.84 radius=20 optional
  taxi "Thunder Bluff"
  note: Take path NE from Skywatcher (here) From the mountain turnoff (37.76, 14.62), follow the descending trail all the way to the bottom. Head for the Thunder Bluff lift, ride it up and climb the central tower to Tal. Learn the flight path, then fly on to Orgrimmar for Thrall.

step "Take the quest-provided flight from Thunder Bluff to Orgrimmar." when quest 95350 is active
  label: skyborne271b
  goto "Thunder Bluff" 46.98 49.84 radius=20 optional
  enter "Orgrimmar"

step "TURN IN [Welcome to Azeroth] to Thrall" when quest 95350 is active
  label: skyborne271c
  goto "Orgrimmar" 31.8 37.9 radius=20 optional
  turnin 95350

step "ACCEPT [Journey to the Crossroads] from Thrall" when (quest 98024 is not completed) and quest 95350 is completed and quest 98024 is not active
  label: skyborne271d
  goto "Orgrimmar" 31.8 37.9 radius=20 optional
  accept 98024

step "ACCEPT [Winds in the Desert] from Rezlak on the road south of Orgrimmar." when level >= 7 and quest 834 is not active and quest 834 is not completed
  label: cp23_rezlak_accept
  goto "Durotar" 46.4 22.9 radius=20 optional
  accept 834

step "Collect five stolen supply sacks east of Rezlak." when quest 834 is active and quest 834 is not complete
  label: cp23_rezlak_sacks
  goto "Durotar" 49.1 22.6 radius=20 optional
  complete 834
  note: Check sacks at 49.7, 21.9 and 50.1, 24.5 as well; continue south along the ravine only if necessary.

step "TURN IN [Winds in the Desert] to Rezlak." when quest 834 is active and quest 834 is complete
  label: cp23_rezlak_turnin
  goto "Durotar" 46.4 22.9 radius=20 optional
  turnin 834

step "ACCEPT [Securing the Lines] from Rezlak." when quest 834 is completed and level >= 7 and quest 835 is not active and quest 835 is not completed
  label: cp23_lines_accept
  goto "Durotar" 46.4 22.9 radius=20 optional
  accept 835

step "Hunt Dustwind harpies east of Rezlak." when quest 835 is active and quest 835 is not complete
  label: cp23_lines_hunt
  goto "Durotar" 51.8 23.8 radius=45 optional
  complete 835 objective="Dustwind Savage"
  > Kill 12 Dustwind Savages
  goto "Durotar" 51.6 21.6 radius=45 optional
  complete 835 objective="Dustwind Storm Witch"
  > Kill 8 Dustwind Storm Witches
  note: Loot any Dull Storm Orb that drops during this hunt; no additional camping is required.

step "USE the Dull Storm Orb to accept [A Simmering Storm]." when level >= 7 and item 277661 >= 1 and quest 97281 is not active and quest 97281 is not completed
  label: cp23_orb_accept
  use 277661
  accept 97281

step "TURN IN [Securing the Lines] to Rezlak." when quest 835 is active and quest 835 is complete
  label: cp23_lines_turnin
  goto "Durotar" 46.4 22.9 radius=20 optional
  turnin 835

step "TURN IN [A Simmering Storm] to Rezlak." when quest 97281 is active
  label: cp23_orb_turnin
  goto "Durotar" 46.4 22.9 radius=20 optional
  turnin 97281

step "ACCEPT [Stormy Potential] from Rezlak." when quest 97281 is completed and quest 97282 is not completed and quest 97282 is not active
  label: cp23_potential_accept
  goto "Durotar" 46.4 22.9 radius=20 optional
  accept 97282

step "Collect five Charged Thunder Lizard Organs in Thunder Ridge." when quest 97282 is active and quest 97282 is not complete
  label: cp23_potential_hunt
  goto "Durotar" 40.5 29.8 radius=45 optional
  complete 97282
  note: Hunt normal Thunder Lizards and Lightning Hides; SKIP Halikor (elite).

step "TURN IN [Stormy Potential] to Rezlak." when quest 97282 is active and quest 97282 is complete
  label: cp23_potential_turnin
  goto "Durotar" 46.4 22.9 radius=20 optional
  turnin 97282

step "ACCEPT [Lost But Not Forgotten] from Misha Tor'kren" when quest 816 is not completed and quest 816 is not active
  label: cp70_lost_not_forgotten_accept
  goto "Durotar" 43.1 30.3 radius=20 optional
  accept 816

step "Find Kron's amulet along the Southfury River" when (quest 816 is active)
  label: cp70_kron_amulet
  goto "Durotar" 33.5 35.3 radius=20 optional when quest 816 is active and quest 816 is not complete
  note: Search north and south along the Southfury River for Dreadmaw Crocolisks.
  complete 816 when quest 816 is active
  > Kill Dreadmaw Crocolisks until Kron's Amulet drops

step "TURN IN [Lost But Not Forgotten] to Misha Tor'kren" when (quest 816 is active) and quest 816 is complete
  label: cp70_lost_not_forgotten_turnin
  goto "Durotar" 43.1 30.3 radius=20 optional
  turnin 816

step "Take the south road to Razor Hill. Turn west at the crossroads." when zone is "Durotar" or zone is "Orgrimmar"
  label: skyRazor
  goto "Durotar" 52 43.5 radius=20

step "ACCEPT [Conscript of the Horde] from Takrin Pathseeker" when quest 840 is not completed and quest 840 is not active and level >= 10
  label: cp70_conscript_accept
  goto "Durotar" 50.8 43.6 radius=20 optional
  accept 840
  note: Carry this quest to Kargal Battlescar at Far Watch Post.

step "Cross the Southfury River at the bridge." when zone is "Durotar"
  label: skyRiver
  goto "Durotar" 34.8 42.4 radius=20

step "TURN IN [Conscript of the Horde] to Kargal Battlescar at Far Watch Post." when quest 840 is active
  label: cp70_conscript_turn
  goto "The Barrens" 62.3 19.4 radius=20 optional
  turnin 840

step "ACCEPT [Crossroads Conscription] from Kargal Battlescar." when quest 840 is completed and quest 842 is not completed and quest 842 is not active
  label: cp70_crossroads_accept
  goto "The Barrens" 62.3 19.4 radius=20 optional
  accept 842

step "FOLLOW the road from Orgrimmar via Razor Hill to the Crossroads."
  label: skyborne271e
  goto "The Barrens" 52.0 30.4 radius=20

step "TAKE FP Crossroads from Devrak."
  label: skyborne_crossroads_fp
  goto "The Barrens" 51.5 30.3 radius=20 optional
  taxi "Crossroads"

step "SET HEARTH at the Crossroads inn."
  label: skyborne_crossroads_hearth
  goto "The Barrens" 52.0 29.9 radius=20 optional
  hearth set="Crossroads"

step "TURN IN [Journey to the Crossroads] to Thork" when quest 98024 is active
  label: skyborne271f
  goto "The Barrens" 51.5 30.9 radius=20 optional
  turnin 98024

step "TURN IN [Crossroads Conscription] to Sergra Darkthorn." when quest 842 is active
  label: cp70_crossroads_turn
  goto "The Barrens" 52.2 31 radius=20 optional
  turnin 842

step "Continue with Chapter 03 Northern Barrens."
  label: skyborne272
  goto "The Barrens" 51.5 30.9 radius=20
]])
