ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 92434 "Blood in the Streets"
  quest 96984 "Heart of Disruption"
  quest 96986 "The Grave Knight"
  quest 96987 "Opportunistic Education"
  quest 96988 "Source of Power"
  npc 2278 "Melisara"
  npc 2410 "Magus Wordeen Voidglare"
  npc 11044 "Doctor Martin Felben"
  npc 268743 "Rexxie Copperclutch"
  npc 269127 "Image of Archmage Modera"

guide h-city-of-dalaran
title: City of Dalaran (30-38)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 30-38
version: 2

step "About this guide"
  label: dq001
  > City of Dalaran, levels 30-38. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Heart of Disruption], [The Grave Knight], [Opportunistic Education], [Source of Power].
  > Boss steps need a click after the kill.
  > This is a WoW Forever dungeon. Quest data comes from the Forever quest database; please report anything that is off.

step "ACCEPT [The Grave Knight] from Melisara" when quest 96986 is not active and quest 96986 is not completed and level >= 24
  label: dq002
  accept 96986
  goto "Hillsbrad Foothills" 62.63 20.65
  > Defeat Atrexis the Grave Knight in the City of Dalaran for Melisara in Tarren Mill.

step "ACCEPT [Source of Power] from Doctor Martin Felben" when quest 96988 is not active and quest 96988 is not completed and level >= 24
  label: dq003
  accept 96988
  goto "Undercity" 46.61 74.09
  > Collect 6 Cracked Sentry Cores in the City of Dalaran for Doctor Martin Felben in Undercity.

step "ACCEPT [Heart of Disruption] from Image of Archmage Modera" when quest 96984 is not active and quest 96984 is not completed and level >= 24 and quest 92434 is completed
  label: dq004
  accept 96984
  goto "Silverpine Forest" 68.62 45.13
  > Needs the earlier quest [Blood in the Streets] done first. This step stays hidden until then.
  > Collect the Arcane Mote in the City of Dalaran for Magus Wordeen Voidglare in Tarren Mill.

step "Go to the City of Dalaran Dungeon entrance"
  label: dq005
  goto "Silverpine Forest" 69.28 45.55

step "Enter the City of Dalaran Dungeon with Your Group"
  label: s0001
  enter "City of Dalaran"
  > Quest items and kills you collect while clearing:
  > [Opportunistic Education] The Founding of Dalaran
  > [Source of Power] Cracked Sentry Core

step "ACCEPT [Opportunistic Education] from Rexxie Copperclutch" when quest 96987 is not active and quest 96987 is not completed and level >= 24
  label: dq006
  accept 96987
  > Collect the Founding of Dalaran from the City of Dalaran for Rexxie Copperclutch near the sewer entrance.

step "KILL Atrexis the Grave Knight"
  label: s0002
  > Casts Summon Frail Skeleton, which spawns adds that must be focused down.
  > Allow the tank to establish threat on them before attacking.

step "KILL Atrexis the Grave Knight for [The Grave Knight]" when quest 96986 is active
  label: dq007
  complete 96986

step "KILL Lyn the Ignored"
  label: s0004
  > Casts Shadow Bolt Volley which hits everyone pretty hard.
  > Casts Curse of Thorns which should be dispelled if possible.
  > Party members afflicted have a chance to take shadow damage when attacking.
  > Occasionally summons non-elite skeleton adds that should be burned down.

step "KILL Arcane Anomaly"
  label: s0005
  > Adds will spawn at the edges of the boss arena when engaging.
  > To avoid them, simply stay within the circle.
  > Casts Focal Blast which rotates Counterclockwise through the boss arena.
  > Move and avoid being hit by the ability, as it's very likely to kill.

step "KILL Mana Phantom"
  label: s0006
  > Casts Mana Burn on random targets.
  > Focus down each Mana Phantom before focusing on the boss.

step "KILL Arcanic Enigma"
  label: s0007
  > Healer stand away from the rest of ranged to avoid potential AOE Silence.
  > Arcane Manalings spont continuously during the encounter and should be AOE'd down.
  > Casts Manamorph on random players which lasts for 8 seconds, healer should dispel.

step "KILL Unstable Sentinel"
  label: s0008
  > Angry Tomes will spawn during the fight, which should be focused down before returning to the boss.
  > Ranged should stay at max range during the duration of the fight.
  > Malfunction deals AOE damage to players within 25 yards of the boss.

step "KILL Fel Ancient"
  label: s0009
  > Casts Fel Timbers which leaves green pools on the floor.
  > Move out of them immediately.
  > Entangle can overlap and trap you on the patches.
  > It targets two party members rooting them where they were hit.

step "KILL Mana Devourer"
  label: s0010
  > IMMUNE to Arcane Spells.
  > Debilitate deals damage to everyone within 45 yards, also draining 200 mana.
  > Casts Drain Vitality on the current target.
  > It leaves a DoT that lasts 10 seconds.

step "KILL Shade of the Archmage"
  label: s0011
  > Spread out as much as possible.
  > Bounding Mana targets random players and throwns a projectile at them, that boomerangs back to the boss and hits players caught in the path.
  > Range should keep max distance when possible to avoid Arcane Explosion.
  > When the boss is out of mana, he will cast Mass Polymorph, followed by Evocation to regenerate mana.
  > Ranged can line of sight Mass Polymorph, but make sure the boss does not leave the arena or it will reset.

step "LOOT Arcane Mote from Shade of the Archmage for [Heart of Disruption]" when quest 96984 is active
  label: dq008
  complete 96984

step "FINISH quest kills and loot from the trash" when quest 96987 is active or quest 96988 is active
  label: dq009
  complete 96987 when quest 96987 is active
  complete 96988 when quest 96988 is active
  > LOOT The Founding of Dalaran [Opportunistic Education]
  > LOOT Cracked Sentry Core [Source of Power]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "TURN IN [Opportunistic Education] to Rexxie Copperclutch" when quest 96987 is active and quest 96987 is complete
  label: dq010
  turnin 96987

step "Leave City of Dalaran" when zone is "City of Dalaran"
  label: dq011
  leave "City of Dalaran"
  > Hearth or run out, then hand in your quests.

step "TURN IN [The Grave Knight] to Melisara" when quest 96986 is active and quest 96986 is complete
  label: dq012
  turnin 96986
  goto "Hillsbrad Foothills" 62.63 20.65

step "TURN IN [Heart of Disruption] to Magus Wordeen Voidglare" when quest 96984 is active and quest 96984 is complete
  label: dq013
  turnin 96984
  goto "Hillsbrad Foothills" 61.60 20.85

step "TURN IN [Source of Power] to Doctor Martin Felben" when quest 96988 is active and quest 96988 is complete
  label: dq014
  turnin 96988
  goto "Undercity" 46.61 74.09
]])
