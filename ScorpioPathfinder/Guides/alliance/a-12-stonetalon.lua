ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1413 "The Barrens"
  quest 1056 "Journey to Stonetalon Peak"
  quest 1094 "Further Instructions"
  quest 79974 "Wet Job"
  quest 79980 "Scramble"
  quest 79192 "Stepping Stones"
  quest 79008 "... and that note you found"
  quest 86574 "Stonetalon Supply Run"
  quest 1092 "Gerenzo's Orders"
  quest 1090 "Gerenzo's Orders"
  quest 1082 "Update for Sentinel Thenysil"
  quest 1080 "Covert Ops - Beta"
  quest 1079 "Covert Ops - Alpha"
  quest 1134 "Pridewings of Stonetalon"
  quest 1085 "On Guard in Stonetalon"
  quest 1070 "On Guard in Stonetalon"
  zone 1440 "Ashenvale"
  zone 1442 "Stonetalon Mountains"
  quest 1071 "A Gnome's Respite"
  quest 1072 "An Old Colleague"
  quest 1075 "A Scroll from Mauren"
  quest 1093 "Super Reaper 6000"
  item 277917 "Stonetalon Supply Bundle"
  item 277915 "Stonetalon Supply Satchel"

guide a-12-stonetalon
title: Chapter 12: Stonetalon Mountains (24-25)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 24-25
version: 11
next: a-13-menethil

step "Follow Talondeep Path into Stonetalon Mountains." when zone is "Ashenvale"
  label: cp06_talondeep_enter
  enter "Stonetalon Mountains"

step "GO TO Leave the Talondeep Path on the Stonetalon side (78.0, 42.0). [approximate]"
  label: book0583
  goto "Stonetalon Mountains" 78.0 42.0 radius=20
  note: Circuit 1 | Enter Stonetalon and collect the camp quests.

step "Take the road from Stonetalon into the Barrens." when game is forever and quest 79008 is active
  label: spf12_bag_barrens_entry
  enter "The Barrens"
  note: Follow the road southeast through the Greatwood Vale. Avoid Horde settlements and guards.

step "TURN IN [... and that note you found] at the Burned-Out Remains and Nailed Plank." when game is forever and quest 79008 is active
  label: spf12_79008_turnin
  goto "The Barrens" 46.4 73.9 radius=10 optional
  note: Head south to the burned tower. Give the Crossroads and Camp Taurajo a wide berth.
  turnin 79008

step "ACCEPT [Stepping Stones] from the Nailed Plank." when game is forever and quest 79008 is completed and quest 79192 is not active and quest 79192 is not completed
  label: spf12_79192_accept
  goto "The Barrens" 46.4 73.9 radius=10 optional
  accept 79192

step "Take the uphill trail northeast of Sun Rock Retreat." when game is forever and quest 79192 is active
  label: spf12_bag_camp_trail
  goto "Stonetalon Mountains" 50.9 52.3 radius=20
  note: Return northwest via the Barrens road and skirt Sun Rock Retreat. Follow the trail west to the abandoned camp.

step "TURN IN [Stepping Stones] at Pocket Litter." when game is forever and quest 79192 is active
  label: spf12_79192_turnin
  goto "Stonetalon Mountains" 40.8 52.6 radius=10 optional
  note: Click the objects on the crate.
  turnin 79192

step "ACCEPT [Scramble] from Pocket Litter." when game is forever and quest 79192 is completed and quest 79980 is not active and quest 79980 is not completed
  label: spf12_79980_accept
  goto "Stonetalon Mountains" 40.8 52.6 radius=10 optional
  accept 79980

step "TURN IN [Scramble] at the Mound of Dirt." when game is forever and quest 79980 is active
  label: spf12_79980_turnin
  goto "Stonetalon Mountains" 39.6 49.9 radius=10 optional
  note: Climb north of camp and jump onto the dirt ledge. Watch the drop.
  turnin 79980

step "ACCEPT [Wet Job] from the Mound of Dirt." when game is forever and quest 79980 is completed and quest 79974 is not active and quest 79974 is not completed
  label: spf12_79974_accept
  goto "Stonetalon Mountains" 39.6 49.9 radius=10 optional
  note: Carry this to Stonewrought Dam on the Chapter 14 Menethil visit. Retrace the camp trail before continuing to Kaela.
  accept 79974

step "Retrace the camp trail east. Keep clear of Sun Rock Retreat." when game is forever and quest 79974 is active
  label: bagBack12
  goto "Stonetalon Mountains" 50.9 52.3 radius=20

step "TURN IN [On Guard in Stonetalon] to Kaela Shadowspear." when quest 1070 is active
  label: book0584
  goto "Stonetalon Mountains" 59.9 66.8 radius=20 optional
  turnin 1070

step "ACCEPT [On Guard in Stonetalon] from Kaela Shadowspear." when quest 1085 is not completed and quest 1085 is not active and quest 1070 is completed
  label: book0585
  goto "Stonetalon Mountains" 59.9 66.8 radius=20 optional
  accept 1085

step "TURN IN [On Guard in Stonetalon] to Gaxim Rustfizzle." when quest 1085 is active
  label: book0586
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  turnin 1085

step "ACCEPT [A Gnome's Respite] from Gaxim Rustfizzle." when (quest 1071 is not completed and quest 1071 is not active) and quest 1085 is completed
  label: book0587
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  accept 1071

step "ACCEPT [Covert Ops - Alpha] from Gaxim Rustfizzle." when quest 1074 is completed and quest 1077 is completed and quest 1079 is not completed and quest 1079 is not active
  label: book0588
  optional
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  note: Unavailable on the normal first visit: complete the Ironforge and Stormwind delivery branches in Chapter 15 and return later.
  accept 1079

step "ACCEPT [Covert Ops - Beta] from Gaxim Rustfizzle." when quest 1074 is completed and quest 1077 is completed and quest 1080 is not completed and quest 1080 is not active
  label: book0589
  optional
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  note: Unavailable on the normal first visit: complete the Ironforge and Stormwind delivery branches in Chapter 15 and return later.
  accept 1080

step "ACCEPT [Super Reaper 6000] from Ziz Fizziks." when quest 1093 is not completed and quest 1093 is not active
  label: book0590
  goto "Stonetalon Mountains" 59.0 62.6 radius=20 optional
  accept 1093

step "Venture Co. hunting and Super Reaper blueprints" when quest 1071 is active or quest 1093 is active
  label: grouped_book0592
  goto "Stonetalon Mountains" 68.2 53.9 radius=20 optional when quest 1071 is active
  complete 1071 objective=1 when quest 1071 is active
  > KILL 10 Venture Co. Loggers
  complete 1071 objective=2 when quest 1071 is active
  > KILL 10 Venture Co. Deforesters
  goto "Stonetalon Mountains" 72.1 53.0 radius=20 optional when quest 1093 is active
  complete 1093 when quest 1093 is active
  > Collect 1 Super Reaper 6000 Blueprints from Venture Co. Operators
  note: Complete compatible objectives together as you encounter the creatures in Windshear Crag.
  note: SKIP [Gerenzo's Orders] from Piznik inside Windshear Mine. Elite defense with successive waves; do not enter solely for this quest.

step "LOOT Venture Co. Engineering Plans from the crate west of the lumber mill (Forever 66, 53) for [Covert Ops - Alpha]." when quest 1079 is active
  label: book0594
  optional
  goto "Stonetalon Mountains" 66 53 radius=20 optional
  note: Open the provided Covert Ops Pack; use the explosives on the wagon only if needed to distract guards. In Classic, check the original mill location (66.1, 51.3).
  complete 1079

step "LOOT 1 Venture Co. Letters from Venture Co. Documents around (74.5, 59.3) for [Covert Ops - Beta]." when quest 1080 is active
  label: book0596
  optional
  goto "Stonetalon Mountains" 74.5 59.3 radius=20 optional
  note: Open the provided Covert Ops Pack and use the corresponding explosives to distract the guards if needed. The letters are outside the mine entrance; do not enter the cave just for this objective.
  complete 1080

step "DEFEND Piznik while he mines the mysterious ore, then take the ore, for [Gerenzo's Orders] (71.9, 60.0)." when quest 1090 is active
  label: book0597
  optional
  goto "Stonetalon Mountains" 71.9 60.0 radius=20 optional
  note: Stay with Piznik until mining is complete; if the event is unsafe, abandon and skip the remaining Gerenzo steps.
  complete 1090

step "TURN IN [Gerenzo's Orders] to Piznik." when ((quest 1090 is active) and quest 1090 is complete) and quest 1090 is complete
  label: book0598
  optional
  goto "Stonetalon Mountains" 71.9 60.0 radius=20 optional
  turnin 1090

step "ACCEPT [Gerenzo's Orders] from Piznik." when (quest 1092 is not completed and quest 1092 is not active) and quest 1090 is completed
  label: book0599
  optional
  goto "Stonetalon Mountains" 71.9 60.0 radius=20 optional
  accept 1092

step "TURN IN [Gerenzo's Orders] to Ziz Fizziks." when (quest 1092 is active) and quest 1092 is complete
  label: book0601
  optional
  goto "Stonetalon Mountains" 59.0 62.6 radius=20 optional
  note: Circuit 3 | Turn in at Ziz and Gaxim, then collect Pridewing sacs on the way back.
  turnin 1092

step "TURN IN [Super Reaper 6000] to Ziz Fizziks." when (quest 1093 is active) and quest 1093 is complete
  label: book0602
  goto "Stonetalon Mountains" 59.0 62.6 radius=20 optional
  turnin 1093

step "ACCEPT [Further Instructions] from Ziz Fizziks." when level >= 16 and quest 1093 is completed and quest 1094 is not active and quest 1094 is not completed
  label: spf16_a1094
  goto "Stonetalon Mountains" 58.99 62.59 radius=20 optional
  accept 1094
  note: Carry Ziz’s letter to Ratchet when the Ashenvale route reaches the Barrens border.

step "TURN IN [A Gnome's Respite] to Gaxim Rustfizzle." when (quest 1071 is active) and quest 1071 is complete
  label: book0603
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  note: Complete A Gnome's Respite to unlock the two city errands. Return after the city branches to continue Covert Ops.
  turnin 1071

step "TURN IN [Covert Ops - Alpha] to Gaxim Rustfizzle." when (quest 1079 is active) and quest 1079 is complete
  label: book0604
  optional
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  turnin 1079

step "TURN IN [Covert Ops - Beta] to Gaxim Rustfizzle." when (quest 1080 is active) and quest 1080 is complete
  label: book0605
  optional
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  turnin 1080

step "ACCEPT [A Scroll from Mauren] from Gaxim Rustfizzle. Carry to Collin Mauren (Stormwind)." when (quest 1075 is not completed and quest 1075 is not active) and quest 1071 is completed
  label: book0606
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  accept 1075

step "ACCEPT [An Old Colleague] from Gaxim Rustfizzle. Carry to Lomac Gearstrip (Ironforge)." when (quest 1072 is not completed and quest 1072 is not active) and quest 1071 is completed
  label: book0607
  goto "Stonetalon Mountains" 59.5 67.1 radius=20 optional
  accept 1072

step "ACCEPT [Update for Sentinel Thenysil] from Kaela Shadowspear. Carry to Sentinel Thenysil (Astranaar)." when quest 1083 is completed and quest 1084 is completed and quest 1082 is not completed and quest 1082 is not active
  label: book0608
  optional
  goto "Stonetalon Mountains" 59.9 66.8 radius=20 optional
  note: This requires Kaela's Update, then Enraged Spirits and Wounded Ancients, after both Covert Ops quests. Defer this until a later Stonetalon visit unless already unlocked.
  accept 1082

step "ACCEPT [Stonetalon Supply Run] from Night Elf Courier" when (game is forever and quest 86574 is not active and quest 86574 is not completed) and level >= 20
  label: spf_full_86574_accept
  goto "Stonetalon Mountains" 48.7 39.9 radius=20 optional
  accept 86574
  note: Kill Pridewings for both bundles and venom sacs. Keep the supply satchel for Innkeeper Faralia at Stonetalon Peak.

step "Pridewing venom sacs and courier supplies" when quest 1134 is active or (game is forever and quest 86574 is active)
  label: book0600
  goto "Stonetalon Mountains" 49.0 40.3 radius=20 optional
  complete 1134 when quest 1134 is active
  > Collect 12 Pridewing Venom Sacs
  collect 277917 count=6 for=86574 when game is forever and quest 86574 is active
  > Collect 6 Stonetalon Supply Bundles when the Forever quest is active
  note: Start beside the courier and work along the road. Avoid Sorrow Wing, the rare elite wyvern. Keep the supply satchel.

step "GO TO Follow the road north to Stonetalon Peak."
  label: cp30_peak_approach
  goto "Stonetalon Mountains" 37.0 9.0 radius=20
  note: Stay on the road north and avoid Sorrow Wing.

step "TAKE FP Stonetalon Peak."
  label: cp30_peak_fp
  goto "Stonetalon Mountains" 36.4 7.2 radius=20 optional
  taxi "Stonetalon Peak"

step "TURN IN [Stonetalon Supply Run] to Innkeeper Faralia." when game is forever and quest 86574 is active and quest 86574 is complete
  label: cp30_peak_supply
  goto "Stonetalon Mountains" 35.79 5.73 radius=20 optional
  turnin 86574

step "TURN IN [Journey to Stonetalon Peak] to Keeper Albagorm." when quest 1056 is active
  label: cp30_peak_journey
  goto "Stonetalon Mountains" 37.10 8.10 radius=20 optional
  turnin 1056

step "FLY Stonetalon Peak to Astranaar."
  label: cp30_peak_fly
  goto "Stonetalon Mountains" 36.4 7.2 radius=20 optional
  fly "Astranaar"
]])
