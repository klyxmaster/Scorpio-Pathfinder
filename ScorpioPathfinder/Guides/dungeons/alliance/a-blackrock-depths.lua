ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 3701 "The Smoldering Ruins of Thaurissan"
  quest 3801 "Dark Iron Legacy"
  quest 3802 "Dark Iron Legacy"
  quest 4022 "A Taste of Flame"
  quest 4023 "A Taste of Flame"
  quest 4024 "A Taste of Flame"
  quest 4123 "The Heart of the Mountain"
  quest 4126 "Hurley Blackbreath"
  quest 4128 "Ragnar Thunderbrew"
  quest 4136 "Ribbly Screwspigot"
  quest 4201 "The Love Potion"
  quest 4224 "The True Masters"
  quest 4241 "Marshal Windsor"
  quest 4242 "Abandoned Hope"
  quest 4262 "Overmaster Pyron"
  quest 4263 "Incendius!"
  quest 4264 "A Crumpled Up Note"
  quest 4282 "A Shred of Hope"
  quest 4286 "The Good Stuff"
  quest 4322 "Jail Break!"
  quest 4324 "Yuka Screwspigot"
  quest 4341 "Kharan Mighthammer"
  quest 4342 "Kharan's Tale"
  quest 4361 "The Bearer of Bad News"
  quest 4362 "The Fate of the Kingdom"
  quest 4363 "The Princess's Surprise"
  quest 7627 "Wheel of the Black March"
  npc 1267 "Ragnar Thunderbrew"
  npc 2784 "King Magni Bronzebeard"
  npc 8888 "Franclorn Forgewright"
  npc 8929 "Princess Moira Bronzebeard"
  npc 9021 "Kharan Mighthammer"
  npc 9023 "Marshal Windsor"
  npc 9177 "Oralius"
  npc 9459 "Cyrus Therepentous"
  npc 9500 "Mistress Nagmara"
  npc 9536 "Maxwort Uberglint"
  npc 9544 "Yuka Screwspigot"
  npc 9560 "Marshal Maxwell"
  npc 9561 "Jalinda Sprig"
  npc 14437 "Gorzeeki Wildeyes"
  item 11446 "A Crumpled Up Note"

guide a-blackrock-depths
title: Blackrock Depths (52-60)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 52-60
version: 2

step "About this guide"
  label: dq001
  > Blackrock Depths, levels 52-60. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Dark Iron Legacy], [Ribbly Screwspigot], [The Love Potion], [Marshal Windsor], [Abandoned Hope], [The Heart of the Mountain], [Hurley Blackbreath], [Incendius!], [The Good Stuff], [A Taste of Flame], [A Crumpled Up Note], [A Shred of Hope], [Jail Break!], [Kharan Mighthammer], [Kharan's Tale], [The Bearer of Bad News], [The Fate of the Kingdom], [The Princess's Surprise], [Wheel of the Black March] (class quest).
  > Boss steps need a click after the kill.

step "ACCEPT [Dark Iron Legacy] from Franclorn Forgewright" when quest 3802 is not active and quest 3802 is not completed and level >= 48 and quest 3801 is completed
  label: dq002
  accept 3802
  > Needs the earlier quest [Dark Iron Legacy] done first. This step stays hidden until then.
  > Slay Fineous Darkvire and recover the great hammer, Ironfel. Take Ironfel to the Shrine of Thaurissan and place it on the statue of Franclorn Forgewright.

step "GET Gromsblood for [The Love Potion]" when quest 4201 is active
  label: dq003
  complete 4201 objective=1
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Giant Silver Vein for [The Love Potion]" when quest 4201 is active
  label: dq004
  complete 4201 objective=2
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "ACCEPT [Ribbly Screwspigot] from Yuka Screwspigot" when quest 4136 is not active and quest 4136 is not completed and level >= 48 and quest 4324 is completed
  label: dq005
  accept 4136
  goto "Burning Steppes" 66.06 21.95
  > Needs the earlier quest [Yuka Screwspigot] done first. This step stays hidden until then.
  > Bring Ribbly's Head to Yuka Screwspigot in the Burning Steppes.

step "ACCEPT [The Heart of the Mountain] from Maxwort Uberglint" when quest 4123 is not active and quest 4123 is not completed and level >= 50
  label: dq006
  accept 4123
  goto "Burning Steppes" 65.15 23.91
  > Bring the Heart of the Mountain to Maxwort Uberglint in the Burning Steppes.

step "ACCEPT [A Taste of Flame] from Cyrus Therepentous" when quest 4024 is not active and quest 4024 is not completed and level >= 52 and (quest 4022 is completed or quest 4023 is completed)
  label: dq007
  accept 4024
  goto "Burning Steppes" 95.09 31.56
  > Needs the earlier quest [A Taste of Flame] and [A Taste of Flame] done first. This step stays hidden until then.
  > Travel to Blackrock Depths and slay Bael'Gar.

step "ACCEPT [The Good Stuff] from Oralius" when quest 4286 is not active and quest 4286 is not completed and level >= 50
  label: dq008
  accept 4286
  goto "Burning Steppes" 84.56 68.68
  > Travel to Blackrock Depths and recover 20 Dark Iron Fanny Packs. Return to Oralius when you have completed this task. You assume that the Dark Iron dwarves inside Blackrock Depths carry these 'fanny pack' contraptions.

step "ACCEPT [Marshal Windsor] from Marshal Maxwell" when quest 4241 is not active and quest 4241 is not completed and level >= 48 and quest 4224 is completed
  label: dq009
  accept 4241
  goto "Burning Steppes" 84.74 69.02
  > Needs the earlier quest [The True Masters] done first. This step stays hidden until then.
  > Travel to Blackrock Mountain in the northwest and enter Blackrock Depths. Find out what became of Marshal Windsor.

step "ACCEPT [Incendius!] from Jalinda Sprig" when quest 4263 is not active and quest 4263 is not completed and level >= 48 and quest 4262 is completed
  label: dq010
  accept 4263
  goto "Burning Steppes" 85.41 70.06
  > Needs the earlier quest [Overmaster Pyron] done first. This step stays hidden until then.
  > Find Lord Incendius in Blackrock Depths and destroy him!

step "ACCEPT [Hurley Blackbreath] from Ragnar Thunderbrew" when quest 4126 is not active and quest 4126 is not completed and level >= 50 and quest 4128 is completed
  label: dq011
  accept 4126
  goto "Dun Morogh" 46.83 52.36
  > Needs the earlier quest [Ragnar Thunderbrew] done first. This step stays hidden until then.
  > Bring the Lost Thunderbrew Recipe to Ragnar Thunderbrew in Kharanos.

step "ACCEPT [Kharan Mighthammer] from King Magni Bronzebeard" when quest 4341 is not active and quest 4341 is not completed and level >= 50 and quest 3701 is completed
  label: dq012
  accept 4341
  goto "Ironforge" 39.09 56.20
  > Needs the earlier quest [The Smoldering Ruins of Thaurissan] done first. This step stays hidden until then.
  > Travel to Blackrock Depths and find Kharan Mighthammer.

step "Run down the chain"
  label: s0001
  goto "Searing Gorge" 37.25 94.39 radius=5

step "Enter the building"
  label: s0002

step "Continue down and run down the chain"
  label: s0003
  goto "Searing Gorge" 34.86 99.20 radius=5

step "Enter the building"
  label: s0004
  goto "Searing Gorge" 32.55 94.94 radius=5

step "Follow the path"
  label: s0005
  goto "Searing Gorge" 26.88 83.87 radius=30

step "Enter the Blackrock Depths Dungeon with Your Group"
  label: s0006
  enter "Blackrock Depths"
  > Quest items and kills you collect while clearing:
  > [A Taste of Flame] Encased Fiery Essence
  > [Hurley Blackbreath] Lost Thunderbrew Recipe
  > [Ribbly Screwspigot] Ribbly's Head
  > [The Good Stuff] Dark Iron Fanny Pack
  > [The Heart of the Mountain] The Heart of the Mountain
  > [The Love Potion] Nagmara's Filled Vial
  > [Wheel of the Black March] Dark Iron Ore

step "ACCEPT [The Love Potion] from Mistress Nagmara" when quest 4201 is not active and quest 4201 is not completed and level >= 50
  label: dq013
  accept 4201
  > Bring 4 Gromsblood, 10 Giant Silver Veins and Nagmara's Filled Vial to Mistress Nagmara in Blackrock Depths.

step "TURN IN [Marshal Windsor] to Marshal Windsor" when quest 4241 is active
  label: dq014
  turnin 4241

step "ACCEPT [Abandoned Hope] from Marshal Windsor" when quest 4242 is not active and quest 4242 is not completed and level >= 48 and quest 4241 is completed
  label: dq015
  accept 4242
  > Give Marshal Maxwell the bad news.

step "TURN IN [A Crumpled Up Note] to Marshal Windsor" when quest 4264 is active
  label: dq016
  turnin 4264

step "ACCEPT [A Shred of Hope] from Marshal Windsor" when quest 4282 is not active and quest 4282 is not completed and level >= 50 and quest 4264 is completed
  label: dq017
  accept 4282
  > Return Marshal Windsor's Lost Information.

step "ACCEPT [Jail Break!] from Marshal Windsor" when quest 4322 is not active and quest 4322 is not completed and level >= 50 and quest 4282 is completed
  label: dq018
  accept 4322
  > Help Marshal Windsor get his gear back and free his friends. Return to Marshal Maxwell if you succeed.

step "TURN IN [Kharan Mighthammer] to Kharan Mighthammer" when quest 4341 is active
  label: dq019
  turnin 4341

step "ACCEPT [Kharan's Tale] from Kharan Mighthammer" when quest 4342 is not active and quest 4342 is not completed and level >= 50
  label: dq020
  accept 4342
  > Listen as Kharan Mighthammer tells his story.

step "TURN IN [Kharan's Tale] to Kharan Mighthammer" when quest 4342 is active
  label: dq021
  turnin 4342

step "ACCEPT [The Bearer of Bad News] from Kharan Mighthammer" when quest 4361 is not active and quest 4361 is not completed and level >= 50 and quest 4341 is completed
  label: dq022
  accept 4361
  > Return to Ironforge and deliver the bad news to King Magni Bronzebeard.

step "ACCEPT [The Princess's Surprise] from Princess Moira Bronzebeard" when quest 4363 is not active and quest 4363 is not completed and level >= 50 and quest 4362 is completed
  label: dq023
  accept 4363
  > Return to Ironforge and speak with King Magni Bronzebeard.

step "KILL High Interrogator Gerstahn"
  label: s0007
  > Her most dangerous ability is "Psychic Scream" which will fear the entire group, possibly leading to adds being pulled.
  > "Fear Ward" and "Tremor Totem" will come in very handy during this encounter.
  > Fight her in a corner of the room to try and control where your party runs during fear.
  > Dispel her "Shadow Word: Pain" when applicable.
  > Interrupt her "Mana Burn" when possible also.
  > The "Prison Cell Key" is important to loot from her before moving on.

step "ACCEPT [A Crumpled Up Note] from A Crumpled Up Note" when quest 4264 is not active and quest 4264 is not completed and level >= 50 and quest 4242 is completed and item 11446 >= 1
  label: dq024
  accept 4264
  > Use the A Crumpled Up Note from your bags to start this quest.
  > You may have just stumbled on to something that Marshal Windsor would be interested in seeing. There may be hope, after all.

step "KILL Lord Roccor"
  label: s0009
  > This boss can use "Earth Shock" which will interrupt any casters spells and prevent casting for 2 seconds.
  > It also casts "Flame Shock" which will leave a dot on a party member.

step "KILL Houndmaster Grebmar"
  label: s0011
  > Before engaging him, pull and kill the two packs of hounds patrolling the room with him.
  > Range should keep their distance to avoid being interrupted with "Pummel".
  > Other than that, this is a pretty straight forward encounter.

step "Defeat the Ring of the Law"
  label: s0013
  > There are multiple bosses that can appear in this event.
  > Gorosh the Dervish: Spread out to avoid "Whirlwind" damage and try to heal outside of "Mortal Strike".
  > Grizzle: Range should stay at max distance to avoid "Earth Shock".
  > Eviscerator: If applicable, have a priest use "Shadow Protection".
  > Ok'Thor the Breaker: He will use "Polymorph" on a random player in the group, which will need to be dispelled asap.
  > Anub'Shiah: Dispel it's "Curse of Tongues" and "Enveloping Web" abilities immidiately.
  > Hedrum the Creeper: Dispel the it's "Paralyzing Poison" and "Baneful Poison" when possible.

step "KILL Fineous Darkvire"
  label: s0015
  > Clear all enemies along the path he patrols before engaging.
  > This boss hits very hard, so extra healing may be required.
  > Be sure to interrupt his "Holy Light" as to not prolong the encounter.
  > Ranged should keep their distance as he will interrupt you otherwise.

step "LOOT Ironfel from Fineous Darkvire for [Dark Iron Legacy]" when quest 3802 is active
  label: dq025
  complete 3802

step "TURN IN [Dark Iron Legacy] to Monument of Franclorn Forgewright" when quest 3802 is active and quest 3802 is complete
  label: dq026
  turnin 3802

step "KILL Lord Incendius"
  label: s0017
  > The most important thing for this encounter is to not get knocked off the platform.
  > Avoid its "Mighty Blow" ability to ensure that.

step "KILL Lord Incendius for [Incendius!]" when quest 4263 is active
  label: dq027
  complete 4263

step "KILL Pyromancer Loregrain"
  label: s0019
  > This is an optional boss and may be skipped.
  > Destroy his totems when they are summoned.

step "KILL Bael'Gar"
  label: s0021
  > This is an optional boss and may be skipped.
  > He will spawn adds which need to be killed quickly.
  > The tank will need to face him away from the group to prevent damage from "Magma Splash".

step "KILL General Angerforge"
  label: s0023
  > This boss is optional.
  > During the encounter, he will summon adds which need to be AoE'd down.
  > Aside from the tanks picking up adds, the fight is straight forward.

step "LOOT Marshal Windsor's Lost Information from General Angerforge for [A Shred of Hope]" when quest 4282 is active
  label: dq028
  complete 4282 objective=1

step "KILL Golem Lord Argelmach"
  label: s0025
  > This boss is optional.
  > Have the group spread out as far as possible.

step "LOOT Marshal Windsor's Lost Information from Golem Lord Argelmach for [A Shred of Hope]" when quest 4282 is active
  label: dq029
  complete 4282 objective=2

step "TURN IN [A Shred of Hope] to Marshal Windsor" when quest 4282 is active and quest 4282 is complete
  label: dq030
  turnin 4282

step "KILL Phalanx"
  label: s0027
  > Purchase 6 Dark Iron Ale Mugs from Plugger and give them to Private Rocknot.
  > This will enrage him and cause Phalanx to burst through the door.
  > The group should spread out as far as possible to avoid "Thunderclap".
  > Heavy AoE healing will be needed for the encounter.

step "KILL Ambassador Flamelash"
  label: s0029
  > During the encounter, adds will spawn.
  > They will need to be killed before reaching Flamelash.

step "KILL Panzor the Invincible"
  label: s0031
  > This is a rare mob that may not be available.
  > Casters need to watch out for its "Spell Reflection" ability.

step "Defeat the Chest of the Seven Encounter"
  label: s0033
  > They will spawn and come at you one at a time.
  > Each possesses a couple of weakened abilities from a class.
  > Interrupt whenever possible and burn them down quickly.

step "KILL Magmus"
  label: s0035
  > To open the door, kill Shadowforge Flame Keepers and collect two Shadowforge Torches.
  > Use them to light the braziers that open the door to Magmus.
  > For this encounter, the tank will need to position Magmus properly.
  > If this doesn't happen, the group will take heavy damage from the flame vents in the room.

step "KILL Emperor Dagran Thaurissan"
  label: s0037
  > During the encounter, your group will need to decide what to do with Princess Moira Bronzebeard.
  > Keep her CC'd if you chose to save her while keeping her away from AoE damage.
  > If you fail to keep her controlled, have a group member dedicated to interrupting her healing abilities.
  > Kill adds then focus on the boss.

step "KILL Emperor Dagran Thaurissan for [The Fate of the Kingdom]" when quest 4362 is active
  label: dq031
  complete 4362

step "TURN IN [The Fate of the Kingdom] to Princess Moira Bronzebeard" when quest 4362 is active and quest 4362 is complete
  label: dq032
  turnin 4362

step "FINISH quest kills and loot from the trash" when quest 4024 is active or quest 4123 is active or quest 4126 is active or quest 4136 is active or quest 4201 is active or quest 4286 is active or quest 7627 is active
  label: dq033
  complete 4136 when quest 4136 is active
  complete 4201 objective=3 when quest 4201 is active
  complete 4123 when quest 4123 is active
  complete 4126 when quest 4126 is active
  complete 4286 when quest 4286 is active
  complete 4024 when quest 4024 is active
  complete 7627 objective=2 when quest 7627 is active
  > LOOT Ribbly's Head [Ribbly Screwspigot]
  > LOOT Nagmara's Filled Vial [The Love Potion]
  > LOOT The Heart of the Mountain [The Heart of the Mountain]
  > LOOT Lost Thunderbrew Recipe [Hurley Blackbreath]
  > LOOT Dark Iron Fanny Pack [The Good Stuff]
  > LOOT Encased Fiery Essence [A Taste of Flame]
  > LOOT Dark Iron Ore [Wheel of the Black March]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "TURN IN [The Love Potion] to Mistress Nagmara" when quest 4201 is active and quest 4201 is complete
  label: dq034
  turnin 4201

step "Leave Blackrock Depths" when zone is "Blackrock Depths"
  label: dq035
  leave "Blackrock Depths"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Abandoned Hope] to Marshal Maxwell" when quest 4242 is active
  label: dq036
  turnin 4242
  goto "Burning Steppes" 84.74 69.02

step "TURN IN [Jail Break!] to Marshal Maxwell" when quest 4322 is active
  label: dq037
  turnin 4322
  goto "Burning Steppes" 84.74 69.02

step "TURN IN [The Good Stuff] to Oralius" when quest 4286 is active and quest 4286 is complete
  label: dq038
  turnin 4286
  goto "Burning Steppes" 84.56 68.68

step "TURN IN [Incendius!] to Jalinda Sprig" when quest 4263 is active and quest 4263 is complete
  label: dq039
  turnin 4263
  goto "Burning Steppes" 85.41 70.06

step "TURN IN [A Taste of Flame] to Cyrus Therepentous" when quest 4024 is active and quest 4024 is complete
  label: dq040
  turnin 4024
  goto "Burning Steppes" 95.09 31.56

step "TURN IN [Ribbly Screwspigot] to Yuka Screwspigot" when quest 4136 is active and quest 4136 is complete
  label: dq041
  turnin 4136
  goto "Burning Steppes" 66.06 21.95

step "TURN IN [The Heart of the Mountain] to Maxwort Uberglint" when quest 4123 is active and quest 4123 is complete
  label: dq042
  turnin 4123
  goto "Burning Steppes" 65.15 23.91

step "TURN IN [Wheel of the Black March] to Gorzeeki Wildeyes" when quest 7627 is active and quest 7627 is complete
  label: dq043
  turnin 7627
  goto "Burning Steppes" 12.44 31.63

step "TURN IN [Hurley Blackbreath] to Ragnar Thunderbrew" when quest 4126 is active and quest 4126 is complete
  label: dq044
  turnin 4126
  goto "Dun Morogh" 46.83 52.36

step "TURN IN [The Bearer of Bad News] to King Magni Bronzebeard" when quest 4361 is active
  label: dq045
  turnin 4361
  goto "Ironforge" 39.09 56.20

step "TURN IN [The Princess's Surprise] to King Magni Bronzebeard" when quest 4363 is active
  label: dq046
  turnin 4363
  goto "Ironforge" 39.09 56.20

step "ACCEPT [The Fate of the Kingdom] from King Magni Bronzebeard" when quest 4362 is not active and quest 4362 is not completed and level >= 50 and quest 4361 is completed
  label: dq047
  accept 4362
  goto "Ironforge" 39.09 56.20
  > Return to Blackrock Depths and rescue Princess Moira Bronzebeard from the evil clutches of Emperor Dagran Thaurissan.
  > You finish this one on your next run through Blackrock Depths.
]])
