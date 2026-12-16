ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1444 "Feralas"
  zone 1441 "Thousand Needles"
  item 5791 "Henrig Lonebrow's Journal"
  quest 98156 "Packaged Pristine Pelts"
  quest 98155 "Pristine Pesterhide Pelts"
  quest 1100 "Lonebrow's Journal"
  quest 1059 "Reclaiming the Charred Vale"
  quest 5762 "Hemet Nesingwary"
  quest 81570 "Jarl Needs a Blade"
  quest 1167 "The Tower of Althalaxx"
  quest 1143 "The Tower of Althalaxx"
  quest 981 "The Tower of Althalaxx"
  quest 1179 "The Brassbolts Brothers"
  quest 1178 "Goblin Sponsorship"
  quest 1176 "Load Lightening"
  quest 1175 "A Bump in the Road"
  quest 1111 "Wharfmaster Dizzywig"
  quest 1110 "Rocket Car Parts"
  quest 1106 "Martek the Exiled"
  quest 1105 "Hardened Shells"
  quest 1104 "Salt Flat Venom"
  quest 1039 "The Barrens Port"
  quest 1038 "Velinde's Effects"
  quest 1037 "Velinde Starsong"
  quest 1301 "James Hyal"
  quest 98230 "This Land Was Their Land"
  quest 98223 "Old Habits"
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
version: 15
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

step "From Auberdine follow the north coast road, then turn inland at the tower trail." when quest 1167 is active and zone is "Darkshore"
  label: spf17_north_tower
  waypoint "Darkshore" 36.32 45.52 radius=20
  waypoint "Darkshore" 36.7 45.52 radius=20
  waypoint "Darkshore" 37.85 43.8 radius=20
  waypoint "Darkshore" 37.98 43.61 radius=20
  waypoint "Darkshore" 37.98 43.42 radius=20
  waypoint "Darkshore" 38.23 43.8 radius=20
  waypoint "Darkshore" 38.87 42.84 radius=20
  waypoint "Darkshore" 38.87 42.08 radius=20
  waypoint "Darkshore" 39.12 41.7 radius=20
  waypoint "Darkshore" 39.89 41.7 radius=20
  waypoint "Darkshore" 41.16 40.94 radius=20
  waypoint "Darkshore" 41.41 40.55 radius=20
  waypoint "Darkshore" 41.67 40.55 radius=20
  waypoint "Darkshore" 41.67 40.36 radius=20
  waypoint "Darkshore" 42.43 39.22 radius=20
  waypoint "Darkshore" 42.94 39.03 radius=20
  waypoint "Darkshore" 43.19 38.65 radius=20
  waypoint "Darkshore" 43.58 38.45 radius=20
  waypoint "Darkshore" 46.25 36.55 radius=20
  waypoint "Darkshore" 46.88 36.74 radius=20
  waypoint "Darkshore" 47.52 35.78 radius=20
  waypoint "Darkshore" 47.65 34.64 radius=20
  waypoint "Darkshore" 47.77 34.45 radius=20
  waypoint "Darkshore" 48.41 31.2 radius=20
  waypoint "Darkshore" 50.06 28.72 radius=20
  waypoint "Darkshore" 51.21 27.77 radius=20
  waypoint "Darkshore" 51.34 27.77 radius=20
  waypoint "Darkshore" 51.46 27.96 radius=20
  waypoint "Darkshore" 52.23 27.19 radius=20
  waypoint "Darkshore" 53.12 25.86 radius=20
  waypoint "Darkshore" 53.75 25.86 radius=20
  goto "Darkshore" 54.77 25.1 radius=20

step "TURN IN [The Tower of Althalaxx] to Balthule Shadowstrike." when quest 1167 is active
  label: spf17_t1167
  goto "Darkshore" 54.97 24.89 radius=20 optional
  turnin 1167

step "ACCEPT [The Tower of Althalaxx] from Balthule Shadowstrike." when level >= 13 and quest 1167 is completed and quest 1143 is not active and quest 1143 is not completed
  label: spf17_a1143
  goto "Darkshore" 54.97 24.89 radius=20 optional
  accept 1143

step "Climb the tower and recover Athrikus Narassin’s head." when quest 1143 is active and quest 1143 is not complete
  label: spf17_narassin
  goto "Darkshore" 56.02 26.14 radius=20 optional
  complete 1143 objective=1
  note: Enter from Balthule’s trail. Clear one landing at a time, climb to the upper floor, then retrace the stairs.

step "TURN IN [The Tower of Althalaxx] to Balthule Shadowstrike." when quest 1143 is active and quest 1143 is complete
  label: spf17_t1143
  goto "Darkshore" 54.97 24.89 radius=20 optional
  turnin 1143

step "ACCEPT [The Tower of Althalaxx] from Balthule Shadowstrike." when level >= 13 and quest 1143 is completed and quest 981 is not active and quest 981 is not completed
  label: spf17_a981
  goto "Darkshore" 54.97 24.89 radius=20 optional
  accept 981

step "Follow the coast road south to the Auberdine flight master." when quest 981 is active and zone is "Darkshore"
  label: spf17_tower_back
  waypoint "Darkshore" 55.03 24.9 radius=20
  waypoint "Darkshore" 55.03 25.1 radius=20
  waypoint "Darkshore" 53.63 25.86 radius=20
  waypoint "Darkshore" 52.86 26.24 radius=20
  waypoint "Darkshore" 52.1 27.39 radius=20
  waypoint "Darkshore" 51.21 27.39 radius=20
  waypoint "Darkshore" 50.19 28.72 radius=20
  waypoint "Darkshore" 50.06 28.72 radius=20
  waypoint "Darkshore" 48.41 31.2 radius=20
  waypoint "Darkshore" 48.41 31.39 radius=20
  waypoint "Darkshore" 48.16 31.77 radius=20
  waypoint "Darkshore" 47.9 31.97 radius=20
  waypoint "Darkshore" 47.52 32.54 radius=20
  waypoint "Darkshore" 47.01 33.3 radius=20
  waypoint "Darkshore" 46.88 33.3 radius=20
  waypoint "Darkshore" 45.99 34.83 radius=20
  waypoint "Darkshore" 45.1 35.4 radius=20
  waypoint "Darkshore" 44.97 35.21 radius=20
  waypoint "Darkshore" 43.96 35.59 radius=20
  waypoint "Darkshore" 43.32 36.93 radius=20
  waypoint "Darkshore" 43.19 37.5 radius=20
  waypoint "Darkshore" 43.07 37.69 radius=20
  waypoint "Darkshore" 42.94 37.69 radius=20
  waypoint "Darkshore" 42.43 38.45 radius=20
  waypoint "Darkshore" 42.3 39.41 radius=20
  waypoint "Darkshore" 41.67 40.36 radius=20
  waypoint "Darkshore" 41.67 40.55 radius=20
  waypoint "Darkshore" 41.41 40.55 radius=20
  waypoint "Darkshore" 41.16 40.94 radius=20
  waypoint "Darkshore" 39.63 41.7 radius=20
  waypoint "Darkshore" 39.12 41.7 radius=20
  waypoint "Darkshore" 38.87 42.08 radius=20
  waypoint "Darkshore" 38.87 42.65 radius=20
  waypoint "Darkshore" 38.36 43.61 radius=20
  waypoint "Darkshore" 38.23 43.8 radius=20
  waypoint "Darkshore" 38.1 43.61 radius=20
  waypoint "Darkshore" 37.72 44.18 radius=20
  waypoint "Darkshore" 36.7 45.52 radius=20
  goto "Darkshore" 36.45 45.52 radius=20

step "Fly to Astranaar."
  label: spf17_tower_ash
  requires: spf17_tower_back
  fly "Astranaar" when zone is not "Ashenvale"
  enter "Ashenvale"

step "Ride northwest from Astranaar to Maestra’s Post." when quest 981 is active and zone is "Ashenvale"
  label: spf17_delgren_road
  waypoint "Ashenvale" 34.47 47.97 radius=20
  waypoint "Ashenvale" 31.58 46.67 radius=20
  waypoint "Ashenvale" 27.67 47.32 radius=20
  waypoint "Ashenvale" 27.24 46.88 radius=20
  waypoint "Ashenvale" 26.95 46.45 radius=20
  waypoint "Ashenvale" 26.81 45.58 radius=20
  waypoint "Ashenvale" 26.95 42.11 radius=20
  waypoint "Ashenvale" 27.24 41.68 radius=20
  waypoint "Ashenvale" 27.24 40.38 radius=20
  waypoint "Ashenvale" 26.81 39.73 radius=20
  waypoint "Ashenvale" 26.81 39.51 radius=20
  goto "Ashenvale" 26.37 38.86 radius=20

step "TURN IN [The Tower of Althalaxx] to Delgren the Purifier." when quest 981 is active
  label: spf17_t981
  goto "Ashenvale" 26.2 38.7 radius=20 optional
  turnin 981

step "Return down the same road to Daelyshia in Astranaar." when zone is "Ashenvale" and quest 981 is completed
  label: spf17_delgren_fp
  requires: spf17_tower_back
  goto "Ashenvale" 34.4 48.0 radius=20

step "Fly to Auberdine."
  label: spf17_delgren_auber
  requires: spf17_delgren_fp
  fly "Auberdine" when zone is not "Darkshore"
  enter "Darkshore"

step "TURN IN [Bloom of the Heavens] to Thundris Windweaver." when game is forever and quest 98209 is active
  label: give98209
  goto "Darkshore" 37.39 40.13 radius=20 optional
  turnin 98209

step "Take the northern Auberdine pier for Rut’theran Village." when zone is "Darkshore" and (quest 1037 is active or quest 1038 is active or quest 1038 is completed and quest 1039 is not active and quest 1039 is not completed or quest 1037 is completed and quest 1038 is not active and quest 1038 is not completed)
  label: spf16_vel_pier
  goto "Darkshore" 33.3 39.8 radius=20

step "Ride the boat to Rut’theran Village and disembark."
  label: spf16_vel_boat
  requires: spf16_vel_pier
  enter "Teldrassil"

step "Follow the path up to the glowing portal."
  label: spf16_vel_portal
  requires: spf16_vel_pier
  goto "Teldrassil" 55.9 89.6 radius=20

step "Step through the portal into Darnassus."
  label: spf16_vel_city
  requires: spf16_vel_pier
  enter "Darnassus"

step "TURN IN [Velinde Starsong] to Thyn'tel Bladeweaver." when quest 1037 is active
  label: spf16_t1037
  goto "Darnassus" 61.78 39.15 radius=20 optional
  turnin 1037

step "ACCEPT [Velinde's Effects] from Thyn'tel Bladeweaver." when level >= 25 and quest 1037 is completed and quest 1038 is not active and quest 1038 is not completed
  label: spf16_a1038
  goto "Darnassus" 61.78 39.15 radius=20 optional
  accept 1038

step "TURN IN [Reception from Tyrande] to Tyrande Whisperwind." when quest 3843 is not active and quest 1081 is active and (zone is "Darnassus")
  label: spf16_early_book1423c
  goto "Darnassus" 39.1 81.6 radius=20 optional
  turnin 1081

step "Open Velinde’s Locker in the southern building and take her journal." when quest 1038 is active and quest 1038 is not complete
  label: spf16_locker
  goto "Darnassus" 62.3 83.29 radius=20 optional
  complete 1038 objective=1
  > Loot Velinde’s Journal. Use the key Thyn’tel gave you.

step "TURN IN [Velinde's Effects] to Thyn'tel Bladeweaver." when quest 1038 is active and quest 1038 is complete
  label: spf16_t1038
  goto "Darnassus" 61.78 39.15 radius=20 optional
  turnin 1038

step "ACCEPT [The Barrens Port] from Thyn'tel Bladeweaver." when level >= 25 and quest 1038 is completed and quest 1039 is not active and quest 1039 is not completed
  label: spf16_a1039
  goto "Darnassus" 61.78 39.15 radius=20 optional
  accept 1039

step "Return to the glowing portal west of the bank."
  label: spf16_vel_out
  requires: spf16_vel_pier
  goto "Darnassus" 30 41 radius=20

step "Step through the portal to Rut’theran Village."
  label: spf16_vel_village
  requires: spf16_vel_pier
  enter "Teldrassil"

step "Follow the path to Vesprystus at the flight point."
  label: spf16_vel_fp
  requires: spf16_vel_pier
  goto "Teldrassil" 58.4 94.0 radius=20

step "Fly to Auberdine."
  label: spf16_vel_back
  requires: spf16_vel_pier
  fly "Auberdine" when zone is not "Darkshore"
  enter "Darkshore"

step "Follow the long pier to the south landing for Menethil."
  label: book1035
  goto "Darkshore" 32.3 44.1 radius=20

step "BOAT Ride to Menethil Harbor. Get off at the first Wetlands stop."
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

step "TURN IN [Old Habits] to Captain Stoutfist." when game is forever and zone is "Wetlands" and quest 98223 is active
  label: a22_spellbook_return
  goto "Wetlands" 9.86 57.49 radius=20 optional
  turnin 98223

step "ACCEPT [This Land Was Their Land] from Captain Stoutfist." when (game is forever and quest 98230 is not completed and quest 98230 is not active) and quest 474 is completed
  label: a22_howin_pick
  goto "Wetlands" 9.9 57.5 radius=20 optional
  accept 98230
  note: Delivery to Howin Kindfeather at the camp north of the Dragonmaw catapults. You pass him after Nek'rosh's Gambit.

step "Follow the east road from Menethil to the crossroads." when game is forever and zone is "Wetlands" and quest 98230 is active
  label: a22_wet_road
  goto "Wetlands" 49.4 42.1 radius=20

step "TURN IN [This Land Was Their Land] to Howin Kindfeather." when game is forever and zone is "Wetlands" and quest 98230 is active and quest 98230 is active
  label: a22_howin_return
  goto "Wetlands" 49.36 42.13 radius=20 optional
  turnin 98230

step "Return along the west road to Menethil Harbor."
  label: a22_menethil_back
  requires: a22_wet_road
  goto "Wetlands" 10.3 55.9 radius=20

step "ACCEPT [Fiora Longears] from Red Jack Flint in the inn." when level >= 18 and quest 1132 is not active and quest 1132 is not completed
  label: get1132
  goto "Wetlands" 9.96 57.95 radius=20 optional
  accept 1132

step "TURN IN [James Hyal] to Vincent Hyal." when quest 1301 is active
  label: spf15_vincent
  goto "Wetlands" 10.79 60.39 radius=20 optional
  turnin 1301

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
  note: Keep all three for Jarl; buying them now avoids a return from Swamplight Manor.

step "Set your hearthstone with Innkeeper Janene."
  label: book1039
  goto "Dustwallow Marsh" 66.6 45.2 radius=20 optional
  hearth set="Theramore Isle"
  note: SKIP [Triage] here. It requires First Aid.

step "TURN IN [Fiora Longears] to Fiora Longears in the inn." when quest 1132 is active
  label: give1132
  goto "Dustwallow Marsh" 66.46 45.15 radius=20 optional
  turnin 1132
  note: SKIP [Journey to Astranaar] here; it is a low-level delivery back to Ashenvale. Pick up Highperch Venom for the planned canyon circuit below.

step "TURN IN [Highperch Venom] to Fiora Longears." when quest 1135 is active and quest 1135 is complete
  label: give1135
  goto "Dustwallow Marsh" 66.46 45.15 radius=20 optional
  turnin 1135

step "ACCEPT [Highperch Venom] from Fiora Longears." when level >= 30 and quest 1111 is not active and quest 1111 is not completed and quest 1135 is not active and quest 1135 is not completed
  label: cp11_1135_pickup
  goto "Dustwallow Marsh" 66.46 45.15 radius=20 optional
  accept 1135
  note: Collect venom on the western Thousand Needles circuit, then return here after the salt flats.

step "TURN IN [Morgan Stern] to Morgan Stern." when quest 1260 is active
  label: give1260
  goto "Dustwallow Marsh" 66.3 45.5 radius=20 optional
  turnin 1260

step "ACCEPT [Mudrock Soup and Bugs] from Morgan Stern." when level >= 33 and quest 1260 is completed and quest 1204 is not active and quest 1204 is not completed
  label: book1043
  goto "Dustwallow Marsh" 66.3 45.5 radius=20 optional
  accept 1204
  note: This first pickup follows the Stormwind introduction. Forever also has a later direct pickup after the morning circuit; the introduction is listed as an optional lead-in.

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

step "Hearth to Theramore Isle." when zone is "Dustwallow Marsh" and (level < 30 or quest 1111 is active or quest 1111 is completed)
  label: hearthTher
  goto "Dustwallow Marsh" 66.6 45.2 radius=20
  note: If unavailable, skip this hearth step and follow the road east through Sentry Point. This step completes when you arrive, whether you hearth or travel.

step "Take the western road from the burned inn toward the Great Lift." when zone is "Dustwallow Marsh" and level >= 30 and quest 1111 is not active and quest 1111 is not completed
  label: spf16_early_flats
  goto "Dustwallow Marsh" 29.72 47.66 radius=20
  note: Continue west across the border. Keep clear of Horde settlements on the Gold Road.

step "Follow the west road into the Barrens."
  label: spf16_early_border
  requires: spf16_early_flats
  enter "The Barrens"

step "Take the Gold Road south and ride the Great Lift down."
  label: spf16_early_lift
  requires: spf16_early_flats
  enter "Thousand Needles"
  note: Approach the Alliance-accessible lift from the road. Wait for the platform to stop, then walk onto the canyon floor.

step "Check the fallen dwarf near the Great Lift for Henrig Lonebrow's Journal." when level >= 29 and quest 1100 is not active and quest 1100 is not completed and item 5791 < 1
  label: cp11_journal_item
  requires: spf16_early_flats
  optional
  goto "Thousand Needles" 31.3 28.1 radius=20 optional
  collect 5791 count=1
  note: The journal is a solo delivery despite its elite tag. Other spawn points may exist; if the item cannot be looted, do not wait or fight elite mobs.

step "Read Henrig Lonebrow's Journal to accept [Lonebrow's Journal]." when level >= 29 and item 5791 >= 1 and quest 1100 is not active and quest 1100 is not completed
  label: cp11_journal_accept
  requires: spf16_early_flats
  accept 1100
  note: Right-click the journal in your bags to start the delivery.

step "Follow the canyon west toward Highperch." when zone is "Thousand Needles"
  label: cp11_highperch_approach
  requires: spf16_early_flats
  goto "Thousand Needles" 19 22 radius=20
  note: Use the canyon road. Avoid Horde camps and stay below the mesas.

step "Collect 10 Highperch Venom Sacs from wyverns." when quest 1135 is active and quest 1135 is not complete
  label: cp11_1135_collect
  requires: spf16_early_flats
  goto "Thousand Needles" 12.7 37.5 radius=20 optional
  complete 1135
  note: Follow the paths into Highperch. Hunt ordinary wyverns and consorts; avoid dangerous drops and unnecessary elites.

step "Follow the western road to Thalanaar on the Feralas border."
  label: cp11_thalanaar
  requires: spf16_early_flats
  goto "Feralas" 89.5 45.86 radius=20
  note: Return north to the canyon road from Highperch before heading west to the Alliance outpost.

step "TURN IN [Reclaiming the Charred Vale] to Falfindel Waywarder." when quest 1059 is active
  label: cp11_1059_turnin
  requires: spf16_early_flats
  goto "Feralas" 89.64 46.57 radius=20 optional
  turnin 1059

step "TURN IN [Lonebrow's Journal] to Falfindel Waywarder." when quest 1100 is active
  label: cp11_book1355
  requires: spf16_early_flats
  goto "Feralas" 89.64 46.57 radius=20 optional
  turnin 1100
  note: SKIP [The Crone of the Kraul]. Dungeon follow-up.

step "Learn the Thalanaar flight path from Thyssiana." when taxi "Thalanaar" is not known
  label: cp11_book1354
  requires: spf16_early_flats
  goto "Feralas" 89.5 45.86 radius=20 optional
  taxi "Thalanaar"

step "ACCEPT [Pristine Pesterhide Pelts] from Kristy Grant." when game is forever and quest 98155 is not active and quest 98155 is not completed and level >= 24
  label: cp11_pelts
  requires: spf16_early_flats
  goto "Feralas" 89.33 46.21 radius=20 optional
  accept 98155
  note: Hunt just east of the outpost. Only Pesterhide Snarlers drop the pelts.

step "Hunt Pesterhide Snarlers in western Thousand Needles." when game is forever and quest 98155 is active and quest 98155 is not complete
  label: cp11_snarlers
  requires: spf16_early_flats
  goto "Thousand Needles" 12.16 16 radius=20 optional
  complete 98155
  > Loot 5 Pristine Pesterhide Pelts.
  note: Sweep between 10.1, 15.7 and 17.7, 19.9. Ignore ordinary Pesterhide Hyenas.

step "TURN IN [Pristine Pesterhide Pelts] to Kristy Grant." when game is forever and quest 98155 is active and quest 98155 is complete
  label: cp11_pelts_end
  requires: spf16_early_flats
  goto "Feralas" 89.33 46.21 radius=20 optional
  turnin 98155

step "ACCEPT [Packaged Pristine Pelts] from Kristy Grant." when (game is forever and quest 98156 is not active and quest 98156 is not completed and quest 98155 is completed) and level >= 24
  label: cp11_package
  requires: spf16_early_flats
  goto "Feralas" 89.33 46.21 radius=20 optional
  accept 98156
  note: Carry this to Kimberly Grant at 37.8, 64.8 on your next Stormwind visit. The Chapter 36 harbor visit has a return step.

step "Return east along the canyon road into Thousand Needles." when zone is "Feralas"
  label: cp11_thalanaar_exit
  requires: spf16_early_flats
  enter "Thousand Needles"
  note: Rejoin the eastbound canyon route below Freewind Post.

step "Follow the canyon floor east below the mesas." when zone is "Thousand Needles"
  label: spf16_early_a27_floor
  requires: spf16_early_flats
  goto "Thousand Needles" 46.3 40.9 radius=20

step "Follow the canyon road into the salt flats." when zone is "Thousand Needles"
  label: spf16_early_a27_flats_mouth
  requires: spf16_early_flats
  goto "Thousand Needles" 67 63 radius=20

step "Follow the canyon road east to Mirage Raceway."
  label: spf16_early_spf27_flats_arrive
  requires: spf16_early_flats
  goto "Thousand Needles" 77.79 77.27 radius=20
  note: Stay on the canyon floor below Freewind Post. The gnomes and goblins on the flats are neutral.

step "ACCEPT [Hemet Nesingwary] from Kravel Koalbeard if offered." when quest 5762 is not active and quest 5762 is not completed
  label: cp62_5762_accept
  requires: spf16_early_flats
  optional
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  accept 5762
  note: Carry Kravel's Crate to the next scheduled hunters' camp visit. Do not make a separate trip.

step "ACCEPT [Rocket Car Parts] from Kravel Koalbeard." when level >= 28 and quest 1110 is not active and quest 1110 is not completed
  label: spf16_early_a27_q1110
  requires: spf16_early_flats
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  accept 1110

step "ACCEPT [Salt Flat Venom] from Fizzle Brassbolts." when level >= 28 and quest 1104 is not active and quest 1104 is not completed
  label: spf16_early_a27_q1104
  requires: spf16_early_flats
  goto "Thousand Needles" 78.06 77.12 radius=20 optional
  accept 1104

step "TURN IN [The Brassbolts Brothers] to Wizzle Brassbolts." when quest 1179 is active
  label: spf16_early_spf15_wizzle
  requires: spf16_early_flats
  goto "Thousand Needles" 78.14 77.12 radius=20 optional
  turnin 1179

step "ACCEPT [Hardened Shells] from Wizzle Brassbolts." when level >= 28 and quest 1105 is not active and quest 1105 is not completed
  label: spf16_early_a27_q1105
  requires: spf16_early_flats
  goto "Thousand Needles" 78.14 77.12 radius=20 optional
  accept 1105

step "ACCEPT [Load Lightening] from Pozzik." when level >= 29 and quest 1176 is not active and quest 1176 is not completed
  label: spf16_early_a27_q1176
  requires: spf16_early_flats
  goto "Thousand Needles" 80.19 75.88 radius=20 optional
  accept 1176
  note: Finish the surrounding raceway quests in this visit.

step "ACCEPT [A Bump in the Road] from Trackmaster Zherin." when level >= 28 and quest 1175 is not active and quest 1175 is not completed
  label: cp126_flats_basilisks
  requires: spf16_early_flats
  goto "Thousand Needles" 81.63 77.94 radius=20 optional
  accept 1175

step "Sweep the northern flats for rubble, scorpids, vultures, tortoises and basilisks." when (quest 1110 is active and quest 1110 is not complete) or (quest 1175 is active and quest 1175 is not complete) or (quest 1104 is active and quest 1104 is not complete) or (quest 1105 is active and quest 1105 is not complete) or (quest 1176 is active and quest 1176 is not complete)
  label: spf16_early_a27_flats_north
  requires: spf16_early_flats
  goto "Thousand Needles" 71.67 62.2 radius=20 optional when quest 1110 is active
  complete 1110 objective=1 when quest 1110 is active
  > Gather 30 Rocket Car Parts from the loose rubble.
  goto "Thousand Needles" 74.18 60.72 radius=20 optional when quest 1175 is active
  complete 1175 objective=1 when quest 1175 is active
  > Defeat 10 Saltstone Basilisks.
  goto "Thousand Needles" 76.63 59.43 radius=20 optional when quest 1104 is active
  complete 1104 objective=1 when quest 1104 is active
  > Loot 6 Salty Scorpid Venom from scorpids.
  goto "Thousand Needles" 81.3 57.84 radius=20 optional when quest 1105 is active
  complete 1105 objective=1 when quest 1105 is active
  > Loot 9 Hardened Tortoise Shells from Sparkleshells.
  goto "Thousand Needles" 78.06 63.35 radius=20 optional when quest 1176 is active
  complete 1176 objective=1 when quest 1176 is active
  > Loot 10 Hollow Vulture Bones from the scavengers.

step "Finish the Saltstone packs south of the track." when (quest 1175 is active and quest 1175 is not complete)
  label: spf16_early_a27_flats_south
  requires: spf16_early_flats
  goto "Thousand Needles" 78 87.29 radius=20 optional when quest 1175 is active
  complete 1175 objective=2 when quest 1175 is active
  > Defeat 10 Saltstone Crystalhides.
  goto "Thousand Needles" 78.42 87.31 radius=20 optional when quest 1175 is active
  complete 1175 objective=3 when quest 1175 is active
  > Defeat 6 Saltstone Gazers.

step "TURN IN [A Bump in the Road] to Trackmaster Zherin." when quest 1175 is complete and quest 1175 is active
  label: spf16_early_a27_q1175_back
  requires: spf16_early_flats
  goto "Thousand Needles" 81.63 77.94 radius=20 optional
  turnin 1175

step "TURN IN [Load Lightening] to Pozzik." when quest 1176 is complete and quest 1176 is active
  label: spf16_early_a27_q1176_back
  requires: spf16_early_flats
  goto "Thousand Needles" 80.19 75.88 radius=20 optional
  turnin 1176

step "ACCEPT [Goblin Sponsorship] from Pozzik." when quest 1176 is completed and quest 1178 is not active and quest 1178 is not completed
  label: spf16_early_a27_gazlowe
  requires: spf16_early_flats
  goto "Thousand Needles" 80.19 75.88 radius=20 optional
  accept 1178

step "TURN IN [Hardened Shells] to Wizzle Brassbolts." when quest 1105 is complete and quest 1105 is active
  label: spf16_early_a27_q1105_back
  requires: spf16_early_flats
  goto "Thousand Needles" 78.14 77.12 radius=20 optional
  turnin 1105
  note: SKIP [Encrusted Tail Fins] if Wizzle offers it. It is a group quest at the Vile Reef.

step "TURN IN [Salt Flat Venom] to Fizzle Brassbolts." when quest 1104 is complete and quest 1104 is active
  label: spf16_early_a27_q1104_back
  requires: spf16_early_flats
  goto "Thousand Needles" 78.06 77.12 radius=20 optional
  turnin 1104

step "ACCEPT [Martek the Exiled] from Fizzle Brassbolts." when quest 1104 is completed and quest 1105 is completed and quest 1106 is not active and quest 1106 is not completed
  label: spf16_early_a27_martek
  requires: spf16_early_flats
  goto "Thousand Needles" 78.06 77.12 radius=20 optional
  accept 1106

step "TURN IN [Rocket Car Parts] to Kravel Koalbeard." when quest 1110 is complete and quest 1110 is active
  label: spf16_early_a27_q1110_back
  requires: spf16_early_flats
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  turnin 1110

step "ACCEPT [Wharfmaster Dizzywig] from Kravel Koalbeard." when level >= 30 and quest 1111 is not active and quest 1111 is not completed
  label: spf16_early_a27_q1111
  requires: spf16_early_flats
  goto "Thousand Needles" 77.79 77.28 radius=20 optional
  accept 1111

step "Leave the flats by the southern road to Gadgetzan." when zone is "Thousand Needles"
  label: spf16_early_a27_tanaris_pass
  requires: spf16_early_flats
  goto "Thousand Needles" 74.2 93.6 radius=20

step "Follow the road into Gadgetzan."
  label: spf16_early_book1302
  requires: spf16_early_flats
  goto "Tanaris" 52.0 28.0 radius=20
  note: Cross the pass and continue south into Gadgetzan.

step "TAKE FP Bera Stonehammer, Gadgetzan (51.0, 29.3)."
  label: spf16_early_book1303
  requires: spf16_early_flats
  goto "Tanaris" 51.0 29.3 radius=20 optional
  taxi "Gadgetzan"

step "Fly back to Theramore from Bera Stonehammer."
  label: spf16_early_return
  requires: spf16_early_flats
  fly "Theramore" when zone is not "Dustwallow Marsh"
  enter "Dustwallow Marsh"

step "Return to the Theramore inn."
  label: townReturn
  goto "Dustwallow Marsh" 66.6 45.2 radius=20

step "ACCEPT [Mudrock Soup and Bugs] from Morgan Stern." when game is forever and zone is "Dustwallow Marsh" and level >= 33 and quest 1204 is not active and quest 1204 is not completed and quest 1258 is not active and quest 1258 is not completed and quest 1260 is completed
  label: cp147_mudrock_retry
  goto "Dustwallow Marsh" 66.34 45.47 radius=20 optional
  accept 1204
  note: Pick up on this return to Theramore before the north-coast turtle hunt. Needs [Morgan Stern] turned in first (Forever quest data lists it as the prerequisite). This catches the case where you arrived below level 33 the first time.

step "TURN IN [Highperch Venom] to Fiora Longears." when quest 1135 is active and quest 1135 is complete
  label: cp11_1135_return
  goto "Dustwallow Marsh" 66.46 45.15 radius=20 optional
  turnin 1135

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

step "Go north from the manor to the Mirefin shore." when (quest 1177 is active and quest 1177 is not complete) or (quest 1204 is active and quest 1204 is not complete)
  label: shore
  goto "Dustwallow Marsh" 58.30 16.13 radius=20
  note: Kill Mirefin and Mudrock turtles together along the beach. Watch for runners.

step "Complete the Mirefin and Mudrock collections along the north coast." when (quest 1177 is active and quest 1177 is not complete) or (quest 1204 is active and quest 1204 is not complete)
  label: grouped_book1051
  goto "Dustwallow Marsh" 58.30 16.13 radius=20 optional
  > Collect 12 Mirefin Heads from murlocs. when quest 1177 is active
  complete 1177 when quest 1177 is active
  > Collect 8 Forked Mudrock Tongues from Spikeshells and Tortoises. when quest 1204 is active
  goto "Dustwallow Marsh" 59.3 10.0 radius=20 optional when quest 1204 is active and quest 1204 is not complete
  complete 1204 when quest 1204 is active
  note: Check the shallows east toward 62.38, 15.72. Avoid deep water and murloc runners.

step "TURN IN [Jarl Needs Eyes] to Swamp Eye Jarl." when quest 1206 is active and quest 1206 is complete
  label: book1052b
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  turnin 1206
  note: SKIP [Jarl Needs a Blade] unless you already carry the Moonsteel Broadsword he requests. It is a blacksmithing delivery. SKIP [Stinky's Escape] if offered nearby; optional escort with ambush risk.

step "ACCEPT [Jarl Needs a Blade] from Swamp Eye Jarl." when quest 1203 is not active and quest 1203 is not completed and quest 1206 is completed and item 3853 >= 1
  label: get1203
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  accept 1203

step "TURN IN [Jarl Needs a Blade] to Swamp Eye Jarl." when quest 1203 is active and quest 1203 is complete
  label: give1203
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  turnin 1203

step "If Jarl offers [Jarl Needs a Blade] for your Moonsteel Broadsword, accept it." when game is forever and quest 1206 is completed and quest 81570 is not active and quest 81570 is not completed and item 217281 >= 1 and quest 1203 is not completed
  label: spf17_jarl_variant
  complete-with: next
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  accept 81570

step "TURN IN [Jarl Needs a Blade] to Swamp Eye Jarl." when game is forever and quest 81570 is active and quest 81570 is complete
  label: spf17_jarl_give
  goto "Dustwallow Marsh" 55.44 26.27 radius=20 optional
  turnin 81570

step "Follow Stinky until the escort succeeds." when quest 1222 is active and quest 1222 is not complete
  label: escortStinky
  optional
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

step "TURN IN [The Deserters] to Balos Jacken." when quest 1286 is active and quest 1286 is complete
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
  note: Some versions end here. The follow-up is offered only when the game reports it available.

step "ACCEPT [Vimes's Report] from Captain Garran Vimes if available." when level >= 30 and quest 1287 is completed and quest 1288 is available and quest 1288 is not active and quest 1288 is not completed
  label: cp11_vimes_report
  goto "Dustwallow Marsh" 68.21 48.62 radius=20 optional
  accept 1288

step "TURN IN [Vimes's Report] to Lady Jaina Proudmoore atop the tower." when quest 1288 is active
  label: give1288
  goto "Dustwallow Marsh" 66.27 49.04 radius=20 optional
  turnin 1288

step "Go to the end of the Theramore pier for Chapter 23."
  label: pier22
  goto "Dustwallow Marsh" 71.7 56.7 radius=20
  note: Wait here for the Menethil boat. Keep your Theramore hearth.
]])
