ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 303 "The Dark Iron War"
  quest 377 "Crime and Punishment"
  quest 378 "The Fury Runs Deep"
  quest 386 "What Comes Around..."
  quest 387 "Quell The Uprising"
  quest 388 "The Color of Blood"
  quest 389 "Bazil Thredd"
  quest 391 "The Stockade Riots"
  npc 270 "Councilman Millstipe"
  npc 859 "Guard Berton"
  npc 1074 "Motley Garmason"
  npc 1719 "Warden Thelwater"
  npc 1721 "Nikova Raskol"

guide a-the-stockade
title: The Stockade (22-30)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 22-30
version: 2

step "About this guide"
  label: dq001
  > The Stockade, levels 22-30. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [What Comes Around...], [Crime and Punishment], [Quell The Uprising], [The Color of Blood], [The Fury Runs Deep], [The Stockade Riots].
  > Boss steps need a click after the kill.

step "ACCEPT [What Comes Around...] from Guard Berton" when quest 386 is not active and quest 386 is not completed and level >= 22
  label: dq002
  accept 386
  goto "Redridge Mountains" 21.17 46.58
  > Bring the head of Targorr the Dread to Guard Berton in Lakeshire.

step "ACCEPT [Crime and Punishment] from Councilman Millstipe" when quest 377 is not active and quest 377 is not completed and level >= 22
  label: dq003
  accept 377
  goto "Duskwood" 71.92 47.79
  > Councilman Millstipe of Darkshire wants you to bring him the hand of Dextren Ward.

step "ACCEPT [Quell The Uprising] from Warden Thelwater" when quest 387 is not active and quest 387 is not completed and level >= 22
  label: dq004
  accept 387
  goto "Stormwind City" 51.49 69.38
  > Warden Thelwater of Stormwind wants you to kill 10 Defias Prisoners, 8 Defias Convicts, and 8 Defias Insurgents in The Stockade.

step "ACCEPT [The Stockade Riots] from Warden Thelwater" when quest 391 is not active and quest 391 is not completed and level >= 16 and quest 389 is completed
  label: dq005
  accept 391
  goto "Stormwind City" 51.49 69.38
  > Needs the earlier quest [Bazil Thredd] done first. This step stays hidden until then.
  > Kill Bazil Thredd and bring his head back to Warden Thelwater at the Stockade.

step "ACCEPT [The Color of Blood] from Nikova Raskol" when quest 388 is not active and quest 388 is not completed and level >= 22
  label: dq006
  accept 388
  goto "Stormwind City" 73.78 54.65
  > Nikova Raskol of Stormwind wants you to collect 10 Red Wool Bandanas.

step "ACCEPT [The Fury Runs Deep] from Motley Garmason" when quest 378 is not active and quest 378 is not completed and level >= 22 and quest 303 is completed
  label: dq007
  accept 378
  goto "Wetlands" 49.67 18.23
  > Needs the earlier quest [The Dark Iron War] done first. This step stays hidden until then.
  > Motley Garmason wants Kam Deepfury's head brought to him at Dun Modr.

step "Enter The Stockade Dungeon with Your Group"
  label: s0001
  enter "The Stockade"
  > Quest items and kills you collect while clearing:
  > [Quell The Uprising] Defias Convict
  > [Quell The Uprising] Defias Insurgent
  > [Quell The Uprising] Defias Prisoner
  > [The Color of Blood] Red Wool Bandana

step "KILL Targorr the Dread"
  label: s0002
  > There will be Defias enemies surrounding him in the room.
  > Use CC on the Defias before the encounter.
  > DPS should focus on the adds before engaging Targorr the Dread.
  > Finish off the CC'd adds after killing the boss.

step "LOOT Head of Targorr from Targorr the Dread for [What Comes Around...]" when quest 386 is active
  label: dq008
  complete 386

step "KILL Kam Deepfury"
  label: s0004
  > There will be Defias enemies surrounding him in the room.
  > Use CC on the Defias before the encounter.
  > DPS should focus on the adds before engaging Kam Deepfury.
  > Finish off the CC'd adds after killing the boss.

step "LOOT Head of Deepfury from Kam Deepfury for [The Fury Runs Deep]" when quest 378 is active
  label: dq009
  complete 378

step "KILL Hamhock"
  label: s0006
  > There will be two Defias enemies along side Hamhock.
  > Use CC on them if possible before starting the enounter.
  > All DPS should focus on killing a single add at a time before switching to Hamhock.
  > Hamhock will cast "Chain Lightning" which will deal heavy damage to bunched up allies, so spread out as best as possible.

step "KILL Bazil Thredd"
  label: s0008
  > It will be important to keep the tank topped off during this encounter.
  > His "Smoke Bomb" ability will stun the group for 4 seconds upon use.
  > Bazil Thredd deals high amounts of single target damage.

step "LOOT Head of Bazil Thredd from Bazil Thredd for [The Stockade Riots]" when quest 391 is active
  label: dq010
  complete 391

step "KILL Dextren Ward"
  label: s0010
  > His "Intimidating Shout" ability will cause your group to run in fear.
  > It is important to clear any area around him before engaging.
  > If you pull extra adds during the fear, be sure to use CC abilities on them as best you can.
  > DPS should focus down Dextren Ward as soon as possible.

step "LOOT Hand of Dextren Ward from Dextren Ward for [Crime and Punishment]" when quest 377 is active
  label: dq011
  complete 377

step "KILL Bruegal Ironknuckle"
  label: s0012
  > This is a rare mob that may not be available.
  > Clear adds before engaging him and kill the boss.

step "FINISH quest kills and loot from the trash" when quest 387 is active or quest 388 is active
  label: dq012
  complete 387 objective=1 when quest 387 is active
  complete 387 objective=2 when quest 387 is active
  complete 387 objective=3 when quest 387 is active
  complete 388 when quest 388 is active
  > KILL Defias Prisoner [Quell The Uprising]
  > KILL Defias Convict [Quell The Uprising]
  > KILL Defias Insurgent [Quell The Uprising]
  > LOOT Red Wool Bandana [The Color of Blood]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave The Stockade" when zone is "The Stockade"
  label: dq013
  leave "The Stockade"
  > Hearth or run out, then hand in your quests.

step "TURN IN [What Comes Around...] to Guard Berton" when quest 386 is active and quest 386 is complete
  label: dq014
  turnin 386
  goto "Redridge Mountains" 21.17 46.58

step "TURN IN [Crime and Punishment] to Councilman Millstipe" when quest 377 is active and quest 377 is complete
  label: dq015
  turnin 377
  goto "Duskwood" 71.92 47.79

step "TURN IN [The Color of Blood] to Nikova Raskol" when quest 388 is active and quest 388 is complete
  label: dq016
  turnin 388
  goto "Stormwind City" 73.78 54.65

step "TURN IN [Quell The Uprising] to Warden Thelwater" when quest 387 is active and quest 387 is complete
  label: dq017
  turnin 387
  goto "Stormwind City" 51.49 69.38

step "TURN IN [The Stockade Riots] to Warden Thelwater" when quest 391 is active and quest 391 is complete
  label: dq018
  turnin 391
  goto "Stormwind City" 51.49 69.38

step "TURN IN [The Fury Runs Deep] to Motley Garmason" when quest 378 is active and quest 378 is complete
  label: dq019
  turnin 378
  goto "Wetlands" 49.67 18.23
]])
