ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 79974 "Wet Job"
  quest 79975 "Eagle's Fist"
  quest 98221 "From the Ashes"
  quest 464 "War Banners"
  quest 473 "Report to Captain Stoutfist"
  item 2594 "Flagon of Dwarven Honeymead"
  quest 290 "Lifting the Curse"
  quest 289 "The Cursed Crew"
  quest 288 "The Third Fleet"
  quest 95737 "Seeking Caitlin"
  zone 1432 "Loch Modan"
  quest 468 "Report to Mountaineer Rockgar"
  quest 455 "The Algaz Gauntlet"
  quest 98824 "Prehistoric Prism"
  quest 95810 "Lost Relic Carry"
  quest 98209 "Bloom of the Heavens"
  quest 98072 "Crocs of the Sky"
  quest 98461 "Unrequited Love"
  quest 286 "Return the Statuette"
  quest 274 "A Dark Threat Looms"
  quest 161 "A Dark Threat Looms"
  quest 469 "Daily Delivery"
  quest 295 "Ormer's Revenge"
  quest 294 "Ormer's Revenge"
  quest 306 "In Search of the Excavation Team"
  quest 305 "In Search of the Excavation Team"
  quest 943 "The Absent Minded Prospector"
  quest 942 "The Absent Minded Prospector"
  quest 98208 "Bloom of the Heavens"
  quest 98245 "Razormaw Needling"
  quest 98246 "Trying Times"
  zone 1437 "Wetlands"
  quest 275 "Blisters on The Land"
  quest 276 "Tramping Paws"
  quest 277 "Fire Taboo"
  quest 279 "Claws from the Deep"
  quest 281 "Reclaiming Goods"
  quest 284 "The Search Continues"
  quest 285 "Search More Hovels"
  quest 463 "The Greenwarden"
  quest 470 "Digging Through the Ooze"
  quest 471 "Apprentice's Duties"
  quest 472 "Fall of Dun Modr"
  quest 484 "Young Crocolisk Skins"
  quest 98189 "Return the Statuette"
  quest 98190 "A Friend of the Family"

  quest 98282 "Alchemical Hazards"
  item 279821 "Khaz Modan Timber"
  item 279822 "Khaz Modan Iron"
  quest 98197 "Spoils of War"
  quest 98230 "This Land Was Their Land"

guide a-14-wetlands
title: Chapter 14: Wetlands, Visit 1 (25-28)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 25-28
version: 16
next: a-15-redridge

step "TURN IN [The Algaz Gauntlet] to Valstag Ironjaw inside Menethil Keep." when game is forever and quest 455 is active and quest 455 is complete
  label: cp05_algaz_early_turnin
  goto "Wetlands" 10.0 56.8 radius=20 optional
  turnin 455

step "TAKE FP Shellei Brondir, Menethil Harbor (9.6, 59.6)." when taxi "Menethil Harbor" is not known
  label: cp07_menethil_fp
  goto "Wetlands" 9.6 59.6 radius=20 optional
  taxi "Menethil Harbor"

step "FLY to Thelsamar to recover the Dun Algaz quests if they were missed earlier." when game is forever and level >= 19 and quest 455 is not completed and zone is "Wetlands" and taxi "Thelsamar" is known
  label: cp05_algaz_fly
  goto "Wetlands" 9.6 59.6 radius=20 optional
  fly "Thelsamar"
  note: This recovery is only for players who missed the earlier chain. The Thelsamar flight path is learned in Chapter 08.

step "ACCEPT [Report to Mountaineer Rockgar] from Mountaineer Kadrell. [MIN LEVEL 19]" when game is forever and level >= 19 and quest 455 is not completed and taxi "Thelsamar" is known and level >= 19 and quest 468 is not completed and quest 468 is not active and quest 455 is not active and quest 455 is not completed
  label: cp05_algaz_book0417
  goto "Loch Modan" 32.7 49.7 radius=20 optional
  note: Circuit 1 | Thelsamar to Algaz Station and Menethil. Minimum level 19 for the gauntlet chain.
  accept 468

step "TURN IN [Report to Mountaineer Rockgar] to Mountaineer Rockgar." when game is forever and level >= 19 and quest 455 is not completed and taxi "Thelsamar" is known and quest 468 is active and quest 468 is complete
  label: cp05_algaz_book0418
  goto "Loch Modan" 25.4 10.4 radius=20 optional
  turnin 468

step "ACCEPT [The Algaz Gauntlet] from Mountaineer Rockgar." when game is forever and level >= 19 and quest 455 is not completed and taxi "Thelsamar" is known and level >= 19 and quest 455 is not completed and quest 455 is not active and quest 468 is completed
  label: cp05_algaz_book0419
  goto "Loch Modan" 25.4 10.4 radius=20 optional
  accept 455

step "Follow the north road from Loch Modan through Dun Algaz into the Wetlands." when game is forever and level >= 19 and quest 455 is not completed and taxi "Thelsamar" is known and zone is "Loch Modan"
  label: cp05_algaz_cp05_enter_wetlands
  goto "Loch Modan" 25.4 10.4 radius=20 optional
  enter "Wetlands"
  note: Follow the tunnel road. Stay on the established tunnel road.

step "Complete The Algaz Gauntlet" when game is forever and level >= 19 and quest 455 is not completed and taxi "Thelsamar" is known and (quest 455 is active)
  label: cp05_algaz_grouped_book0420
  goto "Wetlands" 47.8 75.8 radius=20 optional when quest 455 is active
  complete 455 objective=1 when quest 455 is active
  > KILL 8 Dragonmaw Scout
  goto "Wetlands" 47.5 75.5 radius=20 optional when quest 455 is active
  complete 455 objective=2 when quest 455 is active
  > KILL 6 Dragonmaw Grunt

step "Follow the tunnels through Dun Algaz until you receive traversal credit." when game is forever and level >= 19 and quest 455 is not completed and taxi "Thelsamar" is known and quest 455 is active and quest 455 is not complete
  label: cp05_algaz_do4553
  goto "Wetlands" 53.7 70.3 radius=20 optional
  complete 455 objective=3
  note: Finish the scouts and grunts before leaving the pass. Stay on the tunnel road until traversal credit appears.

step "Leave the Dun Algaz exit and follow the road north." when game is forever and level >= 19 and quest 455 is not completed and taxi "Thelsamar" is known and zone is "Wetlands"
  label: cp05_algaz_spf09_road_north
  goto "Wetlands" 54.39 72.04 radius=20
  goto "Wetlands" 57.71 69.11 radius=20
  goto "Wetlands" 57.88 61.70 radius=20
  note: Stay on the road. The mobs on either side are higher level than you at 20.

step "Continue north, then take the westbound road at the fork." when game is forever and level >= 19 and quest 455 is not completed and taxi "Thelsamar" is known and zone is "Wetlands"
  label: cp05_algaz_spf09_road_fork
  goto "Wetlands" 56.26 52.75 radius=20
  goto "Wetlands" 49.79 39.21 radius=20

step "Follow the road west toward Menethil Harbor." when game is forever and level >= 19 and quest 455 is not completed and taxi "Thelsamar" is known and zone is "Wetlands"
  label: cp05_algaz_spf09_road_west
  goto "Wetlands" 37.35 36.79 radius=20
  goto "Wetlands" 32.16 39.21 radius=20
  goto "Wetlands" 23.13 43.43 radius=20
  goto "Wetlands" 14.44 45.60 radius=20
  goto "Wetlands" 11.29 53.52 radius=20

step "TURN IN [The Algaz Gauntlet] to Valstag Ironjaw inside Menethil Keep." when game is forever and level >= 19 and quest 455 is not completed and taxi "Thelsamar" is known and (quest 455 is active) and quest 455 is complete
  label: cp05_algaz_book0423
  goto "Wetlands" 10.0 56.8 radius=20 optional
  turnin 455

step "TURN IN [The Absent Minded Prospector] to Archaeologist Flagongut." when quest 942 is active
  label: book0624
  goto "Wetlands" 10.8 60.4 radius=20 optional
  note: Circuit 1 | Menethil pickups; try Young Crocolisk Skins early, with a second pickup after Daily Delivery.
  turnin 942

step "ACCEPT [The Absent Minded Prospector] from Archaeologist Flagongut." when (quest 943 is not completed and quest 943 is not active) and quest 942 is completed
  label: book0625
  goto "Wetlands" 10.8 60.4 radius=20 optional
  accept 943

step "SET HEARTH Make Menethil Harbor your home with Innkeeper Helbrek (10.7, 61.0)."
  label: book0626
  goto "Wetlands" 10.7 61.0 radius=20
  hearth set="Menethil Harbor"

step "FLY from Menethil Harbor to Thelsamar for Wet Job." when game is forever and quest 79974 is active and taxi "Thelsamar" is known
  label: cp150_wetland_fly
  goto "Wetlands" 9.6 59.6 radius=20 optional
  fly "Thelsamar"

step "Follow the north road from Thelsamar onto Stonewrought Dam." when game is forever and quest 79974 is active and taxi "Thelsamar" is known
  label: cp150_wetland_dam
  goto "Loch Modan" 46.05 13.61 radius=20
  note: Approach on the upper dam road, from the west.

step "Reach the Eagle Figurine on the eastern carved head." when game is forever and quest 79974 is active and taxi "Thelsamar" is known
  label: cp150_wetland_ledge
  goto "Loch Modan" 49.45 12.91 radius=10
  note: From the crest, carefully drop onto the north-facing ledge of the eastern head. Do not jump into the Wetlands.

step "TURN IN [Wet Job] to the Eagle Figurine." when game is forever and quest 79974 is active
  label: cp150_wetland_reward
  requires: cp150_wetland_ledge
  goto "Loch Modan" 49.45 12.91 radius=10 optional
  turnin 79974

step "ACCEPT [Eagle's Fist] from the Eagle Figurine." when game is forever and quest 79974 is completed and quest 79975 is not active and quest 79975 is not completed
  label: cp150_wetland_accept
  requires: cp150_wetland_ledge
  goto "Loch Modan" 49.45 12.91 radius=10 optional
  accept 79975

step "HEARTH back to Menethil Harbor from the ledge." when game is forever and quest 79975 is active
  label: cp150_wetland_hearth
  requires: cp150_wetland_ledge
  hearth
  note: Wait on the ledge if the hearthstone is not ready. Do not attempt the drop from the dam.

step "BUY 1 Flagon of Dwarven Honeymead from Innkeeper Helbrek for The Third Fleet (10.7, 61.0)." when level >= 22 and quest 288 is not completed and item 2594 < 1
  label: cp07_mead_buy
  goto "Wetlands" 10.7 61.0 radius=20 optional
  buy 2594 count=1
  collect 2594 count=1

step "ACCEPT [The Greenwarden] from First Mate Fitzsimmons." when quest 463 is not completed and quest 463 is not active
  label: book0627
  goto "Wetlands" 10.9 59.6 radius=20 optional
  accept 463

step "ACCEPT [The Third Fleet] from First Mate Fitzsimmons." when level >= 22 and quest 288 is not completed and quest 288 is not active
  label: cp07_fleet_accept
  goto "Wetlands" 10.9 59.6 radius=20 optional
  accept 288

step "TURN IN [The Third Fleet] to First Mate Fitzsimmons." when quest 288 is active and quest 288 is complete
  label: cp07_fleet_turnin
  goto "Wetlands" 10.9 59.6 radius=20 optional
  turnin 288

step "ACCEPT [The Cursed Crew] from First Mate Fitzsimmons." when level >= 22 and (quest 289 is not completed and quest 289 is not active) and quest 288 is completed
  label: cp07_crew_accept
  goto "Wetlands" 10.9 59.6 radius=20 optional
  accept 289

step "ACCEPT [Spoils of War] from Valstag Ironjaw." when (game is forever and quest 98197 is not completed and quest 98197 is not active) and level >= 18
  label: spf14_98197_accept
  goto "Wetlands" 10.1 56.9 radius=20 optional
  accept 98197

step "ACCEPT [Report to Captain Stoutfist] from Valstag Ironjaw." when level >= 23 and (quest 473 is not completed and quest 473 is not active) and quest 455 is completed
  label: cp07_stoutfist_accept
  goto "Wetlands" 10.1 56.9 radius=20 optional
  accept 473

step "TURN IN [Report to Captain Stoutfist] to Captain Stoutfist." when quest 473 is active
  label: cp07_stoutfist_turnin
  goto "Wetlands" 9.9 57.5 radius=20 optional
  turnin 473

step "ACCEPT [War Banners] from Captain Stoutfist." when level >= 23 and (quest 464 is not completed and quest 464 is not active) and quest 473 is completed
  label: cp07_banners_accept
  goto "Wetlands" 9.9 57.5 radius=20 optional
  accept 464

step "ACCEPT [From the Ashes] from Captain Stoutfist." when level >= 23 and (game is forever and quest 98221 is not completed and quest 98221 is not active) and quest 473 is completed
  label: cp07_ashes_accept
  goto "Wetlands" 9.9 57.5 radius=20 optional
  accept 98221

step "ACCEPT [This Land Was Their Land] from Captain Stoutfist." when (game is forever and level >= 22 and quest 98230 is not active and quest 98230 is not completed) and quest 474 is completed
  label: get98230
  goto "Wetlands" 9.86 57.47 radius=20 optional
  accept 98230

step "ACCEPT [Young Crocolisk Skins] from James Halloran." when game is forever and level >= 18 and quest 484 is not completed and quest 484 is not active
  label: cp07_young_early
  goto "Wetlands" 8.5 55.7 radius=20 optional
  optional
  note: Accept if offered now; if unavailable, the later Daily Delivery visit retries it.
  accept 484

step "ACCEPT [Claws from the Deep] from Karl Boran." when quest 279 is not completed and quest 279 is not active
  label: book0628
  goto "Wetlands" 8.3 58.6 radius=20 optional
  accept 279

step "TURN IN [Seeking Caitlin] to Caitlin Grassman." when game is forever and quest 95737 is active and quest 95737 is complete
  label: cp07_caitlin_turnin
  goto "Wetlands" 11.86 58.82 radius=20 optional
  turnin 95737
  note: SKIP dungeon follow-ups that require the Excavation Site group instance.

step "ACCEPT [Alchemical Hazards] from Caitlin Grassman" when game is forever and quest 98282 is not completed and quest 98282 is not active
  label: spf98282_accept
  goto "Wetlands" 11.86 58.82 radius=20 optional
  accept 98282

step "ACCEPT [Digging Through the Ooze] from Sida. [LOW DROP  -  Sida's Bag; keep hunting until it drops]" when quest 470 is not completed and quest 470 is not active
  label: book0631
  goto "Wetlands" 11.8 58.0 radius=20 optional
  accept 470

step "ACCEPT [Fall of Dun Modr] from Harlo Barnaby. [MIN LEVEL 25]" when level >= 25 and quest 472 is not completed and quest 472 is not active
  label: book0632
  optional
  goto "Wetlands" 10.8 55.9 radius=20 optional
  accept 472

step "TURN IN [Unrequited Love] to Tarrel Rockweaver" when game is forever and quest 98461 is active and quest 98461 is complete
  label: spf_full_98461_turnin
  goto "Wetlands" 11.5 52.14 radius=20 optional
  turnin 98461

step "ACCEPT [In Search of The Excavation Team] from Tarrel Rockweaver." when quest 305 is not completed and quest 305 is not active
  label: book0630
  goto "Wetlands" 11.5 52.2 radius=20 optional
  accept 305

step "ACCEPT [Bloom of the Heavens] from Sylessa Duskwhisper." when game is forever and level >= 22 and quest 98208 is not completed and quest 98208 is not active
  label: forever98208accept
  optional
  goto "Wetlands" 7.9 55.8 radius=20 optional
  accept 98208

step "COLLECT 6 Khaz Modan Timber and 30 Khaz Modan Iron around Menethil Harbor for [Spoils of War]." when game is forever and quest 98197 is active and quest 98197 is not complete
  label: spf14_98197_collect
  goto "Wetlands" 7.3 62.8 radius=20 optional
  goto "Wetlands" 3.9 59.8 radius=20 optional
  goto "Wetlands" 4.0 55.2 radius=20 optional
  goto "Wetlands" 11.4 53.0 radius=20 optional
  collect 279821 count=6 for=98197
  collect 279822 count=30 for=98197
  note: The timber and iron piles lie along the Menethil docks and the town edge (server data: 24 timber and 31 iron spawns). Finish both required collections before leaving the harbor.
  > Collect 6 Khaz Modan Timber.
  > Collect 30 Khaz Modan Iron.

step "COMPLETE [Bloom of the Heavens]: loot Nord'el on the north side of the shipwreck southeast of Menethil." when game is forever and level >= 22 and quest 98208 is active
  label: forever98208objective
  optional
  goto "Wetlands" 12.23 63.73 radius=20 optional
  note: Murloc raiders guard the ship. Approach carefully or defer if unsafe.
  complete 98208 objective=1

step "TURN IN [Bloom of the Heavens] to Sylessa Duskwhisper." when (game is forever and level >= 22 and quest 98208 is active) and quest 98208 is complete
  label: forever98208turnin
  optional
  goto "Wetlands" 7.9 55.8 radius=20 optional
  note: The optional follow-up (98209) delivers the bloom to Thundris in Auberdine on a later Darkshore visit; do not make a special return voyage now.
  turnin 98208

step "ACCEPT [Bloom of the Heavens] from Sylessa Duskwhisper" when game is forever and quest 98209 is not active and quest 98209 is not completed and quest 98208 is completed
  label: spf_full_98209_accept
  goto "Wetlands" 7.92 55.82 radius=20 optional
  accept 98209

step "TURN IN [Spoils of War] to Valstag Ironjaw." when game is forever and quest 98197 is active and quest 98197 is complete
  label: spf14_98197_turnin
  goto "Wetlands" 10.1 56.9 radius=20 optional
  turnin 98197

step "Collect Young Crocolisk Skins while passing the western marsh on the inland journey." when game is forever and quest 484 is active and quest 484 is not complete
  label: cp07_young_inland
  goto "Wetlands" 15.0 50.2 radius=20 optional
  complete 484
  note: Hunt the young crocolisks along the road. The coastal circuit also provides a fallback.

step "TURN IN [In Search of The Excavation Team] to Merrin Rockweaver." when quest 305 is active
  label: book0633
  goto "Wetlands" 38.9 52.3 radius=20 optional
  note: Circuit 2 | Whelgar excavation and both Ormer hunts; save any Stone of Relu farming until after both.
  turnin 305

step "ACCEPT [In Search of The Excavation Team] from Merrin Rockweaver." when (quest 306 is not completed and quest 306 is not active) and quest 305 is completed
  label: book0634
  goto "Wetlands" 38.9 52.3 radius=20 optional
  accept 306

step "ACCEPT [Ormer's Revenge] from Ormer Ironbraid." when quest 294 is not completed and quest 294 is not active
  label: book0635
  goto "Wetlands" 38.2 50.9 radius=20 optional
  accept 294

step "LOOT 1 Flagongut's Fossil from Flagongut's Fossil around (38.9, 52.2) for [The Absent Minded Prospector]." when quest 943 is active and quest 943 is not complete
  label: book0636
  goto "Wetlands" 38.9 52.2 radius=20 optional
  complete 943 objective="Flagongut's Fossil"
  > SKIP the Relic Guardian and [Lost Relic Carry] on the solo route. The starter drops inside the five-player Excavation Site. If you already have it, use your Titan Relic here. when game is forever and quest 95810 is not completed and quest 95810 is not active

step "If you brought the Titan Relic, use it to start [Lost Relic Carry]." when game is forever and level >= 24 and item 270865 >= 1 and quest 95810 is not active and quest 95810 is not completed
  label: spf15_first_relic_use
  use 270865
  accept 95810
  note: Use the relic from your bags as you approach Whelgar. The Relic Guardian drops it inside the five-player excavation.

step "TURN IN [Lost Relic Carry] to Prospector Whelgar." when game is forever and quest 95810 is active
  label: spf15_first_relic_hand
  goto "Wetlands" 38.81 52.39 radius=20 optional
  turnin 95810
  note: Follow the ledge path to Whelgar’s shelter in the outdoor dig.

step "ACCEPT [Prehistoric Prism] from Prospector Whelgar." when game is forever and quest 95810 is completed and level >= 24 and quest 98824 is not active and quest 98824 is not completed
  label: spf15_first_prism
  goto "Wetlands" 38.81 52.39 radius=20 optional
  accept 98824
  note: Whelgar gives you the second Titan Relic. Keep it for High Explorer Magellas in Ironforge’s Hall of Explorers.

step "Complete Ormer's Revenge" when (quest 294 is active)
  label: grouped_book0637
  goto "Wetlands" 26.6 46.3 radius=20 optional when quest 294 is active
  complete 294 objective=1 when quest 294 is active
  > KILL 10 Mottled Raptor.
  goto "Wetlands" 29.8 44.8 radius=20 optional when quest 294 is active
  complete 294 objective=2 when quest 294 is active
  > KILL 10 Mottled Screecher.

step "TURN IN [Ormer's Revenge] to Ormer Ironbraid." when (quest 294 is active) and quest 294 is complete
  label: book0640
  goto "Wetlands" 38.2 50.9 radius=20 optional
  turnin 294

step "ACCEPT [Ormer's Revenge] from Ormer Ironbraid. [CAREFUL  -  level 27]" when (quest 295 is not completed and quest 295 is not active) and quest 294 is completed
  label: book0641
  goto "Wetlands" 38.2 50.9 radius=20 optional
  accept 295

step "Complete Ormer's Revenge" when (quest 295 is active)
  label: grouped_book0642
  goto "Wetlands" 34.1 48.2 radius=20 optional when quest 295 is active
  complete 295 objective=1 when quest 295 is active
  > KILL 10 Mottled Scytheclaw.
  goto "Wetlands" 33.7 47.9 radius=20 optional when quest 295 is active
  complete 295 objective=2 when quest 295 is active
  > KILL 10 Mottled Razormaw.

step "KILL remaining Mottled Raptors, Scytheclaws or Screechers only if needed until the Stone of Relu drops for [The Absent Minded Prospector]." when quest 943 is active and quest 943 is not complete
  label: book0639
  goto "Wetlands" 26.6 46.3 radius=20 optional
  note: Finish this drop after both Ormer hunting objectives rather than farming a separate set of raptors.
  complete 943 objective="Stone of Relu"

step "TURN IN [Ormer's Revenge] to Ormer Ironbraid." when (quest 295 is active) and quest 295 is complete
  label: book0644
  goto "Wetlands" 38.2 50.9 radius=20 optional
  turnin 295

step "KILL Dragonmaw Raider / Dragonmaw Bonewarder / Dragonmaw Swamprunner around (45.8, 45.0) until you have 8 Dragonmaw War Banner for [War Banners]." when quest 464 is active
  label: cp07_banners_collect
  goto "Wetlands" 45.8 45.0 radius=20 optional
  note: Kill the Dragonmaw while visiting the four attack plan locations; finish any remaining banners before hearthing.
  complete 464

step "ACCEPT [Daily Delivery] from Einar Stonegrip. Carry the delivery back to James Halloran in Menethil." when quest 469 is not completed and quest 469 is not active
  label: book0648
  optional
  goto "Wetlands" 49.9 39.4 radius=20 optional
  note: Circuit 3 | Pick up the delivery and both available Forever raptor quests, then the Greenwarden chain.
  accept 469

step "TURN IN [This Land Was Their Land] to Howin Kindfeather." when game is forever and quest 98230 is active
  label: give98230
  goto "Wetlands" 49.4 42.1 radius=20 optional
  turnin 98230
  note: [Razormaw Needling] follows [Crimson Crate Delivery]. Chapter 18 returns here.

step "ACCEPT [Razormaw Needling] from Howin Kindfeather." when (game is forever and level >= 21 and quest 98245 is not completed and quest 98245 is not active) and quest 98240 is completed
  label: forever98245accept
  optional
  goto "Wetlands" 49.4 42.1 radius=20 optional
  note: Requires Crimson Crate Delivery. If not unlocked, this chain is scheduled in Chapter 18.
  accept 98245

step "ACCEPT [Trying Times] from Howin Kindfeather." when game is forever and level >= 21 and quest 98246 is not completed and quest 98246 is not active
  label: forever98246accept
  optional
  goto "Wetlands" 49.4 42.1 radius=20 optional
  note: Accept if offered; some players report no prerequisites while the listed chain starts with Crocs of the Sky. Skip if unavailable.
  accept 98246

step "TURN IN [The Greenwarden] to Rethiel the Greenwarden." when quest 463 is active
  label: book0646
  goto "Wetlands" 56.4 40.4 radius=20 optional
  turnin 463

step "ACCEPT [Tramping Paws] from Rethiel the Greenwarden." when quest 276 is not completed and quest 276 is not active
  label: book0647
  goto "Wetlands" 56.4 40.4 radius=20 optional
  accept 276

step "KILL 15 Mosshide Gnolls around (61.3, 71.3) for [Tramping Paws]." when quest 276 is active and quest 276 is not complete
  label: book0649
  goto "Wetlands" 61.3 71.33 radius=20 optional
  note: Kill Mongrels for the same quest while clearing the southern camps.
  complete 276 objective="Mosshide Gnoll"

step "Recover an Unruptured Stalker Gland" when game is forever and quest 98282 is active and quest 98282 is not complete
  label: spf98282_complete
  goto "Wetlands" 52.63 63.01 radius=20 optional
  complete 98282
  note: Kill Leech Stalkers and Cave Stalkers near the cave; clear nearby mobs carefully.

step "KILL 10 Mosshide Mongrel around (62.6, 60.7) for [Tramping Paws]." when quest 276 is active and quest 276 is not complete
  label: book0650
  goto "Wetlands" 62.6 60.7 radius=20 optional
  note: Finish remaining Mongrels in the camps at (62.6, 60.7) if needed.
  complete 276 objective="Mosshide Mongrel"

step "COMPLETE [Razormaw Needling]: collect 10 Razormaw Incisors from Highland and Elder Razormaws at Raptor Ridge." when game is forever and level >= 21 and quest 98245 is active
  label: forever98245objective
  goto "Wetlands" 69 34 radius=20 optional
  note: Farm incisors and loot eggs for Trying Times together. Use the side path to avoid elites, including the Matriarch; stay outside the cave if unsafe.
  complete 98245 objective=1

step "COMPLETE [Trying Times]: loot 12 Perfect Razormaw Eggs from nests along Raptor Ridge." when game is forever and level >= 21 and quest 98246 is active
  label: forever98246objective
  goto "Wetlands" 69 34 radius=20 optional
  note: Collect the eggs during the incisor hunt; finish any remaining eggs before returning to Howin.
  complete 98246 objective=1

step "TURN IN [Tramping Paws] to Rethiel the Greenwarden." when (quest 276 is active) and quest 276 is complete
  label: book0651
  goto "Wetlands" 56.4 40.4 radius=20 optional
  turnin 276

step "ACCEPT [Fire Taboo] from Rethiel the Greenwarden." when (quest 277 is not completed and quest 277 is not active) and quest 276 is completed
  label: book0652
  goto "Wetlands" 56.4 40.4 radius=20 optional
  accept 277

step "TURN IN [Razormaw Needling] to Howin Kindfeather." when (game is forever and level >= 21 and quest 98245 is active) and quest 98245 is complete
  label: forever98245turnin
  optional
  goto "Wetlands" 49.4 42.1 radius=20 optional
  turnin 98245

step "TURN IN [Trying Times] to Howin Kindfeather." when (game is forever and level >= 21 and quest 98246 is active) and quest 98246 is complete
  label: forever98246turnin
  optional
  goto "Wetlands" 49.4 42.1 radius=20 optional
  turnin 98246

step "KILL Mosshide Fenrunner / Mosshide Trapper / Mosshide Brute around (45.72, 31.96) until you have 9 Crude Flint for [Fire Taboo]." when quest 277 is active
  label: book0653
  goto "Wetlands" 45.72 31.96 radius=20 optional
  note: Target Fenrunners, Trappers and Brutes. Recent Forever reports recommend (45.72, 31.96) or Trappers near (42, 32); pull carefully.
  complete 277

step "TURN IN [Fire Taboo] to Rethiel the Greenwarden." when (quest 277 is active) and quest 277 is complete
  label: book0655
  goto "Wetlands" 56.4 40.4 radius=20 optional
  note: Circuit 4 | Finish the Greenwarden chain, ooze bag and Dun Modr deliveries; hearth.
  turnin 277

step "ACCEPT [Blisters on The Land] from Rethiel the Greenwarden." when (quest 275 is not completed and quest 275 is not active) and quest 277 is completed
  label: book0656
  goto "Wetlands" 56.4 40.4 radius=20 optional
  accept 275

step "KILL 12 Fen Creeper around (50.6, 33.9) for [Blisters on The Land]." when quest 275 is active
  label: book0657
  goto "Wetlands" 50.6 33.9 radius=20 optional
  note: Fen Creepers are stealthed in the waterways. Search the river near (51, 32), then west toward (47.6, 32.8) and (40.6, 32.9) if needed; use Perception or Track Hidden where available.
  complete 275

step "TURN IN [Blisters on The Land] to Rethiel the Greenwarden." when (quest 275 is active) and quest 275 is complete
  label: book0658
  goto "Wetlands" 56.4 40.4 radius=20 optional
  turnin 275

step "KILL Black Ooze / Crimson Ooze / Monstrous Ooze around (44.9, 26.1) until you have 1 Sida's Bag for [Digging Through the Ooze]." when quest 470 is active
  label: book0654
  goto "Wetlands" 44.9 26.1 radius=20 optional
  note: Farm Sida's Bag after the Greenwarden chain and before Dun Modr, on the northbound leg. Finish the required bag drop before leaving Wetlands.
  complete 470

step "TURN IN [A Dark Threat Looms] to Ashlan Stonesmirk." when (quest 161 is active)
  label: book0659
  goto "Wetlands" 50.0 18.2 radius=20 optional
  note: Stay near the friendly camp; do not enter the elite Dun Modr ruins.
  turnin 161

step "ACCEPT [A Dark Threat Looms] from Ashlan Stonesmirk. Carry the report to Chief Engineer Hinderweir in Chapter 26. [OPTIONAL]" when quest 161 is completed and quest 274 is not completed and quest 274 is not active
  label: book0659a
  optional
  goto "Wetlands" 50.0 18.2 radius=20 optional
  accept 274

step "TURN IN [Fall of Dun Modr] to Longbraid the Grim." when (quest 472 is active) and quest 472 is complete
  label: book0660
  optional
  goto "Wetlands" 49.8 18.3 radius=20 optional
  turnin 472

step "HEARTH Hearth to Menethil Harbor."
  label: book0661
  note: Hearth after the inland circuit; if unavailable, return along the road to Menethil. This step completes when you arrive, whether you hearth or travel.
  goto "Wetlands" 11.86 58.82 radius=20

step "TURN IN [War Banners] to Captain Stoutfist." when (quest 464 is active) and quest 464 is complete
  label: cp07_banners_turnin
  goto "Wetlands" 9.9 57.5 radius=20 optional
  turnin 464

step "TURN IN [Alchemical Hazards] to Caitlin Grassman" when game is forever and quest 98282 is active and quest 98282 is complete
  label: spf98282_turnin
  goto "Wetlands" 11.86 58.82 radius=20 optional
  turnin 98282

step "TURN IN [The Absent Minded Prospector] to Archaeologist Flagongut." when (quest 943 is active) and quest 943 is complete
  label: book0662
  goto "Wetlands" 10.8 60.4 radius=20 optional
  turnin 943

step "TURN IN [In Search of The Excavation Team] to Tarrel Rockweaver." when quest 306 is active
  label: book0663
  goto "Wetlands" 11.5 52.2 radius=20 optional
  turnin 306

step "TURN IN [Digging Through the Ooze] to Sida." when (quest 470 is active) and quest 470 is complete
  label: book0667
  goto "Wetlands" 11.8 58.0 radius=20 optional
  turnin 470

step "TURN IN [Daily Delivery] to James Halloran." when (quest 469 is active) and quest 469 is complete
  label: book0665
  optional
  goto "Wetlands" 8.5 55.7 radius=20 optional
  turnin 469

step "ACCEPT [Young Crocolisk Skins] from James Halloran." when quest 484 is not completed and quest 484 is not active
  label: book0629
  goto "Wetlands" 8.5 55.7 radius=20 optional
  note: Accept only after Daily Delivery has been turned in (or if that breadcrumb is unavailable).
  accept 484

step "KILL Young Wetlands Crocolisks in the water and marsh just north of Menethil for [Young Crocolisk Skins]. Collect the required skins (Forever 6; Classic 4; follow the in-game counter)." when quest 484 is active
  label: book0645
  goto "Wetlands" 15 50 radius=20 optional
  note: Hunt these along the road and western marsh while traveling to and from Bluegill Murlocs. Check the quest counter, as older database versions list 4 skins.
  complete 484

step "Complete Claws from the Deep" when (quest 279 is active)
  label: grouped_book0668
  goto "Wetlands" 15.1 40.1 radius=20 optional when quest 279 is active
  complete 279 objective=1 when quest 279 is active
  complete 279 objective=2 when quest 279 is active
  > Kill 12 Bluegill Murlocs.
  > Kill Gobbler and collect his head.
  note: Circuit 5 | Bluegill Murlocs and young crocolisks together; unlock the crate chain and giant crocolisks on return.
  goto "Wetlands" 18.1 39.8 radius=20 optional when quest 279 is active

step "TURN IN [Claws from the Deep] to Karl Boran." when (quest 279 is active) and quest 279 is complete
  label: book0670
  goto "Wetlands" 8.3 58.6 radius=20 optional
  turnin 279

step "ACCEPT [Reclaiming Goods] from Karl Boran." when (quest 281 is not completed and quest 281 is not active) and quest 279 is completed
  label: book0671
  goto "Wetlands" 8.3 58.6 radius=20 optional
  accept 281

step "TURN IN [Young Crocolisk Skins] to James Halloran." when (quest 484 is active) and quest 484 is complete
  label: book0664
  goto "Wetlands" 8.5 55.7 radius=20 optional
  turnin 484
  note: SKIP [Highland Hides] on this solo loop. The raptor route leads into the excavation instance. when game is forever

step "ACCEPT [Apprentice's Duties] from James Halloran." when (quest 471 is not completed and quest 471 is not active) and quest 484 is completed
  label: book0666
  goto "Wetlands" 8.5 55.7 radius=20 optional
  accept 471

step "TURN IN [Reclaiming Goods] at Damaged Crate." when quest 281 is active
  label: book0672
  goto "Wetlands" 13.5 41.4 radius=20 optional
  note: Circuit 6 | Follow the crate trail north and collect giant crocolisk skins before returning.
  turnin 281

step "ACCEPT [The Search Continues] from Damaged Crate." when (quest 284 is not completed and quest 284 is not active) and quest 281 is completed
  label: book0673
  goto "Wetlands" 13.5 41.4 radius=20 optional
  accept 284

step "TURN IN [The Search Continues] at Sealed Barrel." when quest 284 is active
  label: book0674
  goto "Wetlands" 13.6 38.2 radius=20 optional
  turnin 284

step "ACCEPT [Search More Hovels] from Sealed Barrel." when (quest 285 is not completed and quest 285 is not active) and quest 284 is completed
  label: book0675
  goto "Wetlands" 13.6 38.2 radius=20 optional
  accept 285

step "TURN IN [Search More Hovels] at Half-buried Barrel." when quest 285 is active
  label: book0676
  goto "Wetlands" 13.9 34.8 radius=20 optional
  turnin 285

step "ACCEPT [Return the Statuette] from Half-buried Barrel." when (quest 286 is not completed and quest 286 is not active) and quest 285 is completed
  label: book0677
  goto "Wetlands" 13.9 34.8 radius=20 optional
  accept 286

step "KILL Giant Wetlands Crocolisk around (18.6, 25.0) until you have 6 Giant Crocolisk Skin for [Apprentice's Duties]." when quest 471 is active
  label: book0678
  goto "Wetlands" 18.6 25.0 radius=20 optional
  complete 471

step "Complete The Cursed Crew" when (quest 289 is active and quest 289 is not complete)
  label: cp07_crew_complete
  goto "Wetlands" 14.1 28.6 radius=20 optional when quest 289 is active
  complete 289 objective=1 when quest 289 is active
  > KILL 13 Cursed Sailors.
  complete 289 objective=2 when quest 289 is active
  > LOOT Snellig's Snuffbox from First Mate Snellig.
  complete 289 objective=3 when quest 289 is active
  > KILL 5 Cursed Marines.
  goto "Wetlands" 13.8 30.2 radius=20 optional when quest 289 is active
  goto "Wetlands" 14.5 25.3 radius=20 optional when quest 289 is active

step "TURN IN [The Cursed Crew] to First Mate Fitzsimmons." when (quest 289 is active) and quest 289 is complete
  label: cp07_crew_turnin
  goto "Wetlands" 10.9 59.6 radius=20 optional
  turnin 289

step "ACCEPT [Lifting the Curse] from First Mate Fitzsimmons." when (quest 290 is not completed and quest 290 is not active) and quest 289 is completed
  label: cp07_lifting_accept
  goto "Wetlands" 10.9 59.6 radius=20 optional
  accept 290

step "TURN IN [Return the Statuette] to Karl Boran." when quest 286 is active
  label: book0679
  goto "Wetlands" 8.3 58.6 radius=20 optional
  turnin 286

step "ACCEPT [Return the Statuette] from Karl Boran" when game is forever and quest 98189 is not completed and quest 98189 is not active and quest 286 is completed
  label: foreverStatuetteAccept
  optional
  goto "Wetlands" 8.32 58.56 radius=20 optional
  accept 98189

step "TURN IN [Apprentice's Duties] to James Halloran." when (quest 471 is active) and quest 471 is complete
  label: book0680
  goto "Wetlands" 8.5 55.7 radius=20 optional
  turnin 471

step "ACCEPT [Crocs of the Sky] from James Halloran" when game is forever and quest 98072 is not active and quest 98072 is not completed and quest 471 is completed
  label: spf_full_98072_accept
  goto "Wetlands" 8.51 55.71 radius=20 optional
  accept 98072

step "TURN IN [Return the Statuette] to Captain Stoutfist" when game is forever and quest 98189 is active and quest 98189 is complete
  label: foreverStatuetteTurn
  optional
  goto "Wetlands" 9.8 57.4 radius=20 optional
  turnin 98189

step "ACCEPT [A Friend of the Family] from Captain Stoutfist" when game is forever and quest 98190 is not completed and quest 98190 is not active and quest 98189 is completed
  label: foreverFamilyAccept
  goto "Wetlands" 9.8 57.4 radius=20 optional
  accept 98190
]])
