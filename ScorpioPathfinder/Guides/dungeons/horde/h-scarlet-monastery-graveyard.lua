ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1049 "Compendium of the Fallen"
  quest 1159 "Test of Lore"
  quest 1160 "Test of Lore"
  npc 3978 "Sage Truthseeker"
  npc 4488 "Parqual Fintallas"

guide h-scarlet-monastery-graveyard
title: Scarlet Monastery (Graveyard) (29-35)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 29-35
version: 2

step "About this guide"
  label: dq001
  > Scarlet Monastery, levels 29-35. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Test of Lore], [Compendium of the Fallen].
  > Boss steps need a click after the kill.

step "ACCEPT [Test of Lore] from Parqual Fintallas" when quest 1160 is not active and quest 1160 is not completed and level >= 25 and quest 1159 is completed
  label: dq002
  accept 1160
  goto "Undercity" 57.80 65.42
  > Needs the earlier quest [Test of Lore] done first. This step stays hidden until then.
  > Find The Beginnings of the Undead Threat, and return it to Parqual Fintallas in Undercity.

step "ACCEPT [Compendium of the Fallen] from Sage Truthseeker" when quest 1049 is not active and quest 1049 is not completed and level >= 28 and race in (orc, tauren, troll, skyborne)
  label: dq003
  accept 1049
  goto "Thunder Bluff" 34.40 46.87
  > Retrieve the Compendium of the Fallen from the Monastery in Tirisfal Glades and return to Sage Truthseeker in Thunder Bluff.

step "Enter the building"
  label: s0001
  goto "Tirisfal Glades" 82.65 32.88 radius=7

step "Enter the Portal"
  label: s0002
  goto "Tirisfal Glades" 84.84 30.51 radius=7

step "Enter the Scarlet Monastery - Graveyard Dungeon with Your Group"
  label: s0003
  enter "Scarlet Monastery"
  > Quest items and kills you collect while clearing:
  > [Compendium of the Fallen] Compendium of the Fallen
  > [Test of Lore] Beginnings of the Undead Threat

step "KILL Interrogator Vishas"
  label: s0004
  > Clear the area before engaging Interrogator Vishas.
  > He will use "Immolate" throughout the fight, so be ready for extra healing.

step "KILL Bloodmage Thalnos"
  label: s0006
  > For this encounter, ranged DPS should spread out to avoid taking damage from AoE attacks.

step "KILL Azshir the Sleepless"
  label: s0008
  > This is a rare mob that may not be available.
  > If you see an "Unfettered Spirit", you will be able to spawn this boss.
  > There are 6 different spawn points across the Graveyard that appear in intervals of 10 to 15 minutes.
  > Every 10 to 15 minutes, instead of an Unfettered Spirit, Azshir the Sleepless has a chance to spawn.
  > It will use the "Terrify" ability which will fear the group.
  > It will also use an ability called "Call of the Grave" which will damage an ally even after the boss is dead.

step "KILL Fallen Champion"
  label: s0010
  > This is a rare mob that may not be available.
  > If you see an "Unfettered Spirit", you will be able to spawn this boss.
  > There are 6 different spawn points across the Graveyard that appear in intervals of 10 to 15 minutes.
  > Every 10 to 15 minutes, instead of an Unfettered Spirit, Azshir the Sleepless has a chance to spawn.
  > The Fallen Champion only uses melee abilities, including "Cleave" so spread out when possible.

step "KILL Ironspine"
  label: s0012
  > This is a rare mob that may not be available.
  > If you see an "Unfettered Spirit", you will be able to spawn this boss.
  > There are 6 different spawn points across the Graveyard that appear in intervals of 10 to 15 minutes.
  > Every 10 to 15 minutes, instead of an Unfettered Spirit, Azshir the Sleepless has a chance to spawn.
  > Ironspine will use the ability "Poison Cloud" so spread out to avoid it.

step "FINISH quest kills and loot from the trash" when quest 1049 is active or quest 1160 is active
  label: dq004
  complete 1160 when quest 1160 is active
  complete 1049 when quest 1049 is active
  > LOOT Beginnings of the Undead Threat [Test of Lore]
  > LOOT Compendium of the Fallen [Compendium of the Fallen]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Scarlet Monastery" when zone is "Scarlet Monastery"
  label: dq005
  leave "Scarlet Monastery"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Test of Lore] to Parqual Fintallas" when quest 1160 is active and quest 1160 is complete
  label: dq006
  turnin 1160
  goto "Undercity" 57.80 65.42

step "TURN IN [Compendium of the Fallen] to Sage Truthseeker" when quest 1049 is active and quest 1049 is complete
  label: dq007
  turnin 1049
  goto "Thunder Bluff" 34.40 46.87
]])
