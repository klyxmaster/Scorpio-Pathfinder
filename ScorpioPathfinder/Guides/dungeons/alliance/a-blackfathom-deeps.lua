ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 971 "Knowledge in the Deeps"
  quest 1198 "In Search of Thaelrid"
  quest 1199 "Twilight Falls"
  quest 1200 "Blackfathom Villainy"
  quest 1275 "Researching the Corruption"
  quest 1740 "The Orb of Soran'ruk"
  quest 3765 "The Corruption Abroad"
  npc 2786 "Gerrig Bonegrip"
  npc 4783 "Dawnwatcher Selgorm"
  npc 4784 "Argent Guard Manados"
  npc 4786 "Dawnwatcher Shaedlass"
  npc 4787 "Argent Guard Thaelrid"
  npc 6247 "Doan Karhan"
  npc 8997 "Gershala Nightwhisper"

guide a-blackfathom-deeps
title: Blackfathom Deeps (24-32)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 24-32
version: 2

step "About this guide"
  label: dq001
  > Blackfathom Deeps, levels 24-32. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Knowledge in the Deeps], [In Search of Thaelrid], [Researching the Corruption], [Twilight Falls], [The Orb of Soran'ruk] (class quest), [Blackfathom Villainy].
  > Boss steps need a click after the kill.

step "ACCEPT [Knowledge in the Deeps] from Gerrig Bonegrip" when quest 971 is not active and quest 971 is not completed and level >= 18
  label: dq002
  accept 971
  goto "Ironforge" 50.83 5.62
  > Bring the Lorgalis Manuscript to Gerrig Bonegrip in the Forlorn Cavern in Ironforge.

step "ACCEPT [In Search of Thaelrid] from Dawnwatcher Shaedlass" when quest 1198 is not active and quest 1198 is not completed and level >= 18
  label: dq003
  accept 1198
  goto "Darnassus" 55.36 25.03
  > Seek out Argent Guard Thaelrid in Blackfathom Deeps.

step "ACCEPT [Twilight Falls] from Argent Guard Manados" when quest 1199 is not active and quest 1199 is not completed and level >= 20
  label: dq004
  accept 1199
  goto "Darnassus" 55.24 23.99
  > Bring 10 Twilight Pendants to Argent Guard Manados in Darnassus.

step "ACCEPT [Researching the Corruption] from Gershala Nightwhisper" when quest 1275 is not active and quest 1275 is not completed and level >= 18 and quest 3765 is completed
  label: dq005
  accept 1275
  goto "Darkshore" 38.33 43.04
  > Needs the earlier quest [The Corruption Abroad] done first. This step stays hidden until then.
  > Gershala Nightwhisper in Auberdine wants 8 Corrupt Brain stems.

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
  > [Knowledge in the Deeps] Lorgalis Manuscript
  > [Researching the Corruption] Corrupted Brain Stem
  > [The Orb of Soran'ruk] Soran'ruk Fragment
  > [Twilight Falls] Twilight Pendant

step "TURN IN [In Search of Thaelrid] to Argent Guard Thaelrid" when quest 1198 is active
  label: dq006
  turnin 1198

step "ACCEPT [Blackfathom Villainy] from Argent Guard Thaelrid" when quest 1200 is not active and quest 1200 is not completed and level >= 18 and quest 1198 is completed
  label: dq007
  accept 1200
  > Bring the head of Twilight Lord Kelris to Dawnwatcher Selgorm in Darnassus.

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

step "LOOT Head of Kelris from Twilight Lord Kelris for [Blackfathom Villainy]" when quest 1200 is active
  label: dq008
  complete 1200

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

step "FINISH quest kills and loot from the trash" when quest 971 is active or quest 1199 is active or quest 1275 is active or quest 1740 is active
  label: dq009
  complete 971 when quest 971 is active
  complete 1275 when quest 1275 is active
  complete 1199 when quest 1199 is active
  complete 1740 objective=1 when quest 1740 is active
  > LOOT Lorgalis Manuscript [Knowledge in the Deeps]
  > LOOT Corrupted Brain Stem [Researching the Corruption]
  > LOOT Twilight Pendant [Twilight Falls]
  > LOOT Soran'ruk Fragment [The Orb of Soran'ruk]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Blackfathom Deeps" when zone is "Blackfathom Deeps"
  label: dq010
  leave "Blackfathom Deeps"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Knowledge in the Deeps] to Gerrig Bonegrip" when quest 971 is active and quest 971 is complete
  label: dq011
  turnin 971
  goto "Ironforge" 50.83 5.62

step "TURN IN [Researching the Corruption] to Gershala Nightwhisper" when quest 1275 is active and quest 1275 is complete
  label: dq012
  turnin 1275
  goto "Darkshore" 38.33 43.04

step "TURN IN [Twilight Falls] to Argent Guard Manados" when quest 1199 is active and quest 1199 is complete
  label: dq013
  turnin 1199
  goto "Darnassus" 55.24 23.99

step "TURN IN [Blackfathom Villainy] to Dawnwatcher Selgorm" when quest 1200 is active and quest 1200 is complete
  label: dq014
  turnin 1200
  goto "Darnassus" 56.16 24.39

step "TURN IN [The Orb of Soran'ruk] to Doan Karhan" when quest 1740 is active and quest 1740 is complete
  label: dq015
  turnin 1740
  goto "The Barrens" 49.31 57.21
]])
