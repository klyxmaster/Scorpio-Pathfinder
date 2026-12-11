ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 4771 "Dawn's Gambit"
  quest 5047 "Finkle Einhorn, At Your Service!"
  quest 5067 "Leggings of Arcana"
  quest 5068 "Breastplate of Bloodthirst"
  quest 5164 "Catalogue of the Wayward"
  quest 5167 "Legplates of the Chromatic Defier"
  quest 5343 "Barov Family Fortune"
  quest 5382 "Doctor Theolen Krastinov, the Butcher"
  quest 5384 "Kirtonos the Herald"
  quest 5465 "Soulbound Keepsake"
  quest 5466 "The Lich, Ras Frostwhisper"
  quest 5515 "Krastinov's Bag of Horrors"
  quest 5529 "Plagued Hatchlings"
  quest 5531 "Betina Bigglezink"
  quest 7647 "Judgment and Redemption"
  quest 8829 "The Ultimate Deception"
  npc 10637 "Malyfous Darkhammer"
  npc 10976 "Jeziba"
  npc 11023 "Weldon Barov"
  npc 11035 "Betina Bigglezink"
  npc 11216 "Eva Sarkhoff"
  npc 11286 "Magistrate Marduke"
  npc 14568 "Darkreaver's Fallen Charger"
  npc 15282 "Aurel Goldleaf"
  item 21514 "Logistics Task Briefing XI"

guide a-scholomance
title: Scholomance (58-60)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 58-60
version: 2

step "About this guide"
  label: dq001
  > Scholomance, levels 58-60. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Leggings of Arcana], [Plagued Hatchlings], [Dawn's Gambit], [Breastplate of Bloodthirst], [Legplates of the Chromatic Defier], [Barov Family Fortune], [Doctor Theolen Krastinov, the Butcher], [Krastinov's Bag of Horrors], [Kirtonos the Herald], [The Lich, Ras Frostwhisper], [Judgment and Redemption] (class quest), [The Ultimate Deception].
  > Boss steps need a click after the kill.

step "ACCEPT [Leggings of Arcana] from Malyfous's Catalogue" when quest 5067 is not active and quest 5067 is not completed and level >= 57 and quest 5047 is completed
  label: dq002
  accept 5067
  goto "Winterspring" 61.00 38.80
  > Needs the earlier quest [Finkle Einhorn, At Your Service!] done first. This step stays hidden until then.
  > In order to create the Leggings of Arcana, you will be required to bring the following items back to Malyfous Darkhammer: 1 Pristine Hide of the Beast; 5 Frayed Abomination Stitchings; 5 Arcanite Bars; 5 Frostwhisper's Embalming Fluid.

step "ACCEPT [Breastplate of Bloodthirst] from Malyfous's Catalogue" when quest 5068 is not active and quest 5068 is not completed and level >= 57 and quest 5047 is completed
  label: dq003
  accept 5068
  goto "Winterspring" 61.00 38.80
  > Needs the earlier quest [Finkle Einhorn, At Your Service!] done first. This step stays hidden until then.
  > In order to create the Breastplate of Bloodthirst, you will be required to bring the following items back to Malyfous Darkhammer: 1 Pristine Hide of the Beast; 10 Frayed Abomination Stitchings; 5 Arcanite Bars; 5 Skin of Shadow.

step "ACCEPT [Plagued Hatchlings] from Betina Bigglezink" when quest 5529 is not active and quest 5529 is not completed and level >= 55
  label: dq004
  accept 5529
  goto "Eastern Plaguelands" 71.66 49.94
  > Kill 20 Plagued Hatchlings, then return to Betina Bigglezink at the Light's Hope Chapel.

step "ACCEPT [Dawn's Gambit] from Betina Bigglezink" when quest 4771 is not active and quest 4771 is not completed and level >= 57 and quest 5531 is completed
  label: dq005
  accept 4771
  goto "Eastern Plaguelands" 71.66 49.94
  > Needs the earlier quest [Betina Bigglezink] done first. This step stays hidden until then.
  > Place Dawn's Gambit in the Viewing Room of the Scholomance. Defeat Vectus, then return to Betina Bigglezink.

step "ACCEPT [Legplates of the Chromatic Defier] from Catalogue of the Wayward" when quest 5167 is not active and quest 5167 is not completed and level >= 57 and quest 5164 is completed
  label: dq006
  accept 5167
  goto "Western Plaguelands" 39.35 66.60
  > Needs the earlier quest [Catalogue of the Wayward] done first. This step stays hidden until then.
  > To forge the Legplates of the Chromatic Defier, you will be required to bring the following items to Jeziba the 'Sculptor':

step "ACCEPT [Barov Family Fortune] from Weldon Barov" when quest 5343 is not active and quest 5343 is not completed and level >= 52
  label: dq007
  accept 5343
  goto "Western Plaguelands" 43.45 83.73
  > Venture to the Scholomance and recover the Barov family fortune. Four deeds make up this fortune: The Deed to Caer Darrow; The Deed to Brill; The Deed to Tarren Mill; and The Deed to Southshore. Return to Weldon Barov when you have completed this task.

step "ACCEPT [Doctor Theolen Krastinov, the Butcher] from Eva Sarkhoff" when quest 5382 is not active and quest 5382 is not completed and level >= 55
  label: dq008
  accept 5382
  goto "Western Plaguelands" 70.22 73.71
  > Find Doctor Theolen Krastinov inside the Scholomance. Destroy him, then burn the Remains of Eva Sarkhoff and the Remains of Lucien Sarkhoff. Return to Eva Sarkhoff when the task is complete.

step "ACCEPT [The Lich, Ras Frostwhisper] from Magistrate Marduke" when quest 5466 is not active and quest 5466 is not completed and level >= 57 and quest 5465 is completed
  label: dq009
  accept 5466
  goto "Western Plaguelands" 70.57 74.11
  > Needs the earlier quest [Soulbound Keepsake] done first. This step stays hidden until then.
  > Find Ras Frostwhisper in the Scholomance. When you have found him, use the Soulbound Keepsake on his undead visage. Should you succeed in reverting him to a mortal, strike him down and recover the Human Head of Ras Frostwhisper. Take the head back to Magistrate Marduke.

step "ACCEPT [The Ultimate Deception] from Logistics Task Briefing XI" when quest 8829 is not active and quest 8829 is not completed and level >= 60 and item 21514 >= 1
  label: dq010
  accept 8829
  > Use the Logistics Task Briefing XI from your bags to start this quest.
  > Bring a Skin of Shadow, 3 Frayed Abomination Stitchings and 1 Twilight Cultist Robe to Aurel Goldleaf at Cenarion Hold in Silithus. You must also bring Logistics Task Briefing XI in order to complete this quest.

step "GET Frayed Abomination Stitching for [Leggings of Arcana]" when quest 5067 is active
  label: dq011
  complete 5067 objective=2
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Frayed Abomination Stitching for [Breastplate of Bloodthirst]" when quest 5068 is active
  label: dq012
  complete 5068 objective=2
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Brilliant Chromatic Scale for [Legplates of the Chromatic Defier]" when quest 5167 is active
  label: dq013
  complete 5167 objective=2
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Blood of Heroes for [Legplates of the Chromatic Defier]" when quest 5167 is active
  label: dq014
  complete 5167 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Frayed Abomination Stitching for [The Ultimate Deception]" when quest 8829 is active
  label: dq015
  complete 8829 objective=2
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Twilight Cultist Robe for [The Ultimate Deception]" when quest 8829 is active
  label: dq016
  complete 8829 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "Enter the Scholomance Dungeon with Your Group"
  label: s0001
  enter "Scholomance"
  > This requires the Skeleton Key from the quest "The Key to Scholomance".
  > Quest items and kills you collect while clearing:
  > [Barov Family Fortune] The Deed to Brill
  > [Barov Family Fortune] The Deed to Caer Darrow
  > [Barov Family Fortune] The Deed to Southshore
  > [Barov Family Fortune] The Deed to Tarren Mill
  > [Breastplate of Bloodthirst] Skin of Shadow
  > [Doctor Theolen Krastinov, the Butcher] Remains of Eva Sarkhoff
  > [Doctor Theolen Krastinov, the Butcher] Remains of Lucien Sarkhoff
  > [Judgment and Redemption] Blessed Arcanite Barding

step "KILL Blood Steward of Kirtonos"
  label: s0002
  > She has 3 abilities to look out for:
  > "Curse of Impotence" reduces magic damage output on the target and can be removed by a Mage or Druid.
  > "Curse of Weakness" reduces the melee damage output on the target and can be removed by a Mage or Druid.
  > "Paralyzing Poison" should be removed by a Druid, Shaman or Paladin if possible.

step "KILL Kirtonos the Herald"
  label: s0004
  > This boss is summoned by "Blood of Innocents", obtained from Blood Steward of Kirtonos, Doctor Theolen Krastinov and Jandice Barov.
  > Use it on the porch to summon Kirtonos.
  > The tank should keep their back to the wall to prevent knockback.
  > While in human form, he will use various curses that can be dispelled by Mages and Druids.
  > Once he transforms into a Gargoyle, the fight becomes very straight forward.

step "KILL Kirtonos the Herald for [Kirtonos the Herald]" when quest 5384 is active
  label: dq017
  complete 5384

step "KILL Jandice Barov"
  label: s0006
  > She will use the ability "Curse of Blood" which should be dispelled by Mages and Druids.
  > She will also summon Illusions of herself, which will need to be killed.
  > They cannot be AoE'd so you will need to single target damage all of them.

step "LOOT Krastinov's Bag of Horrors from Jandice Barov for [Krastinov's Bag of Horrors]" when quest 5515 is active
  label: dq018
  complete 5515

step "KILL Rattlegore"
  label: s0008
  > Carefully clear the area around Rattlegore before engaging.
  > He hits hard, so this fight will be healing intensive.
  > The tank should face him away from the group.
  > The Viewing Room Key comes from this encounter, which lets you progress further into the dungeon.

step "KILL Marduk Blackpool"
  label: s0010
  > The tank should keep Marduk stationary when possible.
  > Range should stand far enough back to avoid being hit by Defiling Aura.
  > When he casts "Shadow Shield", melee will take extra damage each time they hit.

step "KILL Vectus"
  label: s0012
  > Avoid standing in his "Flamestrikes" radius when cast.

step "TALK to Vectus for [Dawn's Gambit]" when quest 4771 is active
  label: dq019
  complete 4771

step "KILL Ras Frostwhisper"
  label: s0014
  > Clear the area around him before engaging.
  > The tank should face him away from the group.
  > If possible, interrupt his "Fear" ability, as well as his "Frostbolt Volley".

step "LOOT Human Head of Ras Frostwhisper from Ras Frostwhisper for [The Lich, Ras Frostwhisper]" when quest 5466 is active
  label: dq020
  complete 5466

step "KILL Instructor Malicia"
  label: s0016
  > For this encounter, it is important to interrupt her "Heal" ability.
  > Druids and Mages should keep an eye out for "Call of the Grave" which sould be dispelled as soon as possible.

step "KILL Doctor Theolen Krastinov"
  label: s0018
  > The tank should pull Theolen and keep their back to the wall.
  > The tank should also save defensive abilities for when the boss reaches 50% health.
  > He will gain 50% increased attack speed at that point, making the fight healing intensive.

step "KILL Doctor Theolen Krastinov for [Doctor Theolen Krastinov, the Butcher]" when quest 5382 is active
  label: dq021
  complete 5382 objective=1

step "KILL Lorekeeper Polkelt"
  label: s0020
  > He should be tanked at the lower level of the room, while all ranged stay at the top level and DPS/Heal from the balcony.
  > Anyone afflicted by "Volatile Infection" needs to move away from the rest of the party.

step "KILL The Ravenian"
  label: s0022
  > The tank should stand with their back to a wall, facing Ravenian away from the group.
  > Melee watch out for its "Cleave" and "Sundering Cleave" ability.

step "KILL Lord Alexei Barov"
  label: s0024
  > He is accompanied by two skeleton body guards which can be CC'd with either a Priests "Shackle Undead" or a Paladins "Turn Undead".
  > In the room, there is green liquid on the ground which the group must stay out of.
  > The tank must bull Alexei to max range from range so they don't take damage from "Unholy Aura".
  > Mages and Druids must dispel "Veil of Shadow" when a party member is afflicted with it.

step "KILL Lady Illucia Barov"
  label: s0026
  > She used the "Dominate Mind" ability on random party members.
  > Use CC abilities on them when it happens.
  > Clear the entire room to avoid pulling adds from her "Fear" ability.
  > She also uses the "Silence" ability, which will disable nearby casters from using spells.

step "KILL Darkmaster Gandling"
  label: s0028
  > The tank should keep him where he spawns if possible, while ranged stay stay at the top of the stairs.
  > During the encounter, he will teleport a random player to one of the rooms where previous bosses were.
  > That player will be locked in until the kill all enemies inside.
  > This includes the tank!
  > If the tank is teleported, you will need to kit the boss around the room until they are out.
  > Interrupt "Arcane Missile" on rotation.
  > Mages and Druids should dispel "Improved Shadow Bolt" as soon as possible.

step "FINISH quest kills and loot from the trash" when quest 5067 is active or quest 5068 is active or quest 5167 is active or quest 5343 is active or quest 5382 is active or quest 5529 is active or quest 7647 is active or quest 8829 is active
  label: dq022
  complete 5067 objective=4 when quest 5067 is active
  complete 5529 when quest 5529 is active
  complete 5068 objective=4 when quest 5068 is active
  complete 5167 objective=4 when quest 5167 is active
  complete 5343 objective=1 when quest 5343 is active
  complete 5343 objective=2 when quest 5343 is active
  complete 5343 objective=3 when quest 5343 is active
  complete 5343 objective=4 when quest 5343 is active
  complete 5382 objective=2 when quest 5382 is active
  complete 5382 objective=3 when quest 5382 is active
  complete 7647 objective=2 when quest 7647 is active
  complete 8829 objective=1 when quest 8829 is active
  > LOOT Frostwhisper's Embalming Fluid [Leggings of Arcana]
  > KILL Plagued Hatchling [Plagued Hatchlings]
  > LOOT Skin of Shadow [Breastplate of Bloodthirst]
  > LOOT Skin of Shadow [Legplates of the Chromatic Defier]
  > LOOT The Deed to Brill [Barov Family Fortune]
  > LOOT The Deed to Caer Darrow [Barov Family Fortune]
  > LOOT The Deed to Southshore [Barov Family Fortune]
  > LOOT The Deed to Tarren Mill [Barov Family Fortune]
  > CLICK Remains of Eva Sarkhoff [Doctor Theolen Krastinov, the Butcher]
  > CLICK Remains of Lucien Sarkhoff [Doctor Theolen Krastinov, the Butcher]
  > LOOT Blessed Arcanite Barding [Judgment and Redemption]
  > LOOT Skin of Shadow [The Ultimate Deception]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave Scholomance" when zone is "Scholomance"
  label: dq023
  leave "Scholomance"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Leggings of Arcana] to Malyfous Darkhammer" when quest 5067 is active and quest 5067 is complete
  label: dq024
  turnin 5067
  goto "Winterspring" 60.99 38.78

step "TURN IN [Breastplate of Bloodthirst] to Malyfous Darkhammer" when quest 5068 is active and quest 5068 is complete
  label: dq025
  turnin 5068
  goto "Winterspring" 60.99 38.78

step "TURN IN [Plagued Hatchlings] to Betina Bigglezink" when quest 5529 is active and quest 5529 is complete
  label: dq026
  turnin 5529
  goto "Eastern Plaguelands" 71.66 49.94

step "TURN IN [Dawn's Gambit] to Betina Bigglezink" when quest 4771 is active and quest 4771 is complete
  label: dq027
  turnin 4771
  goto "Eastern Plaguelands" 71.66 49.94

step "TURN IN [Doctor Theolen Krastinov, the Butcher] to Eva Sarkhoff" when quest 5382 is active and quest 5382 is complete
  label: dq028
  turnin 5382
  goto "Western Plaguelands" 70.22 73.71

step "TURN IN [The Lich, Ras Frostwhisper] to Magistrate Marduke" when quest 5466 is active and quest 5466 is complete
  label: dq029
  turnin 5466
  goto "Western Plaguelands" 70.57 74.11

step "TURN IN [Barov Family Fortune] to Weldon Barov" when quest 5343 is active and quest 5343 is complete
  label: dq030
  turnin 5343
  goto "Western Plaguelands" 43.45 83.73

step "TURN IN [Legplates of the Chromatic Defier] to Jeziba" when quest 5167 is active and quest 5167 is complete
  label: dq031
  turnin 5167
  goto "Western Plaguelands" 39.37 66.78

step "ACCEPT [Krastinov's Bag of Horrors] from Eva Sarkhoff" when quest 5515 is not active and quest 5515 is not completed and level >= 55 and quest 5382 is completed
  label: dq032
  accept 5515
  goto "Western Plaguelands" 70.22 73.71
  > Locate Jandice Barov in the Scholomance and destroy her. From her corpse recover Krastinov's Bag of Horrors. Return the bag to Eva Sarkhoff.
  > You finish this one on your next run through Scholomance.

step "TURN IN [Krastinov's Bag of Horrors] to Eva Sarkhoff" when quest 5515 is active and quest 5515 is complete
  label: dq033
  turnin 5515
  goto "Western Plaguelands" 70.22 73.71

step "ACCEPT [Kirtonos the Herald] from Eva Sarkhoff" when quest 5384 is not active and quest 5384 is not completed and level >= 55 and quest 5515 is completed
  label: dq034
  accept 5384
  goto "Western Plaguelands" 70.22 73.71
  > Return to the Scholomance with the Blood of Innocents. Find the porch and place the Blood of Innocents in the brazier. Kirtonos will come to feast upon your soul.
  > You finish this one on your next run through Scholomance.

step "TURN IN [Kirtonos the Herald] to Eva Sarkhoff" when quest 5384 is active and quest 5384 is complete
  label: dq035
  turnin 5384
  goto "Western Plaguelands" 70.22 73.71

step "TURN IN [Judgment and Redemption] to Darkreaver's Fallen Charger" when quest 7647 is active and quest 7647 is complete
  label: dq036
  turnin 7647

step "TURN IN [The Ultimate Deception] to Aurel Goldleaf" when quest 8829 is active and quest 8829 is complete
  label: dq037
  turnin 8829
  goto "Silithus" 51.96 38.16
]])
