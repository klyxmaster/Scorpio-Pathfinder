ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 4729 "Kibler's Exotic Pets"
  quest 4734 "Egg Freezing"
  quest 4735 "Egg Collection"
  quest 4742 "Seal of Ascension"
  quest 4743 "Seal of Ascension"
  quest 4768 "The Darkstone Tablet"
  quest 4769 "Vivian Lagrave and the Darkstone Tablet"
  quest 4788 "The Final Tablets"
  quest 4862 "En-Ay-Es-Tee-Why"
  quest 4903 "Warlord's Command"
  quest 4941 "Eitrigg's Wisdom"
  quest 4974 "For The Horde!"
  quest 4981 "Operative Bijou"
  quest 4982 "Bijou's Belongings"
  quest 4983 "Bijou's Reconnaissance Report"
  quest 5065 "The Lost Tablets of Mosh'aru"
  quest 5103 "Hot Fiery Death"
  quest 5124 "Fiery Plate Gauntlets"
  quest 5160 "The Matron Protectorate"
  quest 5164 "Catalogue of the Wayward"
  quest 5166 "Breastplate of the Chromatic Flight"
  quest 5167 "Legplates of the Chromatic Defier"
  quest 6601 "Ascension..."
  quest 6602 "Blood of the Black Dragon Champion"
  quest 6804 "Poisoned Water"
  quest 6805 "Stormers and Rumblers"
  quest 6821 "Eye of the Emberseer"
  quest 7761 "Blackhand's Command"
  npc 4949 "Thrall"
  npc 9077 "Warlord Goretooth"
  npc 9078 "Shadowmage Vivian Lagrave"
  npc 9080 "Lexlort"
  npc 10182 "Rexxar"
  npc 10257 "Bijou"
  npc 10260 "Kibler"
  npc 10267 "Tinkee Steamboil"
  npc 10296 "Vaelan"
  npc 10460 "Prospector Ironboot"
  npc 10637 "Malyfous Darkhammer"
  npc 10740 "Awbee"
  npc 10929 "Haleh"
  npc 10976 "Jeziba"
  npc 13278 "Duke Hydraxis"
  item 18987 "Blackhand's Command"

guide h-upper-blackrock-spire
title: Upper Blackrock Spire (55-60)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 55-60
version: 2

step "About this guide"
  label: dq001
  > Blackrock Spire, levels 55-60. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [The Final Tablets], [Kibler's Exotic Pets], [En-Ay-Es-Tee-Why], [Operative Bijou], [Bijou's Belongings], [Bijou's Reconnaissance Report], [Egg Collection], [Seal of Ascension], [The Darkstone Tablet], [Warlord's Command], [For The Horde!], [Fiery Plate Gauntlets], [The Matron Protectorate], [Breastplate of the Chromatic Flight], [Legplates of the Chromatic Defier], [Blood of the Black Dragon Champion], [Eye of the Emberseer], [Blackhand's Command].
  > Boss steps need a click after the kill.

step "ACCEPT [The Final Tablets] from Prospector Ironboot" when quest 4788 is not active and quest 4788 is not completed and level >= 40 and quest 5065 is completed
  label: dq002
  accept 4788
  goto "Tanaris" 66.89 24.03
  > Needs the earlier quest [The Lost Tablets of Mosh'aru] done first. This step stays hidden until then.
  > Bring the Fifth and Sixth Mosh'aru Tablets to Prospector Ironboot in Tanaris.

step "ACCEPT [Kibler's Exotic Pets] from Kibler" when quest 4729 is not active and quest 4729 is not completed and level >= 55
  label: dq003
  accept 4729
  goto "Burning Steppes" 65.89 21.92
  > Travel to Blackrock Spire and find Bloodaxe Worg Pups. Use the cage to carry the ferocious little beasts. Bring back a Caged Worg Pup to Kibler.

step "ACCEPT [En-Ay-Es-Tee-Why] from Kibler" when quest 4862 is not active and quest 4862 is not completed and level >= 55
  label: dq004
  accept 4862
  goto "Burning Steppes" 65.89 21.92
  > Travel to Blackrock Spire and collect 15 Spire Spider Eggs for Kibler.

step "ACCEPT [Egg Collection] from Tinkee Steamboil" when quest 4735 is not active and quest 4735 is not completed and level >= 57 and quest 4734 is completed
  label: dq005
  accept 4735
  goto "Burning Steppes" 65.24 24.00
  > Needs the earlier quest [Egg Freezing] done first. This step stays hidden until then.
  > Bring 8 Collected Dragon Eggs and the Collectronic Module to Tinkee Steamboil at Flame Crest in the Burning Steppes.

step "ACCEPT [Operative Bijou] from Lexlort" when quest 4981 is not active and quest 4981 is not completed and level >= 55
  label: dq006
  accept 4981
  goto "Badlands" 5.88 47.63
  > Travel to Blackrock Spire and find out what happened to Bijou.

step "ACCEPT [Warlord's Command] from Warlord Goretooth" when quest 4903 is not active and quest 4903 is not completed and level >= 55
  label: dq007
  accept 4903
  goto "Badlands" 5.81 47.52
  > Slay Highlord Omokk, War Master Voone, and Overlord Wyrmthalak. Recover Important Blackrock Documents. Return to Warlord Goretooth in Kargath when the mission has been accomplished.

step "ACCEPT [The Darkstone Tablet] from Shadowmage Vivian Lagrave" when quest 4768 is not active and quest 4768 is not completed and level >= 57 and quest 4769 is completed
  label: dq008
  accept 4768
  goto "Badlands" 2.90 47.76
  > Needs the earlier quest [Vivian Lagrave and the Darkstone Tablet] done first. This step stays hidden until then.
  > Bring the Darkstone Tablet to Shadow Mage Vivian Lagrave in Kargath.

step "ACCEPT [Seal of Ascension] from Vaelan" when quest 4743 is not active and quest 4743 is not completed and level >= 57 and quest 4742 is completed
  label: dq009
  accept 4743
  > Needs the earlier quest [Seal of Ascension] done first. This step stays hidden until then.
  > Travel to the Wyrmbog in Dustwallow Marsh. Find the ancient drake, Emberstrife and beat him without mercy until his will is broken.

step "GET Essence of Fire for [Fiery Plate Gauntlets]" when quest 5124 is active
  label: dq010
  complete 5124 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Star Ruby for [Fiery Plate Gauntlets]" when quest 5124 is active
  label: dq011
  complete 5124 objective=4
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Blood of Heroes for [Breastplate of the Chromatic Flight]" when quest 5166 is active
  label: dq012
  complete 5166 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Frayed Abomination Stitching for [Breastplate of the Chromatic Flight]" when quest 5166 is active
  label: dq013
  complete 5166 objective=4
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Blood of Heroes for [Legplates of the Chromatic Defier]" when quest 5167 is active
  label: dq014
  complete 5167 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Skin of Shadow for [Legplates of the Chromatic Defier]" when quest 5167 is active
  label: dq015
  complete 5167 objective=4
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "ACCEPT [For The Horde!] from Thrall" when quest 4974 is not active and quest 4974 is not completed and level >= 55 and quest 4941 is completed
  label: dq016
  accept 4974
  goto "Orgrimmar" 31.73 37.82
  > Needs the earlier quest [Eitrigg's Wisdom] done first. This step stays hidden until then.
  > Travel to Blackrock Spire and slay Warchief Rend Blackhand. Take his head and return to Orgrimmar.

step "ACCEPT [Fiery Plate Gauntlets] from Malyfous Darkhammer" when quest 5124 is not active and quest 5124 is not completed and level >= 55 and quest 5103 is completed
  label: dq017
  accept 5124
  goto "Winterspring" 60.99 38.78
  > Needs the earlier quest [Hot Fiery Death] done first. This step stays hidden until then.
  > Bring Malyfous Darkhammer 6 Enchanted Thorium Bars, 2 Essence of Fire, and 4 Star Rubies. You will also need to turn in your Unfired Plate Gauntlets.

step "ACCEPT [Breastplate of the Chromatic Flight] from Catalogue of the Wayward" when quest 5166 is not active and quest 5166 is not completed and level >= 57 and quest 5164 is completed
  label: dq018
  accept 5166
  goto "Western Plaguelands" 39.35 66.60
  > Needs the earlier quest [Catalogue of the Wayward] done first. This step stays hidden until then.
  > To forge the Breastplate of the Chromatic Flight, you will be required to bring the following items to Jeziba the 'Sculptor':

step "ACCEPT [Legplates of the Chromatic Defier] from Catalogue of the Wayward" when quest 5167 is not active and quest 5167 is not completed and level >= 57 and quest 5164 is completed
  label: dq019
  accept 5167
  goto "Western Plaguelands" 39.35 66.60
  > Needs the earlier quest [Catalogue of the Wayward] done first. This step stays hidden until then.
  > To forge the Legplates of the Chromatic Defier, you will be required to bring the following items to Jeziba the 'Sculptor':

step "ACCEPT [Blood of the Black Dragon Champion] from Rexxar" when quest 6602 is not active and quest 6602 is not completed and level >= 55 and quest 6601 is completed
  label: dq020
  accept 6602
  goto "Feralas" 46.39 18.24
  > Needs the earlier quest [Ascension...] done first. This step stays hidden until then.
  > Travel to Blackrock Spire and slay General Drakkisath. Gather his blood and return it to Rexxar.

step "ACCEPT [Eye of the Emberseer] from Duke Hydraxis" when quest 6821 is not active and quest 6821 is not completed and level >= 56 and quest 6804 is completed and quest 6805 is completed
  label: dq021
  accept 6821
  goto "Azshara" 79.28 73.70
  > Needs the earlier quest [Poisoned Water] and [Stormers and Rumblers] done first. This step stays hidden until then.
  > Bring the Eye of the Emberseer to Duke Hydraxis in Azshara.

step "Run up the chain"
  label: s0001
  goto "Searing Gorge" 37.25 94.29 radius=5

step "Jump down here"
  label: s0002
  goto "Searing Gorge" 37.79 92.44 radius=5

step "Jump to the balcony"
  label: s0003
  goto "Searing Gorge" 39.72 95.58 radius=5

step "Enter the Blackrock Spire Dungeon with Your Group"
  label: s0004
  enter "Blackrock Spire"
  > Quest items and kills you collect while clearing:
  > [Bijou's Belongings] Bijou's Belongings
  > [Breastplate of the Chromatic Flight] Brilliant Chromatic Scale
  > [Egg Collection] Collected Dragon Egg
  > [En-Ay-Es-Tee-Why] Spire Spider Egg
  > [Fiery Plate Gauntlets] Unfired Plate Gauntlets
  > [Kibler's Exotic Pets] Caged Worg Pup
  > [Legplates of the Chromatic Defier] Brilliant Chromatic Scale
  > [Seal of Ascension] Forged Seal of Ascension

step "TURN IN [Operative Bijou] to Bijou" when quest 4981 is active
  label: dq022
  turnin 4981

step "ACCEPT [Bijou's Belongings] from Bijou" when quest 4982 is not active and quest 4982 is not completed and level >= 55 and quest 4981 is completed
  label: dq023
  accept 4982
  > Find Bijou's Belongings and return them to her. You recall her mentioning that she stashed them on the bottom floor of the city.

step "ACCEPT [Bijou's Reconnaissance Report] from Bijou" when quest 4983 is not active and quest 4983 is not completed and level >= 55 and quest 4982 is completed
  label: dq024
  accept 4983
  > Take Bijou's Reconnaissance Report back to Grandmaster Lexlort in Kargath.

step "ACCEPT [The Matron Protectorate] from Awbee" when quest 5160 is not active and quest 5160 is not completed and level >= 57
  label: dq025
  accept 5160
  > Travel to Winterspring and find Haleh. Give her Awbee's scale.

step "TURN IN [Blackhand's Command] to Drakkisath's Brand" when quest 7761 is active
  label: dq026
  turnin 7761

step "click Blackrock Altar"
  label: s0005
  > This will start the fight.

step "KILL Pyroguard Emberseer"
  label: s0006
  > The Tank should keep him away from the group.
  > Melee will need extra heals during the encounter from its AoE attacks.

step "LOOT Eye of the Emberseer from Pyroguard Emberseer for [Eye of the Emberseer]" when quest 6821 is active
  label: dq027
  complete 6821

step "KILL Solakar Flamewreath"
  label: s0008
  > Clear all dragon spawn before starting the event.
  > Click on father flame and take the item to start the event.
  > DPS need to focus down "Rookery Hatchers" as quickly as possible.
  > AoE down whelps that spawn meanwhile.
  > Tanks pick up "Rookery Guardians" as soon as they appear.
  > Tanks should have their backs to the wall for these.
  > After a bit, Solakar will spawn, who will also need to be tanked with against the wall.
  > Finish off the whelps before switching DPS to Solakar.
  > Hug the wall after to avoid spawning additional whelps.

step "KILL Jed Runewatcher"
  label: s0010
  > This is a rare mob that may not be available.
  > The tank should have their back to the wall.
  > All ranged should be at max distance as well.

step "KILL Goraluk Anvilcrack"
  label: s0012
  > The tank should have their back to the wall.
  > All ranged should be at max distance as well.

step "KILL Warchief Rend Blackhand"
  label: s0014

step "LOOT Head of Rend Blackhand from Warchief Rend Blackhand for [For The Horde!]" when quest 4974 is active
  label: dq028
  complete 4974

step "KILL Gyth"
  label: s0015
  > They will spawn after clearing the gauntlet of orcs and dragon spawn.
  > Focus on Flame Tongues, Dragonguard, Dragon Spawn, Chromatic Dragonspawn, Chromatic Whelps then Blackhand Orcs in that order.
  > When Gyth appears, the tank should face it away from the group.
  > At 20%, Rend will join the fight.
  > The Offtank should immediately grab Rend.
  > Finish off Gyth before switching to Warchief Rend Blackhand.
  > Melee move out of range when he casts the "Whirlwind" ability.

step "KILL The Beast"
  label: s0017
  > It's "Berserker Charge" ability targets the player with the most aggro.
  > The tanks must ensure that they have the highest aggro at all times.
  > All ranged should stand at max range to avoid its "Fear" ability.
  > The final ability will be "Flamebreak".
  > It will knockback anyone near it, so the tanks should fight The Beast with their back to the wall.

step "KILL General Drakkisath"
  label: s0019
  > To start, if you have a hunter, you can have them kite General Drakkisath into The Beasts room and feign death while the group burns down the "Chromatic Elite Guards".
  > You can also tank all 3 where they stand, AoEing down the Elite Guards as quickly as possible.
  > Melee should stand behind Drakkisath at all times.
  > The Tank should have their back to the wall.

step "LOOT Blood of the Black Dragon Champion from General Drakkisath for [Blood of the Black Dragon Champion]" when quest 6602 is active
  label: dq029
  complete 6602

step "FINISH quest kills and loot from the trash" when quest 4729 is active or quest 4735 is active or quest 4743 is active or quest 4768 is active or quest 4788 is active or quest 4862 is active or quest 4903 is active or quest 4982 is active or quest 5124 is active or quest 5166 is active or quest 5167 is active
  label: dq030
  complete 4788 objective=1 when quest 4788 is active
  complete 4788 objective=2 when quest 4788 is active
  complete 4729 when quest 4729 is active
  complete 4862 when quest 4862 is active
  complete 4982 when quest 4982 is active
  complete 4735 when quest 4735 is active
  complete 4743 when quest 4743 is active
  complete 4768 when quest 4768 is active
  complete 4903 objective=4 when quest 4903 is active
  complete 5124 objective=1 when quest 5124 is active
  complete 5166 objective=2 when quest 5166 is active
  complete 5167 objective=2 when quest 5167 is active
  > LOOT Fifth Mosh'aru Tablet [The Final Tablets]
  > LOOT Sixth Mosh'aru Tablet [The Final Tablets]
  > LOOT Caged Worg Pup [Kibler's Exotic Pets]
  > LOOT Spire Spider Egg [En-Ay-Es-Tee-Why]
  > LOOT Bijou's Belongings [Bijou's Belongings]
  > LOOT Collected Dragon Egg [Egg Collection]
  > LOOT Forged Seal of Ascension [Seal of Ascension]
  > LOOT Darkstone Tablet [The Darkstone Tablet]
  > LOOT Important Blackrock Documents [Warlord's Command]
  > LOOT Unfired Plate Gauntlets [Fiery Plate Gauntlets]
  > LOOT Brilliant Chromatic Scale [Breastplate of the Chromatic Flight]
  > LOOT Brilliant Chromatic Scale [Legplates of the Chromatic Defier]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "TURN IN [Bijou's Belongings] to Bijou" when quest 4982 is active and quest 4982 is complete
  label: dq031
  turnin 4982

step "ACCEPT [Blackhand's Command] from Blackhand's Command" when quest 7761 is not active and quest 7761 is not completed and level >= 55 and item 18987 >= 1
  label: dq032
  accept 7761
  > Use the Blackhand's Command from your bags to start this quest.
  > That is one stupid orc. It would appear as if you need to find this brand and gain the Mark of Drakkisath in order to access the Orb of Command.

step "Leave Blackrock Spire" when zone is "Blackrock Spire"
  label: dq033
  leave "Blackrock Spire"
  > Hearth or run out, then hand in your quests.

step "TURN IN [The Final Tablets] to Prospector Ironboot" when quest 4788 is active and quest 4788 is complete
  label: dq034
  turnin 4788
  goto "Tanaris" 66.89 24.03

step "TURN IN [Egg Collection] to Tinkee Steamboil" when quest 4735 is active and quest 4735 is complete
  label: dq035
  turnin 4735
  goto "Burning Steppes" 65.24 24.00

step "TURN IN [Kibler's Exotic Pets] to Kibler" when quest 4729 is active and quest 4729 is complete
  label: dq036
  turnin 4729
  goto "Burning Steppes" 65.89 21.92

step "TURN IN [En-Ay-Es-Tee-Why] to Kibler" when quest 4862 is active and quest 4862 is complete
  label: dq037
  turnin 4862
  goto "Burning Steppes" 65.89 21.92

step "TURN IN [Bijou's Reconnaissance Report] to Lexlort" when quest 4983 is active
  label: dq038
  turnin 4983
  goto "Badlands" 5.88 47.63

step "TURN IN [Warlord's Command] to Warlord Goretooth" when quest 4903 is active and quest 4903 is complete
  label: dq039
  turnin 4903
  goto "Badlands" 5.81 47.52

step "TURN IN [The Darkstone Tablet] to Shadowmage Vivian Lagrave" when quest 4768 is active and quest 4768 is complete
  label: dq040
  turnin 4768
  goto "Badlands" 2.90 47.76

step "TURN IN [Seal of Ascension] to Vaelan" when quest 4743 is active and quest 4743 is complete
  label: dq041
  turnin 4743

step "TURN IN [For The Horde!] to Thrall" when quest 4974 is active and quest 4974 is complete
  label: dq042
  turnin 4974
  goto "Orgrimmar" 31.73 37.82

step "TURN IN [The Matron Protectorate] to Haleh" when quest 5160 is active
  label: dq043
  turnin 5160
  goto "Winterspring" 54.55 51.20

step "TURN IN [Fiery Plate Gauntlets] to Malyfous Darkhammer" when quest 5124 is active and quest 5124 is complete
  label: dq044
  turnin 5124
  goto "Winterspring" 60.99 38.78

step "TURN IN [Breastplate of the Chromatic Flight] to Jeziba" when quest 5166 is active and quest 5166 is complete
  label: dq045
  turnin 5166
  goto "Western Plaguelands" 39.37 66.78

step "TURN IN [Legplates of the Chromatic Defier] to Jeziba" when quest 5167 is active and quest 5167 is complete
  label: dq046
  turnin 5167
  goto "Western Plaguelands" 39.37 66.78

step "TURN IN [Blood of the Black Dragon Champion] to Rexxar" when quest 6602 is active and quest 6602 is complete
  label: dq047
  turnin 6602
  goto "Feralas" 46.39 18.24

step "TURN IN [Eye of the Emberseer] to Duke Hydraxis" when quest 6821 is active and quest 6821 is complete
  label: dq048
  turnin 6821
  goto "Azshara" 79.28 73.70
]])
