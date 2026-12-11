ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1050 "Mythology of the Titans"
  quest 1052 "Down the Scarlet Path"
  quest 1053 "In the Name of the Light"
  quest 1951 "Rituals of Power"
  quest 96800 "Past Due"
  npc 3979 "Librarian Mae Paledust"
  npc 3980 "Raleigh the Devout"
  npc 6546 "Tabetha"
  npc 264265 "Magus Olvek"

guide a-scarlet-monastery-library
title: Scarlet Monastery (Library) (31-37)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 31-37
version: 2

step "About this guide"
  label: dq001
  > Scarlet Monastery, levels 31-37. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Mythology of the Titans], [Past Due], [In the Name of the Light], [Rituals of Power] (class quest).
  > Boss steps need a click after the kill.

step "ACCEPT [Mythology of the Titans] from Librarian Mae Paledust" when quest 1050 is not active and quest 1050 is not completed and level >= 28
  label: dq002
  accept 1050
  goto "Ironforge" 74.97 12.48
  > Retrieve Mythology of the Titans from the Monastery and bring it to Librarian Mae Paledust in Ironforge.

step "ACCEPT [Past Due] from Magus Olvek" when quest 96800 is not active and quest 96800 is not completed and level >= 30
  label: dq003
  accept 96800
  goto "Alterac Mountains" 9.40 62.40
  > Retrieve the book The Lost Magic of the Runemasters from the Scarlet Monastery.

step "ACCEPT [In the Name of the Light] from Raleigh the Devout" when quest 1053 is not active and quest 1053 is not completed and level >= 34 and quest 1052 is completed
  label: dq004
  accept 1053
  goto "Hillsbrad Foothills" 51.47 58.35
  > Needs the earlier quest [Down the Scarlet Path] done first. This step stays hidden until then.
  > Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report back to Raleigh the Devout in Southshore.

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
  > [Mythology of the Titans] Mythology of the Titans
  > [Past Due] The Lost Magic of the Runemasters
  > [Rituals of Power] Rituals of Power

step "KILL Houndmaster Loksey"
  label: s0004
  > For this encounter, Loksey will be accompanied by 3 elite Scarlet Tracking Hounds.
  > They will need to either be CC'd or killed immidiately.
  > Once the hounds are dealt with, kill Houndmaster Loksey.

step "KILL Houndmaster Loksey for [In the Name of the Light]" when quest 1053 is active
  label: dq005
  complete 1053 objective=4

step "KILL Arcanist Doan"
  label: s0006
  > For this encounter, he will cast "Detonation" which will damage the entire group.
  > When he does this, use the pillars to line of sight the ability.
  > This fight is very healing intensive, so if you have a hybrid class, additional healing may be required.
  > He will also cast "Silence" on casters.

step "FINISH quest kills and loot from the trash" when quest 1050 is active or quest 1951 is active or quest 96800 is active
  label: dq006
  complete 1050 when quest 1050 is active
  complete 96800 when quest 96800 is active
  complete 1951 when quest 1951 is active
  > LOOT Mythology of the Titans [Mythology of the Titans]
  > LOOT The Lost Magic of the Runemasters [Past Due]
  > LOOT Rituals of Power [Rituals of Power]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Scarlet Monastery" when zone is "Scarlet Monastery"
  label: dq007
  leave "Scarlet Monastery"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Mythology of the Titans] to Librarian Mae Paledust" when quest 1050 is active and quest 1050 is complete
  label: dq008
  turnin 1050
  goto "Ironforge" 74.97 12.48

step "TURN IN [Past Due] to Magus Olvek" when quest 96800 is active and quest 96800 is complete
  label: dq009
  turnin 96800
  goto "Alterac Mountains" 9.40 62.40

step "TURN IN [In the Name of the Light] to Raleigh the Devout" when quest 1053 is active and quest 1053 is complete
  label: dq010
  turnin 1053
  goto "Hillsbrad Foothills" 51.47 58.35

step "TURN IN [Rituals of Power] to Tabetha" when quest 1951 is active and quest 1951 is complete
  label: dq011
  turnin 1951
  goto "Dustwallow Marsh" 46.06 57.09
]])
