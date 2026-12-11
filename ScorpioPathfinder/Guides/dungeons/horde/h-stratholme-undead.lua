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
  quest 5243 "Houses of the Holy"
  quest 5251 "The Archivist"
  quest 5262 "The Truth Comes Crashing Down"
  quest 5263 "Above and Beyond"
  quest 5281 "The Restless Souls"
  quest 5282 "The Restless Souls"
  quest 5462 "The Dying, Ras Frostwhisper"
  quest 5463 "Menethil's Gift"
  quest 5846 "Of Love and Family"
  quest 5848 "Of Love and Family"
  quest 6135 "Duskwing, Oh How I Hate Thee..."
  quest 6163 "Ramstein"
  quest 8829 "The Ultimate Deception"
  npc 1855 "Tirion Fordring"
  npc 10637 "Malyfous Darkhammer"
  npc 10917 "Aurius"
  npc 10976 "Jeziba"
  npc 11035 "Betina Bigglezink"
  npc 11036 "Leonid Barthalomew the Revered"
  npc 11039 "Duke Nicholas Zverenhoff"
  npc 11140 "Egan"
  npc 11878 "Nathanos Blightcaller"
  npc 11936 "Artist Renfray"
  npc 15282 "Aurel Goldleaf"
  item 13250 "Head of Balnazzar"
  item 21514 "Logistics Task Briefing XI"

guide h-stratholme-undead
title: Stratholme, Undead (58-60)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 58-60
version: 2

step "About this guide"
  label: dq001
  > Stratholme, levels 58-60. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Leggings of Arcana], [Cap of the Scarlet Savant], [Breastplate of Bloodthirst], [Aurius' Reckoning], [Breastplate of the Chromatic Flight], [The Active Agent], [Houses of the Holy], [The Archivist], [The Truth Comes Crashing Down], [Above and Beyond], [The Restless Souls], [Menethil's Gift], [Of Love and Family], [Ramstein], [The Ultimate Deception].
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

step "ACCEPT [The Ultimate Deception] from Logistics Task Briefing XI" when quest 8829 is not active and quest 8829 is not completed and level >= 60 and item 21514 >= 1
  label: dq007
  accept 8829
  > Use the Logistics Task Briefing XI from your bags to start this quest.
  > Bring a Skin of Shadow, 3 Frayed Abomination Stitchings and 1 Twilight Cultist Robe to Aurel Goldleaf at Cenarion Hold in Silithus. You must also bring Logistics Task Briefing XI in order to complete this quest.

step "GET Frostwhisper's Embalming Fluid for [Leggings of Arcana]" when quest 5067 is active
  label: dq008
  complete 5067 objective=4
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Arcane Crystal for [Cap of the Scarlet Savant]" when quest 5063 is active
  label: dq009
  complete 5063 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Skin of Shadow for [Breastplate of Bloodthirst]" when quest 5068 is active
  label: dq010
  complete 5068 objective=4
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Brilliant Chromatic Scale for [Breastplate of the Chromatic Flight]" when quest 5166 is active
  label: dq011
  complete 5166 objective=2
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Blood of Heroes for [Breastplate of the Chromatic Flight]" when quest 5166 is active
  label: dq012
  complete 5166 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Skin of Shadow for [The Ultimate Deception]" when quest 8829 is active
  label: dq013
  complete 8829 objective=1
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Twilight Cultist Robe for [The Ultimate Deception]" when quest 8829 is active
  label: dq014
  complete 8829 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "ACCEPT [The Active Agent] from Betina Bigglezink" when quest 5213 is not active and quest 5213 is not completed and level >= 55 and quest 5212 is completed
  label: dq015
  accept 5213
  goto "Eastern Plaguelands" 71.66 49.94
  > Needs the earlier quest [The Flesh Does Not Lie] done first. This step stays hidden until then.
  > Travel to Stratholme and search the ziggurats. Find and return new Scourge Data to Betina Bigglezink.

step "ACCEPT [The Archivist] from Duke Nicholas Zverenhoff" when quest 5251 is not active and quest 5251 is not completed and level >= 55
  label: dq016
  accept 5251
  goto "Eastern Plaguelands" 71.63 50.09
  > Travel to Stratholme and find Archivist Galford of the Scarlet Crusade. Destroy him and burn down the Scarlet Archive.

step "ACCEPT [Houses of the Holy] from Leonid Barthalomew the Revered" when quest 5243 is not active and quest 5243 is not completed and level >= 55
  label: dq017
  accept 5243
  goto "Eastern Plaguelands" 71.89 48.29
  > Travel to Stratholme, in the north. Search the supply crates that litter the city and recover 5 Stratholme Holy Water. Return to Leonid Barthalomew the Revered when you have collected enough of the blessed fluid.

step "ACCEPT [Menethil's Gift] from Leonid Barthalomew the Revered" when quest 5463 is not active and quest 5463 is not completed and level >= 57 and quest 5462 is completed
  label: dq018
  accept 5463
  goto "Eastern Plaguelands" 71.89 48.29
  > Needs the earlier quest [The Dying, Ras Frostwhisper] done first. This step stays hidden until then.
  > Travel to Stratholme and find Menethil's Gift. Place the Keepsake of Remembrance upon the unholy ground.

step "ACCEPT [Ramstein] from Nathanos Blightcaller" when quest 6163 is not active and quest 6163 is not completed and level >= 56 and quest 6135 is completed
  label: dq019
  accept 6163
  goto "Eastern Plaguelands" 22.23 63.51
  > Needs the earlier quest [Duskwing, Oh How I Hate Thee...] done first. This step stays hidden until then.
  > Travel to Stratholme and slay Ramstein the Gorger. Take his head as a souvenir for Nathanos.

step "ACCEPT [The Restless Souls] from Egan" when quest 5282 is not active and quest 5282 is not completed and level >= 55 and quest 5281 is completed
  label: dq020
  accept 5282
  goto "Eastern Plaguelands" 11.36 26.60
  > Needs the earlier quest [The Restless Souls] done first. This step stays hidden until then.
  > Use Egan's Blaster on the ghostly and spectral citizens of Stratholme. When the restless souls break free from their ghostly shells, use the blaster again - freedom will be theirs!

step "click Elders' Square Service Gate"
  label: s0001
  goto "Eastern Plaguelands" 41.43 17.71 radius=10
  > This requires the Key to the City, which drops from Magistrate barthilas in Stratholme - Live.

step "Enter the Stratholme - Undead Dungeon with Your Group"
  label: s0002
  enter "Stratholme"
  > Quest items and kills you collect while clearing:
  > [Breastplate of Bloodthirst] Frayed Abomination Stitching
  > [Breastplate of the Chromatic Flight] Frayed Abomination Stitching
  > [Cap of the Scarlet Savant] Enchanted Scarlet Thread
  > [Cap of the Scarlet Savant] Frayed Abomination Stitching
  > [Houses of the Holy] Stratholme Holy Water
  > [Leggings of Arcana] Frayed Abomination Stitching
  > [Of Love and Family] Of Love and Family
  > [The Active Agent] Scourge Data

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

step "KILL Magistrate Barthilas"
  label: s0003
  > The tank should keep their back to the wall.
  > He uses the "Mighty Blow" ability which will knockback the tank.

step "KILL Nerub'enkan"
  label: s0005
  > During the fight, it will summon "Crypt Scarabs" which will need to be AoE'd down.
  > It also uses "Pierce Armor" on the tank.
  > When this happens, the tank should use damage mitigating abilities.

step "click Blacksmithing Plans"
  label: s0007
  > They are near the buildings to the right of Baroness Anastari.

step "KILL Black Guard Swordsmith"
  label: s0008
  > This mob can be skipped if no one in the group needs the "Bottom Half of Advanced Armorsmithing: Volume I" for Blacksmithing.

step "KILL Baroness Anastari"
  label: s0010
  > She will use the "Possess" ability which will mind control a random party member.
  > To break the Possess, you will need to damage the target to 50% health.
  > "Banshee Curse" should be dispelled by Mages and Druids.
  > She will also use the "Silence" ability randomly throughout the encounter.

step "KILL Stonespine"
  label: s0012
  > This is a rare mob that may not be available.
  > It uses the "Vicious Rend" ability which will inflict heavy damage to the target.

step "KILL Maleki the Pallid"
  label: s0014
  > He uses the ability "Ice Tomb" which most of the time will target the tank.
  > DPS should slow when this happen so they don't pull aggro.

step "KILL Ramstein the Gorger"
  label: s0016
  > Clear the room before engaging the boss.
  > Tank him with your back when possible.

step "LOOT Head of Ramstein the Gorger from Ramstein the Gorger for [Ramstein]" when quest 6163 is active
  label: dq025
  complete 6163

step "KILL Baron Rivendare"
  label: s0018
  > The tank should pull him to the right side of the room.
  > Ranged should stand atop the bone piles located throughout the room.
  > Melee stack up behind the boss to avoid the "Cleave" ability.
  > When the adds spawn, dps should focus them down before going back to the boss.

step "LOOT Head of Baron Rivendare from Baron Rivendare for [Above and Beyond]" when quest 5263 is active
  label: dq026
  complete 5263

step "FINISH quest kills and loot from the trash" when quest 5063 is active or quest 5067 is active or quest 5068 is active or quest 5166 is active or quest 5213 is active or quest 5243 is active or quest 5251 is active or quest 5848 is active or quest 8829 is active
  label: dq027
  complete 5067 objective=2 when quest 5067 is active
  complete 5063 objective=2 when quest 5063 is active
  complete 5063 objective=4 when quest 5063 is active
  complete 5068 objective=2 when quest 5068 is active
  complete 5166 objective=4 when quest 5166 is active
  complete 5213 when quest 5213 is active
  complete 5243 when quest 5243 is active
  complete 5251 objective=2 when quest 5251 is active
  complete 5848 when quest 5848 is active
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
  > LOOT Frayed Abomination Stitching [The Ultimate Deception]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "ACCEPT [The Truth Comes Crashing Down] from Head of Balnazzar" when quest 5262 is not active and quest 5262 is not completed and level >= 55 and quest 5251 is completed and item 13250 >= 1
  label: dq028
  accept 5262
  > Use the Head of Balnazzar from your bags to start this quest.
  > Take the Head of Balnazzar to Duke Nicholas Zverenhoff in the Eastern Plaguelands.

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

step "TURN IN [Ramstein] to Nathanos Blightcaller" when quest 6163 is active and quest 6163 is complete
  label: dq034
  turnin 6163
  goto "Eastern Plaguelands" 22.23 63.51

step "TURN IN [Of Love and Family] to Tirion Fordring" when quest 5848 is active and quest 5848 is complete
  label: dq035
  turnin 5848
  goto "Eastern Plaguelands" 5.16 35.57

step "TURN IN [The Restless Souls] to Egan" when quest 5282 is active and quest 5282 is complete
  label: dq036
  turnin 5282
  goto "Eastern Plaguelands" 11.36 26.60

step "TURN IN [Houses of the Holy] to Leonid Barthalomew the Revered" when quest 5243 is active and quest 5243 is complete
  label: dq037
  turnin 5243
  goto "Eastern Plaguelands" 71.89 48.29

step "TURN IN [The Active Agent] to Betina Bigglezink" when quest 5213 is active and quest 5213 is complete
  label: dq038
  turnin 5213
  goto "Eastern Plaguelands" 71.66 49.94

step "TURN IN [The Archivist] to Duke Nicholas Zverenhoff" when quest 5251 is active and quest 5251 is complete
  label: dq039
  turnin 5251
  goto "Eastern Plaguelands" 71.63 50.09

step "TURN IN [The Truth Comes Crashing Down] to Duke Nicholas Zverenhoff" when quest 5262 is active
  label: dq040
  turnin 5262
  goto "Eastern Plaguelands" 71.63 50.09

step "ACCEPT [Above and Beyond] from Duke Nicholas Zverenhoff" when quest 5263 is not active and quest 5263 is not completed and level >= 55 and quest 5262 is completed
  label: dq041
  accept 5263
  goto "Eastern Plaguelands" 71.63 50.09
  > Venture to Stratholme and destroy Baron Rivendare. Take his head and return to Duke Nicholas Zverenhoff.
  > You finish this one on your next run through Stratholme.

step "TURN IN [Above and Beyond] to Duke Nicholas Zverenhoff" when quest 5263 is active and quest 5263 is complete
  label: dq042
  turnin 5263
  goto "Eastern Plaguelands" 71.63 50.09

step "TURN IN [The Ultimate Deception] to Aurel Goldleaf" when quest 8829 is active and quest 8829 is complete
  label: dq043
  turnin 8829
  goto "Silithus" 51.96 38.16
]])
