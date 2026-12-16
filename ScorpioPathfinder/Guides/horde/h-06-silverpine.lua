ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 97326 "Rocks to Rests"
  quest 97275 "Whuut's the Rush"
  quest 97249 "Favorite Food"
  quest 97246 "Meal Appeal"
  quest 97242 "Yelmak's Medley"
  quest 5726 "Hidden Enemies"
  quest 5727 "Hidden Enemies"
  quest 358 "Graverobbers"
  quest 398 "Wanted: Maggot Eye"
  quest 359 "Forsaken Duties"
  quest 360 "Return to the Magistrate"
  quest 356 "Rear Guard Patrol"
  quest 405 "The Prodigal Lich"
  quest 96899 "Bandarion Keep"
  quest 96896 "A Righteous Cause"
  quest 98545 "Leonid's Letter"
  quest 99152 "As Above, So Below"
  quest 99153 "The One That Got Away"
  quest 95314 "That Shadowvale Green Elixir"
  quest 96895 "The Argent Emissary"
  quest 96897 "The Cult of the Damned"
  quest 96898 "Remnants of War"
  zone 1413 "The Barrens"
  zone 1454 "Orgrimmar"
  zone 1411 "Durotar"
  zone 1420 "Tirisfal Glades"
  zone 1421 "Silverpine Forest"
  zone 1447 "Azshara"
  zone 1458 "Undercity"
  quest 264 "Until Death Do Us Part"
  quest 421 "Prove Your Worth"
  quest 422 "Arugal's Folly"
  quest 423 "Arugal's Folly"
  quest 424 "Arugal's Folly"
  quest 425 "Ivar the Foul"
  quest 428 "Lost Deathstalkers"
  quest 429 "Wild Hearts"
  quest 430 "Return to Quinn"
  quest 435 "Escorting Erland"
  quest 437 "The Dead Fields"
  quest 438 "The Decrepit Ferry"
  quest 439 "Rot Hide Clues"
  quest 440 "The Engraved Ring"
  quest 443 "Rot Hide Ichor"
  quest 444 "Rot Hide Origins"
  quest 445 "Delivery to Silverpine Forest"
  quest 447 "A Recipe For Death"
  quest 449 "The Deathstalkers' Report"
  quest 460 "Resting in Pieces"
  quest 461 "The Hidden Niche"
  quest 477 "Border Crossings"
  quest 478 "Maps and Runes"
  quest 479 "Ambermill Investigations"
  quest 481 "Dalar's Analysis"
  quest 482 "Dalaran's Intentions"
  quest 491 "Wand to Bethor"
  quest 493 "Journey to Hillsbrad Foothills"
  quest 3301 "Mura Runetotem"
  quest 1359 "Zinge's Delivery"
  quest 3221 "Speak with Renferrel"
  quest 3923 "Rilli Greasygob"
  quest 3924 "Samophlange Manual"
  quest 91920 "Wild Eyes"
  quest 91921 "Return to Quinn (Again)"
  quest 95981 "Watching the Roads"
  quest 99 "Arugal's Folly"
  quest 98298 "Arugal's Folly"
  quest 98299 "Stop the Spread"

guide h-06-silverpine
title: Chapter 06: Undercity to Silverpine Forest (16-20)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 16-20
version: 12
next: h-07-silverpine-hillsbrad

step "FLY from the Crossroads to Orgrimmar; if already in Orgrimmar, continue to Rilli." when zone is "The Barrens"
  label: orgfly
  goto "The Barrens" 51.5 30.3 radius=20 optional
  fly "Orgrimmar"

step "ACCEPT [Meal Appeal] from Thatog" when game is forever and quest 97246 is not completed and quest 97246 is not active
  label: cp70_forever97246accept
  goto "Orgrimmar" 55.6 72.0 radius=20 optional
  accept 97246
  note: Top floor of the building. Take the ramp up.

step "TURN IN [Meal Appeal] to Borstan" when game is forever and quest 97246 is active
  label: cp70_forever97246turnin
  goto "Orgrimmar" 57.2 53.2 radius=20 optional
  turnin 97246

step "ACCEPT [Favorite Food] from Borstan" when game is forever and quest 97249 is not completed and quest 97249 is not active and quest 97246 is completed
  label: cp70_forever97249accept
  goto "Orgrimmar" 57.2 53.2 radius=20 optional
  accept 97249

step "ACCEPT [Yelmak's Medley] from Kor'geld" when game is forever and quest 97242 is not completed and quest 97242 is not active
  label: cp70_forever97242accept
  goto "Orgrimmar" 56.1 34.0 radius=20 optional
  accept 97242
  note: A gathering errand, no profession training required.

step "Gather cattail and speargrass cuttings in the Valley of Honor" when game is forever and quest 97242 is active
  label: cp70_forever97242complete
  goto "Orgrimmar" 68.0 29.1 radius=45 optional
  complete 97242 objective=1
  > Collect 2 Cattail Cuttings
  complete 97242 objective=2
  > Collect 4 Speargrass Cuttings
  note: Search along the water flows in the Valley of Honor.

step "TURN IN [Rilli Greasygob] to Rilli Greasygob" when quest 3923 is active
  label: book0001
  goto "Orgrimmar" 76.5 24.4 radius=20 optional
  turnin 3923

step "ACCEPT [Samophlange Manual] from Rilli Greasygob; carry the quest for the return to the Barrens." when level >= 10 and quest 3923 is completed and quest 3924 is not completed and quest 3924 is not active
  label: cp66_manual_accept
  goto "Orgrimmar" 76.5 24.4 radius=20 optional
  accept 3924

step "TURN IN [Yelmak's Medley] to Kor'geld" when game is forever and quest 97242 is active and quest 97242 is complete
  label: cp70_forever97242turnin
  goto "Orgrimmar" 56.1 34.0 radius=20 optional
  turnin 97242

step "ACCEPT [Whuut's the Rush] from Yelmak" when game is forever and quest 97275 is not completed and quest 97275 is not active and quest 97242 is completed
  label: cp70_forever97275accept
  goto "Orgrimmar" 56.1 34.0 radius=20 optional
  accept 97275

step "TURN IN [Whuut's the Rush] to Whuut" when game is forever and quest 97275 is active
  label: cp70_forever97275turnin
  goto "Orgrimmar" 55.8 32.8 radius=20 optional
  turnin 97275

step "TURN IN [Favorite Food] to Migi" when game is forever and quest 97249 is active
  label: cp70_forever97249turnin
  goto "Orgrimmar" 36.5 29.0 radius=20 optional
  turnin 97249
  note: Find Migi with the children behind Grommash Hold. i.e. go around the bulding, dont' go it.

step "ACCEPT [Rocks to Rests] from Thra" when game is forever and quest 97326 is not completed and quest 97326 is not active and quest 97249 is completed
  label: cp70_forever97326accept
  goto "Orgrimmar" 36.8 29.0 radius=20 optional
  accept 97326

step "Collect 8 Smooth Boulders around the city" when game is forever and quest 97326 is active
  label: cp70_forever97326complete
  goto "Orgrimmar" 43.4 33.3 radius=45 optional
  complete 97326
  > Collect 8 Smooth Boulders
  note: Search near and behind Grommash Hold.

step "TURN IN [Rocks to Rests] to Thra" when game is forever and quest 97326 is active and quest 97326 is complete
  label: cp70_forever97326turnin
  goto "Orgrimmar" 36.8 29.0 radius=20 optional
  turnin 97326

step "ACCEPT [Hidden Enemies] from Thrall in Grommash Hold" when quest 5726 is not completed and quest 5726 is not active and level >= 14
  label: cp66_skull_accept
  goto "Orgrimmar" 31.7 37.8 radius=20 optional
  accept 5726
  note: Complete the two solo parts before boarding the zeppelin.

step "LEAVE Orgrimmar for Skull Rock." when quest 5726 is active and quest 5726 is not complete and zone is "Orgrimmar"
  label: cp66_skull_leave
  leave "Orgrimmar"

step "GO TO Skull Rock, just east of the Orgrimmar gate." when quest 5726 is active and quest 5726 is not complete
  label: cp66_spf5726_path01
  goto "Durotar" 55.1 9.91 radius=20
  note: Follow the cliffs east from the Orgrimmar gate to the cave entrance.

step "KILL Burning Blade cultists in Skull Rock until the Lieutenant's Insignia drops for [Hidden Enemies]." when quest 5726 is active and quest 5726 is not complete
  label: cp66_spf5726_complete
  goto "Durotar" 54.06 8.86 radius=20 optional
  complete 5726
  > KILL Burning Blade Apprentices inside Skull Rock until 1 Lieutenant's Insignia drops
  note: Required drop. Keep killing cultists until it drops.

step "Retrace the tunnel to the coastal entrance." when quest 5726 is active and quest 5726 is complete
  label: cp66_skullExitAgain02
  requires: cp66_spf5726_path01
  goto "Durotar" 55.1 9.91 radius=20

step "LEAVE Skull Rock and return to Orgrimmar." when quest 5726 is active and quest 5726 is complete
  label: cp66_spf5726_return
  requires: cp66_spf5726_path01
  enter "Orgrimmar"
  goto "Orgrimmar" 49 93 radius=20 optional

step "TURN IN [Hidden Enemies] to Thrall" when quest 5726 is active and quest 5726 is complete
  label: cp66_hidden_enemies_ready_turnin
  goto "Orgrimmar" 31.7 37.8 radius=20 optional
  turnin 5726

step "ACCEPT [Hidden Enemies] (Part 2) from Thrall" when quest 5726 is completed and quest 5727 is not completed and quest 5727 is not active
  label: cp66_spf5727_accept
  goto "Orgrimmar" 31.7 37.8 radius=20 optional
  accept 5727

step "TALK to Neeru Fireblade in the Cleft of Shadow for [Hidden Enemies]." when quest 5727 is active and quest 5727 is not complete
  label: cp66_spf5727_complete
  goto "Orgrimmar" 49.5 50.6 radius=20 optional
  complete 5727
  > Enter the Cleft of Shadow tunnel and speak with Neeru Fireblade

step "TURN IN [Hidden Enemies] (Part 2) to Thrall" when quest 5727 is active and quest 5727 is complete
  label: cp66_spf5727_turnin
  goto "Orgrimmar" 31.7 37.8 radius=20 optional
  turnin 5727
  note: Hidden Enemies (Part 3) sends you into Ragefire Chasm, a dungeon. Pathfinder skips it.

step "BOARD the Undercity zeppelin at the Durotar tower outside the Orgrimmar gate; verify destination with the guard"
  label: book0002
  goto "Durotar" 50.8 13.6 radius=20

step "Stay aboard until Tirisfal Glades."
  label: zeppelin06
  enter "Tirisfal Glades"

step "ACCEPT [Delivery to Silverpine Forest] from Apothecary Johaan in Brill" when level >= 9 and quest 445 is not completed and quest 445 is not active
  label: cp26_johaan
  goto "Tirisfal Glades" 59.5 52.4 radius=20 optional
  accept 445

step "ACCEPT [Graverobbers] from Magistrate Sevren" when quest 358 is not completed and quest 358 is not active
  label: cp66_undead050
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  accept 358

step "ACCEPT [Wanted: Maggot Eye] from the wanted board in Brill." when level >= 6 and quest 398 is not completed and quest 398 is not active
  label: cp66_cp56_maggot_recovery
  goto "Tirisfal Glades" 60.7 51.5 radius=20 optional
  accept 398

step "Garren's Haunt: Graverobbers and Maggot Eye" when (quest 358 is active and quest 358 is not complete) or (quest 398 is active and quest 398 is not complete)
  label: cp66_grouped_undead087
  goto "Tirisfal Glades" 58.7 33.6 radius=45 optional when quest 358 is active and quest 358 is not complete
  complete 358 objective=2 when quest 358 is active
  > Kill 5 Rot Hide Mongrels
  goto "Tirisfal Glades" 58.7 30.8 radius=45 optional when quest 398 is active and quest 398 is not complete
  complete 398 when quest 398 is active
  > Loot Maggot Eye's Paw
  goto "Tirisfal Glades" 55.8 42.6 radius=45 optional when quest 358 is active and quest 358 is not complete
  complete 358 objective=1 when quest 358 is active
  > Kill 8 Rot Hide Graverobbers
  complete 358 objective=3 when quest 358 is active
  > Collect 8 Embalming Ichor
  note: Collect ichor as you kill gnolls. Pull Maggot Eye away from the other enemies.

step "TURN IN [Graverobbers] to Magistrate Sevren" when (quest 358 is active) and quest 358 is complete
  label: cp66_undead092
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  turnin 358

step "TURN IN [Wanted: Maggot Eye] to Executor Zygand" when (quest 398 is active) and quest 398 is complete
  label: cp66_undead095
  goto "Tirisfal Glades" 60.6 51.8 radius=20 optional
  turnin 398

step "ACCEPT [Forsaken Duties] from Magistrate Sevren" when quest 358 is completed and quest 359 is not completed and quest 359 is not active
  label: cp66_undead093
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  accept 359

step "ACCEPT [The Prodigal Lich] from Magistrate Sevren" when quest 358 is completed and quest 405 is not completed and quest 405 is not active
  label: cp66_undead094
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  accept 405

step "ACCEPT [That Shadowvale Green Elixir] from Carolai Anise, inside next to Johaan." when game is forever and level >= 7 and quest 95314 is not completed and quest 95314 is not active
  label: cp66_spf95314_accept
  goto "Tirisfal Glades" 59.43 52.19 radius=20 optional
  accept 95314
  > The bottles are in the Shadowvale crypt; Pathfinder collects them with the Bandarion Keep quests.

step "ACCEPT [The Argent Emissary] from Deathguard Terrence in Brill." when game is forever and level >= 10 and quest 96895 is not completed and quest 96895 is not active
  label: cp26_spf96895_accept
  goto "Tirisfal Glades" 61.50 53.50 radius=20 optional
  accept 96895
  > Deliver this to Hadric Harlson beside Deathguard Linnea's camp east of Brill.

step "TURN IN [Forsaken Duties] to Deathguard Linnea" when quest 359 is active
  label: cp66_undead110
  goto "Tirisfal Glades" 65.5 60.3 radius=20 optional
  turnin 359

step "ACCEPT [Return to the Magistrate] from Deathguard Linnea" when quest 359 is completed and quest 360 is not completed and quest 360 is not active
  label: cp66_undead111
  goto "Tirisfal Glades" 65.5 60.3 radius=20 optional
  accept 360

step "ACCEPT [Rear Guard Patrol] from Deathguard Linnea" when quest 356 is not completed and quest 356 is not active
  label: cp66_undead112
  goto "Tirisfal Glades" 65.5 60.3 radius=20 optional
  accept 356

step "Balnir Farmstead patrol" when (quest 356 is active and quest 356 is not complete)
  label: cp66_grouped_undead113
  goto "Tirisfal Glades" 76.5 60.5 radius=45 optional when quest 356 is active and quest 356 is not complete
  complete 356 objective=2 when quest 356 is active
  > Kill 8 Wandering Spirits
  goto "Tirisfal Glades" 76.5 61.1 radius=45 optional when quest 356 is active and quest 356 is not complete
  complete 356 objective=1 when quest 356 is active
  > Kill 8 Bleeding Horrors

step "TURN IN [Rear Guard Patrol] to Deathguard Linnea" when (quest 356 is active) and quest 356 is complete
  label: cp66_undead117
  goto "Tirisfal Glades" 65.5 60.3 radius=20 optional
  turnin 356
  note: SKIP the second [Rear Guard Patrol]. Riptear is elite.

step "TURN IN [The Argent Emissary] to Hadric Harlson." when game is forever and quest 96895 is active
  label: cp26_spf96895_turnin
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  turnin 96895

step "ACCEPT [The Cult of the Damned] from Hadric Harlson." when game is forever and level >= 10 and quest 96895 is completed and quest 96897 is not completed and quest 96897 is not active
  label: cp26_spf96897_accept
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  accept 96897

step "ACCEPT [Remnants of War] from Hadric Harlson." when game is forever and level >= 10 and quest 96895 is completed and quest 96898 is not completed and quest 96898 is not active
  label: cp26_spf96898_accept
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  accept 96898

step "The Cult of the Damned and nearby quests" when (game is forever and quest 96897 is active and quest 96897 is not complete) or (game is forever and quest 96898 is active and quest 96898 is not complete)
  label: cp26_grouped_spf96897
  goto "Tirisfal Glades" 68.26 64.73 radius=20 optional when game is forever and quest 96897 is active
  complete 96897 objective=1 when game is forever and quest 96897 is active
  > KILL 8 Dark Neophyte
  complete 96897 objective=2 when game is forever and quest 96897 is active
  > KILL 8 Dark Enforcer
  goto "Tirisfal Glades" 69.3 66.2 radius=20 optional when game is forever and quest 96898 is active
  complete 96898 objective=1 when game is forever and quest 96898 is active
  > COLLECT 12 Necrotic Crystal Fragment from the black crystals on the ground and from the cultists
  note: The cult camp is a short walk southeast of Hadric. Pull the cultists one or two at a time.

step "TURN IN [The Cult of the Damned] to Hadric Harlson." when game is forever and quest 96897 is active and quest 96897 is complete
  label: cp26_spf96897_turnin
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  turnin 96897

step "TURN IN [Remnants of War] to Hadric Harlson." when game is forever and quest 96898 is active and quest 96898 is complete
  label: cp26_spf96898_turnin
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  turnin 96898

step "ACCEPT [Bandarion Keep] from Hadric Harlson." when game is forever and level >= 10 and quest 96897 is completed and quest 96898 is completed and quest 96899 is not completed and quest 96899 is not active
  label: cp66_cp22_spf96899_accept
  goto "Tirisfal Glades" 65.93 61.11 radius=20 optional
  accept 96899
  > Carry this to Bandarion Keep in western Tirisfal at the end of the chapter.

step "TURN IN [Return to the Magistrate] to Magistrate Sevren" when quest 360 is active
  label: cp66_undead118
  goto "Tirisfal Glades" 61.3 50.8 radius=20 optional
  turnin 360

step "GO WEST from Brill along the road toward Bandarion Keep." when game is forever and (quest 96899 is active or (quest 95314 is active and quest 95314 is not complete))
  label: cp66_spf96899_path01
  goto "Tirisfal Glades" 28.5 46.5 radius=20

step "Continue west past the farmland." when game is forever and (quest 96899 is active or (quest 95314 is active and quest 95314 is not complete))
  label: cp66_spf96899_path02
  goto "Tirisfal Glades" 26.5 46.9 radius=20

step "Follow the track southwest toward the keep." when game is forever and (quest 96899 is active or (quest 95314 is active and quest 95314 is not complete))
  label: cp66_spf96899_path03
  goto "Tirisfal Glades" 24.0 49.9 radius=20

step "TURN IN [Bandarion Keep] to Leonid Barthalomew the Revered, upstairs inside the keep." when game is forever and quest 96899 is active
  label: cp66_spf96899_turnin
  goto "Tirisfal Glades" 22.03 44.73 radius=20 optional
  turnin 96899

step "ACCEPT [A Righteous Cause] from Leonid Barthalomew the Revered." when game is forever and quest 96899 is completed and quest 96896 is not completed and quest 96896 is not active
  label: cp66_spf96896_accept
  goto "Tirisfal Glades" 22.03 44.73 radius=20 optional
  accept 96896

step "TURN IN [A Righteous Cause] to Leonid Barthalomew the Revered." when game is forever and quest 96896 is active
  label: cp66_spf96896_turnin
  goto "Tirisfal Glades" 22.03 44.73 radius=20 optional
  turnin 96896

step "ACCEPT [Leonid's Letter] from Leonid Barthalomew the Revered." when game is forever and quest 96896 is completed and quest 98545 is not completed and quest 98545 is not active
  label: cp66_spf98545_accept
  goto "Tirisfal Glades" 22.03 44.73 radius=20 optional
  accept 98545
  > Deliver this to Glix Xizzix in the Undercity Trade Quarter.

step "ACCEPT [The One That Got Away] from Ephram Barbaro." when game is forever and level >= 10 and quest 96896 is completed and quest 99153 is not completed and quest 99153 is not active
  label: cp66_spf99153_accept
  goto "Tirisfal Glades" 20.16 46.49 radius=20 optional
  accept 99153

step "ACCEPT [As Above, So Below] from Hilda the Breaker." when game is forever and level >= 10 and quest 96896 is completed and quest 99152 is not completed and quest 99152 is not active
  label: cp66_spf99152_accept
  goto "Tirisfal Glades" 22.05 47.14 radius=20 optional
  accept 99152
  note: Hilda walks around the keep grounds.

step "GO TO the Shadowvale crypt entrance southwest of the keep." when game is forever and ((quest 99153 is active and quest 99153 is not complete) or (quest 99152 is active and quest 99152 is not complete) or (quest 95314 is active and quest 95314 is not complete))
  label: cp66_spf99152_path01
  goto "Tirisfal Glades" 12.90 65.73 radius=10
  note: SKIP [Whispering Horror Residue] while solo. Its source is an elite in this crypt.

step "Shadowvale crypt quests" when (game is forever and quest 99153 is active and quest 99153 is not complete) or (game is forever and quest 99152 is active and quest 99152 is not complete) or (game is forever and quest 95314 is active and quest 95314 is not complete)
  label: cp66_grouped_spf99152
  goto "Tirisfal Glades" 10.09 66.23 radius=20 optional when game is forever and quest 99152 is active
  complete 99152 objective=1 when game is forever and quest 99152 is active
  > KILL Shadowvale Lurchers and Mystics until you have 6 Faintly Glowing Bone
  goto "Tirisfal Glades" 10.09 66.23 radius=20 optional when game is forever and quest 95314 is active
  complete 95314 objective=1 when game is forever and quest 95314 is active
  > CLICK the green glass bottles until you have 8 Bottle of Whispering Elixir
  goto "Tirisfal Glades" 9.75 69.39 radius=20 optional when game is forever and quest 99153 is active
  complete 99153 objective=1 when game is forever and quest 99153 is active
  > CLICK the Glowing Crystal Fragment deeper in the crypt
  note: All three objectives are inside the crypt. Required drops: keep killing until all 6 bones drop.

step "LEAVE the Shadowvale crypt by the entrance." when game is forever and subzone is "Shadowvale"
  label: cp66_spf99152_exit01
  goto "Tirisfal Glades" 12.90 65.73 radius=10

step "TURN IN [As Above, So Below] to Hilda the Breaker." when game is forever and quest 99152 is active and quest 99152 is complete
  label: cp66_spf99152_turnin
  goto "Tirisfal Glades" 21.95 47.24 radius=20 optional
  turnin 99152

step "TURN IN [The One That Got Away] to Ephram Barbaro." when game is forever and quest 99153 is active and quest 99153 is complete
  label: cp66_spf99153_turnin
  goto "Tirisfal Glades" 20.16 46.49 radius=20 optional
  turnin 99153

step "RETURN east along the road to Brill." when game is forever and ((quest 95314 is active and quest 95314 is complete) or quest 98545 is active)
  label: cp66_spf95314_path01
  goto "Tirisfal Glades" 28.5 46.5 radius=20

step "TURN IN [That Shadowvale Green Elixir] to Carolai Anise in Brill." when game is forever and quest 95314 is active and quest 95314 is complete
  label: cp66_spf95314_turnin
  goto "Tirisfal Glades" 59.43 52.20 radius=20 optional
  turnin 95314

step "GO TO Enter the Undercity from the Ruins of Lordaeron (Tirisfal Glades 61.9, 65.0)."
  label: book0003
  goto "Tirisfal Glades" 61.9 65 radius=20

step "Take the lift down into the Undercity."
  label: uc06
  enter "Undercity"

step "TAKE FP Michael Garrett, Undercity (Undercity 63.3, 48.6)."
  label: book0004
  goto "Undercity" 63.3 48.6 radius=20 optional
  taxi "Undercity"

step "TURN IN [The Prodigal Lich] to Bethor Iceshard" when quest 405 is active
  label: cp66_undead129
  goto "Undercity" 84.1 17.4 radius=20 optional
  turnin 405
  note: SKIP [The Lich's Identity] on this visit; it requires multiple separate returns to Brightwater Lake and Undercity.

step "TURN IN [Leonid's Letter] to Glix Xizzix in the Trade Quarter." when game is forever and quest 98545 is active
  label: cp66_spf98545_turnin
  goto "Undercity" 70.04 47.30 radius=20 optional
  turnin 98545

step "GO TO South through the Tirisfal/Silverpine road to the Sepulcher (43.0, 41.0)."
  label: book0006
  goto "Silverpine Forest" 43 41 radius=20

step "TAKE FP Karos Razok, the Sepulcher (45.6, 42.6)."
  label: book0007
  goto "Silverpine Forest" 45.6 42.6 radius=20 optional
  taxi "Sepulcher"

step "TURN IN [Mura Runetotem] to Mura Runetotem" when quest 3301 is active
  label: book0008
  goto "Silverpine Forest" 42.9 42.0 radius=20 optional
  turnin 3301

step "TURN IN [Until Death Do Us Part] to Yuriv's Tombstone" when quest 264 is active
  label: book0009
  goto "Silverpine Forest" 44.2 42.7 radius=20 optional
  turnin 264

step "TURN IN [Delivery to Silverpine Forest] to Apothecary Renferrel" when quest 445 is active
  label: delivery
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  turnin 445

step "ACCEPT [A Recipe For Death] from Apothecary Renferrel" when quest 447 is not completed and quest 447 is not active
  label: book0005
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 447

step "ACCEPT [Prove Your Worth] from Dalar Dawnweaver." when quest 421 is not completed and quest 421 is not active
  label: book0010
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  accept 421

step "ACCEPT [Lost Deathstalkers] from High Executor Hadrec" when quest 428 is not completed and quest 428 is not active
  label: book0011
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  accept 428

step "ACCEPT [The Dead Fields] from High Executor Hadrec." when quest 437 is not completed and quest 437 is not active
  label: book0012
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  accept 437

step "ACCEPT [Border Crossings] from Shadow Priest Allister." when quest 477 is not completed and quest 477 is not active
  label: book0013
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  accept 477

step "KILL 5 Moonrage Whitescalp around (51.0, 40.0) for [Prove Your Worth]." when quest 421 is active
  label: book0017
  goto "Silverpine Forest" 51 40 radius=20 optional
  complete 421
  > KILL 5 Moonrage Whitescalp

step "TURN IN [Prove Your Worth] to Dalar Dawnweaver." when (quest 421 is active) and quest 421 is complete
  label: book0018
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 421

step "ACCEPT [Arugal's Folly] from Dalar Dawnweaver" when quest 422 is not completed and quest 422 is not active and quest 421 is completed
  label: book0019
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  accept 422

step "LOOT the Remedy of Arugal from Dusty Spellbooks at Valgan’s Field" when quest 422 is active and quest 422 is not complete
  label: cp26_remedy
  goto "Silverpine Forest" 52.8 28.6 radius=20 optional
  complete 422

step "TURN IN [Lost Deathstalkers] to Rane Yorick" when quest 428 is active
  label: book0016
  goto "Silverpine Forest" 53.5 13.4 radius=20 optional
  turnin 428

step "ACCEPT [Wild Hearts] from Rane Yorick. [Quinn Yorick/Deathstalker camp north  -  pick up on the way]" when quest 429 is not completed and quest 429 is not active and quest 428 is completed
  label: book0014
  goto "Silverpine Forest" 53.5 13.4 radius=20 optional
  accept 429
  note: SKIP [Escorting Erland]: optional escort through hostile territory; only accept if choosing the detour. Its subsequent delivery chain requires completion.

step "ESCORT Erland to Rane Yorick before leaving the area" when quest 435 is active
  label: escorting
  optional
  goto "Silverpine Forest" 56.2 9.2 radius=20 optional
  complete 435

step "TURN IN [Escorting Erland] to Rane Yorick." when (quest 435 is active and quest 435 is complete) and quest 435 is complete
  label: book0020
  goto "Silverpine Forest" 53.5 13.4 radius=20 optional
  turnin 435

step "ACCEPT [The Deathstalkers' Report] from Rane Yorick." when quest 435 is completed and quest 449 is not completed and quest 449 is not active
  label: book0021
  goto "Silverpine Forest" 53.5 13.4 radius=20 optional
  accept 449

step "KILL Mottled Worgs for Discolored Worg Hearts (3 on Forever; follow the quest counter on Classic)" when quest 429 is active
  label: book0022
  goto "Silverpine Forest" 57.6 11.8 radius=20 optional
  complete 429

step "KILL Rot Hide gnolls in the Dead Fields until Nightlash appears; loot her essence" when quest 437 is active and quest 437 is not complete
  label: grouped_book0029
  goto "Silverpine Forest" 46.5 22.7 radius=20 optional
  complete 437
  > Kill Nightlash and loot 1 Essence of Nightlash.

step "COLLECT 6 Skittering Blood from Moss Stalkers or Mist Creepers at Skittering Dark" when quest 447 is active and quest 447 is not complete
  label: recipespider
  goto "Silverpine Forest" 34.8 12.7 radius=35 optional
  collect 3254 count=6 for=447
  note: Use the quest counter; collect only the remaining samples.

step "COLLECT 6 Grizzled Bear Hearts from Ferocious Grizzled Bears or Giant Grizzled Bears on the way back to the Sepulcher" when quest 447 is active and quest 447 is not complete
  label: cp26_recipebear
  goto "Silverpine Forest" 46.3 49.6 radius=35 optional
  collect 3253 count=6 for=447
  note: Count hearts already collected while traveling. Hunt only the remaining requirement.

step "FINISH collecting 6 Grizzled Bear Hearts and 6 Skittering Blood samples; carry to Master Apothecary Faranell in Undercity on the next city visit." when quest 447 is active
  label: recipeturn
  complete 447 objective=1
  complete 447 objective=2

step "TURN IN [The Deathstalkers' Report] to High Executor Hadrec." when quest 449 is active
  label: book0030
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  turnin 449

step "TURN IN [The Dead Fields] to High Executor Hadrec." when (quest 437 is active) and quest 437 is complete
  label: book0039
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  turnin 437

step "ACCEPT [Speak with Renferrel] from High Executor Hadrec." when quest 3221 is not completed and quest 3221 is not active and quest 449 is completed
  label: book0031
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  accept 3221

step "ACCEPT [The Decrepit Ferry] from High Executor Hadrec." when quest 438 is not completed and quest 438 is not active and quest 437 is completed
  label: book0040
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  accept 438

step "TURN IN [Wild Hearts] to Apothecary Renferrel." when (quest 429 is active) and quest 429 is complete
  label: book0023
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  turnin 429

step "ACCEPT [Return to Quinn] from Apothecary Renferrel." when quest 430 is not completed and quest 430 is not active and quest 429 is completed
  label: book0024
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 430

step "TURN IN [Speak with Renferrel] to Apothecary Renferrel." when quest 3221 is active
  label: book0032
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  turnin 3221

step "ACCEPT [Zinge's Delivery] to Undercity; carry for the next chapter's city visit." when quest 1359 is not completed and quest 1359 is not active and quest 3221 is completed
  label: book0033
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 1359

step "TURN IN [Arugal's Folly] to Dalar Dawnweaver" when (quest 422 is active) and quest 422 is complete
  label: book0034
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 422

step "ACCEPT [Arugal's Folly] from Dalar Dawnweaver" when quest 423 is not completed and quest 423 is not active and quest 422 is completed
  label: book0035
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  accept 423

step "COLLECT 6 Glutton Shackles from Moonrage Gluttons" when quest 423 is active and quest 423 is not complete
  label: cp26_glutton
  goto "Silverpine Forest" 42.9 32.7 radius=35 optional
  complete 423 objective=1

step "TURN IN [Return to Quinn] to Quinn Yorick." when quest 430 is active
  label: book0025
  goto "Silverpine Forest" 53.4 12.6 radius=20 optional
  turnin 430

step "ACCEPT [Wild Eyes] from Quinn Yorick" when game is forever and quest 430 is completed and quest 91920 is not completed and quest 91920 is not active
  label: wildeyes
  goto "Silverpine Forest" 53.4 12.6 radius=20 optional
  accept 91920

step "COLLECT 3 actual Murloc Eyes from northern coastal murlocs; verify bag count even if tracker says done" when game is forever and quest 91920 is active
  label: wildloot
  goto "Silverpine Forest" 62 10 radius=20 optional
  collect 730 count=3 for=91920
  complete 91920

step "TURN IN [The Decrepit Ferry] at Corpse Laden Boat." when quest 438 is active
  label: book0051
  goto "Silverpine Forest" 58.4 34.9 radius=20 optional
  turnin 438

step "ACCEPT [Rot Hide Clues] from Corpse Laden Boat." when quest 439 is not completed and quest 439 is not active and quest 438 is completed
  label: book0052
  goto "Silverpine Forest" 58.4 34.9 radius=20 optional
  accept 439

step "COLLECT 3 Darksoul Shackles from Moonrage Darksouls" when quest 423 is active and quest 423 is not complete
  label: grouped_book0041
  goto "Silverpine Forest" 58.6 42.3 radius=35 optional
  complete 423 objective=2

step "TURN IN [Arugal's Folly] to Dalar Dawnweaver" when (quest 423 is active) and quest 423 is complete
  label: book0049
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 423

step "ACCEPT [Arugal's Folly] from Dalar Dawnweaver" when game is forever and quest 98298 is not completed and quest 98298 is not active and quest 99 is completed
  label: book0050
  optional
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  accept 98298
  note: Offered only after the group quest Arugal's Folly (99), the end of the Dalar Dawnweaver chain. Shown only to players who finished it.

step "ACCEPT [Arugal's Folly] from Dalar Dawnweaver" when game is classic and quest 424 is not completed and quest 424 is not active
  label: classicgrimson
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  optional
  accept 424

step "TURN IN [Wild Eyes] to Apothecary Renferrel" when (game is forever and quest 91920 is active) and quest 91920 is complete
  label: wildturn
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  turnin 91920

step "ACCEPT [Return to Quinn (Again)] from Apothecary Renferrel" when game is forever and quest 91920 is completed and quest 91921 is not completed and quest 91921 is not active
  label: quinnagain
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 91921

step "TURN IN [Rot Hide Clues] to High Executor Hadrec." when quest 439 is active
  label: book0053
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  turnin 439

step "ACCEPT [Rot Hide Ichor] from High Executor Hadrec" when quest 439 is completed and quest 443 is not completed and quest 443 is not active
  label: book0054
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  accept 443

step "ACCEPT [The Engraved Ring] from High Executor Hadrec" when quest 439 is completed and quest 440 is not completed and quest 440 is not active
  label: book0055
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  accept 440

step "TURN IN [Return to Quinn (Again)] to Quinn Yorick" when game is forever and quest 91921 is active
  label: quinnagainturn
  goto "Silverpine Forest" 53.4 12.6 radius=20 optional
  turnin 91921

step "ACCEPT [Ivar the Foul] from Rane Yorick." when ((game is classic and quest 430 is completed) or (game is forever and quest 91921 is completed)) and quest 425 is not completed and quest 425 is not active
  label: book0026
  goto "Silverpine Forest" 53.5 13.4 radius=20 optional
  accept 425

step "KILL Ivar the Foul around (51.5, 13.9) until you have 1 Ivar's Head for [Ivar the Foul]." when quest 425 is active
  label: book0027
  goto "Silverpine Forest" 51.5 13.9 radius=20 optional
  complete 425
  > KILL Ivar the Foul until you have 1 Ivar's Head

step "TURN IN [Ivar the Foul] to Rane Yorick." when (quest 425 is active) and quest 425 is complete
  label: book0028
  goto "Silverpine Forest" 53.5 13.4 radius=20 optional
  turnin 425

step "KILL Rot Hide Brute / Rot Hide Savage / Rot Hide Plague Weaver around (66.8, 31.6) until you have 8 Rot Hide Ichor for [Rot Hide Ichor]." when quest 443 is active
  label: book0056
  goto "Silverpine Forest" 66.8 31.6 radius=20 optional
  complete 443
  > KILL Rot Hide Brute / Rot Hide Savage / Rot Hide Plague Weaver until you have 8 Rot Hide Ichor

step "If A Talking Head drops during the Rot Hide Ichor hunt, use it to ACCEPT Resting in Pieces" when quest 460 is not completed and quest 460 is not active
  label: talkinghead
  optional
  goto "Silverpine Forest" 66.8 31.6 radius=20 optional
  use 3317
  accept 460
  note: Use the Talking Head when it drops.

step "TURN IN [Resting in Pieces] to Shallow Grave" when quest 460 is active
  label: headturn
  goto "Silverpine Forest" 67.9 24.9 radius=20 optional
  turnin 460

step "ACCEPT [The Hidden Niche] from Shallow Grave" when quest 460 is completed and quest 461 is not completed and quest 461 is not active
  label: nicheaccept
  goto "Silverpine Forest" 67.9 24.9 radius=20 optional
  accept 461

step "TURN IN [The Hidden Niche] to Dusty Shelf inside Fenris Keep" when quest 461 is active
  label: nicheturn
  goto "Silverpine Forest" 65.4 24.8 radius=20 optional
  turnin 461

step "ACCEPT [Wand to Bethor]; carry the wand to Bethor Iceshard during the next Undercity visit." when quest 461 is completed and quest 491 is not completed and quest 491 is not active
  label: wandaccept
  goto "Silverpine Forest" 65.4 24.8 radius=20 optional
  accept 491

step "TURN IN [Rot Hide Ichor] to Apothecary Renferrel" when (quest 443 is active) and quest 443 is complete
  label: book0057
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  turnin 443

step "ACCEPT [Rot Hide Origins] from Apothecary Renferrel" when quest 443 is completed and quest 444 is not completed and quest 444 is not active
  label: book0058
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 444
  note: Carry the Engraved Ring to Brill and the Undercity deliveries to their recipients in Chapter 07.

step "TURN IN [Border Crossings] at Dalaran Crate." when quest 477 is active
  label: book0036
  goto "Silverpine Forest" 49.9 60.3 radius=20 optional
  turnin 477

step "ACCEPT [Maps and Runes] from Dalaran Crate." when quest 477 is completed and quest 478 is not completed and quest 478 is not active
  label: book0037
  goto "Silverpine Forest" 49.9 60.3 radius=20 optional
  accept 478

step "TURN IN [Maps and Runes] to Shadow Priest Allister." when quest 478 is active
  label: book0043
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  turnin 478

step "ACCEPT [Dalar's Analysis] from Shadow Priest Allister." when quest 478 is completed and quest 481 is not completed and quest 481 is not active
  label: book0044
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  accept 481

step "TURN IN [Dalar's Analysis] to Dalar Dawnweaver." when quest 481 is active
  label: book0045
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 481

step "ACCEPT [Dalaran's Intentions] from Dalar Dawnweaver." when quest 481 is completed and quest 482 is not completed and quest 482 is not active
  label: book0046
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  accept 482

step "TURN IN [Dalaran's Intentions] to Shadow Priest Allister." when quest 482 is active
  label: book0047
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  turnin 482

step "ACCEPT [Ambermill Investigations] from Shadow Priest Allister" when quest 482 is completed and quest 479 is not completed and quest 479 is not active
  label: book0048
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  accept 479

step "ACCEPT [Watching the Roads] from Shadow Priest Allister" when game is forever and quest 482 is completed and quest 95981 is not completed and quest 95981 is not active
  label: watchroads
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  accept 95981

step "KILL Dalaran Mage / Dalaran Protector / Dalaran Conjuror around (60.3, 65.4) until you have 8 Dalaran Pendant for [Ambermill Investigations]." when quest 479 is active
  label: book0059
  goto "Silverpine Forest" 60.3 65.4 radius=20 optional
  complete 479
  > KILL Dalaran Mage / Dalaran Protector / Dalaran Conjuror until you have 8 Dalaran Pendant

step "KILL 8 Dalaran Watchers and 8 Dalaran Wizards along the Ambermill roads" when game is forever and quest 95981 is active
  label: watchroadskill
  goto "Silverpine Forest" 57.76 77.61 radius=20 optional
  note: Avoid level 30 High Order Mages on the roads.
  complete 95981 objective=1 count=8
  > Kill 8 Dalaran Watchers
  goto "Silverpine Forest" 57.61 77.46 radius=20 optional
  complete 95981 objective=2 count=8
  > Kill 8 Dalaran Wizards

step "COLLECT 6 Worgen Bits from ordinary worgen east of the Sepulcher; approach via the path at 57.58, 41.62" when game is forever and quest 98298 is active
  label: book0060
  goto "Silverpine Forest" 57.58 41.62 radius=20 optional
  complete 98298

step "OPTIONAL: if safely soloable, defeat Grimson the Pale and loot his head" when game is classic and quest 424 is active
  label: classicgrimsonkill
  optional
  goto "Silverpine Forest" 58.6 44.9 radius=20 optional
  complete 424

step "TURN IN [Ambermill Investigations] to Shadow Priest Allister" when (quest 479 is active) and quest 479 is complete
  label: book0061
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  turnin 479

step "TURN IN [Watching the Roads] to Shadow Priest Allister" when (game is forever and quest 95981 is active) and quest 95981 is complete
  label: watchroadsturn
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  turnin 95981

step "TURN IN [Arugal's Folly] to Dalar Dawnweaver" when (game is forever and quest 98298 is active) and quest 98298 is complete
  label: book0062
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 98298

step "TURN IN [Arugal's Folly] to Dalar Dawnweaver" when game is classic and quest 424 is active and quest 424 is complete
  label: classicgrimsonturn
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 424

step "ACCEPT [Stop the Spread] from Dalar Dawnweaver" when game is forever and quest 98299 is not completed and quest 98299 is not active and quest 99 is completed
  label: stopspread
  optional
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  accept 98299
  note: Offered only after the group quest Arugal's Folly (99), the end of the Dalar Dawnweaver chain. Shown only to players who finished it.

step "KILL 5 Haggard Refugees and 5 Sickly Refugees near the Greymane Wall; avoid elite patrols" when game is forever and quest 98299 is active
  label: stopspreadkill
  goto "Silverpine Forest" 47 82 radius=45 optional
  complete 98299 objective="Sickly Refugee"
  > Kill 5 Sickly Refugees
  complete 98299 objective="Haggard Refugee"
  > Kill 5 Haggard Refugees

step "TURN IN [Stop the Spread] to Dalar Dawnweaver" when (game is forever and quest 98299 is active) and quest 98299 is complete
  label: stopspreadturn
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 98299

step "ACCEPT [Journey to Hillsbrad Foothills] from Apothecary Renferrel. Carry to Hillsbrad (Chapter 7)." when level >= 19 and quest 493 is not completed and quest 493 is not active
  label: book0063
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 493
]])
