ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 451 "A Recipe For Death"
  quest 92421 "Light's Justice"
  quest 92422 "The Wrath of Rath'mael"
  quest 95204 "Crest of Lordaeron"
  quest 95216 "The New Plague"
  quest 97288 "Unending Torment"
  quest 97289 "Unending Torment"
  quest 97291 "Unending Torment"
  quest 97292 "Unending Torment"
  quest 99156 "Rear Guard Patrol"
  npc 2055 "Master Apothecary Faranell"
  npc 7825 "Oran Snakewrithe"
  npc 11835 "Theodore Griffs"
  npc 251001 "Deathguard Kristof"
  npc 266484 "Morbin Lightbane"
  npc 271613 "Unfinished Abomination"
  item 275521 "Crest of Lordaeron"
  item 280438 "Abominable Head"

guide h-ruins-of-lordaeron
title: Ruins of Lordaeron (15-20)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 15-20
version: 2

step "About this guide"
  label: dq001
  > Ruins of Lordaeron, levels 15-20. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Unending Torment], [Unending Torment], [Unending Torment], [Light's Justice], [The Wrath of Rath'mael], [Crest of Lordaeron], [The New Plague].
  > Boss steps need a click after the kill.
  > This is a WoW Forever dungeon. Quest data comes from the Forever quest database; please report anything that is off.

step "ACCEPT [The Wrath of Rath'mael] from Deathguard Kristof" when quest 92422 is not active and quest 92422 is not completed and level >= 15 and quest 99156 is completed
  label: dq002
  accept 92422
  goto "Tirisfal Glades" 65.25 60.20
  > Needs the earlier quest [Rear Guard Patrol] done first. This step stays hidden until then.
  > Kill Rath'mael in the Ruins of Lordaeron for Deathguard Kristof in Brill.

step "ACCEPT [Unending Torment] from Master Apothecary Faranell" when quest 97292 is not active and quest 97292 is not completed and level >= 15 and quest 97291 is completed
  label: dq003
  accept 97292
  goto "Undercity" 48.82 69.28
  > Needs the earlier quest [Unending Torment] done first. This step stays hidden until then.
  > Inject the Hissing Serum into the system above Othmar's body for Master Apothecary Faranell.

step "ACCEPT [The New Plague] from Theodore Griffs" when quest 95216 is not active and quest 95216 is not completed and level >= 15 and quest 451 is completed
  label: dq004
  accept 95216
  goto "Undercity" 46.31 71.91
  > Needs the earlier quest [A Recipe For Death] done first. This step stays hidden until then.
  > Collect the Highly Toxic Strain from Witherfang in Ruins of Lordaeron for Theodore Griffs in Undercity.

step "ACCEPT [Light's Justice] from Morbin Lightbane" when quest 92421 is not active and quest 92421 is not completed and level >= 15
  label: dq005
  accept 92421
  goto "Undercity" 57.40 90.40
  > Collect 25 Intact Limbs within The Ruins of Lordaeron for Morbin Lightbane in the Undercity.

step "Go to the Ruins of Lordaeron Dungeon entrance"
  label: dq006
  goto "Undercity" 72.31 11.40

step "Enter the Ruins of Lordaeron Dungeon with Your Group"
  label: s0001
  enter "Ruins of Lordaeron"
  > Our recommended route:
  > Head straight (East) after you zone.
  > Then down, (South).
  > Quest items and kills you collect while clearing:
  > [Light's Justice] Intact Limbs
  > [Unending Torment] Othmar's Head

step "KILL Witherfang"
  label: s0002
  > Witherfang patrols in the area East and slightly South of where you first zone in.
  > Kill adds before focusing on the boss.
  > Remove Leech Poison from the tank as it appears.

step "LOOT Highly Toxic Strain from Witherfang for [The New Plague]" when quest 95216 is active
  label: dq007
  complete 95216

step "KILL The Baron"
  label: s0004
  > At the end of the first area (Straight South from the entrance).
  > He performs an AoE Cleave ability that is 360 degrees. Stay out of melee unless you need to be.
  > Also he will Knock the tank up into the air, if the tank does not have their back to a wall they will likely drop threat.

step "ACCEPT [Unending Torment] from Abominable Head" when quest 97288 is not active and quest 97288 is not completed and level >= 15 and item 280438 >= 1
  label: dq008
  accept 97288
  > Use the Abominable Head from your bags to start this quest.
  > Deliver the Abominable Head to Master Apothecary Faranell within the Undercity.

step "KILL The Abandoned"
  label: s0006
  > This boss is summoned from a statue in the Southwest corner of the map (West from The Baron).
  > First 3 waves of enemies will spawn and then The Abandoned will follow.
  > Kick or stun him when he casts Drain Life.

step "KILL Viktor the Vile"
  label: s0008
  > Near the south-western edge of the map there will be a fireplace that summons Viktor.
  > You will need to defeat 3 waves of enemies and then Viktor will spawn.
  > Let the tank get AoE threat and play smart. This can be a hard gauntlet to get through.
  > Remove Leech Poison from the tank as it appears.

step "KILL Bjork"
  label: s0010
  > Found on the Western side of the dungeon, to the North
  > Simple tank and spank with a knockback on the tank, place your back to a wall if you are tanking him.

step "KILL Rath'mael"
  label: s0012
  > Back towards the center of the dungeon, still on the Western side.
  > Kick or stun him to prevent his Flamestrike from going off.
  > There will also be Pulsing AoE damage coming from him affecting all players in melee range for the entire fight.

step "KILL Rath'mael for [The Wrath of Rath'mael]" when quest 92422 is active
  label: dq009
  complete 92422

step "FINISH quest kills and loot from the trash" when quest 92421 is active or quest 97292 is active
  label: dq010
  complete 97292 when quest 97292 is active
  complete 92421 when quest 92421 is active
  > CLICK Othmar's Head [Unending Torment]
  > LOOT Intact Limbs [Light's Justice]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "ACCEPT [Crest of Lordaeron] from Crest of Lordaeron" when quest 95204 is not active and quest 95204 is not completed and level >= 15 and item 275521 >= 1
  label: dq011
  accept 95204
  > Use the Crest of Lordaeron from your bags to start this quest.
  > Bring the Crest of Lordaeron to Oran Snakewrithe in Undercity.

step "Leave Ruins of Lordaeron" when zone is "Ruins of Lordaeron"
  label: dq012
  leave "Ruins of Lordaeron"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Crest of Lordaeron] to Oran Snakewrithe" when quest 95204 is active
  label: dq013
  turnin 95204
  goto "Undercity" 73.06 32.85

step "TURN IN [Unending Torment] to Master Apothecary Faranell" when quest 97288 is active
  label: dq014
  turnin 97288
  goto "Undercity" 48.82 69.28

step "TURN IN [Unending Torment] to Master Apothecary Faranell" when quest 97292 is active and quest 97292 is complete
  label: dq015
  turnin 97292
  goto "Undercity" 48.82 69.28

step "TURN IN [The New Plague] to Theodore Griffs" when quest 95216 is active and quest 95216 is complete
  label: dq016
  turnin 95216
  goto "Undercity" 46.31 71.91

step "TURN IN [Light's Justice] to Morbin Lightbane" when quest 92421 is active and quest 92421 is complete
  label: dq017
  turnin 92421
  goto "Undercity" 57.40 90.40

step "ACCEPT [Unending Torment] from Master Apothecary Faranell" when quest 97289 is not active and quest 97289 is not completed and level >= 15 and quest 97288 is completed
  label: dq018
  accept 97289
  goto "Undercity" 48.82 69.28
  > Bring the Head of the Baron to the body of Othmar in the Undercity.

step "TURN IN [Unending Torment] to Unfinished Abomination" when quest 97289 is active
  label: dq019
  turnin 97289
  goto "Undercity" 45.88 61.70

step "TURN IN [The Wrath of Rath'mael] to Deathguard Kristof" when quest 92422 is active and quest 92422 is complete
  label: dq020
  turnin 92422
  goto "Tirisfal Glades" 65.25 60.20
]])
