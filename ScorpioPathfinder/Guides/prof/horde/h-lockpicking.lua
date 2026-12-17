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
  note: Skill targets hide when met. Advance trainer and advice steps manually. Rogues only. Stay within your level cap. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. Pick Lock has no rank-training ladder; your cap is five times your character level (80 at 16, 100 at 20, 150 at 30, 225 at 45, 300 at 60).

step "Reach character level 16 to learn Pick Lock." when level < 16
  label: prof_level20
  note: Return to leveling, then reopen this guide.

step "Train Pick Lock with a rogue trainer at level 16. Bring Thieves’ Tools." when level >= 16 and skill "Lockpicking" < 1
  label: prof_learn
  goto "Orgrimmar" 43.90 54.63 radius=20 optional
  note: Train Pick Lock (spell 1804) at any Rogue trainer from level 16. Keep Thieves’ Tools in your bags; they are reusable.

step "ACCEPT [Zando'zan] from Shenthul." when level >= 16 and skill "Lockpicking" < 101 and quest 2379 is not active and quest 2379 is not completed
  label: prof_accept2379
  optional
  goto "Orgrimmar" 43.05 53.74 radius=20 optional
  accept 2379

step "TURN IN [Zando'zan] to Zando'zan." when quest 2379 is active and quest 2379 is complete
  label: prof_turnin2379
  goto "Orgrimmar" 42.73 52.95 radius=20 optional
  turnin 2379

step "ACCEPT [Wrenix of Ratchet] from Zando'zan." when quest 2379 is completed and level >= 16 and skill "Lockpicking" < 101 and quest 2382 is not active and quest 2382 is not completed
  label: prof_accept2382
  optional
  goto "Orgrimmar" 42.73 52.95 radius=20 optional
  accept 2382

step "TURN IN [Wrenix of Ratchet] to Wrenix." when quest 2382 is active and quest 2382 is complete
  label: prof_turnin2382
  goto "The Barrens" 63.07 36.32 radius=20 optional
  turnin 2382

step "ACCEPT [Plundering the Plunderers] from Wrenix." when quest 2382 is completed and level >= 16 and skill "Lockpicking" < 101 and quest 2381 is not active and quest 2381 is not completed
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
  goto "The Barrens" 65.09 45.40 radius=20 optional
  note: Use ordinary strongboxes, not the Jewel of the Southsea unless on the quest with E.C.A.C. Stop at your current character cap; if capped below 100, finish the quest and return after leveling.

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

step "Search the Zoram Strand shore for waterlogged footlockers." when skill "Lockpicking" < 150
  label: prof_lock150
  goto "Ashenvale" 11.91 30.12 radius=20 optional
  note: Start with shore footlockers (70); the underwater version requires 110. Aim for 150 at character level 30. If capped, resume leveling first.

step "Check the upper floors of Angor Fortress for dented footlockers." when skill "Lockpicking" < 200
  label: prof_lock200
  goto "Badlands" 42.13 28.09 radius=20 optional
  note: Start at the upper floor (150), then move downstairs for the 175-skill lockers. Continue here up to 200; you can also stay until 225.

step "Continue Angor Fortress downstairs or open Sturdy Junkboxes to reach 225." when skill "Lockpicking" < 225
  label: prof_lock225
  note: Lower-floor footlockers require 175. Sturdy Junkboxes also require 175. Stop at your current character-level cap; 225 needs level 45.

step "Pick Dented Footlockers at Lost Rigger Cove in Tanaris." when skill "Lockpicking" < 250
  label: prof_lock250
  goto "Tanaris" 72.31 47.10 radius=20 optional
  note: The Dented Footlockers at Lost Rigger Cove require 225. Use stealth near pirates; avoid elite camps. Aim for 250 at character level 50.

step "Pick Pocket Scarlet Knights or other ordinary level 50+ humanoids for Heavy Junkboxes." when skill "Lockpicking" < 300
  label: prof_lock300
  goto "Western Plaguelands" 50.42 41.11 radius=20 optional
  note: Pick Pocket ordinary level-50+ humanoids to obtain Heavy Junkboxes, which require 250. The waypoint is a mapped ordinary Scarlet Knight spawn (54-55); stay outside dangerous camps, reset stealth, or use other eligible humanoids. Open the boxes until 300 at level 60; do not enter elite Tyr’s Hand just to skill up. If capped, return to leveling.

step "Lockpicking is at 300." when skill "Lockpicking" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Horde leveling guide from the guide list.
]])
