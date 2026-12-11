ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 4701 "Put Her Down"
  quest 4729 "Kibler's Exotic Pets"
  quest 4734 "Egg Freezing"
  quest 4735 "Egg Collection"
  quest 4742 "Seal of Ascension"
  quest 4743 "Seal of Ascension"
  quest 4764 "Doomrigger's Clasp"
  quest 4765 "Delivery to Ridgewell"
  quest 4766 "Mayara Brightwing"
  quest 4788 "The Final Tablets"
  quest 4862 "En-Ay-Es-Tee-Why"
  quest 4867 "Urok Doomhowl"
  quest 5001 "Bijou's Belongings"
  quest 5002 "Message to Maxwell"
  quest 5065 "The Lost Tablets of Mosh'aru"
  quest 5081 "Maxwell's Mission"
  quest 5089 "General Drakkisath's Command"
  quest 5103 "Hot Fiery Death"
  quest 5124 "Fiery Plate Gauntlets"
  quest 5160 "The Matron Protectorate"
  quest 5164 "Catalogue of the Wayward"
  quest 5166 "Breastplate of the Chromatic Flight"
  quest 5167 "Legplates of the Chromatic Defier"
  quest 7761 "Blackhand's Command"
  npc 2285 "Count Remington Ridgewell"
  npc 9560 "Marshal Maxwell"
  npc 9562 "Helendis Riverhorn"
  npc 9565 "Mayara Brightwing"
  npc 10257 "Bijou"
  npc 10260 "Kibler"
  npc 10267 "Tinkee Steamboil"
  npc 10296 "Vaelan"
  npc 10460 "Prospector Ironboot"
  npc 10637 "Malyfous Darkhammer"
  npc 10740 "Awbee"
  npc 10799 "Warosh"
  npc 10929 "Haleh"
  npc 10976 "Jeziba"
  item 12780 "General Drakkisath's Command"
  item 18987 "Blackhand's Command"

guide a-lower-blackrock-spire
title: Lower Blackrock Spire (55-60)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 55-60
version: 2

step "About this guide"
  label: dq001
  > Blackrock Spire, levels 55-60. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [The Final Tablets], [Put Her Down], [Kibler's Exotic Pets], [En-Ay-Es-Tee-Why], [Bijou's Belongings], [Message to Maxwell], [Egg Collection], [Seal of Ascension], [Seal of Ascension], [Doomrigger's Clasp], [Delivery to Ridgewell], [Urok Doomhowl], [Maxwell's Mission], [General Drakkisath's Command], [Fiery Plate Gauntlets], [The Matron Protectorate], [Breastplate of the Chromatic Flight], [Legplates of the Chromatic Defier], [Blackhand's Command].
  > Boss steps need a click after the kill.

step "ACCEPT [The Final Tablets] from Prospector Ironboot" when quest 4788 is not active and quest 4788 is not completed and level >= 40 and quest 5065 is completed
  label: dq002
  accept 4788
  goto "Tanaris" 66.89 24.03
  > Needs the earlier quest [The Lost Tablets of Mosh'aru] done first. This step stays hidden until then.
  > Bring the Fifth and Sixth Mosh'aru Tablets to Prospector Ironboot in Tanaris.

step "ACCEPT [Put Her Down] from Helendis Riverhorn" when quest 4701 is not active and quest 4701 is not completed and level >= 55
  label: dq003
  accept 4701
  goto "Burning Steppes" 85.82 68.95
  > Travel to Blackrock Spire and destroy the source of the worg menace. As you left Helendis, he shouted a name: Halycon. It is what the orcs refer to in regards to the worg.

step "ACCEPT [Doomrigger's Clasp] from Mayara Brightwing" when quest 4764 is not active and quest 4764 is not completed and level >= 57 and quest 4766 is completed
  label: dq004
  accept 4764
  goto "Burning Steppes" 84.84 69.12
  > Needs the earlier quest [Mayara Brightwing] done first. This step stays hidden until then.
  > Bring Doomrigger's Clasp to Mayara Brightwing in the Burning Steppes.

step "ACCEPT [Egg Collection] from Tinkee Steamboil" when quest 4735 is not active and quest 4735 is not completed and level >= 57 and quest 4734 is completed
  label: dq005
  accept 4735
  goto "Burning Steppes" 65.24 24.00
  > Needs the earlier quest [Egg Freezing] done first. This step stays hidden until then.
  > Bring 8 Collected Dragon Eggs and the Collectronic Module to Tinkee Steamboil at Flame Crest in the Burning Steppes.

step "ACCEPT [Kibler's Exotic Pets] from Kibler" when quest 4729 is not active and quest 4729 is not completed and level >= 55
  label: dq006
  accept 4729
  goto "Burning Steppes" 65.89 21.92
  > Travel to Blackrock Spire and find Bloodaxe Worg Pups. Use the cage to carry the ferocious little beasts. Bring back a Caged Worg Pup to Kibler.

step "ACCEPT [En-Ay-Es-Tee-Why] from Kibler" when quest 4862 is not active and quest 4862 is not completed and level >= 55
  label: dq007
  accept 4862
  goto "Burning Steppes" 65.89 21.92
  > Travel to Blackrock Spire and collect 15 Spire Spider Eggs for Kibler.

step "ACCEPT [Seal of Ascension] from Vaelan" when quest 4742 is not active and quest 4742 is not completed and level >= 57
  label: dq008
  accept 4742
  > Find the three gemstones of command: The Gemstone of Smolderthorn, Gemstone of Spirestone, and Gemstone of Bloodaxe. Return them, along with the Unadorned Seal of Ascension, to Vaelan.

step "GET Essence of Fire for [Fiery Plate Gauntlets]" when quest 5124 is active
  label: dq009
  complete 5124 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Star Ruby for [Fiery Plate Gauntlets]" when quest 5124 is active
  label: dq010
  complete 5124 objective=4
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Blood of Heroes for [Breastplate of the Chromatic Flight]" when quest 5166 is active
  label: dq011
  complete 5166 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Frayed Abomination Stitching for [Breastplate of the Chromatic Flight]" when quest 5166 is active
  label: dq012
  complete 5166 objective=4
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Blood of Heroes for [Legplates of the Chromatic Defier]" when quest 5167 is active
  label: dq013
  complete 5167 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Skin of Shadow for [Legplates of the Chromatic Defier]" when quest 5167 is active
  label: dq014
  complete 5167 objective=4
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "ACCEPT [Fiery Plate Gauntlets] from Malyfous Darkhammer" when quest 5124 is not active and quest 5124 is not completed and level >= 55 and quest 5103 is completed
  label: dq015
  accept 5124
  goto "Winterspring" 60.99 38.78
  > Needs the earlier quest [Hot Fiery Death] done first. This step stays hidden until then.
  > Bring Malyfous Darkhammer 6 Enchanted Thorium Bars, 2 Essence of Fire, and 4 Star Rubies. You will also need to turn in your Unfired Plate Gauntlets.

step "ACCEPT [Breastplate of the Chromatic Flight] from Catalogue of the Wayward" when quest 5166 is not active and quest 5166 is not completed and level >= 57 and quest 5164 is completed
  label: dq016
  accept 5166
  goto "Western Plaguelands" 39.35 66.60
  > Needs the earlier quest [Catalogue of the Wayward] done first. This step stays hidden until then.
  > To forge the Breastplate of the Chromatic Flight, you will be required to bring the following items to Jeziba the 'Sculptor':

step "ACCEPT [Legplates of the Chromatic Defier] from Catalogue of the Wayward" when quest 5167 is not active and quest 5167 is not completed and level >= 57 and quest 5164 is completed
  label: dq017
  accept 5167
  goto "Western Plaguelands" 39.35 66.60
  > Needs the earlier quest [Catalogue of the Wayward] done first. This step stays hidden until then.
  > To forge the Legplates of the Chromatic Defier, you will be required to bring the following items to Jeziba the 'Sculptor':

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
  > [Doomrigger's Clasp] Doomrigger's Clasp
  > [Egg Collection] Collected Dragon Egg
  > [En-Ay-Es-Tee-Why] Spire Spider Egg
  > [Fiery Plate Gauntlets] Unfired Plate Gauntlets
  > [Kibler's Exotic Pets] Caged Worg Pup
  > [Legplates of the Chromatic Defier] Brilliant Chromatic Scale

step "ACCEPT [Bijou's Belongings] from Bijou" when quest 5001 is not active and quest 5001 is not completed and level >= 55
  label: dq018
  accept 5001
  > Find Bijou's Belongings and return them to her. Good luck!

step "ACCEPT [Message to Maxwell] from Bijou" when quest 5002 is not active and quest 5002 is not completed and level >= 55 and quest 5001 is completed
  label: dq019
  accept 5002
  > Travel to the Burning Steppes and give Bijou's Information to Marshal Maxwell.

step "ACCEPT [Urok Doomhowl] from Warosh" when quest 4867 is not active and quest 4867 is not completed and level >= 55
  label: dq020
  accept 4867
  > Read Warosh's Scroll. Bring Warosh's Mojo to Warosh.

step "ACCEPT [The Matron Protectorate] from Awbee" when quest 5160 is not active and quest 5160 is not completed and level >= 57
  label: dq021
  accept 5160
  > Travel to Winterspring and find Haleh. Give her Awbee's scale.

step "TURN IN [Blackhand's Command] to Drakkisath's Brand" when quest 7761 is active
  label: dq022
  turnin 7761

step "KILL Spirestone Butcher"
  label: s0005
  > This is a rare mob that may not be available.

step "KILL Spirestone Battle Lord"
  label: s0007
  > This is a rare mob that may not be available.

step "KILL Highlord Omokk"
  label: s0009
  > CC one of the two adds that accompany him.
  > The tank should stand away from the group after picking up Highlord Omokk.
  > Ranged should stand with their backs to a wall.
  > If you can't CC more than one, kill the add, then Omokk.
  > Omokk hits hard so the fight will be healing intensive.

step "LOOT Gemstone of Spirestone from Highlord Omokk for [Seal of Ascension]" when quest 4742 is active
  label: dq023
  complete 4742 objective=1

step "KILL Highlord Omokk for [Maxwell's Mission]" when quest 5081 is active
  label: dq024
  complete 5081 objective=2

step "KILL Shadow Hunter Vosh'gajin"
  label: s0011
  > She will be accompanied by 2 "Smolderthorn Shadow Priests".
  > CC one of them.
  > The tank should take Shadow Hunter Vosh'gajin away from the group.
  > DPS down the Priests one at a time, then focus on Shadow Hunter Vosh'gajin.
  > Mages and Druids should remove the "Curse of Blood" ability.
  > Spread out as best as possible to avoid multiple group members being afflicted by "Hex".

step "KILL War Master Voone"
  label: s0013
  > Clear the rooms leading up to him before engaging.
  > War master Voone hits hard, so this will be a healing intensive fight.
  > Wait for the tank to establish aggro before DPS jumps in.
  > The tank should have their back to a wall during the encounter.
  > If Voone changes targets, all DPS should stop until the tank re establishes aggro.

step "LOOT Gemstone of Smolderthorn from War Master Voone for [Seal of Ascension]" when quest 4742 is active
  label: dq025
  complete 4742 objective=2

step "KILL War Master Voone for [Maxwell's Mission]" when quest 5081 is active
  label: dq026
  complete 5081 objective=1

step "KILL Bannok Grimaxe"
  label: s0015
  > This is a rare mob that may not be available.
  > He can spawn in any of the packs of mobs around tents, and sometimes patrols.

step "KILL Mother Smolderweb"
  label: s0017
  > On the way to her, Druids can use the "Hibernate" ability to CC them if one is available.
  > When you reach her, the tank should face her away from the group to avoid her "Crystallize" ability.
  > Her "Mother's Milk" ability will temporarily stun party members.

step "KILL Crystal Fang"
  label: s0019
  > This is a rare mob that may not be available.

step "KILL Urok Doomhowl"
  label: s0021
  > Collect the Pike on the ledge just after Mother Smolderweb.
  > Whoever picked up Omokk's Head should do this.
  > Clear the room of ogres then combine the two to summon Urok Doomhowl.
  > After, waves of elite ogres will spawn.
  > Clicking the pike will insta kill one of the ogres every 30 seconds.
  > Use CC on additional ogres to mitigate damage to the group.
  > Eventually, Urok will spawn.
  > Let your tank establish aggro before engaging.

step "LOOT Warosh's Mojo from Urok Doomhowl for [Urok Doomhowl]" when quest 4867 is active
  label: dq027
  complete 4867

step "TURN IN [Urok Doomhowl] to Warosh" when quest 4867 is active and quest 4867 is complete
  label: dq028
  turnin 4867

step "KILL Quartermaster Zigris"
  label: s0023
  > Clear the entire room that he patrols before engaging him.
  > Avoid him when possible, until the room is clear by waiting for him to patrol past the group.

step "KILL Halycon"
  label: s0025
  > Halycon will be accompanied by "Worg Pups" which will need to be AoE'd down.
  > The tank should pick up Halycon while this is happening, establishing aggro.
  > Once the adds are taken care of, DPS should move to Halycon.
  > Replenish health and mana as soon as it dies as the next boss will be entering the room.

step "KILL Halycon for [Put Her Down]" when quest 4701 is active
  label: dq029
  complete 4701

step "KILL Gizrul the Slavener"
  label: s0027
  > This boss hits hard, so it will be a healing intensive fight.
  > It heals with each use of "Fatal Bite", dealing out massive damage to the tank.
  > It will also use the "Infected Bite" ability on your tank.
  > Let the tank establish aggro before starting DPS.

step "KILL Overlord Wyrmthalak"
  label: s0029
  > The tank needs to face Wyrmthalak away from the group.
  > Melee be sure to stand behind him to avoid its "Cleave" ability.
  > CC adds as the spawn and DPS Overlord Wyrmthalak as fast as possible, moving to the adds after he is dealth with.

step "LOOT Gemstone of Bloodaxe from Overlord Wyrmthalak for [Seal of Ascension]" when quest 4742 is active
  label: dq030
  complete 4742 objective=3

step "KILL Overlord Wyrmthalak for [Maxwell's Mission]" when quest 5081 is active
  label: dq031
  complete 5081 objective=3

step "ACCEPT [General Drakkisath's Command] from General Drakkisath's Command" when quest 5089 is not active and quest 5089 is not completed and level >= 55 and item 12780 >= 1
  label: dq032
  accept 5089
  > Use the General Drakkisath's Command from your bags to start this quest.
  > Take General Drakkisath's Command to Marshal Maxwell in Burning Steppes.

step "FINISH quest kills and loot from the trash" when quest 4729 is active or quest 4735 is active or quest 4742 is active or quest 4743 is active or quest 4764 is active or quest 4788 is active or quest 4862 is active or quest 5001 is active or quest 5124 is active or quest 5166 is active or quest 5167 is active
  label: dq033
  complete 4788 objective=1 when quest 4788 is active
  complete 4788 objective=2 when quest 4788 is active
  complete 4729 when quest 4729 is active
  complete 4862 when quest 4862 is active
  complete 5001 when quest 5001 is active
  complete 4735 when quest 4735 is active
  complete 4742 objective=4 when quest 4742 is active
  complete 4743 when quest 4743 is active
  complete 4764 when quest 4764 is active
  complete 5124 objective=1 when quest 5124 is active
  complete 5166 objective=2 when quest 5166 is active
  complete 5167 objective=2 when quest 5167 is active
  > LOOT Fifth Mosh'aru Tablet [The Final Tablets]
  > LOOT Sixth Mosh'aru Tablet [The Final Tablets]
  > LOOT Caged Worg Pup [Kibler's Exotic Pets]
  > LOOT Spire Spider Egg [En-Ay-Es-Tee-Why]
  > LOOT Bijou's Belongings [Bijou's Belongings]
  > LOOT Collected Dragon Egg [Egg Collection]
  > LOOT Unadorned Seal of Ascension [Seal of Ascension]
  > LOOT Forged Seal of Ascension [Seal of Ascension]
  > LOOT Doomrigger's Clasp [Doomrigger's Clasp]
  > LOOT Unfired Plate Gauntlets [Fiery Plate Gauntlets]
  > LOOT Brilliant Chromatic Scale [Breastplate of the Chromatic Flight]
  > LOOT Brilliant Chromatic Scale [Legplates of the Chromatic Defier]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "TURN IN [Bijou's Belongings] to Bijou" when quest 5001 is active and quest 5001 is complete
  label: dq034
  turnin 5001

step "ACCEPT [Blackhand's Command] from Blackhand's Command" when quest 7761 is not active and quest 7761 is not completed and level >= 55 and item 18987 >= 1
  label: dq035
  accept 7761
  > Use the Blackhand's Command from your bags to start this quest.
  > That is one stupid orc. It would appear as if you need to find this brand and gain the Mark of Drakkisath in order to access the Orb of Command.

step "Leave Blackrock Spire" when zone is "Blackrock Spire"
  label: dq036
  leave "Blackrock Spire"
  > Hearth or run out, then hand in your quests.

step "TURN IN [The Final Tablets] to Prospector Ironboot" when quest 4788 is active and quest 4788 is complete
  label: dq037
  turnin 4788
  goto "Tanaris" 66.89 24.03

step "TURN IN [Egg Collection] to Tinkee Steamboil" when quest 4735 is active and quest 4735 is complete
  label: dq038
  turnin 4735
  goto "Burning Steppes" 65.24 24.00

step "TURN IN [Kibler's Exotic Pets] to Kibler" when quest 4729 is active and quest 4729 is complete
  label: dq039
  turnin 4729
  goto "Burning Steppes" 65.89 21.92

step "TURN IN [En-Ay-Es-Tee-Why] to Kibler" when quest 4862 is active and quest 4862 is complete
  label: dq040
  turnin 4862
  goto "Burning Steppes" 65.89 21.92

step "TURN IN [Message to Maxwell] to Marshal Maxwell" when quest 5002 is active
  label: dq041
  turnin 5002
  goto "Burning Steppes" 84.74 69.02

step "TURN IN [General Drakkisath's Command] to Marshal Maxwell" when quest 5089 is active
  label: dq042
  turnin 5089
  goto "Burning Steppes" 84.74 69.02

step "TURN IN [Doomrigger's Clasp] to Mayara Brightwing" when quest 4764 is active and quest 4764 is complete
  label: dq043
  turnin 4764
  goto "Burning Steppes" 84.84 69.12

step "TURN IN [Put Her Down] to Helendis Riverhorn" when quest 4701 is active and quest 4701 is complete
  label: dq044
  turnin 4701
  goto "Burning Steppes" 85.82 68.95

step "TURN IN [Seal of Ascension] to Vaelan" when quest 4742 is active and quest 4742 is complete
  label: dq045
  turnin 4742

step "ACCEPT [Seal of Ascension] from Vaelan" when quest 4743 is not active and quest 4743 is not completed and level >= 57 and quest 4742 is completed
  label: dq046
  accept 4743
  > Travel to the Wyrmbog in Dustwallow Marsh. Find the ancient drake, Emberstrife and beat him without mercy until his will is broken.
  > You finish this one on your next run through Blackrock Spire.

step "TURN IN [Seal of Ascension] to Vaelan" when quest 4743 is active and quest 4743 is complete
  label: dq047
  turnin 4743

step "ACCEPT [Delivery to Ridgewell] from Mayara Brightwing" when quest 4765 is not active and quest 4765 is not completed and level >= 57 and quest 4764 is completed
  label: dq048
  accept 4765
  goto "Burning Steppes" 84.84 69.12
  > Bring Ridgewell's Crate to Remington Ridgewell in Stormwind.

step "ACCEPT [Maxwell's Mission] from Marshal Maxwell" when quest 5081 is not active and quest 5081 is not completed and level >= 55 and quest 5002 is completed
  label: dq049
  accept 5081
  goto "Burning Steppes" 84.74 69.02
  > Travel to Blackrock Spire and destroy War Master Voone, Highlord Omokk, and Overlord Wyrmthalak. Return to Marshal Maxwell when the job is done.
  > You finish this one on your next run through Blackrock Spire.

step "TURN IN [Delivery to Ridgewell] to Count Remington Ridgewell" when quest 4765 is active
  label: dq050
  turnin 4765
  goto "Stormwind City" 76.94 47.83

step "TURN IN [Maxwell's Mission] to Marshal Maxwell" when quest 5081 is active and quest 5081 is complete
  label: dq051
  turnin 5081
  goto "Burning Steppes" 84.74 69.02

step "TURN IN [The Matron Protectorate] to Haleh" when quest 5160 is active
  label: dq052
  turnin 5160
  goto "Winterspring" 54.55 51.20

step "TURN IN [Fiery Plate Gauntlets] to Malyfous Darkhammer" when quest 5124 is active and quest 5124 is complete
  label: dq053
  turnin 5124
  goto "Winterspring" 60.99 38.78

step "TURN IN [Breastplate of the Chromatic Flight] to Jeziba" when quest 5166 is active and quest 5166 is complete
  label: dq054
  turnin 5166
  goto "Western Plaguelands" 39.37 66.78

step "TURN IN [Legplates of the Chromatic Defier] to Jeziba" when quest 5167 is active and quest 5167 is complete
  label: dq055
  turnin 5167
  goto "Western Plaguelands" 39.37 66.78
]])
