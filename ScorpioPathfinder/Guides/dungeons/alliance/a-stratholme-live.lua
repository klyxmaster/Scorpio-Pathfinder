ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 5047 "Finkle Einhorn, At Your Service!"
  quest 5063 "Cap of the Scarlet Savant"
  quest 5067 "Leggings of Arcana"
  quest 5068 "Breastplate of Bloodthirst"
  quest 5122 "The Medallion of Faith"
  quest 5125 "Aurius' Reckoning"
  quest 5164 "Catalogue of the Wayward"
  quest 5166 "Breastplate of the Chromatic Flight"
  quest 5212 "The Flesh Does Not Lie"
  quest 5213 "The Active Agent"
  quest 5214 "The Great Fras Siabi"
  quest 5243 "Houses of the Holy"
  quest 5251 "The Archivist"
  quest 5262 "The Truth Comes Crashing Down"
  quest 5281 "The Restless Souls"
  quest 5282 "The Restless Souls"
  quest 5462 "The Dying, Ras Frostwhisper"
  quest 5463 "Menethil's Gift"
  quest 5846 "Of Love and Family"
  quest 5848 "Of Love and Family"
  quest 7642 "Collection of Goods"
  quest 8829 "The Ultimate Deception"
  npc 1416 "Grimand Elmore"
  npc 1855 "Tirion Fordring"
  npc 10637 "Malyfous Darkhammer"
  npc 10917 "Aurius"
  npc 10976 "Jeziba"
  npc 11033 "Smokey LaRue"
  npc 11035 "Betina Bigglezink"
  npc 11036 "Leonid Barthalomew the Revered"
  npc 11039 "Duke Nicholas Zverenhoff"
  npc 11140 "Egan"
  npc 11936 "Artist Renfray"
  npc 15282 "Aurel Goldleaf"
  item 13250 "Head of Balnazzar"
  item 21514 "Logistics Task Briefing XI"

guide a-stratholme-live
title: Stratholme, Live (58-60)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 58-60
version: 2

step "About this guide"
  label: dq001
  > Stratholme, levels 58-60. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Leggings of Arcana], [Cap of the Scarlet Savant], [Breastplate of Bloodthirst], [Aurius' Reckoning], [Breastplate of the Chromatic Flight], [The Active Agent], [The Great Fras Siabi], [Houses of the Holy], [The Archivist], [The Truth Comes Crashing Down], [The Restless Souls], [Menethil's Gift], [Of Love and Family], [Collection of Goods] (class quest), [The Ultimate Deception].
  > Boss steps need a click after the kill.

step "ACCEPT [Leggings of Arcana] from Malyfous's Catalogue" when quest 5067 is not active and quest 5067 is not completed and level >= 57 and quest 5047 is completed
  label: dq002
  accept 5067
  goto "Winterspring" 61.00 38.80
  > Needs the earlier quest [Finkle Einhorn, At Your Service!] done first. This step stays hidden until then.
  > In order to create the Leggings of Arcana, you will be required to bring the following items back to Malyfous Darkhammer: 1 Pristine Hide of the Beast; 5 Frayed Abomination Stitchings; 5 Arcanite Bars; 5 Frostwhisper's Embalming Fluid.

step "ACCEPT [Cap of the Scarlet Savant] from Malyfous's Catalogue" when quest 5063 is not active and quest 5063 is not completed and level >= 57 and quest 5047 is completed
  label: dq003
  accept 5063
  goto "Winterspring" 61.00 38.80
  > Needs the earlier quest [Finkle Einhorn, At Your Service!] done first. This step stays hidden until then.
  > In order to create the Cap of the Scarlet Savant, you will be required to bring the following items back to Malyfous Darkhammer: 1 Pristine Hide of the Beast; 5 Frayed Abomination Stitchings; 8 Arcane Crystals; 5 Enchanted Scarlet Thread.

step "ACCEPT [Breastplate of Bloodthirst] from Malyfous's Catalogue" when quest 5068 is not active and quest 5068 is not completed and level >= 57 and quest 5047 is completed
  label: dq004
  accept 5068
  goto "Winterspring" 61.00 38.80
  > Needs the earlier quest [Finkle Einhorn, At Your Service!] done first. This step stays hidden until then.
  > In order to create the Breastplate of Bloodthirst, you will be required to bring the following items back to Malyfous Darkhammer: 1 Pristine Hide of the Beast; 10 Frayed Abomination Stitchings; 5 Arcanite Bars; 5 Skin of Shadow.

step "ACCEPT [Breastplate of the Chromatic Flight] from Catalogue of the Wayward" when quest 5166 is not active and quest 5166 is not completed and level >= 57 and quest 5164 is completed
  label: dq005
  accept 5166
  goto "Western Plaguelands" 39.35 66.60
  > Needs the earlier quest [Catalogue of the Wayward] done first. This step stays hidden until then.
  > To forge the Breastplate of the Chromatic Flight, you will be required to bring the following items to Jeziba the 'Sculptor':

step "ACCEPT [Of Love and Family] from Artist Renfray" when quest 5848 is not active and quest 5848 is not completed and level >= 52 and quest 5846 is completed
  label: dq006
  accept 5848
  goto "Western Plaguelands" 65.77 75.37
  > Needs the earlier quest [Of Love and Family] done first. This step stays hidden until then.
  > Travel to Stratholme, in the northern part of the Plaguelands. It is in the Scarlet Bastion that you will find the painting 'Of Love and Family,' hidden behind another painting depicting the twin moons of our world.

step "ACCEPT [The Active Agent] from Betina Bigglezink" when quest 5213 is not active and quest 5213 is not completed and level >= 55 and quest 5212 is completed
  label: dq007
  accept 5213
  goto "Eastern Plaguelands" 71.66 49.94
  > Needs the earlier quest [The Flesh Does Not Lie] done first. This step stays hidden until then.
  > Travel to Stratholme and search the ziggurats. Find and return new Scourge Data to Betina Bigglezink.

step "ACCEPT [The Archivist] from Duke Nicholas Zverenhoff" when quest 5251 is not active and quest 5251 is not completed and level >= 55
  label: dq008
  accept 5251
  goto "Eastern Plaguelands" 71.63 50.09
  > Travel to Stratholme and find Archivist Galford of the Scarlet Crusade. Destroy him and burn down the Scarlet Archive.

step "ACCEPT [Houses of the Holy] from Leonid Barthalomew the Revered" when quest 5243 is not active and quest 5243 is not completed and level >= 55
  label: dq009
  accept 5243
  goto "Eastern Plaguelands" 71.89 48.29
  > Travel to Stratholme, in the north. Search the supply crates that litter the city and recover 5 Stratholme Holy Water. Return to Leonid Barthalomew the Revered when you have collected enough of the blessed fluid.

step "ACCEPT [Menethil's Gift] from Leonid Barthalomew the Revered" when quest 5463 is not active and quest 5463 is not completed and level >= 57 and quest 5462 is completed
  label: dq010
  accept 5463
  goto "Eastern Plaguelands" 71.89 48.29
  > Needs the earlier quest [The Dying, Ras Frostwhisper] done first. This step stays hidden until then.
  > Travel to Stratholme and find Menethil's Gift. Place the Keepsake of Remembrance upon the unholy ground.

step "ACCEPT [The Great Fras Siabi] from Smokey LaRue" when quest 5214 is not active and quest 5214 is not completed and level >= 55
  label: dq011
  accept 5214
  goto "Eastern Plaguelands" 70.88 48.43
  > Find Fras Siabi's smoke shop in Stratholme and recover a box of Siabi's Premium Tobacco. Return to Smokey LaRue when the job is done.

step "ACCEPT [The Restless Souls] from Egan" when quest 5282 is not active and quest 5282 is not completed and level >= 55 and quest 5281 is completed
  label: dq012
  accept 5282
  goto "Eastern Plaguelands" 11.36 26.60
  > Needs the earlier quest [The Restless Souls] done first. This step stays hidden until then.
  > Use Egan's Blaster on the ghostly and spectral citizens of Stratholme. When the restless souls break free from their ghostly shells, use the blaster again - freedom will be theirs!

step "ACCEPT [The Ultimate Deception] from Logistics Task Briefing XI" when quest 8829 is not active and quest 8829 is not completed and level >= 60 and item 21514 >= 1
  label: dq013
  accept 8829
  > Use the Logistics Task Briefing XI from your bags to start this quest.
  > Bring a Skin of Shadow, 3 Frayed Abomination Stitchings and 1 Twilight Cultist Robe to Aurel Goldleaf at Cenarion Hold in Silithus. You must also bring Logistics Task Briefing XI in order to complete this quest.

step "GET Frostwhisper's Embalming Fluid for [Leggings of Arcana]" when quest 5067 is active
  label: dq014
  complete 5067 objective=4
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Arcane Crystal for [Cap of the Scarlet Savant]" when quest 5063 is active
  label: dq015
  complete 5063 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Skin of Shadow for [Breastplate of Bloodthirst]" when quest 5068 is active
  label: dq016
  complete 5068 objective=4
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Brilliant Chromatic Scale for [Breastplate of the Chromatic Flight]" when quest 5166 is active
  label: dq017
  complete 5166 objective=2
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Blood of Heroes for [Breastplate of the Chromatic Flight]" when quest 5166 is active
  label: dq018
  complete 5166 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Skin of Shadow for [The Ultimate Deception]" when quest 8829 is active
  label: dq019
  complete 8829 objective=1
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Twilight Cultist Robe for [The Ultimate Deception]" when quest 8829 is active
  label: dq020
  complete 8829 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "Enter the Stratholme - Live Dungeon with Your Group"
  label: s0001
  enter "Stratholme"
  > Quest items and kills you collect while clearing:
  > [Breastplate of Bloodthirst] Frayed Abomination Stitching
  > [Breastplate of the Chromatic Flight] Frayed Abomination Stitching
  > [Cap of the Scarlet Savant] Enchanted Scarlet Thread
  > [Cap of the Scarlet Savant] Frayed Abomination Stitching
  > [Collection of Goods] Stratholme Holy Water
  > [Houses of the Holy] Stratholme Holy Water
  > [Leggings of Arcana] Frayed Abomination Stitching
  > [Of Love and Family] Of Love and Family

step "ACCEPT [Aurius' Reckoning] from Aurius" when quest 5125 is not active and quest 5125 is not completed and level >= 55 and quest 5122 is completed
  label: dq021
  accept 5125
  > Needs the earlier quest [The Medallion of Faith] done first. This step stays hidden until then.

step "TURN IN [Aurius' Reckoning] to Aurius" when quest 5125 is active
  label: dq022
  turnin 5125

step "TALK to Restless Soul for [The Restless Souls]" when quest 5282 is active
  label: dq023
  complete 5282

step "TURN IN [Menethil's Gift] to Menethil's Gift" when quest 5463 is active
  label: dq024
  turnin 5463

step "click Premium Siabi Tobacco"
  label: s0002
  > It's a small wooden box on the ground.

step "KILL Fras Siabi"
  label: s0003
  > Spread out as best you can to avoid being hit by "Flame Breath".
  > He will use "Smoke Bomb" which will stun anybody caught by it.

step "LOOT Siabi's Premium Tobacco from Fras Siabi for [The Great Fras Siabi]" when quest 5214 is active
  label: dq025
  complete 5214

step "KILL Skul"
  label: s0005
  > This is a rare mob that may not be available.
  > There are two spots he can spawn; Just before Fras Siabi and on the east portion of the map.
  > Interrup its spells when possible.

step "KILL Hearthsinger Forresten"
  label: s0007
  > This is a rare mob that may not be available.
  > He can spawn after the rat gate.
  > Spread out a little to avoid being hit with "Multi-Shot".
  > He will randomly cast "Enchanting Lullaby" on a random player.

step "KILL The Unforgiven"
  label: s0009
  > This boss spawns as you walk through the gate at the opposite end to where Timmy the Cruel is.
  > Be sure your health and mana are healed up before passing through the gate.
  > He will have non elite adds along with him.

step "KILL Postmaster Malown"
  label: s0011
  > To summon this boss, kill "Stratholme Couriers" found throughout the instance.
  > Collect the "Market Row Postbox Keys".
  > Next, find and open 3 of the locked Mailboxes.
  > Each mailbox will spawn a group of hard-hitting elites.
  > Let the tank open them if possible.
  > On the 3rd, Malown will spawn close to where Fras Siabi was.
  > If you haven't already, clear the area to avoid pulling adds during "Fear".
  > Mages and Druids should dispel "Curse of Tongues" when possible.

step "KILL Timmy the Cruel"
  label: s0013
  > He will heal while using "Ravenous Claw", but other than that the fight is straight forward.

step "KILL Malor the Zealous"
  label: s0015
  > During the fight, he will use the "Lay on Hands" ability which will heal him significantly.
  > The chest behind him contains the "Medallion of Faith" for the quest The Medallion of Faith.

step "click Blacksmithing Plans"
  label: s0017
  > They are on the floor near boxes in the room.

step "KILL Crimson Hammersmith"
  label: s0018
  > This mob can be skipped if no one in the group needs the "Bottom Half of Advanced Armorsmithing: Volume II" for Blacksmithing.

step "KILL Cannon Master Willey"
  label: s0020
  > He has no special abilities to account for.

step "KILL Archivist Galford"
  label: s0022
  > His ability "Burning Winds" is a high damage DoT that will make this fight healing intensive.
  > If the tank is hit with the ability, the Galford may swap targets.

step "KILL Archivist Galford for [The Archivist]" when quest 5251 is active
  label: dq026
  complete 5251 objective=1

step "KILL Balnazzar"
  label: s0024
  > He uses the "Domination" ability on random players in the group.
  > Use CC on them to mitigate any damage they might do to the part.
  > Casters should stand at max range to avoid being feared.

step "ACCEPT [The Truth Comes Crashing Down] from Head of Balnazzar" when quest 5262 is not active and quest 5262 is not completed and level >= 55 and quest 5251 is completed and item 13250 >= 1
  label: dq027
  accept 5262
  > Use the Head of Balnazzar from your bags to start this quest.
  > Take the Head of Balnazzar to Duke Nicholas Zverenhoff in the Eastern Plaguelands.

step "FINISH quest kills and loot from the trash" when quest 5063 is active or quest 5067 is active or quest 5068 is active or quest 5166 is active or quest 5213 is active or quest 5243 is active or quest 5251 is active or quest 5848 is active or quest 7642 is active or quest 8829 is active
  label: dq028
  complete 5067 objective=2 when quest 5067 is active
  complete 5063 objective=2 when quest 5063 is active
  complete 5063 objective=4 when quest 5063 is active
  complete 5068 objective=2 when quest 5068 is active
  complete 5166 objective=4 when quest 5166 is active
  complete 5213 when quest 5213 is active
  complete 5243 when quest 5243 is active
  complete 5251 objective=2 when quest 5251 is active
  complete 5848 when quest 5848 is active
  complete 7642 objective=1 when quest 7642 is active
  complete 8829 objective=2 when quest 8829 is active
  > LOOT Frayed Abomination Stitching [Leggings of Arcana]
  > LOOT Frayed Abomination Stitching [Cap of the Scarlet Savant]
  > LOOT Enchanted Scarlet Thread [Cap of the Scarlet Savant]
  > LOOT Frayed Abomination Stitching [Breastplate of Bloodthirst]
  > LOOT Frayed Abomination Stitching [Breastplate of the Chromatic Flight]
  > LOOT Scourge Data [The Active Agent]
  > LOOT Stratholme Holy Water [Houses of the Holy]
  > CLICK Scarlet Archive [The Archivist]
  > LOOT Of Love and Family [Of Love and Family]
  > LOOT Stratholme Holy Water [Collection of Goods]
  > LOOT Frayed Abomination Stitching [The Ultimate Deception]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Stratholme" when zone is "Stratholme"
  label: dq029
  leave "Stratholme"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Leggings of Arcana] to Malyfous Darkhammer" when quest 5067 is active and quest 5067 is complete
  label: dq030
  turnin 5067
  goto "Winterspring" 60.99 38.78

step "TURN IN [Cap of the Scarlet Savant] to Malyfous Darkhammer" when quest 5063 is active and quest 5063 is complete
  label: dq031
  turnin 5063
  goto "Winterspring" 60.99 38.78

step "TURN IN [Breastplate of Bloodthirst] to Malyfous Darkhammer" when quest 5068 is active and quest 5068 is complete
  label: dq032
  turnin 5068
  goto "Winterspring" 60.99 38.78

step "TURN IN [Breastplate of the Chromatic Flight] to Jeziba" when quest 5166 is active and quest 5166 is complete
  label: dq033
  turnin 5166
  goto "Western Plaguelands" 39.37 66.78

step "TURN IN [The Archivist] to Duke Nicholas Zverenhoff" when quest 5251 is active and quest 5251 is complete
  label: dq034
  turnin 5251
  goto "Eastern Plaguelands" 71.63 50.09

step "TURN IN [The Truth Comes Crashing Down] to Duke Nicholas Zverenhoff" when quest 5262 is active
  label: dq035
  turnin 5262
  goto "Eastern Plaguelands" 71.63 50.09

step "TURN IN [The Active Agent] to Betina Bigglezink" when quest 5213 is active and quest 5213 is complete
  label: dq036
  turnin 5213
  goto "Eastern Plaguelands" 71.66 49.94

step "TURN IN [Houses of the Holy] to Leonid Barthalomew the Revered" when quest 5243 is active and quest 5243 is complete
  label: dq037
  turnin 5243
  goto "Eastern Plaguelands" 71.89 48.29

step "TURN IN [The Great Fras Siabi] to Smokey LaRue" when quest 5214 is active and quest 5214 is complete
  label: dq038
  turnin 5214
  goto "Eastern Plaguelands" 70.88 48.43

step "TURN IN [The Restless Souls] to Egan" when quest 5282 is active and quest 5282 is complete
  label: dq039
  turnin 5282
  goto "Eastern Plaguelands" 11.36 26.60

step "TURN IN [Of Love and Family] to Tirion Fordring" when quest 5848 is active and quest 5848 is complete
  label: dq040
  turnin 5848
  goto "Eastern Plaguelands" 5.16 35.57

step "TURN IN [Collection of Goods] to Grimand Elmore" when quest 7642 is active and quest 7642 is complete
  label: dq041
  turnin 7642
  goto "Stormwind City" 59.73 33.78

step "TURN IN [The Ultimate Deception] to Aurel Goldleaf" when quest 8829 is active and quest 8829 is complete
  label: dq042
  turnin 8829
  goto "Silithus" 51.96 38.16
]])
