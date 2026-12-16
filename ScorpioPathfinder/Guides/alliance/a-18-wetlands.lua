ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 79974 "Wet Job"
  quest 79975 "Eagle's Fist"
  quest 335 "A Noble Brew"
  item 2784 "Musquash Root"
  quest 472 "Fall of Dun Modr"
  quest 98824 "Prehistoric Prism"
  quest 526 "Lightforge Ingots"
  quest 95810 "Lost Relic Carry"
  quest 98223 "Old Habits"
  quest 98072 "Crocs of the Sky"
  quest 296 "Ormer's Revenge"
  quest 473 "Report to Captain Stoutfist"
  quest 647 "MacKreel's Moonshine"
  quest 98221 "From the Ashes"
  zone 1417 "Arathi Highlands"
  zone 1453 "Stormwind City"
  zone 1437 "Wetlands"
  quest 288 "The Third Fleet"
  quest 289 "The Cursed Crew"
  quest 290 "Lifting the Curse"
  quest 292 "The Eye of Paleth"
  quest 293 "Cleansing the Eye"
  quest 299 "Uncovering the Past"
  quest 464 "War Banners"
  quest 465 "Nek'rosh's Gambit"
  quest 637 "Sully Balloo's Letter"
  item 4433 "Waterlogged Envelope"
  item 2594 "Flagon of Mead"
  quest 270 "The Doomed Fleet"
  quest 321 "Lightforge Iron"
  quest 322 "Blessed Arm"
  quest 324 "The Lost Ingots"
  quest 87318 "Hearts of the Lost"
  quest 88758 "Sentiments of the Lost"
  quest 98230 "This Land Was Their Land"
  quest 98240 "Crimson Crate Delivery"
  quest 98245 "Razormaw Needling"
  quest 98246 "Trying Times"

guide a-18-wetlands
title: Chapter 18: Wetlands, Visit 2 to Thandol Span (30-32)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 30-32
version: 13
next: a-19-hillsbrad

step "FLY Stormwind  to  Menethil Harbor (via Ironforge if needed) (Stormwind City 66.3, 62.1)."
  label: book0851
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 70.8 72.5 radius=20 optional when game is forever
  fly "Menethil Harbor"

step "BUY 1 Flagon of Mead from Innkeeper Helbrek for The Third Fleet (10.7, 61.0)." when quest 288 is not completed and item 2594 < 1
  label: book0852
  goto "Wetlands" 10.7 61.0 radius=20 optional
  buy 2594 count=1
  collect 2594 count=1

step "SET HEARTH at Innkeeper Helbrek in Menethil Harbor."
  label: book0852a
  goto "Wetlands" 10.7 61.0 radius=20
  hearth set="Menethil Harbor"

step "FLY from Menethil Harbor to Thelsamar for Wet Job." when game is forever and quest 79974 is active and taxi "Thelsamar" is known
  label: cp150_recovery_fly
  goto "Wetlands" 9.6 59.6 radius=20 optional
  fly "Thelsamar"

step "Follow the north road from Thelsamar onto Stonewrought Dam." when game is forever and quest 79974 is active and taxi "Thelsamar" is known
  label: cp150_recovery_dam
  goto "Loch Modan" 46.05 13.61 radius=20
  note: Approach on the upper dam road, from the west.

step "Reach the Eagle Figurine on the eastern carved head." when game is forever and quest 79974 is active and taxi "Thelsamar" is known
  label: cp150_recovery_ledge
  goto "Loch Modan" 49.45 12.91 radius=10
  note: From the crest, carefully drop onto the north-facing ledge of the eastern head. Do not jump into the Wetlands.

step "TURN IN [Wet Job] to the Eagle Figurine." when game is forever and quest 79974 is active
  label: cp150_recovery_reward
  requires: cp150_recovery_ledge
  goto "Loch Modan" 49.45 12.91 radius=10 optional
  turnin 79974

step "ACCEPT [Eagle's Fist] from the Eagle Figurine." when game is forever and quest 79974 is completed and quest 79975 is not active and quest 79975 is not completed
  label: cp150_recovery_accept
  requires: cp150_recovery_ledge
  goto "Loch Modan" 49.45 12.91 radius=10 optional
  accept 79975

step "HEARTH back to Menethil Harbor from the ledge." when game is forever and quest 79975 is active
  label: cp150_recovery_hearth
  requires: cp150_recovery_ledge
  hearth
  note: Wait on the ledge if the hearthstone is not ready. Do not attempt the drop from the dam.

step "TURN IN [The Doomed Fleet] to Glorin Steelbrow." when quest 270 is active
  label: spf18_270_turnin
  goto "Wetlands" 10.58 60.59 radius=20 optional
  turnin 270

step "ACCEPT [Lightforge Iron] from Glorin Steelbrow." when quest 270 is completed and quest 321 is not completed and quest 321 is not active
  label: spf18_321_accept
  goto "Wetlands" 10.58 60.59 radius=20 optional
  accept 321

step "ACCEPT [The Third Fleet] from First Mate Fitzsimmons." when quest 288 is not completed and quest 288 is not active
  label: book0853
  goto "Wetlands" 10.9 59.6 radius=20 optional
  accept 288

step "TURN IN [The Third Fleet] to First Mate Fitzsimmons." when quest 288 is active and quest 288 is complete
  label: book0854
  goto "Wetlands" 10.9 59.6 radius=20 optional
  turnin 288

step "ACCEPT [The Cursed Crew] from First Mate Fitzsimmons." when (quest 289 is not completed and quest 289 is not active) and quest 288 is completed
  label: book0855
  goto "Wetlands" 10.9 59.6 radius=20 optional
  accept 289

step "ACCEPT [Fall of Dun Modr] from Harlo Barnaby. [MIN LEVEL 25]" when level >= 25 and quest 472 is not completed and quest 472 is not active
  label: cp07_fall_retry
  optional
  goto "Wetlands" 10.8 55.9 radius=20 optional
  accept 472

step "ACCEPT [Report to Captain Stoutfist] from Valstag Ironjaw." when (quest 473 is not completed and quest 473 is not active) and quest 455 is completed
  label: book0856
  goto "Wetlands" 10.1 56.9 radius=20 optional
  accept 473

step "TURN IN [Report to Captain Stoutfist] to Captain Stoutfist." when quest 473 is active
  label: book0857
  goto "Wetlands" 9.9 57.5 radius=20 optional
  turnin 473

step "ACCEPT [War Banners] from Captain Stoutfist." when (quest 464 is not completed and quest 464 is not active) and quest 473 is completed
  label: book0858
  goto "Wetlands" 9.9 57.5 radius=20 optional
  accept 464

step "ACCEPT [This Land Was Their Land] from Captain Stoutfist." when (game is forever and quest 98230 is not completed and quest 98230 is not active) and quest 474 is completed
  label: spf18_98230_accept
  goto "Wetlands" 9.9 57.5 radius=20 optional
  accept 98230
  note: Delivery to Howin Kindfeather at the camp north of the Dragonmaw catapults. You pass him after Nek'rosh's Gambit.

step "ACCEPT [From the Ashes] from Captain Stoutfist." when (game is forever and quest 98221 is not completed and quest 98221 is not active) and quest 473 is completed
  label: forever98221accept
  goto "Wetlands" 9.9 57.5 radius=20 optional
  accept 98221

step "TURN IN [Lightforge Iron] at the Waterlogged Chest on the shore south of Menethil." when quest 321 is active
  label: spf18_321_turnin
  goto "Wetlands" 12.10 64.17 radius=20 optional
  turnin 321

step "ACCEPT [The Lost Ingots] from the Waterlogged Chest." when quest 321 is completed and quest 324 is not completed and quest 324 is not active
  label: spf18_324_accept
  goto "Wetlands" 12.10 64.17 radius=20 optional
  accept 324

step "Recover five Lightforge Ingots from the Bluegill Raiders by the Flying Osprey wreck." when quest 324 is active and quest 324 is not complete
  label: spf18_324_ingots
  goto "Wetlands" 12.38 66.54 radius=20 optional
  complete 324 objective=1 count=5
  > Loot Bluegill Raiders on the shore beside the Waterlogged Chest.
  note: Start beside the wreck. If you still need ingots, follow the shoreline southwest toward (10.3, 68.2).

step "Finish Glorin's existing [Lightforge Ingots] on the wreck shore." when quest 526 is active and quest 526 is not complete
  label: a18_existing_526_hunt
  goto "Wetlands" 12.38 66.54 radius=20 optional
  complete 526 objective=1 count=5
  > Loot 5 Lightforge Ingots from Bluegill Raiders.

step "TURN IN [The Lost Ingots] to Glorin Steelbrow." when quest 324 is active and quest 324 is complete
  label: spf18_324_turnin
  goto "Wetlands" 10.59 60.59 radius=20 optional
  turnin 324

step "TURN IN [Lightforge Ingots] to Glorin Steelbrow." when quest 526 is active and quest 526 is complete
  label: a18_existing_526_turn
  goto "Wetlands" 10.59 60.59 radius=20 optional
  turnin 526

step "ACCEPT [Blessed Arm] from Glorin Steelbrow. Carry to Grimand Elmore in Stormwind (Chapter 20)." when (quest 324 is completed or quest 526 is completed) and quest 526 is not active and quest 322 is not completed and quest 322 is not active
  label: spf18_322_accept
  goto "Wetlands" 10.59 60.59 radius=20 optional
  accept 322
  note: If Glorin offers only [Lightforge Ingots], take that offer. The guide follows the quest you receive.

step "ACCEPT [Lightforge Ingots] if Glorin offers it." when quest 321 is completed and quest 526 is not active and quest 526 is not completed and quest 322 is not active and quest 322 is not completed
  label: a18_526_offer
  optional
  goto "Wetlands" 10.59 60.59 radius=20 optional
  accept 526
  note: If he has no ingot offer or you took the crate, continue.

step "Recover 5 Lightforge Ingots on the shore south of Menethil." when quest 526 is active and quest 526 is not complete
  label: a18_526_hunt
  goto "Wetlands" 12.38 66.54 radius=20 optional
  complete 526 objective=1 count=5
  > Loot Bluegill Raiders near the Flying Osprey.

step "TURN IN [Lightforge Ingots] to Glorin Steelbrow." when quest 526 is active and quest 526 is complete
  label: a18_526_turn
  goto "Wetlands" 10.59 60.59 radius=20 optional
  turnin 526

step "ACCEPT [Blessed Arm] from Glorin Steelbrow." when quest 526 is completed and quest 322 is not active and quest 322 is not completed
  label: a18_526_arm
  goto "Wetlands" 10.59 60.59 radius=20 optional
  accept 322
  note: Keep the crate for Grimand Elmore in Stormwind.

step "Complete The Cursed Crew" when (quest 289 is active)
  label: grouped_book0859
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
  label: book0862
  goto "Wetlands" 10.9 59.6 radius=20 optional
  turnin 289

step "ACCEPT [Lifting the Curse] from First Mate Fitzsimmons." when (quest 290 is not completed and quest 290 is not active) and quest 289 is completed
  label: book0863
  goto "Wetlands" 10.9 59.6 radius=20 optional
  accept 290

step "KILL Captain Halyndor around (15.4, 23.6) until you have 1 Intrepid Strongbox Key for [Lifting the Curse]." when quest 290 is active
  label: book0864
  goto "Wetlands" 15.4 23.6 radius=20 optional
  complete 290

step "TURN IN [Lifting the Curse] at Intrepid's Locked Strongbox." when (quest 290 is active) and quest 290 is complete
  label: book0865
  goto "Wetlands" 14.4 24.0 radius=20 optional
  turnin 290

step "ACCEPT [The Eye of Paleth] from Intrepid's Locked Strongbox." when (quest 292 is not completed and quest 292 is not active) and quest 290 is completed
  label: book0866
  goto "Wetlands" 14.4 24.0 radius=20 optional
  accept 292

step "TURN IN [The Eye of Paleth] to Glorin Steelbrow." when quest 292 is active
  label: book0867
  goto "Wetlands" 10.6 60.6 radius=20 optional
  turnin 292

step "ACCEPT [Cleansing the Eye] from Glorin Steelbrow. Carry to Archbishop Benedictus (Stormwind cathedral)." when (quest 293 is not completed and quest 293 is not active) and quest 292 is completed
  label: book0868
  goto "Wetlands" 10.6 60.6 radius=20 optional
  accept 293

step "ACCEPT [Uncovering the Past] from Prospector Whelgar." when quest 299 is not completed and quest 299 is not active
  label: book0869
  goto "Wetlands" 38.8 52.4 radius=20 optional
  accept 299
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

step "ACCEPT [Ormer's Revenge] from Ormer Ironbraid." when quest 296 is not completed and quest 296 is not active and quest 295 is completed
  label: book0870
  goto "Wetlands" 38.2 50.9 radius=20 optional
  accept 296

step "Complete Uncovering the Past" when (quest 299 is active)
  label: grouped_book0871
  goto "Wetlands" 34.4 47.8 radius=20 optional when quest 299 is active
  complete 299 objective=1 when quest 299 is active
  complete 299 objective=2 when quest 299 is active
  complete 299 objective=3 when quest 299 is active
  complete 299 objective=4 when quest 299 is active
  note: LOOT 1 Ados Fragment from Ancient Relic; LOOT 1 Modr Fragment from Ancient Relic; LOOT 1 Golm Fragment from Ancient Relic; LOOT 1 Neru Fragment from Loose Soil.

step "KILL Sarltooth around (33.2, 51.5) until you have 1 Sarltooth's Talon for [Ormer's Revenge]." when quest 296 is active and quest 296 is not complete
  label: book0875
  goto "Wetlands" 33.2 51.5 radius=20 optional
  complete 296

step "TURN IN [Uncovering the Past] to Prospector Whelgar." when (quest 299 is active) and quest 299 is complete
  label: book0876
  goto "Wetlands" 38.8 52.4 radius=20 optional
  turnin 299
  note: SKIP [Understanding Our Present] because the Goaz Warder is an elite encounter. when game is forever

step "If you brought the Titan Relic, use it to start [Lost Relic Carry]." when game is forever and level >= 24 and item 270865 >= 1 and quest 95810 is not active and quest 95810 is not completed
  label: spf15_return_relic_use
  use 270865
  accept 95810
  note: Use the relic from your bags as you approach Whelgar. The Relic Guardian drops it inside the five-player excavation.

step "TURN IN [Lost Relic Carry] to Prospector Whelgar." when game is forever and quest 95810 is active
  label: spf15_return_relic_hand
  goto "Wetlands" 38.81 52.39 radius=20 optional
  turnin 95810
  note: Follow the ledge path to Whelgar’s shelter in the outdoor dig.

step "ACCEPT [Prehistoric Prism] from Prospector Whelgar." when game is forever and quest 95810 is completed and level >= 24 and quest 98824 is not active and quest 98824 is not completed
  label: spf15_return_prism
  goto "Wetlands" 38.81 52.39 radius=20 optional
  accept 98824
  note: Whelgar gives you the second Titan Relic. Keep it for High Explorer Magellas in Ironforge’s Hall of Explorers.

step "TURN IN [Ormer's Revenge] to Ormer Ironbraid." when (quest 296 is active) and quest 296 is complete
  label: book0877
  goto "Wetlands" 38.2 50.9 radius=20 optional
  turnin 296

step "DESTROY Attack Plan: Ironforge for [From the Ashes]." when game is forever and quest 98221 is active
  label: forever98221ironforge
  goto "Wetlands" 38.6 46.2 radius=20 optional
  note: Approach the hill via the path near (42, 44).
  complete 98221 objective=4

step "DESTROY Attack Plan: Menethil Harbor for [From the Ashes]." when game is forever and quest 98221 is active
  label: forever98221menethil
  goto "Wetlands" 45.6 42.8 radius=20 optional
  complete 98221 objective=1

step "DESTROY Attack Plan: Southshore for [From the Ashes]." when game is forever and quest 98221 is active
  label: forever98221southshore
  goto "Wetlands" 45.5 45.6 radius=20 optional
  complete 98221 objective=3

step "KILL Dragonmaw Raider / Dragonmaw Bonewarder / Dragonmaw Swamprunner around (45.8, 45.0) until you have 8 Dragonmaw War Banner for [War Banners]." when quest 464 is active and quest 464 is not complete
  label: book0878
  goto "Wetlands" 45.8 45.0 radius=20 optional
  note: Kill the Dragonmaw while visiting the four attack plan locations; finish any remaining banners before hearthing.
  complete 464

step "DESTROY Attack Plan: Thelsamar for [From the Ashes]." when game is forever and quest 98221 is active
  label: forever98221thelsamar
  goto "Wetlands" 49.5 47.0 radius=20 optional
  complete 98221 objective=2

step "Collect 8 Pristine Crimson Scales from red dragon whelps" when game is forever and quest 98072 is active and quest 98072 is not complete
  label: spf_full_98072_complete
  goto "Wetlands" 63 41.84 radius=45 optional
  complete 98072
  > Collect 8 Pristine Crimson Scales from red dragon whelps

step "HEARTH Hearth to Menethil Harbor."
  label: book0879
  goto "Wetlands" 9.9 57.5 radius=20

step "TURN IN [War Banners] to Captain Stoutfist." when (quest 464 is active) and quest 464 is complete
  label: book0880
  goto "Wetlands" 9.9 57.5 radius=20 optional
  turnin 464

step "TURN IN [From the Ashes] to Captain Stoutfist." when game is forever and quest 98221 is active and quest 98221 is complete
  label: forever98221turnin
  goto "Wetlands" 9.9 57.5 radius=20 optional
  turnin 98221

step "TURN IN [Old Habits] to Captain Stoutfist." when game is forever and zone is "Wetlands" and quest 98223 is active
  label: cp09_spellbook_early
  goto "Wetlands" 9.86 57.49 radius=20 optional
  turnin 98223

step "ACCEPT [Nek'rosh's Gambit] from Captain Stoutfist." when quest 465 is not completed and quest 465 is not active and quest 464 is completed and (game is classic or quest 98221 is completed)
  label: book0881
  goto "Wetlands" 9.9 57.5 radius=20 optional
  accept 465
  note: In Forever finish both the war banners and attack-plan branches first.

step "TURN IN [Crocs of the Sky] to James Halloran" when game is forever and quest 98072 is active and quest 98072 is complete
  label: spf_full_98072_turnin
  goto "Wetlands" 8.51 55.71 radius=20 optional
  turnin 98072

step "ACCEPT [Crimson Crate Delivery] from James Halloran." when game is forever and quest 98072 is completed and quest 98240 is not completed and quest 98240 is not active
  label: spf18_98240_accept
  goto "Wetlands" 8.51 55.71 radius=20 optional
  accept 98240
  note: Halloran hands you the Crimson Crate. It goes to Howin Kindfeather, on the way to Thandol Span.

step "TURN IN [Nek'rosh's Gambit] at the Dragonmaw Catapult using the provided Dwarven Tinder." when quest 465 is active
  label: book0882
  goto "Wetlands" 47.5 47.0 radius=20 optional
  note: Do not take Defeat Nek'rosh on this solo route; it is an elite quest.
  turnin 465

step "ACCEPT [Old Habits] from Tattered Spellbook." when game is forever and quest 98221 is completed and level >= 23 and quest 98223 is not active and quest 98223 is not completed
  label: a18_old_habits
  goto "Wetlands" 53.51 54.59 radius=20 optional
  accept 98223
  note: Continue uphill into the eastern end of the encampment. Read the book, then rejoin the road toward Howin. Deliver to Captain Stoutfist on the already scheduled Menethil return in Chapter 22.

step "Follow the road south to Dun Algaz." when quest 335 is active and item 2784 < 1
  label: cp127_brew_road
  goto "Wetlands" 57.88 61.7 radius=20

step "Turn southeast along the low ground." when quest 335 is active and item 2784 < 1
  label: cp127_brew_south
  goto "Wetlands" 57.71 69.11 radius=20

step "Follow the southern bank east toward the foot of the dam; do not climb the dam." when quest 335 is active and item 2784 < 1
  label: cp127_brew_bank
  goto "Wetlands" 61.3 71.33 radius=20

step "COLLECT Musquash Root for [A Noble Brew] at the foot of Stonewrought Dam." when quest 335 is active and item 2784 < 1
  label: cp127_brew_root
  goto "Wetlands" 64.8 75.3 radius=20 optional
  collect 2784 count=1 for=335
  > LOOT 1 Musquash Root.
  note: Search the low ground by the water at the base of the dam, not the dam top. Avoid elite Dragonmaw.

step "Retrace the bank west." when quest 335 is active and item 2784 >= 1
  label: cp127_brew_exitbank
  requires: cp127_brew_road
  goto "Wetlands" 61.3 71.33 radius=20

step "Rejoin the road at Dun Algaz." when quest 335 is active and item 2784 >= 1
  label: cp127_brew_exitsouth
  requires: cp127_brew_road
  goto "Wetlands" 57.71 69.11 radius=20

step "Follow the northbound road." when quest 335 is active and item 2784 >= 1
  label: cp127_brew_exitroad
  requires: cp127_brew_road
  goto "Wetlands" 57.88 61.7 radius=20

step "TURN IN [Crimson Crate Delivery] to Howin Kindfeather." when game is forever and quest 98240 is active
  label: spf18_98240_turnin
  goto "Wetlands" 49.4 42.1 radius=20 optional
  turnin 98240

step "TURN IN [This Land Was Their Land] to Howin Kindfeather." when game is forever and quest 98230 is active
  label: spf18_98230_turnin
  goto "Wetlands" 49.4 42.1 radius=20 optional
  turnin 98230

step "ACCEPT [Razormaw Needling] from Howin Kindfeather." when game is forever and level >= 21 and quest 98240 is completed and quest 98245 is not completed and quest 98245 is not active
  label: forever98245accept
  optional
  goto "Wetlands" 49.4 42.1 radius=20 optional
  note: Offered after Crimson Crate Delivery.
  accept 98245

step "ACCEPT [Trying Times] from Howin Kindfeather." when game is forever and level >= 21 and quest 98246 is not active and quest 98246 is not completed
  label: get98246
  goto "Wetlands" 49.4 42.1 radius=20 optional
  accept 98246
  note: Gather eggs during the incisor hunt. SKIP [Death to the Dragonmaw] due to conflicting elite reports. If eggs are unavailable, advance manually.

step "COMPLETE [Razormaw Needling]: collect 10 Razormaw Incisors from Highland and Elder Razormaws at Raptor Ridge." when game is forever and level >= 21 and quest 98245 is active
  label: forever98245objective
  goto "Wetlands" 69 34 radius=20 optional
  note: Highland and Elder Razormaws drop the incisors. Use the side path to avoid elites, including the Matriarch; stay outside the cave if unsafe.
  complete 98245 objective=1

step "Loot 12 Perfect Razormaw Eggs from ridge nests." when game is forever and quest 98246 is active and quest 98246 is not complete
  label: do98246
  goto "Wetlands" 69 34 radius=20 optional
  complete 98246
  note: Stay outside the cave. Avoid the elite Matriarch.

step "TURN IN [Razormaw Needling] to Howin Kindfeather." when (game is forever and level >= 21 and quest 98245 is active) and quest 98245 is complete
  label: forever98245turnin
  optional
  goto "Wetlands" 49.4 42.1 radius=20 optional
  turnin 98245

step "TURN IN [Trying Times] to Howin Kindfeather." when game is forever and quest 98246 is active and quest 98246 is complete
  label: give98246
  goto "Wetlands" 49.4 42.1 radius=20 optional
  turnin 98246

step "Follow the north road toward Dun Modr and the Thandol Span."
  label: wetNorth
  goto "Wetlands" 49.9 18.6 radius=20
  note: SKIP [The Thandol Span] from Rhag Garmason. Elite Dark Iron dwarves guard the eastern bridge.

step "TURN IN [Fall of Dun Modr] to Longbraid the Grim." when (quest 472 is active) and quest 472 is complete
  label: cp07_fall_turnin
  optional
  goto "Wetlands" 49.8 18.3 radius=20 optional
  turnin 472

step "ACCEPT [Hearts of the Lost] from Corma Villard near the bridge." when game is forever and level >= 28 and quest 87318 is not active and quest 87318 is not completed and zone is "Wetlands" and quest 88758 is not active and quest 88758 is not completed
  label: get87318
  goto "Wetlands" 49.9 12.6 radius=20 optional
  accept 87318
  note: Corma patrols the approach. Check the road from 49.7, 14.2 to 49.3, 10.4.

step "TURN IN [Hearts of the Lost] to Essene Villard at the span." when game is forever and quest 87318 is active
  label: give87318
  goto "Wetlands" 51.5 9.0 radius=20 optional
  turnin 87318
  note: If [Accessories of the Lost] is offered, leave it for field verification; the supplied database lists Hearts of the Lost as the prerequisite for Sentiments of the Lost.

step "ACCEPT [Sentiments of the Lost] from Essene Villard." when game is forever and level >= 28 and quest 88758 is not active and quest 88758 is not completed and quest 87318 is completed and zone is "Wetlands"
  label: get88758
  goto "Wetlands" 51.5 9.0 radius=20 optional
  accept 88758

step "TURN IN [Sentiments of the Lost] to Corma Villard on the road." when game is forever and quest 88758 is active
  label: give88758
  goto "Wetlands" 49.9 12.6 radius=20 optional
  turnin 88758

step "LOOT the Waterlogged Letter underwater beneath Thandol Span next to the dwarf corpse and sunken catapult." when level >= 25 and quest 637 is not active and quest 637 is not completed and item 4433 < 1
  label: book0884
  goto "Wetlands" 50.1 8.0 radius=20 optional
  note: Recover the letter before starting the timed moonshine delivery, then return to Foggy on the broken bridge.
  collect 4433 count=1

step "ACCEPT [Sully Balloo's Letter] by right-clicking Waterlogged Envelope in your bags. Carry to Sara Balloo (Ironforge, Chapter 20)." when level >= 25 and item 4433 >= 1 and quest 637 is not completed and quest 637 is not active
  label: book0885
  use 4433
  accept 637

step "ACCEPT [MacKreel's Moonshine] from Foggy MacKreel on the broken bridge. Timed: deliver immediately in Southshore." when level >= 28 and quest 647 is not completed and quest 647 is not active
  label: book0883
  goto "Wetlands" 49.2 7.6 radius=20 optional
  note: 15-minute timer. Do the letter first, then travel directly through Arathi and Hillsbrad, taking Refuge Pointe flight path quickly. Do not stop for other quests. If already unlocked, fly to Southshore from Refuge Pointe. Timed delivery. Cross immediately, learn Refuge Pointe and continue to Bilger in Chapter 19.
  accept 647

step "GO TO Cross the Thandol Span into Arathi Highlands (Arathi Highlands 44.0, 92.0)."
  label: book0886
  goto "Arathi Highlands" 44.0 92.0 radius=20

step "TAKE FP Cedrik Prose, Refuge Pointe (Arathi Highlands 45.7, 46.1)."
  label: book0887
  goto "Arathi Highlands" 45.7 46.1 radius=20 optional
  note: If the Southshore flight path is already unlocked, fly directly there. Otherwise take the road west immediately; the moonshine timer continues.
  taxi "Refuge Pointe"
]])
