ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 3801 "Dark Iron Legacy"
  quest 3802 "Dark Iron Legacy"
  quest 3906 "Disharmony of Flame"
  quest 3907 "Disharmony of Fire"
  quest 3981 "Commander Gor'shak"
  quest 3982 "What Is Going On?"
  quest 4001 "What Is Going On?"
  quest 4002 "The Eastern Kingdom"
  quest 4003 "The Royal Rescue"
  quest 4004 "The Princess Saved?"
  quest 4022 "A Taste of Flame"
  quest 4023 "A Taste of Flame"
  quest 4024 "A Taste of Flame"
  quest 4062 "The Rise of the Machines"
  quest 4063 "The Rise of the Machines"
  quest 4081 "KILL ON SIGHT: Dark Iron Dwarves"
  quest 4082 "KILL ON SIGHT: High Ranking Dark Iron Officials"
  quest 4121 "Precarious Predicament"
  quest 4122 "Grark Lorkrub"
  quest 4123 "The Heart of the Mountain"
  quest 4132 "Operation: Death to Angerforge"
  quest 4133 "Vivian Lagrave"
  quest 4134 "Lost Thunderbrew Recipe"
  quest 4136 "Ribbly Screwspigot"
  quest 4201 "The Love Potion"
  quest 4324 "Yuka Screwspigot"
  quest 7201 "The Last Element"
  quest 7627 "Wheel of the Black March"
  quest 97197 "Fragment of the Firelands"
  npc 2921 "Lotwil Veriatus"
  npc 4949 "Thrall"
  npc 8888 "Franclorn Forgewright"
  npc 8929 "Princess Moira Bronzebeard"
  npc 9020 "Commander Gor'shak"
  npc 9077 "Warlord Goretooth"
  npc 9078 "Shadowmage Vivian Lagrave"
  npc 9080 "Lexlort"
  npc 9081 "Galamav the Marksman"
  npc 9084 "Thunderheart"
  npc 9459 "Cyrus Therepentous"
  npc 9500 "Mistress Nagmara"
  npc 9520 "Grark Lorkrub"
  npc 9536 "Maxwort Uberglint"
  npc 9544 "Yuka Screwspigot"
  npc 14437 "Gorzeeki Wildeyes"
  npc 259119 "Alaana Stormwalker"

guide h-blackrock-depths
title: Blackrock Depths (52-60)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 52-60
version: 2

step "About this guide"
  label: dq001
  > Blackrock Depths, levels 52-60. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Dark Iron Legacy], [Commander Gor'shak], [KILL ON SIGHT: Dark Iron Dwarves], [Ribbly Screwspigot], [What Is Going On?], [The Eastern Kingdom], [KILL ON SIGHT: High Ranking Dark Iron Officials], [The Love Potion], [The Last Element], [The Heart of the Mountain], [Lost Thunderbrew Recipe], [Fragment of the Firelands], [Disharmony of Fire], [A Taste of Flame], [The Rise of the Machines], [Precarious Predicament], [Operation: Death to Angerforge], [The Royal Rescue], [The Princess Saved?], [Wheel of the Black March] (class quest).
  > Boss steps need a click after the kill.

step "ACCEPT [Dark Iron Legacy] from Franclorn Forgewright" when quest 3802 is not active and quest 3802 is not completed and level >= 48 and quest 3801 is completed
  label: dq002
  accept 3802
  > Needs the earlier quest [Dark Iron Legacy] done first. This step stays hidden until then.
  > Slay Fineous Darkvire and recover the great hammer, Ironfel. Take Ironfel to the Shrine of Thaurissan and place it on the statue of Franclorn Forgewright.

step "ACCEPT [Fragment of the Firelands] from Alaana Stormwalker" when quest 97197 is not active and quest 97197 is not completed and level >= 46
  label: dq003
  accept 97197
  > Recover a Fragment of the Firelands from Blackrock Depths for Alaana Stormwalker in Mulgore.

step "GET Gromsblood for [The Love Potion]" when quest 4201 is active
  label: dq004
  complete 4201 objective=1
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Giant Silver Vein for [The Love Potion]" when quest 4201 is active
  label: dq005
  complete 4201 objective=2
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "ACCEPT [Commander Gor'shak] from Galamav the Marksman" when quest 3981 is not active and quest 3981 is not completed and level >= 48 and quest 3906 is completed
  label: dq006
  accept 3981
  goto "Badlands" 5.96 47.73
  > Needs the earlier quest [Disharmony of Flame] done first. This step stays hidden until then.
  > Find Commander Gor'shak in Blackrock Depths.

step "ACCEPT [KILL ON SIGHT: Dark Iron Dwarves] from WANTED" when quest 4081 is not active and quest 4081 is not completed and level >= 48
  label: dq007
  accept 4081
  goto "Badlands" 3.74 47.43
  > Venture to Blackrock Depths and destroy the vile aggressors!

step "ACCEPT [The Last Element] from Shadowmage Vivian Lagrave" when quest 7201 is not active and quest 7201 is not completed and level >= 48
  label: dq008
  accept 7201
  goto "Badlands" 2.90 47.76
  > Travel to Blackrock Depths and recover 10 Essence of the Elements. Your first inclination is to search the golems and golem makers. You remember Vivian Lagrave also muttering something about elementals.

step "ACCEPT [Lost Thunderbrew Recipe] from Shadowmage Vivian Lagrave" when quest 4134 is not active and quest 4134 is not completed and level >= 50 and quest 4133 is completed
  label: dq009
  accept 4134
  goto "Badlands" 2.90 47.76
  > Needs the earlier quest [Vivian Lagrave] done first. This step stays hidden until then.
  > Bring the Lost Thunderbrew Recipe to Vivian Lagrave in Kargath.

step "ACCEPT [Disharmony of Fire] from Thunderheart" when quest 3907 is not active and quest 3907 is not completed and level >= 48 and quest 3906 is completed
  label: dq010
  accept 3907
  goto "Badlands" 3.33 48.26
  > Needs the earlier quest [Disharmony of Flame] done first. This step stays hidden until then.
  > Enter Blackrock Depths and track down Lord Incendius. Slay him and return any source of information you may find to Thunderheart.

step "ACCEPT [The Rise of the Machines] from Lotwil Veriatus" when quest 4063 is not active and quest 4063 is not completed and level >= 52 and quest 4062 is completed
  label: dq011
  accept 4063
  goto "Badlands" 25.95 44.87
  > Needs the earlier quest [The Rise of the Machines] done first. This step stays hidden until then.
  > Find and slay Golem Lord Argelmach. Return his head to Lotwil. You will also need to collect 10 Intact Elemental Cores from the Ragereaver Golems and Warbringer Constructs protecting Argelmach. You know this because you are psychic.

step "ACCEPT [Ribbly Screwspigot] from Yuka Screwspigot" when quest 4136 is not active and quest 4136 is not completed and level >= 48 and quest 4324 is completed
  label: dq012
  accept 4136
  goto "Burning Steppes" 66.06 21.95
  > Needs the earlier quest [Yuka Screwspigot] done first. This step stays hidden until then.
  > Bring Ribbly's Head to Yuka Screwspigot in the Burning Steppes.

step "ACCEPT [The Heart of the Mountain] from Maxwort Uberglint" when quest 4123 is not active and quest 4123 is not completed and level >= 50
  label: dq013
  accept 4123
  goto "Burning Steppes" 65.15 23.91
  > Bring the Heart of the Mountain to Maxwort Uberglint in the Burning Steppes.

step "ACCEPT [Precarious Predicament] from Grark Lorkrub" when quest 4121 is not active and quest 4121 is not completed and level >= 52 and quest 4122 is completed
  label: dq014
  accept 4121
  goto "Burning Steppes" 40.20 34.24
  > Needs the earlier quest [Grark Lorkrub] done first. This step stays hidden until then.
  > Escort your prisoner, Grark Lorkrub, through Burning Steppes and through Blackrock Mountain to the Searing Gorge.

step "ACCEPT [A Taste of Flame] from Cyrus Therepentous" when quest 4024 is not active and quest 4024 is not completed and level >= 52 and (quest 4022 is completed or quest 4023 is completed)
  label: dq015
  accept 4024
  goto "Burning Steppes" 95.09 31.56
  > Needs the earlier quest [A Taste of Flame] and [A Taste of Flame] done first. This step stays hidden until then.
  > Travel to Blackrock Depths and slay Bael'Gar.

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
  > [KILL ON SIGHT: Dark Iron Dwarves] Anvilrage Footman
  > [KILL ON SIGHT: Dark Iron Dwarves] Anvilrage Guardsman
  > [KILL ON SIGHT: Dark Iron Dwarves] Anvilrage Warden
  > [KILL ON SIGHT: High Ranking Dark Iron Officials] Anvilrage Medic
  > [KILL ON SIGHT: High Ranking Dark Iron Officials] Anvilrage Officer
  > [KILL ON SIGHT: High Ranking Dark Iron Officials] Anvilrage Soldier
  > [Lost Thunderbrew Recipe] Lost Thunderbrew Recipe

step "TURN IN [Commander Gor'shak] to Commander Gor'shak" when quest 3981 is active
  label: dq016
  turnin 3981

step "ACCEPT [What Is Going On?] from Commander Gor'shak" when quest 4001 is not active and quest 4001 is not completed and level >= 48 and quest 3982 is completed
  label: dq017
  accept 4001
  > Needs the earlier quest [What Is Going On?] done first. This step stays hidden until then.
  > Speak with Kharan Mighthammer and gather information about Princess Moira Bronzebeard's kidnapping. Take that information to Thrall in Orgrimmar.

step "ACCEPT [The Love Potion] from Mistress Nagmara" when quest 4201 is not active and quest 4201 is not completed and level >= 50
  label: dq018
  accept 4201
  > Bring 4 Gromsblood, 10 Giant Silver Veins and Nagmara's Filled Vial to Mistress Nagmara in Blackrock Depths.

step "ACCEPT [The Princess Saved?] from Princess Moira Bronzebeard" when quest 4004 is not active and quest 4004 is not completed and level >= 48 and quest 4003 is completed
  label: dq019
  accept 4004
  > Return to Thrall!

step "KILL High Interrogator Gerstahn"
  label: s0007
  > Her most dangerous ability is "Psychic Scream" which will fear the entire group, possibly leading to adds being pulled.
  > "Fear Ward" and "Tremor Totem" will come in very handy during this encounter.
  > Fight her in a corner of the room to try and control where your party runs during fear.
  > Dispel her "Shadow Word: Pain" when applicable.
  > Interrupt her "Mana Burn" when possible also.
  > The "Prison Cell Key" is important to loot from her before moving on.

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
  label: dq020
  complete 3802

step "TURN IN [Dark Iron Legacy] to Monument of Franclorn Forgewright" when quest 3802 is active and quest 3802 is complete
  label: dq021
  turnin 3802

step "KILL Lord Incendius"
  label: s0017
  > The most important thing for this encounter is to not get knocked off the platform.
  > Avoid its "Mighty Blow" ability to ensure that.

step "KILL Lord Incendius for [Disharmony of Fire]" when quest 3907 is active
  label: dq022
  complete 3907 objective=1

step "LOOT Tablet of Kurniya from Lord Incendius for [Disharmony of Fire]" when quest 3907 is active
  label: dq023
  complete 3907 objective=2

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

step "KILL General Angerforge for [Operation: Death to Angerforge]" when quest 4132 is active
  label: dq024
  complete 4132

step "KILL Golem Lord Argelmach"
  label: s0025
  > This boss is optional.
  > Have the group spread out as far as possible.

step "LOOT Head of Argelmach from Golem Lord Argelmach for [The Rise of the Machines]" when quest 4063 is active
  label: dq025
  complete 4063 objective=1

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

step "LOOT Fragment of the Firelands from Magmus for [Fragment of the Firelands]" when quest 97197 is active
  label: dq026
  complete 97197

step "KILL Emperor Dagran Thaurissan"
  label: s0037
  > During the encounter, your group will need to decide what to do with Princess Moira Bronzebeard.
  > Keep her CC'd if you chose to save her while keeping her away from AoE damage.
  > If you fail to keep her controlled, have a group member dedicated to interrupting her healing abilities.
  > Kill adds then focus on the boss.

step "KILL Emperor Dagran Thaurissan for [The Royal Rescue]" when quest 4003 is active
  label: dq027
  complete 4003

step "TURN IN [The Royal Rescue] to Princess Moira Bronzebeard" when quest 4003 is active and quest 4003 is complete
  label: dq028
  turnin 4003

step "FINISH quest kills and loot from the trash" when quest 4024 is active or quest 4063 is active or quest 4081 is active or quest 4082 is active or quest 4121 is active or quest 4123 is active or quest 4134 is active or quest 4136 is active or quest 4201 is active or quest 7201 is active or quest 7627 is active
  label: dq029
  complete 4081 objective=1 when quest 4081 is active
  complete 4081 objective=2 when quest 4081 is active
  complete 4081 objective=3 when quest 4081 is active
  complete 4136 when quest 4136 is active
  complete 4082 objective=1 when quest 4082 is active
  complete 4082 objective=2 when quest 4082 is active
  complete 4082 objective=3 when quest 4082 is active
  complete 4201 objective=3 when quest 4201 is active
  complete 7201 when quest 7201 is active
  complete 4123 when quest 4123 is active
  complete 4134 when quest 4134 is active
  complete 4024 when quest 4024 is active
  complete 4063 objective=2 when quest 4063 is active
  complete 4121 when quest 4121 is active
  complete 7627 objective=2 when quest 7627 is active
  > KILL Anvilrage Guardsman [KILL ON SIGHT: Dark Iron Dwarves]
  > KILL Anvilrage Warden [KILL ON SIGHT: Dark Iron Dwarves]
  > KILL Anvilrage Footman [KILL ON SIGHT: Dark Iron Dwarves]
  > LOOT Ribbly's Head [Ribbly Screwspigot]
  > KILL Anvilrage Medic [KILL ON SIGHT: High Ranking Dark Iron Officials]
  > KILL Anvilrage Soldier [KILL ON SIGHT: High Ranking Dark Iron Officials]
  > KILL Anvilrage Officer [KILL ON SIGHT: High Ranking Dark Iron Officials]
  > LOOT Nagmara's Filled Vial [The Love Potion]
  > LOOT Essence of the Elements [The Last Element]
  > LOOT The Heart of the Mountain [The Heart of the Mountain]
  > LOOT Lost Thunderbrew Recipe [Lost Thunderbrew Recipe]
  > LOOT Encased Fiery Essence [A Taste of Flame]
  > LOOT Intact Elemental Core [The Rise of the Machines]
  > LOOT Thorium Shackles [Precarious Predicament]
  > LOOT Dark Iron Ore [Wheel of the Black March]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "TURN IN [The Love Potion] to Mistress Nagmara" when quest 4201 is active and quest 4201 is complete
  label: dq030
  turnin 4201

step "Leave Blackrock Depths" when zone is "Blackrock Depths"
  label: dq031
  leave "Blackrock Depths"
  > Hearth or run out, then hand in your quests.

step "TURN IN [The Rise of the Machines] to Lotwil Veriatus" when quest 4063 is active and quest 4063 is complete
  label: dq032
  turnin 4063
  goto "Badlands" 25.95 44.87

step "TURN IN [Precarious Predicament] to Lexlort" when quest 4121 is active and quest 4121 is complete
  label: dq033
  turnin 4121
  goto "Badlands" 5.88 47.63

step "TURN IN [KILL ON SIGHT: Dark Iron Dwarves] to Warlord Goretooth" when quest 4081 is active and quest 4081 is complete
  label: dq034
  turnin 4081
  goto "Badlands" 5.81 47.52

step "TURN IN [Disharmony of Fire] to Thunderheart" when quest 3907 is active and quest 3907 is complete
  label: dq035
  turnin 3907
  goto "Badlands" 3.33 48.26

step "TURN IN [The Last Element] to Shadowmage Vivian Lagrave" when quest 7201 is active and quest 7201 is complete
  label: dq036
  turnin 7201
  goto "Badlands" 2.90 47.76

step "TURN IN [Lost Thunderbrew Recipe] to Shadowmage Vivian Lagrave" when quest 4134 is active and quest 4134 is complete
  label: dq037
  turnin 4134
  goto "Badlands" 2.90 47.76

step "TURN IN [Wheel of the Black March] to Gorzeeki Wildeyes" when quest 7627 is active and quest 7627 is complete
  label: dq038
  turnin 7627
  goto "Burning Steppes" 12.44 31.63

step "TURN IN [The Heart of the Mountain] to Maxwort Uberglint" when quest 4123 is active and quest 4123 is complete
  label: dq039
  turnin 4123
  goto "Burning Steppes" 65.15 23.91

step "TURN IN [Ribbly Screwspigot] to Yuka Screwspigot" when quest 4136 is active and quest 4136 is complete
  label: dq040
  turnin 4136
  goto "Burning Steppes" 66.06 21.95

step "TURN IN [A Taste of Flame] to Cyrus Therepentous" when quest 4024 is active and quest 4024 is complete
  label: dq041
  turnin 4024
  goto "Burning Steppes" 95.09 31.56

step "TURN IN [What Is Going On?] to Thrall" when quest 4001 is active
  label: dq042
  turnin 4001
  goto "Orgrimmar" 31.73 37.82

step "TURN IN [The Princess Saved?] to Thrall" when quest 4004 is active
  label: dq043
  turnin 4004
  goto "Orgrimmar" 31.73 37.82

step "ACCEPT [The Eastern Kingdom] from Thrall" when quest 4002 is not active and quest 4002 is not completed and level >= 48 and quest 4001 is completed
  label: dq044
  accept 4002
  goto "Orgrimmar" 31.73 37.82
  > Speak with Thrall if you are prepared to take on the mission he has planned.

step "TURN IN [The Eastern Kingdom] to Thrall" when quest 4002 is active
  label: dq045
  turnin 4002
  goto "Orgrimmar" 31.73 37.82

step "ACCEPT [Operation: Death to Angerforge] from Warlord Goretooth" when quest 4132 is not active and quest 4132 is not completed and level >= 52 and quest 4121 is completed
  label: dq046
  accept 4132
  goto "Badlands" 5.81 47.52
  > Travel to Blackrock Depths and slay General Angerforge! Return to Warlord Goretooth when the task is complete.
  > You finish this one on your next run through Blackrock Depths.

step "ACCEPT [KILL ON SIGHT: High Ranking Dark Iron Officials] from KILL ON SIGHT" when quest 4082 is not active and quest 4082 is not completed and level >= 50 and quest 4081 is completed
  label: dq047
  accept 4082
  goto "Badlands" 3.94 46.73
  > Venture to Blackrock Depths and destroy the vile aggressors!
  > You finish this one on your next run through Blackrock Depths.

step "TURN IN [KILL ON SIGHT: High Ranking Dark Iron Officials] to Warlord Goretooth" when quest 4082 is active and quest 4082 is complete
  label: dq048
  turnin 4082
  goto "Badlands" 5.81 47.52

step "TURN IN [Operation: Death to Angerforge] to Warlord Goretooth" when quest 4132 is active and quest 4132 is complete
  label: dq049
  turnin 4132
  goto "Badlands" 5.81 47.52

step "TURN IN [Fragment of the Firelands] to Alaana Stormwalker" when quest 97197 is active and quest 97197 is complete
  label: dq050
  turnin 97197

step "ACCEPT [The Royal Rescue] from Thrall" when quest 4003 is not active and quest 4003 is not completed and level >= 48 and quest 4002 is completed
  label: dq051
  accept 4003
  goto "Orgrimmar" 31.73 37.82
  > Slay Emperor Dagran Thaurissan and free Princess Moira Bronzebeard from his evil spell.
  > You finish this one on your next run through Blackrock Depths.
]])
