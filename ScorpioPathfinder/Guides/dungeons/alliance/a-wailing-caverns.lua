ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 865 "Raptor Horns"
  quest 1486 "Deviate Hides"
  quest 1487 "Deviate Eradication"
  quest 1491 "Smart Drinks"
  quest 6981 "The Glowing Shard"
  npc 3446 "Mebok Mizzyrix"
  npc 5767 "Nalpak"
  npc 5768 "Ebru"
  npc 8418 "Falla Sagewind"
  item 10441 "Glowing Shard"

guide a-wailing-caverns
title: Wailing Caverns (15-25)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 15-25
version: 2

step "About this guide"
  label: dq001
  > Wailing Caverns, levels 15-25. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Deviate Hides], [Smart Drinks], [Deviate Eradication], [The Glowing Shard].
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

step "Enter the Wailing Caverns Dungeon with Your Group"
  label: s0001
  enter "Wailing Caverns"
  > Quest items and kills you collect while clearing:
  > [Deviate Eradication] Deviate Dreadfang
  > [Deviate Eradication] Deviate Ravager
  > [Deviate Eradication] Deviate Shambler
  > [Deviate Eradication] Deviate Viper
  > [Deviate Hides] Deviate Hide
  > [Smart Drinks] Wailing Essence

step "KILL Kresh"
  label: s0002
  > Kresh has no abilities, it is a simple tank and spank fight.

step "KILL Lady Anacondra"
  label: s0004
  > Interrupt her "Sleep" ability.

step "KILL Lord Cobrahn"
  label: s0006
  > After pulling, immediately kill the three Deviate Pythons before switching to Lord Cobrahn.
  > Interrupt his "Sleep" ability.

step "KILL Deviate Faerie Dragon"
  label: s0008
  > It's located in the Winding Chasm before Lord Pythas.
  > This is a rare mob that may not be available.

step "KILL Lord Pythas"
  label: s0010
  > Interrupt his "Sleep" ability.
  > After pulling, CC the Druid of the Fang and kill the other add before switching to Pythas.

step "KILL Skum"
  label: s0012
  > "Chained Bolt" does damage to players near each other so melee DPS should spread out around the boss to avoid damage.

step "KILL Lord Serpentis"
  label: s0014
  > Interrupt his "Sleep" ability.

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
  label: dq005
  accept 6981
  > Use the Glowing Shard from your bags to start this quest.
  > Travel to Ratchet to find someone that can tell you more about the glowing shard.

step "FINISH quest kills and loot from the trash" when quest 1486 is active or quest 1487 is active or quest 1491 is active
  label: dq006
  complete 1486 when quest 1486 is active
  complete 1491 when quest 1491 is active
  complete 1487 objective=1 when quest 1487 is active
  complete 1487 objective=2 when quest 1487 is active
  complete 1487 objective=3 when quest 1487 is active
  complete 1487 objective=4 when quest 1487 is active
  > LOOT Deviate Hide [Deviate Hides]
  > LOOT Wailing Essence [Smart Drinks]
  > KILL Deviate Ravager [Deviate Eradication]
  > KILL Deviate Viper [Deviate Eradication]
  > KILL Deviate Shambler [Deviate Eradication]
  > KILL Deviate Dreadfang [Deviate Eradication]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Wailing Caverns" when zone is "Wailing Caverns"
  label: dq007
  leave "Wailing Caverns"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Deviate Hides] to Nalpak" when quest 1486 is active and quest 1486 is complete
  label: dq008
  turnin 1486
  goto "The Barrens" 45.99 35.66

step "TURN IN [Deviate Eradication] to Ebru" when quest 1487 is active and quest 1487 is complete
  label: dq009
  turnin 1487
  goto "The Barrens" 46.01 35.74

step "TURN IN [The Glowing Shard] to Falla Sagewind" when quest 6981 is active
  label: dq010
  turnin 6981
  goto "The Barrens" 48.18 32.78

step "TURN IN [Smart Drinks] to Mebok Mizzyrix" when quest 1491 is active and quest 1491 is complete
  label: dq011
  turnin 1491
  goto "The Barrens" 62.37 37.62
]])
