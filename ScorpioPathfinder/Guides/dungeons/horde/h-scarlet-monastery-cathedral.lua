ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1048 "Into The Scarlet Monastery"
  quest 1049 "Compendium of the Fallen"
  quest 1159 "Test of Lore"
  quest 1160 "Test of Lore"
  npc 2425 "Varimathras"
  npc 3978 "Sage Truthseeker"
  npc 4488 "Parqual Fintallas"

guide h-scarlet-monastery-cathedral
title: Scarlet Monastery (Cathedral) (36-42)
group: Scorpio Dungeons
games: forever
faction: horde
levels: 36-42
version: 2

step "About this guide"
  label: dq001
  > Scarlet Monastery, levels 36-42. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Test of Lore], [Compendium of the Fallen], [Into The Scarlet Monastery].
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
  > Quest items and kills you collect while clearing:
  > [Compendium of the Fallen] Compendium of the Fallen
  > [Test of Lore] Beginnings of the Undead Threat

step "KILL Scarlet Commander Mograine"
  label: s0005
  > Clear the Cathedral before starting this encounter.
  > He will use the ability "Hammer of Justice" which will stun the target for 3 seconds.
  > He will use the "Divine Shield" ability, which will make him invulnerable to all damage.

step "KILL Scarlet Commander Mograine for [Into The Scarlet Monastery]" when quest 1048 is active
  label: dq005
  complete 1048 objective=2

step "KILL High Inquisitor Whitemane"
  label: s0007
  > She will primarily cast "Holy Smite", dealing magic damage to the tank.
  > When she is near death, she will sleep the entire party and revive Mograine.
  > Both of their health bars will return to full adn the tank will need to pick up Mograine immidiately.
  > DPS should focus on Whitemane, then Mograine.

step "KILL High Inquisitor Whitemane for [Into The Scarlet Monastery]" when quest 1048 is active
  label: dq006
  complete 1048 objective=1

step "KILL High Inquisitor Fairbanks"
  label: s0009
  > He will cast "Curse of Blood" on a party member, which can be dispelled by a mage or a druid.
  > He will also use "Fear" and "Sleep" on random party members.

step "FINISH quest kills and loot from the trash" when quest 1049 is active or quest 1160 is active
  label: dq007
  complete 1160 when quest 1160 is active
  complete 1049 when quest 1049 is active
  > LOOT Beginnings of the Undead Threat [Test of Lore]
  > LOOT Compendium of the Fallen [Compendium of the Fallen]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Scarlet Monastery" when zone is "Scarlet Monastery"
  label: dq008
  leave "Scarlet Monastery"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Test of Lore] to Parqual Fintallas" when quest 1160 is active and quest 1160 is complete
  label: dq009
  turnin 1160
  goto "Undercity" 57.80 65.42

step "TURN IN [Into The Scarlet Monastery] to Varimathras" when quest 1048 is active and quest 1048 is complete
  label: dq010
  turnin 1048
  goto "Undercity" 56.25 92.20

step "TURN IN [Compendium of the Fallen] to Sage Truthseeker" when quest 1049 is active and quest 1049 is complete
  label: dq011
  turnin 1049
  goto "Thunder Bluff" 34.40 46.87
]])
