ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 145 "Messenger to Darkshire"
  quest 97926 "Making Do"
  item 1962 "Glowing Shadowhide Pendant"
  quest 178 "Theocritus' Retrieval"
  quest 1078 "Retrieval for Mauren"
  quest 347 "Rethban Ore"
  quest 345 "Ink Supplies"
  quest 344 "Brother Paxton"
  quest 343 "Speaking of Fortitude"
  quest 94 "A Watchful Eye"
  quest 98423 "The Treaty of Understanding"
  quest 98824 "Prehistoric Prism"
  item 2458 "Elixir of Minor Fortitude"
  item 2455 "Minor Mana Potion"
  quest 98219 "The Shamed Lieutenant"
  quest 98191 "A Friend of the Family"
  quest 93963 "Exploring the Alliance"
  quest 2041 "Speak with Shoni"
  quest 1274 "The Missing Diplomat"
  quest 1243 "The Missing Diplomat"
  quest 1242 "The Missing Diplomat"
  quest 1241 "The Missing Diplomat"
  quest 968 "The Powers Below"
  quest 1077 "Special Delivery for Gaxim"
  quest 1076 "Devils in Westfall"
  quest 1074 "Ineptitude + Chemicals = Fun"
  quest 1073 "Ineptitude + Chemicals = Fun"
  quest 98386 "Alther's Mill"
  quest 98387 "Blackrock Blockade"
  zone 1455 "Ironforge"
  zone 1433 "Redridge Mountains"
  zone 1453 "Stormwind City"
  zone 1437 "Wetlands"
  zone 1436 "Westfall"
  quest 20 "Blackrock Menace"
  quest 34 "An Unwelcome Guest"
  quest 91 "Solomon's Law"
  quest 126 "Howling in the Hills"
  quest 127 "Selling Fish"
  quest 128 "Blackrock Bounty"
  quest 150 "Murloc Poachers"
  quest 180 "Wanted: Lieutenant Fangore"
  quest 1072 "An Old Colleague"
  quest 1075 "A Scroll from Mauren"
  quest 98190 "A Friend of the Family"
  quest 97914 "Expanding Horizons"

guide a-15-redridge
title: Chapter 15: Ironforge & Stormwind to Redridge, Visit 2 (26-28)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 26-28
version: 14
next: a-16-duskwood

step "FLY Menethil Harbor  to  Ironforge (Wetlands 9.5, 59.7)."
  label: book0681
  goto "Wetlands" 9.5 59.7 radius=20 optional
  note: Circuit 1 | Ironforge and Stormwind deliveries, optional Stonetalon prerequisites.
  fly "Ironforge"

step "TURN IN [An Old Colleague] to Lomac Gearstrip." when quest 1072 is active
  label: book0682
  goto "Ironforge" 72.1 51.9 radius=20 optional
  turnin 1072

step "ACCEPT [Ineptitude + Chemicals = Fun] from Lomac Gearstrip. [OPTIONAL: Stonetalon follow-up]" when (quest 1073 is not completed and quest 1073 is not active) and quest 1072 is completed
  label: book0682a
  optional
  goto "Ironforge" 72.1 51.9 radius=20 optional
  accept 1073

step "OBTAIN 4 Minor Mana Potions and 2 Elixirs of Minor Fortitude via alchemy or the Auction House if reasonably available. [OPTIONAL]" when quest 1073 is active and quest 1073 is not complete
  label: book0682b
  optional
  collect 2455 count=4 for=1073
  > Obtain 4 Minor Mana Potions.
  collect 2458 count=2 for=1073
  > Obtain 2 Elixirs of Minor Fortitude.
  note: If you already have the supplies, turn them in to Lomac. Otherwise, buy or make them if convenient, or choose Next to keep the quest for later.

step "TURN IN [Ineptitude + Chemicals = Fun] to Lomac Gearstrip with the required potions. [OPTIONAL]" when (quest 1073 is active) and quest 1073 is complete
  label: book0682c
  optional
  goto "Ironforge" 72.1 51.9 radius=20 optional
  turnin 1073

step "ACCEPT [Ineptitude + Chemicals = Fun] from Lomac Gearstrip and carry NG-5 to Gaxim in Stonetalon on a later visit. [OPTIONAL]" when (quest 1074 is not completed and quest 1074 is not active) and quest 1073 is completed
  label: book0682d
  optional
  goto "Ironforge" 72.1 51.9 radius=20 optional
  accept 1074

step "Use the Treaty of Understanding from the vault to start its delivery." when game is forever and level >= 9 and item 281030 >= 1 and quest 98423 is not active and quest 98423 is not completed
  label: spf15_treaty_use
  use 281030
  accept 98423
  note: This applies if you brought a treaty from the Hall of Thanes.

step "TURN IN [The Treaty of Understanding] to King Magni Bronzebeard." when game is forever and quest 98423 is active
  label: spf15_treaty_magni
  goto "Ironforge" 39.1 56.0 radius=20 optional
  turnin 98423

step "TURN IN [Prehistoric Prism] to High Explorer Magellas." when game is forever and quest 98824 is complete and quest 98824 is active
  label: spf15_prism_magellas
  goto "Ironforge" 69.93 18.53 radius=20 optional
  turnin 98824
  note: Enter the Hall of Explorers at the northeast side of Ironforge.

step "TURN IN [The Powers Below] to Gerrig Bonegrip in the Forlorn Cavern." when quest 968 is active
  label: spf15_968_turnin
  goto "Ironforge" 50.8 5.6 radius=20 optional
  turnin 968

step "ACCEPT [Speak with Shoni] from Gnoarn." when zone is "Ironforge" and level >= 15 and quest 2041 is not active and quest 2041 is not completed
  label: a15_shoni_pick
  goto "Ironforge" 69.17 50.56 radius=20 optional
  accept 2041

step "TAKE TRAM Deeprun Tram to Stormwind (Ironforge 76.5, 51.2)."
  label: book0684
  goto "Ironforge" 76.5 51.2 radius=20

step "Leave the Deeprun Tram in Stormwind."
  label: tram15
  enter "Stormwind City"

step "TURN IN [Speak with Shoni] to Shoni the Shilent." when quest 2041 is active
  label: a15_shoni_turn
  goto "Stormwind City" 62.64 34.12 radius=20 optional when game is forever
  goto "Stormwind City" 55.5 12.5 radius=20 optional when game is classic
  turnin 2041
  note: SKIP [Underground Assault]. Shoni sends you into the Deadmines dungeon.

step "TURN IN [A Friend of the Family] to Highlord Bolvar Fordragon" when game is forever and quest 98190 is active
  label: foreverFamilyTurn
  goto "Stormwind City" 80.2 38.4 radius=20 optional
  turnin 98190

step "ACCEPT [A Friend of the Family] from Highlord Bolvar Fordragon." when game is forever and quest 98190 is completed and level >= 20 and quest 98191 is not active and quest 98191 is not completed
  label: a15_statuette_grayson
  goto "Stormwind City" 80.2 38.35 radius=20 optional
  accept 98191

step "TURN IN [Exploring the Alliance] to Highlord Bolvar Fordragon." when game is forever and quest 93963 is complete and quest 93963 is active
  label: a15_alliance_return
  goto "Stormwind City" 80.2 38.35 radius=20 optional
  turnin 93963

step "TURN IN [A Scroll from Mauren] to Collin Mauren." when quest 1075 is active
  label: book0685
  goto "Stormwind City" 43.1 80.4 radius=20 optional when game is classic
  goto "Stormwind City" 53.1 86.7 radius=20 optional when game is forever
  turnin 1075

step "ACCEPT [Devils in Westfall] from Collin Mauren. [OPTIONAL  -  Dust Devils roam central Westfall; only if you will pass through Westfall]" when (quest 1076 is not completed and quest 1076 is not active) and quest 1075 is completed
  label: book0686
  optional
  goto "Stormwind City" 43.1 80.4 radius=20 optional when game is classic
  goto "Stormwind City" 53.1 86.7 radius=20 optional when game is forever
  note: This is required for the later Covert Ops chain. Prefer the scheduled Moonbrook trip in Chapter 16, which now includes a recovery hunt. The separate flight below is only a fallback if you want to finish it now.
  accept 1076

step "ACCEPT [Retrieval for Mauren] from Collin Mauren." when level >= 17 and quest 1078 is not active and quest 1078 is not completed
  label: spf16_a1078
  goto "Stormwind City" 53.03 86.65 radius=20 optional when game is forever
  goto "Stormwind City" 43.1 80.4 radius=20 optional when game is classic
  accept 1078
  note: Keep this for the Charred Vale basilisk hunt.

step "FLY Stormwind to Sentinel Hill. [OPTIONAL: if doing Devils in Westfall now]" when quest 1076 is active and quest 1076 is not complete
  label: book0686a
  optional
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 70.8 72.5 radius=20 optional when game is forever
  fly "Sentinel Hill"

step "KILL Dust Devils for one Dust Devil Debris, searching the fields around Alexston Farmstead in western Westfall. [OPTIONAL]" when quest 1076 is active
  label: book0686b
  optional
  goto "Westfall" 36 53 radius=20 optional
  complete 1076

step "FLY Sentinel Hill to Stormwind before continuing." when zone is "Westfall"
  label: book0686c
  goto "Westfall" 56.6 52.6 radius=20 optional
  fly "Stormwind"

step "TURN IN [Devils in Westfall] to Collin Mauren. [OPTIONAL]" when (quest 1076 is active) and quest 1076 is complete
  label: book0686d
  optional
  goto "Stormwind City" 43.1 80.4 radius=20 optional when game is classic
  goto "Stormwind City" 53.1 86.7 radius=20 optional when game is forever
  turnin 1076

step "ACCEPT [Special Delivery for Gaxim] from Collin Mauren; save the Scroll of Messaging for Gaxim in Stonetalon. [OPTIONAL]" when (quest 1077 is not completed and quest 1077 is not active) and quest 1076 is completed
  label: book0686e
  optional
  goto "Stormwind City" 43.1 80.4 radius=20 optional when game is classic
  goto "Stormwind City" 53.1 86.7 radius=20 optional when game is forever
  accept 1077

step "TURN IN [Expanding Horizons] to Baros Alexston in Stormwind." when game is forever and quest 97914 is active
  label: spf15_97914_turnin
  goto "Stormwind City" 57.7 47.9 radius=20 optional
  turnin 97914
  note: Carried from Darkshore (Chapter 10). Accept the follow-up now; the Chapter 20 pickup remains a recovery option.

step "ACCEPT [Making Do] from Baros Alexston." when (game is forever and quest 97914 is completed and quest 97926 is not completed and quest 97926 is not active) and level >= 13
  label: cp08_making_do
  goto "Stormwind City" 57.7 47.9 radius=20 optional
  accept 97926
  note: Baros's supplies go back to Thundris Windweaver in Auberdine, where the Stormwind Harbor boat lands.

step "TURN IN [A Friend of the Family] to Lord Grayson Shadowbreaker." when game is forever and zone is "Stormwind City" and quest 98191 is active
  label: a15_statuette_turn
  goto "Stormwind City" 48.43 50.22 radius=20 optional
  turnin 98191

step "ACCEPT [The Shamed Lieutenant] from Lord Grayson Shadowbreaker." when game is forever and quest 98191 is completed and level >= 20 and quest 98219 is not active and quest 98219 is not completed
  label: a15_orinelle_pick
  goto "Stormwind City" 48.43 50.22 radius=20 optional
  accept 98219

step "ACCEPT [Speaking of Fortitude] from Brother Kristoff." when level >= 20 and quest 343 is not active and quest 343 is not completed
  label: spf16_a343
  goto "Stormwind City" 55.05 54.14 radius=20 optional when game is forever
  goto "Stormwind City" 45.7 38.4 radius=20 optional when game is classic
  accept 343

step "ACCEPT [The Missing Diplomat] from Thomas." when zone is "Stormwind City" and level >= 28 and quest 1274 is not active and quest 1274 is not completed
  label: a15_d1274a
  goto "Stormwind City" 49.64 44.47 radius=20 optional when game is forever
  goto "Stormwind City" 38.7 25.9 radius=20 optional when game is classic
  accept 1274
  note: Thomas walks inside the Cathedral of Light.

step "TURN IN [The Missing Diplomat] to Bishop DeLavey." when zone is "Stormwind City" and quest 1274 is active
  label: a15_d1274t
  goto "Stormwind City" 80.25 44.09 radius=20 optional when game is forever
  goto "Stormwind City" 78.3 25.4 radius=20 optional when game is classic
  turnin 1274

step "ACCEPT [The Missing Diplomat] from Bishop DeLavey." when zone is "Stormwind City" and level >= 28 and quest 1274 is completed and quest 1241 is not active and quest 1241 is not completed
  label: a15_d1241a
  goto "Stormwind City" 80.25 44.09 radius=20 optional when game is forever
  goto "Stormwind City" 78.3 25.4 radius=20 optional when game is classic
  accept 1241

step "TURN IN [Speaking of Fortitude] to Milton Sheaf." when quest 343 is active
  label: spf16_t343
  goto "Stormwind City" 77.06 30.23 radius=20 optional when game is forever
  goto "Stormwind City" 74.2 7.5 radius=20 optional when game is classic
  turnin 343

step "ACCEPT [Brother Paxton] from Milton Sheaf." when level >= 20 and quest 343 is completed and quest 344 is not active and quest 344 is not completed
  label: spf16_a344
  goto "Stormwind City" 77.06 30.23 radius=20 optional when game is forever
  goto "Stormwind City" 74.2 7.5 radius=20 optional when game is classic
  accept 344

step "TURN IN [The Missing Diplomat] to Jorgen." when zone is "Stormwind City" and quest 1241 is active
  label: a15_d1241t
  goto "Stormwind City" 76.28 85.14 radius=20 optional when game is forever
  goto "Stormwind City" 73.2 78.4 radius=20 optional when game is classic
  turnin 1241

step "ACCEPT [The Missing Diplomat] from Jorgen." when zone is "Stormwind City" and level >= 28 and quest 1241 is completed and quest 1242 is not active and quest 1242 is not completed
  label: a15_d1242a
  goto "Stormwind City" 76.28 85.14 radius=20 optional when game is forever
  goto "Stormwind City" 73.2 78.4 radius=20 optional when game is classic
  accept 1242

step "TURN IN [The Missing Diplomat] to Elling Trias." when zone is "Stormwind City" and quest 1242 is active
  label: a15_d1242t
  goto "Stormwind City" 66.04 74.09 radius=20 optional when game is forever
  goto "Stormwind City" 59.9 64.2 radius=20 optional when game is classic
  turnin 1242

step "ACCEPT [The Missing Diplomat] from Elling Trias." when zone is "Stormwind City" and level >= 28 and quest 1242 is completed and quest 1243 is not active and quest 1243 is not completed
  label: a15_d1243a
  goto "Stormwind City" 66.04 74.09 radius=20 optional when game is forever
  goto "Stormwind City" 59.9 64.2 radius=20 optional when game is classic
  accept 1243

step "Leave Stormwind through the main gate for the Elwynn road." when zone is "Stormwind City" and (quest 344 is active or level >= 20 and quest 94 is not active and quest 94 is not completed)
  label: spf16_azora_road
  enter "Elwynn Forest"
  note: Follow the road to Goldshire. The north fork leads to Northshire Abbey.

step "TURN IN [Brother Paxton] to Brother Paxton." when zone is "Elwynn Forest" and quest 344 is active
  label: spf16_t344
  goto "Elwynn Forest" 49.61 40.41 radius=20 optional
  turnin 344
  note: Take the stairs inside the abbey to Brother Paxton.

step "ACCEPT [Ink Supplies] from Brother Paxton." when zone is "Elwynn Forest" and level >= 20 and quest 344 is completed and quest 345 is not active and quest 345 is not completed
  label: spf16_a345
  goto "Elwynn Forest" 49.61 40.41 radius=20 optional
  accept 345

step "Return to Goldshire and follow the east road to the Tower of Azora."
  label: spf16_azora_cross
  requires: spf16_azora_road
  goto "Elwynn Forest" 64.8 69.2 radius=20
  note: Use the tower stairs to reach Theocritus.

step "ACCEPT [A Watchful Eye] from Theocritus." when zone is "Elwynn Forest" and level >= 20 and quest 94 is not active and quest 94 is not completed
  label: spf16_a94
  goto "Elwynn Forest" 65.23 69.71 radius=20 optional
  accept 94

step "Follow the eastern road from the tower through Three Corners."
  label: spf16_azora_redridge
  requires: spf16_azora_road
  waypoint "Elwynn Forest" 84.6 69.4 radius=20
  enter "Redridge Mountains"

step "FLY Stormwind  to  Lakeshire (Stormwind City 66.3, 62.1)." when zone is "Stormwind City"
  label: book0687
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 70.8 72.5 radius=20 optional when game is forever
  fly "Lakeshire"

step "ACCEPT [Blackrock Bounty] from Guard Howe." when quest 128 is not completed and quest 128 is not active
  label: book0695
  goto "Redridge Mountains" 31.5 57.9 radius=20 optional when game is classic
  goto "Redridge Mountains" 26.4 57.9 radius=20 optional when game is forever
  accept 128

step "ACCEPT [Blackrock Menace] from Marshal Marris." when quest 20 is not completed and quest 20 is not active
  label: book0689
  goto "Redridge Mountains" 33.5 49.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 28.4 49.0 radius=20 optional when game is forever
  accept 20

step "ACCEPT [Blackrock Blockade] from Marshal Marris." when game is forever and level >= 18 and quest 98387 is not completed and quest 98387 is not active
  label: forever98387accept
  goto "Redridge Mountains" 28.42 48.97 radius=20 optional
  accept 98387

step "ACCEPT [Alther's Mill] from Foreman Oslow." when game is forever and level >= 15 and quest 89 is completed and quest 98386 is not completed and quest 98386 is not active
  label: forever98386accept
  goto "Redridge Mountains" 27.05 48.66 radius=20 optional
  accept 98386

step "TURN IN [Ink Supplies] to Foreman Oslow." when quest 345 is active
  label: spf16_t345
  goto "Redridge Mountains" 27.05 48.66 radius=20 optional
  turnin 345

step "ACCEPT [Rethban Ore] from Foreman Oslow." when level >= 20 and quest 345 is completed and quest 347 is not active and quest 347 is not completed
  label: spf16_a347
  goto "Redridge Mountains" 27.05 48.66 radius=20 optional
  accept 347

step "ACCEPT [Howling in the Hills] from Verner Osgood." when (quest 126 is not completed and quest 126 is not active) and quest 124 is completed
  label: book0694
  goto "Redridge Mountains" 31.0 47.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.9 47.3 radius=20 optional when game is forever
  accept 126

step "ACCEPT [Solomon's Law] from Bailiff Conacher." when quest 91 is not completed and quest 91 is not active
  label: book0692
  goto "Redridge Mountains" 29.7 44.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 24.6 44.3 radius=20 optional when game is forever
  accept 91

step "SET HEARTH Make Lakeshire your home with Innkeeper Brianna (27.0, 44.8)."
  label: book0688
  goto "Redridge Mountains" 27.0 44.8 radius=20 when game is classic
  goto "Redridge Mountains" 21.9 44.8 radius=20 when game is forever
  note: Circuit 2 | Lakeshire pickup sweep before any combat.
  hearth set="Lakeshire"

step "ACCEPT [Wanted: Lieutenant Fangore] from Wanted: Lieutenant Fangore." when quest 180 is not completed and quest 180 is not active
  label: book0696
  goto "Redridge Mountains" 26.8 46.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 21.7 46.4 radius=20 optional when game is forever
  accept 180

step "ACCEPT [Murloc Poachers] from Dockmaster Baren." when level >= 20 and quest 150 is not completed and quest 150 is not active
  label: book0690
  goto "Redridge Mountains" 27.7 47.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 22.6 47.4 radius=20 optional when game is forever
  accept 150

step "ACCEPT [Selling Fish] from Dockmaster Baren." when quest 127 is not completed and quest 127 is not active
  label: book0691
  goto "Redridge Mountains" 27.7 47.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 22.6 47.4 radius=20 optional when game is forever
  accept 127

step "ACCEPT [An Unwelcome Guest] from Martie Jainrose." when quest 34 is not completed and quest 34 is not active
  label: book0693
  goto "Redridge Mountains" 21.9 46.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 16.8 46.3 radius=20 optional when game is forever
  accept 34

step "KILL Bellygrub around (16.0, 49.3) until you have 1 Bellygrub's Tusk for [An Unwelcome Guest]." when quest 34 is active
  label: book0697
  goto "Redridge Mountains" 16.0 49.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 10.9 49.3 radius=20 optional when game is forever
  note: Circuit 3 | Bellygrub, Yowler, northern Blackrock orcs, murlocs, Alther's Mill, Shadowhide gnolls and Fangore.
  complete 34

step "TURN IN [An Unwelcome Guest] to Martie Jainrose." when quest 34 is active and quest 34 is complete
  label: book0706
  goto "Redridge Mountains" 21.9 46.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 16.8 46.3 radius=20 optional when game is forever
  note: Return the tusk on the way north, before leaving western Lakeshire.
  turnin 34

step "Collect Rethban Ore from Redridge Drudgers at the Rethban diggings." when quest 347 is active and quest 347 is not complete
  label: spf16_rethban
  goto "Redridge Mountains" 14.87 27.49 radius=20 optional
  complete 347 objective=1
  > Loot 5 Rethban Ore from the gnolls.
  note: Work the open diggings west of Yowler. The drudgers drop ore for every profession.

step "KILL Yowler around (27.7, 21.4) until you have 1 Yowler's Paw for [Howling in the Hills]." when quest 126 is active
  label: book0698
  goto "Redridge Mountains" 27.7 21.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 22.6 21.4 radius=20 optional when game is forever
  complete 126

step "Blackrock Bounty and nearby quests" when (quest 128 is active and quest 128 is not complete) or (game is classic and quest 20 is active and quest 20 is not complete)
  label: grouped_book0699
  goto "Redridge Mountains" 29.9 11.6 radius=20 optional when game is classic and (quest 128 is active)
  goto "Redridge Mountains" 24.8 11.6 radius=20 optional when game is forever and (quest 128 is active)
  complete 128 when quest 128 is active
  > KILL 15 Blackrock Champion
  goto "Redridge Mountains" 29.9 11.6 radius=20 optional when game is classic and (quest 20 is active)
  goto "Redridge Mountains" 24.8 11.6 radius=20 optional when game is forever and (quest 128 is active and quest 20 is active)
  complete 20 when game is classic and quest 20 is active
  > KILL Blackrock Champion / Blackrock Summoner / Blackrock Tracker if needed until you have 10 Battleworn Axe
  note: Collect axes while killing champions. Classic: finish remaining axes here. Forever: finish any missing axes at the outdoor eastern Blackrock camps later in this circuit. SKIP [Missing In Action] at Corporal Keeshan. Cave escort with extra pulls. Retrace the cleared tunnel after the axes and champions.

step "Murloc Poachers and nearby quests" when (quest 150 is active and quest 150 is not complete) or (quest 127 is active and quest 127 is not complete)
  label: grouped_book0701
  goto "Redridge Mountains" 41.9 49.6 radius=20 optional when game is classic and (quest 150 is active)
  goto "Redridge Mountains" 36.8 49.6 radius=20 optional when game is forever and (quest 150 is active)
  complete 150 when quest 150 is active
  > KILL Murloc Flesheater / Murloc Scout / Squiddic until you have 8 Murloc Fin
  note: Collect fins and sunfish during the same murloc hunt.
  goto "Redridge Mountains" 41.9 49.6 radius=20 optional when game is classic and (quest 127 is active)
  goto "Redridge Mountains" 36.8 49.6 radius=20 optional when game is forever and (quest 127 is active)
  complete 127 when quest 127 is active
  > KILL Murloc Flesheater / Murloc Scout / Squiddic if needed until you have 10 Spotted Sunfish

step "COMPLETE [Alther's Mill]: kill 12 Greater Tarantulas and destroy 6 Tarantula Eggs at Alther's Mill (49.27, 43.77)." when game is forever and level >= 15 and quest 89 is completed and quest 98386 is active and quest 98386 is not complete
  label: forever98386objective
  goto "Redridge Mountains" 49.27 43.77 radius=20 optional
  note: Do both objectives on the eastbound route after the murlocs. Destroying eggs may spawn spiders; clear the area carefully.
  complete 98386 objective=1
  > Kill 12 Greater Tarantulas.
  complete 98386 objective=2
  > Destroy 6 Tarantula Eggs.

step "Collect supplies and stolen weapons at the Blackrock camps east of Stonewatch." when game is forever and ((quest 98387 is active and quest 98387 is not complete) or (quest 20 is active and quest 20 is not complete))
  label: forever98387objective
  goto "Redridge Mountains" 67.4 78.9 radius=20 optional
  goto "Redridge Mountains" 69.9 77.5 radius=20 optional
  goto "Redridge Mountains" 68.3 79.4 radius=20 optional
  goto "Redridge Mountains" 71.2 77.4 radius=20 optional
  complete 98387 objective=2 when quest 98387 is active
  > LOOT 8 Stolen Weapons from weapon racks and loose weapons.
  complete 98387 objective=1 when quest 98387 is active
  > LOOT 10 Blackrock Supplies from crates, sacks and other supplies.
  complete 20 when quest 20 is active
  > LOOT 10 Battleworn Axes from nearby non-elite Blackrock orcs.
  note: From Alther's Mill head southeast, staying east of Stonewatch Keep. Use the outdoor camps only. Look for weapon racks near (71.2,77.4) and supplies near (69.9,77.5). Clear non-elite orcs singly and wait for objects to respawn if necessary. No cave or keep entry is required. Then return north along the east side of Galardell Valley; avoid the keep. SKIP [WANTED: Incinerator Gar'im]. He is elite. Stay out of his camp.

step "Solomon's Law and nearby quests" when (quest 91 is active) or (quest 180 is active)
  label: grouped_book0703
  goto "Redridge Mountains" 78.5 40.2 radius=20 optional when game is classic and (quest 91 is active)
  goto "Redridge Mountains" 73.4 40.2 radius=20 optional when game is forever and (quest 91 is active)
  complete 91 when quest 91 is active
  > KILL Shadowhide Brute / Shadowhide Warrior / Shadowhide Gnoll until you have 10 Shadowhide Pendant
  goto "Redridge Mountains" 80.2 37.1 radius=20 optional when game is classic and (quest 180 is active)
  goto "Redridge Mountains" 75.1 37.1 radius=20 optional when game is forever and (quest 180 is active)
  complete 180 when quest 180 is active
  > KILL Lieutenant Fangore until you have 1 Fangore's Paw
  note: Watch for the Glowing Shadowhide Pendant, a rare quest-starting drop from these same gnolls.

step "Use the Glowing Shadowhide Pendant to accept [Theocritus' Retrieval] if it dropped during the gnoll hunt." when level >= 15 and item 1962 >= 1 and quest 178 is not active and quest 178 is not completed
  label: cp08_pendant_accept
  use 1962
  accept 178
  note: Keep it for the Elwynn visit in Chapter 17. The pendant is a rare drop; do not discard it. No separate mandatory farming session is needed.

step "TURN IN [A Watchful Eye] to Old Lion Statue." when quest 94 is active
  label: spf16_t94
  goto "Redridge Mountains" 79.4 46.83 radius=20 optional
  turnin 94
  note: Inspect the Old Lion Statue at the eastern edge of Galardell Valley. SKIP [Looking Further] on the solo route. The jar is atop the guarded tower beside Stonewatch Keep.

step "HEARTH Hearth to Lakeshire. [IF READY]"
  label: book0705
  note: Hearth if ready; otherwise return west on the road. Turn in all completed quests in town. This step completes when you arrive, whether you hearth or travel.
  goto "Redridge Mountains" 21.9 46.3 radius=20 when game is classic
  goto "Redridge Mountains" 16.8 46.3 radius=20 when game is forever

step "TURN IN [Murloc Poachers] to Dockmaster Baren." when quest 150 is active and quest 150 is complete
  label: book0710
  goto "Redridge Mountains" 27.7 47.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 22.6 47.4 radius=20 optional when game is forever
  turnin 150

step "TURN IN [Selling Fish] to Dockmaster Baren." when quest 127 is active and quest 127 is complete
  label: book0711
  goto "Redridge Mountains" 27.7 47.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 22.6 47.4 radius=20 optional when game is forever
  turnin 127

step "TURN IN [Solomon's Law] to Bailiff Conacher." when quest 91 is active and quest 91 is complete
  label: book0712
  goto "Redridge Mountains" 29.7 44.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 24.6 44.3 radius=20 optional when game is forever
  turnin 91

step "ACCEPT [Messenger to Darkshire] from Magistrate Solomon if missed at level 18." when level >= 18 and quest 144 is completed and quest 145 is not active and quest 145 is not completed
  label: cp126_messenger_pickup
  goto "Redridge Mountains" 30.0 44.5 radius=20 optional when game is classic
  goto "Redridge Mountains" 24.9 44.45 radius=20 optional when game is forever
  accept 145

step "TURN IN [Wanted: Lieutenant Fangore] to Magistrate Solomon." when quest 180 is active and quest 180 is complete
  label: book0713
  goto "Redridge Mountains" 30.0 44.5 radius=20 optional when game is classic
  goto "Redridge Mountains" 24.9 44.5 radius=20 optional when game is forever
  turnin 180

step "TURN IN [Howling in the Hills] to Verner Osgood." when quest 126 is active and quest 126 is complete
  label: book0707
  goto "Redridge Mountains" 31.0 47.3 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.9 47.3 radius=20 optional when game is forever
  turnin 126

step "TURN IN [Alther's Mill] to Foreman Oslow." when game is forever and level >= 15 and quest 89 is completed and quest 98386 is active and quest 98386 is complete
  label: forever98386turnin
  goto "Redridge Mountains" 27.05 48.66 radius=20 optional
  turnin 98386

step "TURN IN [Blackrock Menace] to Marshal Marris." when quest 20 is active and quest 20 is complete
  label: book0709
  goto "Redridge Mountains" 33.5 49.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 28.4 49.0 radius=20 optional when game is forever
  turnin 20
  note: SKIP [Shadow Magic] if Marshal Marris offers it. It is a group quest at the Blackrock shadowcasters.

step "TURN IN [Blackrock Blockade] to Marshal Marris." when (game is forever and quest 98387 is active) and quest 98387 is complete
  label: forever98387turnin
  goto "Redridge Mountains" 28.42 48.97 radius=20 optional
  turnin 98387

step "TURN IN [Blackrock Bounty] to Guard Howe." when quest 128 is active and quest 128 is complete
  label: book0708
  goto "Redridge Mountains" 31.5 57.9 radius=20 optional when game is classic
  goto "Redridge Mountains" 26.4 57.9 radius=20 optional when game is forever
  turnin 128
]])
