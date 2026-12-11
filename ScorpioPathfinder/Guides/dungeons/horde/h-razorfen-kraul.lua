ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1102 "A Vengeful Fate"
  quest 1109 "Going, Going, Guano!"
  quest 1144 "Willix the Importer"
  quest 1221 "Blueleaf Tubers"
  quest 1838 "Brutal Armor"
  quest 79360 "Elemental Aid"
  npc 2055 "Master Apothecary Faranell"
  npc 3446 "Mebok Mizzyrix"
  npc 4451 "Auld Stonespire"
  npc 4508 "Willix the Importer"
  npc 4722 "Rau Cliffrunner"
  npc 5878 "Thun'grim Firegaze"

guide h-razorfen-kraul
title: Razorfen Kraul (30-40)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 30-40
version: 2

step "About this guide"
  label: dq001
  > Razorfen Kraul, levels 30-40. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Blueleaf Tubers], [Willix the Importer], [Brutal Armor] (class quest), [Going, Going, Guano!], [Elemental Aid] (class quest), [A Vengeful Fate].
  > Boss steps need a click after the kill.

step "ACCEPT [Blueleaf Tubers] from Mebok Mizzyrix" when quest 1221 is not active and quest 1221 is not completed and level >= 20
  label: dq002
  accept 1221
  goto "The Barrens" 62.37 37.62
  > Grab a Crate with Holes.

step "ACCEPT [Going, Going, Guano!] from Master Apothecary Faranell" when quest 1109 is not active and quest 1109 is not completed and level >= 30
  label: dq003
  accept 1109
  goto "Undercity" 48.82 69.28
  > Bring 1 pile of Kraul Guano to Master Apothecary Faranell in the Undercity.

step "ACCEPT [A Vengeful Fate] from Auld Stonespire" when quest 1102 is not active and quest 1102 is not completed and level >= 29
  label: dq004
  accept 1102
  goto "Thunder Bluff" 35.97 59.92
  > Bring Razorflank's Heart to Auld Stonespire in Thunder Bluff.

step "GET Crate With Holes for [Blueleaf Tubers]" when quest 1221 is active
  label: dq005
  complete 1221 objective=2
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Snufflenose Owner's Manual for [Blueleaf Tubers]" when quest 1221 is active
  label: dq006
  complete 1221 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Snufflenose Command Stick for [Blueleaf Tubers]" when quest 1221 is active
  label: dq007
  complete 1221 objective=4
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "Enter the Razorfen Kraul Dungeon with Your Group"
  label: s0001
  enter "Razorfen Kraul"
  > Quest items and kills you collect while clearing:
  > [Blueleaf Tubers] Blueleaf Tuber
  > [Going, Going, Guano!] Kraul Guano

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
  > If you have a warlock in your group, Banish the elemental at his side.

step "LOOT Vial of Phlogiston from Roogug for [Brutal Armor]" when quest 1838 is active
  label: dq010
  complete 1838 objective=4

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

step "LOOT Tattered Note from Charlga Razorflank for [Elemental Aid]" when quest 79360 is active
  label: dq011
  complete 79360

step "LOOT Razorflank's Heart from Charlga Razorflank for [A Vengeful Fate]" when quest 1102 is active
  label: dq012
  complete 1102

step "FINISH quest kills and loot from the trash" when quest 1109 is active or quest 1221 is active
  label: dq013
  complete 1221 objective=1 when quest 1221 is active
  complete 1109 when quest 1109 is active
  > LOOT Blueleaf Tuber [Blueleaf Tubers]
  > LOOT Kraul Guano [Going, Going, Guano!]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Razorfen Kraul" when zone is "Razorfen Kraul"
  label: dq014
  leave "Razorfen Kraul"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Blueleaf Tubers] to Mebok Mizzyrix" when quest 1221 is active and quest 1221 is complete
  label: dq015
  turnin 1221
  goto "The Barrens" 62.37 37.62

step "TURN IN [Brutal Armor] to Thun'grim Firegaze" when quest 1838 is active and quest 1838 is complete
  label: dq016
  turnin 1838
  goto "The Barrens" 57.23 30.34

step "TURN IN [Going, Going, Guano!] to Master Apothecary Faranell" when quest 1109 is active and quest 1109 is complete
  label: dq017
  turnin 1109
  goto "Undercity" 48.82 69.28

step "TURN IN [Elemental Aid] to Rau Cliffrunner" when quest 79360 is active and quest 79360 is complete
  label: dq018
  turnin 79360
  goto "Thousand Needles" 46.14 51.71

step "TURN IN [A Vengeful Fate] to Auld Stonespire" when quest 1102 is active and quest 1102 is complete
  label: dq019
  turnin 1102
  goto "Thunder Bluff" 35.97 59.92
]])
