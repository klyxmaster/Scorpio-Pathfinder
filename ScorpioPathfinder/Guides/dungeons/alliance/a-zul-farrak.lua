ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 2768 "Divino-matic Rod"
  quest 2770 "Gahz'rilla"
  quest 2846 "Tiara of the Deep"
  quest 2864 "Tran'rek"
  quest 2865 "Scarab Shells"
  quest 2990 "Thadius Grimshade"
  quest 2991 "Nekrum's Medallion"
  quest 3042 "Troll Temper"
  quest 3520 "Screecher Spirits"
  quest 3527 "The Prophecy of Mosh'aru"
  npc 4453 "Wizzle Brassbolts"
  npc 6546 "Tabetha"
  npc 7407 "Chief Engineer Bilgewhizzle"
  npc 7804 "Trenton Lighthammer"
  npc 7876 "Tran'rek"
  npc 8022 "Thadius Grimshade"
  npc 8579 "Yeh'kinya"

guide a-zul-farrak
title: Zul'Farrak (44-49)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 44-49
version: 2

step "About this guide"
  label: dq001
  > Zul'Farrak, levels 44-49. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Scarab Shells], [Troll Temper], [Tiara of the Deep], [Divino-matic Rod], [Nekrum's Medallion], [The Prophecy of Mosh'aru], [Gahz'rilla].
  > Boss steps need a click after the kill.

step "ACCEPT [Scarab Shells] from Tran'rek" when quest 2865 is not active and quest 2865 is not completed and level >= 40 and quest 2864 is completed
  label: dq002
  accept 2865
  goto "Tanaris" 51.57 26.76
  > Needs the earlier quest [Tran'rek] done first. This step stays hidden until then.
  > Bring 5 Uncracked Scarab Shells to Tran'rek in Gadgetzan.

step "ACCEPT [Divino-matic Rod] from Chief Engineer Bilgewhizzle" when quest 2768 is not active and quest 2768 is not completed and level >= 40
  label: dq003
  accept 2768
  goto "Tanaris" 52.46 28.51
  > Bring the Divino-matic Rod to Chief Engineer Bilgewhizzle in Gadgetzan.

step "ACCEPT [Troll Temper] from Trenton Lighthammer" when quest 3042 is not active and quest 3042 is not completed and level >= 40
  label: dq004
  accept 3042
  goto "Tanaris" 51.41 28.75
  > Bring 20 Vials of Troll Temper to Trenton Lighthammer in Gadgetzan.

step "ACCEPT [The Prophecy of Mosh'aru] from Yeh'kinya" when quest 3527 is not active and quest 3527 is not completed and level >= 40 and quest 3520 is completed
  label: dq005
  accept 3527
  goto "Tanaris" 66.99 22.36
  > Needs the earlier quest [Screecher Spirits] done first. This step stays hidden until then.
  > Bring the First and Second Mosh'aru Tablets to Yeh'kinya in Tanaris.

step "ACCEPT [Tiara of the Deep] from Tabetha" when quest 2846 is not active and quest 2846 is not completed and level >= 40
  label: dq006
  accept 2846
  goto "Dustwallow Marsh" 46.06 57.09
  > Bring the Tiara of the Deep to Tabetha in Dustwallow Marsh.

step "ACCEPT [Nekrum's Medallion] from Thadius Grimshade" when quest 2991 is not active and quest 2991 is not completed and level >= 40 and quest 2990 is completed
  label: dq007
  accept 2991
  goto "Blasted Lands" 66.90 19.47
  > Needs the earlier quest [Thadius Grimshade] done first. This step stays hidden until then.
  > Bring Nekrum's Medallion to Thadius Grimshade in the Blasted Lands.

step "ACCEPT [Gahz'rilla] from Wizzle Brassbolts" when quest 2770 is not active and quest 2770 is not completed and level >= 40
  label: dq008
  accept 2770
  goto "Thousand Needles" 78.14 77.12
  > Bring Gahz'rilla's Electrified Scale to Wizzle Brassbolts in the Shimmering Flats.

step "Enter the Zul'Farrak Dungeon with Your Group"
  label: s0001
  enter "Zul'Farrak"
  > Quest items and kills you collect while clearing:
  > [Scarab Shells] Uncracked Scarab Shell
  > [Troll Temper] Troll Temper

step "KILL Antu'sul"
  label: s0002
  > During the encounter, he will summon "Sul'lithuz Broodlings" and "Servants of Antu'sul".
  > When they appear, all DPS should switch to the adds and kill them.
  > He will summon various totems that should be destroyed as soon as they appear.

step "KILL Theka the Martyr"
  label: s0004
  > This is a mini boss found in the dungeon.
  > He will cast "Fevered Plague" on group members, dealing damage over time.
  > When he reaches 30% health, he will become immune to physical and shadow damage.

step "LOOT First Mosh'aru Tablet from Theka the Martyr for [The Prophecy of Mosh'aru]" when quest 3527 is active
  label: dq009
  complete 3527 objective=1

step "KILL Witch Doctor Zum'rah"
  label: s0006
  > Zum'rah will cast "Shadow Bolt Volley" which will need to be interrupted.
  > He will also summon zombies from nearby graves that will attack you.
  > All DPS should switch to the zombies before moving back to the boss.
  > Whenever he summons a totem, you should also focus on those.

step "KILL Nekrum Gutchewer"
  label: s0008

step "LOOT Nekrum's Medallion from Nekrum Gutchewer for [Nekrum's Medallion]" when quest 2991 is active
  label: dq010
  complete 2991

step "KILL Shadowpriest Sezz'ziz"
  label: s0009
  > He will be accompanied by Shadowpriest Sezz'ziz.
  > Have DPS burn down Nekrum Gutchewer before burning down Sezz'ziz.
  > Be sure to interrupt Sezz'ziz' "Heal" ability throughout the encounter.
  > After Nekrum has been defeated, quickly burn down Sezz'ziz.

step "KILL Sergeant Bly"
  label: s0011
  > He will be accompanied by a group of other elites.
  > DPS should prioritize killing Murta Grimgut and Oro Eyegouge before all else.

step "LOOT Divino-matic Rod from Sergeant Bly for [Divino-matic Rod]" when quest 2768 is active
  label: dq011
  complete 2768

step "KILL Chief Ukorz Sandscalp"
  label: s0013
  > Make sure the tank faces the bosses away from the group.
  > Melee allies should damage him from behind to avoid its "Cleave" ability.
  > Kill Ruuzlu, then Ukorz.

step "KILL Hydromancer Velratha"
  label: s0015
  > She patrols around a room filled with elite enemies.
  > Clear as many as you can without pulling her.
  > Once you've cleared a safe spot, pull Velratha into the hallway from where you fought Sergeant Bly.

step "LOOT Tiara of the Deep from Hydromancer Velratha for [Tiara of the Deep]" when quest 2846 is active
  label: dq012
  complete 2846

step "LOOT Second Mosh'aru Tablet from Hydromancer Velratha for [The Prophecy of Mosh'aru]" when quest 3527 is active
  label: dq013
  complete 3527 objective=2

step "KILL Gahz'rilla"
  label: s0017
  > To summon Gahz'rilla, you will need the "Sacred Mallet" that drops from Qiaga the Keeper in the Hinterlands.
  > You will then need to use the mallet at the altar in Jintha'Alor, also found in the Hinterlands.
  > Clear the entire room before ringing the gong with the "Mallet of Zul'Farrak".
  > When engaging, the tank should face him away from the group.
  > If you don't, the group will be tossed up in the air.

step "LOOT Gahz'rilla's Electrified Scale from Gahz'rilla for [Gahz'rilla]" when quest 2770 is active
  label: dq014
  complete 2770

step "KILL Zerillis"
  label: s0019
  > This is a rare mob that may not be available.
  > He wanders all over the first half of the dungeon.
  > Line of sight him into melee range as soon as possible.
  > Afterwards, the fight is straight forward.

step "FINISH quest kills and loot from the trash" when quest 2865 is active or quest 3042 is active
  label: dq015
  complete 2865 when quest 2865 is active
  complete 3042 when quest 3042 is active
  > LOOT Uncracked Scarab Shell [Scarab Shells]
  > LOOT Troll Temper [Troll Temper]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Zul'Farrak" when zone is "Zul'Farrak"
  label: dq016
  leave "Zul'Farrak"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Scarab Shells] to Tran'rek" when quest 2865 is active and quest 2865 is complete
  label: dq017
  turnin 2865
  goto "Tanaris" 51.57 26.76

step "TURN IN [Divino-matic Rod] to Chief Engineer Bilgewhizzle" when quest 2768 is active and quest 2768 is complete
  label: dq018
  turnin 2768
  goto "Tanaris" 52.46 28.51

step "TURN IN [Troll Temper] to Trenton Lighthammer" when quest 3042 is active and quest 3042 is complete
  label: dq019
  turnin 3042
  goto "Tanaris" 51.41 28.75

step "TURN IN [The Prophecy of Mosh'aru] to Yeh'kinya" when quest 3527 is active and quest 3527 is complete
  label: dq020
  turnin 3527
  goto "Tanaris" 66.99 22.36

step "TURN IN [Tiara of the Deep] to Tabetha" when quest 2846 is active and quest 2846 is complete
  label: dq021
  turnin 2846
  goto "Dustwallow Marsh" 46.06 57.09

step "TURN IN [Nekrum's Medallion] to Thadius Grimshade" when quest 2991 is active and quest 2991 is complete
  label: dq022
  turnin 2991
  goto "Blasted Lands" 66.90 19.47

step "TURN IN [Gahz'rilla] to Wizzle Brassbolts" when quest 2770 is active and quest 2770 is complete
  label: dq023
  turnin 2770
  goto "Thousand Needles" 78.14 77.12
]])
