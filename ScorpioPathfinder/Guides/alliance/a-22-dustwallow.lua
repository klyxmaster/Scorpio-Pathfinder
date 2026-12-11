ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1287 "The Deserters"
  quest 1286 "The Deserters"
  quest 1259 "Lieutenant Paval Reethe"
  quest 1320 "The Black Shield"
  quest 1319 "The Black Shield"
  quest 1252 "Lieutenant Paval Reethe"
  quest 1253 "The Black Shield"
  quest 1302 "James Hyal"
  quest 1258 "... and Bugs"
  quest 1206 "Jarl Needs Eyes"
  quest 1218 "Soothing Spices"
  quest 1081 "Reception from Tyrande"
  quest 1082 "Update for Sentinel Thenysil"
  quest 286 "Return the Statuette"
  quest 623 "Akiris by the Bundle"
  quest 1132 "Fiora Longears"
  quest 1133 "Journey to Astranaar"
  quest 1135 "Highperch Venom"
  quest 1203 "Jarl Needs a Blade"
  quest 1248 "The Missing Diplomat"
  quest 1249 "The Missing Diplomat"
  quest 1250 "The Missing Diplomat"
  quest 1260 "Morgan Stern"
  quest 1264 "The Missing Diplomat"
  quest 1265 "The Missing Diplomat"
  quest 1266 "The Missing Diplomat"
  quest 1267 "The Missing Diplomat"
  quest 1288 "Vimes's Report"
  quest 1324 "The Missing Diplomat"
  quest 98072 "Crocs of the Sky"
  quest 98189 "Return the Statuette"
  quest 98190 "A Friend of the Family"
  quest 98208 "Bloom of the Heavens"
  quest 98209 "Bloom of the Heavens"
  quest 98221 "From the Ashes"
  quest 98233 "Sword in the Slime"
  quest 98282 "Alchemical Hazards"
  quest 98459 "A Lack of Virtue"
  quest 98461 "Unrequited Love"
  zone 1439 "Darkshore"
  zone 1440 "Ashenvale"
  zone 1443 "Desolace"
  zone 1445 "Dustwallow Marsh"
  zone 1437 "Wetlands"
  quest 1177 "Hungry!"
  quest 1204 "Mudrock Soup and Bugs"
  quest 1219 "The Orc Report"
  quest 1220 "Captain Vimes"
  quest 1222 "Stinky's Escape"
  quest 1282 "They Call Him Smiling Jim"
  quest 1284 "Suspicious Hoofprints"
  quest 1285 "Daelin's Men"
  item 279915 "Nord'el"
  item 3713 "Soothing Spices"
  item 3853 "Moonsteel Broadsword"
  item 280203 "Jameson's Training Sword"
  item 5847 "Mirefin Head"
  item 5883 "Forked Mudrock Tongue"
  item 5884 "Unpopped Darkmist Eye"

guide a-22-dustwallow
title: Chapter 22: Dustwallow Marsh (33-37)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 33-37
version: 6
next: a-23-arathi

step "Go to the flight master at Nijel's Point." when zone is "Desolace"
  label: book1034a
  goto "Desolace" 64.7 10.5 radius=20

step "Fly to Astranaar." when zone is "Desolace" and (quest 1082 is active or (quest 1082 is completed and quest 1081 is not active and quest 1081 is not completed) or quest 1133 is active)
  label: flyAstranaar
  fly "Astranaar"

step "Land beside Daelyshia in Astranaar." when (quest 1082 is active or (quest 1082 is completed and quest 1081 is not active and quest 1081 is not completed) or quest 1133 is active)
  label: ashLanding
  goto "Ashenvale" 34.4 48.0 radius=20

step "TURN IN [Journey to Astranaar] to Shindrell Swiftfire." when quest 1133 is active
  label: give1133
  goto "Ashenvale" 34.7 48.8 radius=20 optional
  turnin 1133

step "TURN IN [Update for Sentinel Thenysil] to Sentinel Thenysil at Astranaar." when quest 1082 is active
  label: book1034b
  goto "Ashenvale" 34.8 49.8 radius=20 optional
  turnin 1082

step "ACCEPT [Reception from Tyrande] from Sentinel Thenysil." when quest 1081 is not active and quest 1081 is not completed and quest 1082 is completed
  label: book1034c
  goto "Ashenvale" 34.8 49.8 radius=20 optional
  accept 1081
  note: Keep this for Tyrande in Darnassus in Chapter 29.

step "Return to Daelyshia." when zone is "Ashenvale"
  label: ashReturn
  goto "Ashenvale" 34.4 48.0 radius=20

step "Fly to Auberdine from Astranaar or Nijel's Point." when zone is "Ashenvale" or zone is "Desolace"
  label: book1034
  fly "Auberdine"

step "Land at the Auberdine flight master."
  label: aubLanding
  goto "Darkshore" 36.3 45.6 radius=20

step "TURN IN [Bloom of the Heavens] to Thundris Windweaver." when game is forever and quest 98209 is active
  label: give98209
  goto "Darkshore" 37.39 40.13 radius=20 optional
  turnin 98209

step "Follow the long pier to the south landing for Menethil."
  label: book1035
  goto "Darkshore" 32.3 44.1 radius=20

step "Ride to Menethil Harbor. Get off at the first Wetlands stop."
  label: boatWet
  enter "Wetlands"

step "Leave the ship at the northern pier."
  label: wetLand
  goto "Wetlands" 4.6 57.1 radius=20

step "TURN IN [Return the Statuette] to Karl Boran." when quest 286 is active and quest 286 is complete
  label: give286
  goto "Wetlands" 8.32 58.56 radius=20 optional
  turnin 286

step "ACCEPT [Return the Statuette] from Karl Boran." when game is forever and quest 98189 is not active and quest 98189 is not completed and quest 286 is completed
  label: get98189
  goto "Wetlands" 8.32 58.56 radius=20 optional
  accept 98189

step "ACCEPT [Bloom of the Heavens] from Sylessa Duskwhisper." when game is forever and level >= 22 and quest 98208 is not active and quest 98208 is not completed and quest 98209 is not active and quest 98209 is not completed
  label: get98208
  goto "Wetlands" 8.00 55.78 radius=20 optional
  accept 98208

step "Recover Nord'el from the north side of the shipwreck southeast of the harbor." when game is forever and quest 98208 is active and quest 98208 is not complete
  label: do98208
  goto "Wetlands" 12.23 63.73 radius=20 optional
  complete 98208
  note: Clear the nearby murlocs and loot the object at the wreck.

step "TURN IN [Bloom of the Heavens] to Sylessa Duskwhisper." when game is forever and quest 98208 is active and quest 98208 is complete
  label: give98208
  goto "Wetlands" 8.00 55.79 radius=20 optional
  turnin 98208

step "ACCEPT [Bloom of the Heavens] from Sylessa Duskwhisper." when game is forever and quest 98209 is not active and quest 98209 is not completed and quest 98208 is completed
  label: get98209
  goto "Wetlands" 8.00 55.79 radius=20 optional
  accept 98209
  note: Deliver to Thundris on your next visit to Auberdine. Stay in Menethil now.

step "TURN IN [Crocs of the Sky] to James Halloran." when game is forever and quest 98072 is active and quest 98072 is complete
  label: give98072
  goto "Wetlands" 8.51 55.71 radius=20 optional
  turnin 98072
  note: SKIP [Crimson Crate Delivery] here. It goes east to Howin.

step "TURN IN [Unrequited Love] to Tarrel Rockweaver." when game is forever and quest 98461 is active
  label: give98461
  goto "Wetlands" 11.5 52.14 radius=20 optional
  turnin 98461

step "TURN IN [Alchemical Hazards] to Caitlin Grassman." when game is forever and quest 98282 is active and quest 98282 is complete
  label: give98282
  goto "Wetlands" 11.88 58.81 radius=20 optional
  turnin 98282

step "TURN IN [Return the Statuette] to Captain Stoutfist." when game is forever and quest 98189 is active
  label: give98189
  goto "Wetlands" 9.86 57.47 radius=20 optional
  turnin 98189
  note: SKIP [This Land Was Their Land] here. The delivery takes you across the Wetlands.

step "ACCEPT [A Friend of the Family] from Captain Stoutfist." when game is forever and quest 98190 is not active and quest 98190 is not completed and quest 98189 is completed
  label: get98190
  goto "Wetlands" 9.86 57.47 radius=20 optional
  accept 98190
  note: Deliver to Bolvar at your next Stormwind visit.

step "TURN IN [From the Ashes] to Captain Stoutfist." when game is forever and quest 98221 is active and quest 98221 is complete
  label: give98221
  goto "Wetlands" 9.86 57.47 radius=20 optional
  turnin 98221
  note: SKIP [This Land Was Their Land] here. It goes east to Howin.

step "ACCEPT [Fiora Longears] from Red Jack Flint in the inn." when level >= 18 and quest 1132 is not active and quest 1132 is not completed
  label: get1132
  goto "Wetlands" 9.96 57.95 radius=20 optional
  accept 1132

step "ACCEPT [James Hyal] from Vincent Hyal." when level >= 30 and quest 1302 is not active and quest 1302 is not completed and quest 1282 is not active and quest 1282 is not completed
  label: book1036
  goto "Wetlands" 10.83 60.38 radius=20 optional
  accept 1302

step "TURN IN [The Missing Diplomat] to Mikhail in the inn." when quest 1248 is active
  label: give1248
  goto "Wetlands" 10.60 60.75 radius=20 optional
  turnin 1248

step "ACCEPT [The Missing Diplomat] from Mikhail." when quest 1249 is not active and quest 1249 is not completed and quest 1248 is completed
  label: get1249
  goto "Wetlands" 10.60 60.75 radius=20 optional
  accept 1249
  note: Follow Slim out of the inn immediately.

step "Subdue Tapoke Slim Jahn as he flees." when quest 1249 is active and quest 1249 is not complete
  label: do1249
  goto "Wetlands" 10.54 60.25 radius=20 optional
  complete 1249
  note: Stay close and stop when he surrenders. Watch for adds.

step "TURN IN [The Missing Diplomat] to Mikhail." when quest 1249 is active and quest 1249 is complete
  label: give1249
  goto "Wetlands" 10.60 60.75 radius=20 optional
  turnin 1249

step "ACCEPT [The Missing Diplomat] from Tapoke Slim Jahn back in the inn." when quest 1250 is not active and quest 1250 is not completed and quest 1249 is completed
  label: get1250
  goto "Wetlands" 10.54 60.25 radius=20 optional
  accept 1250

step "TURN IN [The Missing Diplomat] to Mikhail." when quest 1250 is active
  label: give1250
  goto "Wetlands" 10.60 60.75 radius=20 optional
  turnin 1250

step "ACCEPT [The Missing Diplomat] from Mikhail." when quest 1264 is not active and quest 1264 is not completed and quest 1250 is completed
  label: get1264
  goto "Wetlands" 10.60 60.75 radius=20 optional
  accept 1264

step "TURN IN [A Lack of Virtue] to Bart Tidewater." when game is forever and quest 98459 is active
  label: give98459
  goto "Wetlands" 9.36 58.79 radius=20 optional
  turnin 98459

step "Learn the Menethil Harbor flight path from Shellei Brondir." when taxi "Menethil Harbor" is not known
  label: menFP
  goto "Wetlands" 9.5 59.7 radius=20 optional
  taxi "Menethil Harbor"

step "Use the southern pier for the Theramore boat."
  label: book1037
  goto "Wetlands" 5.0 63.5 radius=20

step "Board the Theramore boat and wait for Dustwallow Marsh."
  label: boatTher
  enter "Dustwallow Marsh"

step "Disembark at the end of the Theramore pier."
  label: therLand
  goto "Dustwallow Marsh" 71.7 56.7 radius=20

step "TURN IN [Akiris by the Bundle] to Privateer Groy." when quest 623 is active
  label: give623
  goto "Dustwallow Marsh" 68.84 53.23 radius=20 optional
  turnin 623

step "Learn the Theramore flight path from Baldruc." when taxi "Theramore" is not known
  label: book1038
  goto "Dustwallow Marsh" 67.5 51.3 radius=20 optional
  taxi "Theramore"

step "BUY 3 Soothing Spices from Helenia Olden beside the flight master." when quest 1218 is not completed and item 3713 < 3
  label: book1043a
  goto "Dustwallow Marsh" 66.44 51.46 radius=20 optional
  buy 3713 count=3
  collect 3713 count=3
  note: Keep all three for Jarl.

step "Set your hearthstone with Innkeeper Janene."
  label: book1039
  goto "Dustwallow Marsh" 66.6 45.2 radius=20 optional
  hearth set="Theramore Isle"
  note: SKIP [Triage] here. It requires First Aid.

step "TURN IN [Fiora Longears] to Fiora Longears in the inn." when quest 1132 is active
  label: give1132
  goto "Dustwallow Marsh" 66.46 45.15 radius=20 optional
  turnin 1132
  note: SKIP [Journey to Astranaar] and [Highperch Venom] here. Both require a separate trip outside this route.

step "TURN IN [Highperch Venom] to Fiora Longears." when quest 1135 is active and quest 1135 is complete
  label: give1135
  goto "Dustwallow Marsh" 66.46 45.15 radius=20 optional
  turnin 1135

step "TURN IN [Morgan Stern] to Morgan Stern." when quest 1260 is active
  label: give1260
  goto "Dustwallow Marsh" 66.3 45.5 radius=20 optional
  turnin 1260

step "ACCEPT [Mudrock Soup and Bugs] from Morgan Stern." when level >= 33 and quest 1204 is not active and quest 1204 is not completed
  label: book1043
  goto "Dustwallow Marsh" 66.3 45.5 radius=20 optional
  accept 1204
  note: If Morgan refuses, skip this step and get [Morgan Stern] from Angus Stern in Stormwind first.

step "ACCEPT [Sword in the Slime] from Guard Jameson." when game is forever and level >= 36 and quest 98233 is not active and quest 98233 is not completed
  label: swordFirst
  goto "Dustwallow Marsh" 65.60 45.40 radius=20 optional
  accept 98233
  note: Hunt the oozes on the southern leg. SKIP [Elrick, Paladin of the Silver Hand] here. Paladin quest.

step "ACCEPT [They Call Him Smiling Jim] from Guard Byron." when level >= 30 and quest 1282 is not active and quest 1282 is not completed and quest 1302 is not active and quest 1302 is not completed
  label: book1041
  goto "Dustwallow Marsh" 66.16 46.07 radius=20 optional
  accept 1282

step "TURN IN [James Hyal] to Clerk Lendry upstairs in the keep." when quest 1302 is active
  label: book1040
  goto "Dustwallow Marsh" 67.88 48.24 radius=20 optional
  turnin 1302
  note: [James Hyal] replaces [They Call Him Smiling Jim].

step "TURN IN [They Call Him Smiling Jim] to Captain Garran Vimes." when quest 1282 is active
  label: book1042
  goto "Dustwallow Marsh" 68.21 48.62 radius=20 optional
  turnin 1282

step "TURN IN [The Missing Diplomat] to Commander Samaul upstairs." when quest 1264 is active
  label: give1264
  goto "Dustwallow Marsh" 68.02 48.71 radius=20 optional
  turnin 1264

step "ACCEPT [The Missing Diplomat] from Commander Samaul." when quest 1265 is not active and quest 1265 is not completed and quest 1264 is completed
  label: get1265
  goto "Dustwallow Marsh" 68.02 48.71 radius=20 optional
  accept 1265

step "Leave by the west gate and follow the road to Sentry Point."
  label: sentry
  goto "Dustwallow Marsh" 59.92 40.90 radius=20

step "Enter the tower and wait for Archmage Tervosh." when quest 1265 is active and quest 1265 is not complete
  label: do1265
  goto "Dustwallow Marsh" 59.92 40.90 radius=20 optional
  complete 1265

step "TURN IN [The Missing Diplomat] to Archmage Tervosh at the tower." when quest 1265 is active and quest 1265 is complete
  label: give1265
  goto "Dustwallow Marsh" 59.92 40.90 radius=20 optional
  turnin 1265
  note: SKIP [Shadowshard Fragments] if offered. It requires Maraudon.

step "ACCEPT [The Missing Diplomat] from Archmage Tervosh." when quest 1266 is not active and quest 1266 is not completed and quest 1265 is completed
  label: get1266
  goto "Dustwallow Marsh" 59.92 40.90 radius=20 optional
  accept 1266

step "Follow the north road to Swamplight Manor."
  label: manor
  goto "Dustwallow Marsh" 55.44 26.27 radius=20

step "ACCEPT [Soothing Spices] from Swamp Eye Jarl." when level >= 30 and quest 1218 is not active and quest 1218 is not completed
  label: book1048
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  accept 1218

step "Bring 3 Soothing Spices to Jarl. Buy any missing spices from Helenia Olden." when quest 1218 is active and quest 1218 is not complete and item 3713 < 3
  label: loot3713
  goto "Dustwallow Marsh" 66.44 51.46 radius=20 optional
  collect 3713 count=3 for=1218

step "TURN IN [Soothing Spices] to Swamp Eye Jarl." when quest 1218 is active and quest 1218 is complete
  label: book1048a
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  turnin 1218

step "ACCEPT [Jarl Needs Eyes] from Swamp Eye Jarl." when quest 1206 is not active and quest 1206 is not completed and quest 1218 is completed
  label: book1048b
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  accept 1206

step "ACCEPT [The Orc Report] from the Loose Dirt beside the house." when quest 1219 is not active and quest 1219 is not completed
  label: book1050
  goto "Dustwallow Marsh" 55.44 25.92 radius=20 optional
  accept 1219

step "Take the west trail to the guard post. Stay north of Brackenwall."
  label: guardPost
  goto "Dustwallow Marsh" 45.24 24.65 radius=20

step "TURN IN [The Missing Diplomat] to Private Hendel." when quest 1266 is active
  label: give1266
  goto "Dustwallow Marsh" 45.24 24.65 radius=20 optional
  turnin 1266

step "ACCEPT [The Missing Diplomat] from Private Hendel." when quest 1324 is not active and quest 1324 is not completed and quest 1266 is completed
  label: get1324
  goto "Dustwallow Marsh" 45.24 24.65 radius=20 optional
  accept 1324
  note: Wait for a previous event to reset. Guards can join the fight. Defer if unsafe.

step "Subdue Hendel until he surrenders. Stay for the arrivals." when quest 1324 is active and quest 1324 is not complete
  label: do1324
  goto "Dustwallow Marsh" 45.24 24.65 radius=20 optional
  complete 1324

step "TURN IN [The Missing Diplomat] to Archmage Tervosh beside Hendel." when quest 1324 is active and quest 1324 is complete
  label: give1324
  goto "Dustwallow Marsh" 45.24 24.65 radius=20 optional
  turnin 1324
  note: If he left, see him in the Theramore tower at 66.42, 49.26 on your return.

step "ACCEPT [The Missing Diplomat] from Lady Jaina Proudmoore." when quest 1267 is not active and quest 1267 is not completed and quest 1324 is completed
  label: get1267
  goto "Dustwallow Marsh" 45.24 24.65 radius=20 optional
  accept 1267
  note: If the scene ended, speak to her atop the Theramore tower at 66.27, 49.04.

step "TURN IN [The Missing Diplomat] to Lady Jaina Proudmoore at the same spot." when quest 1267 is active
  label: give1267
  goto "Dustwallow Marsh" 45.24 24.65 radius=20 optional
  turnin 1267

step "Kill Darkmist spiders outside the cave for 40 Unpopped Darkmist Eyes." when quest 1206 is active and quest 1206 is not complete
  label: book1052a
  goto "Dustwallow Marsh" 34.36 25.59 radius=20 optional
  complete 1206
  note: Work the open ground toward 35.12, 24.32. Return to Jarl on the coast trip.

step "Pass west of Brackenwall Village. Stay clear of Horde guards."
  label: skirt
  goto "Dustwallow Marsh" 31.5 31.0 radius=20

step "ACCEPT [Hungry!] from Mudcrush Durtfeet." when level >= 32 and quest 1177 is not active and quest 1177 is not completed
  label: book1047
  goto "Dustwallow Marsh" 35.20 38.30 radius=20 optional
  accept 1177

step "Follow the road southwest to the burned Shady Rest Inn."
  label: ruins
  goto "Dustwallow Marsh" 29.72 47.66 radius=20

step "ACCEPT [Suspicious Hoofprints] from the hoofprints outside." when quest 1284 is not active and quest 1284 is not completed
  label: book1045
  goto "Dustwallow Marsh" 29.72 47.66 radius=20 optional
  accept 1284

step "ACCEPT [Lieutenant Paval Reethe] from the Theramore Guard Badge in the ruins." when quest 1252 is not active and quest 1252 is not completed
  label: book1046
  goto "Dustwallow Marsh" 29.83 48.24 radius=20 optional
  accept 1252

step "ACCEPT [The Black Shield] from the Black Shield on the chimney." when quest 1253 is not active and quest 1253 is not completed
  label: book1044
  goto "Dustwallow Marsh" 29.63 48.62 radius=20 optional
  accept 1253

step "Hearth to Theramore Isle."
  label: hearthTher
  hearth
  note: If unavailable, skip this hearth step and follow the road east through Sentry Point.

step "Return to the Theramore inn."
  label: townReturn
  goto "Dustwallow Marsh" 66.6 45.2 radius=20

step "ACCEPT [Sword in the Slime] from Guard Jameson." when game is forever and level >= 36 and quest 98233 is not active and quest 98233 is not completed
  label: swordMid
  goto "Dustwallow Marsh" 65.60 45.40 radius=20 optional
  accept 98233
  note: Hunt the oozes on the southern leg. SKIP [Elrick, Paladin of the Silver Hand] here. Paladin quest.

step "TURN IN [The Orc Report] to a Theramore Lieutenant upstairs in the keep." when quest 1219 is active
  label: book1066
  goto "Dustwallow Marsh" 68.13 48.20 radius=20 optional
  turnin 1219
  note: Another lieutenant stands near the docks at 67.06, 53.21.

step "ACCEPT [Captain Vimes] from the same lieutenant." when quest 1220 is not active and quest 1220 is not completed and quest 1219 is completed
  label: book1067
  goto "Dustwallow Marsh" 68.13 48.20 radius=20 optional
  accept 1220

step "TURN IN [Captain Vimes] to Captain Garran Vimes." when quest 1220 is active
  label: book1068
  goto "Dustwallow Marsh" 68.21 48.62 radius=20 optional
  turnin 1220

step "TURN IN [Suspicious Hoofprints] to Captain Garran Vimes." when quest 1284 is active
  label: book1059
  goto "Dustwallow Marsh" 68.21 48.62 radius=20 optional
  turnin 1284

step "TURN IN [The Black Shield] to Captain Garran Vimes." when quest 1253 is active
  label: book1054
  goto "Dustwallow Marsh" 68.21 48.62 radius=20 optional
  turnin 1253

step "ACCEPT [The Black Shield] from Captain Garran Vimes." when (quest 1319 is not completed and quest 1319 is not active) and quest 1253 is completed
  label: book1055
  goto "Dustwallow Marsh" 68.21 48.62 radius=20 optional
  accept 1319

step "TURN IN [Lieutenant Paval Reethe] to Captain Garran Vimes." when quest 1252 is active
  label: book1060
  goto "Dustwallow Marsh" 68.21 48.62 radius=20 optional
  turnin 1252

step "ACCEPT [Lieutenant Paval Reethe] from Captain Garran Vimes." when (quest 1259 is not completed and quest 1259 is not active) and quest 1252 is completed
  label: book1061
  goto "Dustwallow Marsh" 68.21 48.62 radius=20 optional
  accept 1259

step "TURN IN [Lieutenant Paval Reethe] to Adjutant Tesoran." when quest 1259 is active
  label: book1062
  goto "Dustwallow Marsh" 68.05 48.11 radius=20 optional
  turnin 1259

step "ACCEPT [Daelin's Men] from Adjutant Tesoran." when (quest 1285 is not completed and quest 1285 is not active) and quest 1259 is completed
  label: book1063
  goto "Dustwallow Marsh" 68.05 48.11 radius=20 optional
  accept 1285

step "TURN IN [Daelin's Men] to Captain Garran Vimes." when quest 1285 is active
  label: book1064
  goto "Dustwallow Marsh" 68.21 48.62 radius=20 optional
  turnin 1285

step "ACCEPT [The Deserters] from Captain Garran Vimes." when (quest 1286 is not completed and quest 1286 is not active) and quest 1285 is completed
  label: book1065
  goto "Dustwallow Marsh" 68.21 48.62 radius=20 optional
  accept 1286

step "TURN IN [The Black Shield] to Caz Twosprocket." when quest 1319 is active
  label: book1056
  goto "Dustwallow Marsh" 64.75 50.43 radius=20 optional
  turnin 1319

step "ACCEPT [The Black Shield] from Caz Twosprocket." when (quest 1320 is not completed and quest 1320 is not active) and quest 1319 is completed
  label: book1057
  goto "Dustwallow Marsh" 64.75 50.43 radius=20 optional
  accept 1320

step "TURN IN [The Black Shield] to Captain Garran Vimes." when quest 1320 is active
  label: book1058
  goto "Dustwallow Marsh" 68.21 48.62 radius=20 optional
  turnin 1320

step "Return through the west gate to the Sentry Point road."
  label: northRoad
  goto "Dustwallow Marsh" 59.92 40.90 radius=20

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

step "Go north from the manor to the Mirefin shore." when (quest 1177 is active and quest 1177 is not complete) or (quest 1204 is active and quest 1204 is not complete)
  label: shore
  goto "Dustwallow Marsh" 58.30 16.13 radius=20
  note: Kill Mirefin and Mudrock turtles together along the beach. Watch for runners.

step "Loot 12 Mirefin Heads from the murlocs along the beach." when quest 1177 is active and quest 1177 is not complete
  label: grouped_book1051
  goto "Dustwallow Marsh" 58.30 16.13 radius=20 optional
  complete 1177
  note: If [Mudrock Soup and Bugs] is active, loot nearby turtles for tongues too.

step "Loot 8 Forked Mudrock Tongues from Mudrock Spikeshells and Tortoises." when quest 1204 is active and quest 1204 is not complete
  label: do1204
  goto "Dustwallow Marsh" 59.3 10.0 radius=20 optional
  complete 1204
  note: Check the shallows east toward 62.38, 15.72. Avoid deep water.

step "SKIP [Stinky's Escape] on the solo route. It starts an escort." when quest 1222 is not active and quest 1222 is not completed
  label: book1049
  optional
  goto "Dustwallow Marsh" 46.88 17.52 radius=20 optional
  note: If you want the escort, accept it manually from Stinky Ignatz before advancing.

step "Follow Stinky until the escort succeeds." when quest 1222 is active and quest 1222 is not complete
  label: escortStinky
  complete 1222
  note: Stay beside him when he stops. Protect him from nearby mobs.

step "Stay east of Brackenwall as you head south past the guard post." when quest 1177 is active and quest 1177 is complete
  label: eastBypass
  goto "Dustwallow Marsh" 45.24 24.65 radius=20

step "Continue south before turning west toward Mudcrush." when quest 1177 is active and quest 1177 is complete
  label: southBypass
  goto "Dustwallow Marsh" 43.0 38.3 radius=20

step "TURN IN [Hungry!] to Mudcrush Durtfeet." when quest 1177 is active and quest 1177 is complete
  label: book1053
  goto "Dustwallow Marsh" 35.20 38.30 radius=20 optional
  turnin 1177

step "Follow the road south toward the deserter camp." when quest 1286 is active
  label: southRoad
  goto "Dustwallow Marsh" 35.8 46.5 radius=20

step "Speak to Balos Jacken and fight until he yields." when quest 1286 is active and quest 1286 is not complete
  label: do1286
  goto "Dustwallow Marsh" 36.09 54.31 radius=20 optional
  complete 1286
  note: Clear nearby deserters first. Speak to Balos again after he surrenders.

step "TURN IN [The Deserters] to Balos Jacken." when quest 1286 is active
  label: book1072
  goto "Dustwallow Marsh" 36.09 54.31 radius=20 optional
  turnin 1286
  note: If he is hostile, defeat him until he yields, then speak to him.

step "ACCEPT [The Deserters] from Balos Jacken." when (quest 1287 is not completed and quest 1287 is not active) and quest 1286 is completed
  label: book1073
  goto "Dustwallow Marsh" 36.1 54.3 radius=20 optional
  accept 1287

step "Approach the swamp oozes from the west." when game is forever and quest 98233 is active and quest 98233 is not complete
  label: oozeWest
  goto "Dustwallow Marsh" 48.83 53.64 radius=20
  note: Start looting isolated Corrosive Swamp Oozes here. Avoid packs.

step "Kill Corrosive Swamp Oozes until you loot Jameson's Training Sword." when game is forever and quest 98233 is active and quest 98233 is not complete
  label: do98233
  goto "Dustwallow Marsh" 53.47 53.00 radius=20 optional
  complete 98233
  note: These are level 38 to 40. If unsafe, keep the quest for Chapter 27.

step "Take the gap east and cross the bay toward Theramore." when game is forever and quest 98233 is active and quest 98233 is complete
  label: gap
  goto "Dustwallow Marsh" 55 51 radius=20

step "Follow the main road east to Sentry Point, then head into Theramore." when game is classic
  label: roadBack
  goto "Dustwallow Marsh" 59.92 40.90 radius=20

step "Follow the main road east to Sentry Point, then head into Theramore." when game is forever and (quest 98233 is not active or quest 98233 is not complete)
  label: roadBackF
  goto "Dustwallow Marsh" 59.92 40.90 radius=20

step "Return to Theramore. Use the Sentry Point road if you stayed inland."
  label: returnTown
  goto "Dustwallow Marsh" 65.60 45.40 radius=20
  note: SKIP [Nat Pagle, Angler Extreme] if you pass Nat. It requires Fishing.

step "TURN IN [Sword in the Slime] to Guard Jameson." when game is forever and quest 98233 is active and quest 98233 is complete
  label: give98233
  goto "Dustwallow Marsh" 65.60 45.40 radius=20 optional
  turnin 98233

step "ACCEPT [Sword in the Slime] from Guard Jameson." when game is forever and level >= 36 and quest 98233 is not active and quest 98233 is not completed
  label: swordLate
  goto "Dustwallow Marsh" 65.60 45.40 radius=20 optional
  accept 98233
  note: Keep the sword hunt for Chapter 27 if you just reached level 36.

step "TURN IN [Stinky's Escape] to Morgan Stern." when quest 1222 is active and quest 1222 is complete
  label: book1069
  goto "Dustwallow Marsh" 66.3 45.5 radius=20 optional
  turnin 1222

step "TURN IN [Mudrock Soup and Bugs] to Morgan Stern." when quest 1204 is active and quest 1204 is complete
  label: book1070
  goto "Dustwallow Marsh" 66.3 45.5 radius=20 optional
  turnin 1204

step "ACCEPT [... and Bugs] from Morgan Stern." when level >= 33 and quest 1258 is not active and quest 1258 is not completed and quest 1204 is completed
  label: book1071
  goto "Dustwallow Marsh" 66.3 45.5 radius=20 optional
  accept 1258
  note: Keep this for the Chapter 25 spider hunt. Turn it in here in Chapter 27.

step "TURN IN [The Deserters] to Captain Garran Vimes upstairs in the keep." when quest 1287 is active
  label: book1074
  goto "Dustwallow Marsh" 68.21 48.62 radius=20 optional
  turnin 1287
  note: If Vimes offers [Vimes's Report], accept it manually. Some versions end here.

step "TURN IN [Vimes's Report] to Lady Jaina Proudmoore atop the tower." when quest 1288 is active
  label: give1288
  goto "Dustwallow Marsh" 66.27 49.04 radius=20 optional
  turnin 1288

step "Go to the end of the Theramore pier for Chapter 23."
  label: pier22
  goto "Dustwallow Marsh" 71.7 56.7 radius=20
  note: Wait here for the Menethil boat. Keep your Theramore hearth.
]])
