ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1956 "Power in Uldaman"
  quest 2202 "Uldaman Reagent Run"
  quest 2258 "Badlands Reagent Run"
  quest 2278 "The Platinum Discs"
  quest 2280 "The Platinum Discs"
  quest 2283 "Necklace Recovery"
  quest 2284 "Necklace Recovery, Take 2"
  quest 2318 "Translating the Journal"
  quest 2338 "Translating the Journal"
  quest 2339 "Find the Gems and Power Source"
  quest 2340 "Deliver the Gems"
  quest 2341 "Necklace Recovery, Take 3"
  quest 2418 "Power Stones"
  npc 2817 "Rigglefuzz"
  npc 3978 "Sage Truthseeker"
  npc 6546 "Tabetha"
  npc 6868 "Jarkal Mossmeld"
  npc 6912 "Remains of a Paladin"
  npc 6986 "Dran Droffers"

guide h-uldaman
title: Uldaman (42-52)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 42-52
version: 2

step "About this guide"
  label: dq001
  > Uldaman, levels 42-52. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Power Stones], [Power in Uldaman] (class quest), [Necklace Recovery, Take 2], [Uldaman Reagent Run], [Translating the Journal], [Translating the Journal], [Find the Gems and Power Source], [Deliver the Gems], [Necklace Recovery, Take 3], [The Platinum Discs], [The Platinum Discs].
  > Boss steps need a click after the kill.

step "ACCEPT [Power Stones] from Rigglefuzz" when quest 2418 is not active and quest 2418 is not completed and level >= 30
  label: dq002
  accept 2418
  goto "Badlands" 42.39 52.93
  > Bring 8 Dentrium Power Stones and 8 An'Alleum Power Stones to Rigglefuzz in the Badlands.

step "ACCEPT [Uldaman Reagent Run] from Jarkal Mossmeld" when quest 2202 is not active and quest 2202 is not completed and level >= 36 and quest 2258 is completed
  label: dq003
  accept 2202
  goto "Badlands" 2.42 46.06
  > Needs the earlier quest [Badlands Reagent Run] done first. This step stays hidden until then.
  > Bring 12 Magenta Fungus Caps to Jarkal Mossmeld in Kargath.

step "ACCEPT [Necklace Recovery, Take 2] from Dran Droffers" when quest 2284 is not active and quest 2284 is not completed and level >= 37 and quest 2283 is completed
  label: dq004
  accept 2284
  goto "Orgrimmar" 59.49 36.57
  > Needs the earlier quest [Necklace Recovery] done first. This step stays hidden until then.
  > Find a clue as to the gems' whereabouts in the depths of Uldaman.

step "Enter the Uldaman Dungeon with Your Group"
  label: s0001
  enter "Uldaman"
  > Quest items and kills you collect while clearing:
  > [Find the Gems and Power Source] Shattered Necklace Ruby
  > [Find the Gems and Power Source] Shattered Necklace Topaz
  > [Power Stones] An'Alleum Power Stone
  > [Power Stones] Dentrium Power Stone
  > [Uldaman Reagent Run] Magenta Fungus Cap

step "TURN IN [Necklace Recovery, Take 2] to Remains of a Paladin" when quest 2284 is active
  label: dq005
  turnin 2284

step "ACCEPT [Translating the Journal] from Remains of a Paladin" when quest 2318 is not active and quest 2318 is not completed and level >= 37 and quest 2284 is completed
  label: dq006
  accept 2318
  > Find someone who can translate the paladin's journal. The closest location that might have someone is Kargath, in the Badlands.

step "ACCEPT [The Platinum Discs] from The Discs of Norgannon" when quest 2278 is not active and quest 2278 is not completed and level >= 40
  label: dq007
  accept 2278
  > Speak with stone watcher and learn what ancient lore it keeps. Once you have learned what lore it has to offer, activate the Discs of Norgannon.

step "TURN IN [The Platinum Discs] to The Discs of Norgannon" when quest 2278 is active
  label: dq008
  turnin 2278

step "ACCEPT [The Platinum Discs] from The Discs of Norgannon" when quest 2280 is not active and quest 2280 is not completed and level >= 40 and quest 2278 is completed
  label: dq009
  accept 2280
  > Take the miniature version of the Discs of Norgannon to the one of the sages in Thunder Bluff.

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
  label: dq010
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

step "LOOT Shattered Necklace Sapphire from Grimlok for [Find the Gems and Power Source]" when quest 2339 is active
  label: dq011
  complete 2339 objective=2

step "KILL Archaedas"
  label: s0016
  > He will summon adds through the encounter.
  > When they appear, all DPS should kill them as soon as possible.
  > The fight is long, so healers should conserve mana when possible.

step "LOOT Shattered Necklace Power Source from Archaedas for [Find the Gems and Power Source]" when quest 2339 is active
  label: dq012
  complete 2339 objective=4

step "FINISH quest kills and loot from the trash" when quest 2202 is active or quest 2339 is active or quest 2418 is active
  label: dq013
  complete 2418 objective=1 when quest 2418 is active
  complete 2418 objective=2 when quest 2418 is active
  complete 2202 when quest 2202 is active
  complete 2339 objective=1 when quest 2339 is active
  complete 2339 objective=3 when quest 2339 is active
  > LOOT Dentrium Power Stone [Power Stones]
  > LOOT An'Alleum Power Stone [Power Stones]
  > LOOT Magenta Fungus Cap [Uldaman Reagent Run]
  > LOOT Shattered Necklace Ruby [Find the Gems and Power Source]
  > LOOT Shattered Necklace Topaz [Find the Gems and Power Source]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Uldaman" when zone is "Uldaman"
  label: dq014
  leave "Uldaman"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Power Stones] to Rigglefuzz" when quest 2418 is active and quest 2418 is complete
  label: dq015
  turnin 2418
  goto "Badlands" 42.39 52.93

step "TURN IN [Uldaman Reagent Run] to Jarkal Mossmeld" when quest 2202 is active and quest 2202 is complete
  label: dq016
  turnin 2202
  goto "Badlands" 2.42 46.06

step "TURN IN [Translating the Journal] to Jarkal Mossmeld" when quest 2318 is active
  label: dq017
  turnin 2318
  goto "Badlands" 2.42 46.06

step "TURN IN [Power in Uldaman] to Tabetha" when quest 1956 is active and quest 1956 is complete
  label: dq018
  turnin 1956
  goto "Dustwallow Marsh" 46.06 57.09

step "ACCEPT [Translating the Journal] from Jarkal Mossmeld" when quest 2338 is not active and quest 2338 is not completed and level >= 37 and quest 2318 is completed
  label: dq019
  accept 2338
  goto "Badlands" 2.42 46.06
  > Let Jarkal borrow the necklace. In exchange, he will translate the journal for you.

step "TURN IN [Translating the Journal] to Jarkal Mossmeld" when quest 2338 is active
  label: dq020
  turnin 2338
  goto "Badlands" 2.42 46.06

step "ACCEPT [Find the Gems and Power Source] from Jarkal Mossmeld" when quest 2339 is not active and quest 2339 is not completed and level >= 37 and quest 2338 is completed
  label: dq021
  accept 2339
  goto "Badlands" 2.42 46.06
  > Recover all three gems and a power source for the necklace from Uldaman, and then bring them to Jarkal Mossmeld in Kargath. Jarkal believes a power source might be found on the strongest construct present in Uldaman.
  > You finish this one on your next run through Uldaman.

step "TURN IN [Find the Gems and Power Source] to Jarkal Mossmeld" when quest 2339 is active and quest 2339 is complete
  label: dq022
  turnin 2339
  goto "Badlands" 2.42 46.06

step "ACCEPT [Deliver the Gems] from Jarkal Mossmeld" when quest 2340 is not active and quest 2340 is not completed and level >= 37 and quest 2339 is completed
  label: dq023
  accept 2340
  goto "Badlands" 2.42 46.06
  > Deliver the Necklace and Gem Salvage to Dran Droffers in Orgrimmar.

step "TURN IN [Deliver the Gems] to Dran Droffers" when quest 2340 is active
  label: dq024
  turnin 2340
  goto "Orgrimmar" 59.49 36.57

step "ACCEPT [Necklace Recovery, Take 3] from Dran Droffers" when quest 2341 is not active and quest 2341 is not completed and level >= 40 and quest 2340 is completed
  label: dq025
  accept 2341
  goto "Orgrimmar" 59.49 36.57
  > Visit Jarkal Mossmeld in Kargath to see if he was successful.

step "TURN IN [Necklace Recovery, Take 3] to Jarkal Mossmeld" when quest 2341 is active
  label: dq026
  turnin 2341
  goto "Badlands" 2.42 46.06

step "TURN IN [The Platinum Discs] to Sage Truthseeker" when quest 2280 is active
  label: dq027
  turnin 2280
  goto "Thunder Bluff" 34.40 46.87
]])
