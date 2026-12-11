ScorpioPathfinder.LoadBundled([[
format 2
names

guide a-scarlet-monastery-graveyard
title: Scarlet Monastery (Graveyard) (29-35)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 29-35
version: 2

step "About this guide"
  label: dq001
  > Scarlet Monastery, levels 29-35. Rebuilt for WoW Forever (guide version 2).
  > No quests for this dungeon are on file for your faction. The guide is the route and boss tactics.
  > Boss steps need a click after the kill.

step "Enter the building"
  label: s0001
  goto "Tirisfal Glades" 82.65 32.88 radius=7

step "Enter the Portal"
  label: s0002
  goto "Tirisfal Glades" 84.84 30.51 radius=7

step "Enter the Scarlet Monastery - Graveyard Dungeon with Your Group"
  label: s0003
  enter "Scarlet Monastery"

step "KILL Interrogator Vishas"
  label: s0004
  > Clear the area before engaging Interrogator Vishas.
  > He will use "Immolate" throughout the fight, so be ready for extra healing.

step "KILL Bloodmage Thalnos"
  label: s0006
  > For this encounter, ranged DPS should spread out to avoid taking damage from AoE attacks.

step "KILL Azshir the Sleepless"
  label: s0008
  > This is a rare mob that may not be available.
  > If you see an "Unfettered Spirit", you will be able to spawn this boss.
  > There are 6 different spawn points across the Graveyard that appear in intervals of 10 to 15 minutes.
  > Every 10 to 15 minutes, instead of an Unfettered Spirit, Azshir the Sleepless has a chance to spawn.
  > It will use the "Terrify" ability which will fear the group.
  > It will also use an ability called "Call of the Grave" which will damage an ally even after the boss is dead.

step "KILL Fallen Champion"
  label: s0010
  > This is a rare mob that may not be available.
  > If you see an "Unfettered Spirit", you will be able to spawn this boss.
  > There are 6 different spawn points across the Graveyard that appear in intervals of 10 to 15 minutes.
  > Every 10 to 15 minutes, instead of an Unfettered Spirit, Azshir the Sleepless has a chance to spawn.
  > The Fallen Champion only uses melee abilities, including "Cleave" so spread out when possible.

step "KILL Ironspine"
  label: s0012
  > This is a rare mob that may not be available.
  > If you see an "Unfettered Spirit", you will be able to spawn this boss.
  > There are 6 different spawn points across the Graveyard that appear in intervals of 10 to 15 minutes.
  > Every 10 to 15 minutes, instead of an Unfettered Spirit, Azshir the Sleepless has a chance to spawn.
  > Ironspine will use the ability "Poison Cloud" so spread out to avoid it.
]])
