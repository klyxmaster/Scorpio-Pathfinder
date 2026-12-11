ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 5722 "Searching for the Lost Satchel"
  quest 5723 "Testing an Enemy's Strength"
  quest 5724 "Returning the Lost Satchel"
  quest 5725 "The Power to Destroy..."
  quest 5727 "Hidden Enemies"
  quest 5728 "Hidden Enemies"
  quest 5761 "Slaying the Beast"
  npc 2425 "Varimathras"
  npc 3216 "Neeru Fireblade"
  npc 4949 "Thrall"
  npc 11833 "Rahauro"
  npc 11834 "Maur Grimtotem"

guide h-ragefire-chasm
title: Ragefire Chasm (13-18)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 13-18
version: 2

step "About this guide"
  label: dq001
  > Ragefire Chasm, levels 13-18. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Testing an Enemy's Strength], [Searching for the Lost Satchel], [Returning the Lost Satchel], [The Power to Destroy...], [Hidden Enemies], [Slaying the Beast].
  > Boss steps need a click after the kill.

step "ACCEPT [Testing an Enemy's Strength] from Rahauro" when quest 5723 is not active and quest 5723 is not completed and level >= 9
  label: dq002
  accept 5723
  goto "Thunder Bluff" 70.14 29.52
  > Search Orgrimmar for Ragefire Chasm, then kill 8 Ragefire Troggs and 8 Ragefire Shaman before returning to Rahauro in Thunder Bluff.

step "ACCEPT [Searching for the Lost Satchel] from Rahauro" when quest 5722 is not active and quest 5722 is not completed and level >= 9
  label: dq003
  accept 5722
  goto "Thunder Bluff" 70.14 29.52
  > Search Ragefire Chasm for Maur Grimtotem's corpse and search it for any items of interest.

step "ACCEPT [The Power to Destroy...] from Varimathras" when quest 5725 is not active and quest 5725 is not completed and level >= 9
  label: dq004
  accept 5725
  goto "Undercity" 56.25 92.20
  > Bring the books Spells of Shadow and Incantations from the Nether to Varimathras in Undercity.

step "ACCEPT [Hidden Enemies] from Thrall" when quest 5728 is not active and quest 5728 is not completed and level >= 9 and quest 5727 is completed
  label: dq005
  accept 5728
  goto "Orgrimmar" 31.73 37.82
  > Needs the earlier quest [Hidden Enemies] done first. This step stays hidden until then.
  > Kill Bazzalan and Jergosh the Invoker before returning to Thrall in Orgrimmar.

step "ACCEPT [Slaying the Beast] from Neeru Fireblade" when quest 5761 is not active and quest 5761 is not completed and level >= 9
  label: dq006
  accept 5761
  goto "Orgrimmar" 49.47 50.59
  > Enter Ragefire Chasm and slay Taragaman the Hungerer, then bring his heart back to Neeru Fireblade in Orgrimmar.

step "Enter the Ragefire Chasm Dungeon with Your Group"
  label: s0001
  enter "Ragefire Chasm"
  > Quest items and kills you collect while clearing:
  > [Testing an Enemy's Strength] Ragefire Shaman
  > [Testing an Enemy's Strength] Ragefire Trogg
  > [The Power to Destroy...] Incantations from the Nether
  > [The Power to Destroy...] Spells of Shadow

step "TURN IN [Searching for the Lost Satchel] to Maur Grimtotem" when quest 5722 is active
  label: dq007
  turnin 5722

step "ACCEPT [Returning the Lost Satchel] from Maur Grimtotem" when quest 5724 is not active and quest 5724 is not completed and level >= 9 and quest 5722 is completed
  label: dq008
  accept 5724
  > Take the Grimtotem Satchel to Rahauro in Thunder Bluff.

step "KILL Oggleflint"
  label: s0002
  > Oggleflint has two guards so CC one before pulling, if able.
  > The tank should keep him facing away from the rest of the group to avoid his "Cleave" ability.
  > Kill the adds and then focus on killing Oggleflint.

step "KILL Taragaman the Hungerer"
  label: s0004
  > The tank should keep him away from the edges of the platform to avoid being knocked into the lava from his "Uppercut" ability.
  > The healer and DPS should stay as far away as possible to avoid damage from his "Fire Nova" ability, if possible.

step "LOOT Taragaman the Hungerer's Heart from Taragaman the Hungerer for [Slaying the Beast]" when quest 5761 is active
  label: dq009
  complete 5761

step "KILL Jergosh the Invoker"
  label: s0006
  > Jergosh has two guards with him so CC one before pulling, if able.
  > Kill the adds and then focus on killing Jergosh.

step "KILL Jergosh the Invoker for [Hidden Enemies]" when quest 5728 is active
  label: dq010
  complete 5728 objective=2

step "KILL Bazzalan"
  label: s0008
  > The Searing Blade Cultist to the right of the boss can be pulled by itself and should be killed before pulling the boss.
  > CC the second Searing Blade Cultist and then focus on kill Bazzalan.

step "KILL Bazzalan for [Hidden Enemies]" when quest 5728 is active
  label: dq011
  complete 5728 objective=1

step "FINISH quest kills and loot from the trash" when quest 5723 is active or quest 5725 is active
  label: dq012
  complete 5723 objective=1 when quest 5723 is active
  complete 5723 objective=2 when quest 5723 is active
  complete 5725 objective=1 when quest 5725 is active
  complete 5725 objective=2 when quest 5725 is active
  > KILL Ragefire Trogg [Testing an Enemy's Strength]
  > KILL Ragefire Shaman [Testing an Enemy's Strength]
  > LOOT Spells of Shadow [The Power to Destroy...]
  > LOOT Incantations from the Nether [The Power to Destroy...]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Ragefire Chasm" when zone is "Ragefire Chasm"
  label: dq013
  leave "Ragefire Chasm"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Testing an Enemy's Strength] to Rahauro" when quest 5723 is active and quest 5723 is complete
  label: dq014
  turnin 5723
  goto "Thunder Bluff" 70.14 29.52

step "TURN IN [Returning the Lost Satchel] to Rahauro" when quest 5724 is active
  label: dq015
  turnin 5724
  goto "Thunder Bluff" 70.14 29.52

step "TURN IN [The Power to Destroy...] to Varimathras" when quest 5725 is active and quest 5725 is complete
  label: dq016
  turnin 5725
  goto "Undercity" 56.25 92.20

step "TURN IN [Slaying the Beast] to Neeru Fireblade" when quest 5761 is active and quest 5761 is complete
  label: dq017
  turnin 5761
  goto "Orgrimmar" 49.47 50.59

step "TURN IN [Hidden Enemies] to Thrall" when quest 5728 is active and quest 5728 is complete
  label: dq018
  turnin 5728
  goto "Orgrimmar" 31.73 37.82
]])
