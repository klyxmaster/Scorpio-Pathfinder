ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 95036 "A Moon-Kissed Blade"
  npc 248840 "Trevan Rol"

guide h-the-deadmines
title: The Deadmines (17-26)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 17-26
version: 2

step "About this guide"
  label: dq001
  > The Deadmines, levels 17-26. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [A Moon-Kissed Blade] (class quest).
  > Boss steps need a click after the kill.

step "Enter the building"
  label: s0001
  goto "Westfall" 42.57 71.83 radius=5

step "Jump down here"
  label: s0002
  goto "Westfall" 43.42 72.89 radius=5

step "Follow the path"
  label: s0003
  goto "Westfall" 42.40 75.87 radius=10

step "Follow the path"
  label: s0004
  goto "Westfall" 41.79 78.54 radius=10

step "Jump down here"
  label: s0005
  goto "Westfall" 39.64 78.12 radius=10

step "Enter the Deadmines Dungeon with Your Group"
  label: s0006
  enter "The Deadmines"
  > Quest items and kills you collect while clearing:
  > [A Moon-Kissed Blade] Whitestone Oak Lumber

step "KILL Rhahk'Zor"
  label: s0007
  > Before the encounter, you can pull the 2 Defias Watchman without drawing aggro from the boss.
  > If you cannot do this, use CC on one archer.
  > If you can't CC, kill the adds before the boss.
  > Be careful of patrolling elites.

step "KILL Miner Johnson"
  label: s0009
  > This is a rare mob that may not be available.
  > He will be surrounded by Defias Miners that aren't elite.
  > Try picking them off before engaging Miner Johnson.
  > Click the line below if the rare spawn isn't available.

step "KILL Sneed's Shredder"
  label: s0011
  > Clear the entire room before engaging Sneed's Shredder.
  > It uses an ability called "Terrify" that will cause you to run in fear.
  > Once the Shredder is killed, Sneed will hop out and the tank will need to pick it up quickly.
  > It will disarm the tank so give them time to get aggro.

step "KILL Gilnid"
  label: s0013
  > A Goblin Engineer will pull when you engage him.
  > CC the engineer, or it will summing a Remote Controlled Golem, which is immune to most abilities.
  > If the Golem is summoned focus on the engineer.

step "KILL Mr. Smite"
  label: s0015
  > When you approach the plank, he will automatically engage your group.
  > There will be two Defias Blackguard that are stealthed.
  > They need to die before you begin damaging Mr. Smite.
  > At 66% and 33% he will stun the group for nearly 10 seconds.
  > At 33% he will gain the ability to stun your tank.
  > It will be important to keep your tank healed up.

step "KILL Captain Greenskin"
  label: s0017
  > CC adds next to Captain Greenskin before pulling.
  > Start the encounter by killing the adds, CCing as many as possible.

step "KILL Edwin VanCleef"
  label: s0019
  > When you begin the encounter, there will be two Defias Blackguard that break stealth.
  > CC and kill them before attacking Edwin VanCleef.
  > At 50% he will summon two more adds.
  > Repeat the process from before, killing the adds.
  > Finish the encounter after.

step "KILL Cookie"
  label: s0021
  > This is a bonus boss, on a little island below.
  > If you want to be safe, you can clear the adds below before jumping down.
  > Interrupt "Cookie's Cooking" spell or it heals him.

step "FINISH quest kills and loot from the trash" when quest 95036 is active
  label: dq002
  complete 95036 objective=2 when quest 95036 is active
  > LOOT Whitestone Oak Lumber [A Moon-Kissed Blade]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave The Deadmines" when zone is "The Deadmines"
  label: dq003
  leave "The Deadmines"
  > Hearth or run out, then hand in your quests.

step "TURN IN [A Moon-Kissed Blade] to Trevan Rol" when quest 95036 is active and quest 95036 is complete
  label: dq004
  turnin 95036
  goto "Silverpine Forest" 43.40 41.10
]])
