ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 155 "The Defias Brotherhood"
  quest 166 "The Defias Brotherhood"
  quest 214 "Red Silk Bandanas"
  quest 1654 "The Test of Righteousness"
  quest 2040 "Underground Assault"
  quest 92752 "Explosive Consultation"
  quest 92753 "Destruction in Deadmines"
  npc 234 "Gryan Stoutmantle"
  npc 820 "Scout Riell"
  npc 6181 "Jordan Stilwell"
  npc 6579 "Shoni the Shilent"
  npc 253092 "Alba Fairmoon"
  npc 253279 "Alba Fairmoon"

guide a-the-deadmines
title: The Deadmines (17-26)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 17-26
version: 2

step "About this guide"
  label: dq001
  > The Deadmines, levels 17-26. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Red Silk Bandanas], [Destruction in Deadmines], [Underground Assault], [The Defias Brotherhood], [The Test of Righteousness] (class quest).
  > Boss steps need a click after the kill.

step "ACCEPT [Underground Assault] from Shoni the Shilent" when quest 2040 is not active and quest 2040 is not completed and level >= 15
  label: dq002
  accept 2040
  goto "Stormwind City" 62.63 34.11
  > Retrieve the Gnoam Sprecklesprocket from the Deadmines and return it to Shoni the Shilent in Stormwind.

step "ACCEPT [Red Silk Bandanas] from Scout Riell" when quest 214 is not active and quest 214 is not completed and level >= 14 and quest 155 is completed
  label: dq003
  accept 214
  goto "Westfall" 56.67 47.35
  > Needs the earlier quest [The Defias Brotherhood] done first. This step stays hidden until then.
  > Scout Riell at the Sentinel Hill Tower wants you to bring her 10 Red Silk Bandanas.

step "ACCEPT [The Defias Brotherhood] from Gryan Stoutmantle" when quest 166 is not active and quest 166 is not completed and level >= 14 and quest 155 is completed
  label: dq004
  accept 166
  goto "Westfall" 56.33 47.52
  > Needs the earlier quest [The Defias Brotherhood] done first. This step stays hidden until then.
  > Kill Edwin VanCleef and bring his head to Gryan Stoutmantle.

step "ACCEPT [Destruction in Deadmines] from Alba Fairmoon" when quest 92753 is not active and quest 92753 is not completed and level >= 9 and quest 92752 is completed
  label: dq005
  accept 92753
  goto "Westfall" 52.48 52.97
  > Needs the earlier quest [Explosive Consultation] done first. This step stays hidden until then.
  > Find the forge hidden in the Deadmines, and plant the Extra-Destructive Explosives nearby. Then, meet up with Alba Fairmoon at the Deadmines exit.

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
  > [Destruction in Deadmines] Find the forge hidden in the Deadmines, and plant the Extra-Destructive Explosives nearby
  > [Red Silk Bandanas] Red Silk Bandana
  > [The Test of Righteousness] Whitestone Oak Lumber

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

step "LOOT Gnoam Sprecklesprocket from Sneed's Shredder for [Underground Assault]" when quest 2040 is active
  label: dq006
  complete 2040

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

step "LOOT Head of VanCleef from Edwin VanCleef for [The Defias Brotherhood]" when quest 166 is active
  label: dq007
  complete 166

step "KILL Cookie"
  label: s0021
  > This is a bonus boss, on a little island below.
  > If you want to be safe, you can clear the adds below before jumping down.
  > Interrupt "Cookie's Cooking" spell or it heals him.

step "FINISH quest kills and loot from the trash" when quest 214 is active or quest 1654 is active or quest 92753 is active
  label: dq008
  complete 214 when quest 214 is active
  complete 92753 when quest 92753 is active
  complete 1654 objective=1 when quest 1654 is active
  > LOOT Red Silk Bandana [Red Silk Bandanas]
  > KILL Find the forge hidden in the Deadmines, and plant the Extra-Destructive Explosives nearby [Destruction in Deadmines]
  > LOOT Whitestone Oak Lumber [The Test of Righteousness]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave The Deadmines" when zone is "The Deadmines"
  label: dq009
  leave "The Deadmines"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Destruction in Deadmines] to Alba Fairmoon" when quest 92753 is active and quest 92753 is complete
  label: dq010
  turnin 92753
  goto "Westfall" 38.40 83.60

step "TURN IN [The Defias Brotherhood] to Gryan Stoutmantle" when quest 166 is active and quest 166 is complete
  label: dq011
  turnin 166
  goto "Westfall" 56.33 47.52

step "TURN IN [Red Silk Bandanas] to Scout Riell" when quest 214 is active and quest 214 is complete
  label: dq012
  turnin 214
  goto "Westfall" 56.67 47.35

step "TURN IN [Underground Assault] to Shoni the Shilent" when quest 2040 is active and quest 2040 is complete
  label: dq013
  turnin 2040
  goto "Stormwind City" 62.63 34.11

step "TURN IN [The Test of Righteousness] to Jordan Stilwell" when quest 1654 is active and quest 1654 is complete
  label: dq014
  turnin 1654
  goto "Dun Morogh" 52.49 36.92
]])
