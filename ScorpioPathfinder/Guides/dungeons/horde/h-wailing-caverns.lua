ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 865 "Raptor Horns"
  quest 914 "Leaders of the Fang"
  quest 962 "Serpentbloom"
  quest 1486 "Deviate Hides"
  quest 1487 "Deviate Eradication"
  quest 1490 "Nara Wildmane"
  quest 1491 "Smart Drinks"
  quest 6981 "The Glowing Shard"
  npc 3419 "Apothecary Zamah"
  npc 3446 "Mebok Mizzyrix"
  npc 5767 "Nalpak"
  npc 5768 "Ebru"
  npc 5770 "Nara Wildmane"
  npc 8418 "Falla Sagewind"
  item 10441 "Glowing Shard"

guide h-wailing-caverns
title: Wailing Caverns (15-25)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 15-25
version: 2

step "About this guide"
  label: dq001
  > Wailing Caverns, levels 15-25. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Deviate Hides], [Serpentbloom], [Smart Drinks], [Deviate Eradication], [Leaders of the Fang], [The Glowing Shard].
  > Boss steps need a click after the kill.

step "ACCEPT [Deviate Hides] from Nalpak" when quest 1486 is not active and quest 1486 is not completed and level >= 13
  label: dq002
  accept 1486
  goto "The Barrens" 45.99 35.66
  > Nalpak in the Wailing Caverns wants 20 Deviate Hides.

step "ACCEPT [Deviate Eradication] from Ebru" when quest 1487 is not active and quest 1487 is not completed and level >= 15
  label: dq003
  accept 1487
  goto "The Barrens" 46.01 35.74
  > Ebru in the Wailing Caverns wants you to kill 7 Deviate Ravagers, 7 Deviate Vipers, 7 Deviate Shamblers and 7 Deviate Dreadfangs.

step "ACCEPT [Smart Drinks] from Mebok Mizzyrix" when quest 1491 is not active and quest 1491 is not completed and level >= 13 and quest 865 is completed
  label: dq004
  accept 1491
  goto "The Barrens" 62.37 37.62
  > Needs the earlier quest [Raptor Horns] done first. This step stays hidden until then.
  > Bring 6 portions of Wailing Essence to Mebok Mizzyrix in Ratchet.

step "ACCEPT [Serpentbloom] from Apothecary Zamah" when quest 962 is not active and quest 962 is not completed and level >= 14
  label: dq005
  accept 962
  goto "Thunder Bluff" 22.81 20.89
  > Apothecary Zamah in Thunder Bluff wants you to collect 10 Serpentbloom.

step "ACCEPT [Leaders of the Fang] from Nara Wildmane" when quest 914 is not active and quest 914 is not completed and level >= 11 and quest 1490 is completed
  label: dq006
  accept 914
  goto "Thunder Bluff" 75.65 31.61
  > Needs the earlier quest [Nara Wildmane] done first. This step stays hidden until then.
  > Bring the Gems of Cobrahn, Anacondra, Pythas and Serpentis to Nara Wildmane in Thunder Bluff.

step "Enter the Wailing Caverns Dungeon with Your Group"
  label: s0001
  enter "Wailing Caverns"
  > Quest items and kills you collect while clearing:
  > [Deviate Eradication] Deviate Dreadfang
  > [Deviate Eradication] Deviate Ravager
  > [Deviate Eradication] Deviate Shambler
  > [Deviate Eradication] Deviate Viper
  > [Deviate Hides] Deviate Hide
  > [Serpentbloom] Serpentbloom
  > [Smart Drinks] Wailing Essence

step "KILL Kresh"
  label: s0002
  > Kresh has no abilities, it is a simple tank and spank fight.

step "KILL Lady Anacondra"
  label: s0004
  > Interrupt her "Sleep" ability.

step "LOOT Gem of Anacondra from Lady Anacondra for [Leaders of the Fang]" when quest 914 is active
  label: dq007
  complete 914 objective=2

step "KILL Lord Cobrahn"
  label: s0006
  > After pulling, immediately kill the three Deviate Pythons before switching to Lord Cobrahn.
  > Interrupt his "Sleep" ability.

step "LOOT Gem of Cobrahn from Lord Cobrahn for [Leaders of the Fang]" when quest 914 is active
  label: dq008
  complete 914 objective=1

step "KILL Deviate Faerie Dragon"
  label: s0008
  > It's located in the Winding Chasm before Lord Pythas.
  > This is a rare mob that may not be available.

step "KILL Lord Pythas"
  label: s0010
  > Interrupt his "Sleep" ability.
  > After pulling, CC the Druid of the Fang and kill the other add before switching to Pythas.

step "LOOT Gem of Pythas from Lord Pythas for [Leaders of the Fang]" when quest 914 is active
  label: dq009
  complete 914 objective=3

step "KILL Skum"
  label: s0012
  > "Chained Bolt" does damage to players near each other so melee DPS should spread out around the boss to avoid damage.

step "KILL Lord Serpentis"
  label: s0014
  > Interrupt his "Sleep" ability.

step "LOOT Gem of Serpentis from Lord Serpentis for [Leaders of the Fang]" when quest 914 is active
  label: dq010
  complete 914 objective=4

step "KILL Verdan the Everliving"
  label: s0016
  > "Grasping Vines" roots all players within 10 yards, knocks them down and does damage so the healer should try to keep the group's health topped off as much as possible.

step "KILL Mutanus the Devourer"
  label: s0018
  > Mutanus is spawned during an optional dungeon event that can occur if the four Lords of the Fang bosses have been defeated.
  > These four bosses include Lady Anacondra, Lord Cobrahn, Lord Pythas and Lord Serpentis.
  > The event is started by escorting the Disciple of Naralex through the dungeon.
  > The Disciple of Naralex is found at the start of the dungeon.
  > Once the Disciple reaches the ritual stone where Naralex sleeps, you will be attacked by waves of enemies.
  > Mutanus' "Thunderclap" ability does high damage to the tank and any nearby melee DPS so ranged DPS is better for this fight.
  > He also has two abilities, "Terrify" and "Naralex's Nightmare" that both stun/sleep players so the healer should try to keep the group's health topped off as much as possible.

step "ACCEPT [The Glowing Shard] from Glowing Shard" when quest 6981 is not active and quest 6981 is not completed and level >= 15 and item 10441 >= 1
  label: dq011
  accept 6981
  > Use the Glowing Shard from your bags to start this quest.
  > Travel to Ratchet to find someone that can tell you more about the glowing shard.

step "FINISH quest kills and loot from the trash" when quest 962 is active or quest 1486 is active or quest 1487 is active or quest 1491 is active
  label: dq012
  complete 1486 when quest 1486 is active
  complete 962 when quest 962 is active
  complete 1491 when quest 1491 is active
  complete 1487 objective=1 when quest 1487 is active
  complete 1487 objective=2 when quest 1487 is active
  complete 1487 objective=3 when quest 1487 is active
  complete 1487 objective=4 when quest 1487 is active
  > LOOT Deviate Hide [Deviate Hides]
  > LOOT Serpentbloom [Serpentbloom]
  > LOOT Wailing Essence [Smart Drinks]
  > KILL Deviate Ravager [Deviate Eradication]
  > KILL Deviate Viper [Deviate Eradication]
  > KILL Deviate Shambler [Deviate Eradication]
  > KILL Deviate Dreadfang [Deviate Eradication]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Wailing Caverns" when zone is "Wailing Caverns"
  label: dq013
  leave "Wailing Caverns"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Deviate Hides] to Nalpak" when quest 1486 is active and quest 1486 is complete
  label: dq014
  turnin 1486
  goto "The Barrens" 45.99 35.66

step "TURN IN [Deviate Eradication] to Ebru" when quest 1487 is active and quest 1487 is complete
  label: dq015
  turnin 1487
  goto "The Barrens" 46.01 35.74

step "TURN IN [The Glowing Shard] to Falla Sagewind" when quest 6981 is active
  label: dq016
  turnin 6981
  goto "The Barrens" 48.18 32.78

step "TURN IN [Smart Drinks] to Mebok Mizzyrix" when quest 1491 is active and quest 1491 is complete
  label: dq017
  turnin 1491
  goto "The Barrens" 62.37 37.62

step "TURN IN [Leaders of the Fang] to Nara Wildmane" when quest 914 is active and quest 914 is complete
  label: dq018
  turnin 914
  goto "Thunder Bluff" 75.65 31.61

step "TURN IN [Serpentbloom] to Apothecary Zamah" when quest 962 is active and quest 962 is complete
  label: dq019
  turnin 962
  goto "Thunder Bluff" 22.81 20.89
]])
