ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 79976 "This Must Be The Place"
  item 211527 "Cozy Sleeping Bag"
  quest 335 "A Noble Brew"
  quest 336 "A Noble Brew"
  item 2779 "Tear of Tilloa"
  item 2784 "Musquash Root"
  quest 690 "Malin's Request"
  quest 1167 "The Tower of Althalaxx"
  quest 1095 "Further Instructions"
  quest 1094 "Further Instructions"
  quest 1078 "Retrieval for Mauren"
  quest 1037 "Velinde Starsong"
  quest 98423 "The Treaty of Understanding"
  quest 1301 "James Hyal"
  quest 1179 "The Brassbolts Brothers"
  quest 98824 "Prehistoric Prism"
  quest 6141 "Brother Anton"
  quest 97220 "Philmor's Favor"
  quest 325 "Armed and Ready"
  quest 7802 "A Donation of Wool"
  quest 7791 "A Donation of Wool"
  item 5475 "Wooden Key"
  quest 7803 "A Donation of Silk"
  quest 322 "Blessed Arm"
  quest 4581 "Kayneth Stillwind"
  quest 1011 "Forsaken Diseases"
  quest 1021 "Vile Satyr! Dryads in Danger!"
  quest 1031 "The Branch of Cenarius"
  quest 1140 "The Tower of Althalaxx"
  quest 1027 "Raene's Cleansing"
  quest 1028 "Raene's Cleansing"
  quest 1055 "Raene's Cleansing"
  quest 1029 "Raene's Cleansing"
  quest 1030 "Raene's Cleansing"
  quest 1045 "Raene's Cleansing"
  quest 1046 "Raene's Cleansing"
  item 5461 "Branch of Cenarius"
  item 5440 "Bottle of Disease"
  item 5519 "Iron Pommel"
  item 5462 "Dartol's Rod of Transformation"
  quest 98209 "Bloom of the Heavens"
  quest 1026 "Raene's Cleansing"
  quest 689 "A King's Tribute"
  quest 686 "A King's Tribute"
  quest 683 "Sara Balloo's Plea"
  zone 1440 "Ashenvale"
  zone 1439 "Darkshore"
  zone 1424 "Hillsbrad Foothills"
  zone 1455 "Ironforge"
  zone 1453 "Stormwind City"
  zone 1437 "Wetlands"
  quest 293 "Cleansing the Eye"
  quest 514 "Letter to Stormpike"
  quest 525 "Further Mysteries"
  quest 563 "Reassignment"
  quest 637 "Sully Balloo's Letter"
  quest 1022 "The Howling Vale"
  quest 1035 "Fallen Sky Lake"
  quest 1453 "Reclaimers' Business in Desolace"
  quest 1260 "Morgan Stern"
  quest 7793 "A Donation of Silk"
  quest 86757 "Slowing the Orc Advance"
  quest 97926 "Making Do"
  quest 98027 "Gleaming Crescent Necklace"
  quest 98417 "Vengeful Trail"
  quest 98418 "Shared Fury"

guide a-20-ashenvale
title: Chapter 20: City Errands & Ashenvale, Visit 2 (31-33)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 31-33
version: 13
next: a-21-stonetalon-desolace

step "USE the Cozy Sleeping Bag if the Well Rested XP bonus has expired." when game is forever and quest 79976 is completed and item 211527 >= 1
  label: cp150_southshore_refresh
  optional
  use 211527
  note: Only on safe outdoor ground. Dismount and remain on the bag for three minutes for the full bonus. Skip if the bonus is still active or the item is on cooldown. Repeat when expired at safe stops.

step "FLY Southshore  to  Ironforge (Hillsbrad Foothills 49.3, 52.3)."
  label: book0936
  goto "Hillsbrad Foothills" 49.3 52.3 radius=20 optional
  fly "Ironforge"

step "TURN IN [Letter to Stormpike] to Prospector Stormpike." when quest 514 is active
  label: book0937
  goto "Ironforge" 74.6 11.7 radius=20 optional
  turnin 514

step "ACCEPT [Further Mysteries] from Prospector Stormpike. Carry back to Magistrate Maleb in Southshore (Chapter 23)." when (quest 525 is not completed and quest 525 is not active) and quest 514 is completed
  label: book0939
  goto "Ironforge" 74.6 11.7 radius=20 optional
  accept 525

step "TURN IN [Prehistoric Prism] to High Explorer Magellas." when game is forever and quest 98824 is complete and quest 98824 is active
  label: spf15_prism_magellas
  goto "Ironforge" 69.93 18.53 radius=20 optional
  turnin 98824
  note: Enter the Hall of Explorers at the northeast side of Ironforge.

step "ACCEPT [Reclaimers' Business in Desolace] from Roetten Stonehammer. Carry to Kreldig Ungor at Nijel's Point (Desolace)." when level >= 30 and quest 1453 is not completed and quest 1453 is not active
  label: book0940
  goto "Ironforge" 69.9 21.3 radius=20 optional
  accept 1453

step "ACCEPT [A Donation of Wool] from Mistina Steelshield." when level >= 12 and zone is "Ironforge" and item 2592 >= 60 and quest 7802 is not active and quest 7802 is not completed
  label: local_cloth_7802accept
  optional
  goto "Ironforge" 43.25 31.61 radius=20 optional
  accept 7802

step "TURN IN [A Donation of Wool] to Mistina Steelshield." when level >= 12 and zone is "Ironforge" and item 2592 >= 60 and quest 7802 is active
  label: local_cloth_7802turnin
  optional
  goto "Ironforge" 43.25 31.61 radius=20 optional
  turnin 7802

step "ACCEPT [A Donation of Silk] from Mistina Steelshield." when level >= 26 and item 4306 >= 60 and quest 7803 is not active and quest 7803 is not completed
  label: book0942
  optional
  goto "Ironforge" 43.2 31.6 radius=20 optional
  accept 7803

step "TURN IN [A Donation of Silk] to Mistina Steelshield." when level >= 26 and item 4306 >= 60 and quest 7803 is active
  label: book0943
  optional
  goto "Ironforge" 43.2 31.6 radius=20 optional
  turnin 7803

step "TURN IN [Sully Balloo's Letter] to Sara Balloo." when quest 637 is active
  label: book0938
  goto "Ironforge" 63.5 67.3 radius=20 optional
  turnin 637

step "ACCEPT [Sara Balloo's Plea] from Sara Balloo." when (quest 683 is not completed and quest 683 is not active) and quest 637 is completed
  label: book0938a
  goto "Ironforge" 63.5 67.3 radius=20 optional
  accept 683

step "TURN IN [Sara Balloo's Plea] to King Magni Bronzebeard in the High Seat." when quest 683 is active
  label: book0938b
  goto "Ironforge" 39.1 56.0 radius=20 optional
  turnin 683

step "ACCEPT [A King's Tribute] from King Magni Bronzebeard." when (quest 686 is not completed and quest 686 is not active) and quest 683 is completed
  label: book0938c
  goto "Ironforge" 39.1 56.0 radius=20 optional
  accept 686

step "Use the Treaty of Understanding from the vault to start its delivery." when game is forever and level >= 9 and item 281030 >= 1 and quest 98423 is not active and quest 98423 is not completed
  label: spf15_treaty_use
  use 281030
  accept 98423
  note: This applies if you brought a treaty from the Hall of Thanes.

step "TURN IN [The Treaty of Understanding] to King Magni Bronzebeard." when game is forever and quest 98423 is active
  label: spf15_treaty_magni
  goto "Ironforge" 39.1 56.0 radius=20 optional
  turnin 98423

step "TURN IN [A King's Tribute] to Grand Mason Marblesten." when quest 686 is active
  label: book0938d
  goto "Ironforge" 38 87 radius=20 optional
  turnin 686

step "ACCEPT [A King's Tribute] from Grand Mason Marblesten. Hold for the next Hillsbrad visit." when (quest 689 is not completed and quest 689 is not active) and quest 686 is completed
  label: book0938e
  goto "Ironforge" 38 87 radius=20 optional
  note: Collect five Alterac Granite from the yeti cave near Southshore on the Chapter 23 return; deliver to Marblesten the next time in Ironforge, then return to Magni.
  accept 689

step "ACCEPT [The Brassbolts Brothers] from Pilot Longbeard." when level >= 28 and quest 1179 is not active and quest 1179 is not completed
  label: spf15_helmets
  goto "Ironforge" 72.72 93.96 radius=20 optional
  accept 1179
  note: Take the helmets to Wizzle at the Shimmering Flats raceway.

step "ACCEPT [Reclaimers' Business in Desolace] from Roetten Stonehammer if level 30 was reached during the Ironforge errands." when level >= 30 and quest 1453 is not active and quest 1453 is not completed
  label: cp125_reclaimers_second
  goto "Ironforge" 69.9 21.3 radius=20 optional
  accept 1453

step "TAKE TRAM Deeprun Tram to Stormwind (Ironforge 76.5, 51.2)."
  label: book0944
  goto "Ironforge" 76.5 51.2 radius=20

step "Ride the tram, then leave the station in Stormwind."
  label: tram20
  enter "Stormwind City"

step "TURN IN [Reassignment] to Major Samuelson." when quest 563 is active
  label: book0945
  goto "Stormwind City" 72.6 15.9 radius=20 optional when game is classic
  goto "Stormwind City" 75.6 36.9 radius=20 optional when game is forever
  turnin 563

step "TURN IN [Cleansing the Eye] to Archbishop Benedictus." when quest 293 is active
  label: book0946
  goto "Stormwind City" 39.6 27.2 radius=20 optional when game is classic
  goto "Stormwind City" 50.4 45.6 radius=20 optional when game is forever
  turnin 293

step "TURN IN [Blessed Arm] to Grimand Elmore in the Dwarven District." when quest 322 is active
  label: spf20_322_turnin
  goto "Stormwind City" 51.8 12.1 radius=20 optional when game is classic
  goto "Stormwind City" 59.71 33.74 radius=20 optional when game is forever
  turnin 322

step "ACCEPT [Armed and Ready] from Grimand Elmore." when zone is "Stormwind City" and level >= 20 and quest 322 is completed and quest 325 is not active and quest 325 is not completed
  label: a20_armed_pick
  goto "Stormwind City" 51.8 12.1 radius=20 optional when game is classic
  goto "Stormwind City" 59.71 33.74 radius=20 optional when game is forever
  accept 325
  note: Keep Morbent’s Bane for Sven. The route visits his camp when you return to Stranglethorn in Chapter 24.

step "ACCEPT [Making Do] from Baros Alexston." when (game is forever and quest 97914 is completed and quest 97926 is not completed and quest 97926 is not active) and level >= 13
  label: spf20_97926_accept
  goto "Stormwind City" 57.7 47.9 radius=20 optional
  accept 97926
  note: Baros's supplies go back to Thundris Windweaver in Auberdine, where the Stormwind Harbor boat lands.

step "ACCEPT [A Donation of Wool] from Clavicus Knavingham." when level >= 12 and zone is "Stormwind City" and item 2592 >= 60 and quest 7791 is not active and quest 7791 is not completed
  label: local_cloth_7791accept
  optional
  goto "Stormwind City" 53.92 81.68 radius=20 optional when game is forever
  goto "Stormwind City" 44.3 74 radius=20 optional when game is classic
  accept 7791

step "TURN IN [A Donation of Wool] to Clavicus Knavingham." when level >= 12 and zone is "Stormwind City" and item 2592 >= 60 and quest 7791 is active
  label: local_cloth_7791turnin
  optional
  goto "Stormwind City" 53.92 81.68 radius=20 optional when game is forever
  goto "Stormwind City" 44.3 74 radius=20 optional when game is classic
  turnin 7791

step "ACCEPT [A Donation of Silk] from Clavicus Knavingham. [IF YOU HAVE 60 SILK CLOTH]" when level >= 26 and item 4306 >= 60 and quest 7793 is not active and quest 7793 is not completed
  label: book0947
  optional
  goto "Stormwind City" 44.3 74.0 radius=20 optional when game is classic
  goto "Stormwind City" 53.92 81.68 radius=20 optional when game is forever
  accept 7793

step "TURN IN [A Donation of Silk] to Clavicus Knavingham. [IF YOU HAVE 60 SILK CLOTH]" when quest 7793 is active and quest 7793 is complete
  label: book0948
  optional
  goto "Stormwind City" 44.3 74.0 radius=20 optional when game is classic
  goto "Stormwind City" 53.92 81.68 radius=20 optional when game is forever
  turnin 7793

step "ACCEPT [Morgan Stern] from Angus Stern. Carry it to Theramore (Chapter 22)." when (quest 1260 is not completed and quest 1260 is not active and quest 1204 is not completed) and level >= 33 and quest 1204 is not active
  label: spf20_1260_accept
  goto "Stormwind City" 41.5 89.4 radius=20 optional when game is classic
  goto "Stormwind City" 51.9 93.6 radius=20 optional when game is forever
  accept 1260
  note: Angus Stern stands in the Trade District near the canal (DB spawn). This short delivery unlocks [Mudrock Soup and Bugs] in Theramore.

step "ACCEPT [Malin's Request] from Archmage Malin in the Slaughtered Lamb." when level >= 30 and quest 690 is not active and quest 690 is not completed
  label: cp10_malin_request
  goto "Stormwind City" 39.8 81.5 radius=20 optional when game is classic
  goto "Stormwind City" 50.5 87.3 radius=20 optional when game is forever
  accept 690
  note: Carry this message to Skuerto at Refuge Pointe in Chapter 23.

step "TURN IN [Retrieval for Mauren] to Collin Mauren." when zone is "Stormwind City" and quest 1078 is active and quest 1078 is complete
  label: spf16_t1078
  goto "Stormwind City" 53.03 86.65 radius=20 optional when game is forever
  goto "Stormwind City" 43.1 80.4 radius=20 optional when game is classic
  turnin 1078

step "ACCEPT [James Hyal] from Connor Rivers." when zone is "Stormwind City" and level >= 30 and quest 1301 is not active and quest 1301 is not completed and quest 1282 is not completed and quest 1302 is not active and quest 1302 is not completed
  label: spf15_connor
  goto "Stormwind City" 51.13 95.54 radius=20 optional when game is forever
  goto "Stormwind City" 40.6 91.9 radius=20 optional when game is classic
  accept 1301
  note: Connor is in the Blue Recluse in the Mage Quarter. Carry the message to Vincent Hyal in Menethil Harbor.

step "TURN IN [A Noble Brew] to Zardeth of the Black Claw." when (quest 335 is active and item 2779 >= 1 and item 2784 >= 1) and quest 335 is complete
  label: cp127_spf17_335_turnin
  goto "Stormwind City" 40.14 85.31 radius=20 optional when game is forever
  goto "Stormwind City" 28.9 74.1 radius=20 optional when game is classic
  turnin 335
  note: Take Zardeth's stout upstairs and deliver it on the visit to Stormwind Keep.

step "ACCEPT [A Noble Brew] from Zardeth of the Black Claw." when quest 335 is completed and level >= 25 and quest 336 is not active and quest 336 is not completed
  label: cp127_a17_stout
  goto "Stormwind City" 40.14 85.31 radius=20 optional when game is forever
  goto "Stormwind City" 28.9 74.1 radius=20 optional when game is classic
  accept 336

step "TURN IN [A Noble Brew] to Lord Baurles K. Wishock." when zone is "Stormwind City" and quest 336 is active
  label: cp127_a17_wishock
  goto "Stormwind City" 77.87 48.96 radius=20 optional when game is forever
  goto "Stormwind City" 75.2 31.7 radius=20 optional when game is classic
  turnin 336
  note: Walk into the Hall of Petitioners in the Keep. SKIP [You Have Served Us Well] on this route. Zardeth offers that reward only to eligible warlocks.

step "ACCEPT [Brother Anton] from Brother Crowley." when zone is "Stormwind City" and level >= 34 and quest 6141 is not active and quest 6141 is not completed and quest 261 is not active and quest 261 is not completed and quest 1052 is not active and quest 1052 is not completed
  label: spf15_crowley
  goto "Stormwind City" 52.63 43.18 radius=20 optional when game is forever
  goto "Stormwind City" 42.6 24.2 radius=20 optional when game is classic
  accept 6141
  note: Look inside the Cathedral of Light. Anton is upstairs at the Nijel’s Point inn.

step "FLY Stormwind  to  Menethil Harbor (Stormwind City 66.3, 62.1)." when game is classic
  label: book0949
  goto "Stormwind City" 66.3 62.1 radius=20 optional
  fly "Menethil Harbor"

step "BOAT Boat from Menethil Harbor to Auberdine (Wetlands 4.6, 57.1). [pier location approximate]" when game is classic
  label: book0950
  goto "Wetlands" 4.6 57.1 radius=20

step "ACCEPT [Philmor's Favor] from Manifest Clerk Philmor." when game is forever and zone is "Stormwind City" and level >= 9 and quest 97222 is not completed and quest 97220 is not active and quest 97220 is not completed
  label: a20_philmor
  goto "Stormwind City" 30.49 28.75 radius=20 optional
  accept 97220
  note: Philmor is on the harbor level. Keep the shipment for Elaine Trias in the Trade District.

step "BOAT Take the direct Stormwind Harbor boat to Auberdine." when game is forever
  label: forever0950boat
  goto "Stormwind City" 21.8 56.9 radius=20

step "Ride to Auberdine and disembark at the pier."
  label: boat20
  enter "Darkshore"

step "TURN IN [Bloom of the Heavens] to Thundris Windweaver" when game is forever and quest 98209 is active
  label: spf_full_98209_turnin
  goto "Darkshore" 37.39 40.13 radius=20 optional
  turnin 98209

step "TURN IN [Making Do] to Thundris Windweaver." when game is forever and quest 97926 is active
  label: spf20_97926_turnin
  goto "Darkshore" 37.40 40.13 radius=20 optional
  turnin 97926

step "FLY Auberdine  to  Astranaar (Darkshore 36.3, 45.6)."
  label: book0951
  goto "Darkshore" 36.3 45.6 radius=20 optional
  fly "Astranaar"

step "ACCEPT [Fallen Sky Lake] from Pelturas Whitemoon." when (quest 1035 is not completed and quest 1035 is not active) and quest 1034 is completed
  label: book0952
  goto "Ashenvale" 37.4 51.8 radius=20 optional
  accept 1035

step "ACCEPT [Kayneth Stillwind] from Shindrell Swiftfire." when quest 4581 is not completed and quest 4581 is not active
  label: spf20_4581_accept
  goto "Ashenvale" 34.67 48.84 radius=20 optional
  accept 4581

step "ACCEPT [The Howling Vale] from Sentinel Melyria Frostshadow. [Sentinel Melyria Frostshadow  -  Silverwind/west road]" when quest 1022 is not completed and quest 1022 is not active
  label: book0953
  goto "Ashenvale" 22.2 53.0 radius=20 optional
  accept 1022

step "ACCEPT [Vile Satyr! Dryads in Danger!] from Illiyana." when quest 1021 is not completed and quest 1021 is not active
  label: spf20_1021_accept
  goto "Ashenvale" 21.73 53.35 radius=20 optional
  accept 1021

step "ACCEPT [The Tower of Althalaxx] from Delgren the Purifier at Maestra's Post." when quest 973 is completed and quest 1140 is not completed and quest 1140 is not active
  label: spf20_1140_accept
  goto "Ashenvale" 26.20 38.70 radius=20 optional
  accept 1140

step "ACCEPT [Raene's Cleansing] from Shael'dryn." when (quest 1026 is not completed and quest 1026 is not active) and quest 1024 is completed
  label: book0954
  goto "Ashenvale" 53.5 46.2 radius=20 optional
  accept 1026

step "KILL Crazed or Withered Ancients near the Worn Chest until Wooden Key drops for [Raene's Cleansing]." when quest 1026 is active and quest 1026 is not complete
  label: book0955a
  goto "Ashenvale" 54.4 35.4 radius=20 optional
  note: Required to open the Worn Chest. Keep killing the nearby ancients until the key drops.
  collect 5475 count=1 for=1026

step "LOOT 1 Iron Shaft from Worn Chest around (54.4, 35.4) for [Raene's Cleansing]." when quest 1026 is active and quest 1026 is not complete
  label: book0955
  goto "Ashenvale" 54.4 35.4 radius=20 optional
  note: Use the Wooden Key to open the Worn Chest and loot the shaft.
  complete 1026

step "USE View the Tome of Mel'Thandris (50.5, 39.1) for [The Howling Vale]." when quest 1022 is active
  label: book0957
  goto "Ashenvale" 50.5 39.1 radius=20 optional
  note: Read the tome before returning to Shael'dryn; the Howling Vale is near the chest. Enter by the path from the southeast of the vale.
  complete 1022

step "TURN IN [Raene's Cleansing] to Shael'dryn." when (quest 1026 is active) and quest 1026 is complete
  label: book0956
  goto "Ashenvale" 53.5 46.2 radius=20 optional
  turnin 1026

step "ACCEPT [Raene's Cleansing] from Shael'dryn." when quest 1026 is completed and quest 1027 is not completed and quest 1027 is not active
  label: spf20_1027_accept
  goto "Ashenvale" 53.54 46.29 radius=20 optional
  accept 1027

step "TURN IN [Vile Satyr! Dryads in Danger!] to Anilia." when quest 1021 is active
  label: spf20_1021_turnin
  goto "Ashenvale" 78.32 44.82 radius=20 optional
  turnin 1021

step "ACCEPT [The Branch of Cenarius] from Anilia." when quest 1021 is completed and quest 1031 is not completed and quest 1031 is not active
  label: spf20_1031_accept
  goto "Ashenvale" 78.32 44.82 radius=20 optional
  accept 1031

step "KILL Geltharis for [The Branch of Cenarius]." when quest 1031 is active and item 5461 < 1
  label: spf20_1031_kill
  goto "Ashenvale" 78.00 42.42 radius=20 optional
  collect 5461 count=1 for=1031
  > KILL Geltharis and LOOT the Branch of Cenarius.
  note: Geltharis is a non-elite level 32 satyr. Clear his guards first.

step "TURN IN [Kayneth Stillwind] to Kayneth Stillwind at Forest Song." when quest 4581 is active
  label: spf20_4581_turnin
  goto "Ashenvale" 85.24 44.71 radius=20 optional
  turnin 4581

step "ACCEPT [Forsaken Diseases] from Kayneth Stillwind." when quest 4581 is completed and quest 1011 is not completed and quest 1011 is not active
  label: spf20_1011_accept
  goto "Ashenvale" 85.24 44.71 radius=20 optional
  accept 1011

step "ACCEPT [Vengeful Trail] from Maseara Autumnmoon." when game is forever and level >= 23 and quest 98417 is not active and quest 98417 is not completed
  label: get98417
  goto "Ashenvale" 86.25 45.85 radius=20 optional
  accept 98417

step "FREE the Highborne souls at Satyrnaar for [The Tower of Althalaxx]." when quest 1140 is active and quest 1140 is not complete
  label: spf20_1140_souls
  goto "Ashenvale" 81.60 48.58 radius=20 optional
  complete 1140 objective=2
  > CLICK the Circle of Imprisonment in Satyrnaar.

step "Search Kurothel's Knapsack in Satyrnaar." when game is forever and quest 98417 is active and quest 98417 is not complete
  label: do98417
  goto "Ashenvale" 81.1 49.09 radius=20 optional
  complete 98417
  note: Other possible bags lie at 81.2, 50.3 and 81.7, 49.2.

step "LOOT the Bottle of Disease at the Forsaken camp for [Forsaken Diseases]." when quest 1011 is active and item 5440 < 1
  label: spf20_1011_bottle
  goto "Ashenvale" 75.29 72.22 radius=20 optional
  collect 5440 count=1 for=1011
  note: Clear the Forsaken around the camp first; the bottle is on the ground.

step "KILL Rotting Slimes and open the Rusty Chests for [Raene's Cleansing]." when quest 1027 is active and item 5519 < 1
  label: spf20_1027_pommel
  goto "Ashenvale" 69.40 75.80 radius=20 optional
  collect 5519 count=1 for=1027
  > LOOT the Iron Pommel from a Rusty Chest.
  note: Slimes leave Rusty Chests behind. Keep killing and opening chests until the pommel appears.

step "KILL Shadethicket Oracle around (66.7, 82.2) until you have 1 Fallen Moonstone for [Fallen Sky Lake]." when quest 1035 is active
  label: book0958
  goto "Ashenvale" 66.7 82.2 radius=20 optional
  complete 1035

step "ACCEPT [Gleaming Crescent Necklace] from the Gleaming Crescent Pendant." when game is forever and level >= 22 and quest 98027 is not active and quest 98027 is not completed
  label: get98027
  goto "Ashenvale" 63.00 71.48 radius=20 optional
  accept 98027
  note: Deliver the necklace when you return to Astranaar.

step "TURN IN [Forsaken Diseases] to Kayneth Stillwind." when quest 1011 is active and item 5440 >= 1
  label: spf20_1011_turnin
  goto "Ashenvale" 85.24 44.71 radius=20 optional
  turnin 1011
  > SKIP [Insane Druids] on the solo route. Three druids guard the depths of the Dor’Danil Barrow Den among fast-respawning stealthed enemies. when level >= 24

step "TURN IN [Vengeful Trail] to Maseara Autumnmoon." when game is forever and quest 98417 is active and quest 98417 is complete
  label: give98417
  goto "Ashenvale" 86.25 45.85 radius=20 optional
  turnin 98417

step "ACCEPT [Shared Fury] from Maseara Autumnmoon." when game is forever and level >= 23 and quest 98418 is not active and quest 98418 is not completed and quest 98417 is completed
  label: get98418
  goto "Ashenvale" 86.25 45.85 radius=20 optional
  accept 98418
  note: Work all four types together before returning to Forest Song.

step "Complete Shared Fury in Xavian." when game is forever and quest 98418 is active and quest 98418 is not complete
  label: do984181
  > KILL 5 Xavian Betrayers.
  goto "Ashenvale" 78.30 46.48 radius=20 optional
  complete 98418 objective=1
  > KILL 5 Xavian Felsworn.
  goto "Ashenvale" 79.32 46.85 radius=20 optional
  complete 98418 objective=2
  > KILL 5 Xavian Hellcallers.
  goto "Ashenvale" 78.30 43.67 radius=20 optional
  complete 98418 objective=3
  > KILL 5 Xavian Rogues.
  goto "Ashenvale" 78.30 43.67 radius=20 optional
  complete 98418 objective=4

step "TURN IN [Shared Fury] to Maseara Autumnmoon." when game is forever and quest 98418 is active and quest 98418 is complete
  label: give98418
  goto "Ashenvale" 86.25 45.85 radius=20 optional
  turnin 98418

step "FREE the Highborne soul at Night Run for [The Tower of Althalaxx]." when quest 1140 is active and quest 1140 is not complete
  label: cp40_nightrun
  goto "Ashenvale" 66.63 56.98 radius=20 optional
  complete 1140 objective=1
  > CLICK the Circle of Imprisonment in Night Run.

step "TURN IN [Raene's Cleansing] to Shael'dryn." when quest 1027 is active and item 5519 >= 1
  label: spf20_1027_turnin
  goto "Ashenvale" 53.54 46.21 radius=20 optional
  turnin 1027

step "ACCEPT [Raene's Cleansing] from Shael'dryn." when quest 1027 is completed and quest 1028 is not completed and quest 1028 is not active
  label: spf20_1028_accept
  goto "Ashenvale" 53.54 46.21 radius=20 optional
  accept 1028

step "TURN IN [Raene's Cleansing] at the Hidden Shrine." when quest 1028 is active
  label: spf20_1028_turnin
  goto "Ashenvale" 56.38 49.23 radius=20 optional
  turnin 1028

step "ACCEPT [Raene's Cleansing] from the Hidden Shrine." when quest 1028 is completed and quest 1055 is not completed and quest 1055 is not active
  label: spf20_1055_accept
  goto "Ashenvale" 56.38 49.23 radius=20 optional
  accept 1055

step "TURN IN [Raene's Cleansing] to Shael'dryn." when quest 1055 is active
  label: spf20_1055_turnin
  goto "Ashenvale" 53.54 46.21 radius=20 optional
  turnin 1055

step "ACCEPT [Raene's Cleansing] from Shael'dryn. Carry to Raene in Astranaar." when quest 1055 is completed and quest 1029 is not completed and quest 1029 is not active
  label: spf20_1029_accept
  goto "Ashenvale" 53.54 46.21 radius=20 optional
  accept 1029

step "TURN IN [Fallen Sky Lake] to Pelturas Whitemoon." when (quest 1035 is active) and quest 1035 is complete
  label: book0959
  goto "Ashenvale" 37.4 51.8 radius=20 optional
  turnin 1035

step "TURN IN [Raene's Cleansing] to Raene Wolfrunner." when quest 1029 is active
  label: spf20_1029_turnin
  goto "Ashenvale" 36.62 49.58 radius=20 optional
  turnin 1029

step "ACCEPT [Raene's Cleansing] from Raene Wolfrunner." when quest 1029 is completed and quest 1030 is not completed and quest 1030 is not active
  label: spf20_1030_accept
  goto "Ashenvale" 36.62 49.58 radius=20 optional
  accept 1030
  note: Raene gives you Dartol's Rod of Transformation for the furbolg disguise.

step "USE Dartol's Rod of Transformation to take furbolg form near the Bloodtooth camp." when quest 1030 is active
  label: spf20_1030_disguise
  goto "Ashenvale" 53.67 73.97 radius=20 optional
  use 5462
  note: Krolg only talks to you in furbolg form.

step "TURN IN [Raene's Cleansing] to Krolg." when quest 1030 is active
  label: spf20_1030_turnin
  goto "Ashenvale" 50.85 75.07 radius=20 optional
  turnin 1030

step "ACCEPT [Raene's Cleansing] from Krolg." when quest 1030 is completed and quest 1045 is not completed and quest 1045 is not active
  label: spf20_1045_accept
  goto "Ashenvale" 50.85 75.07 radius=20 optional
  accept 1045

step "KILL Ran Bloodtooth and 4 Bloodtooth Guards for [Raene's Cleansing]." when quest 1045 is active and quest 1045 is not complete
  label: spf20_1045_kill
  goto "Ashenvale" 55.35 75.83 radius=20
  goto "Ashenvale" 54.74 79.61 radius=20 optional
  complete 1045 objective=1
  > KILL Ran Bloodtooth and LOOT his skull.
  goto "Ashenvale" 54.40 79.40 radius=20 optional
  complete 1045 objective=2
  > KILL 4 Bloodtooth Guards.
  note: Follow the path up into the camp. Pull the guards singly before Ran.

step "USE Dartol's Rod of Transformation again before returning to Krolg." when quest 1045 is active and quest 1045 is complete
  label: spf20_1045_disguise
  goto "Ashenvale" 53.67 73.97 radius=20 optional
  use 5462

step "TURN IN [Raene's Cleansing] to Krolg." when quest 1045 is active and quest 1045 is complete
  label: spf20_1045_turnin
  goto "Ashenvale" 50.85 75.07 radius=20 optional
  turnin 1045

step "ACCEPT [Raene's Cleansing] from Krolg. Keep Ran Bloodtooth's Skull and Dartol's Rod of Transformation for Raene." when quest 1045 is completed and quest 1046 is not completed and quest 1046 is not active
  label: spf20_1046_accept
  goto "Ashenvale" 50.85 75.07 radius=20 optional
  accept 1046

step "ACCEPT [Slowing the Orc Advance] from Shandrina." when game is forever and level >= 25 and quest 86757 is not active and quest 86757 is not completed
  label: get86757
  goto "Ashenvale" 49.48 67.08 radius=20 optional
  accept 86757
  note: Hunt scouts and grunts south of the road. Stay clear of the Horde outpost.

step "Loot 4 Curved Orc Daggers from Horde Scouts." when game is forever and quest 86757 is active and quest 86757 is not complete
  label: do867572
  goto "Ashenvale" 69.71 84.39 radius=20 optional
  complete 86757 objective=2
  note: Collect swords from nearby grunts too.

step "Loot 6 Jagged Orc Swords from Horde Grunts." when game is forever and quest 86757 is active and quest 86757 is not complete
  label: do867571
  goto "Ashenvale" 72.92 80.43 radius=20 optional
  complete 86757 objective=1

step "TURN IN [Slowing the Orc Advance] to Shandrina." when game is forever and quest 86757 is active and quest 86757 is complete
  label: give86757
  goto "Ashenvale" 49.48 67.08 radius=20 optional
  turnin 86757

step "Use the gap east of the guarded Mor’shan gate to enter the Barrens." when zone is "Ashenvale" and quest 1094 is active
  label: spf16_ziz_cross
  enter "The Barrens"
  note: Approach the barricade from the Ashenvale side. Follow the fence east of the gate to its gap.

step "Take the east road to neutral Ratchet."
  label: spf16_ziz_ratchet
  requires: spf16_ziz_cross
  goto "The Barrens" 62.98 37.22 radius=20
  note: Stay east of the Crossroads. Join the road toward the coast without entering the Horde village.

step "TURN IN [Further Instructions] to Sputtervalve." when zone is "The Barrens" and quest 1094 is active
  label: spf16_t1094
  goto "The Barrens" 62.98 37.22 radius=20 optional
  turnin 1094

step "ACCEPT [Further Instructions] from Sputtervalve." when zone is "The Barrens" and level >= 16 and quest 1094 is completed and quest 1095 is not active and quest 1095 is not completed
  label: spf16_a1095
  goto "The Barrens" 62.98 37.22 radius=20 optional
  accept 1095

step "Learn the Ratchet flight path from Bragok." when zone is "The Barrens" and taxi "Ratchet" is not known
  label: spf16_ziz_node
  requires: spf16_ziz_cross
  goto "The Barrens" 63.1 37.2 radius=20 optional
  taxi "Ratchet"

step "Meet Bragok above the Ratchet docks."
  label: spf16_ziz_flight
  requires: spf16_ziz_cross
  goto "The Barrens" 63.1 37.2 radius=20

step "Fly to Astranaar."
  label: spf16_ziz_return
  requires: spf16_ziz_cross
  fly "Astranaar" when zone is not "Ashenvale"
  enter "Ashenvale"

step "TURN IN [Gleaming Crescent Necklace] to Maliynn." when game is forever and quest 98027 is active
  label: give98027
  goto "Ashenvale" 36.62 49.97 radius=20 optional
  turnin 98027

step "TURN IN [Raene's Cleansing] to Raene Wolfrunner." when quest 1046 is active and (quest 1046 is complete or (item 5388 >= 1 and item 5462 >= 1))
  label: spf20_1046_turnin
  goto "Ashenvale" 36.62 49.58 radius=20 optional
  turnin 1046

step "TURN IN [The Howling Vale] to Sentinel Melyria Frostshadow." when (quest 1022 is active) and quest 1022 is complete
  label: book0960
  goto "Ashenvale" 22.2 53.0 radius=20 optional
  turnin 1022

step "ACCEPT [Velinde Starsong] from Sentinel Melyria Frostshadow." when level >= 25 and quest 1022 is completed and quest 1037 is not active and quest 1037 is not completed
  label: spf16_a1037
  goto "Ashenvale" 22.23 52.98 radius=20 optional
  accept 1037
  note: Carry Melyria’s message to Darnassus on the next Auberdine transfer.

step "TURN IN [The Branch of Cenarius] to Illiyana." when quest 1031 is active and item 5461 >= 1
  label: spf20_1031_turnin
  goto "Ashenvale" 21.73 53.34 radius=20 optional
  turnin 1031
  note: Skip Satyr Slaying! here; its satyrs are back in eastern Ashenvale.

step "TURN IN [The Tower of Althalaxx] to Delgren the Purifier." when quest 1140 is active and quest 1140 is complete
  label: spf20_1140_turnin
  goto "Ashenvale" 26.19 38.70 radius=20 optional
  turnin 1140

step "ACCEPT [The Tower of Althalaxx] from Delgren the Purifier." when level >= 13 and quest 1140 is completed and quest 1167 is not active and quest 1167 is not completed
  label: spf17_a1167
  goto "Ashenvale" 26.2 38.7 radius=20 optional
  accept 1167
  note: Balthule waits north of Auberdine. Travel there on the next Darkshore transfer.

step "GO TO Head for the Talondeep Path into Stonetalon (42.2, 71.4)."
  label: book0961
  goto "Ashenvale" 42.2 71.4 radius=20
  note: Follow the tunnel and cross the zone boundary. Enter Stonetalon for Chapter 21. Complete Covert Ops - Alpha and Beta there if the Chapter 15 city branches (1074 and 1077) are completed; continue Kaela's chain before departing the zone.
]])
