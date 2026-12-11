ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1048 "Into The Scarlet Monastery"
  quest 1049 "Compendium of the Fallen"
  quest 1159 "Test of Lore"
  quest 1160 "Test of Lore"
  quest 1951 "Rituals of Power"
  npc 2425 "Varimathras"
  npc 3978 "Sage Truthseeker"
  npc 4488 "Parqual Fintallas"
  npc 6546 "Tabetha"

guide h-scarlet-monastery-library
title: Scarlet Monastery (Library) (31-37)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 31-37
version: 2

step "About this guide"
  label: dq001
  > Scarlet Monastery, levels 31-37. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Test of Lore], [Compendium of the Fallen], [Rituals of Power] (class quest), [Into The Scarlet Monastery].
  > Boss steps need a click after the kill.

step "ACCEPT [Test of Lore] from Parqual Fintallas" when quest 1160 is not active and quest 1160 is not completed and level >= 25 and quest 1159 is completed
  label: dq002
  accept 1160
  goto "Undercity" 57.80 65.42
  > Needs the earlier quest [Test of Lore] done first. This step stays hidden until then.
  > Find The Beginnings of the Undead Threat, and return it to Parqual Fintallas in Undercity.

step "ACCEPT [Into The Scarlet Monastery] from Varimathras" when quest 1048 is not active and quest 1048 is not completed and level >= 33
  label: dq003
  accept 1048
  goto "Undercity" 56.25 92.20
  > Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report back to Varimathras in the Undercity.

step "ACCEPT [Compendium of the Fallen] from Sage Truthseeker" when quest 1049 is not active and quest 1049 is not completed and level >= 28 and race in (orc, tauren, troll, skyborne)
  label: dq004
  accept 1049
  goto "Thunder Bluff" 34.40 46.87
  > Retrieve the Compendium of the Fallen from the Monastery in Tirisfal Glades and return to Sage Truthseeker in Thunder Bluff.

step "Enter the building"
  label: s0001
  goto "Tirisfal Glades" 82.65 32.88 radius=7

step "Enter the Portal"
  label: s0002
  goto "Tirisfal Glades" 85.33 32.27 radius=7

step "Enter the Scarlet Monastery - Library Dungeon with Your Group"
  label: s0003
  enter "Scarlet Monastery"
  > Quest items and kills you collect while clearing:
  > [Compendium of the Fallen] Compendium of the Fallen
  > [Rituals of Power] Rituals of Power
  > [Test of Lore] Beginnings of the Undead Threat

step "KILL Houndmaster Loksey"
  label: s0004
  > For this encounter, Loksey will be accompanied by 3 elite Scarlet Tracking Hounds.
  > They will need to either be CC'd or killed immidiately.
  > Once the hounds are dealt with, kill Houndmaster Loksey.

step "KILL Houndmaster Loksey for [Into The Scarlet Monastery]" when quest 1048 is active
  label: dq005
  complete 1048 objective=4

step "KILL Arcanist Doan"
  label: s0006
  > For this encounter, he will cast "Detonation" which will damage the entire group.
  > When he does this, use the pillars to line of sight the ability.
  > This fight is very healing intensive, so if you have a hybrid class, additional healing may be required.
  > He will also cast "Silence" on casters.

step "FINISH quest kills and loot from the trash" when quest 1049 is active or quest 1160 is active or quest 1951 is active
  label: dq006
  complete 1160 when quest 1160 is active
  complete 1049 when quest 1049 is active
  complete 1951 when quest 1951 is active
  > LOOT Beginnings of the Undead Threat [Test of Lore]
  > LOOT Compendium of the Fallen [Compendium of the Fallen]
  > LOOT Rituals of Power [Rituals of Power]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Scarlet Monastery" when zone is "Scarlet Monastery"
  label: dq007
  leave "Scarlet Monastery"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Test of Lore] to Parqual Fintallas" when quest 1160 is active and quest 1160 is complete
  label: dq008
  turnin 1160
  goto "Undercity" 57.80 65.42

step "TURN IN [Into The Scarlet Monastery] to Varimathras" when quest 1048 is active and quest 1048 is complete
  label: dq009
  turnin 1048
  goto "Undercity" 56.25 92.20

step "TURN IN [Compendium of the Fallen] to Sage Truthseeker" when quest 1049 is active and quest 1049 is complete
  label: dq010
  turnin 1049
  goto "Thunder Bluff" 34.40 46.87

step "TURN IN [Rituals of Power] to Tabetha" when quest 1951 is active and quest 1951 is complete
  label: dq011
  turnin 1951
  goto "Dustwallow Marsh" 46.06 57.09
]])
