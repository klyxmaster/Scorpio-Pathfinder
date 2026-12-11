ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 7029 "Vyletongue Corruption"
  quest 7044 "Legends of Maraudon"
  quest 7046 "The Scepter of Celebras"
  quest 7067 "The Pariah's Instructions"
  quest 93404 "Rot and Regret"
  quest 93594 "Word of the Woods"
  npc 11823 "Vark Battlescar"
  npc 13697 "Cavindra"
  npc 13716 "Celebras the Redeemed"
  npc 13717 "Centaur Pariah"
  npc 254674 "Woodwyrd"

guide h-maraudon-foulspore-cavern-orange
title: Maraudon (Foulspore Cavern, Orange) (45-53)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 45-53
version: 2

step "About this guide"
  label: dq001
  > Maraudon, levels 45-53. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Vyletongue Corruption], [The Pariah's Instructions], [Legends of Maraudon], [The Scepter of Celebras], [Rot and Regret].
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

step "ACCEPT [Legends of Maraudon] from Cavindra" when quest 7044 is not active and quest 7044 is not completed and level >= 41
  label: dq004
  accept 7044
  goto "Desolace" 32.10 63.96
  > Recover the two parts of the Scepter of Celebras: the Celebrian Rod and the Celebrian Diamond.

step "ACCEPT [The Pariah's Instructions] from Centaur Pariah" when quest 7067 is not active and quest 7067 is not completed and level >= 39
  label: dq005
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
  goto "Desolace" 29.39 64.03 radius=7

step "Run up the stairs"
  label: s0006
  goto "Desolace" 31.30 64.06 radius=10

step "Follow the path"
  label: s0007
  goto "Desolace" 34.29 65.57 radius=10

step "Follow the path"
  label: s0008
  goto "Desolace" 35.14 62.71 radius=7

step "Enter the Maraudon (Foulspore Cavern - Orange) Dungeon with Your Group"
  label: s0009
  enter "Maraudon"
  > Quest items and kills you collect while clearing:
  > [Rot and Regret] Vial of Earth Song Water
  > [The Pariah's Instructions] Amulet of Union
  > [Vyletongue Corruption] Filled Cerulean Vial
  > [Vyletongue Corruption] Noxxious Scion

step "TALK to Woodwyrd for [Rot and Regret]" when quest 93404 is active
  label: dq006
  complete 93404 objective=1

step "KILL Noxxion"
  label: s0010
  > Noxxion will use "Toxic Volley" which will deal damage to the entire group.
  > During the fight, he will split into tiny versions of himself which need to be killed before you can resume damaging him again.

step "LOOT Celebrian Rod from Noxxion for [Legends of Maraudon]" when quest 7044 is active
  label: dq007
  complete 7044 objective=2

step "KILL Razorlash##"
  label: s0012
  > Razorlash uses the "Cleave" ability, so ranged sould stand at max range to avoid additional damage to the group.
  > It will also use the "Puncture" ability which will deal heavy damage to its target.

step "FINISH quest kills and loot from the trash" when quest 7029 is active or quest 7067 is active or quest 93404 is active
  label: dq008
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
  label: dq009
  leave "Maraudon"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Vyletongue Corruption] to Vark Battlescar" when quest 7029 is active and quest 7029 is complete
  label: dq010
  turnin 7029
  goto "Desolace" 23.22 70.33

step "TURN IN [The Pariah's Instructions] to Centaur Pariah" when quest 7067 is active and quest 7067 is complete
  label: dq011
  turnin 7067
  goto "Desolace" 50.42 86.65

step "TURN IN [Legends of Maraudon] to Celebras the Redeemed" when quest 7044 is active and quest 7044 is complete
  label: dq012
  turnin 7044

step "TURN IN [Rot and Regret] to Woodwyrd" when quest 93404 is active and quest 93404 is complete
  label: dq013
  turnin 93404

step "ACCEPT [The Scepter of Celebras] from Celebras the Redeemed" when quest 7046 is not active and quest 7046 is not completed and level >= 41 and quest 7044 is completed
  label: dq014
  accept 7046
  > Assist Celebras the Redeemed while he creates the Scepter of Celebras.

step "TURN IN [The Scepter of Celebras] to Celebras the Redeemed" when quest 7046 is active
  label: dq015
  turnin 7046
]])
