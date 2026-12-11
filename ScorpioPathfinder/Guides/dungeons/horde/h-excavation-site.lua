ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 95663 "Dragonmaw Rumors"
  quest 95664 "Elder Knowledge"
  quest 95682 "Open the Maw"
  quest 95697 "Changing Tastes"
  quest 98823 "Earthen Echo"
  npc 3368 "Borstan"
  npc 9087 "Bashana Runetotem"
  npc 13155 "Deathstalker Agent"
  npc 259118 "Muln Earthfury"
  item 270866 "Titan Relic"

guide h-excavation-site
title: Excavation Site (24-29)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 24-29
version: 2

step "About this guide"
  label: dq001
  > Excavation Site: Wetlands, levels 24-29. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Elder Knowledge], [Open the Maw], [Changing Tastes], [Earthen Echo].
  > Boss steps need a click after the kill.
  > This is a WoW Forever dungeon. Quest data comes from the Forever quest database; please report anything that is off.

step "ACCEPT [Changing Tastes] from Borstan" when quest 95697 is not active and quest 95697 is not completed and level >= 24
  label: dq002
  accept 95697
  goto "Orgrimmar" 57.20 53.32
  > Enter the Excavation Sites in the Wetlands and bring back Thicket Raptor Meat.

step "ACCEPT [Open the Maw] from Deathstalker Agent" when quest 95682 is not active and quest 95682 is not completed and level >= 24 and quest 95663 is completed
  label: dq003
  accept 95682
  goto "Wetlands" 51.48 59.30
  > Needs the earlier quest [Dragonmaw Rumors] done first. This step stays hidden until then.
  > Slay the Dragonmaw forces within the Excavation Site and return to the Deathstalker Agent outside with anything you recover.

step "Follow the path"
  label: s0001
  goto "Wetlands" 53.27 65.81

step "Go to the Excavation Site Dungeon entrance"
  label: dq004
  goto "Wetlands" 48.22 56.49

step "Enter the Excavation Site Dungeon with Your Group"
  label: s0002
  enter "Excavation Site: Wetlands"
  > Quest items and kills you collect while clearing:
  > [Changing Tastes] Thicket Raptor Meat
  > [Open the Maw] Dragonmaw Dispatch
  > [Open the Maw] Dragonmaw Saboteur
  > [Open the Maw] Dragonmaw Warder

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

step "ACCEPT [Elder Knowledge] from Titan Relic" when quest 95664 is not active and quest 95664 is not completed and level >= 24 and item 270866 >= 1
  label: dq005
  accept 95664
  > Use the Titan Relic from your bags to start this quest.
  > Take the Titan Relic to the Elder Rise in Thunder Bluff and look for someone who can tell you more about it.

step "LOOT Titan Relic from Relic Guardian for [Elder Knowledge]" when quest 95664 is active
  label: dq006
  complete 95664

step "FINISH quest kills and loot from the trash" when quest 95682 is active or quest 95697 is active
  label: dq007
  complete 95682 objective=1 when quest 95682 is active
  complete 95682 objective=2 when quest 95682 is active
  complete 95682 objective=3 when quest 95682 is active
  complete 95697 when quest 95697 is active
  > KILL Dragonmaw Saboteur [Open the Maw]
  > KILL Dragonmaw Warder [Open the Maw]
  > LOOT Dragonmaw Dispatch [Open the Maw]
  > LOOT Thicket Raptor Meat [Changing Tastes]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Excavation Site: Wetlands" when zone is "Excavation Site: Wetlands"
  label: dq008
  leave "Excavation Site: Wetlands"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Elder Knowledge] to Bashana Runetotem" when quest 95664 is active and quest 95664 is complete
  label: dq009
  turnin 95664
  goto "Thunder Bluff" 71.06 34.19

step "TURN IN [Open the Maw] to Deathstalker Agent" when quest 95682 is active and quest 95682 is complete
  label: dq010
  turnin 95682
  goto "Wetlands" 51.48 59.30

step "TURN IN [Changing Tastes] to Borstan" when quest 95697 is active and quest 95697 is complete
  label: dq011
  turnin 95697
  goto "Orgrimmar" 57.20 53.32

step "ACCEPT [Earthen Echo] from Bashana Runetotem" when quest 98823 is not active and quest 98823 is not completed and level >= 24 and quest 95664 is completed
  label: dq012
  accept 98823
  goto "Thunder Bluff" 71.06 34.19
  > Bring the Titan Relic to Muln Earthfury at the Skywatcher Plateau in northwest Mulgore.

step "TURN IN [Earthen Echo] to Muln Earthfury" when quest 98823 is active
  label: dq013
  turnin 98823
]])
