ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 8304 "Dearest Natalia"
  quest 8308 "Brann Bronzebeard's Lost Letter"
  quest 3444 "The Stone Circle"
  quest 3761 "Un'Goro Soil"
  quest 3782 "Morrowgrain Research"
  quest 1000 "The New Frontier"
  zone 1423 "Eastern Plaguelands"
  zone 1446 "Tanaris"
  zone 1447 "Azshara"
  zone 1448 "Felwood"
  zone 1449 "Un'Goro Crater"
  zone 1450 "Moonglade"
  zone 1451 "Silithus"
  zone 1454 "Orgrimmar"
  zone 1456 "Thunder Bluff"
  zone 1458 "Undercity"
  quest 1123 "Rabine Saturna"
  quest 1124 "Wasteland"
  quest 1125 "The Spirits of Southwind"
  quest 1126 "Hive in the Tower"
  quest 1185 "Under the Chitin Was..."
  quest 3518 "Delivery to Magatha"
  quest 3542 "Delivery to Andron Gant"
  quest 3562 "Magatha's Payment to Jediga"
  quest 3564 "Andron's Payment to Jediga"
  quest 4883 "Guarding Secrets"
  quest 4987 "Glyphed Oaken Branch"
  quest 5023 "Better Late Than Never"
  quest 5049 "The Jeremiah Blues"
  quest 5050 "Good Luck Charm"
  quest 6144 "The Call to Command"
  quest 6844 "Umber, Archivist"
  quest 6845 "Uncovering Past Secrets"
  quest 8276 "Taking Back Silithus"
  quest 8277 "Deadly Desert Venom"
  quest 8278 "Noggle's Last Hope"
  quest 8279 "The Twilight Lexicon"
  quest 8280 "Securing the Supply Lines"
  quest 8281 "Stepping Up Security"
  quest 8282 "Noggle's Lost Satchel"
  quest 8284 "The Twilight Mystery"
  quest 8285 "The Deserter"
  quest 8287 "A Terrible Purpose"
  quest 8318 "Secret Communication"
  quest 8323 "True Believers"
  quest 97988 "Orgrimmar's Windshapers"
  item 20404 "Encrypted Twilight Text"
  quest 1117 "Rumors for Kravel"
  quest 3563 "Jes'rimon's Payment to Jediga"
  quest 4810 "Return to Tinkee"
  quest 5051 "Two Halves Become One"

guide h-27-silithus
title: Chapter 27: Silithus (57-60)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 57-60
version: 14
next: h-28-silithus

step "If still in Eastern Plaguelands, FLY from Light's Hope Chapel to Undercity. Otherwise continue with the Undercity deliveries." when zone is "Eastern Plaguelands"
  label: book0001
  goto "Eastern Plaguelands" 70.5 47.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 80.2 57 radius=20 optional when game is classic
  fly "Undercity"

step "TURN IN [The Call to Command] to Varimathras only if the quest was actually unlocked." when quest 6144 is active
  label: book0002
  goto "Undercity" 56.3 92.2 radius=20 optional
  turnin 6144

step "TURN IN [Delivery to Andron Gant] to Andron Gant." when quest 3542 is active
  label: book0003
  goto "Undercity" 54.8 76.3 radius=20 optional
  turnin 3542

step "ACCEPT [Andron's Payment to Jediga] from Andron Gant; carry back to Jediga." when quest 3542 is completed and quest 3564 is not completed and quest 3564 is not active
  label: andronPayment
  goto "Undercity" 54.8 76.3 radius=20 optional
  accept 3564

step "TURN IN [Better Late Than Never] to Royal Overseer Bauhaus if not finished in Chapter 25." when quest 5023 is active
  label: book0004
  goto "Undercity" 69 43 radius=20 optional
  turnin 5023

step "ACCEPT [The Jeremiah Blues] from Royal Overseer Bauhaus." when quest 5023 is completed and quest 5049 is not completed and quest 5049 is not active
  label: book0005
  goto "Undercity" 69 43 radius=20 optional
  accept 5049

step "TURN IN [The Jeremiah Blues] to Jeremiah Payson below the bank walkway." when quest 5049 is active
  label: book0006
  goto "Undercity" 67.6 44.2 radius=20 optional
  turnin 5049

step "ACCEPT [Good Luck Charm] from Jeremiah Payson for the Felstone Field return." when quest 5049 is completed and quest 5050 is not completed and quest 5050 is not active
  label: janiceFallback
  goto "Undercity" 67.6 44.2 radius=20 optional
  optional
  accept 5050

step "Fly from Undercity to Flame Crest for Tinkee." when quest 4810 is active
  label: flame27
  goto "Undercity" 63.3 48.6 radius=20 optional
  fly "Flame Crest"

step "TURN IN [Return to Tinkee] to Tinkee Steamboil." when quest 4810 is active
  label: give4810
  goto "Burning Steppes" 65.2 24 radius=20 optional
  turnin 4810

step "Fly back to Undercity." when zone is "Burning Steppes"
  label: return27
  goto "Burning Steppes" 65.7 24.2 radius=20 optional
  fly "Undercity"


step "Take the Undercity elevator out and follow the east road past the Bulwark." when quest 5050 is active or quest 5051 is active
  label: lateOut
  enter "Western Plaguelands"

step "TURN IN [Good Luck Charm] to Janice Felstone." when quest 5050 is active
  label: charmTurn
  goto "Western Plaguelands" 38.4 54.1 radius=20 optional
  turnin 5050

step "ACCEPT [Two Halves Become One] from Janice Felstone." when quest 5050 is completed and quest 5051 is not completed and quest 5051 is not active
  label: twoHalvesAccept
  goto "Western Plaguelands" 38.4 54.1 radius=20 optional
  accept 5051

step "KILL the Jangling Skeleton wandering Felstone Field until you loot the other half of the Good Luck Charm. Combine the two halves in your bags." when quest 5051 is active
  label: charmDrop
  goto "Western Plaguelands" 37.7 55.2 radius=20 optional
  complete 5051
  > KILL the Jangling Skeleton wandering Felstone Field until you loot the other half of the Good Luck Charm. Combine the two halves in your bags

step "TURN IN [Two Halves Become One] to Janice Felstone." when (quest 5051 is active) and quest 5051 is complete
  label: twoHalvesTurn
  goto "Western Plaguelands" 38.4 54.1 radius=20 optional
  turnin 5051

step "Return west past the Bulwark to Tirisfal Glades." when zone is "Western Plaguelands"
  label: back27
  enter "Tirisfal Glades"

step "Board the Orgrimmar zeppelin outside Undercity."
  label: zeppelin
  goto "Tirisfal Glades" 60.6 58.9 radius=20 optional
  enter "Durotar"

step "TURN IN [Orgrimmar's Windshapers] to Corswyn Aseril in the Valley of Wisdom." when game is forever and quest 97988 is active
  label: windshaperTurn
  goto "Orgrimmar" 38.1 39 radius=20 optional
  turnin 97988

step "ACCEPT [Taking Back Silithus] from Cenarion Emissary Blackhoof." when quest 8276 is not completed and quest 8276 is not active
  label: book0007
  goto "Orgrimmar" 47.6 65.8 radius=20 optional
  accept 8276

step "TRAIN Train new class ranks. [CLASS]"
  label: book0008

step "FLY Orgrimmar  to  Thunder Bluff (Orgrimmar 45.1, 63.9)."
  label: book0009
  goto "Orgrimmar" 45.1 63.9 radius=20 optional
  fly "Thunder Bluff"

step "TURN IN [Glyphed Oaken Branch] to Nara Wildmane." when quest 4987 is active
  label: book0010
  goto "Thunder Bluff" 75.6 31.6 radius=20 optional
  turnin 4987

step "TURN IN [Guarding Secrets] to Nara Wildmane." when quest 4883 is active
  label: book0011
  goto "Thunder Bluff" 75.6 31.6 radius=20 optional
  turnin 4883

step "TURN IN [Delivery to Magatha] to Magatha Grimtotem." when quest 3518 is active
  label: book0012
  goto "Thunder Bluff" 69.9 30.9 radius=20 optional
  turnin 3518

step "ACCEPT [Magatha's Payment to Jediga] from Magatha Grimtotem; carry back to Jediga." when quest 3518 is completed and quest 3562 is not completed and quest 3562 is not active
  label: magathaPayment
  goto "Thunder Bluff" 69.9 30.9 radius=20 optional
  accept 3562

step "ACCEPT A Donation of Runecloth from Rumstag Proudstrider if eligible and carrying 60 Runecloth."
  label: book0013
  goto "Thunder Bluff" 43 42.7 radius=20
  optional

step "TURN IN A Donation of Runecloth to Rumstag Proudstrider with 60 Runecloth."
  label: book0014
  goto "Thunder Bluff" 43 42.7 radius=20
  optional

step "ACCEPT [The New Frontier] from Bluff Runner Windstrider on the central rise, if offered." when quest 1000 is not active and quest 1000 is not completed and quest 1123 is not active and quest 1123 is not completed and quest 1124 is not active and quest 1124 is not completed
  label: cp63_newfrontier_accept
  optional
  accept 1000

step "TURN IN [The New Frontier] to Arch Druid Hamuul Runetotem on Elder Rise." when quest 1000 is active
  label: cp63_newfrontier_turn
  goto "Thunder Bluff" 78.6 28.5 radius=20 optional
  turnin 1000

step "ACCEPT [Rabine Saturna] from Arch Druid Hamuul Runetotem if Wasteland is not carried or completed." when quest 1124 is not active and quest 1124 is not completed and quest 1000 is completed and quest 1123 is not completed and quest 1123 is not active
  label: rabineFallback
  optional
  goto "Thunder Bluff" 78.6 28.5 radius=20 optional
  accept 1123

step "TURN IN [Un'Goro Soil] to Ghede on Elder Rise if carrying twenty samples." when quest 3761 is active and quest 3761 is complete
  label: cp66_ghede
  turnin 3761
  note: Ghede stands near the piles of soil on Elder Rise.

step "ACCEPT [Morrowgrain Research] from Hamuul after the soil delivery if offered." when quest 3761 is completed and quest 3782 is not completed and quest 3782 is not active
  label: cp66_voucher
  optional
  goto "Thunder Bluff" 78.6 28.5 radius=20 optional
  accept 3782

step "TURN IN [Morrowgrain Research] to Bashana Runetotem on Elder Rise." when quest 3782 is active and quest 3782 is complete
  label: cp66_bashana
  turnin 3782
  note: Deliver the Seed Voucher. SKIP the subsequent Morrowgrain cultivation quest: random timed herb growth; not required for leveling.

step "Fly to Valormok for the outstanding payments to Jediga." when quest 3562 is active or quest 3564 is active or quest 3563 is active
  label: azsharaFlight
  goto "Thunder Bluff" 47 49.8 radius=20 optional
  fly "Valormok"

step "TURN IN [Magatha's Payment to Jediga] to Jediga." when quest 3562 is active
  label: magathaPaymentTurn
  goto "Azshara" 22.6 51.4 radius=20 optional
  turnin 3562

step "TURN IN [Andron's Payment to Jediga] to Jediga." when quest 3564 is active
  label: andronPaymentTurn
  goto "Azshara" 22.6 51.4 radius=20 optional
  turnin 3564

step "TURN IN [Jes'rimon's Payment to Jediga] to Jediga." when quest 3563 is active
  label: give3563
  goto "Azshara" 22.6 51.4 radius=20 optional
  turnin 3563

step "If Wasteland was missed in Chapter 23, FLY from your current learned flight path to Moonglade to obtain it before Silithus." when quest 1124 is not active and quest 1124 is not completed
  label: moongladeFallback
  optional
  fly "Moonglade"

step "TURN IN [Rabine Saturna] to Rabine Saturna." when quest 1123 is active
  label: rabineTurn
  goto "Moonglade" 51.7 45.1 radius=20 optional
  turnin 1123

step "ACCEPT [Wasteland] from Rabine Saturna if offered." when quest 1123 is completed and quest 1124 is not completed and quest 1124 is not active
  label: wasteAccept
  optional
  goto "Moonglade" 51.7 45.1 radius=20 optional
  accept 1124

step "Fly to Freewind Post and take the east road to Mirage Raceway." when quest 1117 is active
  label: kravelTaxi
  fly "Freewind Post"

step "TURN IN [Rumors for Kravel] to Kravel Koalbeard." when quest 1117 is active
  label: give1117
  goto "Thousand Needles" 77.8 77.3 radius=20 optional
  turnin 1117
  note: Leave the follow-up for a separate Stranglethorn trip.

step "Ride south through the pass to the Gadgetzan flight master." when quest 1117 is completed and (zone is "Thousand Needles" or zone is "Tanaris")
  label: kravelSouth
  goto "Tanaris" 51.6 25.5 radius=20

step "Fly to Gadgetzan for the Stone Circle delivery if not already in Tanaris." when quest 3444 is active and quest 3444 is complete and zone is not "Tanaris"
  label: cp67_stone_flight
  fly "Gadgetzan"

step "TURN IN [The Stone Circle] to Marvon Rivetseeker at the Broken Pillar." when quest 3444 is active and quest 3444 is complete
  label: cp67_stone_turnin
  goto "Tanaris" 52.7 45.9 radius=20 optional
  turnin 3444

step "SKIP the Sunken Temple follow-up; return to Gadgetzan's flight master." when quest 3444 is completed and zone is "Tanaris"
  label: cp67_stone_return
  goto "Tanaris" 51.6 25.5 radius=20
  note: Dungeon content is excluded from the main solo route.

step "Fly to Marshal's Refuge for the west road to Valor's Rest." when zone is not "Un'Goro Crater"
  label: book0015
  fly "Marshal's Refuge"

step "Ride west from Marshal's Refuge along the road into Silithus; stop at Valor's Rest before Cenarion Hold."
  label: book0016
  goto "Silithus" 81.9 18.9 radius=20

step "TURN IN [Wasteland] to Layo Starstrike at Valor's Rest in SILITHUS." when quest 1124 is active
  label: book0035
  goto "Silithus" 81.9 18.9 radius=20 optional
  turnin 1124

step "ACCEPT [The Spirits of Southwind] from Layo Starstrike." when quest 1125 is not completed and quest 1125 is not active
  label: book0036
  goto "Silithus" 81.9 18.9 radius=20 optional
  accept 1125

step "TAKE FP Cloud Skydancer, Cenarion Hold (50.6, 34.4)."
  label: book0017
  goto "Silithus" 50.6 34.4 radius=20 optional
  taxi "Cenarion Hold"

step "TURN IN [Taking Back Silithus] to Windcaller Proudhorn." when quest 8276 is active
  label: book0018
  goto "Silithus" 51.2 38.3 radius=20 optional
  turnin 8276

step "ACCEPT [Dearest Natalia] from Commander Mar'alith." when level >= 58 and quest 8304 is not active and quest 8304 is not completed
  label: cp79_natalia_accept
  goto "Silithus" 49.2 34.2 radius=20 optional
  optional
  accept 8304

step "ACCEPT [Securing the Supply Lines] from Windcaller Proudhorn." when quest 8280 is not completed and quest 8280 is not active
  label: book0019
  goto "Silithus" 51.2 38.3 radius=20 optional
  accept 8280

step "ACCEPT [Deadly Desert Venom] from Beetix Ficklespragg." when quest 8277 is not completed and quest 8277 is not active
  label: book0020
  goto "Silithus" 51.6 38.6 radius=20 optional
  accept 8277

step "ACCEPT [The Twilight Mystery] from Geologist Larksbane." when quest 8284 is not completed and quest 8284 is not active
  label: book0021
  goto "Silithus" 49.7 37.3 radius=20 optional
  accept 8284

step "ACCEPT [Secret Communication] from Bor Wildmane." when level >= 57 and quest 8318 is not completed and quest 8318 is not active
  label: book0022
  goto "Silithus" 48.6 37.8 radius=20 optional
  accept 8318

step "Securing the Supply Lines and nearby quests" when (quest 8280 is active) or (quest 8277 is active)
  label: grouped_book0023
  goto "Silithus" 59.1 29.3 radius=20 optional when quest 8280 is active
  complete 8280 when quest 8280 is active
  > KILL 15 Dredge Strikers on the northern/eastern plains
  goto "Silithus" 62.3 28.3 radius=20 optional when quest 8277 is active
  complete 8277 objective=1 when quest 8277 is active
  complete 8277 objective=2 when quest 8277 is active
  note: KILL Stonelash Scorpids for 8 Stonelash Scorpid Stingers; KILL Sand Skitterers for 8 Sand Skitterer Fangs.

step "Complete The Spirits of Southwind" when (quest 1125 is active)
  label: grouped_book0037
  goto "Silithus" 62.3 52.4 radius=20 optional when quest 1125 is active
  complete 1125 objective=1 when quest 1125 is active
  complete 1125 objective=2 when quest 1125 is active
  note: KILL 8 Tortured Druids in Southwind Village; KILL 8 Tortured Sentinels. Each spirit may spawn a silithid; clear safe pulls.
  goto "Silithus" 62.7 52.7 radius=20 optional when quest 1125 is active

step "TURN IN [The Spirits of Southwind] to Layo Starstrike at Valor's Rest." when (quest 1125 is active) and quest 1125 is complete
  label: book0039
  goto "Silithus" 81.9 18.9 radius=20 optional
  turnin 1125

step "ACCEPT [Hive in the Tower] from Layo Starstrike." when quest 1125 is completed and quest 1126 is not completed and quest 1126 is not active
  label: book0040
  goto "Silithus" 81.9 18.9 radius=20 optional
  accept 1126

step "Climb the Southwind Village tower, interact with the hive object, kill a spawned Hive'Ashi Ambusher and loot the Encrusted Silithid Object. Avoid excess adds." when quest 1126 is active
  label: book0041
  goto "Silithus" 62 51 radius=20
  collect 17346 count=1 for=1126 when quest 1126 is active

step "TURN IN [Hive in the Tower] to Layo Starstrike." when (quest 1126 is active) and quest 1126 is complete
  label: book0042
  goto "Silithus" 81.9 18.9 radius=20 optional
  turnin 1126

step "ACCEPT [Umber, Archivist] from Layo Starstrike; carry to Umber in Moonglade." when quest 1126 is completed and quest 6844 is not completed and quest 6844 is not active
  label: book0043
  goto "Silithus" 81.9 18.9 radius=20 optional
  accept 6844

step "TURN IN [Securing the Supply Lines] to Windcaller Proudhorn." when (quest 8280 is active) and quest 8280 is complete
  label: book0028
  goto "Silithus" 51.2 38.3 radius=20 optional
  turnin 8280

step "ACCEPT [Stepping Up Security] from Windcaller Proudhorn." when quest 8280 is completed and quest 8281 is not completed and quest 8281 is not active
  label: book0029
  goto "Silithus" 51.2 38.3 radius=20 optional
  accept 8281

step "TURN IN [Deadly Desert Venom] to Beetix Ficklespragg." when (quest 8277 is active) and quest 8277 is complete
  label: book0030
  goto "Silithus" 51.6 38.6 radius=20 optional
  turnin 8277

step "ACCEPT [Noggle's Last Hope] from Beetix Ficklespragg." when quest 8277 is completed and quest 8278 is not completed and quest 8278 is not active
  label: book0031
  goto "Silithus" 51.6 38.6 radius=20 optional
  accept 8278

step "LOOT 8 glowing Twilight Tablet Fragments from the ground in Crystal Vale; kill only what blocks access." when quest 8284 is active
  label: book0026
  goto "Silithus" 20 26.5 radius=20 optional
  collect 20378 count=8 for=8284
  > LOOT 8 glowing Twilight Tablet Fragments from the ground in Crystal Vale; kill only what blocks access

step "KILL Twilight cultists near Twilight Post until you have 10 Encrypted Twilight Texts; aim for 20 total before the first turn-in if practical, as Ortell later needs 10 more. If drops are missing, verify the current server hotfix." when quest 8318 is active
  label: book0027
  goto "Silithus" 25.9 35 radius=20 optional
  complete 8318 when quest 8318 is active
  note: Ortell takes a separate stack of 10. Keep spare texts after the first delivery.

step "TURN IN [The Twilight Mystery] to Geologist Larksbane." when (quest 8284 is active) and quest 8284 is complete
  label: book0032
  goto "Silithus" 49.7 37.3 radius=20 optional
  turnin 8284

step "ACCEPT [The Deserter] from Geologist Larksbane." when quest 8284 is completed and quest 8285 is not completed and quest 8285 is not active
  label: book0033
  goto "Silithus" 49.7 37.3 radius=20 optional
  accept 8285

step "TURN IN [Secret Communication] to Bor Wildmane." when (quest 8318 is active) and quest 8318 is complete
  label: book0034
  goto "Silithus" 48.6 37.8 radius=20 optional
  turnin 8318

step "TURN IN [The Deserter] to Hermit Ortell in SILITHUS near Hive'Regal." when quest 8285 is active
  label: book0048
  goto "Silithus" 67.2 69.8 radius=20 optional
  turnin 8285

step "ACCEPT [The Twilight Lexicon] from Hermit Ortell." when quest 8285 is completed and quest 8279 is not completed and quest 8279 is not active
  label: book0049
  goto "Silithus" 67.2 69.8 radius=20 optional
  accept 8279

step "Southern Silithus wildlife" when (quest 8281 is active) or (quest 8278 is active)
  label: silithus_wildlife
  goto "Silithus" 50.3 57.3 radius=45 optional when quest 8281 is active
  complete 8281 when quest 8281 is active
  > Kill 20 Dredge Crushers
  goto "Silithus" 38.4 61.9 radius=45 optional when quest 8278 is active
  complete 8278 objective="Pincer Stinger" when quest 8278 is active
  > Collect 3 Stonelash Pincer Stingers
  goto "Silithus" 38.2 72.3 radius=45 optional when quest 8278 is active
  complete 8278 objective="Flayer Stinger" when quest 8278 is active
  > Collect 3 Stonelash Flayer Stingers
  complete 8278 objective="Rock Stalker Fang" when quest 8278 is active
  > Collect 3 Rock Stalker Fangs

step "KILL Twilight Keeper Exeter for Twilight Lexicon Chapter 2; clear safe cultists and retain extra Twilight Texts." when quest 8279 is active
  label: book0051
  goto "Silithus" 16 85.8 radius=20 optional
  collect 20395 count=1 for=8279
  > Collect Twilight Lexicon Chapter 2

step "KILL Twilight Keeper Mayna for Twilight Lexicon Chapter 1." when quest 8279 is active
  label: book0050
  goto "Silithus" 26.3 36.6 radius=20 optional
  collect 20394 count=1 for=8279
  > Collect Twilight Lexicon Chapter 1

step "KILL Twilight Keeper Havunth for Twilight Lexicon Chapter 3." when quest 8279 is active
  label: book0052
  goto "Silithus" 40.4 41.6 radius=20 optional
  collect 20396 count=1 for=8279
  > Collect Twilight Lexicon Chapter 3

step "TURN IN [Stepping Up Security] to Windcaller Proudhorn." when (quest 8281 is active) and quest 8281 is complete
  label: book0057
  goto "Silithus" 51.2 38.3 radius=20 optional
  turnin 8281

step "TURN IN [Noggle's Last Hope] to Beetix Ficklespragg." when (quest 8278 is active) and quest 8278 is complete
  label: book0058
  goto "Silithus" 51.6 38.6 radius=20 optional
  turnin 8278

step "USE Brann Bronzebeard's Lost Letter if it dropped during the Silithus hunt." when item 20461 >= 1 and quest 8308 is not active and quest 8308 is not completed
  label: cp78_letter_accept
  optional
  use 20461
  accept 8308
  note: Do not make a separate rare-drop search for this optional quest-starting item.

step "ACCEPT [Noggle's Lost Satchel] from Noggle Ficklespragg." when quest 8278 is completed and quest 8282 is not completed and quest 8282 is not active
  label: book0059
  goto "Silithus" 51.6 38.5 radius=20 optional
  accept 8282

step "TURN IN [The Twilight Lexicon] to Hermit Ortell." when (quest 8279 is active) and quest 8279 is complete
  label: book0053
  goto "Silithus" 67.2 69.8 radius=20 optional
  turnin 8279

step "ACCEPT [A Terrible Purpose] from Hermit Ortell." when quest 8279 is completed and quest 8287 is not completed and quest 8287 is not active
  label: book0054
  goto "Silithus" 67.2 69.8 radius=20 optional
  accept 8287

step "ACCEPT [True Believers] from Hermit Ortell." when quest 8279 is completed and quest 8323 is not completed and quest 8323 is not active
  label: book0055
  goto "Silithus" 67.2 69.8 radius=20 optional
  accept 8323

step "If fewer than 10 spare Encrypted Twilight Texts are in your bags, finish gathering them from nearby non-elite Twilight cultists; keep this first-time quest, not repeatable Still Believing." when quest 8323 is active and quest 8323 is not complete
  label: trueCollect
  goto "Silithus" 40.4 41.6 radius=20 optional
  collect 20404 count=10 for=8323

step "TURN IN [True Believers] to Hermit Ortell with 10 additional Encrypted Twilight Texts." when (quest 8323 is active) and quest 8323 is complete
  label: book0056
  goto "Silithus" 67.2 69.8 radius=20 optional
  turnin 8323

step "LOOT Noggle's Satchel at the southern ridge; avoid Deathclasp, an elite nearby. Wait for a safe opening." when quest 8282 is active
  label: book0060
  goto "Silithus" 44.6 91.4 radius=20 optional
  collect 20379 count=1 for=8282 when quest 8282 is active

step "Question Frankal Stonebridge and Rutgar Glyphshaper at Bronzebeard's Encampment for [Dearest Natalia]." when quest 8304 is active and quest 8304 is not complete
  label: cp79_natalia_complete
  goto "Silithus" 41.3 88.5 radius=20 optional
  > Speak to Frankal Stonebridge and exhaust his quest dialogue.
  complete 8304 objective=1
  > Speak to Rutgar Glyphshaper and exhaust his quest dialogue.
  complete 8304 objective=2

step "TURN IN [Brann Bronzebeard's Lost Letter] to Rutgar Glyphshaper at Bronzebeard's Encampment." when quest 8308 is active and quest 8308 is complete
  label: cp78_letter_turnin
  goto "Silithus" 41.3 88.5 radius=20 optional
  turnin 8308

step "TURN IN [Noggle's Lost Satchel] to Noggle Ficklespragg." when (quest 8282 is active) and quest 8282 is complete
  label: book0061
  goto "Silithus" 51.6 38.5 radius=20 optional
  turnin 8282

step "TURN IN [Dearest Natalia] to Commander Mar'alith." when quest 8304 is active and quest 8304 is complete
  label: cp79_natalia_turnin
  goto "Silithus" 49.2 34.2 radius=20 optional
  turnin 8304
  note: SKIP the subsequent elite hive investigation.

step "TURN IN [A Terrible Purpose] to Commander Mar'alith." when quest 8287 is active
  label: book0062
  goto "Silithus" 49.2 34.2 radius=20 optional
  turnin 8287

step "FLY Cenarion Hold to Moonglade if Umber's quest is carried or its follow-ups are active." when quest 6844 is active or quest 6845 is active or quest 1185 is active
  label: book0064
  goto "Silithus" 50.6 34.4 radius=20 optional
  fly "Moonglade"

step "TURN IN [Umber, Archivist] to Umber." when quest 6844 is active
  label: book0065
  goto "Moonglade" 44.9 35.6 radius=20 optional
  turnin 6844

step "ACCEPT [Uncovering Past Secrets] from Umber." when quest 6844 is completed and quest 6845 is not completed and quest 6845 is not active
  label: book0066
  goto "Moonglade" 44.9 35.6 radius=20 optional
  accept 6845

step "TURN IN [Uncovering Past Secrets] to Rabine Saturna." when quest 6845 is active
  label: book0067
  goto "Moonglade" 51.7 45.1 radius=20 optional
  turnin 6845

step "ACCEPT [Under the Chitin Was...] from Umber." when quest 6845 is completed and quest 1185 is not completed and quest 1185 is not active
  label: book0068
  goto "Moonglade" 44.9 35.6 radius=20 optional
  accept 1185

step "TURN IN [Under the Chitin Was...] to Umber after his dialogue." when quest 1185 is active
  label: book0069
  goto "Moonglade" 44.9 35.6 radius=20 optional
  turnin 1185

step "FLY to Cenarion Hold from your current flight master if you intend to proceed to the Silithus post-60 exploration chapter. If still in Moonglade and below 60, finish safe carried quest turn-ins before returning." when zone is not "Silithus"
  label: silithusReturn
  fly "Cenarion Hold"

step "LEVEL CHECK: If below 60, complete any remaining practical solo quests or kill normal mobs during exploration; do not count quests requiring level 60 toward reaching it. Once level 60, proceed to Chapter 28."
  label: book0063
  note: Level 60 and post-leveling handoff
  goto "Silithus" 50.6 34.4 radius=20
]])
