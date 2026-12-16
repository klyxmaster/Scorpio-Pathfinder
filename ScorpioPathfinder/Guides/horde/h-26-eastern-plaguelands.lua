ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 5282 "The Restless Souls"
  item 12885 "Pamela's Doll"
  item 12886 "Pamela's Doll's Head"
  item 12887 "Pamela's Doll's Left Side"
  item 12888 "Pamela's Doll's Right Side"
  quest 5961 "The Champion of the Banshee Queen"
  zone 1422 "Western Plaguelands"
  zone 1423 "Eastern Plaguelands"
  quest 5142 "Little Pamela"
  quest 5149 "Pamela's Doll"
  quest 5152 "Auntie Marlene"
  quest 5153 "A Strange Historian"
  quest 5154 "The Annals of Darrowshire"
  quest 5168 "Heroes of Darrowshire"
  quest 5181 "Villains of Darrowshire"
  quest 5206 "Marauders of Darrowshire"
  quest 5210 "Brother Carlin"
  quest 5211 "Defenders of Darrowshire"
  quest 5241 "Uncle Carlin"
  quest 5245 "Troubled Spirits of Kel'Theril"
  quest 5281 "The Restless Souls"
  quest 5542 "Demon Dogs"
  quest 5543 "Blood Tinged Skies"
  quest 5544 "Carrion Grubbage"
  quest 5601 "Sister Pamela"
  quest 5721 "The Battle of Darrowshire"
  quest 5742 "Redemption"
  quest 5781 "Of Forgotten Memories"
  quest 5845 "Of Lost Honor"
  quest 5846 "Of Love and Family"
  quest 5942 "Hidden Treasures"
  quest 6021 "Zaeldarr the Outcast"
  item 15447 "Living Rot"
  item 15454 "Mortar and Pestle"
  item 15448 "Coagulated Rot"
  quest 6022 "To Kill With Purpose"
  quest 6024 "Hameya's Plea"
  quest 6030 "Duke Nicholas Zverenhoff"
  quest 6042 "Un-Life's Little Annoyances"
  quest 6133 "The Ranger Lord's Behest"
  quest 6135 "Duskwing, Oh How I Hate Thee..."
  quest 6136 "The Corpulent One"
  quest 6144 "The Call to Command"
  quest 6164 "Augustus' Receipt Book"
  quest 7790 "River Ends"
  quest 8152 "Rapid Escape"
  quest 9124 "Cryptstalker Armor Doesn't Make Itself..."
  quest 9126 "Bonescythe Digs"
  quest 9128 "The Elemental Equation"
  quest 9136 "Savage Flora"
  quest 97986 "Argent Arbiter"
  quest 97988 "Orgrimmar's Windshapers"
  quest 98109 "Bleeding Edge"
  item 12900 "Annals of Darrowshire"

guide h-26-eastern-plaguelands
title: Chapter 26: Eastern Plaguelands (57-60)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 57-60
version: 14
next: h-26a-hyjal
next-classic: h-27-silithus
next-forever: h-26a-hyjal

step "GO TO East from the Bulwark through WPL and across the Thondroril River to Tirion Fordring's hut (Forever 5.2, 35.6; Classic 7.6, 43.7)."
  label: book0001
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 when game is classic

step "ACCEPT [River Ends] from Fallen Skyborne on the eastern bank of the Thondroril River." when game is forever and level >= 53 and quest 7790 is not completed and quest 7790 is not active
  label: riverAccept
  goto "Eastern Plaguelands" 5.6 46.1 radius=20 optional
  accept 7790

step "TURN IN [River Ends] to Argent Wayfinder below the northern waterfall." when game is forever and quest 7790 is active
  label: riverTurn
  goto "Eastern Plaguelands" 2 26.1 radius=20 optional
  turnin 7790

step "ACCEPT [Rapid Escape] from Argent Wayfinder; carry to Light's Hope Chapel." when game is forever and quest 7790 is completed and quest 8152 is not completed and quest 8152 is not active
  label: rapidAccept
  goto "Eastern Plaguelands" 2 26.1 radius=20 optional
  accept 8152

step "ACCEPT [Demon Dogs] from Tirion Fordring." when quest 5542 is not completed and quest 5542 is not active
  label: book0002
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  accept 5542

step "ACCEPT [Blood Tinged Skies] from Tirion Fordring." when quest 5543 is not completed and quest 5543 is not active
  label: book0003
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  accept 5543

step "ACCEPT [Carrion Grubbage] from Tirion Fordring." when quest 5544 is not completed and quest 5544 is not active
  label: book0004
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  accept 5544

step "TURN IN [The Champion of the Banshee Queen] to Nathanos Blightcaller." when quest 5961 is active and quest 5961 is complete
  label: cp61_5961_turn
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  turnin 5961

step "ACCEPT [To Kill With Purpose] from Nathanos Blightcaller at Marris Stead." when (quest 6022 is not completed and quest 6022 is not active) and (game is classic or level >= 54)
  label: book0005
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  accept 6022

step "ACCEPT [Un-Life's Little Annoyances] from Nathanos Blightcaller at Marris Stead." when (quest 6042 is not completed and quest 6042 is not active) and (game is classic or level >= 54)
  label: book0006
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  accept 6042

step "ACCEPT [The Ranger Lord's Behest] from Nathanos Blightcaller at Marris Stead." when (quest 6133 is not completed and quest 6133 is not active) and (game is classic or level >= 54)
  label: book0007
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  accept 6133

step "Southwestern plaguebeasts" when (quest 5543 is active) or (quest 5542 is active)
  label: south_plaguebeasts
  goto "Eastern Plaguelands" 21.8 56.6 radius=45 optional when (quest 5543 is active) and (game is forever)
  goto "Eastern Plaguelands" 26.1 67 radius=45 optional when (quest 5543 is active) and (game is classic)
  complete 5543 when quest 5543 is active
  > Kill 30 Plaguebats
  goto "Eastern Plaguelands" 21.8 56.6 radius=45 optional when (quest 5542 is active) and (game is forever)
  goto "Eastern Plaguelands" 26.1 67 radius=45 optional when (quest 5542 is active) and (game is classic)
  complete 5542 objective=1 when quest 5542 is active
  > Kill 20 Plaguehound Runts

step "TURN IN [Sister Pamela] to Pamela Redpath." when quest 5601 is active
  label: book0028
  goto "Eastern Plaguelands" 31.2 78 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.5 90.8 radius=20 optional when game is classic
  turnin 5601

step "TURN IN [Little Pamela] to Pamela Redpath." when quest 5142 is active
  label: book0030
  goto "Eastern Plaguelands" 31.2 78 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.5 90.8 radius=20 optional when game is classic
  turnin 5142

step "ACCEPT [Pamela's Doll] from Pamela Redpath." when quest 5149 is not completed and quest 5149 is not active and (quest 5142 is completed or quest 5601 is completed)
  label: book0031
  goto "Eastern Plaguelands" 31.2 78 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.5 90.8 radius=20 optional when game is classic
  accept 5149

step "Search the houses east of Pamela for all three pieces." when quest 5149 is active and quest 5149 is not complete and item 12885 < 1
  label: book0032
  goto "Eastern Plaguelands" 32.6 79.4 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 38.1 92.4 radius=20 optional when game is classic
  collect 12886 count=1 for=5149
  > LOOT the doll's head.
  collect 12887 count=1 for=5149
  > LOOT the left side.
  collect 12888 count=1 for=5149
  > LOOT the right side.
  note: Check the floor and upper landing, then the next house east and the house north of it. Search beside furniture.

step "Combine the three pieces in your bags." when quest 5149 is active and quest 5149 is not complete
  label: cp37_doll_combine
  goto "Eastern Plaguelands" 31.13 77.98 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.4 90.8 radius=20 optional when game is classic
  use 12886
  complete 5149
  > USE the head to assemble Pamela's Doll.

step "TURN IN [Pamela's Doll] to Pamela Redpath." when quest 5149 is active and quest 5149 is complete
  label: book0033
  goto "Eastern Plaguelands" 31.2 78 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.5 90.8 radius=20 optional when game is classic
  turnin 5149

step "ACCEPT [Uncle Carlin] from Pamela Redpath." when quest 5149 is completed and quest 5241 is not completed and quest 5241 is not active
  label: book0037
  goto "Eastern Plaguelands" 31.2 78 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.5 90.8 radius=20 optional when game is classic
  accept 5241

step "ACCEPT [Auntie Marlene] from Pamela Redpath; carry to Marlene in WPL." when quest 5149 is completed and quest 5152 is not completed and quest 5152 is not active
  label: auntAccept
  goto "Eastern Plaguelands" 31.2 78 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.5 90.8 radius=20 optional when game is classic
  accept 5152

step "KILL 20 Noxious Plaguebats while heading east." when quest 6042 is active
  label: book0026
  goto "Eastern Plaguelands" 41.9 53.8 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 48.4 63.9 radius=20 optional when game is classic
  complete 6042 objective="Noxious Plaguebat"
  > Kill 20 Noxious Plaguebats

step "KILL Carrion Grubs and loot 15 Slabs of Carrion Worm Meat; finish any remaining on later circuits." when quest 5544 is active
  label: book0022
  goto "Eastern Plaguelands" 59.4 52.9 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 67.8 63 radius=20 optional when game is classic
  collect 13853 count=15 for=5544
  complete 5544

step "KILL 5 Plaguehounds in the eastern plains." when quest 5542 is active
  label: book0021
  goto "Eastern Plaguelands" 59.4 49.4 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 67.8 59.1 radius=20 optional when game is classic
  complete 5542 objective=2
  > Kill 5 Plaguehounds

step "GO TO Follow the road east to Light's Hope Chapel (Forever 70.3, 48.4; Classic 80.0, 58.0)."
  label: book0008
  goto "Eastern Plaguelands" 70.3 48.4 radius=20 when game is forever
  goto "Eastern Plaguelands" 80 58 radius=20 when game is classic

step "TAKE FP Georgia, Light's Hope Chapel (Forever 70.5, 47.5; Classic 80.2, 57.0)."
  label: book0009
  goto "Eastern Plaguelands" 70.5 47.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 80.2 57 radius=20 optional when game is classic
  taxi "Light's Hope Chapel"

step "SET HEARTH at Light's Hope if an innkeeper is available; otherwise use the flight path or ride back to the chapel for departure."
  label: hearthChapel
  goto "Eastern Plaguelands" 70.5 47.5 radius=20 when game is forever
  goto "Eastern Plaguelands" 80.2 57 radius=20 when game is classic
  optional

step "TURN IN [Rapid Escape] to Argent Medic at Light's Hope Chapel." when game is forever and quest 8152 is active
  label: rapidTurn
  goto "Eastern Plaguelands" 70.9 48.3 radius=20 optional
  turnin 8152

step "ACCEPT [Argent Arbiter] from Argent Medic." when game is forever and quest 8152 is completed and quest 97986 is not completed and quest 97986 is not active
  label: arbiterAccept
  goto "Eastern Plaguelands" 70.9 48.3 radius=20 optional
  accept 97986

step "ACCEPT [The Elemental Equation] from Archmage Angela Dosantos if offered." when quest 9128 is not completed and quest 9128 is not active
  label: book0019
  goto "Eastern Plaguelands" 71.7 48.7 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 58.3 radius=20 optional when game is classic
  optional
  accept 9128

step "ACCEPT [Cryptstalker Armor Doesn't Make Itself...] from Huntsman Leopold if offered." when quest 9124 is not completed and quest 9124 is not active
  label: book0015
  goto "Eastern Plaguelands" 71.7 49 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 58.6 radius=20 optional when game is classic
  optional
  accept 9124

step "ACCEPT [Bonescythe Digs] from Rohan the Assassin if offered." when quest 9126 is not completed and quest 9126 is not active
  label: book0018
  goto "Eastern Plaguelands" 71.6 48.9 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.4 58.5 radius=20 optional when game is classic
  optional
  accept 9126

step "ACCEPT [Savage Flora] from Rayne at Light's Hope Chapel, if offered." when quest 9136 is not completed and quest 9136 is not active
  label: book0012
  goto "Eastern Plaguelands" 71.7 49.3 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59 radius=20 optional when game is classic
  optional
  accept 9136

step "TURN IN [Duke Nicholas Zverenhoff] to Duke Nicholas Zverenhoff." when quest 6030 is active
  label: book0016
  goto "Eastern Plaguelands" 71.7 50.1 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  turnin 6030

step "TURN IN [Uncle Carlin] to Carlin Redpath." when quest 5241 is active
  label: book0043
  goto "Eastern Plaguelands" 71.7 50.1 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  turnin 5241

step "TURN IN [Brother Carlin] to Carlin Redpath if carried from Chapter 25." when quest 5210 is active and quest 5210 is complete
  label: brotherEarly
  goto "Eastern Plaguelands" 71.7 50.1 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  turnin 5210

step "ACCEPT [Villains of Darrowshire] from Carlin Redpath." when (quest 5210 is completed and quest 5181 is not completed and quest 5181 is not active) and (game is forever)
  label: cp111_villains_accept
  goto "Eastern Plaguelands" 71.7 50.1 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  accept 5181
  note: SKIP [Heroes of Darrowshire]: elite Hearthglen libram; accept manually only if safe.

step "ACCEPT [Defenders of Darrowshire] from Carlin Redpath." when quest 5211 is not completed and quest 5211 is not active and quest 5241 is completed and level >= 50
  label: book0045
  goto "Eastern Plaguelands" 71.7 50.1 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  accept 5211

step "ACCEPT [Zaeldarr the Outcast] from Caretaker Alen." when quest 6021 is not completed and quest 6021 is not active
  label: book0011
  goto "Eastern Plaguelands" 69.9 53.8 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 79.5 63.9 radius=20 optional when game is classic
  accept 6021

step "ACCEPT [The Restless Souls] from Caretaker Alen; outdoor breadcrumb only." when quest 5281 is not completed and quest 5281 is not active and level >= 55 and quest 5282 is not active and quest 5282 is not completed
  label: restlessAccept
  goto "Eastern Plaguelands" 69.9 53.8 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 79.5 63.9 radius=20 optional when game is classic
  accept 5281

step "KILL Plague Ravagers or Blighted Surges for 30 Core of Elements, if collected naturally; do not grind repeatable insignia quests." when quest 9128 is active
  label: book0020
  goto "Eastern Plaguelands" 54.3 68.5 radius=20 when game is forever
  goto "Eastern Plaguelands" 62.2 80.3 radius=20 when game is classic
  optional

step "KILL Scourge at Corin's Crossing and LOOT 7 Living Rot." when quest 6022 is active and quest 6022 is not complete and item 15448 < 1
  label: book0025
  goto "Eastern Plaguelands" 52.3 57.5 radius=20 when game is forever
  goto "Eastern Plaguelands" 60 68 radius=20 when game is classic
  collect 15447 count=7
  note: The rot expires quickly. Gather all 7 within ten minutes, then use the mortar immediately.

step "USE Nathanos's Mortar and Pestle to make Coagulated Rot." when quest 6022 is active and quest 6022 is not complete and item 15447 >= 7 and item 15448 < 1
  label: book0025_use
  use 15454
  collect 15448 count=1 for=6022
  complete 6022
  note: If any Living Rot expired, gather the missing pieces before using the mortar. Carry the finished Coagulated Rot.

step "KILL Cannibal Ghouls, Gibbering Ghouls and Diseased Flayers in Corin's Crossing and Plaguewood. TALK to each friendly spawned Darrowshire Spirit before it disappears; free 15." when quest 5211 is active
  label: book0054
  goto "Eastern Plaguelands" 52.3 57.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 60 68 radius=20 optional when game is classic
  complete 5211
  > KILL Cannibal Ghouls, Gibbering Ghouls and Diseased Flayers in Corin's Crossing and Plaguewood. TALK to each friendly spawned Darrowshire Spirit before it disappears; free 15
  note: At level 53-54, focus on normal level 54-55 Cannibal Ghouls. Do not enter Stratholme or engage elite patrols.

step "LOOT Skull of Horgus underwater in Blackwood Lake; avoid dangerous mobs." when (quest 5181 is active) and (game is forever and item 12956 < 1)
  label: cp111_villain_skull
  goto "Eastern Plaguelands" 44.2 41.2 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 51 50 radius=20 optional when game is classic
  collect 12956 count=1 for=5181

step "LOOT Shattered Sword of Marduk in the Infectis Scar; avoid the nearby spirits." when (quest 5181 is active) and (game is forever and item 12957 < 1)
  label: cp111_villain_sword
  goto "Eastern Plaguelands" 46 54.7 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 53 65 radius=20 optional when game is classic
  collect 12957 count=1 for=5181

step "KILL Zaeldarr in the Undercroft crypt and loot his head." when quest 6021 is active
  label: book0023
  goto "Eastern Plaguelands" 23.1 72.7 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 27.5 84.9 radius=20 optional when game is classic
  complete 6021
  > KILL Zaeldarr in the Undercroft crypt and loot his head

step "ACCEPT [Hameya's Plea] from Torn Scroll inside the Undercroft; mandatory hidden object quest." when (quest 6024 is not completed and quest 6024 is not active) and (game is classic or level >= 54)
  label: book0024
  goto "Eastern Plaguelands" 22.9 72.9 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 27.3 85.2 radius=20 optional when game is classic
  accept 6024
  note: Forever entry: mausoleum at 23.1,73.4; descend the interior stairs via 23.1,73.8 to the Torn Scroll at 22.9,72.9. Retrace the same stairs to daylight. Classic uses the separate coordinate above.

step "ACCEPT [Hidden Treasures] from Pamela only if The Battle of Darrowshire already completed." when quest 5721 is completed and quest 5942 is not completed and quest 5942 is not active
  label: book0034
  goto "Eastern Plaguelands" 31.2 78 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.5 90.8 radius=20 optional when game is classic
  optional
  accept 5942

step "Use Joseph's Key to unlock Joseph's Chest in Darrowshire." when quest 5942 is active
  label: book0035
  goto "Eastern Plaguelands" 30.9 78 radius=20 when game is forever
  goto "Eastern Plaguelands" 36.2 90.8 radius=20 when game is classic
  optional
  complete 5942 when quest 5942 is active

step "TURN IN [Hidden Treasures] to Joseph's Chest." when quest 5942 is active
  label: book0036
  goto "Eastern Plaguelands" 30.9 78 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.2 90.8 radius=20 optional when game is classic
  optional
  turnin 5942

step "TURN IN [To Kill With Purpose] to Nathanos Blightcaller." when quest 6022 is active and quest 6022 is complete
  label: book0040
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  turnin 6022

step "TURN IN [Auntie Marlene] to Marlene Redpath." when quest 5152 is active
  label: auntTurn
  goto "Western Plaguelands" 49.2 78.6 radius=20 optional
  turnin 5152

step "ACCEPT [A Strange Historian] from Marlene Redpath." when game is forever and quest 5152 is completed and level >= 50 and quest 5153 is not active and quest 5153 is not completed
  label: cp156_historian_pick
  goto "Western Plaguelands" 49.17 78.56 radius=20 optional
  accept 5153

step "LOOT Joseph Redpath's Wedding Ring from his monument in the graveyard east of Marlene's house." when game is forever and quest 5153 is active and quest 5153 is not complete
  label: cp156_historian_ring
  goto "Western Plaguelands" 49.7 76.8 radius=20 optional
  complete 5153

step "Approach Andorhal along the western road." when game is forever and ((quest 5153 is active and quest 5153 is complete) or quest 5154 is active or (quest 5154 is completed and quest 5210 is not active and quest 5210 is not completed))
  label: cp156_chromie_approach
  goto "Western Plaguelands" 42.9 85.1 radius=20
  goto "Western Plaguelands" 40 71.6 radius=20
  goto "Western Plaguelands" 39.45 66.76 radius=20
  note: Stay on the western road and out of the central square. Avoid elite patrols.

step "TURN IN [A Strange Historian] to Chromie upstairs in the ruined inn." when game is forever and quest 5153 is active and quest 5153 is complete
  label: cp156_historian_turn
  goto "Western Plaguelands" 39.45 66.76 radius=20 optional
  turnin 5153

step "ACCEPT [The Annals of Darrowshire] from Chromie." when game is forever and quest 5153 is completed and quest 5154 is not completed and quest 5154 is not active
  label: cp156_annals_pick
  goto "Western Plaguelands" 39.45 66.76 radius=20 optional
  accept 5154

step "LOOT the Annals of Darrowshire from the correct Musty Tome in Andorhal town hall." when game is forever and quest 5154 is active and quest 5154 is not complete
  label: cp156_annals_loot
  goto "Western Plaguelands" 43.5 69.5 radius=20 optional
  collect 12900 count=1 for=5154
  complete 5154
  note: Follow the south-west exterior to the south-west doorway. Avoid Araj and the Fallen Hero north of the hall. Choose the book with evenly shaded light pages; sharply divided white and grey pages are traps. Exit through the same doorway. Do not fight elites.

step "TURN IN [The Annals of Darrowshire] to Chromie upstairs in the inn." when game is forever and quest 5154 is active and quest 5154 is complete
  label: cp156_annals_turn
  goto "Western Plaguelands" 39.45 66.76 radius=20 optional
  turnin 5154

step "ACCEPT [Brother Carlin] from Chromie." when game is forever and quest 5154 is completed and quest 5210 is not completed and quest 5210 is not active
  label: cp156_carlin_pick
  goto "Western Plaguelands" 39.45 66.76 radius=20 optional
  accept 5210

step "Leave Andorhal along the western road." when game is forever
  label: cp156_chromie_exit
  requires: cp156_chromie_approach
  goto "Western Plaguelands" 40 71.6 radius=20
  goto "Western Plaguelands" 42.9 85.1 radius=20
  note: Retrace the approach; continue east toward the Plaguelands road.

step "ACCEPT [A Strange Historian] from Marlene Redpath if you can safely enter Andorhal." when game is classic and quest 5152 is completed and level >= 50 and quest 5153 is not active and quest 5153 is not completed
  label: historianAccept
  goto "Western Plaguelands" 49.2 78.6 radius=20 optional
  optional
  accept 5153
  note: Elite-tagged delivery, no elite kill required. Use the northern approach to the ruined inn, avoid patrols, and defer if unsafe.

step "LOOT Joseph Redpath's Wedding Ring from his monument in the graveyard east of Marlene's house." when game is classic and quest 5153 is active and quest 5153 is not complete
  label: ring
  goto "Western Plaguelands" 49.7 76.8 radius=20 optional
  complete 5153 when quest 5153 is active
  optional

step "TURN IN [A Strange Historian] to Chromie in the ruined Andorhal inn." when game is classic and (quest 5153 is active) and quest 5153 is complete
  label: historianTurn
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  turnin 5153
  optional

step "ACCEPT [The Annals of Darrowshire] from Chromie." when game is classic and quest 5153 is completed and quest 5154 is not completed and quest 5154 is not active
  label: annalsAccept
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  accept 5154
  optional

step "Inspect the Musty Tomes in Andorhal town hall. Loot the true Annals of Darrowshire; incorrect books can summon hostile guardians." when game is classic and (quest 5154 is active) and quest 5154 is active and quest 5154 is not complete
  label: annalsLoot
  goto "Western Plaguelands" 43 69 radius=20 optional
  collect 12900 count=1 for=5154
  optional

step "TURN IN [The Annals of Darrowshire] to Chromie." when game is classic and (quest 5154 is active) and quest 5154 is complete
  label: annalsTurn
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  turnin 5154
  optional

step "ACCEPT [Brother Carlin] from Chromie; carry east to Carlin." when game is classic and quest 5154 is completed and quest 5210 is not completed and quest 5210 is not active
  label: brotherAccept
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  accept 5210
  optional

step "TURN IN [The Restless Souls] to Egan in the small house near Terrordale; no dungeon required for this breadcrumb." when quest 5281 is active
  label: restlessTurn
  goto "Eastern Plaguelands" 11 25.9 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 14 33 radius=20 optional when game is classic
  turnin 5281
  note: SKIP Egan's second [The Restless Souls]. It requires Stratholme.

step "ACCEPT [Augustus' Receipt Book] from Augustus the Touched in the same house as Egan." when quest 6164 is not completed and quest 6164 is not active
  label: augustusAccept
  goto "Eastern Plaguelands" 11.3 26.4 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 14.4 33.5 radius=20 optional when game is classic
  accept 6164

step "LOOT Augustus's Receipt Book upstairs in the ruined inn at Terrordale." when quest 6164 is active
  label: augustusBook
  goto "Eastern Plaguelands" 14.5 25.9 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 18 33 radius=20 optional when game is classic
  complete 6164
  > LOOT Augustus's Receipt Book upstairs in the ruined inn at Terrordale

step "TURN IN [Augustus' Receipt Book] to Augustus the Touched." when quest 6164 is active
  label: augustusTurn
  goto "Eastern Plaguelands" 11.3 26.4 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 14.4 33.5 radius=20 optional when game is classic
  turnin 6164

step "Collect 30 Crypt Fiend Parts from non-elite crypt fiends while traversing the northwestern undead areas, if quest is active." when quest 9124 is active
  label: book0046
  goto "Eastern Plaguelands" 34.5 42.5 radius=20 when game is forever
  goto "Eastern Plaguelands" 40.2 51.4 radius=20 when game is classic
  optional

step "Collect 30 Bone Fragments from non-elite skeletons and other eligible undead while doing the northern circuit." when quest 9126 is active
  label: book0047
  goto "Eastern Plaguelands" 32.9 28.6 radius=20 when game is forever
  goto "Eastern Plaguelands" 38.4 36 radius=20 when game is classic
  optional

step "Northern plaguebeasts" when (quest 5542 is active) or (quest 6042 is active)
  label: north_plaguebeasts
  goto "Eastern Plaguelands" 43.3 29.5 radius=45 optional when (quest 5542 is active) and (game is forever)
  goto "Eastern Plaguelands" 49.9 37 radius=45 optional when (quest 5542 is active) and (game is classic)
  complete 5542 objective=3 when quest 5542 is active
  > Kill 5 Frenzied Plaguehounds
  note: At level 53, choose level 57 normal Frenzied Plaguehounds; avoid level 58 and elite patrols. Pull singly.
  goto "Eastern Plaguelands" 43.9 32.2 radius=45 optional when (quest 6042 is active) and (game is forever)
  goto "Eastern Plaguelands" 50.6 40 radius=45 optional when (quest 6042 is active) and (game is classic)
  complete 6042 objective=2 when quest 6042 is active
  > Kill 10 Monstrous Plaguebats

step "TURN IN [Argent Arbiter] to Argent Medic at the camp northwest of Blackwood Lake." when game is forever and quest 97986 is active
  label: arbiterTurn
  goto "Eastern Plaguelands" 34.9 28.1 radius=20 optional
  turnin 97986

step "ACCEPT [Bleeding Edge] from Argent Medic." when game is forever and quest 97986 is completed and quest 98109 is not completed and quest 98109 is not active
  label: bleedingAccept
  goto "Eastern Plaguelands" 34.9 28.1 radius=20 optional
  accept 98109

step "TURN IN [Troubled Spirits of Kel'Theril] to Aurora Skycaller." when quest 5245 is active
  label: book0010
  goto "Eastern Plaguelands" 46.5 16 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 53.5 22 radius=20 optional when game is classic
  turnin 5245

step "Quel'Lithien Lodge objectives" when (quest 6133 is active)
  label: quel_lithien_combined
  goto "Eastern Plaguelands" 46.3 12.5 radius=45 optional when (quest 6133 is active) and (game is forever)
  goto "Eastern Plaguelands" 53.3 18.1 radius=45 optional when (quest 6133 is active) and (game is classic)
  complete 6133 objective="Pathstrider" when quest 6133 is active
  > Kill 8 Pathstriders
  goto "Eastern Plaguelands" 45.3 12.9 radius=45 optional when (quest 6133 is active) and (game is forever)
  goto "Eastern Plaguelands" 52.2 18.5 radius=45 optional when (quest 6133 is active) and (game is classic)
  complete 6133 objective="Ranger" when quest 6133 is active
  > Kill 8 Rangers
  goto "Eastern Plaguelands" 45.5 12.8 radius=45 optional when (quest 6133 is active) and (game is forever)
  goto "Eastern Plaguelands" 52.4 18.4 radius=45 optional when (quest 6133 is active) and (game is classic)
  complete 6133 objective="Woodsman" when quest 6133 is active
  > Kill 8 Woodsmen
  goto "Eastern Plaguelands" 45.2 12.7 radius=45 optional when (quest 6133 is active) and (game is forever)
  goto "Eastern Plaguelands" 52.1 18.3 radius=45 optional when (quest 6133 is active) and (game is classic)
  complete 6133 objective="Registry" when quest 6133 is active
  > Loot the Quel'Thalas Registry
  note: Rangers reach level 59-60; do not force those pulls at 54. Prefer level 56+ and single normal targets; avoid elite guards.

step "TURN IN [Bleeding Edge] to Adon on the road northwest of Northdale." when game is forever and quest 98109 is active
  label: bleedingTurn
  goto "Eastern Plaguelands" 50.9 11.7 radius=20 optional
  turnin 98109

step "ACCEPT [Orgrimmar's Windshapers] from Adon; carry to the Windshapers in Orgrimmar for Chapter 27." when game is forever and quest 98109 is completed and quest 97988 is not completed and quest 97988 is not active
  label: windAccept
  goto "Eastern Plaguelands" 50.9 11.7 radius=20 optional
  accept 97988

step "KILL Infiltrator Hameya in Zul'Mashar and loot Hameya's Key. Pull singly and clear nearby trolls. Level 60 named target; defer until level 56+ if necessary." when quest 6024 is active
  label: book0053
  goto "Eastern Plaguelands" 62.2 13.3 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 71 19 radius=20 optional when game is classic
  collect 15767 count=1 for=6024
  complete 6024

step "TURN IN [Zaeldarr the Outcast] to Caretaker Alen." when quest 6021 is active and quest 6021 is complete
  label: book0042
  goto "Eastern Plaguelands" 69.9 53.8 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 79.5 63.9 radius=20 optional when game is classic
  turnin 6021

step "ACCEPT [The Restless Souls] from Caretaker Alen; outdoor breadcrumb only." when quest 5281 is not completed and quest 5281 is not active and level >= 55 and quest 5282 is not active and quest 5282 is not completed
  label: cp37_restless_retry
  goto "Eastern Plaguelands" 69.9 53.8 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 79.5 63.9 radius=20 optional when game is classic
  accept 5281

step "TURN IN [Brother Carlin] to Carlin Redpath." when quest 5210 is active
  label: brotherTurn
  goto "Eastern Plaguelands" 71.7 50.1 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  turnin 5210

step "ACCEPT [Villains of Darrowshire] from Carlin Redpath." when quest 5210 is completed and quest 5181 is not completed and quest 5181 is not active
  label: villainsAccept
  goto "Eastern Plaguelands" 71.7 50.1 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  accept 5181
  note: SKIP [Heroes of Darrowshire]: elite Hearthglen libram; accept manually only if safe.

step "LOOT Skull of Horgus underwater in Blackwood Lake; avoid dangerous mobs." when (quest 5181 is active) and (game is classic or item 12956 < 1)
  label: villainSkull
  goto "Eastern Plaguelands" 44.2 41.2 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 51 50 radius=20 optional when game is classic
  collect 12956 count=1 for=5181

step "LOOT Shattered Sword of Marduk in the Infectis Scar; avoid the nearby spirits." when (quest 5181 is active) and (game is classic or item 12957 < 1)
  label: villainSword
  goto "Eastern Plaguelands" 46 54.7 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 53 65 radius=20 optional when game is classic
  collect 12957 count=1 for=5181

step "TURN IN [Villains of Darrowshire] to Carlin Redpath." when quest 5181 is active and quest 5181 is complete
  label: villainsTurn
  goto "Eastern Plaguelands" 71.7 50.1 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  turnin 5181

step "TURN IN [Heroes of Darrowshire] to Carlin Redpath only if objectives already safely completed." when (quest 5168 is active and quest 5168 is complete) and quest 5168 is complete
  label: heroesTurn
  goto "Eastern Plaguelands" 71.7 50.1 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  optional
  turnin 5168

step "ACCEPT [Marauders of Darrowshire] from Carlin Redpath only after required Darrowshire prerequisites." when quest 5168 is completed and quest 5181 is completed and quest 5206 is not completed and quest 5206 is not active
  label: book0017
  goto "Eastern Plaguelands" 71.7 50.1 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  accept 5206

step "KILL Scourge Champions and eligible undead for Fetid Skulls. USE the Mystic Crystal on each until you have 5 Resonating Skulls; keep free bag slots." when quest 5206 is active
  label: book0029
  goto "Eastern Plaguelands" 66.7 41.2 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 76 50 radius=20 optional when game is classic
  use 13156
  collect 13155 count=5 for=5206

step "TURN IN [Marauders of Darrowshire] to Carlin Redpath." when quest 5206 is active and quest 5206 is complete
  label: book0044
  goto "Eastern Plaguelands" 71.7 50.1 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  turnin 5206

step "TURN IN [Defenders of Darrowshire] to Carlin Redpath." when quest 5211 is active and quest 5211 is complete
  label: book0058
  goto "Eastern Plaguelands" 71.7 50.1 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  turnin 5211

step "Collect 30 Savage Fronds only from eligible plant enemies during the planned route; carry the quest if short rather than forcing an unrelated grind." when quest 9136 is active
  label: book0013
  goto "Eastern Plaguelands" 54.1 68.3 radius=20 when game is forever
  goto "Eastern Plaguelands" 62 80 radius=20 when game is classic
  optional

step "TURN IN [Savage Flora] to Rayne if complete." when quest 9136 is active and quest 9136 is complete
  label: book0014
  goto "Eastern Plaguelands" 71.7 49.3 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59 radius=20 optional when game is classic
  optional
  turnin 9136

step "TURN IN [Cryptstalker Armor Doesn't Make Itself...] to Huntsman Leopold if complete." when quest 9124 is active and quest 9124 is complete
  label: book0055
  goto "Eastern Plaguelands" 71.7 49 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 58.6 radius=20 optional when game is classic
  optional
  turnin 9124

step "TURN IN [Bonescythe Digs] to Rohan the Assassin if complete." when quest 9126 is active and quest 9126 is complete
  label: book0056
  goto "Eastern Plaguelands" 71.6 48.9 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.4 58.5 radius=20 optional when game is classic
  optional
  turnin 9126

step "TURN IN [The Elemental Equation] to Archmage Angela Dosantos if complete." when quest 9128 is active and quest 9128 is complete
  label: book0057
  goto "Eastern Plaguelands" 71.7 48.7 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 58.3 radius=20 optional when game is classic
  optional
  turnin 9128

step "TURN IN [Hameya's Plea] to Mound of Dirt beside the broken cart behind the Undercroft; use Hameya's Key." when quest 6024 is active and quest 6024 is complete
  label: book0059
  goto "Eastern Plaguelands" 23.5 73.8 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 28 86.2 radius=20 optional when game is classic
  turnin 6024

step "TURN IN [Un-Life's Little Annoyances] to Nathanos Blightcaller." when quest 6042 is active and quest 6042 is complete
  label: book0041
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  turnin 6042

step "TURN IN [The Ranger Lord's Behest] to Nathanos Blightcaller." when quest 6133 is active and quest 6133 is complete
  label: book0066
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  turnin 6133
  note: SKIP [Duskwing, Oh How I Hate Thee...] and [The Corpulent One]: elite targets.

step "ACCEPT [The Call to Command] from Nathanos Blightcaller if unlocked after the elite follow-ups; carry to Varimathras." when quest 6135 is completed and quest 6136 is completed and quest 6144 is not completed and quest 6144 is not active
  label: book0067
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  optional
  accept 6144

step "TURN IN [The Restless Souls] to Egan in the small house near Terrordale; no dungeon required for this breadcrumb." when quest 5281 is active
  label: cp37_restless_late_turn
  goto "Eastern Plaguelands" 11 25.9 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 14 33 radius=20 optional when game is classic
  turnin 5281
  note: SKIP Egan's second [The Restless Souls]. It requires Stratholme.

step "GO TO West to Tirion Fordring (Forever 5.2, 35.6; Classic 7.6, 43.7)."
  label: book0060
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 when game is classic

step "TURN IN [Demon Dogs] to Tirion Fordring." when quest 5542 is active and quest 5542 is complete
  label: book0061
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  turnin 5542

step "TURN IN [Blood Tinged Skies] to Tirion Fordring." when quest 5543 is active and quest 5543 is complete
  label: book0062
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  turnin 5543

step "TURN IN [Carrion Grubbage] to Tirion Fordring." when quest 5544 is active and quest 5544 is complete
  label: book0063
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  turnin 5544

step "ACCEPT [Redemption] from Tirion Fordring." when quest 5542 is completed and quest 5543 is completed and quest 5544 is completed and quest 5742 is not completed and quest 5742 is not active
  label: book0064
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  accept 5742

step "Speak to Tirion, choose the dialogue, and listen to his story until complete." when quest 5742 is active and quest 5742 is not complete
  label: redemptionTalk
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 when game is classic
  complete 5742

step "TURN IN [Redemption] to Tirion Fordring." when quest 5742 is active and quest 5742 is complete
  label: book0065
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  turnin 5742

step "ACCEPT [Of Forgotten Memories] from Tirion Fordring." when quest 5742 is completed and quest 5781 is not completed and quest 5781 is not active
  label: memoryAccept
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  optional
  accept 5781

step "If safe, interact with Tirion's grave at the Undercroft and defeat the dwarven ambush for Taelan's Hammer; defer if the multi-mob fight is unsafe." when quest 5781 is active
  label: memoryHammer
  goto "Eastern Plaguelands" 23.5 73.7 radius=20 when game is forever
  goto "Eastern Plaguelands" 28 86 radius=20 when game is classic
  optional

step "TURN IN [Of Forgotten Memories] to Tirion Fordring." when quest 5781 is active and quest 5781 is complete
  label: memoryTurn
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  optional
  turnin 5781

step "ACCEPT [Of Lost Honor] from Tirion Fordring." when quest 5781 is completed and quest 5845 is not completed and quest 5845 is not active
  label: honorAccept
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  accept 5845

step "LOOT Symbol of Lost Honor in the waters at Northdale." when quest 5845 is active
  label: honorLoot
  goto "Eastern Plaguelands" 62.2 26.8 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 71 34 radius=20 optional when game is classic
  complete 5845
  > LOOT Symbol of Lost Honor in the waters at Northdale

step "TURN IN [Of Lost Honor] to Tirion Fordring." when quest 5845 is active and quest 5845 is complete
  label: honorTurn
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  turnin 5845

step "ACCEPT [Of Love and Family] from Tirion Fordring." when quest 5845 is completed and quest 5846 is not completed and quest 5846 is not active
  label: familyAccept
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  accept 5846

step "TURN IN [Of Love and Family] to Artist Renfray outside Scholomance on Caer Darrow." when quest 5846 is active
  label: familyTurn
  goto "Western Plaguelands" 65.7 75.4 radius=20 optional
  turnin 5846
  note: SKIP the next [Of Love and Family]: Stratholme dungeon.

step "ACCEPT [To Kill With Purpose] from Nathanos Blightcaller at Marris Stead." when quest 6022 is not completed and quest 6022 is not active and game is forever and level >= 54
  label: cp111_late_book0005
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  accept 6022

step "ACCEPT [Un-Life's Little Annoyances] from Nathanos Blightcaller at Marris Stead." when quest 6042 is not completed and quest 6042 is not active and game is forever and level >= 54
  label: cp111_late_book0006
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  accept 6042

step "ACCEPT [The Ranger Lord's Behest] from Nathanos Blightcaller at Marris Stead." when quest 6133 is not completed and quest 6133 is not active and game is forever and level >= 54
  label: cp111_late_book0007
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  accept 6133

step "ACCEPT [Hameya's Plea] from Torn Scroll inside the Undercroft; mandatory hidden object quest." when quest 6024 is not completed and quest 6024 is not active and game is forever and level >= 54
  label: cp111_late_book0024
  goto "Eastern Plaguelands" 22.9 72.9 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 27.3 85.2 radius=20 optional when game is classic
  accept 6024
  note: Forever: enter the mausoleum at 23.1,73.4, descend the interior stairs via 23.1,73.8 and follow the passage to the Torn Scroll at 22.9,72.9. Retrace the stairs to daylight; do not open the outdoor dirt mounds yet.

step "KILL 20 Noxious Plaguebats while heading east." when (quest 6042 is active) and (game is forever and quest 6042 is not complete)
  label: cp111_late_book0026
  goto "Eastern Plaguelands" 41.9 53.8 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 48.4 63.9 radius=20 optional when game is classic
  complete 6042 objective="Noxious Plaguebat"
  > Kill 20 Noxious Plaguebats

step "KILL Scourge at Corin's Crossing and LOOT 7 Living Rot." when game is forever and quest 6022 is active and quest 6022 is not complete and item 15448 < 1
  label: cp111_late_book0025
  goto "Eastern Plaguelands" 52.3 57.5 radius=20 when game is forever
  goto "Eastern Plaguelands" 60 68 radius=20 when game is classic
  collect 15447 count=7
  note: The rot expires quickly. Gather all 7 within ten minutes, then use the mortar immediately.

step "USE Nathanos's Mortar and Pestle to make Coagulated Rot." when game is forever and quest 6022 is active and quest 6022 is not complete and item 15447 >= 7 and item 15448 < 1
  label: cp111_late_book0025_use
  use 15454
  collect 15448 count=1 for=6022
  complete 6022
  note: If any Living Rot expired, gather the missing pieces before using the mortar. Carry the finished Coagulated Rot.

step "KILL 10 Monstrous Plaguebats during the northern recovery circuit." when game is forever and quest 6042 is active and quest 6042 is not complete
  label: cp111_late_north_bats
  goto "Eastern Plaguelands" 43.9 32.2 radius=45 optional when (quest 6042 is active) and (game is forever)
  goto "Eastern Plaguelands" 50.6 40 radius=45 optional when (quest 6042 is active) and (game is classic)
  complete 6042 objective=2 when quest 6042 is active
  > Kill 10 Monstrous Plaguebats

step "Quel'Lithien Lodge objectives" when ((quest 6133 is active)) and (game is forever and quest 6133 is not complete)
  label: cp111_late_quel_lithien
  goto "Eastern Plaguelands" 46.3 12.5 radius=45 optional when (quest 6133 is active) and (game is forever)
  goto "Eastern Plaguelands" 53.3 18.1 radius=45 optional when (quest 6133 is active) and (game is classic)
  complete 6133 objective="Pathstrider" when quest 6133 is active
  > Kill 8 Pathstriders
  goto "Eastern Plaguelands" 45.3 12.9 radius=45 optional when (quest 6133 is active) and (game is forever)
  goto "Eastern Plaguelands" 52.2 18.5 radius=45 optional when (quest 6133 is active) and (game is classic)
  complete 6133 objective="Ranger" when quest 6133 is active
  > Kill 8 Rangers
  goto "Eastern Plaguelands" 45.5 12.8 radius=45 optional when (quest 6133 is active) and (game is forever)
  goto "Eastern Plaguelands" 52.4 18.4 radius=45 optional when (quest 6133 is active) and (game is classic)
  complete 6133 objective="Woodsman" when quest 6133 is active
  > Kill 8 Woodsmen
  goto "Eastern Plaguelands" 45.2 12.7 radius=45 optional when (quest 6133 is active) and (game is forever)
  goto "Eastern Plaguelands" 52.1 18.3 radius=45 optional when (quest 6133 is active) and (game is classic)
  complete 6133 objective="Registry" when quest 6133 is active
  > Loot the Quel'Thalas Registry
  note: Rangers reach level 59-60; do not force those pulls at 54. Prefer level 56+ and single normal targets; avoid elite guards.

step "KILL Infiltrator Hameya in Zul'Mashar and loot Hameya's Key. Pull singly and clear nearby trolls. Level 60 named target; defer until level 56+ if necessary." when (quest 6024 is active) and (game is forever and quest 6024 is not complete)
  label: cp111_late_hameya
  goto "Eastern Plaguelands" 62.2 13.3 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 71 19 radius=20 optional when game is classic
  collect 15767 count=1 for=6024
  complete 6024

step "TURN IN [Hameya's Plea] to Mound of Dirt beside the broken cart behind the Undercroft; use Hameya's Key." when (quest 6024 is active and quest 6024 is complete) and (game is forever)
  label: cp111_late_book0059
  goto "Eastern Plaguelands" 23.5 73.8 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 28 86.2 radius=20 optional when game is classic
  turnin 6024

step "TURN IN [To Kill With Purpose] to Nathanos Blightcaller." when (quest 6022 is active and quest 6022 is complete) and (game is forever)
  label: cp111_late_book0040
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  turnin 6022

step "TURN IN [Un-Life's Little Annoyances] to Nathanos Blightcaller." when (quest 6042 is active and quest 6042 is complete) and (game is forever)
  label: cp111_late_book0041
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  turnin 6042

step "TURN IN [The Ranger Lord's Behest] to Nathanos Blightcaller." when (quest 6133 is active and quest 6133 is complete) and (game is forever)
  label: cp111_late_book0066
  goto "Eastern Plaguelands" 22.2 63.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 26.5 74.7 radius=20 optional when game is classic
  turnin 6133
  note: SKIP [Duskwing, Oh How I Hate Thee...] and [The Corpulent One]: elite targets.

step "Return to Georgia at Light's Hope Chapel. On Classic, fly to Undercity."
  label: departure
  note: Chapter 27 handoff | Undercity, Orgrimmar, Thunder Bluff and Silithus. On WoW Forever, Chapter 26a Mount Hyjal loads next and starts at the Light's Hope flight master; it ends in Undercity for Chapter 27.
  goto "Eastern Plaguelands" 70.5 47.5 radius=20 when game is forever
  goto "Eastern Plaguelands" 80.2 57 radius=20 optional when game is classic
  fly "Undercity" when game is classic
]])
