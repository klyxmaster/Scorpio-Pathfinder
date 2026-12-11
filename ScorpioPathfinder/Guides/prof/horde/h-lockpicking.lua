ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 2379 "Zando'zan"
  quest 2382 "Wrenix of Ratchet"
  quest 2381 "Plundering the Plunderers"

guide h-lockpicking
title: Lockpicking (1-300)
group: Scorpio Professions
games: forever
faction: horde
classes: rogue
levels: 1-300
version: 2

step "Lockpicking • Horde • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Rogues only. Stay within your level cap.

step "Train Pick Lock with a rogue trainer at level 20. Bring Thieves’ Tools." when skill "Lockpicking" < 1
  label: prof_learn
  goto "Orgrimmar" 43.90 54.63 radius=20 optional

step "ACCEPT [Zando'zan] from Shenthul." when level >= 20 and skill "Lockpicking" < 101 and quest 2379 is not active and quest 2379 is not completed
  label: prof_accept2379
  optional
  goto "Orgrimmar" 43.05 53.74 radius=20 optional
  accept 2379

step "TURN IN [Zando'zan] to Zando'zan." when quest 2379 is active and quest 2379 is complete
  label: prof_turnin2379
  goto "Orgrimmar" 42.73 52.95 radius=20 optional
  turnin 2379

step "ACCEPT [Wrenix of Ratchet] from Zando'zan." when quest 2379 is completed and level >= 20 and skill "Lockpicking" < 101 and quest 2382 is not active and quest 2382 is not completed
  label: prof_accept2382
  optional
  goto "Orgrimmar" 42.73 52.95 radius=20 optional
  accept 2382

step "TURN IN [Wrenix of Ratchet] to Wrenix." when quest 2382 is active and quest 2382 is complete
  label: prof_turnin2382
  goto "The Barrens" 63.07 36.32 radius=20 optional
  turnin 2382

step "ACCEPT [Plundering the Plunderers] from Wrenix." when quest 2382 is completed and level >= 20 and skill "Lockpicking" < 101 and quest 2381 is not active and quest 2381 is not completed
  label: prof_accept2381
  optional
  goto "The Barrens" 63.07 36.32 radius=20 optional
  accept 2381

step "Collect 1 Thieves' Tools." when quest 2381 is active and quest 2381 is not complete and item 5060 < 1
  label: prof_item5060
  goto "The Barrens" 63.12 36.32 radius=20 optional
  collect 5060 count=1
  note: Ask the apparatus beside Wrenix for supplies.

step "Collect 1 E.C.A.C.." when quest 2381 is active and quest 2381 is not complete and item 7970 < 1
  label: prof_item7970
  goto "The Barrens" 63.12 36.32 radius=20 optional
  collect 7970 count=1

step "Practice to 100 on Buccaneer strongboxes aboard the ship south of Ratchet." when skill "Lockpicking" < 100
  label: prof_boxes
  goto "The Barrens" 65.06 45.43 radius=20 optional

step "Collect 1 Southsea Treasure." when quest 2381 is active and quest 2381 is not complete and item 7968 < 1
  label: prof_item7968
  goto "The Barrens" 64.95 45.44 radius=20 optional
  collect 7968 count=1
  note: Use E.C.A.C. on Polly at the Jewel of the Southsea.

step "Check the quest item." when quest 2381 is active and quest 2381 is not complete
  label: prof_finish2381
  complete 2381

step "TURN IN [Plundering the Plunderers] to Wrenix." when quest 2381 is active and quest 2381 is complete
  label: prof_turnin2381
  goto "The Barrens" 63.07 36.32 radius=20 optional
  turnin 2381

step "Search the Zoram Strand shallows for waterlogged footlockers." when skill "Lockpicking" < 150
  label: prof_lock150
  goto "Ashenvale" 11.90 30.15 radius=20 optional
  note: Aim for 150. If capped, gain character levels before continuing.

step "Check the upper floors of Angor Fortress for dented footlockers." when skill "Lockpicking" < 200
  label: prof_lock200
  goto "Badlands" 42.29 27.96 radius=20 optional
  note: Aim for 200. If capped, gain character levels before continuing.

step "Pick sturdy junkboxes or check the Slag Pit for footlockers." when skill "Lockpicking" < 250
  label: prof_lock250
  goto "Searing Gorge" 41.38 53.89 radius=20 optional
  note: Aim for 250. If capped, gain character levels before continuing.

step "Pick heavy junkboxes from high-level humanoids. Avoid elite camps." when skill "Lockpicking" < 300
  label: prof_lock300
  note: Aim for 300. If capped, gain character levels before continuing.

step "Check Lockpicking in your skill list."
  label: prof_end
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Horde leveling guide from the guide list.
]])
