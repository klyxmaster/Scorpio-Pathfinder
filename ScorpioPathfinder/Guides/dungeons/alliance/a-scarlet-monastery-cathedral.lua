ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1052 "Down the Scarlet Path"
  quest 1053 "In the Name of the Light"
  npc 3980 "Raleigh the Devout"

guide a-scarlet-monastery-cathedral
title: Scarlet Monastery (Cathedral) (36-42)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 36-42
version: 2

step "About this guide"
  label: dq001
  > Scarlet Monastery, levels 36-42. Rebuilt for WoW Forever (guide version 2).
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

step "click Cathedral Door"
  label: s0002
  goto "Tirisfal Glades" 85.21 30.86 radius=7
  > You will need The Scarlet Key from the chest behind Arcanist Doan in the Library to open this.
  > A rogue with 175 Lockpicking skill can pick it and a Truesilver Key opens it too.
  > Engineers can also blast the door open.

step "Enter the Portal"
  label: s0003
  goto "Tirisfal Glades" 85.32 30.48 radius=7

step "Enter the Scarlet Monastery - Cathedral Dungeon with Your Group"
  label: s0004
  enter "Scarlet Monastery"

step "KILL Scarlet Commander Mograine"
  label: s0005
  > Clear the Cathedral before starting this encounter.
  > He will use the ability "Hammer of Justice" which will stun the target for 3 seconds.
  > He will use the "Divine Shield" ability, which will make him invulnerable to all damage.

step "KILL Scarlet Commander Mograine for [In the Name of the Light]" when quest 1053 is active
  label: dq003
  complete 1053 objective=2

step "KILL High Inquisitor Whitemane"
  label: s0007
  > She will primarily cast "Holy Smite", dealing magic damage to the tank.
  > When she is near death, she will sleep the entire party and revive Mograine.
  > Both of their health bars will return to full adn the tank will need to pick up Mograine immidiately.
  > DPS should focus on Whitemane, then Mograine.

step "KILL High Inquisitor Whitemane for [In the Name of the Light]" when quest 1053 is active
  label: dq004
  complete 1053 objective=1

step "KILL High Inquisitor Fairbanks"
  label: s0009
  > He will cast "Curse of Blood" on a party member, which can be dispelled by a mage or a druid.
  > He will also use "Fear" and "Sleep" on random party members.

step "Leave Scarlet Monastery" when zone is "Scarlet Monastery"
  label: dq005
  leave "Scarlet Monastery"
  > Hearth or run out, then hand in your quests.

step "TURN IN [In the Name of the Light] to Raleigh the Devout" when quest 1053 is active and quest 1053 is complete
  label: dq006
  turnin 1053
  goto "Hillsbrad Foothills" 51.47 58.35
]])
