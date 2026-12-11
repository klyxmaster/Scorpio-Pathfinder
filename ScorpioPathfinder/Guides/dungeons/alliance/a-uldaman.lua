ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 17 "Uldaman Reagent Run"
  quest 762 "An Ambassador of Evil"
  quest 1139 "The Lost Tablets of Will"
  quest 1956 "Power in Uldaman"
  quest 2198 "The Shattered Necklace"
  quest 2199 "Lore for a Price"
  quest 2200 "Back to Uldaman"
  quest 2201 "Find the Gems"
  quest 2204 "Restoring the Necklace"
  quest 2240 "The Hidden Chamber"
  quest 2278 "The Platinum Discs"
  quest 2279 "The Platinum Discs"
  quest 2361 "Restoring the Necklace"
  quest 2398 "The Lost Dwarves"
  quest 2418 "Power Stones"
  quest 2500 "Badlands Reagent Run"
  npc 1356 "Prospector Stormpike"
  npc 1470 "Ghak Healtouch"
  npc 2817 "Rigglefuzz"
  npc 2918 "Advisor Belgrum"
  npc 5387 "High Explorer Magellas"
  npc 6546 "Tabetha"
  npc 6826 "Talvash del Kissel"
  npc 6906 "Baelog"
  npc 6912 "Remains of a Paladin"
  item 7666 "Shattered Necklace"

guide a-uldaman
title: Uldaman (42-52)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 42-52
version: 2

step "About this guide"
  label: dq001
  > Uldaman, levels 42-52. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Power Stones], [Power in Uldaman] (class quest), [The Lost Dwarves], [The Hidden Chamber], [The Shattered Necklace], [Uldaman Reagent Run], [Back to Uldaman], [Find the Gems], [Restoring the Necklace], [Restoring the Necklace], [The Lost Tablets of Will], [The Platinum Discs], [The Platinum Discs].
  > Boss steps need a click after the kill.

step "ACCEPT [Power Stones] from Rigglefuzz" when quest 2418 is not active and quest 2418 is not completed and level >= 30
  label: dq002
  accept 2418
  goto "Badlands" 42.39 52.93
  > Bring 8 Dentrium Power Stones and 8 An'Alleum Power Stones to Rigglefuzz in the Badlands.

step "ACCEPT [The Lost Dwarves] from Prospector Stormpike" when quest 2398 is not active and quest 2398 is not completed and level >= 35
  label: dq003
  accept 2398
  goto "Ironforge" 74.64 11.74
  > Find Baelog in Uldaman.

step "ACCEPT [The Lost Tablets of Will] from Advisor Belgrum" when quest 1139 is not active and quest 1139 is not completed and level >= 35 and quest 762 is completed
  label: dq004
  accept 1139
  goto "Ironforge" 77.34 9.71
  > Needs the earlier quest [An Ambassador of Evil] done first. This step stays hidden until then.
  > Find the Tablet of Will, and return them to Advisor Belgrum in Ironforge.

step "ACCEPT [Back to Uldaman] from Talvash del Kissel" when quest 2200 is not active and quest 2200 is not completed and level >= 37 and quest 2199 is completed
  label: dq005
  accept 2200
  goto "Ironforge" 36.38 3.61
  > Needs the earlier quest [Lore for a Price] done first. This step stays hidden until then.
  > Search for clues as to the current disposition of Talvash's necklace within Uldaman. The slain paladin he mentioned was the person who had it last.

step "ACCEPT [Uldaman Reagent Run] from Ghak Healtouch" when quest 17 is not active and quest 17 is not completed and level >= 36 and quest 2500 is completed
  label: dq006
  accept 17
  goto "Loch Modan" 37.07 49.38
  > Needs the earlier quest [Badlands Reagent Run] done first. This step stays hidden until then.
  > Bring 12 Magenta Fungus Caps to Ghak Healtouch in Thelsamar.

step "Enter the Uldaman Dungeon with Your Group"
  label: s0001
  enter "Uldaman"
  > Quest items and kills you collect while clearing:
  > [Find the Gems] Shattered Necklace Ruby
  > [Find the Gems] Shattered Necklace Topaz
  > [Power Stones] An'Alleum Power Stone
  > [Power Stones] Dentrium Power Stone
  > [The Lost Tablets of Will] Tablet of Will
  > [Uldaman Reagent Run] Magenta Fungus Cap

step "TURN IN [The Lost Dwarves] to Baelog" when quest 2398 is active
  label: dq007
  turnin 2398

step "ACCEPT [The Hidden Chamber] from Baelog" when quest 2240 is not active and quest 2240 is not completed and level >= 35 and quest 2398 is completed
  label: dq008
  accept 2240
  > Read Baelog's Journal, explore the hidden chamber, then report to Prospector Stormpike.

step "TURN IN [Back to Uldaman] to Remains of a Paladin" when quest 2200 is active
  label: dq009
  turnin 2200

step "ACCEPT [Find the Gems] from Remains of a Paladin" when quest 2201 is not active and quest 2201 is not completed and level >= 40 and quest 2200 is completed
  label: dq010
  accept 2201
  > Find the ruby, sapphire, and topaz that are scattered throughout Uldaman. Once acquired, contact Talvash del Kissel remotely by using the Phial of Scrying he previously gave you.

step "ACCEPT [The Platinum Discs] from The Discs of Norgannon" when quest 2278 is not active and quest 2278 is not completed and level >= 40
  label: dq011
  accept 2278
  > Speak with stone watcher and learn what ancient lore it keeps. Once you have learned what lore it has to offer, activate the Discs of Norgannon.

step "TURN IN [The Platinum Discs] to The Discs of Norgannon" when quest 2278 is active
  label: dq012
  turnin 2278

step "ACCEPT [The Platinum Discs] from The Discs of Norgannon" when quest 2279 is not active and quest 2279 is not completed and level >= 40 and quest 2278 is completed
  label: dq013
  accept 2279
  > Take the miniature version of the Discs of Norgannon to the Explorers' League in Ironforge.

step "KILL Baelog"
  label: s0002
  > He is accompanied by Eric "The Swift" and Olaf.
  > Use Crowd Control on Baelog.
  > After, the tank should pick up Olaf.
  > Then, all DPS should focus down Eric "The Swift".
  > Refresh Crowd Control on Baelog then kill Olaf.
  > Finish off Baelog to conclude the fight.

step "KILL Revelosh"
  label: s0004
  > Use Crowd Control abilities on the 2 Stonevault Rockcheres if possible.
  > If you have no Crowd Control, burn them down before the boss.
  > Interrupt his "Chain Lightning" ability when possible.

step "KILL Ironaya"
  label: s0006
  > She is immune to Damage Over Time effects.
  > The tank should face her away from the rest of the group to avoid them being hit with "Arcing Smash".
  > Range spread out.

step "KILL Obsidian Sentinel"
  label: s0008
  > This boss is immunity to Damage Over Time abilities.
  > At 66% and 33% Health, it will spawn two Obsidian Shards.
  > DPS should switch to killing these before going back to the boss.

step "LOOT Obsidian Power Source from Obsidian Sentinel for [Power in Uldaman]" when quest 1956 is active
  label: dq014
  complete 1956

step "KILL Ancient Stone Keeper"
  label: s0010
  > This boss has immunity to Damage Over Time abilities.
  > It also casts the ability "Sand Storms", which will cast Slow and Silence on those caught in it.
  > Range spread out.

step "KILL Galgann Firehammer"
  label: s0012
  > He will be accompanied by Shadowforge Geologists.
  > Heavy AoE damage will be inflicted upon your group.
  > The Tank should pick up Galgann Firehammer and move him away from the Shadowforge Geologist.
  > Keep him faced away from the group.
  > Use Crowd Control abilities on one Shadowforge Geologist, then kill the other.
  > After, then kill the last Shadowforge Geologist.
  > Then, switch to Galgann and kill him.

step "KILL Grimlok"
  label: s0014
  > He is accompanied by a Stonevault Geomancer, Stonevault Brawler and a Jadespine Basilisk.
  > Use a Crowd Control ability on one of the adds.
  > Then, use all cooldowns and burn down Grimlok as fast as possible.
  > After, deal with the adds.

step "LOOT Shattered Necklace Sapphire from Grimlok for [Find the Gems]" when quest 2201 is active
  label: dq015
  complete 2201 objective=2

step "KILL Archaedas"
  label: s0016
  > He will summon adds through the encounter.
  > When they appear, all DPS should kill them as soon as possible.
  > The fight is long, so healers should conserve mana when possible.

step "LOOT Shattered Necklace Power Source from Archaedas for [Restoring the Necklace]" when quest 2204 is active
  label: dq016
  complete 2204

step "FINISH quest kills and loot from the trash" when quest 17 is active or quest 1139 is active or quest 2201 is active or quest 2418 is active
  label: dq017
  complete 2418 objective=1 when quest 2418 is active
  complete 2418 objective=2 when quest 2418 is active
  complete 17 when quest 17 is active
  complete 2201 objective=1 when quest 2201 is active
  complete 2201 objective=3 when quest 2201 is active
  complete 1139 when quest 1139 is active
  > LOOT Dentrium Power Stone [Power Stones]
  > LOOT An'Alleum Power Stone [Power Stones]
  > LOOT Magenta Fungus Cap [Uldaman Reagent Run]
  > LOOT Shattered Necklace Ruby [Find the Gems]
  > LOOT Shattered Necklace Topaz [Find the Gems]
  > LOOT Tablet of Will [The Lost Tablets of Will]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "ACCEPT [The Shattered Necklace] from Shattered Necklace" when quest 2198 is not active and quest 2198 is not completed and level >= 37 and item 7666 >= 1
  label: dq018
  accept 2198
  > Use the Shattered Necklace from your bags to start this quest.
  > Search for the original creator of the shattered necklace to learn of its potential value.

step "Leave Uldaman" when zone is "Uldaman"
  label: dq019
  leave "Uldaman"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Power Stones] to Rigglefuzz" when quest 2418 is active and quest 2418 is complete
  label: dq020
  turnin 2418
  goto "Badlands" 42.39 52.93

step "TURN IN [Power in Uldaman] to Tabetha" when quest 1956 is active and quest 1956 is complete
  label: dq021
  turnin 1956
  goto "Dustwallow Marsh" 46.06 57.09

step "TURN IN [The Platinum Discs] to High Explorer Magellas" when quest 2279 is active
  label: dq022
  turnin 2279
  goto "Ironforge" 69.93 18.55

step "TURN IN [The Hidden Chamber] to Prospector Stormpike" when quest 2240 is active
  label: dq023
  turnin 2240
  goto "Ironforge" 74.64 11.74

step "TURN IN [The Lost Tablets of Will] to Advisor Belgrum" when quest 1139 is active and quest 1139 is complete
  label: dq024
  turnin 1139
  goto "Ironforge" 77.34 9.71

step "TURN IN [The Shattered Necklace] to Talvash del Kissel" when quest 2198 is active
  label: dq025
  turnin 2198
  goto "Ironforge" 36.38 3.61

step "TURN IN [Uldaman Reagent Run] to Ghak Healtouch" when quest 17 is active and quest 17 is complete
  label: dq026
  turnin 17
  goto "Loch Modan" 37.07 49.38

step "TURN IN [Find the Gems] to Talvash's Scrying Bowl" when quest 2201 is active and quest 2201 is complete
  label: dq027
  turnin 2201

step "ACCEPT [Restoring the Necklace] from Talvash's Scrying Bowl" when quest 2204 is not active and quest 2204 is not completed and level >= 37 and quest 2201 is completed
  label: dq028
  accept 2204
  > Obtain a power source from the most powerful construct you can find in Uldaman, and deliver it to Talvash del Kissel in Ironforge.
  > You finish this one on your next run through Uldaman.

step "TURN IN [Restoring the Necklace] to Talvash del Kissel" when quest 2204 is active and quest 2204 is complete
  label: dq029
  turnin 2204
  goto "Ironforge" 36.38 3.61

step "ACCEPT [Restoring the Necklace] from Talvash del Kissel" when quest 2361 is not active and quest 2361 is not completed and level >= 37 and quest 2204 is completed
  label: dq030
  accept 2361
  goto "Ironforge" 36.38 3.61

step "TURN IN [Restoring the Necklace] to Talvash del Kissel" when quest 2361 is active
  label: dq031
  turnin 2361
  goto "Ironforge" 36.38 3.61
]])
