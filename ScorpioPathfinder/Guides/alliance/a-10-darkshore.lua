ScorpioPathfinder.LoadBundled([[
format 2
names
  item 7586 "Tharnariun’s trap"
  quest 990 "Trek to Ashenvale"
  quest 3765 "The Corruption Abroad"
  item 12350 "Empty Sampling Tube"
  item 12341 "Blackwood Fruit Sample"
  item 12342 "Blackwood Grain Sample"
  item 12343 "Blackwood Nut Sample"
  item 12346 "Empty Cleansing Bowl"
  item 12347 "Filled Cleansing Bowl"
  item 14338 "Empty Water Tube"
  item 5251 "Phial of Scrying"
  quest 4722 "Beached Sea Turtle"
  quest 4723 "Beached Sea Creature"
  quest 952 "Grove of the Ancients"
  quest 98461 "Unrequited Love"
  quest 97894 "Business in Auberdine"
  quest 984 "How Big a Threat?"
  quest 985 "How Big a Threat?"
  quest 4725 "Beached Sea Turtle"
  quest 4727 "Beached Sea Turtle"
  quest 4731 "Beached Sea Turtle"
  quest 4732 "Beached Sea Turtle"
  quest 729 "The Absent Minded Prospector"
  quest 731 "The Absent Minded Prospector"
  quest 741 "The Absent Minded Prospector"
  quest 951 "Mathystra Relics"
  quest 965 "The Tower of Althalaxx"
  quest 966 "The Tower of Althalaxx"
  quest 967 "The Tower of Althalaxx"
  quest 986 "A Lost Master"
  quest 993 "A Lost Master"
  quest 3524 "Washed Ashore"
  quest 4681 "Washed Ashore"
  quest 4728 "Beached Sea Creature"
  quest 4730 "Beached Sea Creature"
  quest 4733 "Beached Sea Creature"
  zone 1439 "Darkshore"
  zone 1448 "Felwood"
  quest 944 "The Master's Glaive"
  quest 945 "Therylune's Escape"
  quest 947 "Cave Mushrooms"
  quest 948 "Onu"
  quest 949 "The Twilight Camp"
  quest 950 "Return to Onu"
  quest 963 "For Love Eternal"
  quest 982 "Deep Ocean, Vast Sea"
  quest 1138 "Fruit of the Sea"
  quest 2118 "Plagued Lands"
  quest 2138 "Cleansing of the Infected"
  quest 2139 "Tharnariun's Hope"
  quest 4761 "Thundris Windweaver"
  quest 4762 "The Cliffspring River"
  quest 4763 "The Blackwood Corrupted"
  quest 4811 "The Red Crystal"
  quest 4812 "As Water Cascades"
  quest 4813 "The Fragments Within"

  quest 98042 "It's All Fun and Games Until..."
  quest 983 "Buzzbox 827"
  quest 1001 "Buzzbox 411"
  quest 1002 "Buzzbox 323"
  quest 1003 "Buzzbox 525"
  quest 953 "The Fall of Ameth'Aran"
  quest 954 "Bashal'Aran"
  quest 955 "Bashal'Aran"
  quest 956 "Bashal'Aran"
  quest 957 "Bashal'Aran"
  quest 958 "Tools of the Highborne"
  quest 98025 "WANTED: Jai'vhanel"
  quest 2098 "Gyromast's Retrieval"
  quest 4740 "WANTED: Murkdeep!"
  quest 968 "The Powers Below"
  quest 994 "Escape Through Force"
  item 5385 "Crawler Leg"
  item 5412 "Thresher Eye"
  item 5413 "Moonstalker Fang"
  item 5414 "Grizzled Scalp"
  item 5336 "Grell Earring"
  item 5338 "Ancient Moonstone Seal"
  item 5360 "Highborne Relic"
  item 281038 "Feather of Jai'vhanel"
  item 7498 "Top of Gelkak's Key"
  item 7499 "Middle of Gelkak's Key"
  item 7500 "Bottom of Gelkak's Key"
  item 5352 "Book: The Powers Below"
  quest 87760 "Holy Diver"
  quest 97914 "Expanding Horizons"
  quest 98013 "Swelling Forces"

guide a-10-darkshore
title: Chapter 10: Darkshore (20-23)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 20-23
version: 18
next: a-11-ashenvale

step "GO TO Step off the boat at the Auberdine pier (32.4, 43.8). [pier location approximate]"
  label: book0426
  goto "Darkshore" 32.4 43.8 radius=20
  note: Circuit 1 | Auberdine pickups.

step "TAKE FP Caylais Moonfeather, Auberdine (36.3, 45.6)."
  label: book0427
  goto "Darkshore" 36.3 45.6 radius=20 optional
  taxi "Auberdine"

step "SET HEARTH Make Auberdine your home with Innkeeper Shaussiy (37.0, 44.1)."
  label: book0428
  goto "Darkshore" 37.0 44.1 radius=20
  hearth set="Auberdine"

step "ACCEPT [For Love Eternal] from Cerellean Whiteclaw." when quest 963 is not completed and quest 963 is not active
  label: book0433
  goto "Darkshore" 35.7 43.6 radius=20 optional
  accept 963

step "ACCEPT [Bashal'Aran] from Thundris Windweaver inside the building." when quest 954 is not completed and quest 954 is not active
  label: spf10_954_accept
  goto "Darkshore" 37.40 40.13 radius=20 optional
  accept 954

step "ACCEPT [Expanding Horizons] from Thundris Windweaver." when (game is forever and quest 97914 is not completed and quest 97914 is not active) and level >= 13
  label: spf10_97914_accept
  goto "Darkshore" 37.40 40.13 radius=20 optional
  accept 97914
  note: A sealed report for Baros Alexston in Stormwind. Keep it: Chapter 15 hands it in during the Stormwind errands.

step "ACCEPT [Tools of the Highborne] from Thundris Windweaver." when quest 958 is not completed and quest 958 is not active
  label: spf10_958_accept
  goto "Darkshore" 37.40 40.13 radius=20 optional
  accept 958

step "Find Gorbold Steelhand in Auberdine for [Business in Auberdine]." when game is forever and quest 97894 is active and quest 97894 is not complete
  label: cp50_gorbold_arrival
  goto "Darkshore" 38.11 41.17 radius=20 optional
  complete 97894
  > Speak with Gorbold after arriving by boat.

step "TURN IN [Business in Auberdine] to Gorbold Steelhand" when game is forever and quest 97894 is active and quest 97894 is complete
  label: spf_full_97894_turnin
  goto "Darkshore" 38.11 41.17 radius=20 optional
  turnin 97894

step "ACCEPT [Deep Ocean, Vast Sea] from Gorbold Steelhand." when quest 982 is not completed and quest 982 is not active
  label: book0435
  goto "Darkshore" 38.1 41.1 radius=20 optional
  accept 982

step "ACCEPT [The Absent Minded Prospector] from Archaeologist Hollee." when quest 729 is not completed and quest 729 is not active
  label: book0438
  goto "Darkshore" 37.4 41.8 radius=20 optional
  accept 729

step "ACCEPT [Unrequited Love] from Archaeologist Hollee" when game is forever and level >= 18 and quest 98461 is not active and quest 98461 is not completed
  label: cp05_98461_early
  goto "Darkshore" 37.44 41.84 radius=20 optional
  accept 98461

step "ACCEPT [How Big a Threat?] from Terenthis." when quest 984 is not completed and quest 984 is not active
  label: book0429
  goto "Darkshore" 39.3 43.4 radius=20 optional
  accept 984

step "ACCEPT [The Tower of Althalaxx] from Sentinel Elissa Starbreeze." when quest 965 is not completed and quest 965 is not active
  label: book0437
  goto "Darkshore" 39.0 43.5 radius=20 optional
  accept 965

step "ACCEPT [Plagued Lands] from Tharnariun Treetender." when quest 2118 is not completed and quest 2118 is not active
  label: book0430
  goto "Darkshore" 38.8 43.3 radius=20 optional
  accept 2118

step "TURN IN [The Corruption Abroad] to Gershala Nightwhisper." when quest 3765 is active
  label: spf15_gershala
  goto "Darkshore" 38.33 43.04 radius=20 optional
  turnin 3765

step "ACCEPT [The Red Crystal] from Sentinel Glynda Nal'Shea." when quest 4811 is not completed and quest 4811 is not active
  label: book0432
  goto "Darkshore" 37.7 43.3 radius=20 optional
  accept 4811

step "ACCEPT [Cave Mushrooms] from Barithras Moonshade." when quest 947 is not completed and quest 947 is not active
  label: book0434
  goto "Darkshore" 37.3 43.6 radius=20 optional
  accept 947

step "ACCEPT [WANTED: Jai'vhanel] from the WANTED poster." when game is forever and quest 98025 is not completed and quest 98025 is not active
  label: spf10_98025_accept
  goto "Darkshore" 37.23 44.23 radius=20 optional
  accept 98025

step "ACCEPT [WANTED: Murkdeep!] from the WANTED poster." when quest 4740 is not completed and quest 4740 is not active
  label: spf10_4740_accept
  goto "Darkshore" 37.23 44.23 radius=20 optional
  accept 4740

step "ACCEPT [Buzzbox 827] from Wizbang Cranktoggle upstairs in the inn." when quest 983 is not completed and quest 983 is not active
  label: spf10_983_accept
  goto "Darkshore" 36.98 44.14 radius=20 optional
  accept 983

step "ACCEPT [Washed Ashore] from Gwennyth Bly'Leggonde." when quest 3524 is not completed and quest 3524 is not active
  label: book0431
  goto "Darkshore" 36.6 45.5 radius=20 optional
  accept 3524

step "ACCEPT [Fruit of the Sea] from Gubber Blump." when quest 1138 is not completed and quest 1138 is not active
  label: book0436
  goto "Darkshore" 36.0 44.8 radius=20 optional
  accept 1138

step "LOOT Sea Creature Bones from the beached sea creature south of Auberdine for [Washed Ashore] (36, 50)." when quest 3524 is active
  label: book0439
  goto "Darkshore" 36 50 radius=20 optional
  note: Circuit 2 | South shore, red crystal, furbolg camp, Ameth'Aran and captured bear; return to turn in and unlock follow-ups.
  complete 3524 objective="Sea Creature Bones"

step "KILL Pygmy Tide Crawlers and Young Reef Crawlers along the south shore for [Buzzbox 827]." when quest 983 is active and item 5385 < 6
  label: spf10_983_legs
  goto "Darkshore" 36.65 53.82 radius=20 optional
  collect 5385 count=6 for=983
  > LOOT 6 Crawler Legs.
  note: More crabs are in the shallows. Keep hunting until all 6 legs drop.

step "TURN IN [Buzzbox 827] at the Buzzbox south of Auberdine." when quest 983 is active and item 5385 >= 6
  label: spf10_983_turnin
  goto "Darkshore" 36.66 46.26 radius=20 optional
  turnin 983

step "ACCEPT [Buzzbox 411] from the Buzzbox." when quest 983 is completed and quest 1001 is not completed and quest 1001 is not active
  label: spf10_1001_accept
  goto "Darkshore" 36.66 46.26 radius=20 optional
  accept 1001

step "TURN IN [Washed Ashore] to Gwennyth Bly'Leggonde." when (quest 3524 is active) and quest 3524 is complete
  label: book0440
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 3524

step "ACCEPT [Washed Ashore] from Gwennyth Bly'Leggonde." when (quest 4681 is not completed and quest 4681 is not active) and quest 3524 is completed
  label: book0441
  goto "Darkshore" 36.6 45.5 radius=20 optional
  accept 4681

step "LOOT Sea Turtle Remains underwater off Auberdine near the wreck (31, 46) for [Washed Ashore]." when quest 4681 is active
  label: book0442
  goto "Darkshore" 31 46 radius=20 optional
  complete 4681 objective="Sea Turtle Remains"

step "KILL Darkshore Threshers underwater off Auberdine for [Buzzbox 411]." when quest 1001 is active and item 5412 < 3
  label: spf10_1001_eyes
  goto "Darkshore" 32.99 48.68 radius=20 optional
  collect 5412 count=3 for=1001
  > LOOT 3 Thresher Eyes.
  note: Threshers are the long-necked swimmers. Surface for air between kills and keep hunting until all 3 eyes drop.

step "TURN IN [Washed Ashore] to Gwennyth Bly'Leggonde." when (quest 4681 is active) and quest 4681 is complete
  label: book0443
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 4681

step "EXPLORE the Mysterious Red Crystal on the hill for [The Red Crystal] (47.2, 48.7)." when quest 4811 is active
  label: book0447
  goto "Darkshore" 47.2 48.7 radius=20 optional
  complete 4811

step "How Big a Threat? and nearby quests" when (quest 984 is active) or (quest 963 is active)
  label: grouped_book0445
  goto "Darkshore" 38.82 53.78 radius=20 optional when quest 984 is active
  complete 984 when quest 984 is active
  > EXPLORE the corrupted furbolg camp (38.82, 53.78)
  goto "Darkshore" 42 62 radius=20 optional when quest 963 is active
  complete 963 objective="Anaya's Pendant" when quest 963 is active
  > KILL Anaya Dawnrunner at Ameth'Aran and loot Anaya's Pendant

step "ACCEPT [The Fall of Ameth'Aran] from Sentinel Tysha Moonblade." when quest 953 is not completed and quest 953 is not active
  label: spf10_953_accept
  goto "Darkshore" 40.30 59.73 radius=20 optional
  accept 953

step "Complete the Ameth'Aran ruins objectives." when (quest 953 is active and quest 953 is not complete) or (quest 958 is active and item 5360 < 7) or (game is forever and quest 98025 is active and item 281038 < 1)
  label: spf10_amethran
  goto "Darkshore" 43.31 58.70 radius=20 optional
  complete 953 objective=1 when quest 953 is active
  > CLICK the Lay of Ameth'Aran tablet (43.31, 58.70).
  goto "Darkshore" 42.67 63.10 radius=20 optional
  complete 953 objective=2 when quest 953 is active
  > CLICK the Fall of Ameth'Aran tablet (42.67, 63.10).
  goto "Darkshore" 42.68 60.39 radius=20 optional
  collect 5360 count=7 for=958 when quest 958 is active
  > KILL Cursed, Writhing and Wailing Highborne and LOOT 7 Highborne Relics.
  goto "Darkshore" 45.21 58.48 radius=20 optional when game is forever
  collect 281038 count=1 for=98025 when game is forever and quest 98025 is active
  > KILL Jai'vhanel, the larger owl flying around the ruins, and LOOT its feather.
  note: Keep hunting the ghosts until all 7 relics drop. Leave the Ancient Flame seal for later; it needs the Bashal'Aran chain first.

step "TURN IN [The Fall of Ameth'Aran] to Sentinel Tysha Moonblade." when quest 953 is active and quest 953 is complete
  label: spf10_953_turnin
  goto "Darkshore" 40.30 59.73 radius=20 optional
  turnin 953

step "USE the quest trap on a Rabid Thistle Bear and lead the captured bear back to Tharnariun for [Plagued Lands] (40.0, 66.0)." when quest 2118 is active
  label: book0444
  goto "Darkshore" 40.0 66.0 radius=20 optional
  note: Capture the bear last, then lead it directly to Tharnariun without further detours.
  use 7586
  complete 2118

step "TURN IN [Plagued Lands] to Tharnariun Treetender." when (quest 2118 is active) and quest 2118 is complete
  label: book0448
  goto "Darkshore" 38.8 43.3 radius=20 optional
  turnin 2118

step "ACCEPT [Cleansing of the Infected] from Tharnariun Treetender." when (quest 2138 is not completed and quest 2138 is not active) and quest 2118 is completed
  label: book0449
  goto "Darkshore" 38.8 43.3 radius=20 optional
  accept 2138

step "TURN IN [How Big a Threat?] to Terenthis." when quest 984 is active
  label: book0450
  goto "Darkshore" 39.3 43.4 radius=20 optional
  turnin 984

step "ACCEPT [How Big a Threat?] from Terenthis." when (quest 985 is not completed and quest 985 is not active) and quest 984 is completed
  label: book0451
  goto "Darkshore" 39.3 43.4 radius=20 optional
  accept 985

step "ACCEPT [Thundris Windweaver] from Terenthis." when (quest 4761 is not completed and quest 4761 is not active) and quest 984 is completed
  label: book0474
  goto "Darkshore" 39.3 43.4 radius=20 optional
  accept 4761

step "If Sentinel Selarin is visiting Auberdine, accept [Trek to Ashenvale]." when (game is forever or quest 994 is completed or quest 995 is completed) and level >= 15 and quest 990 is not active and quest 990 is not completed
  label: spf16_selarin
  complete-with: book0453
  goto "Darkshore" 39.28 43.46 radius=20 optional
  accept 990
  note: Look beside Terenthis as you pass. Continue to Glynda if Selarin is away.

step "TURN IN [Tools of the Highborne] to Thundris Windweaver." when quest 958 is active and item 5360 >= 7
  label: spf10_958_turnin
  goto "Darkshore" 37.40 40.13 radius=20 optional
  turnin 958

step "TURN IN [Thundris Windweaver] to Thundris Windweaver." when quest 4761 is active
  label: book0475
  goto "Darkshore" 37.3 40.1 radius=20 optional
  turnin 4761

step "ACCEPT [The Cliffspring River] from Thundris Windweaver." when (quest 4762 is not completed and quest 4762 is not active) and quest 4761 is completed
  label: book0476
  goto "Darkshore" 37.3 40.1 radius=20 optional
  accept 4762

step "TURN IN [The Red Crystal] to Sentinel Glynda Nal'Shea." when quest 4811 is active
  label: book0453
  goto "Darkshore" 37.7 43.3 radius=20 optional
  turnin 4811

step "TURN IN [WANTED: Jai'vhanel] to Sentinel Glynda Nal'Shea." when game is forever and quest 98025 is active and item 281038 >= 1
  label: spf10_98025_turnin_early
  goto "Darkshore" 37.71 43.39 radius=20 optional
  turnin 98025

step "ACCEPT [As Water Cascades] from Sentinel Glynda Nal'Shea." when (quest 4812 is not completed and quest 4812 is not active) and quest 4811 is completed
  label: book0454
  goto "Darkshore" 37.7 43.3 radius=20 optional
  accept 4812

step "Fill the Empty Water Tube at the Auberdine moonwell." when quest 4812 is active and quest 4812 is not complete
  label: a10_moonwell_fill
  goto "Darkshore" 37.75 44.02 radius=20 optional
  use 14338
  complete 4812 objective=1
  > Stand in the moonwell and use the tube to obtain a Moonwell Water Tube.

step "TURN IN [For Love Eternal] to Cerellean Whiteclaw." when (quest 963 is active) and quest 963 is complete
  label: book0452
  goto "Darkshore" 35.7 43.6 radius=20 optional
  turnin 963

step "Complete How Big a Threat?" when (quest 985 is active)
  label: grouped_book0455
  goto "Darkshore" 39 54 radius=20 optional when quest 985 is active
  complete 985 objective="Blackwood Pathfinder" when quest 985 is active
  > KILL 8 Blackwood Pathfinder around the southern Blackwood camp (39, 54)
  note: Circuit 3 | Southern furbolgs and crystal revisit; return to town to unlock Cliffspring River before going north.
  complete 985 objective="Blackwood Windtalker" when quest 985 is active
  > KILL 5 Blackwood Windtalker around the southern Blackwood camp (39, 54)

step "TURN IN [As Water Cascades] at Mysterious Red Crystal." when quest 4812 is active and quest 4812 is complete
  label: book0457
  goto "Darkshore" 47.3 48.6 radius=20 optional
  turnin 4812

step "ACCEPT [The Fragments Within] from Mysterious Red Crystal." when (quest 4813 is not completed and quest 4813 is not active) and quest 4812 is completed
  label: book0458
  goto "Darkshore" 47.3 48.6 radius=20 optional
  accept 4813

step "TURN IN [The Fragments Within] to Sentinel Glynda Nal'Shea." when quest 4813 is active
  label: book0472
  goto "Darkshore" 37.7 43.3 radius=20 optional
  turnin 4813

step "TURN IN [How Big a Threat?] to Terenthis." when (quest 985 is active) and quest 985 is complete
  label: book0473
  goto "Darkshore" 39.3 43.4 radius=20 optional
  turnin 985

step "ACCEPT [A Lost Master] from Terenthis." when (quest 986 is not completed and quest 986 is not active) and quest 985 is completed
  label: book0485
  goto "Darkshore" 39.3 43.4 radius=20 optional
  accept 986

step "Find the blue-lit shrine on the western rise at Bashal'Aran." when quest 954 is active and quest 954 is not complete
  label: a10_blue_shrine
  goto "Darkshore" 44.25 36.38 radius=20 optional
  complete 954 objective=1
  note: Approach the shrine and speak to Asterion in the blue light.

step "TURN IN [Bashal'Aran] to Asterion at Bashal'Aran." when quest 954 is active and quest 954 is complete
  label: spf10_954_turnin
  goto "Darkshore" 44.17 36.29 radius=20 optional
  turnin 954

step "ACCEPT [Bashal'Aran] from Asterion." when quest 954 is completed and quest 955 is not completed and quest 955 is not active
  label: spf10_955_accept
  goto "Darkshore" 44.17 36.29 radius=20 optional
  accept 955

step "KILL Grell imps around Bashal'Aran for [Bashal'Aran]." when quest 955 is active and item 5336 < 8
  label: spf10_955_earrings
  goto "Darkshore" 46.19 37.85 radius=20 optional
  collect 5336 count=8 for=955
  > LOOT 8 Grell Earrings.
  note: Kill the imps only; leave the satyrs for the next part.

step "TURN IN [Bashal'Aran] to Asterion." when quest 955 is active and item 5336 >= 8
  label: spf10_955_turnin
  goto "Darkshore" 44.17 36.29 radius=20 optional
  turnin 955

step "ACCEPT [Bashal'Aran] from Asterion." when quest 955 is completed and quest 956 is not completed and quest 956 is not active
  label: spf10_956_accept
  goto "Darkshore" 44.17 36.29 radius=20 optional
  accept 956

step "KILL Deth'ryll Satyrs for [Bashal'Aran]." when quest 956 is active and item 5338 < 1
  label: spf10_956_seal
  goto "Darkshore" 46.41 37.66 radius=20 optional
  collect 5338 count=1 for=956
  > LOOT the Ancient Moonstone Seal.
  note: Keep killing satyrs until the seal drops.

step "TURN IN [Bashal'Aran] to Asterion." when quest 956 is active and item 5338 >= 1
  label: spf10_956_turnin
  goto "Darkshore" 44.17 36.30 radius=20 optional
  turnin 956

step "ACCEPT [Bashal'Aran] from Asterion. The Ancient Flame is at Ameth'Aran; destroy the seal on the southbound circuit." when quest 956 is completed and quest 957 is not completed and quest 957 is not active
  label: spf10_957_accept
  goto "Darkshore" 44.17 36.30 radius=20 optional
  accept 957

step "Complete Deep Ocean, Vast Sea" when (quest 982 is active)
  label: grouped_book0459
  goto "Darkshore" 38.3 28.8 radius=20 optional when quest 982 is active
  complete 982 objective="Silver Dawning's Lockbox" when quest 982 is active
  > LOOT Silver Dawning's Lockbox from the submerged wreck (38.3, 28.8)
  note: Circuit 4 | Northern wrecks, the coastal waterfall, bears, mushrooms, tower and beach turtles.
  goto "Darkshore" 39.6 27.5 radius=20 optional when quest 982 is active
  complete 982 objective="Mist Veil's Lockbox" when quest 982 is active
  > LOOT 1 Mist Veil's Lockbox from Mist Veil's Lockbox

step "TURN IN [Buzzbox 411] at the Buzzbox on the northern shore." when quest 1001 is active and item 5412 >= 3
  label: spf10_1001_turnin
  goto "Darkshore" 41.96 28.64 radius=20 optional
  turnin 1001

step "ACCEPT [Buzzbox 323] from the Buzzbox." when quest 1001 is completed and quest 1002 is not completed and quest 1002 is not active
  label: spf10_1002_accept
  goto "Darkshore" 41.96 28.64 radius=20 optional
  accept 1002

step "Cleansing of the Infected and nearby quests" when (quest 2138 is active) or (quest 4762 is active)
  label: grouped_book0461
  goto "Darkshore" 47.4 25.4 radius=20 optional when quest 2138 is active
  complete 2138 objective="Rabid Thistle Bear" when quest 2138 is active
  > KILL 20 Rabid Thistle Bear
  goto "Darkshore" 50.76 25.56 radius=20 optional when quest 4762 is active
  use 12350 when quest 4762 is active
  complete 4762 when quest 4762 is active
  > USE the Empty Sampling Tube in the pool beneath the waterfall by the northern road bridge (50.76, 25.56)
  note: Use the coastal waterfall below the bridge, not the cave waterfall farther inland.

step "KILL Moonstalkers and Moonstalker Runts for [Buzzbox 323]." when quest 1002 is active and item 5413 < 6
  label: spf10_1002_fangs
  goto "Darkshore" 48.40 31.00 radius=20 optional
  collect 5413 count=6 for=1002
  > LOOT 6 Moonstalker Fangs.
  note: Black tigers roam the hills around the bear area. Keep hunting until all 6 fangs drop.

step "TURN IN [Buzzbox 323] at the Buzzbox near the bridge." when quest 1002 is active and item 5413 >= 6
  label: spf10_1002_turnin
  goto "Darkshore" 51.28 24.58 radius=20 optional
  turnin 1002

step "ACCEPT [Buzzbox 525] from the Buzzbox." when quest 1002 is completed and quest 1003 is not completed and quest 1003 is not active
  label: spf10_1003_accept
  goto "Darkshore" 51.28 24.58 radius=20 optional
  accept 1003
  note: The Grizzled Thistle Bears for this are in the far south; hunt them on the southern circuit.

step "Enter the Cliffspring Falls cave for [Cave Mushrooms]." when quest 947 is active and quest 947 is not complete
  label: spf10_947_cave_enter
  goto "Darkshore" 54.93 33.32 radius=20
  note: The entrance is beside the upper falls. The Death Cap is upstairs inside the cave.

step "OBTAIN 5 Scaber Stalk for [Cave Mushrooms]." when quest 947 is active
  label: book0462
  goto "Darkshore" 55 33 radius=20 optional
  note: Collect both types of mushrooms in the cave near the upper Cliffspring Falls; proceed carefully and avoid unnecessary fights.
  complete 947 objective="Scaber Stalk"

step "OBTAIN 1 Death Cap for [Cave Mushrooms]." when quest 947 is active
  label: book0463
  goto "Darkshore" 55 33 radius=20 optional
  complete 947 objective="Death Cap"

step "Leave the Cliffspring Falls cave." when quest 947 is active and quest 947 is complete
  label: spf10_947_cave_exit
  goto "Darkshore" 54.93 33.32 radius=20

step "TURN IN [The Tower of Althalaxx] to Balthule Shadowstrike." when quest 965 is active
  label: book0464
  goto "Darkshore" 55.0 24.9 radius=20 optional
  turnin 965

step "ACCEPT [The Tower of Althalaxx] from Balthule Shadowstrike." when (quest 966 is not completed and quest 966 is not active) and quest 965 is completed
  label: book0465
  goto "Darkshore" 55.0 24.9 radius=20 optional
  accept 966

step "KILL Dark Strand Fanatic around (56.4, 26.5) until you have 4 Worn Parchment for [The Tower of Althalaxx]." when quest 966 is active
  label: book0466
  goto "Darkshore" 56.4 26.5 radius=20 optional
  complete 966 objective="Worn Parchment"

step "TURN IN [The Tower of Althalaxx] to Balthule Shadowstrike." when (quest 966 is active) and quest 966 is complete
  label: book0467
  goto "Darkshore" 55.0 24.9 radius=20 optional
  turnin 966

step "ACCEPT [The Tower of Althalaxx] from Balthule Shadowstrike. Carry to Delgren the Purifier (Ashenvale)." when (quest 967 is not completed and quest 967 is not active) and quest 966 is completed
  label: book0468
  goto "Darkshore" 55.0 24.9 radius=20 optional
  accept 967

step "ACCEPT [Gyromast's Retrieval] from Gelkak Gyromast on the northern point." when quest 2098 is not completed and quest 2098 is not active
  label: spf10_2098_accept
  goto "Darkshore" 56.65 13.48 radius=20 optional
  accept 2098

step "Collect the three pieces of Gelkak's Key." when quest 2098 is active and (item 7498 < 1 or item 7499 < 1 or item 7500 < 1)
  label: spf10_2098_keys
  goto "Darkshore" 54.76 17.34 radius=20 optional
  collect 7500 count=1 for=2098
  > KILL Raging Reef Crawlers and Encrusted Tide Crawlers and LOOT the Bottom of Gelkak's Key.
  goto "Darkshore" 54.95 12.16 radius=20 optional
  collect 7499 count=1 for=2098
  > KILL Greymist Tidehunters and Oracles underwater and LOOT the Middle of Gelkak's Key.
  goto "Darkshore" 60.55 12.03 radius=20 optional
  collect 7498 count=1 for=2098
  > KILL Giant Foreststriders and LOOT the Top of Gelkak's Key.
  note: Keep hunting each mob type until its key piece drops. Skip the follow-up, Gyromast's Revenge; it is an escort.

step "TURN IN [Gyromast's Retrieval] to Gelkak Gyromast." when quest 2098 is active and item 7498 >= 1 and item 7499 >= 1 and item 7500 >= 1
  label: spf10_2098_turnin
  goto "Darkshore" 56.65 13.48 radius=20 optional
  turnin 2098

step "ACCEPT [Beached Sea Turtle] from Beached Sea Turtle." when (quest 4727 is not completed and quest 4727 is not active) and quest 4681 is completed
  label: book0469
  goto "Darkshore" 53.0 18.0 radius=20 optional
  accept 4727

step "KILL Reef Crawler / Encrusted Tide Crawler around (47.4, 21.1) until you have 6 Fine Crab Chunks for [Fruit of the Sea]." when quest 1138 is active
  label: book0471
  goto "Darkshore" 47.4 21.1 radius=20 optional
  complete 1138 objective="Fine Crab Chunks"

step "ACCEPT [Beached Sea Turtle] from Beached Sea Turtle." when (quest 4725 is not completed and quest 4725 is not active) and quest 4681 is completed
  label: book0470
  goto "Darkshore" 44.1 20.6 radius=20 optional
  accept 4725

step "ACCEPT [Beached Sea Creature] from the carcass on the shore." when level >= 11 and quest 4681 is completed and quest 4723 is not active and quest 4723 is not completed
  label: spf10_4723_accept
  goto "Darkshore" 41.9 31.6 radius=20 optional
  accept 4723

step "TURN IN [The Cliffspring River] to Thundris Windweaver." when (quest 4762 is active) and quest 4762 is complete
  label: book0509
  goto "Darkshore" 37.3 40.1 radius=20 optional
  turnin 4762

step "ACCEPT [The Blackwood Corrupted] from Thundris Windweaver." when (quest 4763 is not completed and quest 4763 is not active) and quest 4762 is completed
  label: book0510
  goto "Darkshore" 37.3 40.1 radius=20 optional
  accept 4763

step "Fill the Empty Cleansing Bowl at the Auberdine moonwell." when quest 4763 is active and quest 4763 is not complete and item 12346 >= 1 and item 12347 < 1
  label: a10_blackwood_fill
  goto "Darkshore" 37.8 44.0 radius=20 optional
  use 12346
  collect 12347 count=1 for=4763
  > Use the Empty Cleansing Bowl in the moonwell.

step "TURN IN [Deep Ocean, Vast Sea] to Gorbold Steelhand." when (quest 982 is active) and quest 982 is complete
  label: book0477
  goto "Darkshore" 38.1 41.1 radius=20 optional
  turnin 982

step "TURN IN [Cleansing of the Infected] to Tharnariun Treetender." when (quest 2138 is active) and quest 2138 is complete
  label: book0479
  goto "Darkshore" 38.8 43.3 radius=20 optional
  turnin 2138

step "ACCEPT [Tharnariun's Hope] from Tharnariun Treetender." when (quest 2139 is not completed and quest 2139 is not active) and quest 2138 is completed
  label: book0480
  goto "Darkshore" 38.8 43.3 radius=20 optional
  accept 2139

step "TURN IN [Cave Mushrooms] to Barithras Moonshade." when (quest 947 is active) and quest 947 is complete
  label: book0481
  goto "Darkshore" 37.3 43.6 radius=20 optional
  turnin 947

step "ACCEPT [Onu] from Barithras Moonshade." when (quest 948 is not completed and quest 948 is not active) and quest 947 is completed
  label: book0482
  goto "Darkshore" 37.3 43.6 radius=20 optional
  accept 948

step "TURN IN [Fruit of the Sea] to Gubber Blump." when (quest 1138 is active) and quest 1138 is complete
  label: book0478
  goto "Darkshore" 36.0 44.8 radius=20 optional
  turnin 1138
  note: SKIP [The Family and the Fishing Pole]: requires Fishing.

step "TURN IN [Beached Sea Creature] to Gwennyth Bly'Leggonde." when quest 4723 is active
  label: spf10_4723_turnin
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 4723

step "TURN IN [Beached Sea Turtle] to Gwennyth Bly'Leggonde." when quest 4727 is active
  label: book0483
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 4727

step "TURN IN [Beached Sea Turtle] to Gwennyth Bly'Leggonde." when quest 4725 is active
  label: book0484
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 4725

step "DESTROY the seal at the Ancient Flame in Ameth'Aran for [Bashal'Aran]." when quest 957 is active and quest 957 is not complete
  label: spf10_957_flame
  goto "Darkshore" 42.37 61.79 radius=20 optional
  use 5338
  complete 957
  note: Use the Ancient Moonstone Seal at the Ancient Flame on your way south. The turn-in to Asterion comes on the northern circuit.

step "ACCEPT [Beached Sea Turtle] from the carcass on the shore." when level >= 11 and quest 4681 is completed and quest 4722 is not active and quest 4722 is not completed
  label: spf10_4722_accept
  goto "Darkshore" 37.1 62.2 radius=20 optional
  accept 4722

step "TURN IN [Grove of the Ancients] to Onu." when quest 952 is active
  label: spf10_952_turnin
  goto "Darkshore" 43.5 76.3 radius=20 optional
  note: Circuit 5 | Grove, Buzzbox, Master's Glaive, Remtravel, coastal remains and Murkdeep; return to Onu.
  turnin 952

step "TURN IN [Onu] to Onu." when quest 948 is active
  label: book0488
  goto "Darkshore" 43.5 76.1 radius=20 optional
  turnin 948
  note: SKIP [The Sleeper Has Awakened] if Kerlonian Evershade offers it nearby. It is an escort to Ashenvale.

step "ACCEPT [The Master's Glaive] from Onu." when (quest 944 is not completed and quest 944 is not active) and quest 948 is completed
  label: book0489
  goto "Darkshore" 43.5 76.1 radius=20 optional
  accept 944

step "KILL Grizzled Thistle Bears for [Buzzbox 525]." when quest 1003 is active and item 5414 < 4
  label: spf10_1003_scalps
  goto "Darkshore" 40.00 80.00 radius=20 optional
  collect 5414 count=4 for=1003
  > LOOT 4 Grizzled Scalps.
  note: Keep hunting until all 4 scalps drop.

step "TURN IN [Buzzbox 525] at the Buzzbox in the south." when quest 1003 is active and item 5414 >= 4
  label: spf10_1003_turnin
  goto "Darkshore" 41.40 80.56 radius=20 optional
  turnin 1003

step "KILL Moonstalker Sire / Moonstalker Matriarch around (37.6, 83.9) until you have 5 Fine Moonstalker Pelt for [A Lost Master]." when quest 986 is active
  label: book0503
  goto "Darkshore" 37.6 83.9 radius=20 optional
  complete 986 objective="Fine Moonstalker Pelt"

step "Enter the Master's Glaive and investigate the Twilight camp." when quest 944 is active and quest 944 is not complete
  label: book0495
  goto "Darkshore" 39.13 86.55 radius=20 optional when game is forever
  goto "Darkshore" 38.48 86.45 radius=20 optional when game is classic
  use 5251
  complete 944 objective=1
  note: Take the ramp down into the hollow. Walk into the camp until the exploration objective is credited.

step "Place the Scrying Bowl and TURN IN [The Master's Glaive] there." when quest 944 is active and quest 944 is complete
  label: book0496
  goto "Darkshore" 38.55 86.33 radius=20 optional
  use 5251
  note: Use the Phial of Scrying on clear ground near the altar, then interact with the bowl you placed.
  turnin 944

step "ACCEPT [The Twilight Camp] from Scrying Bowl." when (quest 949 is not completed and quest 949 is not active) and quest 944 is completed
  label: book0497
  goto "Darkshore" 38.55 86.33 radius=20 optional
  accept 949

step "TURN IN [The Twilight Camp] at Twilight Tome. Read the Twilight Tome." when quest 949 is active
  label: book0498
  goto "Darkshore" 38.5 86.1 radius=20 optional
  turnin 949

step "ACCEPT [Return to Onu] from Twilight Tome." when (quest 950 is not completed and quest 950 is not active) and quest 949 is completed
  label: book0499
  goto "Darkshore" 38.5 86.1 radius=20 optional
  accept 950

step "ACCEPT [It's All Fun and Games Until...] from Twilight Tome" when game is forever and quest 98042 is not completed and quest 98042 is not active and quest 949 is completed
  label: spf98042_accept
  goto "Darkshore" 38.54 86.05 radius=20 optional
  accept 98042

step "Recover the Peerless Eye from Twilight cultists" when game is forever and quest 98042 is active and quest 98042 is not complete
  label: spf98042_complete
  goto "Darkshore" 38.89 86.73 radius=20 optional
  complete 98042
  note: Kill Twilight Disciples and Thugs.

step "KILL Twilight Disciples and Twilight Thugs until the Book: The Powers Below drops." when level >= 10 and quest 968 is not completed and quest 968 is not active and item 5352 < 1
  label: spf10_968_drop
  goto "Darkshore" 38.5 86.7 radius=20 optional
  collect 5352 count=1 for=968

step "USE the Book: The Powers Below to accept [The Powers Below]." when quest 968 is not completed and quest 968 is not active and item 5352 >= 1
  label: spf10_968_accept
  use 5352
  accept 968
  note: Deliver the book to Gerrig Bonegrip in Ironforge in Chapter 15.
  note: SKIP [Therylune's Escape] unless you choose the escort; it can pull multiple packs.

step "Escort Therylune until the quest is complete." when quest 945 is active
  label: book0502a
  optional
  complete 945

step "TURN IN [The Absent Minded Prospector] to Prospector Remtravel." when quest 729 is active
  label: book0500
  goto "Darkshore" 35.7 83.5 radius=20 optional
  turnin 729
  note: SKIP [The Absent Minded Prospector] escort unless you choose the Gravelflint ambush route.

step "Escort Prospector Remtravel; protect him until the quest is complete." when quest 731 is active
  label: book0501a
  optional
  complete 731

step "ACCEPT [Beached Sea Creature] from Beached Sea Creature." when (quest 4733 is not completed and quest 4733 is not active) and quest 4681 is completed
  label: book0494
  goto "Darkshore" 31.3 87.4 radius=20 optional
  accept 4733

step "ACCEPT [Beached Sea Turtle] from Beached Sea Turtle." when (quest 4732 is not completed and quest 4732 is not active) and quest 4681 is completed
  label: book0493
  goto "Darkshore" 31.2 85.4 radius=20 optional
  accept 4732

step "ACCEPT [Beached Sea Turtle] from Beached Sea Turtle." when (quest 4731 is not completed and quest 4731 is not active) and quest 4681 is completed
  label: book0492
  goto "Darkshore" 31.6 83.5 radius=20 optional
  accept 4731

step "ACCEPT [Beached Sea Creature] from Beached Sea Creature." when (quest 4730 is not completed and quest 4730 is not active) and quest 4681 is completed
  label: book0491
  goto "Darkshore" 32.6 80.6 radius=20 optional
  accept 4730

step "KILL Murkdeep at the murloc camp on the southern shore." when quest 4740 is active and quest 4740 is not complete
  label: spf10_4740_kill
  goto "Darkshore" 36.51 76.59 radius=20 optional
  complete 4740
  note: Kill the Greymist Warriors and Hunters that run into the camp. Murkdeep appears after the waves. Wait at a distance from the camp between waves.

step "TURN IN [Return to Onu] to Onu." when quest 950 is active
  label: book0504
  goto "Darkshore" 43.5 76.1 radius=20 optional
  turnin 950

step "ACCEPT [Mathystra Relics] from Onu." when (quest 951 is not completed and quest 951 is not active) and quest 950 is completed
  label: book0505
  goto "Darkshore" 43.5 76.1 radius=20 optional
  accept 951

step "ACCEPT [Swelling Forces] from Arbal beside Onu." when game is forever and level >= 12 and quest 98013 is not active and quest 98013 is not completed and quest 950 is completed
  label: get98013
  goto "Darkshore" 43.6 76.3 radius=20 optional
  accept 98013
  note: Kill Stormscale naga while gathering Mathystra relics.

step "ACCEPT [Beached Sea Creature] from Beached Sea Creature." when (quest 4728 is not completed and quest 4728 is not active) and quest 4681 is completed
  label: book0490
  goto "Darkshore" 36.0 70.7 radius=20 optional
  note: Collect the remaining coastal carcass before returning to Auberdine.
  accept 4728

step "HEARTH Hearth to Auberdine."
  label: book0506
  goto "Darkshore" 37.71 43.39 radius=20

step "TURN IN [WANTED: Murkdeep!] to Sentinel Glynda Nal'Shea." when quest 4740 is active and quest 4740 is complete
  label: spf10_4740_turnin
  goto "Darkshore" 37.71 43.39 radius=20 optional
  turnin 4740

step "TURN IN [WANTED: Jai'vhanel] to Sentinel Glynda Nal'Shea." when game is forever and quest 98025 is active and item 281038 >= 1
  label: spf10_98025_turnin
  goto "Darkshore" 37.71 43.39 radius=20 optional
  turnin 98025

step "TURN IN [It's All Fun and Games Until...] to Thundris Windweaver" when game is forever and quest 98042 is active and quest 98042 is complete
  label: spf98042_turnin
  goto "Darkshore" 37.4 40.13 radius=20 optional
  turnin 98042

step "TURN IN [The Absent Minded Prospector] to Archaeologist Hollee." when (quest 731 is active) and quest 731 is complete
  label: book0507
  goto "Darkshore" 37.4 41.8 radius=20 optional
  note: Circuit 6 | Auberdine turn-ins; then northern Den Mother, Blackwood and relics before the south exit.
  turnin 731

step "ACCEPT [The Absent Minded Prospector] from Archaeologist Hollee. Carry the fossil to Darnassus (Chapter 13 detour)." when (quest 741 is not completed and quest 741 is not active) and quest 731 is completed
  label: book0508
  goto "Darkshore" 37.4 41.8 radius=20 optional
  accept 741

step "ACCEPT [Unrequited Love] from Archaeologist Hollee" when game is forever and level >= 18 and quest 98461 is not active and quest 98461 is not completed
  label: spf_full_98461_accept
  goto "Darkshore" 37.44 41.84 radius=20 optional
  accept 98461

step "TURN IN [Beached Sea Turtle] to Gwennyth Bly'Leggonde." when quest 4722 is active
  label: spf10_4722_turnin
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 4722

step "TURN IN [Beached Sea Creature] to Gwennyth Bly'Leggonde." when quest 4728 is active
  label: book0511
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 4728

step "TURN IN [Beached Sea Creature] to Gwennyth Bly'Leggonde." when quest 4730 is active
  label: book0512
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 4730

step "TURN IN [Beached Sea Turtle] to Gwennyth Bly'Leggonde." when quest 4731 is active
  label: book0513
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 4731

step "TURN IN [Beached Sea Turtle] to Gwennyth Bly'Leggonde." when quest 4732 is active
  label: book0514
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 4732

step "TURN IN [Beached Sea Creature] to Gwennyth Bly'Leggonde." when quest 4733 is active
  label: book0515
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 4733

step "ACCEPT [Holy Diver] from Gwennyth Bly'Leggonde." when game is forever and level >= 15 and quest 87760 is not active and quest 87760 is not completed and quest 4722 is completed and quest 4723 is completed and quest 4725 is completed and quest 4727 is completed and quest 4728 is completed and quest 4730 is completed and quest 4731 is completed and quest 4732 is completed and quest 4733 is completed
  label: get87760
  goto "Darkshore" 36.6 45.5 radius=20 optional
  accept 87760
  note: Hunt the Beastmistress on the next northern circuit.

step "TURN IN [A Lost Master] to Terenthis." when (quest 986 is active) and quest 986 is complete
  label: book0516
  goto "Darkshore" 39.3 43.4 radius=20 optional
  turnin 986

step "ACCEPT [A Lost Master] from Terenthis." when (quest 993 is not completed and quest 993 is not active) and quest 986 is completed
  label: book0517
  goto "Darkshore" 39.3 43.4 radius=20 optional
  accept 993

step "TURN IN [Bashal'Aran] to Asterion." when quest 957 is active and quest 957 is complete
  label: spf10_957_turnin
  goto "Darkshore" 44.17 36.30 radius=20 optional
  turnin 957

step "Tharnariun's Hope" when quest 2139 is active
  label: grouped_book0487
  goto "Darkshore" 51 37 radius=20 optional when quest 2139 is active
  complete 2139 objective="Den Mother" when quest 2139 is active
  > KILL Den Mother in the bear cave near (51, 37)
  note: Approach from the path near (52, 35), clear the cave carefully and pull one bear at a time.

step "Collect the three Blackwood food samples." when quest 4763 is active and quest 4763 is not complete and item 12347 >= 1
  label: a10_blackwood_samples
  goto "Darkshore" 52.4 33.4 radius=20 optional
  collect 12343 count=1 for=4763
  > LOOT the Blackwood Nut Sample.
  collect 12341 count=1 for=4763
  > LOOT the Blackwood Fruit Sample.
  collect 12342 count=1 for=4763
  > LOOT the Blackwood Grain Sample.
  note: Clear a safe path before looting the stores.

step "Summon Xabraxxis and recover the Talisman of Corruption." when quest 4763 is active and quest 4763 is not complete
  label: a10_blackwood_summon
  goto "Darkshore" 52.5 33.4 radius=20 optional
  use 12347
  complete 4763
  > Use the Filled Cleansing Bowl at the bonfire nearest the river after collecting all three samples. Kill Xabraxxis and click his Demon Bag on the ground.
  note: If the bowl is missing and the event cannot be completed, the reference advises retaking the quest for a fresh bowl.

step "Mathystra Relics and Swelling Forces" when (quest 951 is active and quest 951 is not complete) or (game is forever and quest 98013 is active and quest 98013 is not complete)
  label: book0519
  goto "Darkshore" 59.8 21.0 radius=20 optional when quest 951 is active
  complete 951 objective="Mathystra Relic" when quest 951 is active
  > LOOT 6 Mathystra Relics in the ruins.
  goto "Darkshore" 57.6 17.2 radius=20 optional when game is forever and quest 98013 is active
  complete 98013 objective=1 when game is forever and quest 98013 is active
  > KILL 12 Stormscale Myrmidons.
  goto "Darkshore" 58.5 18.3 radius=20 optional when game is forever and quest 98013 is active
  complete 98013 objective=2 when game is forever and quest 98013 is active
  > KILL 8 Stormscale Sorceresses.
  goto "Darkshore" 59.6 19.1 radius=20 optional when game is forever and quest 98013 is active
  complete 98013 objective=3 when game is forever and quest 98013 is active
  > KILL 6 Stormscale Warriors.
  note: Collect relics while hunting naga. Avoid Baron Marinous, an elite patrol.

step "Loot the Rod of Deep Dominion from a Stormscale Beastmistress." when game is forever and quest 87760 is active and quest 87760 is not complete
  label: do87760
  goto "Darkshore" 48.5 12.3 radius=20 optional
  complete 87760
  note: Search the northern shore and nearby shallows.

step "TURN IN [The Blackwood Corrupted] to Thundris Windweaver." when (quest 4763 is active) and quest 4763 is complete
  label: book0521
  goto "Darkshore" 37.3 40.1 radius=20 optional
  turnin 4763

step "TURN IN [Tharnariun's Hope] to Tharnariun Treetender." when (quest 2139 is active) and quest 2139 is complete
  label: book0520
  goto "Darkshore" 38.8 43.3 radius=20 optional
  turnin 2139

step "TURN IN [Holy Diver] to Gwennyth Bly'Leggonde." when game is forever and quest 87760 is active and quest 87760 is complete
  label: give87760
  goto "Darkshore" 36.6 45.5 radius=20 optional
  turnin 87760

step "GO TO Run south along the Darkshore road toward Ashenvale (44.0, 76.0)."
  label: book0522
  goto "Darkshore" 44.0 76.0 radius=20
  note: Circuit 7 | Southbound road, turn in to Onu and Volcor, continue to Ashenvale.

step "TURN IN [Mathystra Relics] to Onu." when (quest 951 is active) and quest 951 is complete
  label: book0523
  goto "Darkshore" 43.5 76.1 radius=20 optional
  turnin 951

step "TURN IN [Swelling Forces] to Arbal." when game is forever and quest 98013 is active and quest 98013 is complete
  label: give98013
  goto "Darkshore" 43.6 76.3 radius=20 optional
  turnin 98013

step "TURN IN [A Lost Master] to Volcor." when quest 993 is active
  label: book0524
  goto "Darkshore" 45.0 85.3 radius=20 optional
  turnin 993

step "ACCEPT [Escape Through Force] from Volcor." when quest 993 is completed and quest 994 is not completed and quest 994 is not active
  label: spf10_994_accept
  optional
  goto "Darkshore" 45.01 85.30 radius=20 optional
  accept 994
  note: Short escort. Let Volcor get hit first so he stops to fight. The turn-in is Terenthis in Auberdine on a later trip through town.

step "Escort Volcor to the road." when quest 994 is active and quest 994 is not complete
  label: spf10_994_escort
  optional
  goto "Darkshore" 41.95 81.80 radius=20 optional
  complete 994
]])
