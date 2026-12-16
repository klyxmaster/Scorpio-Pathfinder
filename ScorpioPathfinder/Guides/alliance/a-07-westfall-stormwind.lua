ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 79008 "... and that note you found"
  quest 116 "Dry Times"
  item 1942 "Bottle of Moonshine"
  quest 103 "Keeper of the Flame"
  item 814 "Flask of Oil"
  quest 3765 "The Corruption Abroad"
  quest 104 "The Coastal Menace"
  quest 97894 "Business in Auberdine"
  item 1357 "Captain Sander's Treasure Map"
  quest 146 "Messenger to Darkshire"
  quest 145 "Messenger to Darkshire"
  quest 155 "The Defias Brotherhood"
  quest 140 "Captain Sander's Hidden Treasure"
  quest 139 "Captain Sander's Hidden Treasure"
  quest 138 "Captain Sander's Hidden Treasure"
  quest 136 "Captain Sander's Hidden Treasure"
  quest 152 "The Coast Isn't Clear"
  quest 142 "The Defias Brotherhood"
  quest 141 "The Defias Brotherhood"
  quest 135 "The Defias Brotherhood"
  quest 132 "The Defias Brotherhood"
  quest 144 "Messenger to Westfall"
  quest 143 "Messenger to Westfall"
  quest 6285 "Return to Lewis"
  zone 1431 "Duskwood"
  zone 1433 "Redridge Mountains"
  zone 1453 "Stormwind City"
  zone 1436 "Westfall"

  quest 97234 "Reading Room"
  quest 97237 "Shelf Picked"
  quest 92748 "Explosive Consultation"
  quest 92749 "A Dynamite Plan"
  quest 92750 "Detonation at a Distance"
  quest 92751 "Detonation at a Distance"
  quest 92752 "Explosive Consultation"
  item 4358 "Rough Dynamite"
  item 730 "Murloc Eye"
  item 3371 "Empty Vial"
  item 2447 "Peacebloom"
  item 765 "Silverleaf"
  quest 92109 "My First Alchemy Set"
  quest 92110 "My First Real Potion"

guide a-07-westfall-stormwind
title: Chapter 07: Westfall & Stormwind (18-19)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 18-19
version: 20
next: a-08-loch-modan

step "FLY Lakeshire  to  Stormwind  to  Sentinel Hill (change gryphons in Stormwind) (Redridge Mountains 30.6, 59.4)."
  label: book0318
  goto "Redridge Mountains" 30.6 59.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.5 59.41 radius=20 optional when game is forever
  note: Circuit 1 | Sentinel Hill turn-ins, then the Stormwind Defias chain.
  fly "Sentinel Hill"

step "TURN IN [Return to Lewis] to Quartermaster Lewis. [HUMAN ONLY]" when quest 6285 is active
  label: book0319
  goto "Westfall" 57.0 47.2 radius=20 optional
  turnin 6285

step "TURN IN [Messenger to Westfall] to Gryan Stoutmantle." when quest 143 is active
  label: book0320
  goto "Westfall" 56.3 47.5 radius=20 optional
  turnin 143

step "ACCEPT [Messenger to Westfall] from Gryan Stoutmantle. Carry back to Magistrate Solomon (Redridge)." when (quest 144 is not completed and quest 144 is not active) and quest 143 is completed
  label: book0321
  goto "Westfall" 56.3 47.5 radius=20 optional
  accept 144

step "TURN IN [The Defias Brotherhood] to Gryan Stoutmantle." when quest 132 is active
  label: book0322
  goto "Westfall" 56.3 47.5 radius=20 optional
  turnin 132

step "ACCEPT [The Defias Brotherhood] from Gryan Stoutmantle. Carry to Master Mathias Shaw (Stormwind)." when (quest 135 is not completed and quest 135 is not active) and quest 132 is completed
  label: book0323
  goto "Westfall" 56.3 47.5 radius=20 optional
  accept 135

step "TURN IN [Explosive Consultation] to Alba Fairmoon." when game is forever and quest 92752 is active and quest 92752 is complete
  label: spf07_92752_turnin_first
  goto "Westfall" 52.48 52.95 radius=20 optional
  turnin 92752
  note: Do not accept the follow-up, Destruction in Deadmines. It is a dungeon quest.

step "FLY Sentinel Hill  to  Stormwind (56.6, 52.6)."
  label: book0338
  goto "Westfall" 56.6 52.6 radius=20 optional
  note: Complete the Stormwind delivery before the coast so the Defias Messenger can be killed on the way to the southern coast.
  fly "Stormwind"

step "ACCEPT [The Corruption Abroad] from Argos Nightwhisper." when zone is "Stormwind City" and level >= 18 and quest 3765 is not active and quest 3765 is not completed
  label: spf15_argos
  goto "Stormwind City" 36.25 67.61 radius=20 optional when game is forever
  goto "Stormwind City" 21.4 55.8 radius=20 optional when game is classic
  accept 3765
  note: Argos is in the Park. Carry his message to Gershala in Auberdine.

step "ACCEPT [Reading Room] from Roy Lewells" when game is forever and level >= 13 and quest 97234 is not completed and quest 97234 is not active
  label: spf97234_accept
  goto "Stormwind City" 38.84 62.33 radius=20 optional
  accept 97234

step "TURN IN [Reading Room] to Donyal Tovald" when game is forever and quest 97234 is active
  label: spf97234_turnin
  goto "Stormwind City" 75.06 30.12 radius=20 optional
  turnin 97234
  note: Enter Stormwind Keep.

step "ACCEPT [Shelf Picked] from Donyal Tovald" when game is forever and quest 97237 is not completed and quest 97237 is not active and quest 97234 is completed
  label: spf97237_accept
  goto "Stormwind City" 75.06 30.12 radius=20 optional
  accept 97237

step "Collect four volumes inside Stormwind Keep" when game is forever and quest 97237 is active and quest 97237 is not complete
  label: spf97237_complete
  goto "Stormwind City" 75.62 30.49 radius=20 optional
  complete 97237 objective=2
  > Collect Trollbane Conquests
  goto "Stormwind City" 76.06 30.96 radius=20 optional
  complete 97237 objective=1
  > Collect Field Accounts of Horde Razings
  goto "Stormwind City" 76.43 30.44 radius=20 optional
  complete 97237 objective=3
  > Collect The Forsaken Ally
  goto "Stormwind City" 76.28 29.17 radius=20 optional
  complete 97237 objective=4
  > Collect Cycles of Morality

step "TURN IN [Shelf Picked] to Roy Lewells" when game is forever and quest 97237 is active and quest 97237 is complete
  label: spf97237_turnin
  goto "Stormwind City" 38.84 62.33 radius=20 optional
  turnin 97237

step "ACCEPT [Business in Auberdine] from Borgus Steelhand" when game is forever and level >= 13 and quest 97894 is not active and quest 97894 is not completed
  label: spf_full_97894_accept
  goto "Stormwind City" 59.4 34.25 radius=20 optional
  accept 97894

step "TURN IN [Explosive Consultation] to Sprite Jumpsprocket in the Dwarven District." when game is forever and quest 92748 is active
  label: spf07_92748_turnin
  goto "Stormwind City" 61.8 30.8 radius=20 optional
  turnin 92748

step "ACCEPT [A Dynamite Plan] from Sprite Jumpsprocket." when game is forever and quest 92748 is completed and quest 92749 is not completed and quest 92749 is not active
  label: spf07_92749_accept
  goto "Stormwind City" 61.8 30.8 radius=20 optional
  accept 92749

step "BUY 10 Rough Dynamite at the Auction House if you can afford it." when game is forever and quest 92749 is active and item 4358 < 10
  label: spf07_92749_dynamite
  goto "Stormwind City" 61.0 71.0 radius=20 optional
  collect 4358 count=10 for=92749
  optional
  note: Engineers can craft it instead. If you skip it, keep A Dynamite Plan in your log and finish the chain on a later Stormwind visit.

step "TURN IN [A Dynamite Plan] to Sprite Jumpsprocket." when game is forever and quest 92749 is active and item 4358 >= 10
  label: spf07_92749_turnin
  goto "Stormwind City" 61.8 30.8 radius=20 optional
  turnin 92749

step "ACCEPT [Detonation at a Distance] from Sprite Jumpsprocket." when game is forever and quest 92749 is completed and quest 92750 is not completed and quest 92750 is not active
  label: spf07_92750_accept
  goto "Stormwind City" 61.8 30.8 radius=20 optional
  accept 92750

step "TURN IN [The Defias Brotherhood] to Master Mathias Shaw." when quest 135 is active
  label: book0339
  goto "Stormwind City" 75.8 59.8 radius=20 optional when game is classic
  goto "Stormwind City" 78.6 70.6 radius=20 optional when game is forever
  turnin 135

step "ACCEPT [The Defias Brotherhood] from Master Mathias Shaw." when (quest 141 is not completed and quest 141 is not active) and quest 135 is completed
  label: book0340
  goto "Stormwind City" 75.8 59.8 radius=20 optional when game is classic
  goto "Stormwind City" 78.6 70.6 radius=20 optional when game is forever
  accept 141

step "TURN IN [Detonation at a Distance] to Jasper Fel at Stormwind Intelligence in Old Town." when game is forever and quest 92750 is active
  label: cp03_recover_spf92750_turnin
  goto "Stormwind City" 80.0 70.0 radius=20 optional
  turnin 92750

step "ACCEPT [Detonation at a Distance] from Jasper Fel." when game is forever and quest 92750 is completed and quest 92751 is not completed and quest 92751 is not active
  label: cp03_recover_spf92751_accept
  goto "Stormwind City" 80.0 70.0 radius=20 optional
  accept 92751

step "TURN IN [Detonation at a Distance] to Sprite Jumpsprocket in the Dwarven District." when game is forever and quest 92751 is active
  label: cp03_recover_spf92751_turnin
  goto "Stormwind City" 61.8 30.8 radius=20 optional
  turnin 92751

step "ACCEPT [Explosive Consultation] from Sprite Jumpsprocket. Carry to Alba Fairmoon at Sentinel Hill." when game is forever and quest 92751 is completed and quest 92752 is not completed and quest 92752 is not active
  label: cp03_recover_spf92752_accept
  goto "Stormwind City" 61.8 30.8 radius=20 optional
  accept 92752
  note: The next flight to Sentinel Hill in this chapter returns you to Alba Fairmoon. Skip the follow-up, Destruction in Deadmines, because it is a dungeon quest.

step "FLY Stormwind  to  Sentinel Hill (Stormwind City 66.3, 62.1)."
  label: book0341
  goto "Stormwind City" 66.3 62.1 radius=20 optional when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 optional when game is forever
  fly "Sentinel Hill"

step "TURN IN [The Defias Brotherhood] to Gryan Stoutmantle." when quest 141 is active
  label: book0342
  goto "Westfall" 56.3 47.5 radius=20 optional
  turnin 141

step "ACCEPT [The Defias Brotherhood] from Gryan Stoutmantle." when (quest 142 is not completed and quest 142 is not active) and quest 141 is completed
  label: book0343
  goto "Westfall" 56.3 47.5 radius=20 optional
  accept 142

step "TURN IN [Explosive Consultation] to Alba Fairmoon." when game is forever and quest 92752 is active
  label: spf07_92752_turnin
  goto "Westfall" 52.48 52.95 radius=20 optional
  turnin 92752
  note: Do not accept the follow-up, Destruction in Deadmines. It is a dungeon quest.

step "ACCEPT [The Coast Isn't Clear] from Captain Grayson if missed in Chapter 05." when (level >= 19 or (game is forever and level >= 10)) and quest 152 is not completed and quest 152 is not active
  label: cp16_coast_accept_152
  goto "Westfall" 30.0 86.0 radius=20 optional
  accept 152

step "KILL 7 Murloc Coastrunner around (43.8, 9.6) for [The Coast Isn't Clear]." when quest 152 is active and quest 152 is not complete
  label: book0324
  goto "Westfall" 43.8 9.6 radius=20 optional
  note: Circuit 2 | North-to-south coast. If The Coast Isn't Clear was accepted in Chapter 05, head north first; the lighthouse pickup above is recovery only.
  complete 152 objective=1 count=7

step "KILL 7 Murloc Warrior around (25.5, 50.2) for [The Coast Isn't Clear]." when quest 152 is active and quest 152 is not complete
  label: book0325
  goto "Westfall" 25.5 50.2 radius=20 optional
  complete 152 objective=2 count=7

step "Follow the farm tracks east from the western coast to Alexston Farmstead." when game is forever and level >= 14 and quest 79008 is not completed and quest 79008 is not active
  label: cp150_note_recovery_path
  goto "Westfall" 37.42 50.67 radius=20
  note: This is an early pickup recovery only. Stay on the farm tracks.

step "ACCEPT [... and that note you found] at the Burned-Out Remains." when game is forever and level >= 14 and quest 79008 is not completed and quest 79008 is not active
  label: cp150_note_recovery_accept
  goto "Westfall" 37.42 50.67 radius=20 optional
  accept 79008
  note: Click the remains by the wrecked cart. Deliver in the southern Barrens during Chapter 12.

step "KILL Defias Messenger around (44.5, 69.6) until you have 1 A Mysterious Message for [The Defias Brotherhood]. The Defias Messenger patrols the road between Moonbrook and the Dagger Hills." when quest 142 is active and quest 142 is not complete
  label: book0344
  goto "Westfall" 44.5 69.6 radius=20 optional
  note: Kill the Messenger on the Moonbrook road after the northern coastal objectives and before the southern lighthouse circuit. If the coastal quest is already finished, come here directly.
  complete 142

step "Southern coast murlocs" when quest 152 is active and quest 152 is not complete
  label: book0326
  goto "Westfall" 27.1 72.4 radius=20 optional
  complete 152 objective=3 count=7
  > KILL 7 Murloc Tidehunters.
  complete 152 objective=4 count=7
  > KILL 7 Murloc Oracles.

step "GRIND coastal murlocs for Captain Sander's Treasure Map only if you have not already found it. Continue until the map drops; the hidden treasure chain is required." when quest 136 is not completed and quest 136 is not active and item 1357 < 1
  label: book0328
  goto "Westfall" 28.0 69.0 radius=20 optional
  collect 1357

step "ACCEPT [The Coastal Menace] from Captain Grayson if missed in Chapter 05." when level >= 15 and quest 104 is not completed and quest 104 is not active
  label: cp16_coast_accept_104
  goto "Westfall" 30.0 86.0 radius=20 optional
  accept 104
  note: Recovery only. Pick this up at the lighthouse before hunting Old Murk-Eye if missed in Chapter 05.

step "KILL Old Murk-Eye and LOOT his scale for [The Coastal Menace]." when quest 104 is active and quest 104 is not complete
  label: spf07_104_obj
  goto "Westfall" 33.7 83.9 radius=20 optional
  complete 104
  note: Old Murk-Eye patrols the beach and shallows northeast of the lighthouse; pull him away from the Oracles. He is level 20; approach only when safe.

step "TURN IN [The Coastal Menace] to Captain Grayson." when (quest 104 is active) and quest 104 is complete
  label: spf07_104_turnin
  goto "Westfall" 30.0 86.0 radius=20 optional
  turnin 104

step "TURN IN [The Coast Isn't Clear] to Captain Grayson." when (quest 152 is active) and quest 152 is complete
  label: book0337
  goto "Westfall" 30.0 86.0 radius=20 optional
  turnin 152

step "ACCEPT [Keeper of the Flame] from Captain Grayson if missed in Chapter 05 and you have five Flasks of Oil." when quest 103 is not completed and quest 103 is not active and item 814 >= 5
  label: cp17_oil_accept
  goto "Westfall" 30.0 86.0 radius=20 optional
  accept 103

step "TURN IN [Keeper of the Flame] to Captain Grayson." when quest 103 is active and quest 103 is complete
  label: cp17_oil_turnin
  goto "Westfall" 30.0 86.0 radius=20 optional
  turnin 103

step "ACCEPT [Captain Sander's Hidden Treasure] by right-clicking Captain Sander's Treasure Map in your bags. [WHEN THE MAP DROPS]" when quest 136 is not completed and quest 136 is not active and item 1357 >= 1
  label: book0329
  note: Use the map as soon as it drops. Complete every treasure handoff before leaving Westfall.
  use 1357
  accept 136

step "TURN IN [Captain Sander's Hidden Treasure] at Captain's Footlocker." when quest 136 is active
  label: book0330
  goto "Westfall" 25.9 47.8 radius=20 optional
  turnin 136

step "ACCEPT [Captain Sander's Hidden Treasure] from Captain's Footlocker." when quest 138 is not completed and quest 138 is not active and quest 136 is completed
  label: book0331
  goto "Westfall" 25.9 47.8 radius=20 optional
  accept 138

step "TURN IN [Captain Sander's Hidden Treasure] at Broken Barrel." when quest 138 is active
  label: book0332
  goto "Westfall" 40.5 47.8 radius=20 optional
  turnin 138

step "ACCEPT [Captain Sander's Hidden Treasure] from Broken Barrel." when quest 139 is not completed and quest 139 is not active and quest 138 is completed
  label: book0333
  goto "Westfall" 40.5 47.8 radius=20 optional
  accept 139

step "TURN IN [Captain Sander's Hidden Treasure] at Old Jug." when quest 139 is active
  label: book0334
  goto "Westfall" 40.6 17.0 radius=20 optional
  turnin 139

step "ACCEPT [Captain Sander's Hidden Treasure] from Old Jug." when quest 140 is not completed and quest 140 is not active and quest 139 is completed
  label: book0335
  goto "Westfall" 40.6 17.0 radius=20 optional
  accept 140

step "TURN IN [Captain Sander's Hidden Treasure] at Locked Chest." when quest 140 is active
  label: book0336
  goto "Westfall" 26.0 16.9 radius=20 optional
  turnin 140

step "TURN IN [The Defias Brotherhood] to Gryan Stoutmantle." when (quest 142 is active) and quest 142 is complete
  label: book0345
  goto "Westfall" 56.3 47.5 radius=20 optional
  turnin 142
  note: SKIP [The Defias Brotherhood] escort follow-up (155) on the solo route; long escort into Moonbrook. If you independently chose it, complete it before turning in.
  note: In Forever, SKIP [My First Alchemy Set] and [My First Real Potion] (profession quests) if offered.

step "OPTIONAL: Follow the Defias Traitor only if you chose the escort independently." when quest 155 is active and quest 155 is not complete
  label: do155
  optional
  complete 155

step "TURN IN [The Defias Brotherhood] to Gryan Stoutmantle. Return to Gryan after the escort completes." when quest 155 is active and quest 155 is complete
  label: book0347
  optional
  goto "Westfall" 56.3 47.5 radius=20 optional
  turnin 155
  note: SKIP [The Defias Brotherhood] follow-up. VanCleef requires a dungeon group.

step "FLY Sentinel Hill  to  Stormwind  to  Lakeshire (56.6, 52.6)." when quest 144 is active or quest 145 is active or quest 146 is active or (quest 116 is active and (quest 116 is complete or item 1942 < 1))
  label: book0348
  goto "Westfall" 56.6 52.6 radius=20 optional
  note: Finish the messenger and Dry Times deliveries on this shared trip before Stormwind.
  fly "Lakeshire"

step "TURN IN [Messenger to Westfall] to Magistrate Solomon." when zone is "Redridge Mountains" and (quest 144 is active) and quest 144 is complete
  label: book0349
  goto "Redridge Mountains" 30.0 44.5 radius=20 optional when game is classic
  goto "Redridge Mountains" 24.9 44.45 radius=20 optional when game is forever
  turnin 144

step "ACCEPT [Messenger to Darkshire] from Magistrate Solomon." when level >= 18 and zone is "Redridge Mountains" and (quest 145 is not completed and quest 145 is not active) and quest 144 is completed
  label: book0350
  goto "Redridge Mountains" 30.0 44.5 radius=20 optional when game is classic
  goto "Redridge Mountains" 24.9 44.45 radius=20 optional when game is forever
  accept 145

step "Take the south road from Lakeshire through the Redridge/Duskwood pass to Darkshire (Duskwood 73.0, 44.0)." when zone is "Redridge Mountains" and (quest 145 is active or (quest 116 is active and item 1942 < 1))
  label: book0351
  goto "Duskwood" 73.0 44.0 radius=20

step "TURN IN [Messenger to Darkshire] to Lord Ello Ebonlocke." when zone is "Duskwood" and (quest 145 is active)
  label: book0352
  goto "Duskwood" 71.9 46.4 radius=20 optional
  turnin 145

step "ACCEPT [Messenger to Darkshire] from Lord Ello Ebonlocke." when zone is "Duskwood" and (quest 146 is not completed and quest 146 is not active) and quest 145 is completed
  label: book0354
  goto "Duskwood" 71.9 46.4 radius=20 optional
  accept 146

step "BUY a Bottle of Moonshine from Barkeep Hann at the Scarlet Raven Tavern." when zone is "Duskwood" and quest 116 is active and item 1942 < 1
  label: cp03_moonshine
  goto "Duskwood" 73.7 44.1 radius=20 optional when game is classic
  goto "Duskwood" 73.9 44.2 radius=20 optional when game is forever
  collect 1942 count=1 for=116
  > Buy 1 Bottle of Moonshine.
  note: If short of money, keep Dry Times active for a later Darkshire visit.

step "TAKE FP Felicia Maline, Darkshire (Duskwood 77.5, 44.3)." when zone is "Duskwood"
  label: book0353
  goto "Duskwood" 77.5 44.3 radius=20 optional
  taxi "Darkshire"

step "FLY Darkshire  to  Lakeshire (Duskwood 77.5, 44.3)." when zone is "Duskwood" 
  label: book0355
  goto "Duskwood" 77.5 44.3 radius=20 optional
  fly "Lakeshire"

step "TURN IN [Messenger to Darkshire] to Magistrate Solomon." when zone is "Redridge Mountains" and (quest 146 is active)
  label: book0356
  goto "Redridge Mountains" 30.0 44.5 radius=20 optional when game is classic
  goto "Redridge Mountains" 24.9 44.45 radius=20 optional when game is forever
  turnin 146

step "TURN IN [Dry Times] to Barkeep Daniels." when zone is "Redridge Mountains" and quest 116 is active and quest 116 is complete
  label: cp03_dry_times_turnin
  goto "Redridge Mountains" 26.5 44.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 21.5 44.1 radius=20 optional when game is forever
  turnin 116

step "FLY Lakeshire  to  Stormwind (30.6, 59.4)." when zone is "Redridge Mountains"
  label: book0357
  goto "Redridge Mountains" 30.6 59.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.5 59.41 radius=20 optional when game is forever
  note: Continue to Stormwind for Chapter 08.
  fly "Stormwind"

step "FLY Sentinel Hill to Stormwind if no messenger or Dry Times delivery remains on this route." when zone is "Westfall"
  label: cp16_direct_stormwind
  goto "Westfall" 56.6 52.6 radius=20 optional
  fly "Stormwind"

step "Arrive in Stormwind for the tram to Ironforge."
  label: spf07_arrive_stormwind
  enter "Stormwind City"

step "ACCEPT [The Corruption Abroad] from Argos Nightwhisper." when zone is "Stormwind City" and level >= 18 and quest 3765 is not active and quest 3765 is not completed
  label: cp04_retry_spf15_argos
  goto "Stormwind City" 36.25 67.61 radius=20 optional when game is forever
  goto "Stormwind City" 21.4 55.8 radius=20 optional when game is classic
  accept 3765
  note: Argos is in the Park. Carry his message to Gershala in Auberdine.

step "ACCEPT [Reading Room] from Roy Lewells" when game is forever and level >= 13 and quest 97234 is not completed and quest 97234 is not active
  label: cp04_retry_spf97234_accept
  goto "Stormwind City" 38.84 62.33 radius=20 optional
  accept 97234

step "TURN IN [Reading Room] to Donyal Tovald" when game is forever and quest 97234 is active
  label: cp04_retry_spf97234_turnin
  goto "Stormwind City" 75.06 30.12 radius=20 optional
  turnin 97234
  note: Enter Stormwind Keep.

step "ACCEPT [Shelf Picked] from Donyal Tovald" when game is forever and quest 97237 is not completed and quest 97237 is not active and quest 97234 is completed
  label: cp04_retry_spf97237_accept
  goto "Stormwind City" 75.06 30.12 radius=20 optional
  accept 97237

step "Collect four volumes inside Stormwind Keep" when game is forever and quest 97237 is active and quest 97237 is not complete
  label: cp04_retry_spf97237_complete
  goto "Stormwind City" 75.62 30.49 radius=20 optional
  complete 97237 objective=2
  > Collect Trollbane Conquests
  goto "Stormwind City" 76.06 30.96 radius=20 optional
  complete 97237 objective=1
  > Collect Field Accounts of Horde Razings
  goto "Stormwind City" 76.43 30.44 radius=20 optional
  complete 97237 objective=3
  > Collect The Forsaken Ally
  goto "Stormwind City" 76.28 29.17 radius=20 optional
  complete 97237 objective=4
  > Collect Cycles of Morality

step "TURN IN [Shelf Picked] to Roy Lewells" when game is forever and quest 97237 is active and quest 97237 is complete
  label: cp04_retry_spf97237_turnin
  goto "Stormwind City" 38.84 62.33 radius=20 optional
  turnin 97237

step "ACCEPT [Business in Auberdine] from Borgus Steelhand" when game is forever and level >= 13 and quest 97894 is not active and quest 97894 is not completed
  label: cp04_retry_spf_full_97894_accept
  goto "Stormwind City" 59.4 34.25 radius=20 optional
  accept 97894
]])
