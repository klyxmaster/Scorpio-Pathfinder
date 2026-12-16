ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 194 "Raptor Mastery"
  quest 191 "Panther Mastery"
  quest 190 "Panther Mastery"
  quest 186 "Tiger Mastery"
  quest 185 "Tiger Mastery"
  quest 583 "Welcome to the Jungle"
  quest 200 "Bookie Herod"
  quest 215 "Jungle Secrets"
  quest 204 "Bad Medicine"
  quest 203 "The Second Rebellion"
  quest 5762 "Hemet Nesingwary"
  quest 1183 "Goblin Sponsorship"
  quest 1182 "Goblin Sponsorship"
  quest 1181 "Goblin Sponsorship"
  quest 1180 "Goblin Sponsorship"
  quest 1178 "Goblin Sponsorship"
  quest 1116 "Dream Dust in the Swamp"
  quest 1115 "The Rumormonger"
  quest 1114 "Delivery to the Gnomes"
  quest 1112 "Parts for Kravel"
  quest 1111 "Wharfmaster Dizzywig"
  quest 1041 "The Caravan Road"
  quest 1040 "Passage to Booty Bay"
  quest 1039 "The Barrens Port"
  item 4600 "Cherry Grog"
  quest 79235 "On the Lam"
  quest 79236 "Cherry for Your Thoughts?"
  quest 79242 "No Honor Among Thieves"
  quest 325 "Armed and Ready"
  quest 342 "Chapter IV"
  quest 341 "Chapter III"
  quest 340 "Chapter II"
  quest 339 "Chapter I"
  quest 338 "The Green Hills of Stranglethorn"
  quest 93928 "Of Mice and Milk"
  quest 609 "Voodoo Dues"
  quest 604 "The Bloodsail Buccaneers"
  quest 599 "The Bloodsail Buccaneers"
  quest 192 "Panther Mastery"
  quest 196 "Raptor Mastery"
  quest 195 "Raptor Mastery"
  quest 187 "Tiger Mastery"
  quest 597 "The Bloodsail Buccaneers"
  quest 595 "The Bloodsail Buccaneers"
  quest 670 "Sunken Treasure"
  quest 669 "Sunken Treasure"
  quest 188 "Tiger Mastery"
  quest 600 "Venture Company Mining"
  quest 594 "Message in a Bottle"
  quest 97329 "Where's the Key?"
  quest 198 "Supplies to Private Thorsen"
  quest 201 "Investigate the Camp"
  quest 205 "Troll Witchery"
  quest 207 "Kurzen's Mystery"
  quest 209 "Skullsplitter Tusks"
  quest 328 "The Hidden Key"
  quest 329 "The Spy Revealed!"
  quest 330 "Patrol Schedules"
  quest 331 "Report to Doren"
  quest 574 "Special Forces"
  quest 576 "Keep An Eye Out"
  quest 617 "Akiris by the Bundle"
  quest 622 "Return to Corporal Kaleb"
  quest 624 "Cortello's Riddle"
  quest 627 "Favor for Krazek"
  quest 93443 "Lost Shipping Crate"
  quest 97047 "The Cook in the Cage"
  quest 97048 "Returning to Port"
  quest 97328 "Anything of Value"
  quest 97331 "Zimmix's Great Escape"
  quest 97332 "Twice Misplaced Trust"
  quest 97420 "Reduce, Reuse, Reconcile"
  quest 98463 "Talk of the Town"
  zone 1431 "Duskwood"
  zone 1424 "Hillsbrad Foothills"
  zone 1434 "Stranglethorn Vale"
  quest 189 "Bloodscalp Ears"
  quest 210 "Krazek's Cookery"
  quest 213 "Hostile Takeover"
  quest 575 "Supply and Demand"
  quest 577 "Some Assembly Required"
  quest 578 "The Stone of the Tides"
  quest 587 "Up to Snuff"
  quest 601 "Water Elementals"
  quest 605 "Singing Blue Shards"
  quest 606 "Scaring Shaky"
  quest 607 "Return to MacKinley"
  quest 616 "The Haunted Isle"
  quest 623 "Akiris by the Bundle"
  item 4056 "Cortello's Riddle"
  item 4098 "Carefully Folded Note"
  item 216616 "Compound Cage Key"
  item 216617 "Kurzen Fighter's Uniform"
  item 277986 "Drum of Crude Oil"
  item 277953 "Stolen Shipment"
  item 277957 "Primitive Key"
  item 2005 "The First Troll Legend"
  item 2006 "The Second Troll Legend"
  item 2007 "The Third Troll Legend"
  item 2008 "The Fourth Troll Legend"

guide a-24-stranglethorn
title: Chapter 24: Stranglethorn Vale, Visit 2 (36-40)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 36-40
version: 17
next: a-25-stranglethorn-swamp

step "ACCEPT [Talk of the Town] from Barkeep Kelly inside the Southshore inn." when game is forever and level >= 28 and quest 98463 is not active and quest 98463 is not completed and zone is "Hillsbrad Foothills"
  label: get98463
  goto "Hillsbrad Foothills" 51.57 58.57 radius=20 optional
  accept 98463
  note: Deliver at the Booty Bay inn. If Kelly has no offer, continue to the flight master.

step "Go to Darla Harris north of Southshore." when zone is "Hillsbrad Foothills"
  label: book1132
  goto "Hillsbrad Foothills" 49.34 52.27 radius=20

step "Fly to Sentinel Hill for the delivery to Sven." when zone is "Hillsbrad Foothills" and quest 325 is active and taxi "Sentinel Hill" is known
  label: a24_sven_flight
  fly "Sentinel Hill"
  enter "Westfall"

step "Fly to Darkshire." when zone is "Hillsbrad Foothills" and (quest 325 is not active or taxi "Sentinel Hill" is not known)
  label: southFlight
  fly "Darkshire"
  note: Use connecting flights via Stormwind if needed. Wait for the Darkshire landing.

step "Ride northeast from Sentinel Hill and cross the river to the Hushed Bank." when zone is "Westfall" and quest 325 is active
  label: a24_sven_cross
  enter "Duskwood"
  note: Leave Sentinel Hill toward the east. Swim across the river opposite Sven’s camp on the Duskwood bank.

step "Reach Duskwood." when zone is not "Stranglethorn Vale"
  label: landDark
  enter "Duskwood"

step "Follow the west road from Darkshire to Raven Hill." when quest 325 is active and zone is "Duskwood" and taxi "Sentinel Hill" is not known
  label: a24_sven_raven
  goto "Duskwood" 18.4 56.4 radius=20
  note: Stay on the west road until the Raven Hill buildings. Continue north along the river side of the cemetery.

step "TURN IN [Armed and Ready] to Sven Yorgen." when zone is "Duskwood" and quest 325 is active
  label: a24_sven_turn
  goto "Duskwood" 7.77 34.07 radius=20 optional
  turnin 325
  note: Sven is at the camp just above the river. SKIP [Morbent Fel]. Its target is elite.

step "Head south along the river side of Raven Hill Cemetery to the west road." when zone is "Duskwood"
  label: a24_sven_out
  requires: a24_sven_turn
  goto "Duskwood" 18.4 56.4 radius=20

step "Follow the road east toward the Stranglethorn junction." when zone is "Duskwood"
  label: a24_sven_junction
  requires: a24_sven_out
  goto "Duskwood" 45.1 67.0 radius=20
  note: Stay on the road past Watcher Dodds, then take the south branch toward Stranglethorn.

step "Follow the south road through the Stranglethorn pass." when zone is "Duskwood"
  label: duskRoad
  goto "Duskwood" 44 88 radius=20

step "Cross into Stranglethorn and enter Rebel Camp."
  label: book1133
  goto "Stranglethorn Vale" 38.0 3.3 radius=20
  note: Keep unique Green Hills pages. Finish [Bad Medicine] and [The Second Rebellion] from Chapter 17 to unlock the next camp quests.

step "ACCEPT [Krazek's Cookery] from Corporal Kaleb." when quest 210 is not active and quest 210 is not completed
  label: book1134
  goto "Stranglethorn Vale" 37.74 3.30 radius=20 optional
  accept 210
  note: If [The Hidden Key] is still in your log, open the strongbox on the cave run.

step "ACCEPT [The Second Rebellion] from Sergeant Yohwa." when level >= 30 and quest 203 is not completed and quest 203 is not active
  label: cp09_recover_book0815
  goto "Stranglethorn Vale" 38.0 3.3 radius=20 optional
  note: Minimum level 30. If below 30, the expedition hunts come first, followed by another pickup opportunity.
  accept 203

step "ACCEPT [Bad Medicine] from Sergeant Yohwa." when level >= 30 and quest 204 is not completed and quest 204 is not active
  label: cp09_recover_book0816
  goto "Stranglethorn Vale" 38.0 3.3 radius=20 optional
  accept 204

step "ACCEPT [Jungle Secrets] from Private Thorsen." when (quest 215 is not completed and quest 215 is not active) and level >= 30
  label: cp09_recover_book0817
  optional
  goto "Stranglethorn Vale" 38.0 3.4 radius=20 optional
  note: This hidden quest requires level 30 and saving Thorsen from two Kurzen Agents. Follow his patrol from Rebel Camp and defend him when the ambush occurs; accept after he thanks you.
  accept 215

step "TURN IN [Jungle Secrets] to Lieutenant Doren." when quest 215 is active
  label: cp09_recover_book0818
  goto "Stranglethorn Vale" 38.0 3.0 radius=20 optional
  turnin 215

step "ACCEPT [Bookie Herod] from Lieutenant Doren." when (quest 200 is not completed and quest 200 is not active) and quest 215 is completed
  label: cp09_recover_book0819
  goto "Stranglethorn Vale" 38.0 3.0 radius=20 optional
  accept 200

step "The Second Rebellion and nearby quests" when (quest 203 is active) or (quest 204 is active)
  label: cp09_recover_grouped_book0827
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
  label: cp09_recover_book0830
  goto "Stranglethorn Vale" 43.7 9.4 radius=20 optional
  turnin 200

step "ACCEPT [The Hidden Key] from Bookie Herod's Records." when (quest 328 is not completed and quest 328 is not active) and quest 200 is completed
  label: cp09_recover_book0831
  goto "Stranglethorn Vale" 43.7 9.4 radius=20 optional
  accept 328

step "TURN IN [The Second Rebellion] to Sergeant Yohwa." when (quest 203 is active) and quest 203 is complete
  label: cp09_recover_book0847
  goto "Stranglethorn Vale" 38.0 3.3 radius=20 optional
  turnin 203

step "TURN IN [Bad Medicine] to Sergeant Yohwa." when (quest 204 is active) and quest 204 is complete
  label: cp09_recover_book0848
  goto "Stranglethorn Vale" 38.0 3.3 radius=20 optional
  turnin 204

step "ACCEPT [Kurzen's Mystery] from Brother Nimetz." when quest 207 is not active and quest 207 is not completed and quest 204 is completed
  label: get207
  goto "Stranglethorn Vale" 37.83 3.56 radius=20 optional
  accept 207
  note: Collect the four legends on the west coast after the Booty Bay pickups.

step "ACCEPT [Special Forces] from Sergeant Yohwa." when quest 574 is not active and quest 574 is not completed and quest 203 is completed and quest 204 is completed
  label: get574
  goto "Stranglethorn Vale" 38.02 3.33 radius=20 optional
  accept 574
  note: Take this before entering the cave. Kill Commandos along the way.

step "ACCEPT [Lost Shipping Crate] from the Lost Shipping Crate at Rebel Camp." when game is forever and level >= 36 and quest 93443 is not active and quest 93443 is not completed and quest 94841 is not active and quest 94841 is not completed
  label: get93443
  goto "Stranglethorn Vale" 38.00 3.01 radius=20 optional
  accept 93443
  note: Check your bags if the crate gives an item. Deliver to Friz in Chapter 26a. If missing, retry in Chapter 25.

step "ACCEPT [The Cook in the Cage] from Wendel Mathers in the cage." when game is forever and level >= 30 and quest 97047 is not active and quest 97047 is not completed
  label: get97047
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  accept 97047
  note: Take the key and uniform in the same cave run as [Special Forces].

step "Enter the Kurzen cave. Clear Commandos on the way in." when (quest 574 is active and quest 574 is not complete) or (game is forever and quest 97047 is active and quest 97047 is not complete) or (quest 328 is active or (quest 328 is completed and quest 329 is not active and quest 329 is not completed))
  label: kurzenIn
  goto "Stranglethorn Vale" 45.45 8.43 radius=20

step "Follow the tunnel toward the Headshrinkers." when (quest 574 is active and quest 574 is not complete) or (game is forever and quest 97047 is active and quest 97047 is not complete) or (quest 328 is active or (quest 328 is completed and quest 329 is not active and quest 329 is not completed))
  label: kurzenFork
  goto "Stranglethorn Vale" 46.70 7.00 radius=20

step "Kill 6 Kurzen Headshrinkers. Clear nearby Commandos too." when quest 574 is active and quest 574 is not complete
  label: heads
  goto "Stranglethorn Vale" 46.95 7.27 radius=20 optional
  complete 574 objective=2

step "Loot a Compound Cage Key from a Kurzen Elite or Subchief." when game is forever and quest 97047 is active and quest 97047 is not complete
  label: loot216616
  goto "Stranglethorn Vale" 47.33 6.57 radius=20 optional
  collect 216616 count=1 for=97047
  note: Pull one at a time. Avoid Colonel Kurzen.

step "Follow the tunnel east toward the supply crates." when (game is forever and quest 97047 is active and quest 97047 is not complete) or (quest 328 is active or (quest 328 is completed and quest 329 is not active and quest 329 is not completed))
  label: kurzenDeep
  goto "Stranglethorn Vale" 47.93 6.79 radius=20

step "Loot a Kurzen Fighter's Uniform from the Kurzen Supply Crate." when game is forever and quest 97047 is active and quest 97047 is not complete
  label: loot216617
  goto "Stranglethorn Vale" 49.60 7.80 radius=20 optional
  collect 216617 count=1 for=97047

step "TURN IN [The Hidden Key] to Bookie Herod's Strongbox." when quest 328 is active
  label: give328
  goto "Stranglethorn Vale" 49.62 7.56 radius=20 optional
  turnin 328

step "ACCEPT [The Spy Revealed!] from Bookie Herod's Strongbox." when quest 329 is not active and quest 329 is not completed and quest 328 is completed
  label: get329
  goto "Stranglethorn Vale" 49.62 7.56 radius=20 optional
  accept 329

step "Retrace the tunnel west." when (game is forever and quest 97047 is active) or quest 329 is active
  label: kurzenBack
  requires: kurzenDeep
  goto "Stranglethorn Vale" 47.93 6.79 radius=20

step "Follow the incline back to the entrance passage." when ((quest 574 is active) or (game is forever and quest 97047 is active)) or quest 329 is active
  label: kurzenOut
  requires: kurzenIn
  goto "Stranglethorn Vale" 46.70 7.00 radius=20

step "Finish killing 10 Kurzen Commandos on the way out." when quest 574 is active and quest 574 is not complete
  label: commandos
  goto "Stranglethorn Vale" 45.91 8.68 radius=20 optional
  complete 574 objective=1

step "Exit the cave toward the cages." when ((quest 574 is active) or (game is forever and quest 97047 is active)) or quest 329 is active
  label: kurzenExit
  requires: kurzenIn
  goto "Stranglethorn Vale" 45.45 8.43 radius=20

step "TURN IN [The Cook in the Cage] to Wendel Mathers." when game is forever and quest 97047 is active and quest 97047 is complete
  label: give97047
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  turnin 97047
  note: Take [Returning to Port] before you leave the cage.

step "ACCEPT [Returning to Port] from Wendel Mathers." when game is forever and level >= 30 and quest 97048 is not active and quest 97048 is not completed and quest 97047 is completed
  label: get97048
  goto "Stranglethorn Vale" 44.20 8.00 radius=20 optional
  accept 97048
  note: Report to Captain Aransas on the return to Booty Bay.

step "TURN IN [Special Forces] to Lieutenant Doren." when quest 574 is active and quest 574 is complete
  label: give574
  goto "Stranglethorn Vale" 38.04 3.01 radius=20 optional
  turnin 574
  note: SKIP [Colonel Kurzen]. Elite group fight.

step "TURN IN [The Spy Revealed!] to Lieutenant Doren." when quest 329 is active
  label: give329
  goto "Stranglethorn Vale" 38.04 3.01 radius=20 optional
  turnin 329

step "ACCEPT [Patrol Schedules] from Lieutenant Doren." when level >= 30 and quest 330 is not active and quest 330 is not completed and quest 329 is completed
  label: get330
  goto "Stranglethorn Vale" 38.04 3.01 radius=20 optional
  accept 330

step "TURN IN [Patrol Schedules] to Corporal Sethman." when quest 330 is active
  label: give330
  goto "Stranglethorn Vale" 37.66 3.39 radius=20 optional
  turnin 330

step "ACCEPT [Report to Doren] from Corporal Sethman." when level >= 30 and quest 331 is not active and quest 331 is not completed and quest 330 is completed
  label: get331
  goto "Stranglethorn Vale" 37.66 3.39 radius=20 optional
  accept 331

step "TURN IN [Report to Doren] to Lieutenant Doren." when quest 331 is active
  label: give331
  goto "Stranglethorn Vale" 38.04 3.01 radius=20 optional
  turnin 331

step "TURN IN [Hemet Nesingwary] to Hemet Nesingwary if carrying Kravel's Crate." when quest 5762 is active and quest 5762 is complete
  label: cp62_5762_turnin
  optional
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 5762

step "TURN IN [Of Mice and Milk] to Hemet Nesingwary." when game is forever and quest 93928 is active and quest 93928 is complete
  label: spf24_93928_turnin
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  note: Second chance to hand it in during the normal camp circuit.
  turnin 93928

step "ACCEPT [Welcome to the Jungle] from Barnil Stonepot." when level >= 28 and quest 583 is not completed and quest 583 is not active
  label: cp57_earlyhunt_book0820
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 583

step "TURN IN [Welcome to the Jungle] to Hemet Nesingwary." when quest 583 is active
  label: cp57_earlyhunt_book0821
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 583

step "ACCEPT [Raptor Mastery] from Hemet Nesingwary." when (quest 194 is not completed and quest 194 is not active) and quest 583 is completed
  label: cp57_earlyhunt_book0824
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  note: This first Raptor Mastery quest requires level 28. Combine its western hunting area with the second tiger and panther hunts.
  accept 194

step "ACCEPT [Tiger Mastery] from Ajeck Rouack." when (quest 185 is not completed and quest 185 is not active) and quest 583 is completed
  label: cp57_earlyhunt_book0822
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  accept 185

step "ACCEPT [Panther Mastery] from Sir S. J. Erlgadin." when (quest 190 is not completed and quest 190 is not active) and quest 583 is completed
  label: cp57_earlyhunt_book0823
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  accept 190

step "Tiger Mastery and nearby quests" when (quest 185 is active) or (quest 190 is active)
  label: cp57_earlyhunt_grouped_book0825
  goto "Stranglethorn Vale" 35.5 12.0 radius=20 optional when quest 185 is active
  complete 185 when quest 185 is active
  > KILL 10 Young Stranglethorn Tiger
  goto "Stranglethorn Vale" 40.3 11.2 radius=20 optional when quest 190 is active
  complete 190 when quest 190 is active
  > KILL 10 Young Panther

step "TURN IN [Tiger Mastery] to Ajeck Rouack." when (quest 185 is active) and quest 185 is complete
  label: cp57_earlyhunt_book0835
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  turnin 185

step "ACCEPT [Tiger Mastery] from Ajeck Rouack." when (quest 186 is not completed and quest 186 is not active) and quest 185 is completed
  label: cp57_earlyhunt_book0838
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  accept 186

step "TURN IN [Panther Mastery] to Sir S. J. Erlgadin." when (quest 190 is active) and quest 190 is complete
  label: cp57_earlyhunt_book0836
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  turnin 190

step "ACCEPT [Panther Mastery] from Sir S. J. Erlgadin." when (quest 191 is not completed and quest 191 is not active) and quest 190 is completed
  label: cp57_earlyhunt_book0839
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  accept 191

step "Tiger Mastery and nearby quests" when (quest 186 is active) or (quest 191 is active) or (quest 194 is active)
  label: cp57_earlyhunt_grouped_book0840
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
  label: cp57_earlyhunt_book0842
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  turnin 186
  note: SKIP the next [Tiger Mastery] for now; accept at the same camp before the Chapter 24 hunt to keep a quest-log slot free.

step "TURN IN [Panther Mastery] to Sir S. J. Erlgadin." when (quest 191 is active) and quest 191 is complete
  label: cp57_earlyhunt_book0843
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  turnin 191
  note: SKIP the next [Panther Mastery] for now; accept at the same camp before the Chapter 24 hunt to keep a quest-log slot free.

step "TURN IN [Raptor Mastery] to Hemet Nesingwary." when (quest 194 is active) and quest 194 is complete
  label: cp57_earlyhunt_book0837
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 194
  note: SKIP the next [Raptor Mastery] for now; accept at the same camp before the Chapter 24 hunt to keep a quest-log slot free.

step "ACCEPT [Raptor Mastery] from Hemet Nesingwary." when quest 195 is not active and quest 195 is not completed and quest 194 is completed
  label: get195
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  accept 195
  note: Pick up this hunt now, immediately before the Chapter 24 hunt circuit.

step "TURN IN [Chapter I] to Barnil Stonepot." when quest 339 is active and quest 339 is complete
  label: earlyPages339
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 339

step "TURN IN [Chapter II] to Barnil Stonepot." when quest 340 is active and quest 340 is complete
  label: earlyPages340
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 340

step "TURN IN [Chapter III] to Barnil Stonepot." when quest 341 is active and quest 341 is complete
  label: earlyPages341
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 341

step "TURN IN [Chapter IV] to Barnil Stonepot." when quest 342 is active and quest 342 is complete
  label: earlyPages342
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 342

step "TURN IN [The Green Hills of Stranglethorn] to Barnil Stonepot." when quest 338 is active and quest 338 is complete
  label: earlyPages338
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 338

step "ACCEPT [Tiger Mastery] from Ajeck Rouack." when quest 187 is not active and quest 187 is not completed and quest 186 is completed
  label: get187
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  accept 187
  note: Pick up this hunt now, immediately before the Chapter 24 hunt circuit.

step "ACCEPT [Panther Mastery] from Sir S. J. Erlgadin." when quest 192 is not active and quest 192 is not completed and quest 191 is completed
  label: get192
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  accept 192
  note: Pick up this hunt now, immediately before the Chapter 24 hunt circuit.

step "Hunt Elder Stranglethorn Tigers and Lashtail Raptors on the southern circuit." when (quest 187 is active and quest 187 is not complete) or (quest 195 is active and quest 195 is not complete)
  label: book1157
  > Kill 10 Elder Stranglethorn Tigers. when quest 187 is active and quest 187 is not complete
  goto "Stranglethorn Vale" 33.97 19.43 radius=20 optional when quest 187 is active and quest 187 is not complete
  complete 187 when quest 187 is active and quest 187 is not complete
  note: Kill Lashtail Raptors as you swing east.
  > Kill 10 Lashtail Raptors. when quest 195 is active and quest 195 is not complete
  goto "Stranglethorn Vale" 38.87 21.64 radius=20 optional when quest 195 is active and quest 195 is not complete
  complete 195 when quest 195 is active and quest 195 is not complete

step "TURN IN [Raptor Mastery] to Hemet Nesingwary." when quest 195 is active and quest 195 is complete
  label: book1168
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 195

step "ACCEPT [Raptor Mastery] from Hemet Nesingwary." when (quest 196 is not completed and quest 196 is not active) and quest 195 is completed
  label: book1169
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  accept 196
  note: Save Jungle Stalkers for Chapter 25. SKIP [Raptor Mastery] for Tethis later. Elite hunt.

step "TURN IN [Tiger Mastery] to Ajeck Rouack." when quest 187 is active and quest 187 is complete
  label: book1165
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  turnin 187

step "ACCEPT [Tiger Mastery] from Ajeck Rouack." when (quest 188 is not completed and quest 188 is not active) and quest 187 is completed
  label: book1166
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  accept 188

step "Kill Sin'Dall on the hilltop and loot his paw." when quest 188 is active and quest 188 is not complete
  label: book1158
  goto "Stranglethorn Vale" 32.21 17.39 radius=20 optional
  complete 188
  note: Use the slope up the hill. Return the paw during the next camp stop.

step "Join the main road south. Keep east of Grom'gol."
  label: southSTV
  goto "Stranglethorn Vale" 37.0 30.4 radius=20
  note: Stay on the road past the river. Avoid the Horde camp.

step "Stay on the southern road through the jungle."
  label: southRoad
  goto "Stranglethorn Vale" 33.5 52.0 radius=20
  note: Leave the Zanzil ruins for Chapter 25.

step "Enter Booty Bay through the tunnel."
  label: book1135
  goto "Stranglethorn Vale" 28.0 74.0 radius=20
  note: Visit First Mate Crazz before leaving. Save room for quest drops. Keep the unique Green Hills pages.

step "BOAT Take the Ratchet ship from the lower Booty Bay dock." when zone is "Stranglethorn Vale" and (quest 1039 is active or quest 1111 is active or quest 1112 is active or quest 1178 is active)
  label: spf16_rat_ship
  goto "Stranglethorn Vale" 26.0 73.3 radius=20

step "Stay aboard until Ratchet, then leave the ship."
  label: spf16_rat_cross
  requires: spf16_rat_ship
  enter "The Barrens"

step "TURN IN [The Barrens Port] to Wharfmaster Dizzywig." when quest 1039 is active
  label: spf16_t1039
  goto "The Barrens" 63.35 38.45 radius=20 optional
  turnin 1039

step "ACCEPT [Passage to Booty Bay] from Wharfmaster Dizzywig." when level >= 25 and quest 1039 is completed and quest 1040 is not active and quest 1040 is not completed
  label: spf16_a1040
  goto "The Barrens" 63.35 38.45 radius=20 optional
  accept 1040

step "TURN IN [Wharfmaster Dizzywig] to Wharfmaster Dizzywig." when quest 1111 is active
  label: spf16_t1111
  goto "The Barrens" 63.35 38.45 radius=20 optional
  turnin 1111

step "ACCEPT [Parts for Kravel] from Wharfmaster Dizzywig." when level >= 30 and quest 1111 is completed and quest 1112 is not active and quest 1112 is not completed
  label: spf16_a1112
  goto "The Barrens" 63.35 38.45 radius=20 optional
  accept 1112

step "TURN IN [Goblin Sponsorship] to Gazlowe." when zone is "The Barrens" and quest 1178 is active
  label: spf16_early_a31_gazlowe
  goto "The Barrens" 62.68 36.23 radius=20 optional
  turnin 1178

step "ACCEPT [Goblin Sponsorship] from Gazlowe." when zone is "The Barrens" and quest 1178 is completed and quest 1180 is not active and quest 1180 is not completed
  label: spf16_early_a31_lozgil
  goto "The Barrens" 62.68 36.23 radius=20 optional
  accept 1180

step "Learn the Ratchet flight path from Bragok." when zone is "The Barrens" and taxi "Ratchet" is not known
  label: spf16_rat_learn
  requires: spf16_rat_ship
  goto "The Barrens" 63.1 37.2 radius=20 optional
  taxi "Ratchet"

step "Speak to Bragok for Gadgetzan." when zone is "The Barrens" and quest 1112 is active and taxi "Gadgetzan" is known
  label: spf16_rat_gad
  goto "The Barrens" 63.1 37.2 radius=20

step "Fly to Gadgetzan."
  label: spf16_rat_gad_land
  requires: spf16_rat_gad
  fly "Gadgetzan" when zone is not "Tanaris"
  enter "Tanaris"

step "If Gadgetzan is unknown, take the Gold Road south to the Great Lift." when zone is "The Barrens" and quest 1112 is active and taxi "Gadgetzan" is not known
  label: spf16_rat_ground
  goto "The Barrens" 44.0 91.6 radius=20
  note: Leave Ratchet by the western road. Join the Gold Road south of the Crossroads, then follow it to the lift.

step "Ride the platform down into Thousand Needles."
  label: spf16_rat_ground_lift
  requires: spf16_rat_ground
  enter "Thousand Needles"

step "Follow the canyon floor east below the mesas." when zone is "Thousand Needles"
  label: spf16_ground_a27_floor
  requires: spf16_rat_ground
  goto "Thousand Needles" 46.3 40.9 radius=20

step "Follow the canyon road into the salt flats." when zone is "Thousand Needles"
  label: spf16_ground_a27_flats_mouth
  requires: spf16_rat_ground
  goto "Thousand Needles" 67 63 radius=20

step "Follow the canyon road east to Mirage Raceway."
  label: spf16_ground_spf27_flats_arrive
  requires: spf16_rat_ground
  goto "Thousand Needles" 77.79 77.27 radius=20
  note: Stay on the canyon floor below Freewind Post. The gnomes and goblins on the flats are neutral.

step "Follow the road north from Gadgetzan over the pass." when zone is "Tanaris" and quest 1112 is active
  label: spf16_rat_north
  goto "Tanaris" 51.1 24.5 radius=20
  enter "Thousand Needles"

step "ACCEPT [Hemet Nesingwary] from Kravel Koalbeard if offered." when quest 5762 is not active and quest 5762 is not completed
  label: cp62_5762_accept
  optional
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  accept 5762
  note: Carry Kravel's Crate to the next scheduled hunters' camp visit. Do not make a separate trip.

step "TURN IN [Parts for Kravel] to Kravel Koalbeard." when quest 1112 is active
  label: spf16_t1112
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  turnin 1112

step "ACCEPT [Delivery to the Gnomes] from Kravel Koalbeard." when level >= 30 and quest 1112 is completed and quest 1114 is not active and quest 1114 is not completed
  label: spf16_a1114
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  accept 1114

step "TURN IN [Delivery to the Gnomes] to Fizzle Brassbolts." when quest 1114 is active
  label: spf16_t1114
  goto "Thousand Needles" 78.06 77.12 radius=20 optional
  turnin 1114

step "ACCEPT [The Rumormonger] from Kravel Koalbeard." when level >= 30 and quest 1114 is completed and quest 1115 is not active and quest 1115 is not completed
  label: spf16_a1115
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  accept 1115

step "Take the southern road back to Gadgetzan." when zone is "Thousand Needles" and quest 1115 is active
  label: spf16_rat_south
  goto "Thousand Needles" 74.2 93.6 radius=20
  enter "Tanaris"

step "Learn the Gadgetzan flight path from Bera." when zone is "Tanaris" and quest 1115 is active and taxi "Gadgetzan" is not known
  label: spf16_rat_gad_learn
  goto "Tanaris" 51.01 29.34 radius=20 optional
  taxi "Gadgetzan"

step "Meet Bera for the return flight to Ratchet." when zone is "Tanaris" and quest 1115 is active
  label: spf16_rat_return
  goto "Tanaris" 51.01 29.34 radius=20

step "Fly to Ratchet."
  label: spf16_rat_return_land
  requires: spf16_rat_return
  fly "Ratchet" when zone is not "The Barrens"
  enter "The Barrens"

step "Return to the Ratchet dock for Booty Bay."
  label: spf16_rat_return_dock
  requires: spf16_rat_ship
  goto "The Barrens" 63.35 38.45 radius=20

step "BOAT Ride the ship to Booty Bay and disembark."
  label: spf16_rat_return_ship
  requires: spf16_rat_ship
  enter "Stranglethorn Vale"

step "TURN IN [Goblin Sponsorship] to Wharfmaster Lozgil." when quest 1180 is active
  label: spf16_early_a34_lozgil_ship
  goto "Stranglethorn Vale" 26.35 73.56 radius=20 optional
  turnin 1180

step "ACCEPT [Goblin Sponsorship] from Wharfmaster Lozgil." when quest 1180 is completed and zone is "Stranglethorn Vale" and quest 1181 is not active and quest 1181 is not completed
  label: spf16_early_a34_revilgaz
  goto "Stranglethorn Vale" 26.35 73.56 radius=20 optional
  accept 1181

step "TURN IN [Passage to Booty Bay] to Caravaneer Ruzzgot." when quest 1040 is active
  label: spf16_t1040
  goto "Stranglethorn Vale" 27.37 74.07 radius=20 optional
  turnin 1040

step "ACCEPT [The Caravan Road] from Caravaneer Ruzzgot." when level >= 25 and quest 1040 is completed and quest 1041 is not active and quest 1041 is not completed
  label: spf16_a1041
  goto "Stranglethorn Vale" 27.37 74.07 radius=20 optional
  accept 1041

step "TAKE FP Gyll, Booty Bay (27.5, 77.8)."
  label: book1136
  goto "Stranglethorn Vale" 27.5 77.8 radius=20 optional
  taxi "Booty Bay"
  note: Learn the flight path before descending to the inn. Keep several quest slots free.

step "Set your hearthstone with Innkeeper Skindle."
  label: book1137
  goto "Stranglethorn Vale" 27.04 77.31 radius=20 optional
  hearth set="Booty Bay"
  note: Use this binding to return after the northern loop. If below 37, the Bloodsail pickups will appear on the return. The reed hunt requires 38.

step "TURN IN [Talk of the Town] to Nixxrax Fillamug." when game is forever and quest 98463 is active
  label: give98463
  goto "Stranglethorn Vale" 27.04 77.2 radius=20 optional
  turnin 98463

step "Buy one Cherry Grog from Nixxrax Fillamug at the downstairs bar." when game is forever and ((quest 79235 is active) or (quest 79235 is completed and quest 79236 is not active)) and quest 79236 is not completed
  label: spf13_first_grog
  optional
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  collect 4600 count=1
  note: Keep one bottle in your bags for Tokal upstairs. If you are short on coin, choose Next and keep the errand for a later inn visit.

step "Buy a Cherry Grog for your active tavern errand." when game is forever and quest 79236 is active and quest 79236 is not complete
  label: spf13_first_carried
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  complete 79236 objective=1
  note: Use the downstairs bar. A bottle in the bank must be withdrawn or replaced.

step "TURN IN [Returning to Port] to Captain Aransas." when game is forever and quest 97048 is active
  label: give97048
  goto "Stranglethorn Vale" 27.60 76.60 radius=20 optional
  turnin 97048

step "TURN IN [Sunken Treasure] to Fleet Master Seahorn." when quest 669 is active
  label: book1139
  goto "Stranglethorn Vale" 27.2 77.0 radius=20 optional
  turnin 669

step "SKIP the return leg of [Sunken Treasure] unless revisiting Arathi." when quest 669 is completed and quest 670 is not active and quest 670 is not completed
  label: book1140
  optional
  goto "Stranglethorn Vale" 27.17 77.01 radius=20 optional
  note: Optional delivery to Shakes O'Breen at Faldir's Cove. Accept manually for a separate trip.

step "TURN IN [On the Lam] to Tokal upstairs." when game is forever and quest 79235 is active
  label: spf13_first_tokal
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  turnin 79235
  note: Take the tavern stairs to the same level as Krazek.

step "ACCEPT [Cherry for Your Thoughts?] from Tokal." when game is forever and level >= 30 and quest 79236 is not active and quest 79236 is not completed and quest 79235 is completed
  label: spf13_first_cherry
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  accept 79236

step "Get one Cherry Grog for Tokal if your bags are empty." when game is forever and quest 79236 is active and quest 79236 is not complete
  label: spf13_first_refill
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  complete 79236 objective=1
  note: Nixxrax sells it one floor down. If short on coin, choose Next and keep the errand for a later inn visit.

step "TURN IN [Cherry for Your Thoughts?] to Tokal upstairs." when game is forever and quest 79236 is active and quest 79236 is complete
  label: spf13_first_reward
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  turnin 79236

step "ACCEPT [No Honor Among Thieves] from Tokal." when game is forever and level >= 30 and quest 79242 is not active and quest 79242 is not completed and quest 79236 is completed
  label: spf13_first_arathi
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  accept 79242
  note: Keep this for the eastern Arathi coast. At the hideout, speak to Illari herself even if you already have her key.

step "TURN IN [Krazek's Cookery] to Krazek." when quest 210 is active
  label: book1138
  goto "Stranglethorn Vale" 26.9 77.2 radius=20 optional
  turnin 210

step "TURN IN [The Rumormonger] to Krazek." when quest 1115 is active
  label: spf16_t1115
  goto "Stranglethorn Vale" 26.95 77.21 radius=20 optional
  turnin 1115

step "ACCEPT [Dream Dust in the Swamp] from Krazek." when level >= 30 and quest 1115 is completed and quest 1116 is not active and quest 1116 is not completed
  label: spf16_a1116
  goto "Stranglethorn Vale" 26.95 77.21 radius=20 optional
  accept 1116

step "ACCEPT [Favor for Krazek] from Krazek." when quest 627 is not active and quest 627 is not completed and quest 210 is completed and item 4278 >= 4
  label: get627
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  accept 627

step "TURN IN [Favor for Krazek] to Krazek." when quest 627 is active and quest 627 is complete
  label: give627
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  turnin 627

step "ACCEPT [Return to Corporal Kaleb] from Krazek." when quest 622 is not active and quest 622 is not completed and quest 627 is completed
  label: get622
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  accept 622

step "ACCEPT [Supplies to Private Thorsen] from Krazek." when level >= 30 and quest 198 is not active and quest 198 is not completed
  label: get198
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  accept 198
  note: If you cannot see the quest, check whether you already delivered the supplies.

step "ACCEPT [Investigate the Camp] from Krazek." when level >= 28 and quest 201 is not active and quest 201 is not completed
  label: get201
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  accept 201
  note: SKIP [Favor for Krazek] without four Lesser Bloodstone Ore. The ore comes from Arathi.

step "ACCEPT [The Haunted Isle] from Krazek." when quest 616 is not completed and quest 616 is not active
  label: book1144
  goto "Stranglethorn Vale" 26.9 77.2 radius=20 optional
  accept 616

step "TURN IN [The Haunted Isle] to Baron Revilgaz." when quest 616 is active
  label: book1145
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  turnin 616

step "ACCEPT [The Stone of the Tides] from Baron Revilgaz." when (quest 578 is not completed and quest 578 is not active) and quest 616 is completed
  label: book1146
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  accept 578

step "TURN IN [Goblin Sponsorship] to Baron Revilgaz." when quest 1181 is active
  label: spf16_early_a34_baron
  goto "Stranglethorn Vale" 27.23 76.87 radius=20 optional
  turnin 1181

step "ACCEPT [Goblin Sponsorship] from Baron Revilgaz." when quest 1181 is completed and zone is "Stranglethorn Vale" and quest 1182 is not active and quest 1182 is not completed
  label: spf16_early_a34_blueprints
  goto "Stranglethorn Vale" 27.23 76.87 radius=20 optional
  accept 1182

step "ACCEPT [Singing Blue Shards] from Crank Fizzlebub." when quest 605 is not completed and quest 605 is not active
  label: book1142
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  accept 605
  note: Save [Zanzil's Secret] for Chapter 25. SKIP [Stranglethorn Fever] at Fin Fizracket due to the waves of summoned enemies.

step "ACCEPT [Bloodscalp Ears] from Kebok." when quest 189 is not completed and quest 189 is not active
  label: book1143
  goto "Stranglethorn Vale" 27.0 77.1 radius=20 optional
  accept 189

step "ACCEPT [Hostile Takeover] from Kebok." when quest 213 is not completed and quest 213 is not active
  label: book1150
  goto "Stranglethorn Vale" 27.0 77.1 radius=20 optional
  accept 213

step "ACCEPT [Scaring Shaky] from \"Sea Wolf\" MacKinley." when quest 606 is not completed and quest 606 is not active
  label: book1148
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  accept 606
  note: SKIP [The Captain's Chest] at Captain Smotts. Elite giant.

step "ACCEPT [Supply and Demand] from Drizzlik." when quest 575 is not completed and quest 575 is not active
  label: book1141
  goto "Stranglethorn Vale" 28.3 77.6 radius=20 optional
  accept 575
  note: Hunt River Crocolisks near the northern camp. Save the Snapjaw follow-up for Chapter 25.

step "ACCEPT [Akiris by the Bundle] from Privateer Bloads." when level >= 38 and quest 617 is not active and quest 617 is not completed and quest 623 is not active and quest 623 is not completed
  label: book1149
  goto "Stranglethorn Vale" 26.76 76.38 radius=20 optional
  accept 617
  note: Collect the reeds on the coast north of the tunnel. SKIP [The Monogrammed Sash] from Mok'rash. Elite giant.

step "ACCEPT [The Bloodsail Buccaneers] from First Mate Crazz." when level >= 37 and quest 595 is not active and quest 595 is not completed
  label: book1147
  goto "Stranglethorn Vale" 28.1 76.2 radius=20 optional
  accept 595

step "TURN IN [The Bloodsail Buccaneers] to the Bloodsail Correspondence at the cove." when quest 595 is active
  label: book1151
  goto "Stranglethorn Vale" 27.28 69.52 radius=20 optional
  turnin 595

step "ACCEPT [The Bloodsail Buccaneers] from the Bloodsail Correspondence." when level >= 37 and quest 597 is not active and quest 597 is not completed and quest 595 is completed
  label: book1152
  goto "Stranglethorn Vale" 27.28 69.52 radius=20 optional
  accept 597

step "Kill Naga Explorers for 10 Bundles of Akiris Reed." when quest 617 is active and quest 617 is not complete
  label: grouped_book1153
  goto "Stranglethorn Vale" 24.63 61.47 radius=20 optional
  complete 617
  note: Follow the low shore north along the cape. Avoid the cliff above the beach.

step "Kill Elder Mistvale Gorillas for 5 Mistvale Giblets." when quest 606 is active and quest 606 is not complete
  label: mistvale
  goto "Stranglethorn Vale" 34.40 62.52 radius=20 optional
  complete 606
  note: Return to the road before heading east into Mistvale Valley.

step "Follow the road north past the ruins. Stay clear of Grom'gol."
  label: northRoad
  goto "Stranglethorn Vale" 39.0 42.0 radius=20
  note: Save the Skullsplitter grind for Chapter 25 to combine tusks, fetishes and quest drops.

step "ACCEPT [Reduce, Reuse, Reconcile] from Gnaz Blunderflame on the bluff." when game is forever and level >= 31 and quest 97420 is not active and quest 97420 is not completed
  label: forever97420accept
  goto "Stranglethorn Vale" 50.98 35.21 radius=20 optional
  accept 97420
  note: Follow the slope up to the workshop. Collect the oil while fighting Geologists at the lake.

step "Complete the Lake Nazferiti hunting and collection circuit." when (quest 192 is active and quest 192 is not complete) or (quest 213 is active and quest 213 is not complete) or (quest 1182 is active and quest 1182 is not complete) or (game is forever and quest 97420 is active and quest 97420 is not complete)
  label: grouped_book1164
  > Kill 10 Shadowmaw Panthers. when quest 192 is active and quest 192 is not complete
  goto "Stranglethorn Vale" 48.12 23.06 radius=20 optional when quest 192 is active and quest 192 is not complete
  complete 192 when quest 192 is active and quest 192 is not complete
  note: Watch for stealth. Collect Tumbled Crystals from nearby Geologists.
  > Collect 8 Tumbled Crystals. when quest 213 is active and quest 213 is not complete
  goto "Stranglethorn Vale" 44.23 20.09 radius=20 optional when quest 213 is active and quest 213 is not complete
  complete 213 when quest 213 is active and quest 213 is not complete
  > Collect Fuel Regulator Blueprints. when quest 1182 is active and quest 1182 is not complete
  goto "Stranglethorn Vale" 43.36 20.36 radius=20 optional when quest 1182 is active and quest 1182 is not complete
  complete 1182 objective=1 when quest 1182 is active and quest 1182 is not complete
  > Collect 4 Drums of Crude Oil. when game is forever and quest 97420 is active and quest 97420 is not complete
  goto "Stranglethorn Vale" 43.04 19.31 radius=20 optional when game is forever and quest 97420 is active and quest 97420 is not complete
  collect 277986 count=4 for=97420 when game is forever and quest 97420 is active and quest 97420 is not complete
  note: Check the shoreline at 42.65, 18.56 for more Mechanics.

step "TURN IN [Reduce, Reuse, Reconcile] to Gnaz Blunderflame." when game is forever and quest 97420 is active and quest 97420 is complete
  label: forever97420turnin
  goto "Stranglethorn Vale" 50.98 35.21 radius=20 optional
  turnin 97420

step "Loot 2 Large River Crocolisk Skins from River Crocolisks." when quest 575 is active and quest 575 is not complete
  label: book1156
  goto "Stranglethorn Vale" 39.88 14.44 radius=20 optional
  complete 575
  note: Use River Crocolisks here. Save the Snapjaws for [Some Assembly Required].

step "TURN IN [Supplies to Private Thorsen] to Private Thorsen." when quest 198 is active
  label: give198
  goto "Stranglethorn Vale" 37.98 3.41 radius=20 optional
  turnin 198
  note: Wait for him to return from patrol if needed.

step "TURN IN [Return to Corporal Kaleb] to Corporal Kaleb." when quest 622 is active
  label: give622
  goto "Stranglethorn Vale" 37.74 3.30 radius=20 optional
  turnin 622

step "Walk into the hunters' camp until you get exploration credit." when quest 201 is active and quest 201 is not complete
  label: do201
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  complete 201

step "TURN IN [Panther Mastery] to Sir S. J. Erlgadin." when quest 192 is active and quest 192 is complete
  label: book1170
  goto "Stranglethorn Vale" 35.6 10.5 radius=20 optional
  turnin 192
  note: SKIP the next [Panther Mastery] for Bhag'thera. Elite hunt.

step "TURN IN [Tiger Mastery] to Ajeck Rouack." when quest 188 is active and quest 188 is complete
  label: book1167
  goto "Stranglethorn Vale" 35.6 10.6 radius=20 optional
  turnin 188
  note: Bring your page sets back to Barnil after Zul'Kunda. SKIP [Big Game Hunter] if offered. Elite hunt.

step "ACCEPT [Anything of Value] from Thoroughly Scavenged Supplies." when game is forever and level >= 30 and quest 97328 is not active and quest 97328 is not completed
  label: get97328
  goto "Stranglethorn Vale" 31.62 12.93 radius=20 optional
  accept 97328
  note: Check the wreckage before entering the ruins. If there is no offer, use Next and retry after the key.

step "Read Moon Over the Vale and take the rubbing." when quest 207 is active and quest 207 is not complete
  label: loot2005
  goto "Stranglethorn Vale" 29.48 19.14 radius=20 optional
  collect 2005 count=1 for=207

step "Read Gri'lek the Wanderer underwater at Vile Reef and take the rubbing." when quest 207 is active and quest 207 is not complete
  label: loot2006
  goto "Stranglethorn Vale" 24.76 22.85 radius=20 optional
  collect 2006 count=1 for=207
  note: SKIP [The Vile Reef] if offered. Elite murlocs guard the reef. Approach the tablet from open water and surface for air.

step "Explore the island at the Stone of the Tides until you receive credit." when quest 578 is active and quest 578 is not complete
  label: book1163
  goto "Stranglethorn Vale" 20.8 23.2 radius=20 optional
  complete 578
  note: Approach from the water and watch your breath near Vile Reef.

step "Kill Crystal Spine Basilisks for 10 Singing Crystal Shards." when quest 605 is active and quest 605 is not complete
  label: book1160
  goto "Stranglethorn Vale" 24.07 17.60 radius=20 optional
  complete 605

step "ACCEPT [Where's the Key?] from Zimmix Sputterspark." when game is forever and level >= 30 and quest 97329 is not active and quest 97329 is not completed
  label: forever97329accept
  goto "Stranglethorn Vale" 23.46 12.79 radius=20 optional
  accept 97329
  note: If Zimmix is out on escort, wait for him to return. Keep Bloodscalp Ears and collect shipments while hunting the key.

step "Read Fall of Gurubashi and take the rubbing." when quest 207 is active and quest 207 is not complete
  label: loot2007
  goto "Stranglethorn Vale" 22.95 12.02 radius=20 optional
  collect 2007 count=1 for=207

step "Open the crates in Zul'Kunda for 8 Stolen Shipments." when game is forever and quest 97328 is active and quest 97328 is not complete
  label: loot277953
  goto "Stranglethorn Vale" 24.98 13.05 radius=20 optional
  collect 277953 count=8 for=97328
  note: Check 25.24, 12.85 and 23.10, 12.50 while reading the tablets.

step "Kill Bloodscalp trolls until you loot the Primitive Key." when game is forever and quest 97329 is active and quest 97329 is not complete
  label: forever97329objective
  goto "Stranglethorn Vale" 25.00 11.40 radius=20 optional
  collect 277957 count=1 for=97329
  note: Loot ears and clear a path back to Zimmix.

step "Read The Emperor's Tomb and take the rubbing." when quest 207 is active and quest 207 is not complete
  label: loot2008
  goto "Stranglethorn Vale" 24.70 8.93 radius=20 optional
  collect 2008 count=1 for=207

step "Finish collecting 15 Bloodscalp Ears from the trolls." when quest 189 is active and quest 189 is not complete
  label: book1162
  goto "Stranglethorn Vale" 25.00 11.40 radius=20 optional
  complete 189

step "TURN IN [Where's the Key?] to Zimmix Sputterspark." when game is forever and quest 97329 is active and quest 97329 is complete
  label: forever97329turnin
  goto "Stranglethorn Vale" 23.46 12.79 radius=20 optional
  turnin 97329

step "SKIP [Zimmix's Great Escape] solo if the ambushes are unsafe." when game is forever and quest 97329 is completed and quest 97331 is not active and quest 97331 is not completed
  label: zimmixOffer
  optional
  goto "Stranglethorn Vale" 23.46 12.79 radius=20 optional
  note: For the Wharfmaster follow-up, clear the path first and accept manually. Stay with Zimmix.

step "Follow Zimmix out of the ruins. Defend him until you receive credit." when game is forever and quest 97331 is active and quest 97331 is not complete
  label: do97331
  optional
  complete 97331
  note: Follow the goblin once he moves.

step "ACCEPT [Anything of Value] from Thoroughly Scavenged Supplies." when game is forever and level >= 30 and quest 97328 is not active and quest 97328 is not completed and quest 97329 is completed
  label: wreckRetry
  goto "Stranglethorn Vale" 31.62 12.93 radius=20 optional
  accept 97328
  note: If the wreckage has no quest after the key, continue to the hunters' camp.

step "Open the crates in Zul'Kunda for 8 Stolen Shipments." when game is forever and quest 97328 is active and quest 97328 is not complete
  label: shipRetry
  goto "Stranglethorn Vale" 24.98 13.05 radius=20 optional
  collect 277953 count=8 for=97328
  note: Check 25.24, 12.85 and 23.10, 12.50 for extra shipments.

step "ACCEPT [The Green Hills of Stranglethorn] from Barnil Stonepot." when level >= 30 and quest 583 is completed and quest 338 is not active and quest 338 is not completed and ((item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1) or (item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1) or (item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1) or (item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1) or quest 339 is completed or quest 340 is completed or quest 341 is completed or quest 342 is completed)
  label: spf24_338_accept
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 338
  note: Only accept chapters with every page in your bags. Save incomplete sets for Chapter 25.

step "ACCEPT [Chapter I] from Barnil Stonepot." when quest 338 is active and quest 339 is not active and quest 339 is not completed and item 2725 >= 1 and item 2728 >= 1 and item 2730 >= 1 and item 2732 >= 1
  label: spf24_339_accept
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 339
  note: Save pages 1, 4, 6, 8.

step "TURN IN [Chapter I] to Barnil Stonepot." when quest 339 is active and quest 339 is complete
  label: spf24_339_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 339

step "ACCEPT [Chapter II] from Barnil Stonepot." when quest 338 is active and quest 340 is not active and quest 340 is not completed and item 2734 >= 1 and item 2735 >= 1 and item 2738 >= 1 and item 2740 >= 1
  label: spf24_340_accept
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 340
  note: Save pages 10, 11, 14, 16.

step "TURN IN [Chapter II] to Barnil Stonepot." when quest 340 is active and quest 340 is complete
  label: spf24_340_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 340

step "ACCEPT [Chapter III] from Barnil Stonepot." when quest 338 is active and quest 341 is not active and quest 341 is not completed and item 2742 >= 1 and item 2744 >= 1 and item 2745 >= 1 and item 2748 >= 1
  label: spf24_341_accept
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 341
  note: Save pages 18, 20, 21, 24.

step "TURN IN [Chapter III] to Barnil Stonepot." when quest 341 is active and quest 341 is complete
  label: spf24_341_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 341

step "ACCEPT [Chapter IV] from Barnil Stonepot." when quest 338 is active and quest 342 is not active and quest 342 is not completed and item 2749 >= 1 and item 2750 >= 1 and item 2751 >= 1
  label: spf24_342_accept
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  accept 342
  note: Save pages 25, 26, 27.

step "TURN IN [Chapter IV] to Barnil Stonepot." when quest 342 is active and quest 342 is complete
  label: spf24_342_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  turnin 342

step "TURN IN [The Green Hills of Stranglethorn] to Barnil Stonepot." when quest 338 is active and quest 338 is complete
  label: spf24_338_turnin
  goto "Stranglethorn Vale" 35.7 10.5 radius=20 optional
  note: Keep any unfinished pages for a later camp visit.
  turnin 338

step "TURN IN [Kurzen's Mystery] to Brother Nimetz." when quest 207 is active and quest 207 is complete
  label: give207
  goto "Stranglethorn Vale" 37.83 3.56 radius=20 optional
  turnin 207

step "ACCEPT [Troll Witchery] from Brother Nimetz." when quest 205 is not active and quest 205 is not completed and quest 207 is completed
  label: get205
  goto "Stranglethorn Vale" 37.83 3.56 radius=20 optional
  accept 205
  note: Collect the fetishes with Skullsplitter Tusks and other drops in Chapter 25.

step "Hearth to the Booty Bay inn."
  label: book1171
  goto "Stranglethorn Vale" 27.04 77.31 radius=20
  use 6948
  note: If you are not bound here or the stone is unavailable, follow the road south and advance this step at the inn. This step completes when you arrive, whether you hearth or travel.

step "Return to the Salty Sailor Tavern in Booty Bay."
  label: book1172
  goto "Stranglethorn Vale" 27.04 77.31 radius=20
  note: Look for Cortello's Riddle aboard the ships in Chapter 25. Keep any unfinished Green Hills pages. Save [Whiskey Slim's Lost Grog] for the last Chapter 25 inn stop.

step "Buy one Cherry Grog from Nixxrax Fillamug at the downstairs bar." when game is forever and ((quest 79235 is active) or (quest 79235 is completed and quest 79236 is not active)) and quest 79236 is not completed
  label: spf13_return_grog
  optional
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  collect 4600 count=1
  note: Keep one bottle in your bags for Tokal upstairs. If you are short on coin, choose Next and keep the errand for a later inn visit.

step "Buy a Cherry Grog for your active tavern errand." when game is forever and quest 79236 is active and quest 79236 is not complete
  label: spf13_return_carried
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  complete 79236 objective=1
  note: Use the downstairs bar. A bottle in the bank must be withdrawn or replaced.

step "Use the scroll in your bags to ACCEPT [Cortello's Riddle]." when level >= 35 and item 4056 >= 1 and quest 624 is not active and quest 624 is not completed
  label: book1173
  use 4056
  accept 624
  note: Keep it for the bridge in the Swamp of Sorrows.

step "TURN IN [On the Lam] to Tokal upstairs." when game is forever and quest 79235 is active
  label: spf13_return_tokal
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  turnin 79235
  note: Take the tavern stairs to the same level as Krazek.

step "ACCEPT [Cherry for Your Thoughts?] from Tokal." when game is forever and level >= 30 and quest 79236 is not active and quest 79236 is not completed and quest 79235 is completed
  label: spf13_return_cherry
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  accept 79236

step "Get one Cherry Grog for Tokal if your bags are empty." when game is forever and quest 79236 is active and quest 79236 is not complete
  label: spf13_return_refill
  goto "Stranglethorn Vale" 27.04 77.17 radius=20 optional
  complete 79236 objective=1
  note: Nixxrax sells it one floor down. If short on coin, choose Next and keep the errand for a later inn visit.

step "TURN IN [Cherry for Your Thoughts?] to Tokal upstairs." when game is forever and quest 79236 is active and quest 79236 is complete
  label: spf13_return_reward
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  turnin 79236

step "ACCEPT [No Honor Among Thieves] from Tokal." when game is forever and level >= 30 and quest 79242 is not active and quest 79242 is not completed and quest 79236 is completed
  label: spf13_return_arathi
  goto "Stranglethorn Vale" 27.00 77.20 radius=20 optional
  accept 79242
  note: Keep this for the eastern Arathi coast. At the hideout, speak to Illari herself even if you already have her key.

step "TURN IN [Investigate the Camp] to Krazek." when quest 201 is active and quest 201 is complete
  label: give201
  goto "Stranglethorn Vale" 26.94 77.21 radius=20 optional
  turnin 201

step "TURN IN [Singing Blue Shards] to Crank Fizzlebub." when quest 605 is active and quest 605 is complete
  label: book1178
  goto "Stranglethorn Vale" 27.12 77.21 radius=20 optional
  turnin 605

step "ACCEPT [Venture Company Mining] from Crank Fizzlebub. Loot the crystals in Chapter 25." when (quest 600 is not completed and quest 600 is not active) and quest 605 is completed
  label: book1179
  goto "Stranglethorn Vale" 27.1 77.2 radius=20 optional
  accept 600

step "TURN IN [Hostile Takeover] to Kebok." when quest 213 is active and quest 213 is complete
  label: book1181
  goto "Stranglethorn Vale" 27.0 77.1 radius=20 optional
  turnin 213

step "TURN IN [Bloodscalp Ears] to Kebok." when quest 189 is active and quest 189 is complete
  label: book1180
  goto "Stranglethorn Vale" 27.0 77.1 radius=20 optional
  turnin 189

step "ACCEPT [Skullsplitter Tusks] from Kebok." when level >= 37 and quest 209 is not active and quest 209 is not completed and quest 189 is completed
  label: get209
  goto "Stranglethorn Vale" 27.0 77.1 radius=20 optional
  accept 209
  note: Collect tusks in Chapter 25.

step "TURN IN [The Stone of the Tides] to Baron Revilgaz." when quest 578 is active and quest 578 is complete
  label: book1182
  goto "Stranglethorn Vale" 27.23 76.87 radius=20 optional
  turnin 578

step "ACCEPT [Water Elementals] from Baron Revilgaz." when (quest 601 is not completed and quest 601 is not active) and quest 578 is completed
  label: book1183
  goto "Stranglethorn Vale" 27.2 76.9 radius=20 optional
  accept 601

step "TURN IN [Goblin Sponsorship] to Baron Revilgaz." when quest 1182 is complete and quest 1182 is active
  label: spf16_early_a34_plans_back
  goto "Stranglethorn Vale" 27.23 76.87 radius=20 optional
  turnin 1182

step "ACCEPT [Goblin Sponsorship] from Baron Revilgaz." when zone is "Stranglethorn Vale" and quest 1182 is completed and quest 1183 is not active and quest 1183 is not completed
  label: spf16_early_a34_pozzik
  goto "Stranglethorn Vale" 27.23 76.87 radius=20 optional
  accept 1183

step "TURN IN [Supply and Demand] to Drizzlik." when quest 575 is active and quest 575 is complete
  label: book1176
  goto "Stranglethorn Vale" 28.3 77.6 radius=20 optional
  turnin 575

step "ACCEPT [Some Assembly Required] from Drizzlik." when (quest 577 is not completed and quest 577 is not active) and quest 575 is completed
  label: book1177
  goto "Stranglethorn Vale" 28.3 77.6 radius=20 optional
  accept 577

step "TURN IN [Akiris by the Bundle] to Privateer Bloads." when quest 617 is active and quest 617 is complete
  label: book1192
  goto "Stranglethorn Vale" 26.76 76.38 radius=20 optional
  turnin 617

step "ACCEPT [Akiris by the Bundle] from Privateer Bloads." when level >= 38 and quest 623 is not active and quest 623 is not completed and quest 617 is completed
  label: get623
  goto "Stranglethorn Vale" 26.76 76.38 radius=20 optional
  accept 623
  note: Keep this bundle for Privateer Groy in Theramore, Chapter 27.

step "TURN IN [Anything of Value] to Wharfmaster Lozgil." when game is forever and quest 97328 is active and quest 97328 is complete
  label: wharf97328return
  goto "Stranglethorn Vale" 26.35 73.56 radius=20 optional
  turnin 97328

step "TURN IN [Zimmix's Great Escape] to Wharfmaster Lozgil." when game is forever and quest 97331 is active and quest 97331 is complete
  label: wharf97331return
  goto "Stranglethorn Vale" 26.35 73.56 radius=20 optional
  turnin 97331

step "ACCEPT [Twice Misplaced Trust] from Wharfmaster Lozgil." when game is forever and level >= 36 and quest 97328 is completed and quest 97331 is completed and quest 97332 is available and quest 97332 is not active and quest 97332 is not completed
  label: cp12_97332_pickup
  goto "Stranglethorn Vale" 26.4 73.5 radius=20 optional
  accept 97332
  note: Deliver to Wharfmaster Whizzbuzz during Chapter 26a in Powderfuse Port.

step "TURN IN [Scaring Shaky] to Shaky Phillipe." when quest 606 is active and quest 606 is complete
  label: book1188
  goto "Stranglethorn Vale" 26.90 73.59 radius=20 optional
  turnin 606

step "ACCEPT [Return to MacKinley] from \"Shaky\" Phillipe." when (quest 607 is not completed and quest 607 is not active) and quest 606 is completed
  label: book1189
  goto "Stranglethorn Vale" 26.9 73.6 radius=20 optional
  accept 607

step "TURN IN [Return to MacKinley] to \"Sea Wolf\" MacKinley." when quest 607 is active
  label: book1190
  goto "Stranglethorn Vale" 27.8 77.1 radius=20 optional
  turnin 607
  note: SKIP [Voodoo Dues] until the next Booty Bay visit before the Chapter 25 Zanzil circuit.

step "ACCEPT [The Bloodsail Buccaneers] from First Mate Crazz." when level >= 37 and quest 595 is not active and quest 595 is not completed
  label: book1147late
  goto "Stranglethorn Vale" 28.1 76.2 radius=20 optional
  accept 595

step "TURN IN [The Bloodsail Buccaneers] to the Bloodsail Correspondence at the cove." when quest 595 is active
  label: book1151late
  goto "Stranglethorn Vale" 27.28 69.52 radius=20 optional
  turnin 595

step "ACCEPT [The Bloodsail Buccaneers] from the Bloodsail Correspondence." when level >= 37 and quest 597 is not active and quest 597 is not completed and quest 595 is completed
  label: book1152late
  goto "Stranglethorn Vale" 27.28 69.52 radius=20 optional
  accept 597

step "TURN IN [The Bloodsail Buccaneers] to First Mate Crazz." when quest 597 is active
  label: book1184
  goto "Stranglethorn Vale" 28.1 76.2 radius=20 optional
  turnin 597

step "ACCEPT [The Bloodsail Buccaneers] from First Mate Crazz." when (quest 599 is not completed and quest 599 is not active) and quest 597 is completed and level >= 37
  label: book1185
  goto "Stranglethorn Vale" 28.1 76.2 radius=20 optional
  accept 599

step "TURN IN [The Bloodsail Buccaneers] to Fleet Master Seahorn." when quest 599 is active
  label: book1186
  goto "Stranglethorn Vale" 27.2 77.0 radius=20 optional
  turnin 599

step "ACCEPT [The Bloodsail Buccaneers] from Fleet Master Seahorn." when (quest 604 is not completed and quest 604 is not active) and quest 599 is completed and level >= 37
  label: book1187
  goto "Stranglethorn Vale" 27.2 77.0 radius=20 optional
  accept 604
  note: Chapter 25 starts the beach objectives. Save the captains for a separate decision.

step "ACCEPT [Skullsplitter Tusks] from Kebok." when level >= 37 and quest 209 is not active and quest 209 is not completed and quest 189 is completed
  label: tuskLate
  goto "Stranglethorn Vale" 27.0 77.1 radius=20 optional
  accept 209
  note: Carry this hunt into Chapter 25.

step "ACCEPT [Up to Snuff] from Deeg." when (quest 587 is not completed and quest 587 is not active) and quest 595 is completed and level >= 37
  label: book1193
  goto "Stranglethorn Vale" 26.9 77.3 radius=20 optional
  accept 587
  note: Collect Snuff during the Chapter 25 beach circuit.

step "ACCEPT [Keep An Eye Out] from Dizzy One-Eye at the tunnel." when level >= 37 and quest 576 is not active and quest 576 is not completed and quest 595 is completed
  label: get576
  goto "Stranglethorn Vale" 28.59 75.90 radius=20 optional
  accept 576
  note: Loot the eye while collecting Snuff in Chapter 25.

step "Open Half-Buried Bottles until you find a Carefully Folded Note." when level >= 45 and quest 594 is not active and quest 594 is not completed
  label: book1154
  goto "Stranglethorn Vale" 36.18 81.04 radius=20 optional
  collect 4098 count=1
  note: Check the beach at 36.11, 80.47 and 36.41, 78.41.

step "USE the Carefully Folded Note in your bags to ACCEPT [Message in a Bottle]." when level >= 45 and quest 594 is not active and quest 594 is not completed
  label: book1174
  use 4098
  accept 594

step "TURN IN [Message in a Bottle] to Princess Poobah." when quest 594 is active
  label: book1175
  goto "Stranglethorn Vale" 38.53 80.58 radius=20 optional
  turnin 594
  note: SKIP the second [Message in a Bottle]. Elite rescue.

step "ACCEPT [Akiris by the Bundle] from Privateer Bloads." when level >= 38 and quest 617 is not active and quest 617 is not completed and quest 623 is not active and quest 623 is not completed
  label: lateReeds
  goto "Stranglethorn Vale" 26.76 76.38 radius=20 optional
  accept 617
  note: Chapter 25 covers the reed hunt if you missed it on the coast.

step "Return to the Booty Bay inn for Chapter 25."
  label: handoff24
  goto "Stranglethorn Vale" 27.0 77.3 radius=20
  note: Keep your hearth bound here. Carry any active reed hunt into Chapter 25. Save the delivery bundle for Theramore.
]])
