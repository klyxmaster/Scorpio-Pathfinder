ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1451 "Silithus"
  quest 8304 "Dearest Natalia"
  quest 8320 "Twilight Geolords"
  quest 8321 "Vyral the Vile"

guide h-28-silithus
title: Chapter 28: Silithus, Post-60 Exploration (Level 60)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 60-60
version: 7

step "Start at Cenarion Hold after Chapter 27, level 60. If still in Moonglade, fly to Silithus before beginning." when level >= 60
  label: start
  goto "Silithus" 50.6 34.4 radius=20

step "ACCEPT [Twilight Geolords] from Huum Wildmane." when (level >= 60 and quest 8320 is not completed) and quest 8320 is not active
  label: book0001
  goto "Silithus" 48.6 37.9 radius=20 optional
  accept 8320

step "KILL 10 Twilight Geolords near Twilight Post; keep any extra Encrypted Twilight Texts." when quest 8320 is active
  label: book0002
  goto "Silithus" 25.9 35 radius=20 optional
  complete 8320 when quest 8320 is active

step "TURN IN [Twilight Geolords] to Huum Wildmane." when (quest 8320 is active) and quest 8320 is complete
  label: book0003
  goto "Silithus" 48.6 37.9 radius=20 optional
  turnin 8320

step "ACCEPT [Vyral the Vile] from Huum Wildmane; dangerous cave follow-up, only attempt if safely soloable." when (level >= 60 and quest 8320 is completed and quest 8321 is not completed) and quest 8321 is not active
  label: book0004
  goto "Silithus" 48.6 37.9 radius=20 optional
  optional
  accept 8321

step "Approach Twilight's Run at the base of Staghelm Point." when quest 8321 is active and quest 8321 is not complete
  label: run_mouth
  goto "Silithus" 70.1 16.2 radius=20
  note: Clear the guards outside first. Leave yourself room to retreat.

step "Follow the passage toward the first fork." when quest 8321 is active and quest 8321 is not complete
  label: run_ledge
  goto "Silithus" 71.0 14.4 radius=20
  note: Clear the approach and take the right fork. Avoid jumping from the ledge. If already at the fork, press Next.

step "KILL Vyral the Vile inside Twilight's Run and loot Vyral's Signet Ring. Beware elite Twilight Overlords; do not force the cave if unable to avoid them." when (quest 8321 is active) and quest 8321 is not complete
  label: book0005
  goto "Silithus" 72.4 15.6 radius=20 optional
  optional
  collect 20466 count=1 for=8321 when quest 8321 is active

step "Return to the fork. Stay on the ledge." when quest 8321 is active and quest 8321 is complete and subzone is "Twilight's Run"
  label: run_back
  goto "Silithus" 71 14.4 radius=20

step "Retrace your steps to the mouth of Twilight's Run." when (quest 8321 is complete) and (subzone is "Twilight's Run")
  label: run_exit
  goto "Silithus" 70.1 16.2 radius=20

step "TURN IN [Vyral the Vile] to Huum Wildmane." when (quest 8321 is active) and quest 8321 is complete
  label: book0006
  goto "Silithus" 48.6 37.9 radius=20 optional
  optional
  turnin 8321

step "SKIP [Dearest Natalia] on the solo route. Elite-tagged investigation." when (level >= 60 and quest 8304 is not completed) and quest 8304 is not active
  label: nataliaAccept
  goto "Silithus" 49.2 34.2 radius=20 optional
  note: Accept manually only if you choose this detour.

step "Ask Frankal Stonebridge about Natalia. Finish the conversation." when quest 8304 is active and quest 8304 is not complete
  label: nataliaTalk
  goto "Silithus" 41 88 radius=20 optional
  complete 8304 objective=1

step "Question Rutgar Glyphshaper at the same camp." when quest 8304 is active and quest 8304 is not complete
  label: do83042
  goto "Silithus" 41 88 radius=20 optional
  complete 8304 objective=2

step "TURN IN [Dearest Natalia] to Commander Mar'alith." when (quest 8304 is active) and quest 8304 is complete
  label: nataliaTurn
  goto "Silithus" 49.2 34.2 radius=20 optional
  turnin 8304

step "The subsequent Natalia and The Calling quests lead into dangerous elite hive content. Save those for group or appropriate solo capability rather than forcing them."
  label: nataliaDefer

step "EXPLORATION COMPLETE: continue with any available post-60 or profession guides. No dungeon or raid was required for the 1-60 route."
  label: finish
]])
