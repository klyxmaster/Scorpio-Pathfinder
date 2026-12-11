ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 92432 "An Alarming Request"
  quest 92456 "A Green Sample"
  quest 92457 "Starving Arcane"
  quest 92458 "Heart of Disruption"
  quest 92489 "Power Overwhelming"
  npc 5502 "Shylamiir"
  npc 5694 "High Sorcerer Andromath"
  npc 269127 "Image of Archmage Modera"

guide a-city-of-dalaran
title: City of Dalaran (30-38)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 30-38
version: 2

step "About this guide"
  label: dq001
  > City of Dalaran, levels 30-38. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [A Green Sample], [Starving Arcane], [Heart of Disruption], [Power Overwhelming].
  > Boss steps need a click after the kill.
  > This is a WoW Forever dungeon. Quest data comes from the Forever quest database; please report anything that is off.

step "ACCEPT [A Green Sample] from Shylamiir" when quest 92456 is not active and quest 92456 is not completed and level >= 24
  label: dq002
  accept 92456
  goto "Stormwind City" 31.50 62.61
  > Collect a Fel Infused Blossom from the City of Dalaran for Shylamiir in Stormwind City.

step "ACCEPT [Power Overwhelming] from High Sorcerer Andromath" when quest 92489 is not active and quest 92489 is not completed and level >= 24
  label: dq003
  accept 92489
  goto "Stormwind City" 48.71 87.62
  > Slay the Mana Elemental in the City of Dalaran for High Sorcerer Andromath in Stormwind City.

step "ACCEPT [Starving Arcane] from Image of Archmage Modera" when quest 92457 is not active and quest 92457 is not completed and level >= 24 and quest 92432 is completed
  label: dq004
  accept 92457
  goto "Silverpine Forest" 68.62 45.13
  > Needs the earlier quest [An Alarming Request] done first. This step stays hidden until then.
  > Defeat 8 Seeking Remnants, 8 Saturated Remnants, and 8 Mana Echoes inside the City of Dalaran for Archmage Modera outside of Dalaran.

step "ACCEPT [Heart of Disruption] from Image of Archmage Modera" when quest 92458 is not active and quest 92458 is not completed and level >= 24 and quest 92432 is completed
  label: dq005
  accept 92458
  goto "Silverpine Forest" 68.62 45.13
  > Needs the earlier quest [An Alarming Request] done first. This step stays hidden until then.
  > Collect the Arcane Mote for the Image of Archmage Modera near the City of Dalaran.

step "Go to the City of Dalaran Dungeon entrance"
  label: dq006
  goto "Silverpine Forest" 69.28 45.55

step "Enter the City of Dalaran Dungeon with Your Group"
  label: s0001
  enter "City of Dalaran"
  > Quest items and kills you collect while clearing:
  > [A Green Sample] Fel Infused Blossom
  > [Starving Arcane] Mana Echo
  > [Starving Arcane] Saturated Remnant
  > [Starving Arcane] Seeking Remnant

step "KILL Atrexis the Grave Knight"
  label: s0003
  > Casts Summon Frail Skeleton, which spawns adds that must be focused down.
  > Allow the tank to establish threat on them before attacking.

step "KILL Lyn the Ignored"
  label: s0005
  > Casts Shadow Bolt Volley which hits everyone pretty hard.
  > Casts Curse of Thorns which should be dispelled if possible.
  > Party members afflicted have a chance to take shadow damage when attacking.
  > Occasionally summons non-elite skeleton adds that should be burned down.

step "KILL Arcane Anomaly"
  label: s0006
  > Adds will spawn at the edges of the boss arena when engaging.
  > To avoid them, simply stay within the circle.
  > Casts Focal Blast which rotates Counterclockwise through the boss arena.
  > Move and avoid being hit by the ability, as it's very likely to kill.

step "KILL Mana Phantom"
  label: s0007
  > Casts Mana Burn on random targets.
  > Focus down each Mana Phantom before focusing on the boss.

step "KILL Arcanic Enigma"
  label: s0008
  > Healer stand away from the rest of ranged to avoid potential AOE Silence.
  > Arcane Manalings spont continuously during the encounter and should be AOE'd down.
  > Casts Manamorph on random players which lasts for 8 seconds, healer should dispel.

step "KILL Arcanic Enigma for [Power Overwhelming]" when quest 92489 is active
  label: dq007
  complete 92489

step "KILL Unstable Sentinel"
  label: s0009
  > Angry Tomes will spawn during the fight, which should be focused down before returning to the boss.
  > Ranged should stay at max range during the duration of the fight.
  > Malfunction deals AOE damage to players within 25 yards of the boss.

step "KILL Fel Ancient"
  label: s0010
  > Casts Fel Timbers which leaves green pools on the floor.
  > Move out of them immediately.
  > Entangle can overlap and trap you on the patches.
  > It targets two party members rooting them where they were hit.

step "KILL Mana Devourer"
  label: s0011
  > IMMUNE to Arcane Spells.
  > Debilitate deals damage to everyone within 45 yards, also draining 200 mana.
  > Casts Drain Vitality on the current target.
  > It leaves a DoT that lasts 10 seconds.

step "KILL Shade of the Archmage"
  label: s0012
  > Spread out as much as possible.
  > Bounding Mana targets random players and throwns a projectile at them, that boomerangs back to the boss and hits players caught in the path.
  > Range should keep max distance when possible to avoid Arcane Explosion.
  > When the boss is out of mana, he will cast Mass Polymorph, followed by Evocation to regenerate mana.
  > Ranged can line of sight Mass Polymorph, but make sure the boss does not leave the arena or it will reset.

step "LOOT Arcane Mote from Shade of the Archmage for [Heart of Disruption]" when quest 92458 is active
  label: dq008
  complete 92458

step "FINISH quest kills and loot from the trash" when quest 92456 is active or quest 92457 is active
  label: dq009
  complete 92456 when quest 92456 is active
  complete 92457 objective=1 when quest 92457 is active
  complete 92457 objective=2 when quest 92457 is active
  complete 92457 objective=3 when quest 92457 is active
  > LOOT Fel Infused Blossom [A Green Sample]
  > KILL Seeking Remnant [Starving Arcane]
  > KILL Saturated Remnant [Starving Arcane]
  > KILL Mana Echo [Starving Arcane]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave City of Dalaran" when zone is "City of Dalaran"
  label: dq010
  leave "City of Dalaran"
  > Hearth or run out, then hand in your quests.

step "TURN IN [A Green Sample] to Shylamiir" when quest 92456 is active and quest 92456 is complete
  label: dq011
  turnin 92456
  goto "Stormwind City" 31.50 62.61

step "TURN IN [Power Overwhelming] to High Sorcerer Andromath" when quest 92489 is active and quest 92489 is complete
  label: dq012
  turnin 92489
  goto "Stormwind City" 48.71 87.62

step "TURN IN [Starving Arcane] to Image of Archmage Modera" when quest 92457 is active and quest 92457 is complete
  label: dq013
  turnin 92457
  goto "Silverpine Forest" 68.62 45.13

step "TURN IN [Heart of Disruption] to Image of Archmage Modera" when quest 92458 is active and quest 92458 is complete
  label: dq014
  turnin 92458
  goto "Silverpine Forest" 68.62 45.13
]])
