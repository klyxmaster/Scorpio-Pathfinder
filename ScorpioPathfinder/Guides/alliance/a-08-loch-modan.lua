ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 267 "The Trogg Threat"
  quest 224 "In Defense of the King's Lands"
  quest 93963 "Exploring the Alliance"
  quest 309 "Protecting the Shipment"
  quest 454 "After the Ambush"
  quest 273 "Resupplying the Excavation"
  quest 302 "Powder to Ironband"
  quest 161 "A Dark Threat Looms"
  quest 199 "A Dark Threat Looms"
  quest 250 "A Dark Threat Looms"
  quest 2038 "Bingles' Missing Supplies"
  quest 2039 "Find Bingles"
  quest 86758 "Twisting the Knife"
  zone 1426 "Dun Morogh"
  zone 1455 "Ironforge"
  zone 1432 "Loch Modan"
  zone 1453 "Stormwind City"
  quest 237 "In Defense of the King's Lands"
  quest 263 "In Defense of the King's Lands"
  quest 217 "In Defense of the King's Lands"
  quest 257 "A Hunter's Boast"
  quest 258 "A Hunter's Challenge"
  quest 297 "Gathering Idols"
  quest 298 "Excavation Progress Report"
  quest 301 "Report to Ironforge"
  quest 385 "Crocolisk Hunting"
  quest 436 "Ironband's Excavation"
  quest 86613 "Excavation Tools"

  quest 86614 "Silver of the Waves"
  item 7343 "Bingles' Wrench"
  item 7345 "Bingles' Screwdriver"
  item 7346 "Bingles' Hammer"
  item 7376 "Bingles' Blastencapper"
  item 278049 "Excavation Tools"
  item 278398 "Excavation Tools"
  item 279591 "Marek's Croc-Hunting Knife"
  item 2841 "Bronze Bar"
  quest 86585 "Banner of the Fallen"
  quest 86776 "Ingredients for the Forge"

guide a-08-loch-modan
title: Chapter 08: Loch Modan, Visit 2 (18-21)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 18-21
version: 16
next: a-09-menethil

step "TAKE TRAM Deeprun Tram from the Dwarven District to Ironforge (Stormwind City 64.5, 7.5)."
  label: book0358
  goto "Stormwind City" 64.5 7.5 radius=20 when game is classic
  goto "Stormwind City" 69.4 30.4 radius=20 when game is forever
  note: Circuit 1 | Stormwind, Ironforge and Thelsamar.

step "Ride the tram and leave the station in Ironforge."
  label: tram08
  enter "Ironforge"

step "ACCEPT [Find Bingles] from Gnoarn if not picked up earlier." when level >= 12 and quest 2039 is not completed and quest 2039 is not active
  label: cp02_2039_recovery
  goto "Ironforge" 69.2 50.6 radius=20 optional
  accept 2039
  note: Recover this quest while already passing through Tinker Town before flying to Thelsamar.

step "Meet High Tinker Mekkatorque in Tinker Town as you leave the tram." when game is forever and quest 93963 is active and quest 93963 is not complete
  label: a08_mekkatorque
  goto "Ironforge" 69.03 49.09 radius=20 optional
  complete 93963 objective=2
  > Speak with High Tinker Mekkatorque.

step "Meet King Magni Bronzebeard in the High Seat." when game is forever and quest 93963 is active and quest 93963 is not complete
  label: a08_magni
  goto "Ironforge" 39.38 55.86 radius=20 optional
  complete 93963 objective=3
  > Speak with King Magni Bronzebeard.

step "TAKE FP Gryth Thurden in Ironforge if not yet known." when taxi "Ironforge" is not known
  label: cp04_ironforge_fp
  goto "Ironforge" 55.5 47.7 radius=20 optional
  taxi "Ironforge"

step "FLY Ironforge  to  Thelsamar (Gryth Thurden) (Ironforge 55.5, 47.7)." when taxi "Thelsamar" is known
  label: book0359
  note: Train in Ironforge now if needed.
  goto "Ironforge" 55.5 47.7 radius=20
  fly "Thelsamar"

step "Travel by road from Ironforge through Dun Morogh to Loch Modan if Thelsamar is not yet unlocked." when taxi "Thelsamar" is not known
  label: cp04_walk_loch
  enter "Loch Modan"
  note: Leave Ironforge by its main gate, follow the roads east through Dun Morogh, then enter Loch Modan through South Gate Pass. Stay on the road.

step "TAKE FP Thorgrum Borrelson in Thelsamar." when taxi "Thelsamar" is not known
  label: cp04_thelsamar_fp
  goto "Loch Modan" 33.9 51.0 radius=20 optional
  taxi "Thelsamar"

step "SET HEARTH Re-bind at Innkeeper Hearthstove if your hearth is elsewhere (35.5, 48.4)."
  label: book0360
  goto "Loch Modan" 35.5 48.4 radius=20
  hearth set="Thelsamar"
  note: SKIP [Ingredients for the Forge]: crafting quest; use the profession guide.

step "ACCEPT [Ironband's Excavation] from Jern Hornhelm." when quest 436 is not completed and quest 436 is not active
  label: book0361
  goto "Loch Modan" 37.2 47.4 radius=20 optional
  accept 436

step "ACCEPT [In Defense of the King's Lands] from Mountaineer Cobbleflint at the southern guard tower." when (quest 224 is not completed and quest 224 is not active)
  label: cp04_recover_cp09_classic_book0180
  goto "Loch Modan" 22.1 73.1 radius=20 optional
  note: At the southern guard tower in Valley of Kings.
  accept 224

step "ACCEPT [The Trogg Threat] from Captain Rugelfuss." when (quest 267 is not completed and quest 267 is not active)
  label: cp04_recover_cp09_classic_book0181
  goto "Loch Modan" 23.2 73.7 radius=20 optional
  accept 267

step "Follow the path into Stonesplinter Valley." when ((quest 224 is active and quest 224 is not complete) or (quest 267 is active and quest 267 is not complete))
  label: cp04_recover_cp09_classic_spf04_trogg_entry
  goto "Loch Modan" 30.57 69.69 radius=20

step "Complete [In Defense of the King's Lands] and [The Trogg Threat]." when ((quest 224 is active and quest 224 is not complete) or (quest 267 is active and quest 267 is not complete))
  label: cp04_recover_cp09_classic_grouped_book0182
  goto "Loch Modan" 32.5 74.8 radius=20 optional
  complete 224 objective=1 when quest 224 is active
  > KILL 10 Stonesplinter Trogg.
  complete 224 objective=2 when quest 224 is active
  > KILL 10 Stonesplinter Scout.
  complete 267 when quest 267 is active
  > LOOT 8 Trogg Stone Tooth from Stonesplinter troggs. Continue killing until all 8 drop.

step "Return to the path out of Stonesplinter Valley." when ((quest 224 is active and quest 224 is complete) or (quest 267 is active and quest 267 is complete))
  label: cp04_recover_cp09_classic_spf04_trogg_exit
  goto "Loch Modan" 30.57 69.69 radius=20

step "TURN IN [In Defense of the King's Lands] to Mountaineer Cobbleflint." when (quest 224 is active and quest 224 is complete)
  label: cp04_recover_cp09_classic_book0185
  goto "Loch Modan" 22.1 73.1 radius=20 optional
  turnin 224

step "TURN IN [The Trogg Threat] to Captain Rugelfuss." when (quest 267 is active and quest 267 is complete)
  label: cp04_recover_cp09_classic_book0186
  goto "Loch Modan" 23.2 73.7 radius=20 optional
  turnin 267

step "ACCEPT [In Defense of the King's Lands] from Mountaineer Gravelgaw." when (quest 237 is not completed and quest 237 is not active) and quest 224 is completed
  label: book0398
  goto "Loch Modan" 23.5 76.4 radius=20 optional
  note: Accept before the excavation and island circuit to stack Skullthumpers and Seers with Bingles supplies; turn in at the tower on the later south loop.
  accept 237

step "TURN IN [Ironband's Excavation] to Magmar Fellhew." when quest 436 is active
  label: book0363
  goto "Loch Modan" 64.9 66.7 radius=20 optional
  turnin 436

step "ACCEPT [Gathering Idols] from Magmar Fellhew." when quest 297 is not completed and quest 297 is not active
  label: book0364
  goto "Loch Modan" 64.9 66.7 radius=20 optional
  accept 297

step "ACCEPT [Excavation Progress Report] from Prospector Ironband." when quest 298 is not completed and quest 298 is not active
  label: book0362
  goto "Loch Modan" 65.9 65.6 radius=20 optional
  note: Circuit 2 | Excavation and Farstrider Lodge.
  accept 298

step "LOOT the quest-starting Excavation Tools pickaxe from the scaffolding or nearby tool piles." when game is forever and level >= 13 and quest 86613 is not active and quest 86613 is not completed and item 278049 < 1
  label: cp04_excav_starter
  goto "Loch Modan" 67.4 66.6 radius=20 optional
  collect 278049 count=1
  note: Climb the ramp to the upper scaffolding above Prospector Ironband. Other piles are scattered throughout the dig, including around (70.3,63.5).

step "USE the Excavation Tools item in your bags to ACCEPT [Excavation Tools]." when game is forever and level >= 13 and quest 86613 is not completed and quest 86613 is not active and item 278049 >= 1
  label: foreverExcavToolsAccept
  use 278049
  accept 86613
  note: Look for the pickaxe on the upper scaffolding above Prospector Ironband; use the ramp to reach it. Other tool piles exist around the dig site, including (70.3, 63.5). Loot the quest-starting item 278049 and use it.

step "KILL Stonesplinter Geomancer / Stonesplinter Digger / Berserk Trogg around (70.1, 64.2) until you have 8 Carved Stone Idol for [Gathering Idols]." when (quest 297 is active) or (game is forever and quest 86613 is active)
  label: book0365
  goto "Loch Modan" 70.1 64.2 radius=20 optional when quest 297 is active
  complete 297 when quest 297 is active
  goto "Loch Modan" 69.5 66.4 radius=20 optional when game is forever and quest 86613 is active
  goto "Loch Modan" 70.3 63.5 radius=20 optional when game is forever and quest 86613 is active
  collect 278398 count=6 for=86613 when game is forever and quest 86613 is active
  > CLICK the mining hammers on the ground until you have 6 Excavation Tools.

step "TURN IN [Gathering Idols] to Magmar Fellhew." when (quest 297 is active) and quest 297 is complete
  label: book0366
  goto "Loch Modan" 64.9 66.7 radius=20 optional
  turnin 297

step "TURN IN [Excavation Tools] to Prospector Ironband." when game is forever and quest 86613 is active and quest 86613 is complete
  label: foreverExcavToolsTurn
  goto "Loch Modan" 65.9 65.6 radius=20 optional
  turnin 86613

step "TURN IN [Find Bingles] to Bingles Blastenheimer." when quest 2039 is active
  label: book0377
  goto "Loch Modan" 63.6 47.9 radius=20 optional
  note: Circuit 2 | Bingles, islands and the dam before the lodge.
  turnin 2039

step "ACCEPT [Bingles' Missing Supplies] from Bingles Blastenheimer." when quest 2038 is not completed and quest 2038 is not active
  label: book0378
  goto "Loch Modan" 63.6 47.9 radius=20 optional
  accept 2038

step "LOOT 1 Bingles' Wrench from Bingles's Toolbucket around (48.7, 30.1) for [Bingles' Missing Supplies]." when quest 2038 is active and item 7343 < 1
  label: book0379
  goto "Loch Modan" 48.7 30.1 radius=20 optional
  collect 7343 count=1 for=2038
  note: While collecting Bingles' supplies, kill Skullthumpers and Seers for the already active In Defense of the King's Lands.

step "LOOT 1 Bingles' Screwdriver from Bingles's Toolbucket around (48.4, 20.5) for [Bingles' Missing Supplies]." when quest 2038 is active and item 7345 < 1
  label: book0382
  goto "Loch Modan" 48.4 20.5 radius=20 optional
  collect 7345 count=1 for=2038

step "LOOT 1 Bingles' Hammer from Bingles's Toolbucket around (51.8, 24.1) for [Bingles' Missing Supplies]." when quest 2038 is active and item 7346 < 1
  label: book0380
  goto "Loch Modan" 51.8 24.1 radius=20 optional
  collect 7346 count=1 for=2038

step "LOOT 1 Bingles' Blastencapper from Bingles's Blastencapper around (54.2, 26.6) for [Bingles' Missing Supplies]." when quest 2038 is active and item 7376 < 1
  label: book0381
  goto "Loch Modan" 54.2 26.6 radius=20 optional
  collect 7376 count=1 for=2038

step "ACCEPT [A Dark Threat Looms] from Chief Engineer Hinderweir VII." when quest 250 is not completed and quest 250 is not active
  label: book0383
  goto "Loch Modan" 46.0 13.6 radius=20 optional
  accept 250
  note: Reach the top of the dam using the ramp at its west end.

step "TURN IN [A Dark Threat Looms] at Suspicious Barrel." when quest 250 is active
  label: book0384
  goto "Loch Modan" 56.1 13.2 radius=20 optional
  turnin 250
  note: Walk east along the dam, descend the eastern ramp, then head west along its land-side foot to the barrel.

step "ACCEPT [A Dark Threat Looms] from Suspicious Barrel." when (quest 199 is not completed and quest 199 is not active) and quest 250 is completed
  label: book0385
  goto "Loch Modan" 56.1 13.2 radius=20 optional
  accept 199

step "TURN IN [A Dark Threat Looms] to Chief Engineer Hinderweir VII." when quest 199 is active
  label: book0386
  goto "Loch Modan" 46.0 13.6 radius=20 optional
  turnin 199

step "ACCEPT [A Dark Threat Looms] from Chief Engineer Hinderweir VII. Carry to Ashlan Stonesmirk at Dun Modr (Wetlands chapter)." when (quest 161 is not completed and quest 161 is not active) and quest 199 is completed
  label: book0387
  goto "Loch Modan" 46.0 13.6 radius=20 optional
  accept 161

step "TURN IN [Bingles' Missing Supplies] to Bingles Blastenheimer." when quest 2038 is active and quest 2038 is complete
  label: book0388
  goto "Loch Modan" 63.6 47.9 radius=20 optional
  turnin 2038

step "ACCEPT [Twisting the Knife] from Marek Ironheart." when game is forever and level >= 12 and quest 86758 is not completed and quest 86758 is not active
  label: forever86758accept
  goto "Loch Modan" 81.8 61.7 radius=20 optional
  accept 86758

step "ACCEPT [Crocolisk Hunting] from Marek Ironheart." when quest 385 is not completed and quest 385 is not active
  label: book0367
  goto "Loch Modan" 81.8 61.7 radius=20 optional
  accept 385

step "ACCEPT [A Hunter's Boast] from Daryl the Youngling." when quest 257 is not completed and quest 257 is not active
  label: book0368
  goto "Loch Modan" 83.5 65.5 radius=20 optional
  note: Complete this timed hunt and turn it in before starting the next timed hunt or the crocolisk circuit.
  accept 257

step "KILL 6 Mountain Buzzard around (77.4, 59.9) for [A Hunter's Boast]." when quest 257 is active
  label: book0369
  goto "Loch Modan" 77.4 59.9 radius=20 optional
  complete 257

step "TURN IN [A Hunter's Boast] to Daryl the Youngling." when (quest 257 is active) and quest 257 is complete
  label: book0370
  goto "Loch Modan" 83.5 65.5 radius=20 optional
  turnin 257

step "ACCEPT [A Hunter's Challenge] from Daryl the Youngling. Timed (12 min)  -  run straight to the boars north-west of the lodge." when (quest 258 is not completed and quest 258 is not active) and quest 257 is completed
  label: book0371
  goto "Loch Modan" 83.5 65.5 radius=20 optional
  accept 258

step "KILL 5 Elder Mountain Boar around (64.1, 38.6) for [A Hunter's Challenge]." when quest 258 is active
  label: book0372
  goto "Loch Modan" 64.1 38.6 radius=20 optional
  complete 258

step "TURN IN [A Hunter's Challenge] to Daryl the Youngling." when (quest 258 is active) and quest 258 is complete
  label: book0373
  goto "Loch Modan" 83.5 65.5 radius=20 optional
  turnin 258
  note: SKIP [Vyrin's Revenge] if Vyrin Swiftwind offers it. It is a group quest for Ol' Sooty.

step "Complete Crocolisk Hunting" when (quest 385 is active)
  label: grouped_book0374
  goto "Loch Modan" 55.6 54.4 radius=20 optional when quest 385 is active
  complete 385 objective=1 when quest 385 is active
  complete 385 objective=2 when quest 385 is active
  note: KILL Loch Crocolisk until you have 5 Crocolisk Meat; KILL Loch Crocolisk if needed until you have 6 Crocolisk Skin. Hunt both meat and skins together; the southernmost island is another good crocolisk location. In Forever, kill Daggerfang along the nearby shore for Twisting the Knife.

step "COMPLETE [Twisting the Knife]: kill Daggerfang and loot Marek's Croc-Hunting Knife." when game is forever and level >= 12 and quest 86758 is active
  label: forever86758objective
  goto "Loch Modan" 63.0 47.5 radius=20 optional
  goto "Loch Modan" 62.9 52.0 radius=20 optional
  note: Look for Daggerfang along the eastern shore near Bingles while hunting crocolisks; the spawn can move. Keep searching until the knife drops.
  collect 279591 count=1 for=86758

step "ACCEPT [Silver of the Waves] from Discarded Fishing Toolbox" when game is forever and level >= 13 and quest 86614 is not completed and quest 86614 is not active
  label: spf86614_accept
  optional
  goto "Loch Modan" 50.6 53.3 radius=20 optional
  accept 86614
  note: Check the quest marker and sunken boats on the lake bed while here. Known locations: (50.6,53.3), (48.9,54.2), (45.7,43.3), (48.0,39.7). If not available, check the others when safe; this pickup remains nonblocking because the spawn moves. The hair clip is provided on acceptance.

step "TURN IN [Twisting the Knife] to Marek Ironheart." when game is forever and level >= 12 and quest 86758 is active and quest 86758 is complete
  label: forever86758turnin
  goto "Loch Modan" 81.8 61.7 radius=20 optional
  turnin 86758

step "TURN IN [Crocolisk Hunting] to Marek Ironheart." when (quest 385 is active) and quest 385 is complete
  label: book0376
  goto "Loch Modan" 81.8 61.7 radius=20 optional
  turnin 385
  note: After these hand-ins, return toward Thelsamar around the south end of the loch.

step "Recover [Silver of the Waves] from Discarded Fishing Toolbox on the return to Thelsamar" when game is forever and level >= 13 and quest 86614 is not completed and quest 86614 is not active
  label: cp04_silver_retry
  optional
  goto "Loch Modan" 45.7 43.3 radius=20 optional
  accept 86614
  note: Check the quest marker and sunken boats on the lake bed while here. Known locations: (50.6,53.3), (48.9,54.2), (45.7,43.3), (48.0,39.7). If not available, check the others when safe; this pickup remains nonblocking because the spawn moves. The hair clip is provided on acceptance.

step "TURN IN [Silver of the Waves] to Khara Deepwater" when game is forever and quest 86614 is active and quest 86614 is complete
  label: spf86614_turnin
  goto "Loch Modan" 39.4 39.3 radius=20 optional
  turnin 86614
  note: Khara may be at the nearby dock around (40.2,39.4); check the quest marker.

step "TURN IN [Excavation Progress Report] to Jern Hornhelm." when quest 298 is active
  label: book0389
  goto "Loch Modan" 37.2 47.4 radius=20 optional
  turnin 298

step "ACCEPT [Report to Ironforge] from Jern Hornhelm." when (quest 301 is not completed and quest 301 is not active) and quest 298 is completed
  label: book0390
  goto "Loch Modan" 37.2 47.4 radius=20 optional
  accept 301

step "Fly from Thelsamar to Ironforge for Prospector Stormpike." when zone is "Loch Modan" and (quest 301 is active or (quest 301 is completed and quest 302 is not active and quest 302 is not completed))
  label: book0391
  goto "Loch Modan" 33.9 51.0 radius=20 optional
  note: Circuit 4 | Ironforge report and optional training.
  fly "Ironforge"

step "Arrive in Ironforge for the Hall of Explorers." when (quest 301 is active or (quest 301 is completed and quest 302 is not active and quest 302 is not completed))
  label: spf08_report_arrival
  enter "Ironforge"

step "TURN IN [Report to Ironforge] to Prospector Stormpike." when quest 301 is active
  label: book0392
  goto "Ironforge" 74.6 11.7 radius=20 optional
  turnin 301

step "ACCEPT [Powder to Ironband] from Prospector Stormpike." when (quest 302 is not completed and quest 302 is not active) and quest 301 is completed
  label: book0393
  goto "Ironforge" 74.6 11.7 radius=20 optional
  accept 302

step "Meet High Tinker Mekkatorque in Tinker Town." when game is forever and zone is "Ironforge" and quest 93963 is active and quest 93963 is not complete
  label: spf08_revisit_mekkatorque
  goto "Ironforge" 69.03 49.09 radius=20 optional
  complete 93963 objective=2
  > Speak with High Tinker Mekkatorque.
  note: If this audience is already credited in your quest log, skip this step. Do not repeat the visit just because another audience remains.

step "Meet King Magni Bronzebeard in the High Seat." when game is forever and zone is "Ironforge" and quest 93963 is active and quest 93963 is not complete
  label: spf08_revisit_magni
  goto "Ironforge" 39.38 55.86 radius=20 optional
  complete 93963 objective=3
  > Speak with King Magni Bronzebeard.
  note: If this audience is already credited in your quest log, skip this step. Do not repeat the visit just because another audience remains.

step "Fly from Ironforge back to Thelsamar." when zone is "Ironforge"
  label: book0395
  goto "Ironforge" 55.5 47.7 radius=20 optional
  fly "Thelsamar"

step "TURN IN [Powder to Ironband] to Jern Hornhelm." when quest 302 is active
  label: book0396
  goto "Loch Modan" 37.2 47.4 radius=20 optional
  turnin 302

step "ACCEPT [Resupplying the Excavation] from Jern Hornhelm." when (quest 273 is not completed and quest 273 is not active) and quest 302 is completed
  label: book0397
  goto "Loch Modan" 37.2 47.4 radius=20 optional
  accept 273

step "Complete In Defense of the King's Lands" when (quest 237 is active) and quest 237 is not complete
  label: grouped_book0399
  goto "Loch Modan" 32.6 84.9 radius=20 optional when quest 237 is active
  complete 237 objective=1 when quest 237 is active
  > KILL 10 Stonesplinter Skullthumper.
  complete 237 objective=2 when quest 237 is active
  > KILL 10 Stonesplinter Seer.
  note: Southern guard towers: finish any remaining Skullthumpers and Seers here before the next two quests.

step "ACCEPT [Banner of the Fallen] from Mountaineer Ylva in the Stonesplinter cave." when game is forever and level >= 10 and quest 86585 is not active and quest 86585 is not completed
  label: get86585
  goto "Loch Modan" 31.8 86.25 radius=20 optional
  accept 86585

step "Plant the supplied banner north of Ylva. Defeat the waves, then Headsplitter." when game is forever and quest 86585 is active and quest 86585 is not complete
  label: banner08
  goto "Loch Modan" 31.3 85.3 radius=20 optional
  use 253247
  complete 86585
  note: Raise the banner north of Ylva, away from the Badlands pass. Watch both approaches; elite Stonevault Cave Hunters patrol south of Ylva. Pull Headsplitter north, away from the pass. If the event fails, let the banner reset.

step "Retrace the tunnel toward the valley." when game is forever and quest 86585 is active and quest 86585 is complete
  label: valley08
  goto "Loch Modan" 32.6 84.9 radius=20

step "TURN IN [Banner of the Fallen] to Captain Rugelfuss." when game is forever and quest 86585 is active and quest 86585 is complete
  label: give86585
  goto "Loch Modan" 23.2 73.8 radius=20 optional
  turnin 86585
  note: Enter the bunker through its southeast door near 23.5, 75.6.

step "TURN IN [In Defense of the King's Lands] to Mountaineer Gravelgaw." when (quest 237 is active) and quest 237 is complete
  label: book0401
  goto "Loch Modan" 23.5 76.4 radius=20 optional
  turnin 237

step "ACCEPT [In Defense of the King's Lands] from Mountaineer Wallbang." when (quest 263 is not completed and quest 263 is not active) and quest 237 is completed
  label: book0402
  goto "Loch Modan" 23.5 74.5 radius=20 optional
  accept 263

step "Complete In Defense of the King's Lands" when (quest 263 is active) and quest 263 is not complete
  label: grouped_book0403
  goto "Loch Modan" 35.9 91.8 radius=20 optional when quest 263 is active
  complete 263 objective=1 when quest 263 is active
  > KILL 10 Stonesplinter Shaman.
  complete 263 objective=2 when quest 263 is active
  > KILL 10 Stonesplinter Bonesnapper.

step "TURN IN [In Defense of the King's Lands] to Mountaineer Wallbang." when (quest 263 is active) and quest 263 is complete
  label: book0405
  goto "Loch Modan" 23.5 74.5 radius=20 optional
  turnin 263

step "ACCEPT [In Defense of the King's Lands] from Captain Rugelfuss." when (quest 217 is not completed and quest 217 is not active) and quest 263 is completed
  label: book0406
  goto "Loch Modan" 23.2 73.7 radius=20 optional
  accept 217

step "Complete In Defense of the King's Lands" when (quest 217 is active) and quest 217 is not complete
  label: grouped_book0407
  goto "Loch Modan" 34.8 90.5 radius=20 optional when quest 217 is active
  complete 217 objective=1 when quest 217 is active
  > KILL 1 Grawmug.
  goto "Loch Modan" 34.7 90.8 radius=20 optional when quest 217 is active
  complete 217 objective=2 when quest 217 is active
  > KILL 1 Gnasher.
  goto "Loch Modan" 34.6 90.6 radius=20 optional when quest 217 is active
  complete 217 objective=3 when quest 217 is active
  > KILL 1 Brawler.

step "TURN IN [In Defense of the King's Lands] to Captain Rugelfuss." when (quest 217 is active) and quest 217 is complete
  label: book0410
  goto "Loch Modan" 23.2 73.7 radius=20 optional
  turnin 217

step "Find Huldar, Miran and Saean at the supply cart on the south road." when quest 273 is active and quest 273 is not complete
  label: a08_find_caravan
  goto "Loch Modan" 52.2 69.3 radius=20 optional
  complete 273 objective=1
  note: Be ready for the ambush as you approach. The tracked objective is finding the porters, not a separate kill count.

step "TURN IN [Resupplying the Excavation] to Huldar." when quest 273 is active and quest 273 is complete
  label: book0411
  goto "Loch Modan" 52.2 69.3 radius=20 optional
  turnin 273

step "ACCEPT [After the Ambush] from Huldar." when (quest 454 is not completed and quest 454 is not active) and quest 273 is completed
  label: book0412
  goto "Loch Modan" 52.2 69.3 radius=20 optional
  accept 454

step "TURN IN [After the Ambush] to Miran." when quest 454 is active
  label: book0413
  goto "Loch Modan" 52.2 69.4 radius=20 optional
  turnin 454

step "OPTIONAL: ACCEPT [Protecting the Shipment] from Miran at the cart." when (quest 309 is not completed and quest 309 is not active) and quest 454 is completed
  label: book0414
  optional
  goto "Loch Modan" 52.2 69.4 radius=20 optional
  accept 309
  note: Short escort toward the excavation; skip if the escort is unsafe or unavailable.

step "OPTIONAL: Stay with Miran, fight off the ambush and follow the cart to the excavation." when quest 309 is active and quest 309 is not complete
  label: do309
  optional
  complete 309

step "TURN IN [Protecting the Shipment] to Prospector Ironband." when quest 309 is active and quest 309 is complete
  label: book0415
  goto "Loch Modan" 65.9 65.6 radius=20 optional
  turnin 309

step "Return to Thelsamar from the excavation." when zone is "Loch Modan" and subzone in ("Ironband's Excavation Site", "Grizzlepaw Ridge")
  label: spf10_loch_dig_start
  enter "Loch Modan"

step "Follow the supply route west around the south end of the loch to Thelsamar." when zone is "Loch Modan"
  label: spf10_loch_dig
  requires: spf10_loch_dig_start
  waypoint "Loch Modan" 64.12 65.23 radius=20
  waypoint "Loch Modan" 55.36 66.59 radius=20
  waypoint "Loch Modan" 46.90 64.78 radius=20
  waypoint "Loch Modan" 44.49 62.06 radius=20
  waypoint "Loch Modan" 44.18 61.16 radius=20
  waypoint "Loch Modan" 37.84 52.10 radius=20
  waypoint "Loch Modan" 36.33 49.83 radius=20
  goto "Loch Modan" 35.5 48.4 radius=45
  note: If your hearthstone is ready and bound to Thelsamar, use it at any point.

step "Return to Thelsamar from the Valley of Kings." when zone is "Loch Modan" and subzone is "Valley of Kings"
  label: spf10_loch_valley_start
  enter "Loch Modan"

step "Leave the Valley of Kings and take the northbound route into Thelsamar." when zone is "Loch Modan"
  label: spf10_loch_valley
  requires: spf10_loch_valley_start
  waypoint "Loch Modan" 22.43 73.84 radius=20
  waypoint "Loch Modan" 22.73 73.39 radius=20
  waypoint "Loch Modan" 23.04 70.67 radius=20
  waypoint "Loch Modan" 26.06 66.14 radius=20
  waypoint "Loch Modan" 27.27 65.69 radius=20
  waypoint "Loch Modan" 28.47 63.87 radius=20
  waypoint "Loch Modan" 28.78 62.51 radius=20
  waypoint "Loch Modan" 29.68 59.80 radius=20
  waypoint "Loch Modan" 35.42 50.28 radius=20
  goto "Loch Modan" 35.5 48.4 radius=45
  note: If your hearthstone is ready and bound to Thelsamar, use it at any point.

step "Return to the inn in Thelsamar for Chapter 09."
  label: book0416
  goto "Loch Modan" 35.5 48.4 radius=45
  note: Hearth if bound to Thelsamar and ready. Otherwise take the road back to town.
]])
