ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1740 "The Orb of Soran'ruk"
  quest 4841 "Pacify the Centaur"
  quest 5064 "Grimtotem Spying"
  quest 6561 "Blackfathom Villainy"
  quest 6564 "Allegiance to the Old Gods"
  quest 6565 "Allegiance to the Old Gods"
  quest 6921 "Amongst the Ruins"
  npc 4787 "Argent Guard Thaelrid"
  npc 6247 "Doan Karhan"
  npc 9087 "Bashana Runetotem"
  npc 10537 "Cliffwatcher Longhorn"
  npc 12736 "Je'neu Sancrea"
  item 16790 "Damp Note"

guide h-blackfathom-deeps
title: Blackfathom Deeps (24-32)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 24-32
version: 2

step "About this guide"
  label: dq001
  > Blackfathom Deeps, levels 24-32. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Allegiance to the Old Gods], [The Orb of Soran'ruk] (class quest), [Allegiance to the Old Gods], [Blackfathom Villainy], [Amongst the Ruins], [Grimtotem Spying].
  > Boss steps need a click after the kill.

step "ACCEPT [Grimtotem Spying] from Cliffwatcher Longhorn" when quest 5064 is not active and quest 5064 is not completed and level >= 24 and quest 4841 is completed
  label: dq002
  accept 5064
  goto "Thousand Needles" 45.67 50.74
  > Needs the earlier quest [Pacify the Centaur] done first. This step stays hidden until then.
  > Locate and retrieve the three Secret Notes in Darkcloud Pinnacle.

step "ACCEPT [Amongst the Ruins] from Je'neu Sancrea" when quest 6921 is not active and quest 6921 is not completed and level >= 21
  label: dq003
  accept 6921
  goto "Ashenvale" 11.56 34.29
  > Bring the Fathom Core to Je'neu Sancrea at Zoram'gar Outpost, Ashenvale.

step "Jump into the water"
  label: s0001
  goto "Ashenvale" 14.12 13.88 radius=10

step "Swim underwater into the cave"
  label: s0002
  goto "Ashenvale" 13.28 13.23 radius=10

step "Follow the path"
  label: s0003
  goto "Ashenvale" 13.90 10.92 radius=10

step "Follow the path"
  label: s0004
  goto "Ashenvale" 13.74 9.38 radius=10

step "Follow the path"
  label: s0005
  goto "Ashenvale" 14.37 9.20 radius=10

step "Follow the path"
  label: s0006
  goto "Ashenvale" 16.50 11.61 radius=10

step "Enter the Blackfathom Deeps Dungeon with Your Group"
  label: s0007
  enter "Blackfathom Deeps"
  > Quest items and kills you collect while clearing:
  > [Allegiance to the Old Gods] Lorgus Jett
  > [Amongst the Ruins] Fathom Core
  > [Grimtotem Spying] Secret Note #1
  > [Grimtotem Spying] Secret Note #2
  > [Grimtotem Spying] Secret Note #3
  > [The Orb of Soran'ruk] Soran'ruk Fragment

step "ACCEPT [Blackfathom Villainy] from Argent Guard Thaelrid" when quest 6561 is not active and quest 6561 is not completed and level >= 18
  label: dq004
  accept 6561
  > Bring the head of Twilight Lord Kelris to Bashana Runetotem in Thunder Bluff.

step "KILL Ghamoo-ra"
  label: s0008
  > Ghamoo-ra has high armor so melee damage will be significantly reduced.
  > Spread out as best as possible to avoid taking damage from "Trample".

step "KILL Lady Sarevess"
  label: s0010
  > Lady Sarevess will be patrolling a cave with 2 other Naga.
  > It's recommended that you kill them before engaging her.
  > Use CC abilities on her two bodyguards that accompany her.
  > Kill the adds before starting DPS on her.

step "KILL Gelihast"
  label: s0012
  > Before starting the encounter, clear the room of the Murlocs.
  > Be careful not to pull them with the boss while clearing them out.
  > Once the room is clear of adds, kill Gelihast.

step "KILL Twilight Lord Kelris"
  label: s0014
  > Kelris will cast the "Sleep" ability on a random party member.
  > The healer should keep the tank topped off in case they get slept.
  > If there is a hybrid class in the group and the healer is slept, you may need to assist.

step "LOOT Head of Kelris from Twilight Lord Kelris for [Blackfathom Villainy]" when quest 6561 is active
  label: dq005
  complete 6561

step "KILL Old Serra'kis"
  label: s0016
  > To unlock the door, click each brazier one at a time and defeat the wave of enemies that spawn from them.
  > This is an optional encounter.
  > It takes place underwater.
  > Keep your eye out for air vents underwater.

step "KILL Aku'mai"
  label: s0018
  > Aku'mai deals high damage to a single target during "Frenzied Rage".
  > This ability lasts for 15 seconds.
  > High healing will be required for these phases.

step "FINISH quest kills and loot from the trash" when quest 1740 is active or quest 5064 is active or quest 6565 is active or quest 6921 is active
  label: dq006
  complete 1740 objective=1 when quest 1740 is active
  complete 6565 when quest 6565 is active
  complete 6921 when quest 6921 is active
  complete 5064 objective=1 when quest 5064 is active
  complete 5064 objective=2 when quest 5064 is active
  complete 5064 objective=3 when quest 5064 is active
  > LOOT Soran'ruk Fragment [The Orb of Soran'ruk]
  > KILL Lorgus Jett [Allegiance to the Old Gods]
  > LOOT Fathom Core [Amongst the Ruins]
  > LOOT Secret Note #1 [Grimtotem Spying]
  > LOOT Secret Note #2 [Grimtotem Spying]
  > LOOT Secret Note #3 [Grimtotem Spying]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "ACCEPT [Allegiance to the Old Gods] from Damp Note" when quest 6564 is not active and quest 6564 is not completed and level >= 17 and item 16790 >= 1
  label: dq007
  accept 6564
  > Use the Damp Note from your bags to start this quest.
  > Bring the Damp Note to Je'neu Sancrea in Ashenvale.

step "Leave Blackfathom Deeps" when zone is "Blackfathom Deeps"
  label: dq008
  leave "Blackfathom Deeps"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Allegiance to the Old Gods] to Je'neu Sancrea" when quest 6564 is active
  label: dq009
  turnin 6564
  goto "Ashenvale" 11.56 34.29

step "TURN IN [Amongst the Ruins] to Je'neu Sancrea" when quest 6921 is active and quest 6921 is complete
  label: dq010
  turnin 6921
  goto "Ashenvale" 11.56 34.29

step "TURN IN [The Orb of Soran'ruk] to Doan Karhan" when quest 1740 is active and quest 1740 is complete
  label: dq011
  turnin 1740
  goto "The Barrens" 49.31 57.21

step "ACCEPT [Allegiance to the Old Gods] from Je'neu Sancrea" when quest 6565 is not active and quest 6565 is not completed and level >= 17 and quest 6564 is completed
  label: dq012
  accept 6565
  goto "Ashenvale" 11.56 34.29
  > Kill Lorgus Jett in Blackfathom Deeps and then return to Je'neu Sancrea in Ashenvale.
  > You finish this one on your next run through Blackfathom Deeps.

step "TURN IN [Allegiance to the Old Gods] to Je'neu Sancrea" when quest 6565 is active and quest 6565 is complete
  label: dq013
  turnin 6565
  goto "Ashenvale" 11.56 34.29

step "TURN IN [Blackfathom Villainy] to Bashana Runetotem" when quest 6561 is active and quest 6561 is complete
  label: dq014
  turnin 6561
  goto "Thunder Bluff" 71.06 34.19

step "TURN IN [Grimtotem Spying] to Cliffwatcher Longhorn" when quest 5064 is active and quest 5064 is complete
  label: dq015
  turnin 5064
  goto "Thousand Needles" 45.67 50.74
]])
