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
  note: Skill targets hide when met. Advance trainer and advice steps manually. Rogues only. Stay within your level cap.

step "Train Pick Lock with a rogue trainer at level 20. Bring Thieves’ Tools." when skill "Lockpicking" < 1
  label: prof_learn
  goto "Stormwind City" 77.43 65.31 radius=20 optional

step "ACCEPT [Redridge Rendezvous] from Renzik the Shiv." when level >= 20 and skill "Lockpicking" < 101 and quest 2281 is not active and quest 2281 is not completed
  label: prof_accept2281
  optional
  goto "Stormwind City" 78.29 71.14 radius=20 optional
  accept 2281

step "TURN IN [Redridge Rendezvous] to Lucius." when quest 2281 is active and quest 2281 is complete
  label: prof_turnin2281
  goto "Redridge Mountains" 22.97 52.04 radius=20 optional
  turnin 2281

step "ACCEPT [Alther's Mill] from Lucius." when quest 2281 is completed and level >= 20 and skill "Lockpicking" < 101 and quest 2282 is not active and quest 2282 is not completed
  label: prof_accept2282
  optional
  goto "Redridge Mountains" 22.97 52.04 radius=20 optional
  accept 2282

step "Practice to 100 on the lockboxes at Alther's Mill." when skill "Lockpicking" < 100
  label: prof_boxes
  goto "Redridge Mountains" 46.95 44.69 radius=20 optional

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
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Alliance leveling guide from the guide list.
]])
