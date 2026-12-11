ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1052 "Down the Scarlet Path"
  quest 1053 "In the Name of the Light"
  npc 3980 "Raleigh the Devout"

guide a-scarlet-monastery-armory
title: Scarlet Monastery (Armory) (35-40)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 35-40
version: 2

step "About this guide"
  label: dq001
  > Scarlet Monastery, levels 35-40. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [In the Name of the Light].
  > Boss steps need a click after the kill.

step "ACCEPT [In the Name of the Light] from Raleigh the Devout" when quest 1053 is not active and quest 1053 is not completed and level >= 34 and quest 1052 is completed
  label: dq002
  accept 1053
  goto "Hillsbrad Foothills" 51.47 58.35
  > Needs the earlier quest [Down the Scarlet Path] done first. This step stays hidden until then.
  > Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report back to Raleigh the Devout in Southshore.

step "Enter the building"
  label: s0001
  goto "Tirisfal Glades" 82.65 32.88 radius=7

step "click Armory Door"
  label: s0002
  goto "Tirisfal Glades" 85.41 31.59 radius=7
  > You will need The Scarlet Key from the chest behind Arcanist Doan in the Library to open this.
  > A rogue with 175 Lockpicking skill can pick it and a Truesilver Key opens it too.
  > Engineers can also blast the door open.

step "Enter the Portal"
  label: s0003
  goto "Tirisfal Glades" 85.67 31.76 radius=7

step "Enter the Scarlet Monastery - Armory Dungeon with Your Group"
  label: s0004
  enter "Scarlet Monastery"

step "KILL Herod"
  label: s0005
  > The tank should keep Herod at the center of the room.
  > He will use the "Whirlwind" ability, he will become immune to magic damage.
  > Anyone at the center of the room should move from it to avoid getting hit by it, including the tank.
  > Casters should stay on the ledge above at all times.
  > When Herod dies, a group of non-elites will rush the room.

step "KILL Herod for [In the Name of the Light]" when quest 1053 is active
  label: dq003
  complete 1053 objective=3

step "Leave Scarlet Monastery" when zone is "Scarlet Monastery"
  label: dq004
  leave "Scarlet Monastery"
  > Hearth or run out, then hand in your quests.

step "TURN IN [In the Name of the Light] to Raleigh the Devout" when quest 1053 is active and quest 1053 is complete
  label: dq005
  turnin 1053
  goto "Hillsbrad Foothills" 51.47 58.35
]])
