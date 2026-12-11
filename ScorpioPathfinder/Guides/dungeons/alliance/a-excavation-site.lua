ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 275 "Blisters on The Land"
  quest 484 "Young Crocolisk Skins"
  quest 95646 "Horrors in the Highland"
  quest 95647 "Lost in the Thicket Things"
  quest 95772 "Songblade Search"
  quest 95795 "Fallen in the Fen"
  quest 95809 "Heartwoven"
  quest 95810 "Lost Relic Carry"
  quest 98815 "Highland Hides"
  quest 98824 "Prehistoric Prism"
  npc 956 "Dorin Songblade"
  npc 1077 "Prospector Whelgar"
  npc 1244 "Rethiel the Greenwarden"
  npc 1480 "Caitlin Grassman"
  npc 2094 "James Halloran"
  npc 5387 "High Explorer Magellas"
  npc 262465 "Daewyn Songblade"
  npc 262681 "Ardin Grassman"
  item 270865 "Titan Relic"

guide a-excavation-site
title: Excavation Site (24-29)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 24-29
version: 2

step "About this guide"
  label: dq001
  > Excavation Site: Wetlands, levels 24-29. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Highland Hides], [Horrors in the Highland], [Lost in the Thicket Things], [Songblade Search], [Fallen in the Fen], [Heartwoven], [Lost Relic Carry], [Prehistoric Prism].
  > Boss steps need a click after the kill.
  > This is a WoW Forever dungeon. Quest data comes from the Forever quest database; please report anything that is off.

step "ACCEPT [Songblade Search] from Dorin Songblade" when quest 95772 is not active and quest 95772 is not completed and level >= 24
  label: dq002
  accept 95772
  goto "Redridge Mountains" 25.79 46.44
  > Look for Dorin Songblade's brother, Daewyn, in Whelgar's Excavation Site.

step "ACCEPT [Highland Hides] from James Halloran" when quest 98815 is not active and quest 98815 is not completed and level >= 24 and quest 484 is completed
  label: dq003
  accept 98815
  goto "Wetlands" 8.55 55.74
  > Needs the earlier quest [Young Crocolisk Skins] done first. This step stays hidden until then.
  > Return 4 Thicket Raptor Hides to James Halloran, the tanner, in Menethil Harbor.

step "ACCEPT [Lost in the Thicket Things] from Caitlin Grassman" when quest 95647 is not active and quest 95647 is not completed and level >= 24
  label: dq004
  accept 95647
  goto "Wetlands" 11.88 58.82
  > Find Ardin Grassman in the Excavation Sites.

step "ACCEPT [Horrors in the Highland] from Rethiel the Greenwarden" when quest 95646 is not active and quest 95646 is not completed and level >= 24 and quest 275 is completed
  label: dq005
  accept 95646
  goto "Wetlands" 56.37 40.40
  > Needs the earlier quest [Blisters on The Land] done first. This step stays hidden until then.
  > Kill a Highland Horror within Excavation Sites and bring its root core to Rethiel the Greenwarden in the Wetlands.

step "Follow the path"
  label: s0001
  goto "Wetlands" 53.27 65.81

step "Go to the Excavation Site dungeon entrance"
  label: dq006
  goto "Wetlands" 48.22 56.49

step "Enter the Excavation Site dungeon with Your Group"
  label: s0002
  enter "Excavation Site: Wetlands"
  > Quest items and kills you collect while clearing:
  > [Highland Hides] Thicket Raptor Hide
  > [Horrors in the Highland] Horrible Rootcore

step "TALK to Ardin Grassman for [Lost in the Thicket Things]" when quest 95647 is active
  label: dq007
  complete 95647

step "TURN IN [Lost in the Thicket Things] to Ardin Grassman" when quest 95647 is active and quest 95647 is complete
  label: dq008
  turnin 95647

step "TURN IN [Songblade Search] to Daewyn Songblade" when quest 95772 is active
  label: dq009
  turnin 95772

step "ACCEPT [Fallen in the Fen] from Daewyn Songblade" when quest 95795 is not active and quest 95795 is not completed and level >= 24 and quest 95772 is completed
  label: dq010
  accept 95795
  > Return to Dorin Songblade.

step "ACCEPT [Heartwoven] from Ardin Grassman" when quest 95809 is not active and quest 95809 is not completed and level >= 24 and quest 95647 is completed
  label: dq011
  accept 95809
  > Return to Caitlin Grassman in Menethil Harbor.

step "KILL Saltspine"
  label: s0003
  > Clear trash around Saltspine before engaging.
  > Casts Tendon Rip on the tank, cause severely reduced movement speed.
  > Ranged stay at least 10 yards away to avoid being afflicted by Dust Storm, which reduces hit chance by 25%.

step "KILL Shardtooth"
  label: s0004
  > Clear the trash around Shardtooth before engaging.
  > Either crowd control both Thicket Hunters or just one while you focus down the other.
  > They apply Infected Wound to the tank, dispel this quickly.
  > Applies Rend, a bleed, to the tank as well.
  > Casts Terrifying Roar, an AoE 5 second fear, make sure you are tanking the boss in an area clear of mobs.
  > Can be Slowed and Stunned to help mitigate the Enrage at 30%

step "click Archival Panel"
  label: s0005
  > To the right of the boss.

step "KILL Relic Guardian"
  label: s0006
  > High tank damage encounter.
  > Ranged keep away to avoid damage from Thunderclap.
  > The tank will get knocked back.
  > Uses a five second stun on the tank occasionally.
  > Utilize stuns and slows on the boss to help mitigate damage during those times.

step "ACCEPT [Lost Relic Carry] from Titan Relic" when quest 95810 is not active and quest 95810 is not completed and level >= 24 and item 270865 >= 1
  label: dq012
  accept 95810
  > Use the Titan Relic from your bags to start this quest.
  > Bring the Titan Relic to Prospector Whelgar in the Wetlands excavation site.

step "LOOT Titan Relic from Relic Guardian for [Lost Relic Carry]" when quest 95810 is active
  label: dq013
  complete 95810

step "FINISH quest kills and loot from the trash" when quest 95646 is active or quest 98815 is active
  label: dq014
  complete 98815 when quest 98815 is active
  complete 95646 when quest 95646 is active
  > LOOT Thicket Raptor Hide [Highland Hides]
  > LOOT Horrible Rootcore [Horrors in the Highland]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Excavation Site: Wetlands" when zone is "Excavation Site: Wetlands"
  label: dq015
  leave "Excavation Site: Wetlands"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Lost Relic Carry] to Prospector Whelgar" when quest 95810 is active and quest 95810 is complete
  label: dq016
  turnin 95810
  goto "Wetlands" 38.81 52.39

step "TURN IN [Horrors in the Highland] to Rethiel the Greenwarden" when quest 95646 is active and quest 95646 is complete
  label: dq017
  turnin 95646
  goto "Wetlands" 56.37 40.40

step "TURN IN [Heartwoven] to Caitlin Grassman" when quest 95809 is active
  label: dq018
  turnin 95809
  goto "Wetlands" 11.88 58.82

step "TURN IN [Highland Hides] to James Halloran" when quest 98815 is active and quest 98815 is complete
  label: dq019
  turnin 98815
  goto "Wetlands" 8.55 55.74

step "TURN IN [Fallen in the Fen] to Dorin Songblade" when quest 95795 is active
  label: dq020
  turnin 95795
  goto "Redridge Mountains" 25.79 46.44

step "ACCEPT [Prehistoric Prism] from Prospector Whelgar" when quest 98824 is not active and quest 98824 is not completed and level >= 24 and quest 95810 is completed
  label: dq021
  accept 98824
  goto "Wetlands" 38.81 52.39
  > Bring the Titan Relic to High Explorer Magellas in Ironforge's Hall of Explorers.

step "TURN IN [Prehistoric Prism] to High Explorer Magellas" when quest 98824 is active
  label: dq022
  turnin 98824
  goto "Ironforge" 69.93 18.55
]])
