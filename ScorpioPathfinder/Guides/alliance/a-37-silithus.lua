ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 96676 "Unsealing Blackthorne Pact"
  quest 974 "Finding the Source"
  quest 980 "The New Springs"
  quest 4842 "Strange Sources"
  item 12472 "Krakle's Thermometer"
  quest 4504 "Super Sticky"
  quest 4496 "Bungle in the Jungle"
  quest 4493 "March of the Silithid"
  quest 162 "Rise of the Silithid"
  quest 8304 "Dearest Natalia"
  quest 8308 "Brann Bronzebeard's Lost Letter"
  quest 95196 "Watch Yer Back"
  quest 95198 "The Return of the King?"
  quest 95194 "Our Man in Theramore"
  quest 86616 "Repurposed Totems"
  quest 5527 "A Reliquary of Purity"
  quest 3461 "Return to Tymor"
  quest 969 "Luck Be With You"
  quest 3702 "The Smoldering Ruins of Thaurissan"
  quest 3701 "The Smoldering Ruins of Thaurissan"
  quest 1194 "Rizzle's Schematics"
  quest 1190 "Keeping Pace"
  quest 1137 "News for Fizzle"
  quest 5253 "The Crystal of Zin-Malor"
  quest 4986 "Glyphed Oaken Branch"
  quest 1186 "The Eighteenth Pilot"
  quest 1183 "Goblin Sponsorship"
  quest 6762 "Rabine Saturna"
  quest 4810 "Return to Tinkee"
  quest 4809 "Chillwind Horns"
  quest 4808 "Felnok Steelspring"
  quest 979 "Find Ranshalla"
  zone 1439 "Darkshore"
  item 11955 "Bag of Empty Ooze Containers"
  item 11953 "Empty Pure Sample Jar"
  item 20404 "Encrypted Twilight Text"
  item 14047 "Runecloth"
  quest 7805 "A Donation of Runecloth"
  quest 7811 "A Donation of Runecloth"
  quest 9415 "Report to Marshal Bluewall"
  quest 8343 "Goldleaf's Discovery"
  zone 1425 "The Hinterlands"
  quest 2662 "Noggenfogger Elixir"
  quest 2661 "Delivery for Marin"
  quest 2641 "Sprinkle's Secret Ingredient"
  quest 8323 "True Believers"
  quest 1124 "Wasteland"
  quest 1185 "Under the Chitin Was..."
  quest 6845 "Uncovering Past Secrets"
  quest 8321 "Vyral the Vile"
  quest 8320 "Twilight Geolords"
  quest 8282 "Noggle's Lost Satchel"
  quest 6844 "Umber, Archivist"
  quest 1126 "Hive in the Tower"
  quest 4450 "Ledger from Tanaris"
  quest 4513 "A Little Slime Goes a Long Way"
  quest 4512 "A Little Slime Goes a Long Way"
  zone 1446 "Tanaris"
  zone 1449 "Un'Goro Crater"
  zone 1422 "Western Plaguelands"
  zone 1445 "Dustwallow Marsh"
  zone 1423 "Eastern Plaguelands"
  zone 1455 "Ironforge"
  zone 1450 "Moonglade"
  zone 1451 "Silithus"
  zone 1437 "Wetlands"
  quest 1125 "The Spirits of Southwind"
  quest 8275 "Taking Back Silithus"
  quest 8277 "Deadly Desert Venom"
  quest 8278 "Noggle's Last Hope"
  quest 8279 "The Twilight Lexicon"
  quest 8280 "Securing the Supply Lines"
  quest 8281 "Stepping Up Security"
  quest 8284 "The Twilight Mystery"
  quest 8285 "The Deserter"
  quest 8287 "A Terrible Purpose"
  quest 8318 "Secret Communication"

guide a-37-silithus
title: Chapter 37: Silithus (58-60)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 58-60
version: 20

step "GO TO the flight master for Aerie Peak." when (zone is "Western Plaguelands") and ((quest 2641 is active and quest 2641 is not complete) or (game is forever and level >= 45 and quest 86616 is not completed))
  label: fp_1937a
  goto "Western Plaguelands" 42.9 85.1 radius=20

step "FLY to Aerie Peak."
  label: book1937a
  requires: fp_1937a
  fly "Aerie Peak" when zone is not "The Hinterlands"
  enter "The Hinterlands"

step "GO TO the flight master for Aerie Peak." when (zone is "Ironforge") and ((quest 2641 is active and quest 2641 is not complete) or (game is forever and level >= 45 and quest 86616 is not completed))
  label: fp_spf37_aerie_from_ironforge
  goto "Ironforge" 55.5 47.7 radius=20

step "FLY to Aerie Peak."
  label: spf37_aerie_from_ironforge
  requires: fp_spf37_aerie_from_ironforge
  fly "Aerie Peak" when zone is not "The Hinterlands"
  enter "The Hinterlands"

step "Land at Aerie Peak before leaving the mountain." when (zone in ("Western Plaguelands", "Ironforge", "The Hinterlands")) and ((quest 2641 is active and quest 2641 is not complete) or (game is forever and level >= 45 and quest 86616 is not completed))
  label: spf37_aerie_arrival
  goto "The Hinterlands" 11.1 46.1 radius=20

step "TURN IN [Repurposed Totems] to Farseer Maret Firetend." when zone is "The Hinterlands" and game is forever and quest 86616 is active and quest 86616 is complete
  label: a37_totems_ready
  goto "The Hinterlands" 14.4 42.6 radius=20 optional
  turnin 86616

step "ACCEPT [Repurposed Totems] from Farseer Maret Firetend." when zone is "The Hinterlands" and game is forever and quest 86616 is not active and quest 86616 is not completed and level >= 45
  label: a37_totems_pick
  goto "The Hinterlands" 14.4 42.6 radius=20 optional
  accept 86616
  note: Loot the wards and Vilebranch Soothsayers around the base of the altar. Avoid elite guards.

step "LOOT Violet Tragan underwater in Valorwind Lake." when (zone in ("Western Plaguelands", "Ironforge", "The Hinterlands")) and (quest 2641 is active and quest 2641 is not complete)
  label: book1937b
  goto "The Hinterlands" 40.6 59.7 radius=20 optional
  complete 2641
  note: From Aerie Peak, follow the main road east and turn south toward Valorwind Lake.

step "Circle the lower altar for Vilebranch Soothsayers." when zone is "The Hinterlands" and game is forever and quest 86616 is active and quest 86616 is not complete
  label: a37_totems_hunt
  goto "The Hinterlands" 47.6 66.5 radius=20 optional
  complete 86616
  > Loot 12 Vilebranch Totems.
  note: Check 45.3, 66.7 and 49.6, 62.9. Keep away from the elite camp. More Soothsayers patrol near 53.1, 39.2.

step "TURN IN [Repurposed Totems] to Farseer Maret Firetend." when zone is "The Hinterlands" and game is forever and quest 86616 is active and quest 86616 is complete
  label: a37_totems_turn
  goto "The Hinterlands" 14.4 42.6 radius=20 optional
  turnin 86616

step "RETURN to Guthrum Thunderfist at Aerie Peak." when zone is "The Hinterlands"
  label: book1937c
  goto "The Hinterlands" 11.1 46.1 radius=20

step "FLY to Ironforge."
  label: spf37_aerie_to_ironforge
  requires: book1937c
  fly "Ironforge" when zone is not "Ironforge"
  enter "Ironforge"

step "GO TO the Chillwind Camp flight master." when zone is "Western Plaguelands"
  label: chillwind_fp
  goto "Western Plaguelands" 42.9 85.1 radius=20

step "FLY to Ironforge."
  label: book1937
  requires: chillwind_fp
  fly "Ironforge" when zone is not "Ironforge"
  enter "Ironforge"

step "Arrive in Ironforge." when zone in ("Western Plaguelands", "Ironforge", "The Hinterlands")
  label: spf37_ironforge_arrival
  enter "Ironforge"

step "ACCEPT [Taking Back Silithus] from Cenarion Emissary Jademoon." when (zone is "Ironforge") and (quest 8275 is not active and quest 8275 is not completed and quest 8280 is not active and quest 8280 is not completed)
  label: book1938
  goto "Ironforge" 58.5 47.3 radius=20 optional
  accept 8275
  note: If you already started the Cenarion Hold campaign and Jademoon has no quest, continue.

step "ACCEPT [The Smoldering Ruins of Thaurissan] from Royal Historian Archesonus." when zone is "Ironforge" and level >= 50 and quest 3702 is not active and quest 3702 is not completed
  label: a37_historian_start
  goto "Ironforge" 38.38 55.3 radius=20 optional
  accept 3702

step "Speak with Archesonus again and listen to the history of Thaurissan." when zone is "Ironforge" and quest 3702 is active and quest 3702 is not complete
  label: a37_historian_listen
  goto "Ironforge" 38.38 55.3 radius=20 optional
  complete 3702 objective=1
  > Listen to the full history.

step "TURN IN [The Smoldering Ruins of Thaurissan] to Royal Historian Archesonus." when zone is "Ironforge" and quest 3702 is complete and quest 3702 is active
  label: a37_historian_turn
  goto "Ironforge" 38.38 55.3 radius=20 optional
  turnin 3702

step "TURN IN [Return to Tymor] to Tymor." when zone is "Ironforge" and quest 3461 is active
  label: spf16_t3461
  goto "Ironforge" 30.98 4.79 radius=20 optional
  turnin 3461

step "ACCEPT [The Smoldering Ruins of Thaurissan] from Royal Historian Archesonus." when zone is "Ironforge" and quest 3702 is completed and level >= 50 and quest 3701 is not active and quest 3701 is not completed
  label: a37_historian_relic_pick
  goto "Ironforge" 38.38 55.3 radius=20 optional
  accept 3701
  note: Hold this for the Ruins of Thaurissan.

step "TURN IN [The Smoldering Ruins of Thaurissan] to Royal Historian Archesonus." when zone is "Ironforge" and quest 3701 is complete and quest 3701 is active
  label: a37_relics_early
  goto "Ironforge" 38.38 55.3 radius=20 optional
  turnin 3701
  note: SKIP [Kharan Mighthammer] from King Magni. It requires Blackrock Depths.

step "ACCEPT [A Donation of Runecloth] from Mistina Steelshield." when (zone is "Ironforge" and item 14047 >= 60 and quest 7802 is completed and quest 7803 is completed and quest 7804 is completed) and (quest 7805 is not active and quest 7805 is not completed)
  label: book1939
  optional
  goto "Ironforge" 43.2 31.6 radius=20 optional
  accept 7805
  note: Optional. Spend 60 Runecloth only if you want the reputation. Otherwise press Next.

step "TURN IN [A Donation of Runecloth] to Mistina Steelshield." when (zone is "Ironforge") and (quest 7805 is complete)
  label: book1940
  goto "Ironforge" 43.2 31.6 radius=20 optional
  turnin 7805

step "ACCEPT [A Donation of Runecloth] from Bubulo Acerbus." when (zone is "Ironforge" and item 14047 >= 60 and quest 7807 is completed and quest 7808 is completed and quest 7809 is completed) and (quest 7811 is not active and quest 7811 is not completed)
  label: book1941
  optional
  goto "Ironforge" 74.1 48.2 radius=20 optional
  accept 7811
  note: Optional. Spend 60 Runecloth only if you want the reputation. Otherwise press Next.

step "TURN IN [A Donation of Runecloth] to Bubulo Acerbus." when (zone is "Ironforge") and (quest 7811 is complete)
  label: book1942
  goto "Ironforge" 74.1 48.2 radius=20 optional
  turnin 7811

step "TURN IN [A Little Slime Goes a Long Way] to Laris Geardawdle. [IF COMPLETED]" when (zone is "Ironforge") and (quest 4512 is complete)
  label: book1943
  goto "Ironforge" 75.8 23.4 radius=20 optional
  turnin 4512

step "ACCEPT [A Little Slime Goes a Long Way] (pure samples) from Laris." when (zone is "Ironforge") and (quest 4512 is completed and quest 4513 is not active and quest 4513 is not completed)
  label: book1944
  goto "Ironforge" 75.8 23.4 radius=20 optional
  accept 4513
  note: Keep the bag of containers for Un'Goro.

step "GO TO Gryth Thurden in the Great Forge." when zone is "Ironforge"
  label: menethil_fp
  goto "Ironforge" 55.5 47.7 radius=20

step "FLY to Menethil Harbor."
  label: book1946
  requires: menethil_fp
  fly "Menethil Harbor" when zone is not "Wetlands"
  enter "Wetlands"

step "GO TO the southern pier for Theramore." when zone is "Wetlands"
  label: book1947
  goto "Wetlands" 5.0 63.5 radius=20
  note: Confirm Theramore with the dock crew. If the boat docks away from the marker, board it and press Next once.

step "BOAT Sail to Theramore and disembark at the dock."
  label: spf37_theramore_arrival
  requires: book1947
  enter "Dustwallow Marsh"

step "Speak to Shaw’s agent inside Theramore." when game is forever and quest 95194 is active and quest 95194 is not complete
  label: spf16_shaw_agent
  goto "Dustwallow Marsh" 66.21 45.08 radius=20 optional
  complete 95194 objective=1
  > Speak with Sully McCleary.

step "TURN IN [Our Man in Theramore] to Sully McCleary." when game is forever and quest 95194 is active and quest 95194 is complete
  label: spf16_t95194
  goto "Dustwallow Marsh" 66.21 45.08 radius=20 optional
  turnin 95194

step "ACCEPT [Watch Yer Back] from Sully McCleary." when game is forever and level >= 48 and quest 95194 is completed and quest 95196 is not active and quest 95196 is not completed
  label: spf16_a95196
  goto "Dustwallow Marsh" 66.21 45.08 radius=20 optional
  accept 95196

step "Meet Sully outside the town and speak to him again." when game is forever and quest 95196 is active and quest 95196 is not complete
  label: spf16_sully_contact
  goto "Dustwallow Marsh" 63.46 42.4 radius=20 optional
  complete 95196 objective=1
  > Speak with Sully at the second meeting point.

step "TURN IN [Watch Yer Back] to Sully McCleary." when game is forever and quest 95196 is active and quest 95196 is complete
  label: spf16_t95196
  goto "Dustwallow Marsh" 63.45 42.33 radius=20 optional
  turnin 95196

step "ACCEPT [The Return of the King?] from Sully McCleary." when game is forever and level >= 48 and quest 95196 is completed and quest 95198 is not active and quest 95198 is not completed
  label: spf16_a95198
  goto "Dustwallow Marsh" 63.45 42.33 radius=20 optional
  accept 95198

step "Use the SI:7 Disguise Kit at the mage tower and listen to Jaina." when game is forever and quest 95198 is active and quest 95198 is not complete
  label: spf16_spy_tower
  goto "Dustwallow Marsh" 66.39 49.41 radius=20 optional
  use 269000
  complete 95198 objective=1
  > Stay disguised until the conversation gives credit.

step "TURN IN [The Return of the King?] to Sully McCleary." when game is forever and quest 95198 is active and quest 95198 is complete
  label: spf16_t95198
  goto "Dustwallow Marsh" 63.45 42.33 radius=20 optional
  turnin 95198
  note: SKIP [The Secret Prison] on the solo route. Its investigation continues inside Alcaz Prison.

step "GO TO Baldruc at Theramore." when zone is "Dustwallow Marsh"
  label: book1948
  goto "Dustwallow Marsh" 67.5 51.3 radius=20
  note: Open the flight map to refresh known routes. Rabine in Moonglade offers [Wasteland] if you missed it.

step "Fly to Rut'theran Village for the Darnassus deliveries." when game is classic and zone is "Dustwallow Marsh" and (quest 4986 is active or quest 5253 is active)
  label: a37_classic_darn_fly
  fly "Rut'theran Village"
  enter "Teldrassil"

step "Take the pink portal to Darnassus." when game is classic and zone is "Teldrassil" and (quest 4986 is active or quest 5253 is active)
  label: a37_classic_darn_portal
  goto "Teldrassil" 55.9 89.6 radius=20 optional
  enter "Darnassus"

step "TURN IN [Glyphed Oaken Branch] to Mathrengyl Bearwalker." when game is classic and zone is "Darnassus" and quest 4986 is active
  label: a37_qc_return_4986
  goto "Darnassus" 35.2 8.7 radius=20 optional
  turnin 4986
  note: Head north to the Cenarion Enclave and check inside the tree.

step "TURN IN [The Crystal of Zin-Malor] to Arch Druid Fandral Staghelm." when game is classic and zone is "Darnassus" and quest 5253 is active
  label: a37_qc_return_5253
  goto "Darnassus" 34.7 9.1 radius=20 optional
  turnin 5253
  note: Climb to the upper level. Keep the crystal unequipped.

step "Return through the pink portal to Rut'theran Village." when game is classic and zone is "Darnassus"
  label: a37_classic_rut
  goto "Darnassus" 30 41 radius=20 optional
  enter "Teldrassil"

step "Fly to Moonglade for Rabine." when game is classic and zone is "Teldrassil"
  label: a37_classic_moonglade
  goto "Teldrassil" 58.4 94 radius=20 optional
  fly "Moonglade"
  enter "Moonglade"

step "Use the Moonglade connection for the missing Wasteland quest." when ((zone is "Dustwallow Marsh") and (quest 1124 is not active and quest 1124 is not completed and taxi "Moonglade" is known)) and (quest 6762 is active or quest 6762 is completed or quest 1123 is completed)
  label: rabine_detour
  enter "Dustwallow Marsh"

step "FLY to Moonglade."
  label: wasteland_flight
  requires: rabine_detour
  fly "Moonglade" when zone is not "Moonglade"
  enter "Moonglade"
  note: Pick up the missing Southwind introduction before heading south. Change flights as needed.

step "TURN IN [Rabine Saturna] to Rabine Saturna." when zone is "Moonglade" and quest 6762 is active
  label: a37_rabine
  goto "Moonglade" 51.69 45.09 radius=20 optional
  turnin 6762

step "ACCEPT [A Reliquary of Purity] from Rabine Saturna." when zone is "Moonglade" and level >= 56 and quest 5527 is not active and quest 5527 is not completed
  label: spf16_a5527
  goto "Moonglade" 51.69 45.09 radius=20 optional
  accept 5527
  note: Keep this for Southwind Village in Silithus.

step "ACCEPT [Wasteland] from Rabine Saturna." when ((zone is "Moonglade") and (quest 1124 is not active and quest 1124 is not completed)) and (quest 1123 is completed or quest 6762 is completed)
  label: wasteland_pickup
  goto "Moonglade" 51.7 45.1 radius=20 optional
  accept 1124
  note: Keep the letter for Layo at the entrance to Silithus.

step "RETURN to Sindrayl at the Alliance flight point." when zone is "Moonglade"
  label: moonglade_depart
  goto "Moonglade" 48.0 67.3 radius=20

step "Fly to Everlook for the northern deliveries." when zone in ("Dustwallow Marsh", "Moonglade") and (quest 4808 is active or quest 4809 is active or quest 979 is active or (quest 4808 is completed and quest 4809 is not completed) or (quest 4809 is completed and quest 4810 is not active and quest 4810 is not completed) or (game is forever and quest 96676 is active))
  label: a37_everlook_fly
  fly "Everlook"
  enter "Winterspring"

step "TURN IN [Felnok Steelspring] to Felnok Steelspring." when (quest 4808 is active) and zone is "Winterspring"
  label: a37_felnok
  goto "Winterspring" 61.63 38.61 radius=20 optional
  turnin 4808

step "ACCEPT [Chillwind Horns] from Felnok Steelspring." when (quest 4809 is not active and quest 4809 is not completed and quest 4808 is completed) and zone is "Winterspring"
  label: a37_horns
  goto "Winterspring" 61.63 38.61 radius=20 optional
  accept 4809

step "Finish the Chillwind hunt." when (quest 4809 is active and quest 4809 is not complete) and zone is "Winterspring"
  label: a37_horn_hunt
  goto "Winterspring" 57.36 39.99 radius=20 optional
  complete 4809
  > Loot 8 Uncracked Chillwind Horns from Fledgling Chillwinds along the road west of Everlook.

step "TURN IN [Chillwind Horns] to Felnok Steelspring." when (quest 4809 is active and quest 4809 is complete) and zone is "Winterspring"
  label: a37_horn_return
  goto "Winterspring" 61.63 38.61 radius=20 optional
  turnin 4809

step "ACCEPT [Return to Tinkee] from Felnok Steelspring." when (quest 4810 is not active and quest 4810 is not completed and quest 4809 is completed) and zone is "Winterspring"
  label: a37_tinkee
  goto "Winterspring" 61.63 38.61 radius=20 optional
  accept 4810
  note: Carry this to Flame Crest on the return from Silithus in this chapter.

step "Follow the south road toward Owl Wing Thicket." when quest 979 is active and zone is "Winterspring"
  label: a37_south_ws
  goto "Winterspring" 61.44 60.68 radius=20

step "ACCEPT [Luck Be With You] from Witch Doctor Mau'ari." when zone is "Winterspring" and level >= 55 and quest 969 is not active and quest 969 is not completed and quest 975 is not active and quest 975 is not completed
  label: cp20_si_luck_accept
  optional
  goto "Winterspring" 61.92 38.30 radius=20 optional
  accept 969
  note: Gather exposed Frostmaul Shards from the ground, not elite giants. Leave this quest for a later visit if the area is unsafe.

step "TURN IN [Find Ranshalla] to Ranshalla." when (quest 979 is active) and zone is "Winterspring"
  label: a37_ranshalla
  goto "Winterspring" 63.1 59.5 radius=20 optional
  turnin 979
  note: SKIP [Guardians of the Altar]. It is a long escort with multiple stops.

step "Collect exposed Frostmaul Shards along the northern rim of Frostwhisper Gorge." when zone is "Winterspring" and quest 969 is active and quest 969 is not complete
  label: cp20_si_luck_shards
  optional
  goto "Winterspring" 58.70 63.60 radius=20 optional
  goto "Winterspring" 61.40 65.30 radius=20 optional
  goto "Winterspring" 64.30 70.20 radius=20 optional
  complete 969
  note: Loot only unguarded ground crystals; do not descend into the elite camps. Use the quest log counter, since references disagree on the required quantity. If unsafe, leave for the next visit.

step "TURN IN [Luck Be With You] to Witch Doctor Mau'ari." when zone is "Winterspring" and quest 969 is active and quest 969 is complete
  label: cp20_si_luck_turnin
  goto "Winterspring" 61.92 38.30 radius=20 optional
  turnin 969

step "Return to Maethrya in Everlook." when zone is "Winterspring"
  label: a37_ws_fp
  goto "Winterspring" 62.3 36.6 radius=20

step "FLY from Everlook to the Summit of Eternity for Johun's delivery." when game is forever and zone is "Winterspring" and quest 96676 is active
  label: cp164_shaw_fly
  goto "Winterspring" 62.3 36.6 radius=20 optional
  fly "Summit of Eternity"
  enter "Mount Hyjal"
  note: Connect at Tainted Foothills if necessary.

step "Follow the road downhill past Renalard toward the waterfall bridge." when game is forever and quest 96676 is active
  label: cp164_shaw_bridge
  requires: cp164_shaw_fly
  goto "Mount Hyjal" 60.0 49.0 radius=20
  goto "Mount Hyjal" 42.25 51.82 radius=20

step "Ride north along the road toward Yashiro, then west to Johun's camp." when game is forever and quest 96676 is active
  label: cp164_shaw_camp
  requires: cp164_shaw_fly
  goto "Mount Hyjal" 49.30 32.70 radius=20
  goto "Mount Hyjal" 43.91 37.81 radius=20
  note: Stay on the roads and avoid elite demon patrols in Dae'gun.

step "TURN IN [Unsealing Blackthorne Pact] to Johun 'Punchy' Dillas." when game is forever and quest 96676 is active
  label: cp164_shaw_reward
  requires: cp164_shaw_fly
  goto "Mount Hyjal" 43.91 37.81 radius=20 optional
  turnin 96676

step "Retrace the road to the waterfall bridge and past Renalard." when game is forever
  label: cp164_shaw_return
  requires: cp164_shaw_camp
  goto "Mount Hyjal" 49.30 32.70 radius=20
  goto "Mount Hyjal" 42.25 51.82 radius=20
  goto "Mount Hyjal" 60.0 49.0 radius=20
  goto "Mount Hyjal" 68.60 44.10 radius=20

step "FLY back to Everlook to resume the Silithus chapter." when game is forever
  label: cp164_shaw_back
  requires: cp164_shaw_return
  fly "Everlook"
  enter "Winterspring"

step "Use the known flight path straight to Cenarion Hold." when zone in ("Dustwallow Marsh", "Moonglade", "Winterspring") and taxi "Cenarion Hold" is known and quest 1124 is completed and quest 1125 is completed and quest 1126 is completed and (quest 6844 is active or quest 6844 is completed) and quest 4513 is not active and quest 4450 is not complete and quest 2641 is not active and quest 2661 is not active and quest 2662 is not active and (quest 2641 is not completed or quest 2662 is completed) and quest 4493 is not active and quest 4496 is not active and (quest 4493 is not completed or quest 4496 is completed) and quest 4504 is completed and quest 4842 is completed
  label: direct_origin
  enter "Dustwallow Marsh" when zone is "Dustwallow Marsh"
  enter "Moonglade" when zone is "Moonglade"
  enter "Winterspring" when zone is "Winterspring"

step "FLY to Cenarion Hold."
  label: direct_hold
  requires: direct_origin
  fly "Cenarion Hold" when zone is not "Silithus"
  enter "Silithus"

step "Continue south by flight path." when zone in ("Dustwallow Marsh", "Moonglade", "Winterspring")
  label: tanaris_origin
  enter "Dustwallow Marsh" when zone is "Dustwallow Marsh"
  enter "Moonglade" when zone is "Moonglade"
  enter "Winterspring" when zone is "Winterspring"

step "FLY to Gadgetzan."
  label: spf37_gadgetzan_fly
  requires: tanaris_origin
  fly "Gadgetzan" when zone is not "Tanaris"
  enter "Tanaris"
  note: Use connecting flights if necessary. If Gadgetzan is unknown, follow the road west from Theramore, then south through the Barrens and Thousand Needles.

step "Land beside Bera Stonehammer at Gadgetzan." when zone is "Tanaris"
  label: spf37_gadgetzan_arrival
  > SKIP [Troll Temper]. Its trolls are inside Zul'Farrak. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 40 and quest 3042 is available)
  > SKIP [A Good Head On Your Shoulders] if Trenton offers it. It is a blacksmithing assignment. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 40 and skill "Blacksmithing" >= 210 and (quest 2760 is completed or quest 2764 is completed) and quest 2771 is available and (game is forever or class in ("warrior", "paladin")))
  > SKIP [The World At Your Feet] if Trenton offers it. It is a blacksmithing assignment. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 40 and skill "Blacksmithing" >= 210 and (quest 2760 is completed or quest 2764 is completed) and quest 2772 is available)
  > SKIP [The Mithril Kid] if Trenton offers it. It is a blacksmithing assignment. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 40 and skill "Blacksmithing" >= 210 and (quest 2760 is completed or quest 2764 is completed) and quest 2773 is available)
  > SKIP [Did You Lose This?]. It finishes Trenton's blacksmithing chain. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 40 and skill "Blacksmithing" >= 210 and quest 2771 is completed and quest 2772 is completed and quest 2773 is completed and quest 3321 is available)
  > SKIP [A Blue Light Bargain] if offered. Derotain teaches blacksmithing plans. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is available)
  > SKIP [Imperial Plate Belt] if offered. It awards a blacksmithing plan. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7653 is available)
  > SKIP [Imperial Plate Boots] if offered. It awards a blacksmithing plan. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7654 is available)
  > SKIP [Imperial Plate Bracer] if offered. It awards a blacksmithing plan. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7655 is available)
  > SKIP [Imperial Plate Chest] if offered. It awards a blacksmithing plan. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7656 is available)
  > SKIP [Imperial Plate Helm] if offered. It awards a blacksmithing plan. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7657 is available)
  > SKIP [Imperial Plate Leggings] if offered. It awards a blacksmithing plan. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7658 is available)
  > SKIP [Imperial Plate Shoulders] if offered. It awards a blacksmithing plan. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 50 and ((game is forever and skill "Blacksmithing" >= 240) or (game is classic and skill "Blacksmithing" >= 265)) and quest 7652 is completed and quest 7659 is available)
  > SKIP [Fire Plume Forged] if Krinkle offers it. The dungeon key costs two Thorium Bars and ends with elite Araj. when (quest 4450 is complete or quest 2641 is complete or quest 2661 is active or quest 2662 is active or (quest 2641 is completed and quest 2662 is not completed) or quest 1183 is active or quest 1137 is active) and (level >= 55 and quest 5538 is completed and quest 5801 is available and quest 5803 is available)
  goto "Tanaris" 51.0 29.3 radius=20

step "TURN IN [Ledger from Tanaris] to Krinkle Goodsteel if all four objectives are complete." when (zone is "Tanaris") and (quest 4450 is complete)
  label: book1948a
  goto "Tanaris" 51.5 28.8 radius=20 optional
  turnin 4450

step "TURN IN [Sprinkle's Secret Ingredient] to Sprinkle" when (zone is "Tanaris") and (quest 2641 is complete)
  label: book1948d
  goto "Tanaris" 51.1 26.9 radius=20 optional
  turnin 2641

step "ACCEPT [Delivery for Marin] from Sprinkle" when (zone is "Tanaris") and (quest 2641 is completed and quest 2661 is not completed and quest 2661 is not active)
  label: book1948e
  goto "Tanaris" 51.1 26.9 radius=20 optional
  accept 2661

step "TURN IN [Delivery for Marin] to Marin Noggenfogger" when (zone is "Tanaris") and (quest 2661 is active)
  label: book1948f
  goto "Tanaris" 51.8 28.7 radius=20 optional
  turnin 2661

step "ACCEPT [Noggenfogger Elixir] from Marin" when (zone is "Tanaris") and (quest 2661 is completed and quest 2662 is not completed and quest 2662 is not active)
  label: book1948g
  goto "Tanaris" 51.8 28.7 radius=20 optional
  accept 2662

step "Wait beside Marin while he mixes the Noggenfogger Elixir." when zone is "Tanaris" and quest 2662 is active and quest 2662 is not complete
  label: spf11_marin_brew
  goto "Tanaris" 51.8 28.7 radius=20 optional
  complete 2662

step "TURN IN [Noggenfogger Elixir] to Marin" when (zone is "Tanaris") and (quest 2662 is complete)
  label: book1948h
  goto "Tanaris" 51.8 28.7 radius=20 optional
  turnin 2662

step "Take the northern pass to Shimmering Flats." when (quest 1183 is active and zone is "Tanaris") or (zone is "Tanaris" and quest 1137 is active)
  label: a37_flats_to
  goto "Tanaris" 51.1 24.5 radius=20
  enter "Thousand Needles"

step "TURN IN [News for Fizzle] to Fizzle Brassbolts." when zone is "Thousand Needles" and quest 1137 is active
  label: a37_fizzle_back
  goto "Thousand Needles" 78.06 77.12 radius=20 optional
  turnin 1137

step "ACCEPT [Keeping Pace] from Pozzik." when quest 1137 is completed and zone is "Thousand Needles" and level >= 29 and quest 1190 is not active and quest 1190 is not completed
  label: a37_pozzik_plans
  goto "Thousand Needles" 80.19 75.88 radius=20 optional
  accept 1190

step "Ask Zamek to distract Rizzle." when quest 1190 is active
  label: a37_zamek
  goto "Thousand Needles" 79.81 77.02 radius=20 optional
  gossip 4709
  note: Speak to Zamek by the goblin camp. Choose his distraction dialogue and follow as Rizzle leaves the plans unattended.

step "TURN IN [Keeping Pace] to Rizzle's Unguarded Plans." when quest 1190 is active and quest 1190 is active
  label: a37_rizzle
  goto "Thousand Needles" 77.21 77.4 radius=20 optional
  turnin 1190

step "ACCEPT [Rizzle's Schematics] from Rizzle's Unguarded Plans." when quest 1190 is completed and zone is "Thousand Needles" and quest 1194 is not active and quest 1194 is not completed
  label: a37_schematics
  goto "Thousand Needles" 77.21 77.4 radius=20 optional
  accept 1194

step "TURN IN [Rizzle's Schematics] to Pozzik." when zone is "Thousand Needles" and quest 1194 is active
  label: a37_schematics_back
  goto "Thousand Needles" 80.19 75.88 radius=20 optional
  turnin 1194
  note: SKIP [Indurium Ore]. This repeatable requests ore from Uldaman.

step "TURN IN [Goblin Sponsorship] to Pozzik." when quest 1183 is active
  label: a37_pozzik
  goto "Thousand Needles" 80.19 75.88 radius=20 optional
  turnin 1183

step "ACCEPT [The Eighteenth Pilot] from Pozzik." when quest 1183 is completed and zone is "Thousand Needles" and quest 1186 is not active and quest 1186 is not completed
  label: a37_pilot
  goto "Thousand Needles" 80.19 75.88 radius=20 optional
  accept 1186

step "TURN IN [The Eighteenth Pilot] to Razzeric." when zone is "Thousand Needles" and quest 1186 is active
  label: a37_pilot_turn
  goto "Thousand Needles" 80.33 76.09 radius=20 optional
  turnin 1186

step "Take the pass south to Gadgetzan." when zone is "Thousand Needles"
  label: a37_flats_back
  goto "Thousand Needles" 74.2 93.6 radius=20
  enter "Tanaris"

step "TURN IN [March of the Silithid] to Alchemist Pestlezugg." when zone is "Tanaris" and quest 4493 is active
  label: cp131_march_turn37
  goto "Tanaris" 50.89 26.96 radius=20 optional
  turnin 4493

step "ACCEPT [Bungle in the Jungle] from Alchemist Pestlezugg." when zone is "Tanaris" and quest 4493 is completed and level >= 50 and quest 4496 is not active and quest 4496 is not completed
  label: cp131_bungle_pick37
  goto "Tanaris" 50.89 26.96 radius=20 optional
  accept 4496
  note: Finish in the crater before continuing to Silithus.

step "ACCEPT [Super Sticky] from Tran'rek." when zone is "Tanaris" and level >= 48 and quest 4504 is not active and quest 4504 is not completed
  label: cp131_tar_late
  goto "Tanaris" 51.57 26.76 radius=20 optional
  accept 4504

step "TURN IN [Bungle in the Jungle] if already finished." when zone is "Tanaris" and quest 4496 is active and quest 4496 is complete
  label: cp131_bungle_early_turn
  goto "Tanaris" 50.89 26.96 radius=20 optional
  turnin 4496
  note: SKIP Pawn Captures Queen for solo play.

step "TURN IN [Super Sticky] if already finished." when zone is "Tanaris" and quest 4504 is active and quest 4504 is complete
  label: cp131_tar_early_turn
  goto "Tanaris" 51.57 26.76 radius=20 optional
  turnin 4504

step "GO TO Bera Stonehammer south of town." when zone is "Tanaris"
  label: gadgetzan_return
  goto "Tanaris" 51.0 29.3 radius=20

step "FLY to Marshal's Refuge."
  label: book1948b
  requires: gadgetzan_return
  fly "Marshal's Refuge" when zone is not "Un'Goro Crater"
  enter "Un'Goro Crater"
  note: If unavailable, ride southwest to the crater pass at Tanaris 27, 57. Follow the eastern rim north to the refuge.

step "GO TO Gryfe at Marshal's Refuge." when zone is "Un'Goro Crater"
  label: refuge_land
  goto "Un'Goro Crater" 45.2 5.9 radius=20
  note: Learn the flight path if you came overland. Leave by the south trail.

step "Collect pure samples from dead Un'Goro oozes." when (zone is "Un'Goro Crater") and (quest 4513 is active and quest 4513 is not complete)
  label: book1948c
  goto "Un'Goro Crater" 31 33 radius=20 optional
  use 11955 when item 11955 >= 1 and item 11953 < 1
  use 11953 when item 11953 >= 1
  complete 4513
  > FILL 10 Pure Sample Jars.
  note: Open the bag first. Kill Glutinous Oozes one at a time and use an empty jar on each corpse.

step "Hunt tar beasts at the northern tar pits." when zone is "Un'Goro Crater" and quest 4504 is active and quest 4504 is not complete
  label: cp131_tar_hunt
  goto "Un'Goro Crater" 49.2 21.9 radius=20 optional
  complete 4504
  > Loot 12 Super Sticky Tar.
  note: Circle the pools rather than crossing the tar.

step "Follow the western wall south for the hive." when zone is "Un'Goro Crater" and quest 4496 is active and quest 4496 is not complete
  label: cp131_hive_approach1
  goto "Un'Goro Crater" 36.3 40.3 radius=20
  note: Keep west of Fire Plume Ridge. Avoid Devilsaurs.

step "Stay on the low trail past Golakka Hot Springs." when zone is "Un'Goro Crater" and quest 4496 is active and quest 4496 is not complete
  label: cp131_hive_approach2
  goto "Un'Goro Crater" 30.93 50.44 radius=20

step "Cross the southwestern flats toward the hive." when zone is "Un'Goro Crater" and quest 4496 is active and quest 4496 is not complete
  label: cp131_hive_approach3
  goto "Un'Goro Crater" 38.45 66.06 radius=20

step "Finish gathering soil before entering the hive." when zone is "Un'Goro Crater" and quest 4496 is active and quest 4496 is not complete
  label: cp131_book1572
  goto "Un'Goro Crater" 49 76.2 radius=20 optional
  complete 4496 objective=2
  > Collect 5 Un'Goro Soil.
  note: Check dirt piles or loot crater creatures. Keep the soil for Pestlezugg.

step "Hunt Gorishi insects at the southern hive." when zone is "Un'Goro Crater" and quest 4496 is active and quest 4496 is not complete
  label: cp131_book1571
  goto "Un'Goro Crater" 49 76.2 radius=20 optional
  complete 4496 objective=1
  > Loot a Gorishi Scent Gland.
  note: Check Workers, Wasps and Reavers on the way to the entrance.

step "Retrace the western flats toward Golakka Hot Springs."
  label: cp131_hive_exit1
  requires: cp131_hive_approach3
  goto "Un'Goro Crater" 38.45 66.06 radius=20

step "Return north via the western wall."
  label: cp131_hive_exit2
  requires: cp131_hive_exit1
  goto "Un'Goro Crater" 30.93 50.44 radius=20

step "Keep to the western wall north to Marshal's Refuge."
  label: cp131_hive_exit3
  requires: cp131_hive_exit2
  goto "Un'Goro Crater" 36.3 40.3 radius=20

step "Return to Gryfe in Marshal's Refuge for the completed quests." when zone is "Un'Goro Crater" and ((quest 4496 is active and quest 4496 is complete) or (quest 4504 is active and quest 4504 is complete))
  label: cp131_returnfp
  goto "Un'Goro Crater" 45.23 5.83 radius=20

step "FLY to Gadgetzan."
  label: cp131_returntan
  requires: cp131_returnfp
  fly "Gadgetzan" when zone is not "Tanaris"
  enter "Tanaris"

step "TURN IN [Bungle in the Jungle] to Alchemist Pestlezugg." when zone is "Tanaris" and quest 4496 is active and quest 4496 is complete
  label: cp131_bungle_turn
  goto "Tanaris" 50.89 26.96 radius=20 optional
  turnin 4496
  note: SKIP Pawn Captures Queen for solo play.

step "TURN IN [Super Sticky] to Tran'rek." when zone is "Tanaris" and quest 4504 is active and quest 4504 is complete
  label: cp131_tar_turn
  goto "Tanaris" 51.57 26.76 radius=20 optional
  turnin 4504

step "Return to Bera Stonehammer for Marshal's Refuge."
  label: cp131_backfp
  requires: cp131_returntan
  goto "Tanaris" 51.01 29.34 radius=20

step "FLY to Marshal's Refuge."
  label: cp131_backcrater
  requires: cp131_backfp
  fly "Marshal's Refuge" when zone is not "Un'Goro Crater"
  enter "Un'Goro Crater"

step "ACCEPT [Finding the Source] from Krakle." when quest 974 is not active and quest 974 is not completed and level >= 51 and (zone is "Un'Goro Crater")
  label: cp132_krakle37_pick
  goto "Un'Goro Crater" 30.93 50.44 radius=20 optional
  accept 974
  note: Keep Krakle's Thermometer. Only the hottest vent gives credit.


step "Return to Fire Plume Ridge by the western trail for Krakle's survey." when zone is "Un'Goro Crater" and quest 974 is active and quest 974 is not complete and (zone is "Un'Goro Crater")
  label: cp132_krakle37_path
  goto "Un'Goro Crater" 45.48 48.53 radius=20
  note: Follow the existing western trail; avoid the steep slope.


step "Use Krakle's Thermometer at the summit lava pool." when quest 974 is active and quest 974 is not complete and (zone is "Un'Goro Crater")
  label: cp132_krakle37_survey
  goto "Un'Goro Crater" 49.69 45.64 radius=20 optional
  use 12472
  complete 974 objective=1
  > Find the hottest area of Fire Plume Ridge.
  note: The lower vents do not count. Avoid the elite near the summit cave.


step "Descend the western trail to the crater floor."
  label: cp132_krakle37_exit
  requires: cp132_krakle37_path
  goto "Un'Goro Crater" 45.48 48.53 radius=20

step "TURN IN [Finding the Source] to Krakle." when quest 974 is active and quest 974 is complete and (zone is "Un'Goro Crater")
  label: cp132_krakle37_turn
  goto "Un'Goro Crater" 30.93 50.44 radius=20 optional
  turnin 974


step "ACCEPT [The New Springs] from Krakle." when quest 980 is not active and quest 980 is not completed and quest 974 is completed and level >= 51 and (zone is "Un'Goro Crater")
  label: cp132_krakle37_follow
  goto "Un'Goro Crater" 30.93 50.44 radius=20 optional
  accept 980
  note: Deliver this to Donova Snowden with Linken's sword in Chapter 33.


step "Return north to Marshal's Refuge after Krakle's survey."
  label: cp132_krakle37_camp
  requires: cp132_krakle37_path
  goto "Un'Goro Crater" 43.7 7.2 radius=20
  note: Stay on the crater floor and avoid Devilsaurs.

step "Return to Gryfe for the final Winterspring survey delivery." when zone is "Un'Goro Crater" and level >= 51 and (quest 980 is active or quest 4842 is active or (quest 980 is completed and quest 4842 is not completed))
  label: cp132_ws37_depart
  goto "Un'Goro Crater" 45.23 5.83 radius=20

step "FLY to Everlook."
  label: cp132_ws37_fly
  requires: cp132_ws37_depart
  fly "Everlook" when zone is not "Winterspring"
  enter "Winterspring"

step "TURN IN [The New Springs] to Donova Snowden." when zone is "Winterspring" and quest 980 is active
  label: cp132_ws37_springs
  requires: cp132_ws37_depart
  goto "Winterspring" 31.27 45.16 radius=20 optional
  turnin 980

step "ACCEPT [Strange Sources] from Donova Snowden." when zone is "Winterspring" and quest 980 is completed and quest 4842 is not active and quest 4842 is not completed and level >= 51
  label: cp132_ws37_sources
  requires: cp132_ws37_depart
  goto "Winterspring" 31.27 45.16 radius=20 optional
  accept 4842

step "Follow the road south to Darkwhisper Gorge." when quest 4842 is active and quest 4842 is not complete and (zone is "Winterspring")
  label: cp132_ws37_gorge
  requires: cp132_ws37_depart
  goto "Winterspring" 60.96 71.68 radius=20
  note: Watch for elite patrols. Save the shrouding potion for Hyjal.


step "Approach the mouth of Darkwhisper Gorge." when quest 4842 is active and quest 4842 is not complete and (zone is "Winterspring")
  label: cp132_ws37_book1704
  requires: cp132_ws37_depart
  goto "Winterspring" 59.81 74.15 radius=20 optional
  complete 4842
  > Discover Darkwhisper Gorge.
  note: Turn back as soon as you get credit. Stay clear of the demons.


step "Retrace the road north past the wagon." when quest 4842 is complete and zone is "Winterspring" and (zone is "Winterspring")
  label: cp132_ws37_gorge_back
  requires: cp132_ws37_book1704
  goto "Winterspring" 61.44 60.68 radius=20


step "TURN IN [Strange Sources] to Donova Snowden." when quest 4842 is active and quest 4842 is complete and (zone is "Winterspring")
  label: cp132_ws37_turn
  requires: cp132_ws37_depart
  goto "Winterspring" 31.27 45.16 radius=20 optional
  turnin 4842


step "Return to Maethrya in Everlook."
  label: cp132_ws37_fp
  requires: cp132_ws37_depart
  goto "Winterspring" 62.33 36.61 radius=20

step "FLY to Marshal's Refuge."
  label: cp132_ws37_back
  requires: cp132_ws37_fp
  fly "Marshal's Refuge" when zone is not "Un'Goro Crater"
  enter "Un'Goro Crater"

step "Follow the northwest wall to the ramp up to Silithus." when zone is "Un'Goro Crater"
  label: crater_ramp
  goto "Un'Goro Crater" 29.0 22.0 radius=20
  note: Climb the winding trail west. [Wasteland] from Rabine in Moonglade unlocks Southwind.

step "Stay on the trail into Silithus." when zone is "Un'Goro Crater"
  label: crater_crossing
  enter "Silithus"

step "Follow the road to the Valor's Rest graveyard." when quest 1124 is active or (quest 1124 is completed and quest 1125 is not active and quest 1125 is not completed)
  label: book1949
  goto "Silithus" 81.9 18.9 radius=20

step "TURN IN [Wasteland] to Layo Starstrike. [IF CARRIED]" when quest 1124 is active
  label: book1971
  goto "Silithus" 81.9 18.9 radius=20 optional
  turnin 1124

step "ACCEPT [The Spirits of Southwind] from Layo Starstrike." when (quest 1125 is not completed and quest 1125 is not active) and quest 1124 is completed
  label: book1972
  goto "Silithus" 81.9 18.9 radius=20 optional
  accept 1125

step "Follow the main road west to Cenarion Hold." when taxi "Cenarion Hold" is not known
  label: hold_approach
  goto "Silithus" 51.2 38.3 radius=20
  note: Stay on the surface. Avoid the tunnels to the north.

step "TURN IN [Taking Back Silithus] to Windcaller Proudhorn." when quest 8275 is active
  label: book1951
  goto "Silithus" 51.2 38.3 radius=20 optional
  turnin 8275

step "ACCEPT [Dearest Natalia] from Commander Mar'alith." when level >= 58 and quest 8304 is not active and quest 8304 is not completed
  label: cp79_natalia_accept
  goto "Silithus" 49.2 34.2 radius=20 optional
  accept 8304

step "ACCEPT [Securing the Supply Lines] from Windcaller Proudhorn." when quest 8280 is not completed and quest 8280 is not active
  label: book1952
  goto "Silithus" 51.2 38.3 radius=20 optional
  accept 8280
  note: SKIP [WANTED: Deathclasp, Terror of the Sands] on the poster. Elite target.

step "ACCEPT [Deadly Desert Venom] from Beetix Ficklespragg." when quest 8277 is not completed and quest 8277 is not active
  label: book1953
  goto "Silithus" 51.6 38.6 radius=20 optional
  accept 8277
  note: SKIP [Desert Recipe] and [Kitchen Assistance] from Calandrath. Cooking quests.

step "ACCEPT [The Twilight Mystery] from Geologist Larksbane." when quest 8284 is not completed and quest 8284 is not active
  label: book1954
  goto "Silithus" 49.7 37.3 radius=20 optional
  accept 8284
  note: SKIP [What Tomorrow Brings]. Level 60 raid chain. SKIP [Allegiance to Cenarion Circle] for repeatable reputation.

step "ACCEPT [Secret Communication] from Bor Wildmane." when (game is classic or level >= 57) and quest 8318 is not completed and quest 8318 is not active
  label: book1955
  goto "Silithus" 48.6 37.8 radius=20 optional
  accept 8318
  note: SKIP [Abyssal Contacts] and [Aurel Goldleaf]. Both lead into elite summons.

step "ACCEPT [Twilight Geolords] from Huum Wildmane." when level >= 60 and quest 8320 is not completed and quest 8320 is not active
  label: book1956
  optional
  goto "Silithus" 48.6 37.9 radius=20 optional
  accept 8320
  note: Optional at 60. Press Next to leave this chain for later.

step "ACCEPT [Goldleaf's Discovery] from Huum Wildmane." when (level >= 60 and rep 609 >= revered) and (quest 8343 is not active and quest 8343 is not completed)
  label: goldleaf
  goto "Silithus" 48.6 37.9 radius=20 optional
  accept 8343

step "TURN IN [Goldleaf's Discovery] to Aurel Goldleaf." when quest 8343 is active
  label: goldleaf_end
  goto "Silithus" 52.0 38.2 radius=20 optional
  turnin 8343
  note: SKIP [Lords of the Council] and [A Humble Offering]. Both require group summon loot.

step "TAKE FP Cloud Skydancer, Cenarion Hold (50.6, 34.5)."
  label: book1950
  goto "Silithus" 50.6 34.5 radius=20 optional
  taxi "Cenarion Hold"
  note: Climb the ramp and speak to Cloud. SKIP [The Perfect Poison] and [Field Duty]. Raid and elite content.

step "ACCEPT [Report to Marshal Bluewall] from Rifleman Torrig." when (quest 9415 is not active and quest 9415 is not completed) and game is classic
  label: torrig
  optional
  goto "Silithus" 50.7 34.7 radius=20 optional
  accept 9415
  note: Deliver this after the Twilight camp. If the Silithyst event is unavailable, press Next.

step "Hunt north of the Hold, then sweep west." when (quest 8280 is active and quest 8280 is not complete) or (quest 8277 is active and quest 8277 is not complete)
  label: grouped_book1957
  goto "Silithus" 53.4 29.1 radius=20 optional
  complete 8280 when quest 8280 is active
  > KILL 15 Dredge Strikers.
  complete 8277 objective=1 when quest 8277 is active
  > LOOT 8 Stonelash Scorpid Stingers.
  complete 8277 objective=2 when quest 8277 is active
  > LOOT 8 Sand Skitterer Fangs.
  note: Circle west toward 36, 30 for more spawns. Stay outside the hive entrances.

step "LOOT Twilight Tablet Fragments in the Crystal Vale." when quest 8284 is active and quest 8284 is not complete
  label: book1960
  goto "Silithus" 20.0 26.5 radius=20 optional
  complete 8284
  collect 20378 count=8 for=8284
  > Gather 8 fragments from the ground.
  note: Search between the crystals north toward 19, 21. Avoid the elementals where possible.

step "Clear the Twilight camp south of the Crystal Vale." when (quest 8318 is active and quest 8318 is not complete) or (quest 8320 is active and quest 8320 is not complete)
  label: book1962
  goto "Silithus" 25.9 35.0 radius=20 optional
  complete 8318 when quest 8318 is active
  > LOOT 10 Encrypted Twilight Texts.
  collect 20404 count=10 for=8318 when game is forever and quest 8318 is active
  complete 8320 when quest 8320 is active
  > KILL 10 Twilight Geolords.
  note: Keep all extra texts. Ortell needs another 10 later. Avoid the wind stones.

step "KILL isolated Twilight Avengers near the camp and keep 10 Encrypted Twilight Texts for Bor." when game is forever and quest 8318 is not active and quest 8318 is not completed and item 20404 < 10
  label: cp152_secret_precollect
  goto "Silithus" 25.9 35.0 radius=20 optional
  collect 20404 count=10
  note: These tradeable texts can be gathered before the level-57 quest is offered. Avoid wind stones and elite patrols.

step "TURN IN [Report to Marshal Bluewall] to Marshal Bluewall." when quest 9415 is active
  label: bluewall
  goto "Silithus" 33.3 51.1 radius=20 optional
  turnin 9415
  note: SKIP [Scouring the Desert]. Collecting Silithyst involves world PvP.

step "TURN IN [Secret Communication] to Bor Wildmane." when quest 8318 is active
  label: book1970
  goto "Silithus" 48.6 37.8 radius=20 optional
  turnin 8318
  note: Save spare texts for Ortell. SKIP [Encrypted Twilight Texts], the repeatable turn-in.

step "TURN IN [Twilight Geolords] to Huum Wildmane." when (quest 8320 is active) and quest 8320 is complete
  label: book1969
  goto "Silithus" 48.6 37.9 radius=20 optional
  turnin 8320

step "ACCEPT [Vyral the Vile] from Huum Wildmane. [LEVEL 60]" when (level >= 60 and quest 8321 is not completed and quest 8321 is not active) and quest 8320 is completed
  label: book1998
  optional
  goto "Silithus" 48.6 37.9 radius=20 optional
  accept 8321
  note: Optional at 60. Skip this quest before accepting if you cannot handle two enemies at once.

step "TURN IN [The Twilight Mystery] to Geologist Larksbane." when quest 8284 is active and quest 8284 is complete
  label: book1967
  goto "Silithus" 49.7 37.3 radius=20 optional
  turnin 8284

step "ACCEPT [The Deserter] from Geologist Larksbane." when (quest 8285 is not completed and quest 8285 is not active) and quest 8284 is completed
  label: book1968
  goto "Silithus" 49.7 37.3 radius=20 optional
  accept 8285

step "TURN IN [Securing the Supply Lines] to Windcaller Proudhorn." when quest 8280 is active
  label: book1963
  goto "Silithus" 51.2 38.3 radius=20 optional
  turnin 8280

step "ACCEPT [Stepping Up Security] from Windcaller Proudhorn." when (quest 8281 is not completed and quest 8281 is not active) and quest 8280 is completed
  label: book1964
  goto "Silithus" 51.2 38.3 radius=20 optional
  accept 8281

step "TURN IN [Deadly Desert Venom] to Beetix Ficklespragg." when quest 8277 is active
  label: book1965
  goto "Silithus" 51.6 38.6 radius=20 optional
  turnin 8277

step "ACCEPT [Noggle's Last Hope] from Beetix Ficklespragg." when (quest 8278 is not completed and quest 8278 is not active) and quest 8277 is completed
  label: book1966
  goto "Silithus" 51.6 38.6 radius=20 optional
  accept 8278

step "ACCEPT [Secret Communication] from Bor Wildmane, now eligible." when game is forever and level >= 57 and quest 8318 is not active and quest 8318 is not completed
  label: cp152_secret_first_return
  goto "Silithus" 48.6 37.8 radius=20 optional
  accept 8318

step "TURN IN [Secret Communication] to Bor Wildmane with the saved texts." when game is forever and quest 8318 is active and quest 8318 is complete
  label: cp152_secret_first_return_reward
  goto "Silithus" 48.6 37.8 radius=20 optional
  turnin 8318

step "Approach Twilight's Run at the base of Staghelm Point." when quest 8321 is active and quest 8321 is not complete
  label: run_mouth
  goto "Silithus" 70.1 16.2 radius=20
  note: Clear the guards outside first. Leave yourself room to retreat.

step "Follow the passage toward the first fork." when quest 8321 is active and quest 8321 is not complete
  label: run_ledge
  goto "Silithus" 71.0 14.4 radius=20
  note: Clear the approach and take the right fork. Avoid jumping from the ledge. If already at the fork, press Next.

step "KILL Vyral the Vile and loot his ring." when quest 8321 is active and quest 8321 is not complete
  label: book1999
  goto "Silithus" 72.4 15.6 radius=20 optional
  complete 8321
  collect 20466 count=1 for=8321
  > LOOT Vyral's Signet Ring.
  note: Clear the nearby cultists first. Watch for a guard joining the fight.

step "Retrace your steps to the mouth of Twilight's Run." when (quest 8321 is complete) and (subzone is "Twilight's Run")
  label: run_exit
  goto "Silithus" 70.1 16.2 radius=20

step "Clear Southwind Village from the outskirts inward." when (quest 1125 is active and quest 1125 is not complete)
  label: grouped_book1973
  goto "Silithus" 62.7 52.4 radius=20 optional
  complete 1125 objective=1 when quest 1125 is active
  > KILL 8 Tortured Druids.
  complete 1125 objective=2 when quest 1125 is active
  > KILL 8 Tortured Sentinels.
  note: Pull one at a time. Watch for insects after each kill. Leave the tower pod for the next quest.

step "Open the Dusty Reliquary in the Southwind Village ruins." when quest 5527 is active and quest 5527 is not complete
  label: spf16_reliquary
  goto "Silithus" 63.23 55.35 radius=20 optional
  complete 5527 objective=1
  > Loot the Reliquary of Purity.

step "TURN IN [The Spirits of Southwind] to Layo Starstrike." when quest 1125 is active
  label: book1975
  goto "Silithus" 81.9 18.9 radius=20 optional
  turnin 1125

step "ACCEPT [Hive in the Tower] from Layo Starstrike." when (quest 1126 is not completed and quest 1126 is not active) and quest 1125 is completed
  label: book1976
  goto "Silithus" 81.9 18.9 radius=20 optional
  accept 1126

step "Climb the Southwind tower and open the Hive'Ashi Pod." when quest 1126 is active and quest 1126 is not complete
  label: book1977
  goto "Silithus" 60.4 52.6 radius=20 optional
  complete 1126
  collect 17346 count=1 for=1126
  > KILL the Hive'Ashi Ambusher and loot the Encrusted Silithid Object.
  note: Clear the stairs before opening the pod. If the object does not drop, open the next pod when it reappears. Return by the stairs.

step "TURN IN [Hive in the Tower] to Layo Starstrike." when quest 1126 is active and quest 1126 is complete
  label: book1978
  goto "Silithus" 81.9 18.9 radius=20 optional
  turnin 1126

step "ACCEPT [Umber, Archivist] from Layo Starstrike. Carry to Umber in Moonglade (final circuit)." when (quest 6844 is not completed and quest 6844 is not active) and quest 1126 is completed
  label: book1979
  goto "Silithus" 81.9 18.9 radius=20 optional
  accept 6844

step "Approach Hermit Ortell's cave against the eastern hills." when quest 8285 is active or (quest 8285 is completed and quest 8279 is not active and quest 8279 is not completed)
  label: ortell_first
  goto "Silithus" 65.4 69.0 radius=20
  note: Look east along the rock face for the cave. If you see Ortell first, go straight to him and press Next.

step "TURN IN [The Deserter] to Hermit Ortell." when quest 8285 is active
  label: book1984
  goto "Silithus" 67.2 69.8 radius=20 optional
  turnin 8285

step "ACCEPT [The Twilight Lexicon] from Hermit Ortell." when (quest 8279 is not completed and quest 8279 is not active) and quest 8285 is completed
  label: book1985
  goto "Silithus" 67.2 69.8 radius=20 optional
  accept 8279
  note: Leave through the same cave mouth. Keep 10 spare Encrypted Twilight Texts for your return.

step "Hunt outside Ortell's cave for Noggle." when (quest 8278 is active and quest 8278 is not complete)
  label: book1981
  goto "Silithus" 64.7 70.4 radius=20 optional
  complete 8278 objective=1 when quest 8278 is active
  > LOOT 3 Stonelash Flayer Stingers.
  complete 8278 objective=3 when quest 8278 is active
  > LOOT 3 Rock Stalker Fangs.
  note: Hunt along the surface to the south. Leave the hive entrances alone.

step "Sweep northwest back toward Cenarion Hold." when (quest 8281 is active and quest 8281 is not complete) or (quest 8278 is active and quest 8278 is not complete)
  label: book1980
  goto "Silithus" 48.8 55.3 radius=20 optional
  complete 8281 when quest 8281 is active
  > KILL 20 Dredge Crushers.
  complete 8278 objective=2 when quest 8278 is active
  > LOOT 3 Stonelash Pincer Stingers.
  note: More Crushers and Pincers patrol west toward 32, 48. Finish both before returning.

step "Finish any missing venom samples before returning." when quest 8278 is active and quest 8278 is not complete
  label: venom_finish
  goto "Silithus" 43.5 73.0 radius=20 optional
  complete 8278 objective=1
  > LOOT 3 Stonelash Flayer Stingers.
  complete 8278 objective=2
  > LOOT 3 Stonelash Pincer Stingers near 50, 63.
  complete 8278 objective=3
  > LOOT 3 Rock Stalker Fangs.
  note: Check which counter is short. Flayers and Rock Stalkers share the southern flats.

step "TURN IN [Noggle's Last Hope] to Beetix Ficklespragg." when quest 8278 is active
  label: book1993
  goto "Silithus" 51.6 38.6 radius=20 optional
  turnin 8278

step "USE Brann Bronzebeard's Lost Letter if it dropped during the Silithus hunt." when item 20461 >= 1 and quest 8308 is not active and quest 8308 is not completed
  label: cp78_letter_accept
  optional
  use 20461
  accept 8308
  note: Do not make a separate rare-drop search for this optional quest-starting item.

step "ACCEPT [Noggle's Lost Satchel] from Noggle Ficklespragg." when (quest 8282 is not completed and quest 8282 is not active) and quest 8278 is completed
  label: book1994
  goto "Silithus" 51.6 38.5 radius=20 optional
  accept 8282

step "TURN IN [Stepping Up Security] to Windcaller Proudhorn." when quest 8281 is active
  label: book1992
  goto "Silithus" 51.2 38.3 radius=20 optional
  turnin 8281

step "TURN IN [Vyral the Vile] to Huum Wildmane." when (quest 8321 is active) and quest 8321 is complete
  label: book2000
  goto "Silithus" 48.6 37.9 radius=20 optional
  turnin 8321

step "ACCEPT [Secret Communication] from Bor Wildmane, now eligible." when game is forever and level >= 57 and quest 8318 is not active and quest 8318 is not completed
  label: cp152_secret_second_return
  goto "Silithus" 48.6 37.8 radius=20 optional
  accept 8318

step "TURN IN [Secret Communication] to Bor Wildmane with the saved texts." when game is forever and quest 8318 is active and quest 8318 is complete
  label: cp152_secret_second_return_reward
  goto "Silithus" 48.6 37.8 radius=20 optional
  turnin 8318

step "ACCEPT [Dearest Natalia] from Commander Mar'alith, now eligible." when game is forever and level >= 58 and quest 8304 is not active and quest 8304 is not completed
  label: cp152_natalia_retry
  goto "Silithus" 49.2 34.2 radius=20 optional
  accept 8304

step "KILL Twilight Keeper Havunth and loot the chapter." when quest 8279 is active and quest 8279 is not complete
  label: book1988
  goto "Silithus" 40.4 41.6 radius=20 optional
  complete 8279 objective=3
  collect 20396 count=1 for=8279
  > LOOT Twilight Lexicon - Chapter 3.
  note: Ride southwest from the Hold. Collect spare texts from the cultists while clearing each camp.

step "KILL Twilight Keeper Mayna and loot the chapter." when quest 8279 is active and quest 8279 is not complete
  label: book1986
  goto "Silithus" 26.3 36.6 radius=20 optional
  complete 8279 objective=1
  collect 20394 count=1 for=8279
  > LOOT Twilight Lexicon - Chapter 1.
  note: Ride northwest to the camp below the Crystal Vale.

step "KILL Twilight Keeper Exeter and loot the chapter." when quest 8279 is active and quest 8279 is not complete
  label: book1987
  goto "Silithus" 16.0 85.9 radius=20 optional
  complete 8279 objective=2
  collect 20395 count=1 for=8279
  > LOOT Twilight Lexicon - Chapter 2.
  note: Follow the western edge south around Hive'Zora. Stay above ground and avoid the elite patrols.

step "Keep two stacks of Encrypted Twilight Texts if both first-time deliveries remain." when game is forever and quest 8279 is active and quest 8318 is not completed and quest 8323 is not completed and item 20404 < 20
  label: cp152_two_stacks
  goto "Silithus" 18.1 84.5 radius=20 optional
  collect 20404 count=20
  note: One stack is for Bor at level 57 and one for Ortell. Kill isolated normal Twilight Avengers or Geolords. Do not spend these on repeatable reputation turn-ins.

step "Gather a second stack of texts for Ortell." when ((quest 8279 is active or quest 8279 is completed)) and (quest 8323 is not active and quest 8323 is not completed and item 20404 < 10)
  label: ortell_texts
  goto "Silithus" 18.1 84.5 radius=20 optional
  collect 20404 count=10 for=8323
  > SAVE 10 Encrypted Twilight Texts.
  note: Kill Geolords and Avengers around the camp. Carry all 10 in your bags.

step "Finish collecting texts for [True Believers]." when quest 8323 is active and quest 8323 is not complete
  label: ortell_active
  goto "Silithus" 18.1 84.5 radius=20 optional
  complete 8323
  collect 20404 count=10 for=8323
  > LOOT 10 Encrypted Twilight Texts.

step "Ride to Bronzebeard's Encampment below the southern ridge." when quest 8282 is active and quest 8282 is not complete
  label: satchel_approach
  goto "Silithus" 41.3 88.5 radius=20
  note: Take the uphill path south of the camp. SKIP [Unraveling the Mystery] if offered. It belongs to the elite hive chain.

step "LOOT Noggle's Satchel on the southern ledge." when quest 8282 is active and quest 8282 is not complete
  label: book1995
  goto "Silithus" 44.6 91.4 radius=20 optional
  complete 8282
  collect 20379 count=1 for=8282
  > Pick up Noggle's Satchel.
  note: Wait for Deathclasp to move away. Do not fight the elite. Leave by the same path.

step "USE Brann Bronzebeard's Lost Letter if it dropped during the Silithus hunt." when item 20461 >= 1 and quest 8308 is not active and quest 8308 is not completed
  label: cp20_letter_retry
  optional
  use 20461
  accept 8308
  note: Do not make a separate rare-drop search for this optional quest-starting item.

step "Question Frankal Stonebridge and Rutgar Glyphshaper at Bronzebeard's Encampment for [Dearest Natalia]." when quest 8304 is active and quest 8304 is not complete
  label: cp79_natalia_complete
  goto "Silithus" 41.3 88.5 radius=20 optional
  > Speak to Frankal Stonebridge and exhaust his quest dialogue.
  complete 8304 objective=1
  > Speak to Rutgar Glyphshaper and exhaust his quest dialogue.
  complete 8304 objective=2

step "TURN IN [Brann Bronzebeard's Lost Letter] to Rutgar Glyphshaper at Bronzebeard's Encampment." when quest 8308 is active and quest 8308 is complete
  label: cp78_letter_turnin
  goto "Silithus" 41.3 88.5 radius=20 optional
  turnin 8308

step "Approach Hermit Ortell's cave against the eastern hills." when quest 8279 is active or quest 8323 is active or (quest 8279 is completed and (quest 8287 is not active and quest 8287 is not completed or quest 8323 is not active and quest 8323 is not completed))
  label: ortell_return
  goto "Silithus" 65.4 69.0 radius=20
  note: Look east along the rock face for the cave. If you see Ortell first, go straight to him and press Next.

step "TURN IN [The Twilight Lexicon] to Hermit Ortell." when quest 8279 is active and quest 8279 is complete
  label: book1989
  goto "Silithus" 67.2 69.8 radius=20 optional
  turnin 8279

step "ACCEPT [A Terrible Purpose] from Hermit Ortell." when (quest 8287 is not completed and quest 8287 is not active) and quest 8279 is completed
  label: book1990
  goto "Silithus" 67.2 69.8 radius=20 optional
  accept 8287

step "ACCEPT [True Believers] from Hermit Ortell when offered." when (quest 8323 is not completed and quest 8323 is not active) and quest 8279 is completed
  label: book1991
  goto "Silithus" 67.2 69.8 radius=20 optional
  accept 8323

step "Collect any missing texts before returning to Ortell." when quest 8323 is active and quest 8323 is not complete
  label: texts_missing
  goto "Silithus" 40.4 41.6 radius=20 optional
  complete 8323
  collect 20404 count=10 for=8323
  > LOOT 10 Encrypted Twilight Texts.
  note: Check your bags first. Use the nearest Twilight camp west of the Hold.

step "TURN IN [True Believers] to Hermit Ortell." when quest 8323 is active and quest 8323 is complete
  label: book1991a
  goto "Silithus" 67.2 69.8 radius=20 optional
  turnin 8323
  note: SKIP [Still Believing]. Repeatable reputation turn-in. Leave the cave the way you came in.

step "TURN IN [Noggle's Lost Satchel] to Noggle Ficklespragg." when quest 8282 is active and quest 8282 is complete
  label: book1996
  goto "Silithus" 51.6 38.5 radius=20 optional
  turnin 8282

step "TURN IN [Dearest Natalia] to Commander Mar'alith." when quest 8304 is active and quest 8304 is complete
  label: cp79_natalia_turnin
  goto "Silithus" 49.2 34.2 radius=20 optional
  turnin 8304
  note: SKIP the subsequent elite hive investigation.

step "TURN IN [A Terrible Purpose] to Commander Mar'alith." when quest 8287 is active
  label: book1997
  goto "Silithus" 49.2 34.2 radius=20 optional
  turnin 8287

step "ACCEPT [Secret Communication] from Bor Wildmane, now eligible." when game is forever and level >= 57 and quest 8318 is not active and quest 8318 is not completed
  label: cp152_secret_final_return
  goto "Silithus" 48.6 37.8 radius=20 optional
  accept 8318

step "TURN IN [Secret Communication] to Bor Wildmane with the saved texts." when game is forever and quest 8318 is active and quest 8318 is complete
  label: cp152_secret_final_return_reward
  goto "Silithus" 48.6 37.8 radius=20 optional
  turnin 8318

step "Collect only the Encrypted Twilight Texts still missing for Bor." when game is forever and quest 8318 is active and quest 8318 is not complete
  label: cp152_secret_finish
  goto "Silithus" 40.4 41.6 radius=20 optional
  collect 20404 count=10 for=8318
  complete 8318
  note: Use the nearby Twilight camp west of Cenarion Hold. Pull normal Avengers singly.

step "TURN IN [Secret Communication] to Bor Wildmane." when game is forever and quest 8318 is active and quest 8318 is complete
  label: cp152_secret_final_reward
  goto "Silithus" 48.6 37.8 radius=20 optional
  turnin 8318

step "ACCEPT [Dearest Natalia] from Commander Mar'alith if level 58 was reached on the last hunt." when game is forever and level >= 58 and quest 8304 is not active and quest 8304 is not completed
  label: cp162_natalia_late_accept
  goto "Silithus" 49.2 34.2 radius=20 optional
  accept 8304

step "Ride south from Cenarion Hold across the surface flats." when game is forever and quest 8304 is active and quest 8304 is not complete
  label: cp162_natalia_south
  goto "Silithus" 48.8 55.3 radius=20
  note: Stay above ground; avoid the hive entrances.

step "Continue south toward the Bronzebeard camp." when game is forever and quest 8304 is active and quest 8304 is not complete
  label: cp162_natalia_flats
  goto "Silithus" 43.5 73.0 radius=20

step "Reach Bronzebeard's Encampment below the southern ridge." when game is forever and quest 8304 is active and quest 8304 is not complete
  label: cp162_natalia_camp
  goto "Silithus" 41.3 88.5 radius=20
  note: Stay on the surface and avoid Deathclasp.

step "Speak to Frankal Stonebridge and exhaust his quest dialogue." when game is forever and quest 8304 is active and quest 8304 is not complete
  label: cp162_natalia_frankal
  goto "Silithus" 41.3 88.5 radius=20 optional
  complete 8304 objective=1

step "Speak to Rutgar Glyphshaper and exhaust his quest dialogue." when game is forever and quest 8304 is active and quest 8304 is not complete
  label: cp162_natalia_rutgar
  goto "Silithus" 41.3 88.5 radius=20 optional
  complete 8304 objective=2

step "Return north across the southern flats." when game is forever and quest 8304 is active and quest 8304 is complete
  label: cp162_natalia_return_flats
  goto "Silithus" 43.5 73.0 radius=20

step "Continue north toward Cenarion Hold." when game is forever and quest 8304 is active and quest 8304 is complete
  label: cp162_natalia_return_hold
  goto "Silithus" 48.8 55.3 radius=20

step "TURN IN [Dearest Natalia] to Commander Mar'alith." when game is forever and quest 8304 is active and quest 8304 is complete
  label: cp162_natalia_late_turnin
  goto "Silithus" 49.2 34.2 radius=20 optional
  turnin 8304
  note: SKIP the subsequent elite hive investigation.

step "SET HEARTH at Calandrath in Cenarion Hold before the final courier trips." when game is forever and level < 60 and zone is "Silithus"
  label: cp167_a_final_bind
  goto "Silithus" 51.9 39.2 radius=20 optional
  hearth set="Cenarion Hold"

step "Climb to Cloud Skydancer on the Alliance platform." when (((zone is "Silithus") and (quest 6844 is active or quest 6845 is active or quest 1185 is active or (quest 6844 is completed and quest 1185 is not completed) or quest 4513 is complete or quest 4810 is active or quest 3701 is active)) or zone is "Silithus" and quest 5527 is active and quest 5527 is complete)
  label: book2002
  goto "Silithus" 50.6 34.5 radius=20

step "Continue the Southwind chain in Moonglade." when (((zone is "Silithus") and (quest 6844 is active or quest 6845 is active or quest 1185 is active or (quest 6844 is completed and quest 1185 is not completed))) or zone is "Silithus" and quest 5527 is active and quest 5527 is complete)
  label: moon_origin
  enter "Silithus"

step "FLY to Moonglade."
  label: north_flight
  requires: moon_origin
  fly "Moonglade" when zone is not "Moonglade"
  enter "Moonglade"
  note: Use connecting flights if necessary. If the node is missing, fly to Everlook and follow the western road through Timbermaw Hold to Moonglade.

step "TURN IN [Umber, Archivist] to Umber." when quest 6844 is active
  label: book2003
  goto "Moonglade" 44.9 35.6 radius=20 optional
  turnin 6844

step "ACCEPT [Uncovering Past Secrets] from Umber." when (quest 6845 is not completed and quest 6845 is not active) and quest 6844 is completed
  label: book2004
  goto "Moonglade" 44.9 35.6 radius=20 optional
  accept 6845

step "TURN IN [Uncovering Past Secrets] to Rabine Saturna." when quest 6845 is active
  label: book2005
  goto "Moonglade" 51.7 45.1 radius=20 optional
  turnin 6845

step "TURN IN [A Reliquary of Purity] to Rabine Saturna." when quest 5527 is active and quest 5527 is complete
  label: spf16_t5527
  goto "Moonglade" 51.69 45.09 radius=20 optional
  turnin 5527
  note: SKIP [Shards of the Felvine] here. It continues inside Dire Maul.

step "ACCEPT [Under the Chitin Was...] from Umber." when (quest 1185 is not completed and quest 1185 is not active) and quest 6845 is completed
  label: book2006
  goto "Moonglade" 44.9 35.6 radius=20 optional
  accept 1185

step "TURN IN [Under the Chitin Was...] to Umber." when quest 1185 is active
  label: book2007
  goto "Moonglade" 44.9 35.6 radius=20 optional
  turnin 1185

step "RETURN to Sindrayl south of Nighthaven." when (quest 4513 is complete or quest 4810 is active or quest 3701 is active) and (zone is "Moonglade")
  label: south_fp
  goto "Moonglade" 48.0 67.3 radius=20

step "Use the flight network to reach the coast." when (quest 4513 is complete or quest 4810 is active or quest 3701 is active) and (zone in ("Silithus", "Moonglade"))
  label: boat_origin
  enter "Silithus" when zone is "Silithus"
  enter "Moonglade" when zone is "Moonglade"

step "FLY to Auberdine."
  label: book2007a
  requires: boat_origin
  fly "Auberdine" when zone is not "Darkshore"
  enter "Darkshore"

step "Follow the long pier to the southern berth for Menethil." when (quest 4513 is complete or quest 4810 is active or quest 3701 is active) and (zone is "Darkshore")
  label: auberdine_pier
  goto "Darkshore" 32.3 44.1 radius=20

step "BOAT Sail to Menethil Harbor. Disembark in the Wetlands." when (quest 4513 is complete or quest 4810 is active or quest 3701 is active) and zone is "Darkshore"
  label: menethil_boat
  requires: auberdine_pier
  enter "Wetlands"

step "Meet Shellei Brondir at Menethil Harbor." when (quest 4810 is active or (quest 3701 is active and quest 3701 is not complete)) and zone is "Wetlands"
  label: a37_wetlands_fp
  goto "Wetlands" 9.5 59.7 radius=20

step "Fly to Morgan's Vigil."
  label: a37_vigil_fly
  requires: a37_wetlands_fp
  fly "Morgan's Vigil"
  enter "Burning Steppes"

step "Examine twelve Thaurissan Relics among the ruined walls." when quest 3701 is active and quest 3701 is not complete and zone is "Burning Steppes"
  label: a37_relics
  goto "Burning Steppes" 58.1 39.59 radius=20 optional
  complete 3701 objective=1
  > Recover twelve pieces of relic information.
  note: Search the open rubble west to east toward 66.2, 38.2. Give War Reavers, grouped mobs and Thauris Balgarr room. Small relics also lie on the western edge near 54.7, 37.2.

step "TURN IN [Return to Tinkee] to Tinkee Steamboil." when zone is "Burning Steppes" and quest 4810 is active
  label: a37_tinkee_deliver
  goto "Burning Steppes" 65.23 23.99 radius=20 optional
  turnin 4810
  note: Ride northwest around the Firegut camps, then climb the path to Flame Crest. SKIP [Egg Freezing]. It requires Upper Blackrock Spire.

step "Ride back to Borgus Stoutarm at Morgan's Vigil." when zone is "Burning Steppes"
  label: a37_vigil_fp
  goto "Burning Steppes" 84.3 68.3 radius=20

step "Fly back to Ironforge."
  label: a37_vigil_if
  requires: a37_vigil_fp
  fly "Ironforge"
  enter "Ironforge"

step "GO TO Shellei Brondir in Menethil Harbor." when (quest 4513 is complete or quest 4810 is active or quest 3701 is active) and (zone is "Wetlands")
  label: wetlands_return
  goto "Wetlands" 9.5 59.7 radius=20

step "FLY to Ironforge."
  label: if_return
  requires: wetlands_return
  fly "Ironforge" when zone is not "Ironforge"
  enter "Ironforge"

step "TURN IN [The Smoldering Ruins of Thaurissan] to Royal Historian Archesonus." when zone is "Ironforge" and quest 3701 is complete and quest 3701 is active
  label: a37_relics_final
  goto "Ironforge" 38.38 55.3 radius=20 optional
  turnin 3701
  note: SKIP [Kharan Mighthammer] from King Magni. It requires Blackrock Depths.

step "TURN IN [A Little Slime Goes a Long Way] to Laris in Ironforge." when quest 4513 is complete
  label: book2007b
  goto "Ironforge" 75.8 23.4 radius=20 optional
  turnin 4513
  note: SKIP [Mapping the Way Forward] from Curator Thorius in the Hall of Explorers. It leads to the Shaper’s Terrace dungeon.

step "USE Hearthstone to return to Cenarion Hold after the last courier reward." when game is forever and level < 60 and zone is not "Silithus"
  label: cp167_a_final_hearth
  use 6948
  enter "Silithus"
  note: Wait safely for the cooldown if needed. Your hearth was set at Calandrath. Do not start the hunt in a capital city.

step "Ride west from Cenarion Hold toward the central Twilight camp." when game is forever and level < 60
  label: cp167_a_final_approach
  goto "Silithus" 40.4 41.6 radius=20
  note: Stay on the desert surface. Approach isolated cultists from outside the camp.

step "KILL normal Twilight Avengers until level 60." when game is forever and level < 60
  label: cp167_a_final_grind
  goto "Silithus" 39.72 40.81 radius=20 optional
  grind 60
  note: Work the camp perimeter clockwise: 39.72,40.81; 42.03,43.64; 40.69,44.35; 39.93,44.92; 37.81,44.38; 38.09,43.60; back to 39.72,40.81. Pull one ordinary Twilight Avenger at a time. Avoid wind stones, named Keepers, summoned elementals and elite patrols. Wait for respawns if necessary. Stop immediately at level 60; no fixed kill quota or XP buff is required.

step "Return to Cenarion Hold at level 60." when game is forever and level >= 60 and zone is "Silithus"
  label: cp167_a_final_return
  goto "Silithus" 50.6 34.4 radius=20

step "Alliance finale. Reach level 60." when game is classic
  label: book2001
  grind 60
  note: This is an unresolved XP fallback. Complete available solo quests first. If the route still falls short, use a known flight path back to Cenarion Hold before hunting ordinary Twilight cultists. Do not grind in Ironforge or Moonglade. At 60, Twilight Geolords becomes available.

]])
