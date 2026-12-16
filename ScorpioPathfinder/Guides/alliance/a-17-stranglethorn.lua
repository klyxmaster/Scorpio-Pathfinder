ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 146 "Messenger to Darkshire"
  quest 207 "Kurzen's Mystery"
  quest 331 "Report to Doren"
  quest 330 "Patrol Schedules"
  quest 178 "Theocritus' Retrieval"
  quest 1077 "Special Delivery for Gaxim"
  quest 1076 "Devils in Westfall"
  quest 542 "Return to Milton"
  quest 347 "Rethban Ore"
  quest 346 "Return to Kristoff"
  quest 336 "A Noble Brew"
  quest 1447 "The Missing Diplomat"
  quest 1274 "The Missing Diplomat"
  quest 1248 "The Missing Diplomat"
  quest 1247 "The Missing Diplomat"
  quest 1246 "The Missing Diplomat"
  quest 1245 "The Missing Diplomat"
  quest 1244 "The Missing Diplomat"
  quest 1243 "The Missing Diplomat"
  quest 1242 "The Missing Diplomat"
  quest 1241 "The Missing Diplomat"
  quest 342 "Chapter IV"
  quest 341 "Chapter III"
  quest 340 "Chapter II"
  quest 339 "Chapter I"
  quest 93928 "Of Mice and Milk"
  quest 69 "The Legend of Stalvan"
  quest 70 "The Legend of Stalvan"
  quest 72 "The Legend of Stalvan"
  quest 74 "The Legend of Stalvan"
  quest 75 "The Legend of Stalvan"
  quest 78 "The Legend of Stalvan"
  quest 79 "The Legend of Stalvan"
  quest 80 "The Legend of Stalvan"
  quest 97 "The Legend of Stalvan"
  quest 98 "The Legend of Stalvan"
  quest 335 "A Noble Brew"
  item 910 "An Undelivered Letter"
  item 921 "A Faded Journal Page"
  item 3629 "Mistmantle Family Ring"
  item 2784 "Musquash Root"
  item 2779 "Tear of Tilloa"
  zone 1429 "Elwynn Forest"
  zone 1433 "Redridge Mountains"
  quest 195 "Raptor Mastery"
  quest 192 "Panther Mastery"
  quest 187 "Tiger Mastery"
  quest 191 "Panther Mastery"
  quest 186 "Tiger Mastery"
  quest 194 "Raptor Mastery"
  quest 190 "Panther Mastery"
  quest 185 "Tiger Mastery"
  quest 538 "Southshore"
  quest 337 "An Old History Book"
  quest 338 "The Green Hills of Stranglethorn"
  zone 1431 "Duskwood"
  zone 1434 "Stranglethorn Vale"
  zone 1453 "Stormwind City"
  quest 200 "Bookie Herod"
  quest 203 "The Second Rebellion"
  quest 204 "Bad Medicine"
  quest 215 "Jungle Secrets"
  quest 328 "The Hidden Key"
  quest 329 "The Spy Revealed!"
  quest 583 "Welcome to the Jungle"
  quest 269 "Seeking Wisdom"
  quest 270 "The Doomed Fleet"
  quest 95786 "An Acquaintance in Southshore"

guide a-17-stranglethorn
title: Chapter 17: Stranglethorn Vale, Visit 1 (29-31)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 29-31
version: 12
next: a-18-wetlands

step "GO TO From Darkshire, follow the road west to the southern Stranglethorn Vale junction and south to Rebel Camp."
  label: book0814
  goto "Duskwood" 44 88 radius=20

step "ACCEPT [The Second Rebellion] from Sergeant Yohwa." when level >= 30 and quest 203 is not completed and quest 203 is not active
  label: book0815
  goto "Stranglethorn Vale" 38.0 3.3 radius=20 optional
  note: Minimum level 30. If below 30, the expedition hunts come first, followed by another pickup opportunity.
  accept 203

step "ACCEPT [Bad Medicine] from Sergeant Yohwa." when level >= 30 and quest 204 is not completed and quest 204 is not active
  label: book0816
  goto "Stranglethorn Vale" 38.0 3.3 radius=20 optional
  accept 204

step "ACCEPT [Jungle Secrets] from Private Thorsen." when (quest 215 is not completed and quest 215 is not active) and level >= 30
  label: book0817
  optional
  goto "Stranglethorn Vale" 38.0 3.4 radius=20 optional
  note: This hidden quest requires level 30 and saving Thorsen from two Kurzen Agents. Follow his patrol from Rebel Camp and defend him when the ambush occurs; accept after he thanks you.
  accept 215

step "TURN IN [Jungle Secrets] to Lieutenant Doren." when quest 215 is active
  label: book0818
  goto "Stranglethorn Vale" 38.0 3.0 radius=20 optional
  turnin 215

step "ACCEPT [Bookie Herod] from Lieutenant Doren." when (quest 200 is not completed and quest 200 is not active) and quest 215 is completed
  label: book0819
  goto "Stranglethorn Vale" 38.0 3.0 radius=20 optional
  accept 200

step "TURN IN [Of Mice and Milk] to Hemet Nesingwary." when game is forever and quest 93928 is active and quest 93928 is complete
  label: spf17_93928_turnin
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  note: If the hand-in marker is missing, continue with the camp quests.
  turnin 93928
  note: SKIP Welcome to the Jungle below level 28. The first three hunting chains are recovered on the Chapter 24 camp visit if unavailable now.

step "SKIP the Nesingwary hunt pickups below level 28; continue the existing route." when level < 28 and quest 583 is not completed and quest 583 is not active
  label: cp57_hunts_low
  note: Chapter 24 includes a recovery circuit for any unfinished first hunts.

step "ACCEPT [Welcome to the Jungle] from Barnil Stonepot." when level >= 28 and quest 583 is not completed and quest 583 is not active
  label: book0820
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 583

step "TURN IN [Welcome to the Jungle] to Hemet Nesingwary." when quest 583 is active
  label: book0821
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 583

step "ACCEPT [Raptor Mastery] from Hemet Nesingwary." when (quest 194 is not completed and quest 194 is not active) and quest 583 is completed
  label: book0824
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  note: This first Raptor Mastery quest requires level 28. Combine its western hunting area with the second tiger and panther hunts.
  accept 194

step "ACCEPT [Tiger Mastery] from Ajeck Rouack." when (quest 185 is not completed and quest 185 is not active) and quest 583 is completed
  label: book0822
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  accept 185

step "ACCEPT [Panther Mastery] from Sir S. J. Erlgadin." when (quest 190 is not completed and quest 190 is not active) and quest 583 is completed
  label: book0823
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  accept 190

step "ACCEPT [The Green Hills of Stranglethorn] from Barnil Stonepot." when (level >= 30 and quest 338 is not completed and quest 338 is not active) and quest 583 is completed and ((item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1) or (item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1) or (item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1) or (item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1) or quest 339 is completed or quest 340 is completed or quest 341 is completed or quest 342 is completed)
  label: book0824a
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  note: Save unique pages from Kurzen mobs and other STV humanoids. Collect pages 1,4,6,8; 10,11,14,16; 18,20,21,24; 25,26,27. Turn in any completed chapter during camp visits. Save spare pages for the Chapter 24 return. Barnil only offers this after your introduction to Hemet.
  accept 338

step "ACCEPT [Chapter I] from Barnil Stonepot." when (quest 338 is active and quest 339 is not active and quest 339 is not completed) and item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1
  label: spf17_339_accept
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 339
  note: Save pages 1, 4, 6, 8.

step "TURN IN [Chapter I] to Barnil Stonepot." when quest 339 is active and quest 339 is complete
  label: spf17_339_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 339

step "ACCEPT [Chapter II] from Barnil Stonepot." when (quest 338 is active and quest 340 is not active and quest 340 is not completed) and item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1
  label: spf17_340_accept
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 340
  note: Save pages 10, 11, 14, 16.

step "TURN IN [Chapter II] to Barnil Stonepot." when quest 340 is active and quest 340 is complete
  label: spf17_340_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 340

step "ACCEPT [Chapter III] from Barnil Stonepot." when (quest 338 is active and quest 341 is not active and quest 341 is not completed) and item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1
  label: spf17_341_accept
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 341
  note: Save pages 18, 20, 21, 24.

step "TURN IN [Chapter III] to Barnil Stonepot." when quest 341 is active and quest 341 is complete
  label: spf17_341_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 341

step "ACCEPT [Chapter IV] from Barnil Stonepot." when (quest 338 is active and quest 342 is not active and quest 342 is not completed) and item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1
  label: spf17_342_accept
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 342
  note: Save pages 25, 26, 27.

step "TURN IN [Chapter IV] to Barnil Stonepot." when quest 342 is active and quest 342 is complete
  label: spf17_342_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 342

step "TURN IN [The Green Hills of Stranglethorn] to Barnil Stonepot." when quest 338 is active and quest 338 is complete
  label: spf17_338_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  note: Keep any unfinished pages for a later camp visit.
  turnin 338

step "Tiger Mastery and nearby quests" when (quest 185 is active) or (quest 190 is active)
  label: grouped_book0825
  goto "Stranglethorn Vale" 35.5 12.0 radius=20 optional when quest 185 is active
  complete 185 when quest 185 is active
  > KILL 10 Young Stranglethorn Tiger
  goto "Stranglethorn Vale" 40.3 11.2 radius=20 optional when quest 190 is active
  complete 190 when quest 190 is active
  > KILL 10 Young Panther

step "TURN IN [Tiger Mastery] to Ajeck Rouack." when (quest 185 is active) and quest 185 is complete
  label: book0835
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  turnin 185

step "ACCEPT [Tiger Mastery] from Ajeck Rouack." when (quest 186 is not completed and quest 186 is not active) and quest 185 is completed
  label: book0838
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  accept 186

step "TURN IN [Panther Mastery] to Sir S. J. Erlgadin." when (quest 190 is active) and quest 190 is complete
  label: book0836
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  turnin 190

step "ACCEPT [Panther Mastery] from Sir S. J. Erlgadin." when (quest 191 is not completed and quest 191 is not active) and quest 190 is completed
  label: book0839
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  accept 191

step "Tiger Mastery and nearby quests" when (quest 186 is active) or (quest 191 is active) or (quest 194 is active)
  label: grouped_book0840
  goto "Stranglethorn Vale" 29.9 12.0 radius=20 optional when quest 186 is active
  complete 186 when quest 186 is active
  > KILL 10 Stranglethorn Tiger
  goto "Stranglethorn Vale" 29.4 13.1 radius=20 optional when quest 191 is active
  complete 191 when quest 191 is active
  > KILL 10 Panther
  goto "Stranglethorn Vale" 25.8 16.1 radius=20 optional when quest 194 is active
  complete 194 when quest 194 is active
  > KILL 10 Stranglethorn Raptor

step "TURN IN [Tiger Mastery] to Ajeck Rouack." when (quest 186 is active) and quest 186 is complete
  label: book0842
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  turnin 186
  note: SKIP the next [Tiger Mastery] for now; accept at the same camp before the Chapter 24 hunt to keep a quest-log slot free.

step "TURN IN [Panther Mastery] to Sir S. J. Erlgadin." when (quest 191 is active) and quest 191 is complete
  label: book0843
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  turnin 191
  note: SKIP the next [Panther Mastery] for now; accept at the same camp before the Chapter 24 hunt to keep a quest-log slot free.

step "TURN IN [Raptor Mastery] to Hemet Nesingwary." when (quest 194 is active) and quest 194 is complete
  label: book0837
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 194
  note: SKIP the next [Raptor Mastery] for now; accept at the same camp before the Chapter 24 hunt to keep a quest-log slot free.

step "ACCEPT [The Green Hills of Stranglethorn] from Barnil Stonepot." when (level >= 30 and quest 338 is not completed and quest 338 is not active) and quest 583 is completed and ((item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1) or (item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1) or (item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1) or (item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1) or quest 339 is completed or quest 340 is completed or quest 341 is completed or quest 342 is completed)
  label: cp09_pages_book0824a
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  note: Save unique pages from Kurzen mobs and other STV humanoids. Collect pages 1,4,6,8; 10,11,14,16; 18,20,21,24; 25,26,27. Turn in any completed chapter during camp visits. Save spare pages for the Chapter 24 return. Barnil only offers this after your introduction to Hemet.
  accept 338

step "ACCEPT [Chapter I] from Barnil Stonepot." when (quest 338 is active and quest 339 is not active and quest 339 is not completed) and item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1
  label: cp09_pages_spf17_339_accept
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 339
  note: Save pages 1, 4, 6, 8.

step "TURN IN [Chapter I] to Barnil Stonepot." when quest 339 is active and quest 339 is complete
  label: cp09_pages_spf17_339_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 339

step "ACCEPT [Chapter II] from Barnil Stonepot." when (quest 338 is active and quest 340 is not active and quest 340 is not completed) and item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1
  label: cp09_pages_spf17_340_accept
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 340
  note: Save pages 10, 11, 14, 16.

step "TURN IN [Chapter II] to Barnil Stonepot." when quest 340 is active and quest 340 is complete
  label: cp09_pages_spf17_340_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 340

step "ACCEPT [Chapter III] from Barnil Stonepot." when (quest 338 is active and quest 341 is not active and quest 341 is not completed) and item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1
  label: cp09_pages_spf17_341_accept
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 341
  note: Save pages 18, 20, 21, 24.

step "TURN IN [Chapter III] to Barnil Stonepot." when quest 341 is active and quest 341 is complete
  label: cp09_pages_spf17_341_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 341

step "ACCEPT [Chapter IV] from Barnil Stonepot." when (quest 338 is active and quest 342 is not active and quest 342 is not completed) and item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1
  label: cp09_pages_spf17_342_accept
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 342
  note: Save pages 25, 26, 27.

step "TURN IN [Chapter IV] to Barnil Stonepot." when quest 342 is active and quest 342 is complete
  label: cp09_pages_spf17_342_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 342

step "TURN IN [The Green Hills of Stranglethorn] to Barnil Stonepot." when quest 338 is active and quest 338 is complete
  label: cp09_pages_spf17_338_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  note: Keep any unfinished pages for a later camp visit.
  turnin 338

step "ACCEPT [The Second Rebellion] from Sergeant Yohwa." when level >= 30 and quest 203 is not completed and quest 203 is not active
  label: cp09_retry_book0815
  goto "Stranglethorn Vale" 38.0 3.3 radius=20 optional
  note: Minimum level 30. If below 30, the expedition hunts come first, followed by another pickup opportunity.
  accept 203

step "ACCEPT [Bad Medicine] from Sergeant Yohwa." when level >= 30 and quest 204 is not completed and quest 204 is not active
  label: cp09_retry_book0816
  goto "Stranglethorn Vale" 38.0 3.3 radius=20 optional
  accept 204

step "ACCEPT [Jungle Secrets] from Private Thorsen." when (quest 215 is not completed and quest 215 is not active) and level >= 30
  label: cp09_retry_book0817
  optional
  goto "Stranglethorn Vale" 38.0 3.4 radius=20 optional
  note: This hidden quest requires level 30 and saving Thorsen from two Kurzen Agents. Follow his patrol from Rebel Camp and defend him when the ambush occurs; accept after he thanks you.
  accept 215

step "TURN IN [Jungle Secrets] to Lieutenant Doren." when quest 215 is active
  label: cp09_retry_book0818
  goto "Stranglethorn Vale" 38.0 3.0 radius=20 optional
  turnin 215

step "ACCEPT [Bookie Herod] from Lieutenant Doren." when (quest 200 is not completed and quest 200 is not active) and quest 215 is completed
  label: cp09_retry_book0819
  goto "Stranglethorn Vale" 38.0 3.0 radius=20 optional
  accept 200

step "The Second Rebellion and nearby quests" when (quest 203 is active) or (quest 204 is active)
  label: grouped_book0827
  goto "Stranglethorn Vale" 44.8 10.1 radius=20 optional when quest 203 is active
  complete 203 when quest 203 is active
  > KILL 15 Kurzen Jungle Fighter
  goto "Stranglethorn Vale" 44.1 9.4 radius=20 optional when quest 204 is active
  complete 204 objective=1 when quest 204 is active
  > COLLECT 7 Jungle Remedy from Kurzen Medicine Men along the western edge.
  complete 204 objective=2 when quest 204 is active
  > LOOT 1 Venom Fern Extract from Kurzen Supplies.
  note: Avoid the higher-level eastern compound.
  goto "Stranglethorn Vale" 44.5 9.7 radius=20 optional when quest 204 is active

step "TURN IN [Bookie Herod] at Bookie Herod's Records." when quest 200 is active
  label: book0830
  goto "Stranglethorn Vale" 43.7 9.4 radius=20 optional
  turnin 200

step "ACCEPT [The Hidden Key] from Bookie Herod's Records." when (quest 328 is not completed and quest 328 is not active) and quest 200 is completed
  label: book0831
  goto "Stranglethorn Vale" 43.7 9.4 radius=20 optional
  accept 328

step "TURN IN [The Hidden Key] at Bookie Herod's Strongbox." when quest 328 is active
  label: book0832
  optional
  goto "Stranglethorn Vale" 49.6 7.6 radius=20 optional
  note: Enter the Kurzen cave near (45, 7). The strongbox is inside the cave; clear the path carefully. If the high-level mobs are unsafe solo, finish The Hidden Key on the Chapter 24 return rather than forcing it now.
  turnin 328

step "ACCEPT [The Spy Revealed!] from Bookie Herod's Strongbox." when quest 328 is completed and quest 329 is not completed and quest 329 is not active
  label: book0833
  goto "Stranglethorn Vale" 49.6 7.6 radius=20 optional
  accept 329

step "TURN IN [The Second Rebellion] to Sergeant Yohwa." when (quest 203 is active) and quest 203 is complete
  label: book0847
  goto "Stranglethorn Vale" 38.0 3.3 radius=20 optional
  turnin 203

step "TURN IN [Bad Medicine] to Sergeant Yohwa." when (quest 204 is active) and quest 204 is complete
  label: book0848
  goto "Stranglethorn Vale" 38.0 3.3 radius=20 optional
  turnin 204

step "ACCEPT [Kurzen's Mystery] from Brother Nimetz." when quest 207 is not active and quest 207 is not completed and quest 204 is completed
  label: cp09_kurzen_mystery
  goto "Stranglethorn Vale" 37.83 3.56 radius=20 optional
  accept 207
  note: Collect the four legends on the west coast after the Booty Bay pickups.

step "ACCEPT [An Acquaintance in Southshore] from Brother Nimetz." when game is forever and level >= 30 and quest 95786 is not active and quest 95786 is not completed and quest 205 is completed
  label: get95786
  goto "Stranglethorn Vale" 37.83 3.56 radius=20 optional
  accept 95786
  note: Carry the report to Loremaster Dibbs in Chapter 19. If the offer is absent, recheck on the second visit.

step "TURN IN [The Spy Revealed!] to Lieutenant Doren." when quest 329 is active
  label: book0849
  goto "Stranglethorn Vale" 38.0 3.0 radius=20 optional
  note: If the cave route was deferred, retain the active chain for Chapter 24. Finish the two remaining deliveries here in Rebel Camp.
  turnin 329

step "ACCEPT [Patrol Schedules] from Lieutenant Doren." when level >= 30 and quest 330 is not active and quest 330 is not completed and quest 329 is completed
  label: cp09_get330
  goto "Stranglethorn Vale" 38.04 3.01 radius=20 optional
  accept 330

step "TURN IN [Patrol Schedules] to Corporal Sethman." when quest 330 is active
  label: cp09_give330
  goto "Stranglethorn Vale" 37.66 3.39 radius=20 optional
  turnin 330

step "ACCEPT [Report to Doren] from Corporal Sethman." when level >= 30 and quest 331 is not active and quest 331 is not completed and quest 330 is completed
  label: cp09_get331
  goto "Stranglethorn Vale" 37.66 3.39 radius=20 optional
  accept 331

step "TURN IN [Report to Doren] to Lieutenant Doren." when quest 331 is active
  label: cp09_give331
  goto "Stranglethorn Vale" 38.04 3.01 radius=20 optional
  turnin 331

step "RETURN to Darkshire (hearth if ready, otherwise follow the road north and east), then fly to Stormwind."
  label: book0850
  goto "Duskwood" 77.5 44.3 radius=20

step "Fly from Darkshire to Stormwind." when zone is "Duskwood"
  label: flight17
  fly "Stormwind"

step "TURN IN [Seeking Wisdom] to Bishop Farthing in the Cathedral of Light." when quest 269 is active
  label: spf17_269_turnin
  goto "Stormwind City" 39.1 27.9 radius=20 optional when game is classic
  goto "Stormwind City" 50.0 46.1 radius=20 optional when game is forever
  turnin 269

step "ACCEPT [The Doomed Fleet] from Bishop Farthing. Carry it to Glorin Steelbrow in Menethil Harbor (Chapter 18)." when quest 269 is completed and quest 270 is not completed and quest 270 is not active
  label: spf17_270_accept
  goto "Stormwind City" 39.1 27.9 radius=20 optional when game is classic
  goto "Stormwind City" 50.0 46.1 radius=20 optional when game is forever
  accept 270

step "ACCEPT [The Missing Diplomat] from Thomas." when zone is "Stormwind City" and level >= 28 and quest 1274 is not active and quest 1274 is not completed
  label: a17_d1274a
  goto "Stormwind City" 49.64 44.47 radius=20 optional when game is forever
  goto "Stormwind City" 38.7 25.9 radius=20 optional when game is classic
  accept 1274
  note: Thomas walks inside the Cathedral of Light.

step "TURN IN [The Missing Diplomat] to Bishop DeLavey." when zone is "Stormwind City" and quest 1274 is active
  label: a17_d1274t
  goto "Stormwind City" 80.25 44.09 radius=20 optional when game is forever
  goto "Stormwind City" 78.3 25.4 radius=20 optional when game is classic
  turnin 1274

step "ACCEPT [The Missing Diplomat] from Bishop DeLavey." when zone is "Stormwind City" and level >= 28 and quest 1274 is completed and quest 1241 is not active and quest 1241 is not completed
  label: a17_d1241a
  goto "Stormwind City" 80.25 44.09 radius=20 optional when game is forever
  goto "Stormwind City" 78.3 25.4 radius=20 optional when game is classic
  accept 1241

step "TURN IN [The Missing Diplomat] to Jorgen." when zone is "Stormwind City" and quest 1241 is active
  label: a17_d1241t
  goto "Stormwind City" 76.28 85.14 radius=20 optional when game is forever
  goto "Stormwind City" 73.2 78.4 radius=20 optional when game is classic
  turnin 1241

step "ACCEPT [The Missing Diplomat] from Jorgen." when zone is "Stormwind City" and level >= 28 and quest 1241 is completed and quest 1242 is not active and quest 1242 is not completed
  label: a17_d1242a
  goto "Stormwind City" 76.28 85.14 radius=20 optional when game is forever
  goto "Stormwind City" 73.2 78.4 radius=20 optional when game is classic
  accept 1242

step "TURN IN [The Missing Diplomat] to Elling Trias." when zone is "Stormwind City" and quest 1242 is active
  label: a17_d1242t
  goto "Stormwind City" 66.04 74.09 radius=20 optional when game is forever
  goto "Stormwind City" 59.9 64.2 radius=20 optional when game is classic
  turnin 1242

step "ACCEPT [The Missing Diplomat] from Elling Trias." when zone is "Stormwind City" and level >= 28 and quest 1242 is completed and quest 1243 is not active and quest 1243 is not completed
  label: a17_d1243a
  goto "Stormwind City" 66.04 74.09 radius=20 optional when game is forever
  goto "Stormwind City" 59.9 64.2 radius=20 optional when game is classic
  accept 1243

step "TURN IN [An Old History Book] to Milton Sheaf in the Stormwind Keep library." when quest 337 is active
  label: book0850a
  goto "Stormwind City" 74 7.4 radius=20 optional when game is classic
  goto "Stormwind City" 77.06 30.23 radius=20 optional when game is forever
  turnin 337

step "TURN IN [Return to Milton] to Milton Sheaf if already carried." when quest 542 is active and quest 542 is complete
  label: cp61_542_turn
  goto "Stormwind City" 74 7.4 radius=20 optional when game is classic
  goto "Stormwind City" 77.06 30.23 radius=20 optional when game is forever
  turnin 542

step "ACCEPT [Southshore] from Milton Sheaf, if offered. Carry to Chapter 19." when quest 337 is completed and quest 538 is not completed and quest 538 is not active
  label: book0850b
  goto "Stormwind City" 74 7.4 radius=20 optional when game is classic
  goto "Stormwind City" 77.06 30.23 radius=20 optional when game is forever
  note: Forever players have reported the follow-up is not always offered. If unavailable, continue the route; do not wait in the city.
  accept 538

step "TURN IN [Devils in Westfall] to Collin Mauren. [OPTIONAL]" when (quest 1076 is active) and quest 1076 is complete
  label: cp08_devils_turnin
  goto "Stormwind City" 43.1 80.4 radius=20 optional when game is classic
  goto "Stormwind City" 53.1 86.7 radius=20 optional when game is forever
  turnin 1076

step "ACCEPT [Special Delivery for Gaxim] from Collin Mauren; save the Scroll of Messaging for Gaxim in Stonetalon. [OPTIONAL]" when (quest 1077 is not completed and quest 1077 is not active) and quest 1076 is completed
  label: cp08_gaxim_accept
  goto "Stormwind City" 43.1 80.4 radius=20 optional when game is classic
  goto "Stormwind City" 53.1 86.7 radius=20 optional when game is forever
  accept 1077

step "Leave Stormwind through the main gate and follow the road south to Goldshire." when zone is "Stormwind City" and (quest 69 is active or (quest 347 is active and quest 347 is complete) or quest 178 is active)
  label: spf17_stalvan_goldshire
  goto "Elwynn Forest" 32.1 49.3 radius=20
  note: Stalvan chain. Collect the next clue in Goldshire, then return to the city.

step "TURN IN [The Legend of Stalvan] to Innkeeper Farley in the Goldshire inn." when quest 69 is active
  label: spf17_69_turnin
  goto "Elwynn Forest" 43.77 65.80 radius=20 optional
  turnin 69

step "ACCEPT [The Legend of Stalvan] from Innkeeper Farley." when quest 69 is completed and quest 70 is not completed and quest 70 is not active
  label: spf17_70_accept
  goto "Elwynn Forest" 43.77 65.80 radius=20 optional
  accept 70

step "LOOT An Undelivered Letter from the Storage Chest upstairs in the inn." when quest 70 is active and item 910 < 1
  label: spf17_70_letter
  goto "Elwynn Forest" 44.29 65.82 radius=20 optional
  collect 910 count=1 for=70

step "TURN IN [Rethban Ore] to Brother Paxton." when zone is "Elwynn Forest" and quest 347 is active and quest 347 is complete
  label: spf16_t347
  goto "Elwynn Forest" 49.61 40.41 radius=20 optional
  turnin 347
  note: Follow the north road from Goldshire to Northshire Abbey. Find Brother Paxton upstairs.

step "ACCEPT [Return to Kristoff] from Brother Paxton." when zone is "Elwynn Forest" and level >= 20 and quest 347 is completed and quest 346 is not active and quest 346 is not completed
  label: spf16_a346
  goto "Elwynn Forest" 49.61 40.41 radius=20 optional
  accept 346

step "TURN IN [Theocritus' Retrieval] to Theocritus at the Tower of Azora." when zone is "Elwynn Forest" and quest 178 is active and quest 178 is complete
  label: cp08_pendant_turnin
  goto "Elwynn Forest" 65.23 69.71 radius=20 optional
  turnin 178
  note: Follow the east road from Goldshire and use the tower stairs; return west toward Stormwind after delivery.

step "Follow the road north back to Stormwind." when zone is "Elwynn Forest"
  label: spf17_stalvan_sw_return
  goto "Elwynn Forest" 32.1 49.3 radius=20
  enter "Stormwind City"

step "TURN IN [The Legend of Stalvan] to Caretaker Folsom at the Stormwind cemetery." when quest 70 is active
  label: spf17_70_turnin
  goto "Stormwind City" 42.57 72.35 radius=20 optional when game is forever
  turnin 70

step "TURN IN [Return to Kristoff] to Brother Kristoff." when zone is "Stormwind City" and quest 346 is active
  label: spf16_t346
  goto "Stormwind City" 55.05 54.14 radius=20 optional when game is forever
  goto "Stormwind City" 45.7 38.4 radius=20 optional when game is classic
  turnin 346

step "ACCEPT [The Legend of Stalvan] from Caretaker Folsom." when quest 70 is completed and quest 72 is not completed and quest 72 is not active
  label: spf17_72_accept
  goto "Stormwind City" 42.57 72.35 radius=20 optional when game is forever
  accept 72

step "TURN IN [The Legend of Stalvan] at the Sealed Crate." when quest 72 is active
  label: spf17_72_turnin
  goto "Stormwind City" 42.48 72.08 radius=20 optional when game is forever
  turnin 72
  note: Opening the crate spawns an attacker.

step "ACCEPT [The Legend of Stalvan] from the Sealed Crate." when quest 72 is completed and quest 74 is not completed and quest 74 is not active
  label: spf17_74_accept
  goto "Stormwind City" 42.48 72.08 radius=20 optional when game is forever
  accept 74

step "ACCEPT [A Noble Brew] from Zardeth of the Black Claw in the Slaughtered Lamb basement." when level >= 25 and quest 335 is not completed and quest 335 is not active
  label: spf17_335_accept
  goto "Stormwind City" 40.14 85.31 radius=20 optional when game is forever
  goto "Stormwind City" 28.9 74.1 radius=20 optional when game is classic
  accept 335
  note: The Tear of Tilloa is beside Stalvan's house in Duskwood; you will pass it on this circuit.

step "FLY Stormwind to Lakeshire." when (quest 74 is active or quest 146 is active) and zone is "Stormwind City"
  label: spf17_stalvan_fly_lakeshire
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 optional when game is forever
  fly "Lakeshire"

step "TURN IN [Messenger to Darkshire] to Magistrate Solomon." when quest 146 is active and zone is "Redridge Mountains"
  label: cp126_messenger_solomon
  goto "Redridge Mountains" 30.0 44.5 radius=20 optional when game is classic
  goto "Redridge Mountains" 24.9 44.45 radius=20 optional when game is forever
  turnin 146

step "FLY Lakeshire to Darkshire if there is no Eastvale delivery." when quest 74 is not active and zone is "Redridge Mountains"
  label: cp126_messenger_darkshire
  requires: cp126_messenger_solomon
  goto "Redridge Mountains" 30.6 59.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.5 59.41 radius=20 optional when game is forever
  fly "Darkshire"
  enter "Duskwood"

step "Follow the road west from Three Corners into Elwynn." when quest 74 is active
  label: spf17_stalvan_eastvale_road
  goto "Elwynn Forest" 90.0 72.0 radius=20
  note: Take the west road at Three Corners, not the south road to Duskwood.

step "TURN IN [The Legend of Stalvan] to Marshal Haggard in Eastvale." when quest 74 is active
  label: spf17_74_turnin
  goto "Elwynn Forest" 84.61 69.38 radius=20 optional
  turnin 74

step "ACCEPT [The Legend of Stalvan] from Marshal Haggard." when quest 74 is completed and quest 75 is not completed and quest 75 is not active
  label: spf17_75_accept
  goto "Elwynn Forest" 84.61 69.38 radius=20 optional
  accept 75

step "LOOT A Faded Journal Page from Marshal Haggard's Chest upstairs in his house." when quest 75 is active and item 921 < 1
  label: spf17_75_page
  goto "Elwynn Forest" 85.69 69.55 radius=20 optional
  collect 921 count=1 for=75
  note: Opening the chest spawns an attacker.

step "TURN IN [The Legend of Stalvan] to Marshal Haggard." when quest 75 is active and item 921 >= 1
  label: spf17_75_turnin
  goto "Elwynn Forest" 84.61 69.38 radius=20 optional
  turnin 75

step "ACCEPT [The Legend of Stalvan] from Marshal Haggard. Carry to Tavernkeep Smitts in Darkshire." when quest 75 is completed and quest 78 is not completed and quest 78 is not active
  label: spf17_78_accept
  goto "Elwynn Forest" 84.61 69.38 radius=20 optional
  accept 78

step "Return east to Three Corners." when quest 78 is active and zone is "Elwynn Forest"
  label: spf17_stalvan_three_corners
  goto "Elwynn Forest" 90.0 72.0 radius=20

step "Take the south road from Three Corners through the pass into Duskwood." when quest 78 is active and zone is "Redridge Mountains"
  label: spf17_stalvan_pass
  goto "Redridge Mountains" 17.0 70.0 radius=20
  note: Same pass used at the start of Chapter 16. Follow the road to Darkshire.

step "Fly from Stormwind to Darkshire for Watcher Backus." when zone is "Stormwind City" and quest 1243 is active
  label: a17_backus_flight
  goto "Stormwind City" 71 72.5 radius=20 optional when game is forever
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  fly "Darkshire"
  enter "Duskwood"

step "TURN IN [The Legend of Stalvan] to Tavernkeep Smitts." when quest 78 is active
  label: spf17_78_turnin
  goto "Duskwood" 73.78 44.48 radius=20 optional
  turnin 78

step "ACCEPT [The Legend of Stalvan] from Tavernkeep Smitts." when quest 78 is completed and quest 79 is not completed and quest 79 is not active
  label: spf17_79_accept
  goto "Duskwood" 73.78 44.48 radius=20 optional
  accept 79

step "TURN IN [The Missing Diplomat] to Watcher Backus." when zone is "Duskwood" and quest 1243 is active
  label: a17_d1243t
  goto "Duskwood" 74.83 44.21 radius=20 optional
  turnin 1243
  note: Watcher Backus patrols Darkshire. Look along the road near the north entrance.

step "ACCEPT [The Missing Diplomat] from Watcher Backus." when quest 1243 is completed and zone is "Duskwood" and quest 1244 is not active and quest 1244 is not completed
  label: a17_d1244a
  goto "Duskwood" 74.83 44.21 radius=20 optional
  accept 1244

step "TURN IN [The Legend of Stalvan] to Commander Althea Ebonlocke." when quest 79 is active
  label: spf17_79_turnin
  goto "Duskwood" 73.59 46.89 radius=20 optional
  turnin 79

step "ACCEPT [The Legend of Stalvan] from Commander Althea Ebonlocke." when quest 79 is completed and quest 80 is not completed and quest 80 is not active
  label: spf17_80_accept
  goto "Duskwood" 73.59 46.89 radius=20 optional
  accept 80

step "TURN IN [The Legend of Stalvan] to Clerk Daltry." when quest 80 is active
  label: spf17_80_turnin
  goto "Duskwood" 72.52 46.85 radius=20 optional
  turnin 80

step "ACCEPT [The Legend of Stalvan] from Clerk Daltry." when quest 80 is completed and quest 97 is not completed and quest 97 is not active
  label: spf17_97_accept
  goto "Duskwood" 72.52 46.85 radius=20 optional
  accept 97

step "TURN IN [The Legend of Stalvan] to Commander Althea Ebonlocke." when quest 97 is active
  label: spf17_97_turnin
  goto "Duskwood" 73.59 46.89 radius=20 optional
  turnin 97

step "ACCEPT [The Legend of Stalvan] from Commander Althea Ebonlocke." when quest 97 is completed and quest 98 is not completed and quest 98 is not active
  label: spf17_98_accept
  goto "Duskwood" 73.59 46.89 radius=20 optional
  accept 98

step "KILL Stalvan Mistmantle at his house north of Darkshire and collect the Tear of Tilloa." when (quest 98 is active and item 3629 < 1) or (quest 335 is active and item 2779 < 1)
  label: spf17_stalvan_kill
  goto "Duskwood" 77.35 36.19 radius=20 optional
  collect 3629 count=1 for=98 when quest 98 is active
  > KILL Stalvan Mistmantle and LOOT the Mistmantle Family Ring.
  goto "Duskwood" 78.35 35.95 radius=20 optional
  collect 2779 count=1 for=335 when quest 335 is active
  > CLICK the Tear of Tilloa beside the house.
  note: Stalvan is a non-elite level 32 caster that hits hard. Clear the area first and pull him alone.

step "TURN IN [The Legend of Stalvan] to Madame Eva." when quest 98 is active and item 3629 >= 1
  label: spf17_98_turnin
  goto "Duskwood" 75.82 45.29 radius=20 optional
  turnin 98

step "Open the Defias Strongbox in the house at Addle's Stead." when (quest 1244 is active and quest 1244 is not complete) and zone is "Duskwood"
  label: a17_docket
  goto "Duskwood" 23.97 72 radius=20 optional
  complete 1244 objective=1
  note: Approach the farmhouse along its path and clear the doorway first.

step "TURN IN [The Missing Diplomat] to Watcher Backus." when quest 1244 is complete and zone is "Duskwood" and quest 1244 is active
  label: a17_d1244t
  goto "Duskwood" 74.83 44.21 radius=20 optional
  turnin 1244

step "ACCEPT [The Missing Diplomat] from Watcher Backus." when quest 1244 is completed and zone is "Duskwood" and quest 1245 is not active and quest 1245 is not completed
  label: a17_d1245a
  goto "Duskwood" 74.83 44.21 radius=20 optional
  accept 1245

step "FLY Darkshire to Stormwind." when zone is "Duskwood"
  label: spf17_stalvan_fly_sw
  goto "Duskwood" 77.5 44.3 radius=20 optional
  fly "Stormwind"

step "TURN IN [A Noble Brew] to Zardeth of the Black Claw." when (quest 335 is active and item 2779 >= 1 and item 2784 >= 1) and quest 335 is complete
  label: spf17_335_turnin
  goto "Stormwind City" 40.14 85.31 radius=20 optional when game is forever
  goto "Stormwind City" 28.9 74.1 radius=20 optional when game is classic
  turnin 335
  note: Take Zardeth's stout upstairs and deliver it on the visit to Stormwind Keep.

step "ACCEPT [A Noble Brew] from Zardeth of the Black Claw." when quest 335 is completed and level >= 25 and quest 336 is not active and quest 336 is not completed
  label: a17_stout
  goto "Stormwind City" 40.14 85.31 radius=20 optional when game is forever
  goto "Stormwind City" 28.9 74.1 radius=20 optional when game is classic
  accept 336

step "TURN IN [The Missing Diplomat] to Elling Trias." when zone is "Stormwind City" and quest 1245 is active
  label: a17_1245t
  goto "Stormwind City" 66.04 74.09 radius=20 optional when game is forever
  goto "Stormwind City" 59.9 64.2 radius=20 optional when game is classic
  turnin 1245

step "ACCEPT [The Missing Diplomat] from Elling Trias." when zone is "Stormwind City" and level >= 28 and quest 1245 is completed and quest 1246 is not active and quest 1246 is not completed
  label: a17_1246a
  goto "Stormwind City" 66.04 74.09 radius=20 optional when game is forever
  goto "Stormwind City" 59.9 64.2 radius=20 optional when game is classic
  accept 1246

step "TURN IN [The Missing Diplomat] to Dashel Stonefist." when zone is "Stormwind City" and quest 1246 is active
  label: a17_1246t
  goto "Stormwind City" 74.27 59.15 radius=20 optional when game is forever
  goto "Stormwind City" 70.6 44.9 radius=20 optional when game is classic
  turnin 1246

step "ACCEPT [The Missing Diplomat] from Dashel Stonefist." when zone is "Stormwind City" and level >= 28 and quest 1246 is completed and quest 1447 is not active and quest 1447 is not completed
  label: a17_1447a
  goto "Stormwind City" 74.27 59.15 radius=20 optional when game is forever
  goto "Stormwind City" 70.6 44.9 radius=20 optional when game is classic
  accept 1447

step "Subdue Dashel Stonefist in the Old Town alley." when (quest 1447 is active and quest 1447 is not complete)
  label: a17_dashel_fight
  goto "Stormwind City" 74.27 59.15 radius=20 optional when game is forever
  goto "Stormwind City" 70.6 44.9 radius=20 optional when game is classic
  complete 1447
  note: Stay with Dashel until he yields. His nearby allies can join the fight.

step "TURN IN [The Missing Diplomat] to Dashel Stonefist." when zone is "Stormwind City" and quest 1447 is active
  label: a17_1447t
  goto "Stormwind City" 74.27 59.15 radius=20 optional when game is forever
  goto "Stormwind City" 70.6 44.9 radius=20 optional when game is classic
  turnin 1447

step "ACCEPT [The Missing Diplomat] from Dashel Stonefist." when zone is "Stormwind City" and level >= 28 and quest 1447 is completed and quest 1247 is not active and quest 1247 is not completed
  label: a17_1247a
  goto "Stormwind City" 74.27 59.15 radius=20 optional when game is forever
  goto "Stormwind City" 70.6 44.9 radius=20 optional when game is classic
  accept 1247

step "TURN IN [A Noble Brew] to Lord Baurles K. Wishock." when zone is "Stormwind City" and quest 336 is active
  label: a17_wishock
  goto "Stormwind City" 77.87 48.96 radius=20 optional when game is forever
  goto "Stormwind City" 75.2 31.7 radius=20 optional when game is classic
  turnin 336
  note: Walk into the Hall of Petitioners in the Keep. SKIP [You Have Served Us Well] on this route. Zardeth offers that reward only to eligible warlocks.

step "TURN IN [The Missing Diplomat] to Elling Trias." when zone is "Stormwind City" and quest 1247 is active
  label: a17_1247t
  goto "Stormwind City" 66.04 74.09 radius=20 optional when game is forever
  goto "Stormwind City" 59.9 64.2 radius=20 optional when game is classic
  turnin 1247

step "ACCEPT [The Missing Diplomat] from Elling Trias." when zone is "Stormwind City" and level >= 28 and quest 1247 is completed and quest 1248 is not active and quest 1248 is not completed
  label: a17_1248a
  goto "Stormwind City" 66.04 74.09 radius=20 optional when game is forever
  goto "Stormwind City" 59.9 64.2 radius=20 optional when game is classic
  accept 1248
]])
