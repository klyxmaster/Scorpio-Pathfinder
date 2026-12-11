ScorpioPathfinder.LoadBundled([[
format 2
names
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
version: 8
next: a-09-menethil

step "TAKE TRAM Deeprun Tram from the Dwarven District to Ironforge (Stormwind City 64.5, 7.5)."
  label: book0358
  goto "Stormwind City" 64.5 7.5 radius=20 when game is classic
  goto "Stormwind City" 69.4 30.4 radius=20 when game is forever
  note: Circuit 1 | Stormwind, Ironforge and Thelsamar.

step "Ride the tram and leave the station in Ironforge."
  label: tram08
  enter "Ironforge"

step "FLY Ironforge  to  Thelsamar (Gryth Thurden) (Ironforge 55.5, 47.7)."
  label: book0359
  goto "Ironforge" 55.5 47.7 radius=20
  fly "Thelsamar"

step "SET HEARTH Re-bind at Innkeeper Hearthstove if your hearth is elsewhere (35.5, 48.4)."
  label: book0360
  goto "Loch Modan" 35.5 48.4 radius=20
  hearth set="Thelsamar"
  note: SKIP [Ingredients for the Forge] without 10 Bronze Bars. No crafting detour.

step "ACCEPT [Ingredients for the Forge] from Morhan Coppertongue." when game is forever and level >= 15 and quest 86776 is not active and quest 86776 is not completed and item 2841 >= 10
  label: get86776
  goto "Loch Modan" 34.0 46.5 radius=20 optional
  accept 86776

step "TURN IN [Ingredients for the Forge] to Morhan Coppertongue." when game is forever and quest 86776 is active and quest 86776 is complete
  label: give86776
  goto "Loch Modan" 34.0 46.5 radius=20 optional
  turnin 86776

step "ACCEPT [Ironband's Excavation] from Jern Hornhelm." when quest 436 is not completed and quest 436 is not active
  label: book0361
  goto "Loch Modan" 37.2 47.4 radius=20 optional
  accept 436

step "ACCEPT [In Defense of the King's Lands] from Mountaineer Gravelgaw." when (quest 237 is not completed and quest 237 is not active) and quest 224 is completed
  label: book0398
  goto "Loch Modan" 23.5 76.4 radius=20 optional
  note: Accept before the excavation and island circuit to stack Skullthumpers and Seers with Bingles supplies; turn in at the tower on the later south loop.
  accept 237

step "ACCEPT [Excavation Progress Report] from Prospector Ironband." when quest 298 is not completed and quest 298 is not active
  label: book0362
  goto "Loch Modan" 65.9 65.6 radius=20 optional
  note: Circuit 2 | Excavation and Farstrider Lodge.
  accept 298

step "TURN IN [Ironband's Excavation] to Magmar Fellhew." when quest 436 is active
  label: book0363
  goto "Loch Modan" 64.9 66.7 radius=20 optional
  turnin 436

step "ACCEPT [Gathering Idols] from Magmar Fellhew." when quest 297 is not completed and quest 297 is not active
  label: book0364
  goto "Loch Modan" 64.9 66.7 radius=20 optional
  accept 297

step "ACCEPT [Excavation Tools] by clicking the mining hammers at the excavation." when game is forever and quest 86613 is not completed and quest 86613 is not active
  label: foreverExcavToolsAccept
  goto "Loch Modan" 70.3 63.5 radius=20 optional
  accept 86613
  note: The quest starts from the Excavation Tools (mining hammers) lying in the dig site east of Magmar Fellhew. Clicking them also counts toward the 6 tools.

step "KILL Stonesplinter Geomancer / Stonesplinter Digger / Berserk Trogg around (70.1, 64.2) until you have 8 Carved Stone Idol for [Gathering Idols]." when (quest 297 is active) or (game is forever and quest 86613 is active)
  label: book0365
  goto "Loch Modan" 70.1 64.2 radius=20 optional when quest 297 is active
  complete 297 when quest 297 is active
  goto "Loch Modan" 69.5 66.4 radius=20 optional when game is forever and quest 86613 is active
  goto "Loch Modan" 70.3 63.5 radius=20 optional when game is forever and quest 86613 is active
  collect 278049 count=6 for=86613 when game is forever and quest 86613 is active
  > CLICK the mining hammers on the ground until you have 6 Excavation Tools.

step "TURN IN [Gathering Idols] to Magmar Fellhew." when (quest 297 is active) and quest 297 is complete
  label: book0366
  goto "Loch Modan" 64.9 66.7 radius=20 optional
  turnin 297

step "TURN IN [Excavation Tools] to Prospector Ironband." when game is forever and quest 86613 is active and quest 86613 is complete
  label: foreverExcavToolsTurn
  goto "Loch Modan" 65.9 65.6 radius=20 optional
  turnin 86613

step "ACCEPT [Crocolisk Hunting] from Marek Ironheart." when quest 385 is not completed and quest 385 is not active
  label: book0367
  goto "Loch Modan" 81.8 61.7 radius=20 optional
  accept 385

step "ACCEPT [Twisting the Knife] from Marek Ironheart." when game is forever and level >= 12 and quest 86758 is not completed and quest 86758 is not active
  label: forever86758accept
  goto "Loch Modan" 81.8 61.7 radius=20 optional
  accept 86758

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

step "Complete Crocolisk Hunting" when (quest 385 is active)
  label: grouped_book0374
  goto "Loch Modan" 55.6 54.4 radius=20 optional when quest 385 is active
  complete 385 objective=1 when quest 385 is active
  complete 385 objective=2 when quest 385 is active
  note: KILL Loch Crocolisk until you have 5 Crocolisk Meat; KILL Loch Crocolisk if needed until you have 6 Crocolisk Skin.
  note: Hunt both meat and skins together; the southernmost island is another good crocolisk location. In Forever, kill Daggerfang along the nearby shore for Twisting the Knife.

step "COMPLETE [Twisting the Knife]: kill Daggerfang and loot Marek's Croc-Hunting Knife." when game is forever and level >= 12 and quest 86758 is active
  label: forever86758objective
  goto "Loch Modan" 63.0 47.5 radius=20 optional
  goto "Loch Modan" 62.9 52.0 radius=20 optional
  note: Look for Daggerfang along the eastern shore near Bingles while hunting crocolisks; the spawn can move. Keep searching until the knife drops.
  collect 279591 count=1 for=86758

step "ACCEPT [Silver of the Waves] from Discarded Fishing Toolbox" when game is forever and quest 86614 is not completed and quest 86614 is not active
  label: spf86614_accept
  optional
  goto "Loch Modan" 45.7 43.28 radius=20 optional
  accept 86614
  note: Look underwater for the metal toolbox; alternate locations (48.0, 39.7), (48.8, 54.5), (50.6, 53.4).

step "TURN IN [Crocolisk Hunting] to Marek Ironheart." when (quest 385 is active) and quest 385 is complete
  label: book0376
  goto "Loch Modan" 81.8 61.7 radius=20 optional
  turnin 385

step "TURN IN [Twisting the Knife] to Marek Ironheart." when game is forever and level >= 12 and quest 86758 is active and quest 86758 is complete
  label: forever86758turnin
  goto "Loch Modan" 81.8 61.7 radius=20 optional
  turnin 86758

step "TURN IN [Find Bingles] to Bingles Blastenheimer." when quest 2039 is active
  label: book0377
  goto "Loch Modan" 63.6 47.9 radius=20 optional
  note: Circuit 3 | Bingles, islands and the dam.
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

step "LOOT 1 Bingles' Hammer from Bingles's Toolbucket around (51.8, 24.1) for [Bingles' Missing Supplies]." when quest 2038 is active and item 7346 < 1
  label: book0380
  goto "Loch Modan" 51.8 24.1 radius=20 optional
  collect 7346 count=1 for=2038

step "LOOT 1 Bingles' Blastencapper from Bingles's Blastencapper around (54.2, 26.6) for [Bingles' Missing Supplies]." when quest 2038 is active and item 7376 < 1
  label: book0381
  goto "Loch Modan" 54.2 26.6 radius=20 optional
  collect 7376 count=1 for=2038

step "LOOT 1 Bingles' Screwdriver from Bingles's Toolbucket around (48.4, 20.5) for [Bingles' Missing Supplies]." when quest 2038 is active and item 7345 < 1
  label: book0382
  goto "Loch Modan" 48.4 20.5 radius=20 optional
  collect 7345 count=1 for=2038

step "ACCEPT [A Dark Threat Looms] from Chief Engineer Hinderweir VII." when quest 250 is not completed and quest 250 is not active
  label: book0383
  goto "Loch Modan" 46.0 13.6 radius=20 optional
  accept 250

step "TURN IN [A Dark Threat Looms] at Suspicious Barrel." when quest 250 is active
  label: book0384
  goto "Loch Modan" 56.1 13.2 radius=20 optional
  turnin 250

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

step "TURN IN [Bingles' Missing Supplies] to Bingles Blastenheimer." when quest 2038 is active
  label: book0388
  goto "Loch Modan" 63.6 47.9 radius=20 optional
  turnin 2038

step "TURN IN [Excavation Progress Report] to Jern Hornhelm." when quest 298 is active
  label: book0389
  goto "Loch Modan" 37.2 47.4 radius=20 optional
  turnin 298

step "ACCEPT [Report to Ironforge] from Jern Hornhelm." when (quest 301 is not completed and quest 301 is not active) and quest 298 is completed
  label: book0390
  goto "Loch Modan" 37.2 47.4 radius=20 optional
  accept 301

step "TURN IN [Silver of the Waves] to Khara Deepwater" when game is forever and quest 86614 is active and quest 86614 is complete
  label: spf86614_turnin
  goto "Loch Modan" 39.47 39.21 radius=20 optional
  turnin 86614

step "FLY Thelsamar  to  Ironforge (33.9, 51.0)."
  label: book0391
  goto "Loch Modan" 33.9 51.0 radius=20 optional
  note: Circuit 4 | Ironforge report and optional training.
  fly "Ironforge"

step "TURN IN [Report to Ironforge] to Prospector Stormpike." when quest 301 is active
  label: book0392
  goto "Ironforge" 74.6 11.7 radius=20 optional
  turnin 301

step "ACCEPT [Powder to Ironband] from Prospector Stormpike." when (quest 302 is not completed and quest 302 is not active) and quest 301 is completed
  label: book0393
  goto "Ironforge" 74.6 11.7 radius=20 optional
  accept 302

step "FLY Ironforge  to  Thelsamar (Ironforge 55.5, 47.7)."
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

step "Complete In Defense of the King's Lands" when (quest 237 is active)
  label: grouped_book0399
  goto "Loch Modan" 32.6 84.9 radius=20 optional when quest 237 is active
  complete 237 objective=1 when quest 237 is active
  complete 237 objective=2 when quest 237 is active
  note: KILL remaining (up to 10) Stonesplinter Skullthumper; KILL remaining (up to 10) Stonesplinter Seer.
  note: Circuit 5 | Southern guard towers: finish any remaining Skullthumpers and Seers here before the next two quests.

step "ACCEPT [Banner of the Fallen] from Mountaineer Ylva in the Stonesplinter cave." when game is forever and level >= 10 and quest 86585 is not active and quest 86585 is not completed
  label: get86585
  goto "Loch Modan" 31.8 86.25 radius=20 optional
  accept 86585

step "Plant the supplied banner beside Ylva. Defeat the waves, then Headsplitter." when game is forever and quest 86585 is active and quest 86585 is not complete
  label: banner08
  goto "Loch Modan" 31.8 86.25 radius=20 optional
  use 253247
  complete 86585
  note: Clear the chamber first. Watch both tunnels. If the event fails, let the banner reset.

step "Retrace the tunnel toward the valley." when game is forever and quest 86585 is active and quest 86585 is complete
  label: valley08
  goto "Loch Modan" 32.6 84.9 radius=20

step "TURN IN [Banner of the Fallen] to Captain Rugelfuss." when game is forever and quest 86585 is active and quest 86585 is complete
  label: give86585
  goto "Loch Modan" 23.2 73.8 radius=20 optional
  turnin 86585

step "TURN IN [In Defense of the King's Lands] to Mountaineer Gravelgaw." when (quest 237 is active) and quest 237 is complete
  label: book0401
  goto "Loch Modan" 23.5 76.4 radius=20 optional
  turnin 237

step "ACCEPT [In Defense of the King's Lands] from Mountaineer Wallbang." when (quest 263 is not completed and quest 263 is not active) and quest 237 is completed
  label: book0402
  goto "Loch Modan" 23.5 74.5 radius=20 optional
  accept 263

step "Complete In Defense of the King's Lands" when (quest 263 is active)
  label: grouped_book0403
  goto "Loch Modan" 35.9 91.8 radius=20 optional when quest 263 is active
  complete 263 objective=1 when quest 263 is active
  complete 263 objective=2 when quest 263 is active
  note: KILL 10 Stonesplinter Shaman; KILL 10 Stonesplinter Bonesnapper.

step "TURN IN [In Defense of the King's Lands] to Mountaineer Wallbang." when (quest 263 is active) and quest 263 is complete
  label: book0405
  goto "Loch Modan" 23.5 74.5 radius=20 optional
  turnin 263

step "ACCEPT [In Defense of the King's Lands] from Captain Rugelfuss." when (quest 217 is not completed and quest 217 is not active) and quest 263 is completed
  label: book0406
  goto "Loch Modan" 23.2 73.7 radius=20 optional
  accept 217

step "Complete In Defense of the King's Lands" when (quest 217 is active)
  label: grouped_book0407
  goto "Loch Modan" 34.8 90.5 radius=20 optional when quest 217 is active
  complete 217 objective=1 when quest 217 is active
  complete 217 objective=2 when quest 217 is active
  complete 217 objective=3 when quest 217 is active
  note: KILL 1 Grawmug; KILL 1 Gnasher; KILL 1 Brawler.
  goto "Loch Modan" 34.7 90.8 radius=20 optional when quest 217 is active
  goto "Loch Modan" 34.6 90.6 radius=20 optional when quest 217 is active

step "TURN IN [In Defense of the King's Lands] to Captain Rugelfuss." when (quest 217 is active) and quest 217 is complete
  label: book0410
  goto "Loch Modan" 23.2 73.7 radius=20 optional
  turnin 217

step "TURN IN [Resupplying the Excavation] to Huldar." when quest 273 is active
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

step "ACCEPT [Protecting the Shipment] from Miran. Protect Miran and the shipment from the Dark Iron ambush, then follow her to the excavation." when (quest 309 is not completed and quest 309 is not active) and quest 454 is completed
  label: book0414
  goto "Loch Modan" 52.2 69.4 radius=20 optional
  accept 309

step "Stay with Miran, fight off the ambush and follow the cart to the excavation." when quest 309 is active and quest 309 is not complete
  label: do309
  complete 309

step "TURN IN [Protecting the Shipment] to Prospector Ironband." when quest 309 is active
  label: book0415
  goto "Loch Modan" 65.9 65.6 radius=20 optional
  turnin 309

step "HEARTH Hearth to Thelsamar. [IF READY]"
  label: book0416
  note: If the hearthstone is on cooldown, follow the road back to Thelsamar before starting Chapter 09.
  optional
  hearth
]])
