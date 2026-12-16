ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 6365 "Meats to Orgrimmar"
  zone 1413 "The Barrens"
  zone 1411 "Durotar"
  quest 816 "Lost But Not Forgotten"
  quest 834 "Winds in the Desert"
  quest 835 "Securing the Lines"
  quest 97281 "A Simmering Storm"
  quest 97282 "Stormy Potential"
  item 277661 "Dull Storm Orb"
  quest 809 "Ak'Zeloth"
  quest 819 "Chen's Empty Keg"
  quest 840 "Conscript of the Horde"
  quest 842 "Crossroads Conscription"
  quest 844 "Plainstrider Menace"
  quest 845 "The Zhevra"
  quest 848 "Fungal Spores"
  quest 853 "Apothecary Zamah"
  quest 867 "Harpy Raiders"
  quest 869 "Raptor Thieves"
  quest 870 "The Forgotten Pools"
  quest 871 "Disrupt the Attacks"
  quest 872 "The Disruption Ends"
  quest 875 "Harpy Lieutenants"
  quest 877 "The Stagnant Oasis"
  quest 903 "Prowlers of the Barrens"
  quest 924 "The Demon Seed"
  quest 1492 "Wharfmaster Dizzywig"
  quest 98024 "Journey to the Crossroads"
  item 4986 "Flawed Power Stone"
  item 4926 "Chen's Empty Keg"
  quest 3281 "Stolen Silver"
  quest 5041 "Supplies for the Crossroads"
  item 280180 "Shipping Label"
  quest 95819 "Sign Me Up!"
  quest 98248 "Shipping Label"

guide h-03-barrens
title: Chapter 03: The Barrens, North (11-14)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 11-14
version: 15
next: h-04-mulgore

step "TURN IN [Conscript of the Horde] to Kargal Battlescar" when race in (orc, troll) and quest 840 is active
  label: book0002
  goto "The Barrens" 62.3 19.4 radius=20 optional
  turnin 840
  note: Follow the road west across the bridge into the Barrens. Kargal is at Far Watch Post.

step "ACCEPT [Crossroads Conscription] from Kargal Battlescar" when race in (orc, troll) and quest 840 is completed and quest 842 is not completed and quest 842 is not active
  label: book0003
  goto "The Barrens" 62.3 19.4 radius=20 optional
  accept 842

step "TURN IN [Ak'Zeloth] to Ak'Zeloth" when race in (orc, troll) and quest 809 is active
  label: book0004
  goto "The Barrens" 62.3 20.1 radius=20 optional
  turnin 809

step "OPTIONAL: ACCEPT [The Demon Seed] from Ak'Zeloth" when race in (orc, troll) and quest 809 is completed and level >= 9 and quest 924 is not completed and quest 924 is not active
  label: book0005
  optional
  goto "The Barrens" 62.3 20.1 radius=20 optional
  accept 924
  note: Optional mountain circuit. If accepting, collect the stone only when ready for the altar; it expires in 30 minutes.

step "OPTIONAL: The Demon Seed" when quest 924 is active and quest 924 is not complete
  label: flawedstone
  optional
  goto "The Barrens" 62.3 20.0 radius=15 optional when item 4986 < 1
  collect 4986 when quest 924 is not complete
  > Obtain a Flawed Power Stone
  goto "The Barrens" 48 19.1 radius=45 optional
  complete 924
  > Destroy the Demon Seed at the Altar of Fire
  note: Collect the stone beside Ak'Zeloth. It expires after 30 minutes. Climb the northern face of Dreadmist Peak and descend using the same trail.

step "OPTIONAL: TURN IN [The Demon Seed] to Ak'Zeloth" when quest 924 is active and quest 924 is complete
  label: book0007
  optional
  goto "The Barrens" 62.3 20.1 radius=20 optional
  turnin 924
  note: If you accepted and completed The Demon Seed, turn it in now. Otherwise, continue.

step "TRAVEL to the Crossroads"
  label: book0008
  goto "The Barrens" 52 30 radius=20
  note: Follow the main road. If already at the Crossroads, continue.

step "SET your hearthstone at the Crossroads"
  label: book0010
  goto "The Barrens" 52 29.9 radius=20 optional
  hearth set="Crossroads"

step "ACCEPT [Meats to Orgrimmar] from Zargh if offered." when race in (orc, troll) and quest 6365 is not active and quest 6365 is not completed
  label: cp62_6365_accept
  optional
  accept 6365
  note: Zargh stands by the Crossroads inn. Take his meats to the flight master during the existing town visit.

step "Take the east road to Far Watch Post for the Tauren Durotar quest circuit." when game is forever and race is tauren and level < 12 and (quest 834 is not completed or quest 835 is not completed or quest 97281 is not completed or quest 97282 is not completed or quest 840 is not completed)
  label: cp85_tauren_durotar
  goto "The Barrens" 62.3 19.4 radius=20
  note: These low-level ordinary quests compensate for the Mulgore quests Tauren have already completed. Do this before the timed Thunder Bluff delivery.

step "Cross the Southfury River by the bridge, then follow the road east into Razor Hill." when game is forever and race is tauren
  label: cp85_tauren_bridge
  requires: cp85_tauren_durotar
  goto "Durotar" 34.8 42.4 radius=20
  goto "Durotar" 50.8 43.6 radius=20
  note: Stay on the road. Do not cross the river elsewhere.

step "ACCEPT [Conscript of the Horde] from Takrin Pathseeker." when quest 840 is not completed and quest 840 is not active and level >= 10 and game is forever and race is tauren
  label: cp85_tauren_conscript
  requires: cp85_tauren_durotar
  goto "Durotar" 50.8 43.6 radius=20 optional
  accept 840

step "Follow the road north from Razor Hill to Rezlak below Drygulch Ravine." when game is forever and race is tauren
  label: cp85_tauren_rezlak
  requires: cp85_tauren_durotar
  goto "Durotar" 46.4 22.9 radius=20
  note: Stay on the road through the ridge. SKIP Halikor's Hoof; Halikor is elite.

step "ACCEPT [Winds in the Desert] from Rezlak." when quest 834 is not completed and quest 834 is not active and game is forever and race is tauren
  label: cp85_tauren_834_accept
  requires: cp85_tauren_durotar
  goto "Durotar" 46.4 22.9 radius=20 optional
  accept 834

step "Collect the Stolen Supply Sacks along the road east of Rezlak." when quest 834 is active and quest 834 is not complete and game is forever and race is tauren
  label: cp85_tauren_834_obj
  requires: cp85_tauren_durotar
  goto "Durotar" 49.1 22.6 radius=20 optional
  complete 834
  > Collect 5 Stolen Supply Sacks.

step "TURN IN [Winds in the Desert] to Rezlak." when quest 834 is active and quest 834 is complete and game is forever and race is tauren
  label: cp85_tauren_834_turn
  requires: cp85_tauren_durotar
  goto "Durotar" 46.4 22.9 radius=20 optional
  turnin 834

step "ACCEPT [Securing the Lines] from Rezlak." when quest 835 is not completed and quest 835 is not active and quest 834 is completed and game is forever and race is tauren
  label: cp85_tauren_835_accept
  requires: cp85_tauren_durotar
  goto "Durotar" 46.4 22.9 radius=20 optional
  accept 835

step "Clear the ordinary Dustwind harpies in Drygulch Ravine." when quest 835 is active and quest 835 is not complete and game is forever and race is tauren
  label: cp85_tauren_835_obj
  requires: cp85_tauren_durotar
  goto "Durotar" 53.2 23.9 radius=20 optional
  complete 835 objective="Dustwind Savage"
  > KILL 12 Dustwind Savages.
  goto "Durotar" 52 21.9 radius=20 optional
  complete 835 objective="Dustwind Storm Witch"
  > KILL 8 Dustwind Storm Witches.
  note: Loot the Dull Storm Orb from the Storm Witches for the next quest. Pull normal level 9-11 harpies singly.

step "Collect the Dull Storm Orb from a Dustwind Storm Witch." when game is forever and quest 97281 is not active and quest 97281 is not completed and item 277661 < 1 and game is forever and race is tauren
  label: cp85_tauren_orb
  requires: cp85_tauren_durotar
  goto "Durotar" 53.10 24.08 radius=20 optional
  collect 277661
  > KILL Dustwind Storm Witch until the Dull Storm Orb drops.

step "USE Dull Storm Orb to ACCEPT [A Simmering Storm]." when game is forever and quest 97281 is not completed and quest 97281 is not active and item 277661 >= 1 and game is forever and race is tauren
  label: cp85_tauren_97281_accept
  requires: cp85_tauren_durotar
  use 277661
  accept 97281

step "TURN IN [Securing the Lines] to Rezlak." when quest 835 is active and quest 835 is complete and game is forever and race is tauren
  label: cp85_tauren_835_turn
  requires: cp85_tauren_durotar
  goto "Durotar" 46.4 22.9 radius=20 optional
  turnin 835

step "TURN IN [A Simmering Storm] to Rezlak." when game is forever and quest 97281 is active and game is forever and race is tauren
  label: cp85_tauren_97281_turn
  requires: cp85_tauren_durotar
  goto "Durotar" 46.4 22.9 radius=20 optional
  turnin 97281

step "ACCEPT [Stormy Potential] from Rezlak." when game is forever and quest 97282 is not completed and quest 97282 is not active and quest 97281 is completed and game is forever and race is tauren
  label: cp85_tauren_97282_accept
  requires: cp85_tauren_durotar
  goto "Durotar" 46.4 22.9 radius=20 optional
  accept 97282

step "Collect Charged Thunder Lizard Organs in Thunder Ridge." when game is forever and quest 97282 is active and quest 97282 is not complete and game is forever and race is tauren
  label: cp85_tauren_97282_obj
  requires: cp85_tauren_durotar
  goto "Durotar" 40 28 radius=20 optional
  complete 97282
  > KILL Thunder Lizards until you have 5 Charged Thunder Lizard Organs.
  note: Choose the ordinary level 9-10 Thunder Lizards. Avoid Halikor.

step "TURN IN [Stormy Potential] to Rezlak." when game is forever and quest 97282 is active and quest 97282 is complete and game is forever and race is tauren
  label: cp85_tauren_97282_turn
  requires: cp85_tauren_durotar
  goto "Durotar" 46.4 22.9 radius=20 optional
  turnin 97282

step "ACCEPT [Lost But Not Forgotten] from Misha Tor'kren." when game is forever and race is tauren and level >= 8 and quest 816 is not completed and quest 816 is not active
  label: cp85_tauren_816_accept
  requires: cp85_tauren_durotar
  goto "Durotar" 43.1 30.3 radius=20 optional
  accept 816

step "Recover Kron's Amulet from crocolisks along the Southfury River." when game is forever and race is tauren and quest 816 is active and quest 816 is not complete
  label: cp85_tauren_816_obj
  requires: cp85_tauren_durotar
  goto "Durotar" 33.5 35.3 radius=20 optional
  complete 816
  > KILL Dreadmaw Crocolisk until you have 1 Kron's Amulet.
  note: Normal level 9-11 Dreadmaw Crocolisks; search north and south along the Durotar riverbank. Do not cross the river here.

step "TURN IN [Lost But Not Forgotten] to Misha Tor'kren." when game is forever and race is tauren and quest 816 is active and quest 816 is complete
  label: cp85_tauren_816_turn
  requires: cp85_tauren_durotar
  goto "Durotar" 43.1 30.3 radius=20 optional
  turnin 816

step "Follow the road south to Razor Hill, then west to the Southfury River bridge." when game is forever and race is tauren
  label: cp85_tauren_return_bridge
  requires: cp85_tauren_durotar
  goto "Durotar" 50.8 43.6 radius=20
  goto "Durotar" 34.8 42.4 radius=20

step "TURN IN [Conscript of the Horde] to Kargal Battlescar at Far Watch Post." when quest 840 is active and game is forever and race is tauren
  label: cp85_tauren_840_turn
  requires: cp85_tauren_durotar
  goto "The Barrens" 62.3 19.4 radius=20 optional
  turnin 840

step "ACCEPT [Crossroads Conscription] from Kargal Battlescar." when quest 840 is completed and quest 842 is not completed and quest 842 is not active and game is forever and race is tauren
  label: cp85_tauren_842_accept
  requires: cp85_tauren_durotar
  goto "The Barrens" 62.3 19.4 radius=20 optional
  accept 842

step "Return to the Crossroads along the main road; hearth if bound here and ready." when game is forever and race is tauren
  label: cp85_tauren_return
  requires: cp85_tauren_durotar
  goto "The Barrens" 52.2 31 radius=20

step "TURN IN [Crossroads Conscription] to Sergra Darkthorn." when quest 842 is active and game is forever and race is tauren
  label: cp85_tauren_842_turn
  requires: cp85_tauren_durotar
  goto "The Barrens" 52.2 31 radius=20 optional
  turnin 842

step "TURN IN [Crossroads Conscription] to Sergra Darkthorn" when race in (orc, troll) and quest 842 is active
  label: book0011
  goto "The Barrens" 52.2 31 radius=20 optional
  turnin 842

step "ACCEPT [Plainstrider Menace] from Sergra Darkthorn" when quest 844 is not completed and quest 844 is not active
  label: book0012
  goto "The Barrens" 52.2 31 radius=20 optional
  accept 844

step "ACCEPT [Wharfmaster Dizzywig] from Apothecary Helbrim" when quest 1492 is not completed and quest 1492 is not active
  label: wharf
  goto "The Barrens" 51.4 30.2 radius=20 optional
  accept 1492

step "ACCEPT [Fungal Spores] from Apothecary Helbrim" when quest 848 is not completed and quest 848 is not active
  label: book0018
  goto "The Barrens" 51.4 30.2 radius=20 optional
  accept 848

step "ACCEPT [Raptor Thieves] from Gazrog" when quest 869 is not completed and quest 869 is not active
  label: book0014
  goto "The Barrens" 51.9 30.3 radius=20 optional
  accept 869

step "TURN IN [Meats to Orgrimmar] to Devrak." when race in (orc, troll) and quest 6365 is active
  label: cp62_6365_turnin
  goto "The Barrens" 51.5 30.3 radius=20 optional
  turnin 6365
  note: Do not make a separate Orgrimmar journey for the flight tutorial.

step "LEARN the Crossroads flight path from Devrak"
  label: book0009
  goto "The Barrens" 51.5 30.3 radius=20 optional
  taxi "Crossroads"

step "TURN IN [Journey to the Crossroads] to Thork" when game is forever and quest 98024 is active
  label: forever_journey_turn
  goto "The Barrens" 51.5 30.9 radius=20 optional
  turnin 98024
  note: SKIP [Chol'aruk the Ravener] if offered. Elite target.

step "ACCEPT [Disrupt the Attacks] from Thork" when quest 871 is not completed and quest 871 is not active
  label: book0013
  goto "The Barrens" 51.5 30.9 radius=20 optional
  accept 871
  note: In Forever, SKIP [Supplies for the Crossroads] if solo: elite guards.

step "ACCEPT [Supplies for the Crossroads] from Thork" when game is classic and quest 5041 is not completed and quest 5041 is not active
  label: book0016
  goto "The Barrens" 51.5 30.9 radius=20 optional
  accept 5041

step "ACCEPT [Supplies for the Crossroads] from Thork" when (game is forever and grouped) and quest 5041 is not completed and quest 5041 is not active
  label: cp24_group_book0016
  optional
  goto "The Barrens" 51.5 30.9 radius=20 optional
  accept 5041

step "ACCEPT [Harpy Raiders] from Darsok Swiftdagger" when level >= 12 and quest 867 is not completed and quest 867 is not active
  label: book0017
  goto "The Barrens" 51.6 30.9 radius=20 optional
  accept 867
  note: Top of the tower. Carry Harpy Raiders into Guide 05.

step "ACCEPT [The Forgotten Pools] from Tonga Runetotem" when quest 870 is not completed and quest 870 is not active
  label: book0015
  goto "The Barrens" 52.3 31.9 radius=20 optional
  accept 870

step "Eastern Barrens Quests" when (quest 844 is active) or (quest 871 is active) or (quest 5041 is active and game is classic) or (quest 819 is not completed and quest 819 is not active and item 4926 < 1)
  label: book0019
  goto "The Barrens" 51.3 24 radius=45 optional when quest 844 is active and quest 844 is not complete
  complete 844 when quest 844 is active
  > Collect 7 Plainstrider Beaks 
  goto "The Barrens" 54.9 26.2 radius=45 optional when quest 871 is active and quest 871 is not complete
  complete 871 objective="Razormane Water Seeker" when quest 871 is active
  > Kill 8 Razormane Water Seekers
  goto "The Barrens" 55.1 26.2 radius=45 optional when quest 871 is active and quest 871 is not complete
  complete 871 objective="Razormane Thornweaver" when quest 871 is active
  > Kill 8 Razormane Thornweavers
  goto "The Barrens" 55.7 27.3 radius=15 optional when quest 819 is not completed and quest 819 is not active and item 4926 < 1
  collect 4926 count=1 when quest 819 is not completed and quest 819 is not active
  > Loot Chen's Empty Keg from the ground (55.7, 27.3). Keep it in your bags until level 11; Chapter 05 has a recovery pickup. Another spawn point is north at (55.8, 20.0).
  goto "The Barrens" 56.9 25 radius=45 optional when quest 871 is active and quest 871 is not complete
  complete 871 objective="Razormane Hunter" when quest 871 is active
  > Kill 3 Razormane Hunters
  goto "The Barrens" 58.6 27.2 radius=15 optional when game is classic and quest 5041 is active and quest 5041 is not complete
  complete 5041 when game is classic and quest 5041 is active
  > Loot the Crossroads Supply Crates
  note: In Forever, avoid the elite Flesheaters and Berserkers near the supply crates. Work on all objectives together while traveling east. Kill Greater or Fleeting Plainstriders and Sunscale raptors whenever encountered.

step "USE Chen's Empty Keg to start [Chen's Empty Keg]" when level >= 11 and quest 819 is not completed and quest 819 is not active and item 4926 >= 1
  label: spf819_accept
  use 4926
  accept 819
  note: Click the keg on the Quest Item Button. Carry the quest to Brewmaster Drohn for Guide 05.

step "TURN IN [Plainstrider Menace] to Sergra Darkthorn" when (quest 844 is active) and quest 844 is complete
  label: book0027
  goto "The Barrens" 52.2 31 radius=20 optional
  turnin 844

step "ACCEPT [The Zhevra] from Sergra Darkthorn" when quest 844 is completed and quest 845 is not completed and quest 845 is not active
  label: book0028
  goto "The Barrens" 52.2 31 radius=20 optional
  accept 845

step "TURN IN [Disrupt the Attacks] to Thork" when (quest 871 is active) and quest 871 is complete
  label: book0029
  goto "The Barrens" 51.5 30.9 radius=20 optional
  turnin 871
  note: In Forever, SKIP [The Disruption Ends] if solo: elite guards.

step "TURN IN [Supplies for the Crossroads] to Thork" when quest 5041 is active and quest 5041 is complete
  label: book0031
  goto "The Barrens" 51.5 30.9 radius=20 optional
  turnin 5041

step "ACCEPT [The Disruption Ends] from Thork" when game is classic and quest 871 is completed and quest 872 is not completed and quest 872 is not active
  label: book0030
  goto "The Barrens" 51.5 30.9 radius=20 optional
  accept 872

step "ACCEPT [The Disruption Ends] from Thork" when (game is forever and grouped) and quest 871 is completed and quest 872 is not completed and quest 872 is not active
  label: cp24_group_book0030
  optional
  goto "The Barrens" 51.5 30.9 radius=20 optional
  accept 872

step "ACCEPT [Supplies for the Crossroads] from Thork if it was not offered earlier" when game is classic and quest 871 is completed and quest 5041 is not completed and quest 5041 is not active
  label: spf03_5041_fallback
  goto "The Barrens" 51.5 30.9 radius=20 optional
  optional
  accept 5041
  note: Questie lists Disrupt the Attacks as its prerequisite; the server DB lists none. This picks it up if the early accept was not offered.

step "ACCEPT [Supplies for the Crossroads] from Thork if it was not offered earlier" when (game is forever and grouped) and quest 871 is completed and quest 5041 is not completed and quest 5041 is not active
  label: cp24_group_spf03_5041_fallback
  optional
  goto "The Barrens" 51.5 30.9 radius=20 optional
  optional
  accept 5041
  note: Questie lists Disrupt the Attacks as its prerequisite; the server DB lists none. This picks it up if the early accept was not offered.

step "Complete The Disruption Ends and Supplies for the Crossroads" when game is classic and ((quest 872 is active and quest 872 is not complete) or (quest 5041 is active and quest 5041 is not complete))
  label: grouped_book0038
  goto "The Barrens" 58 24.8 radius=45 optional when quest 872 is active and quest 872 is not complete
  complete 872 objective="Razormane Geomancer" when quest 872 is active and quest 872 is not complete
  > KILL 8 Razormane Geomancers
  goto "The Barrens" 58.6 25.5 radius=45 optional when quest 872 is active and quest 872 is not complete
  complete 872 objective="Razormane Defender" when quest 872 is active and quest 872 is not complete
  > KILL 8 Razormane Defenders
  goto "The Barrens" 58.5 27 radius=45 optional when quest 872 is active and quest 872 is not complete
  complete 872 objective="Kreenig Snarlsnout" when quest 872 is active and quest 872 is not complete
  > KILL Kreenig Snarlsnout and loot his tusk
  goto "The Barrens" 58.6 27.2 radius=15 optional when quest 5041 is active and quest 5041 is not complete
  complete 5041 when quest 5041 is active
  > LOOT the Crossroads' supply crates at the Razormane camp

step "Complete The Disruption Ends and Supplies for the Crossroads" when (game is forever and grouped) and ((quest 872 is active and quest 872 is not complete) or (quest 5041 is active and quest 5041 is not complete))
  label: cp24_group_grouped_book0038
  optional
  goto "The Barrens" 58 24.8 radius=45 optional when quest 872 is active and quest 872 is not complete
  complete 872 objective="Razormane Geomancer" when quest 872 is active and quest 872 is not complete
  > KILL 8 Razormane Geomancers
  goto "The Barrens" 58.6 25.5 radius=45 optional when quest 872 is active and quest 872 is not complete
  complete 872 objective="Razormane Defender" when quest 872 is active and quest 872 is not complete
  > KILL 8 Razormane Defenders
  goto "The Barrens" 58.5 27 radius=45 optional when quest 872 is active and quest 872 is not complete
  complete 872 objective="Kreenig Snarlsnout" when quest 872 is active and quest 872 is not complete
  > KILL Kreenig Snarlsnout and loot his tusk
  goto "The Barrens" 58.6 27.2 radius=15 optional when quest 5041 is active and quest 5041 is not complete
  complete 5041 when quest 5041 is active
  > LOOT the Crossroads' supply crates at the Razormane camp

step "TURN IN [The Disruption Ends] to Thork" when (quest 872 is active) and quest 872 is complete
  label: book0044
  goto "The Barrens" 51.5 30.9 radius=20 optional
  turnin 872

step "TURN IN [Supplies for the Crossroads] to Thork" when quest 5041 is active and quest 5041 is complete
  label: spf03_5041_late_turnin
  goto "The Barrens" 51.5 30.9 radius=20 optional
  turnin 5041

step "ACCEPT [Harpy Raiders] before heading west" when level >= 12 and quest 867 is not completed and quest 867 is not active
  label: harpy_mid_accept
  goto "The Barrens" 51.6 30.9 radius=20 optional
  accept 867
  note: Carry Harpy Raiders into Guide 05.

step "Use the Shipping Label from a filled Waylaid Crate." when game is forever and level >= 10 and quest 98248 is not active and quest 98248 is not completed and item 280180 >= 1
  label: ship03
  use 280180
  accept 98248

step "TURN IN [Shipping Label] to Dokimi at the trade hub west of the Crossroads." when game is forever and quest 98248 is active
  label: give98248
  goto "The Barrens" 50.1 29.4 radius=20 optional
  turnin 98248

step "TURN IN [Sign Me Up!] to Jornah at the trade hub." when game is forever and quest 95819 is active and quest 95819 is complete
  label: give95819
  goto "The Barrens" 49.9 29.4 radius=20 optional
  turnin 95819
  note: SKIP [Karolek] here. It starts the leatherworking errands in Orgrimmar.

step "Western Barrens Quests" when (quest 870 is active) or (quest 848 is active) or (quest 869 is active) or (quest 845 is active)
  label: book0037
  goto "The Barrens" 45.1 22.5 radius=45 optional when (quest 870 is active and quest 870 is not complete) or (quest 848 is active and quest 848 is not complete)
  complete 870 when quest 870 is active
  > Investigate the bubbling fissure
  complete 848 when quest 848 is active
  > Collect 4 Fungal Spores
  goto "The Barrens" 48.9 23.8 radius=45 optional when quest 869 is active and quest 869 is not complete
  complete 869 when quest 869 is active
  > Collect 12 Raptor Heads
  goto "The Barrens" 46.4 27.5 radius=45 optional when quest 845 is active and quest 845 is not complete
  complete 845 when quest 845 is active
  > Collect 4 Zhevra Hooves
  note: Approach the Forgotten Pools from the east or southeast. Search the shore for mushrooms, investigate the underwater fissure, and hunt Zhevra Runners and Sunscale Lashtails on nearby plains. In Forever, avoid the Dry Hills to the north and its level 17-18 Kul Tiras patrols. Save Harpy Raiders for Guide 05.

step "TURN IN [The Zhevra] to Sergra Darkthorn" when (quest 845 is active) and quest 845 is complete
  label: book0045
  goto "The Barrens" 52.2 31 radius=20 optional
  turnin 845

step "ACCEPT [Prowlers of the Barrens] from Sergra Darkthorn" when quest 845 is completed and quest 903 is not completed and quest 903 is not active
  label: book0046
  goto "The Barrens" 52.2 31 radius=20 optional
  accept 903

step "TURN IN [The Forgotten Pools] to Tonga Runetotem" when quest 870 is active and quest 870 is complete
  label: book0033
  goto "The Barrens" 52.3 31.9 radius=20 optional
  turnin 870

step "ACCEPT [The Stagnant Oasis] from Tonga Runetotem" when quest 870 is completed and quest 877 is not completed and quest 877 is not active
  label: book0034
  goto "The Barrens" 52.3 31.9 radius=20 optional
  accept 877

step "TURN IN [Fungal Spores] to Apothecary Helbrim" when (quest 848 is active) and quest 848 is complete
  label: book0035
  goto "The Barrens" 51.4 30.2 radius=20 optional
  turnin 848

step "TURN IN [Raptor Thieves] to Gazrog" when (quest 869 is active) and quest 869 is complete
  label: book0032
  goto "The Barrens" 51.9 30.3 radius=20 optional
  turnin 869

step "ACCEPT [Stolen Silver] from Gazrog" when quest 869 is completed and quest 3281 is not completed and quest 3281 is not active
  label: silver
  goto "The Barrens" 51.9 30.3 radius=20 optional
  accept 3281

step "TURN IN [Harpy Raiders] to Darsok Swiftdagger" when quest 867 is active and quest 867 is complete
  label: book0042
  goto "The Barrens" 51.6 30.9 radius=20 optional
  turnin 867

step "ACCEPT [Harpy Raiders] if you missed it on arrival" when level >= 12 and quest 867 is not completed and quest 867 is not active
  label: harpy_late_accept
  goto "The Barrens" 51.6 30.9 radius=20 optional
  accept 867
  note: Carry Harpy Raiders into Guide 05.

step "ACCEPT [Harpy Lieutenants] from Darsok Swiftdagger" when quest 867 is completed and quest 875 is not completed and quest 875 is not active
  label: book0043
  goto "The Barrens" 51.6 30.9 radius=20 optional
  accept 875

step "ACCEPT [Apothecary Zamah] just before leaving for Thunder Bluff" when quest 848 is completed and quest 853 is not completed and quest 853 is not active
  label: book0036
  goto "The Barrens" 51.4 30.2 radius=20 optional
  accept 853
  note: Timed 45-minute delivery. Go directly to Thunder Bluff with Guide 04; do not start other errands en route.
  note: Do not start the timer until you are ready to leave the Crossroads.

step "CONTINUE to Guide 04 Mulgore & Thunder Bluff"
  label: handoff_mulgore
  note: Keep your Crossroads hearth. Carry Harpy Raiders, Ratchet and Barrens follow-ups for Guide 05. Deliver Apothecary Zamah first if active.
]])
