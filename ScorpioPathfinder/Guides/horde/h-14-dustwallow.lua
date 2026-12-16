ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 79192 "Stepping Stones"
  quest 79980 "Scramble"
  quest 79974 "Wet Job"
  zone 1442 "Stonetalon Mountains"
  zone 1413 "The Barrens"
  zone 1434 "Stranglethorn Vale"
  zone 1445 "Dustwallow Marsh"
  zone 1454 "Orgrimmar"
  quest 1177 "Hungry!"
  quest 1201 "Theramore Spies"
  quest 1202 "The Theramore Docks"
  quest 1238 "The Lost Report"
  quest 1239 "The Severed Head"
  quest 1240 "The Troll Witchdoctor"
  quest 1251 "The Black Shield"
  quest 1268 "Suspicious Hoofprints"
  quest 1269 "Lieutenant Paval Reethe"
  quest 1270 "Stinky's Escape"
  quest 1273 "Questioning Reethe"
  quest 1276 "The Black Shield"
  quest 1321 "The Black Shield"
  quest 1322 "The Black Shield"
  quest 1323 "The Black Shield"
  quest 5881 "Calling in the Reserves"
  item 3713 "Soothing Spices"
  item 3853 "Moonsteel Broadsword"
  quest 1203 "Jarl Needs a Blade"
  quest 1206 "Jarl Needs Eyes"
  quest 1218 "Soothing Spices"

guide h-14-dustwallow
title: Chapter 14: Dustwallow Marsh (33-36)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 33-36
version: 10
next: h-15-arathi-swamp

step "Buy 3 Soothing Spices from Kelsey Yance in the Old Port Authority." when quest 1218 is not completed and item 3713 < 3
  label: jarlBuy
  goto "Stranglethorn Vale" 28.23 74.34 radius=20 optional
  collect 3713 count=3
  note: Buy the inexpensive spices while in Booty Bay. If you cannot afford them, choose Next; Jarl pickup requires the actual items.

step "TAKE the boat from Booty Bay to Ratchet rather than going back to Grom'gol for the zeppelin"
  label: book0001
  goto "Stranglethorn Vale" 26.1 73.1 radius=20

step "Stay aboard until Ratchet."
  label: arrive14
  enter "The Barrens"

step "Learn the Ratchet flight path before following the Gold Road south"
  label: book0002
  goto "The Barrens" 63.1 37.2 radius=20 optional
  taxi "Ratchet"

step "FLY Ratchet to Sun Rock Retreat." when game is forever and (quest 79192 is active or quest 79980 is active or (quest 79192 is completed and quest 79980 is not completed and quest 79980 is not active))
  label: cp112_bag_sunrock
  goto "The Barrens" 63.1 37.2 radius=20 optional
  fly "Sun Rock Retreat"


step "Head northeast from Sun Rock Retreat to the hillside path." when game is forever and (quest 79192 is active or quest 79980 is active or (quest 79192 is completed and quest 79980 is not completed and quest 79980 is not active))
  label: cp112_bag_trail
  goto "Stonetalon Mountains" 50.9 52.3 radius=20
  note: Follow the trail west along the slope, not the valley floor.


step "Follow the narrow trail west to the abandoned camp." when game is forever and (quest 79192 is active or quest 79980 is active or (quest 79192 is completed and quest 79980 is not completed and quest 79980 is not active))
  label: cp112_bag_camp
  goto "Stonetalon Mountains" 40.76 52.57 radius=20
  note: Look for the Pocket Litter at the camp.


step "TURN IN [Stepping Stones]." when game is forever and quest 79192 is active
  label: cp112_bag_stepping_reward
  goto "Stonetalon Mountains" 40.76 52.57 radius=20 optional
  turnin 79192
  note: Click Pocket Litter.


step "ACCEPT [Scramble]." when game is forever and level >= 14 and quest 79980 is not active and quest 79980 is not completed and quest 79192 is completed
  label: cp112_bag_scramble
  goto "Stonetalon Mountains" 40.76 52.57 radius=20 optional
  accept 79980
  note: Accept from Pocket Litter.


step "Climb north above the camp to the mound ledge." when game is forever and quest 79980 is active
  label: cp112_bag_mound
  goto "Stonetalon Mountains" 39.62 49.86 radius=20
  note: At the edge, jump across the small gap to the Mound of Dirt. Do not jump down into the valley.


step "TURN IN [Scramble]." when game is forever and quest 79980 is active
  label: cp112_bag_scramble_reward
  goto "Stonetalon Mountains" 39.62 49.86 radius=20 optional
  turnin 79980
  note: Click the Mound of Dirt.


step "ACCEPT [Wet Job]." when game is forever and level >= 14 and quest 79974 is not active and quest 79974 is not completed and quest 79980 is completed
  label: cp112_bag_wetjob
  goto "Stonetalon Mountains" 39.62 49.86 radius=20 optional
  accept 79974
  note: Accept from the Mound of Dirt.


step "Retrace the hillside trail to the northeast entrance." when game is forever and quest 79974 is active
  label: cp112_bag_trail_return
  goto "Stonetalon Mountains" 50.9 52.3 radius=20
  note: Retrace the path; no cliff shortcut.


step "Return to Sun Rock Retreat and FLY to Ratchet." when game is forever and quest 79974 is active
  label: cp112_bag_ratchet
  goto "Stonetalon Mountains" 45.2 59.9 radius=20 optional
  fly "Ratchet"

step "ENTER Dustwallow from the Barrens and stop at the burned Shady Rest Inn before Brackenwall"
  label: book0003
  goto "Dustwallow Marsh" 29.7 48 radius=20
  note: Follow the road south from Ratchet, then east into Dustwallow; stop at the burned inn.

step "ACCEPT [The Black Shield ] from Black Shield." when quest 1251 is not completed and quest 1251 is not active
  label: book0005
  goto "Dustwallow Marsh" 29.7 48.0 radius=20 optional
  accept 1251

step "ACCEPT [Suspicious Hoofprints] from Hoofprints." when quest 1268 is not completed and quest 1268 is not active
  label: book0006
  goto "Dustwallow Marsh" 29.8 47.7 radius=20 optional
  accept 1268

step "ACCEPT [Lieutenant Paval Reethe] from Theramore Guard Badge." when quest 1269 is not completed and quest 1269 is not active
  label: book0007
  goto "Dustwallow Marsh" 29.8 48.1 radius=20 optional
  accept 1269

step "ACCEPT [Hungry!] from Mudcrush Durtfeet." when quest 1177 is not completed and quest 1177 is not active and level >= 32
  label: book0008
  goto "Dustwallow Marsh" 35.2 38.3 radius=20 optional
  accept 1177

step "TAKE FP Shardi, Brackenwall Village (35.6, 31.8)."
  label: book0004
  goto "Dustwallow Marsh" 35.6 31.8 radius=20 optional
  taxi "Brackenwall Village"

step "TURN IN [The Black Shield ] to Krog." when quest 1251 is active
  label: book0011
  goto "Dustwallow Marsh" 36.4 31.9 radius=20 optional
  turnin 1251

step "TURN IN [Suspicious Hoofprints] to Krog." when quest 1268 is active
  label: book0012
  goto "Dustwallow Marsh" 36.4 31.9 radius=20 optional
  turnin 1268

step "TURN IN [Lieutenant Paval Reethe] to Krog." when quest 1269 is active
  label: book0013
  goto "Dustwallow Marsh" 36.4 31.9 radius=20 optional
  turnin 1269

step "ACCEPT [The Black Shield] from Krog." when quest 1321 is not completed and quest 1321 is not active and quest 1251 is completed
  label: book0017
  goto "Dustwallow Marsh" 36.4 31.9 radius=20 optional
  accept 1321

step "ACCEPT [Theramore Spies] from Nazeer Bloodpike." when quest 1201 is not completed and quest 1201 is not active
  label: book0016
  goto "Dustwallow Marsh" 35.2 30.7 radius=20 optional
  accept 1201

step "TURN IN [The Black Shield] to Do'gol." when quest 1321 is active
  label: book0018
  goto "Dustwallow Marsh" 36.5 30.8 radius=20 optional
  turnin 1321

step "ACCEPT [The Black Shield] from Do'gol." when quest 1322 is not completed and quest 1322 is not active and quest 1321 is completed
  label: book0019
  goto "Dustwallow Marsh" 36.5 30.8 radius=20 optional
  accept 1322

step "KILL Mirefin Puddlejumpers around (56.2, 20.8) until you have 12 Mirefin Head for [Hungry!]." when quest 1177 is active
  label: book0009
  goto "Dustwallow Marsh" 56.2 20.8 radius=20 optional
  complete 1177
  > KILL Mirefin Puddlejumpers until you have 12 Mirefin Head

step "ACCEPT [The Lost Report] from Loose Dirt. [Loose Dirt beside Swamp Eye Jarl's hut]" when quest 1238 is not completed and quest 1238 is not active
  label: book0023
  goto "Dustwallow Marsh" 55.4 25.9 radius=20 optional
  accept 1238

step "ACCEPT [Soothing Spices] from Swamp Eye Jarl." when level >= 30 and quest 1218 is not active and quest 1218 is not completed and item 3713 >= 3
  label: get1218
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  accept 1218
  complete 1218 when item 3713 >= 3

step "TURN IN [Soothing Spices] to Swamp Eye Jarl." when quest 1218 is active and quest 1218 is complete
  label: book1048a
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  turnin 1218

step "ACCEPT [Jarl Needs Eyes] from Swamp Eye Jarl." when level >= 31 and quest 1206 is not active and quest 1206 is not completed and quest 1218 is completed
  label: book1048b
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  accept 1206
  note: SKIP [Stinky’s Escape]: optional northern swamp escort.

step "ESCORT Stinky to safety, then report to Mebok in Ratchet when leaving the zone" when quest 1270 is active
  label: stinkyescort
  optional
  goto "Dustwallow Marsh" 46.9 17.5 radius=20 optional
  complete 1270

step "Theramore Spies and nearby quests" when (quest 1201 is active) or (quest 1322 is active)
  label: grouped_book0020
  goto "Dustwallow Marsh" 42.72 13.85 radius=20 optional when quest 1322 is active
  complete 1322 when quest 1322 is active
  > KILL Darkfang Lurker / Darkfang Spider until you have 6 Acidic Venom Sac
  goto "Dustwallow Marsh" 42.12 26.03 radius=20 optional when quest 1201 is active
  complete 1201 when quest 1201 is active
  > KILL 9 Theramore Infiltrator

step "Kill Darkmist spiders outside the cave for 40 Unpopped Darkmist Eyes." when quest 1206 is active and quest 1206 is not complete
  label: book1052a
  goto "Dustwallow Marsh" 34.4 25.6 radius=20 optional
  complete 1206
  > KILL Darkmist Spider until you have 40 Unpopped Darkmist Eye.
  note: At level 31 select normal level-35 Darkmist Spiders. Work the open ground toward 32.5, 23.3; avoid entering the cavern. Return to Jarl on the coast trip.

step "TURN IN [Hungry!] to Mudcrush Durtfeet." when (quest 1177 is active) and quest 1177 is complete
  label: book0010
  goto "Dustwallow Marsh" 35.2 38.3 radius=20 optional
  turnin 1177

step "GO TO Back to Brackenwall Village (35.6, 31.8)."
  label: book0024
  goto "Dustwallow Marsh" 35.6 31.8 radius=20

step "TURN IN [The Lost Report] to Nazeer Bloodpike." when quest 1238 is active
  label: book0025
  goto "Dustwallow Marsh" 35.2 30.7 radius=20 optional
  turnin 1238

step "TURN IN [Theramore Spies] to Nazeer Bloodpike." when (quest 1201 is active) and quest 1201 is complete
  label: book0026
  goto "Dustwallow Marsh" 35.2 30.7 radius=20 optional
  turnin 1201

step "ACCEPT [The Theramore Docks] from Nazeer Bloodpike." when quest 1202 is not completed and quest 1202 is not active and quest 1201 is completed
  label: book0027
  goto "Dustwallow Marsh" 35.2 30.7 radius=20 optional
  accept 1202

step "TURN IN [The Black Shield] to Do'gol." when (quest 1322 is active) and quest 1322 is complete
  label: book0028
  goto "Dustwallow Marsh" 36.5 30.8 radius=20 optional
  turnin 1322

step "ACCEPT [The Black Shield] from Do'gol." when quest 1323 is not completed and quest 1323 is not active and quest 1322 is completed
  label: book0029
  goto "Dustwallow Marsh" 36.5 30.8 radius=20 optional
  accept 1323

step "TURN IN [The Black Shield] to Krog." when quest 1323 is active
  label: book0030
  goto "Dustwallow Marsh" 36.4 31.9 radius=20 optional
  turnin 1323
  note: SKIP [Questioning Reethe]: optional escort and scripted defense.

step "ACCEPT [The Black Shield] from Krog. [carry to Mosarn, Thunder Bluff]" when quest 1276 is not completed and quest 1276 is not active and quest 1323 is completed
  label: book0031
  goto "Dustwallow Marsh" 36.4 31.9 radius=20 optional
  accept 1276
  note: Carry the shield to Mosarn in Thunder Bluff during Chapter 19.

step "ESCORT Ogron to Reethe, defend the group and stay until the conversation and combat complete" when quest 1273 is active
  label: reetheescort
  optional
  goto "Dustwallow Marsh" 41 36.7 radius=20 optional
  complete 1273

step "TURN IN [Questioning Reethe] to Krog." when (quest 1273 is active and quest 1273 is complete) and quest 1273 is complete
  label: book0015
  goto "Dustwallow Marsh" 36.4 31.9 radius=20 optional
  turnin 1273

step "ACCEPT [The Severed Head] from Loose Dirt." when (quest 1239 is not completed and quest 1239 is not active) and quest 1238 is completed
  label: book0033
  goto "Dustwallow Marsh" 55.4 25.9 radius=20 optional
  accept 1239

step "TURN IN [Jarl Needs Eyes] to Swamp Eye Jarl." when quest 1206 is active and quest 1206 is complete
  label: book1052b
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  turnin 1206
  note: SKIP [Jarl Needs a Blade] unless you already have a crafted Moonsteel Broadsword.

step "ACCEPT [Jarl Needs a Blade] from Swamp Eye Jarl." when quest 1203 is not active and quest 1203 is not completed and quest 1206 is completed and item 3853 >= 1
  label: get1203
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  accept 1203

step "TURN IN [Jarl Needs a Blade] to Swamp Eye Jarl." when quest 1203 is active and quest 1203 is complete
  label: give1203
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  turnin 1203

step "LOOT 1 Captain's Documents from Captain's Footlocker around (71.8, 51.2) for [The Theramore Docks]. [CAREFUL  -  Theramore guards; footlocker is underwater by the outer dock]" when quest 1202 is active
  label: book0032
  goto "Dustwallow Marsh" 71.8 51.2 radius=20 optional
  note: Swim around Theramore from open water to the outer east dock pilings; stay off the piers and avoid elite sharks farther east. The footlocker is underwater.
  complete 1202
  > LOOT 1 Captain's Documents from Captain's Footlocker

step "TURN IN [The Severed Head] to Nazeer Bloodpike." when quest 1239 is active
  label: book0035
  goto "Dustwallow Marsh" 35.2 30.7 radius=20 optional
  turnin 1239

step "TURN IN [The Theramore Docks] to Nazeer Bloodpike." when (quest 1202 is active) and quest 1202 is complete
  label: book0036
  goto "Dustwallow Marsh" 35.2 30.7 radius=20 optional
  turnin 1202

step "ACCEPT [The Troll Witchdoctor] from Nazeer Bloodpike. [carry to Kin'weelay, Grom'gol  -  Chapter 17]" when quest 1240 is not completed and quest 1240 is not active and quest 1239 is completed
  label: book0037
  goto "Dustwallow Marsh" 35.2 30.7 radius=20 optional
  accept 1240

step "TURN IN [Calling in the Reserves] to Grish Longrunner. [IF CARRIED]" when quest 5881 is active
  label: book0022
  goto "The Barrens" 44 92 radius=20 optional
  optional
  turnin 5881
  note: Optional: this is a southern Barrens detour, not part of the Brackenwall flight route.

step "FLY Brackenwall Village  to  Ratchet (35.6, 31.8)."
  label: book0038
  goto "Dustwallow Marsh" 35.6 31.8 radius=20 optional
  fly "Ratchet"

step "TURN IN [Stinky's Escape] to Mebok Mizzyrix." when (quest 1270 is active and quest 1270 is complete) and quest 1270 is complete
  label: book0039
  goto "The Barrens" 62.4 37.6 radius=20 optional
  turnin 1270
]])
