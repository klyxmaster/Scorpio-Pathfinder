ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1100 "Lonebrow's Journal"
  quest 1101 "The Crone of the Kraul"
  quest 1142 "Mortality Wanes"
  quest 1144 "Willix the Importer"
  quest 1221 "Blueleaf Tubers"
  quest 1701 "Fire Hardened Mail"
  quest 96264 "Elemental Aid"
  npc 3446 "Mebok Mizzyrix"
  npc 4048 "Falfindel Waywarder"
  npc 4508 "Willix the Importer"
  npc 4510 "Heralath Fallowbrook"
  npc 4521 "Treshala Fallowbrook"
  npc 5413 "Furen Longbeard"
  npc 259023 "Veyric Thunderhame"

guide a-razorfen-kraul
title: Razorfen Kraul (30-40)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 30-40
version: 2

step "About this guide"
  label: dq001
  > Razorfen Kraul, levels 30-40. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Blueleaf Tubers], [Fire Hardened Mail] (class quest), [Mortality Wanes], [Willix the Importer], [Elemental Aid] (class quest), [The Crone of the Kraul].
  > Boss steps need a click after the kill.

step "ACCEPT [Blueleaf Tubers] from Mebok Mizzyrix" when quest 1221 is not active and quest 1221 is not completed and level >= 20
  label: dq002
  accept 1221
  goto "The Barrens" 62.37 37.62
  > Grab a Crate with Holes.

step "ACCEPT [The Crone of the Kraul] from Falfindel Waywarder" when quest 1101 is not active and quest 1101 is not completed and level >= 29 and quest 1100 is completed
  label: dq003
  accept 1101
  goto "Feralas" 89.64 46.57
  > Needs the earlier quest [Lonebrow's Journal] done first. This step stays hidden until then.
  > Bring Razorflank's Medallion to Falfindel Waywarder in Thalanaar.

step "GET Crate With Holes for [Blueleaf Tubers]" when quest 1221 is active
  label: dq004
  complete 1221 objective=2
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Snufflenose Owner's Manual for [Blueleaf Tubers]" when quest 1221 is active
  label: dq005
  complete 1221 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Snufflenose Command Stick for [Blueleaf Tubers]" when quest 1221 is active
  label: dq006
  complete 1221 objective=4
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "Enter the Razorfen Kraul Dungeon with Your Group"
  label: s0001
  enter "Razorfen Kraul"
  > Quest items and kills you collect while clearing:
  > [Blueleaf Tubers] Blueleaf Tuber
  > [Mortality Wanes] Treshala's Pendant

step "ACCEPT [Mortality Wanes] from Heralath Fallowbrook" when quest 1142 is not active and quest 1142 is not completed and level >= 25
  label: dq007
  accept 1142
  > Find and return Treshala's Pendant to Treshala Fallowbrook in Darnassus.

step "ACCEPT [Willix the Importer] from Willix the Importer" when quest 1144 is not active and quest 1144 is not completed and level >= 23
  label: dq008
  accept 1144
  > Escort Willix the Importer out of Razorfen Kraul.

step "TURN IN [Willix the Importer] to Willix the Importer" when quest 1144 is active
  label: dq009
  turnin 1144

step "KILL Roogug"
  label: s0002
  > Clear the area before engaging Roogug.
  > If you have a warlock in your group, Banish the elemental at his side..

step "LOOT Vial of Phlogiston from Roogug for [Fire Hardened Mail]" when quest 1701 is active
  label: dq010
  complete 1701 objective=4

step "KILL Aggem Thorncurse"
  label: s0004
  > During the encounter, he will summon a boar.
  > DPS should focus target the boar down then switch back to the boss.

step "KILL Death Speaker Jargba"
  label: s0006
  > For this encounter, he will be assisted by two caster allies.
  > It is important to use CC abilities on them before starting the encounter.
  > DPS should focus down the adds before switching to the boss.
  > Death Speaker Jargba will use the "Dominate Mind" ability which will Mind Control a party member.
  > Save all cooldowns for the boss.

step "KILL Overlord Ramtusk"
  label: s0008
  > Overlord Ramtusk deals high single target damage.
  > He has two allies that should be CC'd.
  > CC should be focused on the Spearhides if possible.
  > Kill Ramtusk then the adds after.

step "KILL Agathelos the Raging"
  label: s0010
  > Agathelos the Raging deals massive single target damage.
  > You might need back up heals if the healer can't keep up.

step "KILL Blind Hunter"
  label: s0012
  > This is a rare mob that may not be available.
  > Have the casters stop casting when Blind Hunter is using it's "Sonic Boom" ability.
  > Click the line below if the boss isn't there.

step "KILL Earthcaller Halmgar"
  label: s0014
  > Clear the platform before engaging then pull the boss.
  > Kill the totem he summons as soon as they appear.
  > If you have a Warlock, you can banish the elemental.

step "KILL Charlga Razorflank"
  label: s0016
  > Charlga Razorflank deals high damage.
  > Pull them down fromt he hut and tank them at the platform below.
  > The group should spread out if possible.
  > Interrupt the "Chain Bolt" ability whenever it's being cast.

step "LOOT Tattered Note from Charlga Razorflank for [Elemental Aid]" when quest 96264 is active
  label: dq011
  complete 96264

step "LOOT Razorflank's Medallion from Charlga Razorflank for [The Crone of the Kraul]" when quest 1101 is active
  label: dq012
  complete 1101

step "FINISH quest kills and loot from the trash" when quest 1142 is active or quest 1221 is active
  label: dq013
  complete 1221 objective=1 when quest 1221 is active
  complete 1142 when quest 1142 is active
  > LOOT Blueleaf Tuber [Blueleaf Tubers]
  > LOOT Treshala's Pendant [Mortality Wanes]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Razorfen Kraul" when zone is "Razorfen Kraul"
  label: dq014
  leave "Razorfen Kraul"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Blueleaf Tubers] to Mebok Mizzyrix" when quest 1221 is active and quest 1221 is complete
  label: dq015
  turnin 1221
  goto "The Barrens" 62.37 37.62

step "TURN IN [Fire Hardened Mail] to Furen Longbeard" when quest 1701 is active and quest 1701 is complete
  label: dq016
  turnin 1701
  goto "Stormwind City" 64.62 37.23

step "TURN IN [Mortality Wanes] to Treshala Fallowbrook" when quest 1142 is active and quest 1142 is complete
  label: dq017
  turnin 1142
  goto "Darnassus" 69.54 67.75

step "TURN IN [Elemental Aid] to Veyric Thunderhame" when quest 96264 is active and quest 96264 is complete
  label: dq018
  turnin 96264
  goto "Arathi Highlands" 59.80 27.40

step "TURN IN [The Crone of the Kraul] to Falfindel Waywarder" when quest 1101 is active and quest 1101 is complete
  label: dq019
  turnin 1101
  goto "Feralas" 89.64 46.57
]])
