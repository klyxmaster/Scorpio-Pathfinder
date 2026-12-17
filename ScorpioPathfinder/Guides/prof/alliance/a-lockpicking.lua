ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 2281 "Redridge Rendezvous"
  quest 2282 "Alther's Mill"

guide a-lockpicking
title: Lockpicking (1-300)
group: Scorpio Professions
games: forever
faction: alliance
classes: rogue
levels: 1-300
version: 2

step "Lockpicking • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Rogues only. Stay within your level cap. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. Pick Lock has no rank-training ladder; your cap is five times your character level (80 at 16, 100 at 20, 150 at 30, 225 at 45, 300 at 60).

step "Reach character level 16 to learn Pick Lock." when level < 16
  label: prof_level20
  note: Return to leveling, then reopen this guide.

step "Train Pick Lock with a rogue trainer at level 16. Bring Thieves’ Tools." when level >= 16 and skill "Lockpicking" < 1
  label: prof_learn
  goto "Stormwind City" 77.43 65.31 radius=20 optional
  note: Train Pick Lock (spell 1804) at any Rogue trainer from level 16. Keep Thieves’ Tools in your bags; they are reusable.

step "ACCEPT [Redridge Rendezvous] from Renzik the Shiv." when level >= 16 and skill "Lockpicking" < 101 and quest 2281 is not active and quest 2281 is not completed
  label: prof_accept2281
  optional
  goto "Stormwind City" 78.29 71.14 radius=20 optional
  accept 2281

step "TURN IN [Redridge Rendezvous] to Lucius." when quest 2281 is active and quest 2281 is complete
  label: prof_turnin2281
  goto "Redridge Mountains" 22.97 52.04 radius=20 optional
  turnin 2281

step "ACCEPT [Alther's Mill] from Lucius." when quest 2281 is completed and level >= 16 and skill "Lockpicking" < 101 and quest 2282 is not active and quest 2282 is not completed
  label: prof_accept2282
  optional
  goto "Redridge Mountains" 22.97 52.04 radius=20 optional
  accept 2282

step "Practice to 100 on the lockboxes at Alther's Mill." when skill "Lockpicking" < 100
  label: prof_boxes
  goto "Redridge Mountains" 46.46 45.13 radius=20 optional
  note: Practice on ordinary lockboxes, avoiding the level 19-20 spiders. Open Lucius’s quest box at 25 skill if on the quest. Stop at your current character cap; if capped below 100, finish the quest and return after leveling.

step "Collect 1 Token of Thievery." when quest 2282 is active and quest 2282 is not complete and item 7871 < 1
  label: prof_item7871
  goto "Redridge Mountains" 46.95 44.69 radius=20 optional
  collect 7871 count=1
  note: Open Lucius's Lockbox.

step "Check the quest item." when quest 2282 is active and quest 2282 is not complete
  label: prof_finish2282
  complete 2282

step "TURN IN [Alther's Mill] to Lucius." when quest 2282 is active and quest 2282 is complete
  label: prof_turnin2282
  goto "Redridge Mountains" 22.97 52.04 radius=20 optional
  turnin 2282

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
  note: Profession progression completed. Resume your Alliance leveling guide from the guide list.
]])
