ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 7029 "Vyletongue Corruption"
  quest 7067 "The Pariah's Instructions"
  quest 93404 "Rot and Regret"
  quest 93594 "Word of the Woods"
  npc 11823 "Vark Battlescar"
  npc 13717 "Centaur Pariah"
  npc 254674 "Woodwyrd"

guide h-maraudon-poison-falls-inner
title: Maraudon (Poison Falls, Inner) (48-57)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 48-57
version: 2

step "About this guide"
  label: dq001
  > Maraudon, levels 48-57. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Vyletongue Corruption], [The Pariah's Instructions], [Rot and Regret].
  > Boss steps need a click after the kill.

step "ACCEPT [Rot and Regret] from Woodwyrd" when quest 93404 is not active and quest 93404 is not completed and level >= 35 and quest 93594 is completed
  label: dq002
  accept 93404
  > Needs the earlier quest [Word of the Woods] done first. This step stays hidden until then.
  > Venture to Maraudon and recover a Vial of Earth Song Water and return it to Woodwyrd at the Forlorn Gardens in Desolace.

step "ACCEPT [Vyletongue Corruption] from Vark Battlescar" when quest 7029 is not active and quest 7029 is not completed and level >= 41
  label: dq003
  accept 7029
  goto "Desolace" 23.22 70.33
  > Fill the Coated Cerulean Vial at the orange crystal pool in Maraudon.

step "ACCEPT [The Pariah's Instructions] from Centaur Pariah" when quest 7067 is not active and quest 7067 is not completed and level >= 39
  label: dq004
  accept 7067
  goto "Desolace" 50.42 86.65
  > Read the Pariah's Instructions. Afterwards, obtain the Amulet of Union from Maraudon and return it to the Centaur Pariah in southern Desolace.

step "click Stone Door"
  label: s0001

step "Enter the building"
  label: s0002
  goto "Desolace" 29.11 62.56 radius=5

step "Jump down here"
  label: s0003
  goto "Desolace" 28.06 64.21 radius=7

step "Jump down here"
  label: s0004
  goto "Desolace" 27.84 62.83

step "Follow the path"
  label: s0005
  goto "Desolace" 29.32 61.24 radius=7

step "Follow the path"
  label: s0006
  goto "Desolace" 29.67 58.58 radius=7

step "Enter the Maraudon - Purple Dungeon with Your Group"
  label: s0007
  enter "Maraudon"
  > Quest items and kills you collect while clearing:
  > [Rot and Regret] Vial of Earth Song Water
  > [The Pariah's Instructions] Amulet of Union
  > [Vyletongue Corruption] Filled Cerulean Vial
  > [Vyletongue Corruption] Noxxious Scion

step "TALK to Woodwyrd for [Rot and Regret]" when quest 93404 is active
  label: dq005
  complete 93404 objective=1

step "KILL Meshlok the Harvester"
  label: s0008
  > Meshlock patrols the waters near the start.
  > This is a rare mob that may not be available.
  > Ranged should stay spread out and it should be tanked away from the group.
  > Earth Shock can interrupt spellcasting.

step "KILL Celebras the Cursed"
  label: s0010
  > The tank should pick up Corrupt Forces of Nature whenever they spawn.
  > Focus on killing Celebras first.
  > Interrupt Wrath whenever possible.

step "FINISH quest kills and loot from the trash" when quest 7029 is active or quest 7067 is active or quest 93404 is active
  label: dq006
  complete 7029 objective=1 when quest 7029 is active
  complete 7029 objective=2 when quest 7029 is active
  complete 7067 when quest 7067 is active
  complete 93404 objective=2 when quest 93404 is active
  > KILL Noxxious Scion [Vyletongue Corruption]
  > LOOT Filled Cerulean Vial [Vyletongue Corruption]
  > LOOT Amulet of Union [The Pariah's Instructions]
  > LOOT Vial of Earth Song Water [Rot and Regret]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Maraudon" when zone is "Maraudon"
  label: dq007
  leave "Maraudon"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Vyletongue Corruption] to Vark Battlescar" when quest 7029 is active and quest 7029 is complete
  label: dq008
  turnin 7029
  goto "Desolace" 23.22 70.33

step "TURN IN [The Pariah's Instructions] to Centaur Pariah" when quest 7067 is active and quest 7067 is complete
  label: dq009
  turnin 7067
  goto "Desolace" 50.42 86.65

step "TURN IN [Rot and Regret] to Woodwyrd" when quest 93404 is active and quest 93404 is complete
  label: dq010
  turnin 93404
]])
