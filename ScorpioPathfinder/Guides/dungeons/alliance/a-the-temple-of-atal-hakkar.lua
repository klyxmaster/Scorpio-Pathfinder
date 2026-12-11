ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1446 "Jammal'an the Prophet"
  quest 1469 "Rhapsody's Tale"
  quest 1475 "Into The Temple of Atal'Hakkar"
  quest 3373 "The Essence of Eranikus"
  quest 3444 "The Stone Circle"
  quest 3446 "Into the Depths"
  quest 3447 "Secret of the Circle"
  quest 3528 "The God Hakkar"
  quest 4142 "A Visit to Gregan"
  quest 4143 "Haze of Evil"
  quest 4787 "The Ancient Egg"
  quest 8232 "The Green Drake"
  quest 8236 "The Azure Key"
  quest 8253 "Destroy Morphaz"
  quest 8257 "Blood of Morphaz"
  quest 8418 "Forging the Mightstone"
  quest 8422 "Trolls of a Feather"
  quest 8425 "Voodoo Feathers"
  npc 5384 "Brohann Caskbelly"
  npc 5598 "Atal'ai Exile"
  npc 6768 "Lord Jorach Ravenholdt"
  npc 7572 "Fallen Hero of the Horde"
  npc 7771 "Marvon Rivetseeker"
  npc 7775 "Gregan Brewspewer"
  npc 8379 "Archmage Xylem"
  npc 8405 "Ogtinc"
  npc 8579 "Yeh'kinya"
  npc 9119 "Muigin"
  npc 10838 "Commander Ashlam Valorfist"
  npc 10922 "Greta Mosshoof"
  npc 14470 "Impsy"
  item 10454 "Essence of Eranikus"

guide a-the-temple-of-atal-hakkar
title: The Temple of Atal'Hakkar (50-60)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 50-60
version: 2

step "About this guide"
  label: dq001
  > The Temple of Atal'Hakkar, levels 50-60. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Into The Temple of Atal'Hakkar], [Into the Depths], [Secret of the Circle], [Haze of Evil], [The Green Drake] (class quest), [The Azure Key] (class quest), [Destroy Morphaz] (class quest), [Blood of Morphaz] (class quest), [Forging the Mightstone] (class quest), [Trolls of a Feather] (class quest), [Voodoo Feathers] (class quest), [Jammal'an the Prophet], [The God Hakkar], [The Essence of Eranikus].
  > Boss steps need a click after the kill.

step "ACCEPT [Into The Temple of Atal'Hakkar] from Brohann Caskbelly" when quest 1475 is not active and quest 1475 is not completed and level >= 41 and quest 1469 is completed
  label: dq002
  accept 1475
  goto "Stormwind City" 69.45 40.40
  > Needs the earlier quest [Rhapsody's Tale] done first. This step stays hidden until then.
  > Gather 10 Atal'ai Tablets for Brohann Caskbelly in Stormwind.

step "ACCEPT [Into the Depths] from Marvon Rivetseeker" when quest 3446 is not active and quest 3446 is not completed and level >= 46 and quest 3444 is completed
  label: dq003
  accept 3446
  goto "Tanaris" 52.71 45.92
  > Needs the earlier quest [The Stone Circle] done first. This step stays hidden until then.
  > Find the Altar of Hakkar in the Sunken Temple in Swamp of Sorrows.

step "ACCEPT [Secret of the Circle] from Marvon Rivetseeker" when quest 3447 is not active and quest 3447 is not completed and level >= 46 and quest 3444 is completed
  label: dq004
  accept 3447
  goto "Tanaris" 52.71 45.92
  > Needs the earlier quest [The Stone Circle] done first. This step stays hidden until then.
  > Travel into the Sunken Temple and discover the secret hidden in the circle of statues.

step "ACCEPT [The God Hakkar] from Yeh'kinya" when quest 3528 is not active and quest 3528 is not completed and level >= 40 and quest 4787 is completed
  label: dq005
  accept 3528
  goto "Tanaris" 66.99 22.36
  > Needs the earlier quest [The Ancient Egg] done first. This step stays hidden until then.
  > Bring the Filled Egg of Hakkar to Yeh'kinya in Tanaris.

step "ACCEPT [Haze of Evil] from Gregan Brewspewer" when quest 4143 is not active and quest 4143 is not completed and level >= 47 and quest 4142 is completed
  label: dq006
  accept 4143
  goto "Feralas" 45.12 25.57
  > Needs the earlier quest [A Visit to Gregan] done first. This step stays hidden until then.
  > Collect 5 samples of Atal'ai Haze, then return to Muigin in Un'Goro Crater.

step "ACCEPT [Jammal'an the Prophet] from Atal'ai Exile" when quest 1446 is not active and quest 1446 is not completed and level >= 38
  label: dq007
  accept 1446
  goto "The Hinterlands" 33.75 75.21
  > The Atal'ai Exile in The Hinterlands wants the Head of Jammal'an.

step "Run up the stairs"
  label: s0001
  goto "Swamp of Sorrows" 69.36 56.89 radius=7

step "Enter the building and swim under the water"
  label: s0002
  goto "Swamp of Sorrows" 70.54 49.78 radius=7

step "Run down the stairs"
  label: s0003
  goto "Swamp of Sorrows" 72.69 42.22 radius=7

step "Follow the path"
  label: s0004
  goto "Swamp of Sorrows" 75.69 45.78 radius=7

step "Follow the path"
  label: s0005
  goto "Swamp of Sorrows" 78.62 47.47 radius=7

step "Follow the path"
  label: s0006
  goto "Swamp of Sorrows" 80.22 49.62 radius=7

step "Follow the path"
  label: s0007
  goto "Swamp of Sorrows" 81.33 42.38 radius=7

step "Run down the stairs"
  label: s0008
  goto "Swamp of Sorrows" 78.86 40.74 radius=7

step "Run down the ramp"
  label: s0009
  goto "Swamp of Sorrows" 76.85 38.82 radius=7

step "Enter The Temple of Atal'Hakkar Dungeon with Your Group"
  label: s0010
  enter "The Temple of Atal'Hakkar"
  > Quest items and kills you collect while clearing:
  > [Forging the Mightstone] Amber Voodoo Feather
  > [Forging the Mightstone] Blue Voodoo Feather
  > [Forging the Mightstone] Green Voodoo Feather
  > [Haze of Evil] Atal'ai Haze
  > [Into The Temple of Atal'Hakkar] Atal'ai Tablet
  > [The God Hakkar] Filled Egg of Hakkar
  > [Trolls of a Feather] Amber Voodoo Feather
  > [Trolls of a Feather] Blue Voodoo Feather

step "TURN IN [Into the Depths] to Altar of Hakkar" when quest 3446 is active
  label: dq008
  turnin 3446

step "TURN IN [Secret of the Circle] to Idol of Hakkar" when quest 3447 is active
  label: dq009
  turnin 3447

step "TURN IN [The Essence of Eranikus] to Essence Font" when quest 3373 is active
  label: dq010
  turnin 3373

step "KILL Atal'alarion"
  label: s0011
  > Clear the trash in the area as you travel around the platform.
  > Once cleared, the group will need to spread out and click each Atal'ai Statue in the numbered order indicated on the map.
  > The Atal'ai Statue will be green if done correctly and Atal'alrion will appear at the center of the room.
  > He has a threat clearing abilitiy, so it will be important for the tank to keep taunt available.
  > He will also knock players into the air who will take fall damage after.
  > Healers should focus on the member who got knocked into the air as soon as they land.
  > Tanks should keep the boss near a wall and be prepared to kite if the group healer gets knocked into the air.

step "Kill the Atal'ai Defenders"
  label: s0013
  > There will be 6 sub bosses you need to kill.
  > To start, clear the Pit of Refuse of all mobs.
  > You'll run up the stairs and reach an area similar to the Atal'ai Statue area for the previous boss.
  > Instead of activating the Atal'ai Statues, there will be the bosses Loro, Gasher, Mijan, Zolo, Zul'lor and Hukku.

step "KILL Jammal'an the Prophet"
  label: s0015

step "LOOT Head of Jammal'an from Jammal'an the Prophet for [Jammal'an the Prophet]" when quest 1446 is active
  label: dq011
  complete 1446

step "KILL Ogom the Wretched"
  label: s0016
  > After defeating the Atal'ai Defenders, the way to Jammal'an will open up.
  > Clear the trash in the Lair of the Chosen, watching out for Atal'ai Deathwalkers "Fear" abilitiy.
  > Ghosts will spawn when some of the enemies die here, all of which you can do is kite run away from them.
  > Engage once all enemies are clear.
  > Separate Jammal'an and Ogum when the fight starts, killing Ogom as soon as possible.
  > Then, spread out as best you can.
  > Jammal'an will use the "Hex of Jammal'an" ability, transforming a party member into a hostil Berserker.
  > Switch damage to the "Hex of Jammal'an" then burn down the boss as quick as possible.

step "KILL Dreamscythe"
  label: s0018

step "KILL Weaver"
  label: s0019
  > The tank should keep their back to the wall and keep all drakes facing away from the party.
  > All of their abilities hit in front of it, so this will save you needless healing.

step "KILL Hazzas"
  label: s0021

step "KILL Morphaz"
  label: s0022
  > Similar to the last encounter, the tank should keep their back to the wall and keep all drakes facing away from the party.
  > All of their abilities hit in front of it, so this will save you needless healing.

step "LOOT Tooth of Morphaz from Morphaz for [The Green Drake]" when quest 8232 is active
  label: dq012
  complete 8232

step "LOOT Azure Key from Morphaz for [The Azure Key]" when quest 8236 is active
  label: dq013
  complete 8236

step "LOOT Arcane Shard from Morphaz for [Destroy Morphaz]" when quest 8253 is active
  label: dq014
  complete 8253

step "LOOT Blood of Morphaz from Morphaz for [Blood of Morphaz]" when quest 8257 is active
  label: dq015
  complete 8257

step "KILL Shade of Eranikus"
  label: s0024
  > Clear all dragon enemies before pulling this boss or they will swarm you.
  > All ranged should stay at max distance to avoid being stunned by its "War Stomp" ability.
  > The abilities "Fade" for Priest, "Blessing of Salvation" for Paladin and "Feint" for Rogues should be used to mitigate threat when possible.
  > The target with the highest threat will be the target of Eranikus' "Deep Slumber" ability, which will make you unable to act for 15 seconds.
  > Melee never stand in front of this boss.
  > This is a long fight so side heals might be necessary.

step "ACCEPT [The Essence of Eranikus] from Essence of Eranikus" when quest 3373 is not active and quest 3373 is not completed and level >= 48 and item 10454 >= 1
  label: dq016
  accept 3373
  > Use the Essence of Eranikus from your bags to start this quest.
  > Place the Essence of Eranikus in the Essence Font located in this lair in the Sunken Temple.

step "KILL Avatar of Hakkar"
  label: s0026
  > Clear trash in the Sanctum of the Fallen God.
  > This boss can only be summoned by using the "Egg of Hakkar" which is for the quest "The God Hakkar".
  > Players whom have completed the quest can use "Yeh'kinya's Scroll" to summon as well.
  > Once used, kill adds that spawn.
  > Eventually, a Hakkari Bloodkeeper spawns.
  > Collect the "Hakkari Blood" from their corpse and extinguish the Braziers in the room.
  > Repeat the process until all are extinguished.
  > The Avatar of Hakkar will use "Cause Insanity" on random players.
  > CC or Stun the player if possible until it wears off.
  > He will also use "Shadow Word: Pain" which should be dispelled when possible.

step "FINISH quest kills and loot from the trash" when quest 1475 is active or quest 3528 is active or quest 4143 is active or quest 8418 is active or quest 8422 is active or quest 8425 is active
  label: dq017
  complete 1475 when quest 1475 is active
  complete 4143 when quest 4143 is active
  complete 8418 objective=1 when quest 8418 is active
  complete 8418 objective=2 when quest 8418 is active
  complete 8418 objective=3 when quest 8418 is active
  complete 8422 objective=1 when quest 8422 is active
  complete 8422 objective=2 when quest 8422 is active
  complete 8422 objective=3 when quest 8422 is active
  complete 8425 objective=1 when quest 8425 is active
  complete 8425 objective=2 when quest 8425 is active
  complete 8425 objective=3 when quest 8425 is active
  complete 3528 when quest 3528 is active
  > LOOT Atal'ai Tablet [Into The Temple of Atal'Hakkar]
  > LOOT Atal'ai Haze [Haze of Evil]
  > LOOT Amber Voodoo Feather [Forging the Mightstone]
  > LOOT Blue Voodoo Feather [Forging the Mightstone]
  > LOOT Green Voodoo Feather [Forging the Mightstone]
  > LOOT Amber Voodoo Feather [Trolls of a Feather]
  > LOOT Blue Voodoo Feather [Trolls of a Feather]
  > LOOT Green Voodoo Feather [Trolls of a Feather]
  > LOOT Amber Voodoo Feather [Voodoo Feathers]
  > LOOT Blue Voodoo Feather [Voodoo Feathers]
  > LOOT Green Voodoo Feather [Voodoo Feathers]
  > LOOT Filled Egg of Hakkar [The God Hakkar]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave The Temple of Atal'Hakkar" when zone is "The Temple of Atal'Hakkar"
  label: dq018
  leave "The Temple of Atal'Hakkar"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Into The Temple of Atal'Hakkar] to Brohann Caskbelly" when quest 1475 is active and quest 1475 is complete
  label: dq019
  turnin 1475
  goto "Stormwind City" 69.45 40.40

step "TURN IN [Haze of Evil] to Muigin" when quest 4143 is active and quest 4143 is complete
  label: dq020
  turnin 4143
  goto "Un'Goro Crater" 42.94 9.64

step "TURN IN [The Green Drake] to Ogtinc" when quest 8232 is active and quest 8232 is complete
  label: dq021
  turnin 8232
  goto "Azshara" 42.40 42.62

step "TURN IN [Destroy Morphaz] to Archmage Xylem" when quest 8253 is active and quest 8253 is complete
  label: dq022
  turnin 8253
  goto "Azshara" 29.25 40.21

step "TURN IN [The Azure Key] to Lord Jorach Ravenholdt" when quest 8236 is active and quest 8236 is complete
  label: dq023
  turnin 8236
  goto "Alterac Mountains" 86.02 78.88

step "TURN IN [Blood of Morphaz] to Greta Mosshoof" when quest 8257 is active and quest 8257 is complete
  label: dq024
  turnin 8257
  goto "Felwood" 51.21 82.11

step "TURN IN [Trolls of a Feather] to Impsy" when quest 8422 is active and quest 8422 is complete
  label: dq025
  turnin 8422
  goto "Felwood" 41.36 45.02

step "TURN IN [Forging the Mightstone] to Commander Ashlam Valorfist" when quest 8418 is active and quest 8418 is complete
  label: dq026
  turnin 8418
  goto "Western Plaguelands" 42.70 84.03

step "TURN IN [Voodoo Feathers] to Fallen Hero of the Horde" when quest 8425 is active and quest 8425 is complete
  label: dq027
  turnin 8425
  goto "Swamp of Sorrows" 34.29 66.14

step "TURN IN [Jammal'an the Prophet] to Atal'ai Exile" when quest 1446 is active and quest 1446 is complete
  label: dq028
  turnin 1446
  goto "The Hinterlands" 33.75 75.21

step "TURN IN [The God Hakkar] to Yeh'kinya" when quest 3528 is active and quest 3528 is complete
  label: dq029
  turnin 3528
  goto "Tanaris" 66.99 22.36
]])
