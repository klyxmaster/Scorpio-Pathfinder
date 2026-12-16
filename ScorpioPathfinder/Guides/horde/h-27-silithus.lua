ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 969 "Luck Be With You"
  quest 975 "Cache of Mau'ari"
  item 12334 "Frostmaul Shards"
  quest 92101 "Lifted by Legacy"
  quest 92102 "Praise"
  quest 93510 "Wake Memories"
  quest 93551 "Praise"
  quest 93567 "Ends Meet"
  item 274795 "Embroidered Scabbard"
  zone 1433 "Redridge Mountains"
  zone 1441 "Thousand Needles"
  zone 1413 "The Barrens"
  quest 84135 "Beach Bot"
  quest 84137 "Mechanical Romance"
  quest 84138 "Frosty Favors"
  quest 84146 "Red Bag Blues"
  quest 84211 "Poacher's Den"
  quest 84212 "Bookin' it Back"
  item 226856 "Guided Buoyancy Accelerant"
  quest 4291 "The Scent of Lar'korwi"
  quest 4292 "The Bait for Lar'korwi"
  quest 92020 "Hol'anyee's Big Book of Big Lizards"
  item 11568 "Torwa's Pouch"
  item 11569 "Preserved Threshadon Meat"
  item 11570 "Preserved Pheromone Mixture"
  item 11510 "Lar'korwi's Head"
  quest 97264 "Shardtooth Pulling"
  quest 97403 "Two-Headed Ravagers"
  quest 97404 "Too Bad to Bear"
  quest 92592 "Final Death"
  quest 95248 "To the Summit of Eternity"
  quest 94782 "The Western Post"
  quest 95026 "Blight No More"
  item 274411 "Survivor's Torch"
  quest 92859 "Shroud of the Winter Wilds"
  quest 93407 "A Thorn in the Paw"
  quest 93547 "A Thorny Solution"
  item 259268 "Thorn Seeds"
  quest 96991 "Trail Assist"
  quest 96979 "Sacred Refreshment"
  quest 96959 "Blademaster's Bonfires"
  quest 92017 "Cleansing Winds"
  quest 96302 "Arch Absolution"
  quest 92016 "Rootwork"
  quest 93197 "Mending Communications"
  quest 93406 "Unfrozen Deliveries"
  quest 93269 "Top of the Post"
  quest 93521 "Challenger of the Gods"
  quest 92833 "Ve'han's Fall"
  quest 5527 "A Reliquary of Purity"
  item 273801 "Incense"
  zone 2482 "Mount Hyjal"
  zone 1452 "Winterspring"
  item 12722 "Good Luck Other-Half-Charm"
  quest 1004 "The New Frontier"
  quest 1018 "The New Frontier"
  quest 4642 "Melding of Influences"
  quest 4293 "A Sample of Slime..."
  quest 4294 "... and a Batch of Ooze"
  zone 1411 "Durotar"
  zone 1420 "Tirisfal Glades"
  quest 8304 "Dearest Natalia"
  quest 8308 "Brann Bronzebeard's Lost Letter"
  quest 3444 "The Stone Circle"
  quest 4504 "Super Sticky"
  quest 3761 "Un'Goro Soil"
  quest 3782 "Morrowgrain Research"
  quest 1000 "The New Frontier"
  zone 1423 "Eastern Plaguelands"
  zone 1428 "Burning Steppes"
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

  quest 92346 "Beneath Nordrassil"

guide h-27-silithus
title: Chapter 27: Silithus (57-60)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 57-60
version: 15
next: h-28-silithus

step "If still in Eastern Plaguelands, FLY from Light's Hope Chapel to Undercity. Otherwise continue with the Undercity deliveries." when zone is "Eastern Plaguelands"
  label: book0001
  goto "Eastern Plaguelands" 70.5 47.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 80.2 57 radius=20 optional when game is classic
  fly "Undercity"

step "ACCEPT [Melding of Influences] from Chemist Fuely; take the Encased Corrupt Ooze for the later Un'Goro crossing." when level >= 48 and quest 4293 is completed and quest 4294 is completed and quest 4642 is not active and quest 4642 is not completed and zone is "Undercity"
  label: cp36_melding_retry
  goto "Undercity" 47.45 73.35 radius=20 optional
  accept 4642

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

step "SET HEARTH at Innkeeper Norman in Undercity." when game is forever and quest 93510 is active
  label: cp122_vet_uc_bind
  goto "Undercity" 67.7 37.9 radius=20 optional
  hearth set="Undercity"

step "Fly from Undercity to Flame Crest for Tinkee or the veteran’s Lake Everstill memory." when quest 4810 is active or (game is forever and quest 93510 is active)
  label: flame27
  goto "Undercity" 63.3 48.6 radius=20 optional
  fly "Flame Crest"

step "TURN IN [Return to Tinkee] to Tinkee Steamboil." when quest 4810 is active
  label: give4810
  goto "Burning Steppes" 65.2 24 radius=20 optional
  turnin 4810

step "Follow the Burning Steppes main road southeast to the Redridge pass." when game is forever and quest 93510 is active
  label: cp122_vet_lake_pass
  enter "Redridge Mountains"
  note: Follow the road through Blackrock Pass. Do not ride up into the Alliance camp at Morgan’s Vigil.

step "USE Embroidered Scabbard beside the Weathered Anchor on Lake Everstill’s south shore." when game is forever and quest 93510 is active and quest 93510 is not complete
  label: cp122_vet_lake_use
  goto "Redridge Mountains" 30.44 56.98 radius=20 optional
  use 274795 when item 274795 >= 1
  note: Stay out of hostile Lakeshire and off its bridge; approach from the lake east of town, swim south to the anchor. Do not engage guards.

step "Speak to the veteran at the Weathered Anchor; watch the memory and inspect the anchor." when game is forever and quest 93510 is active and quest 93510 is not complete
  label: cp122_vet_lake_memory
  goto "Redridge Mountains" 30.44 56.98 radius=20 optional
  complete 93510 objective=1

step "TURN IN [Wake Memories] to the Weathered Anchor." when game is forever and quest 93510 is active and quest 93510 is complete
  label: cp122_vet_lake_turn
  goto "Redridge Mountains" 30.44 56.98 radius=20 optional
  turnin 93510

step "ACCEPT [Praise] from the veteran beside the anchor." when game is forever and quest 93510 is completed and level >= 54 and quest 93551 is not active and quest 93551 is not completed
  label: cp122_vet_lake_praise
  goto "Redridge Mountains" 30.46 56.98 radius=20 optional
  accept 93551
  note: If the spirit has faded, inspect the anchor again.

step "HEARTH to Undercity from a safe spot on the southern lakeshore." when game is forever and quest 93551 is active
  label: cp122_vet_lake_hearth
  requires: cp122_vet_lake_praise
  hearth
  note: Wait safely for the hearth cooldown if necessary, away from Alliance guards.

step "Return to the Undercity flight master." when game is forever and quest 93551 is active
  label: cp122_vet_lake_uc
  requires: cp122_vet_lake_hearth
  goto "Undercity" 63.3 48.6 radius=20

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
  use 12722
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
  note: Optional: train class ranks while in Orgrimmar if needed.

step "FLY Orgrimmar  to  Thunder Bluff (Orgrimmar 45.1, 63.9)."
  label: book0009
  goto "Orgrimmar" 45.1 63.9 radius=20 optional
  fly "Thunder Bluff"

step "TURN IN [Beneath Nordrassil] to Nara Wildmane on Elder Rise if still carried." when game is forever and quest 92346 is active
  label: cp110_roots_fallback
  goto "Thunder Bluff" 75.6 31.6 radius=20 optional
  turnin 92346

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

step "ACCEPT A Donation of Runecloth from Rumstag Proudstrider if eligible and carrying 60 Runecloth." when item 14047 >= 60
  label: book0013
  goto "Thunder Bluff" 43 42.7 radius=20 optional
  optional

step "TURN IN A Donation of Runecloth to Rumstag Proudstrider with 60 Runecloth." when item 14047 >= 60
  label: book0014
  goto "Thunder Bluff" 43 42.7 radius=20 optional
  optional

step "ACCEPT [The New Frontier] from Bluff Runner Windstrider on the central rise, if offered." when quest 1000 is not active and quest 1000 is not completed and quest 1123 is not active and quest 1123 is not completed and quest 1124 is not active and quest 1124 is not completed and quest 1004 is not active and quest 1004 is not completed and quest 1018 is not active and quest 1018 is not completed
  label: cp63_newfrontier_accept
  goto "Thunder Bluff" 42.6 56.2 radius=20 optional
  accept 1000

step "TURN IN [The New Frontier] to Arch Druid Hamuul Runetotem on Elder Rise." when quest 1000 is active
  label: cp63_newfrontier_turn
  goto "Thunder Bluff" 78.6 28.5 radius=20 optional
  turnin 1000

step "TURN IN [The New Frontier] to Hamuul Runetotem if carrying this alternative introduction." when quest 1004 is active
  label: cp38_frontier_1004
  goto "Thunder Bluff" 78.6 28.5 radius=20 optional
  turnin 1004

step "TURN IN [The New Frontier] to Hamuul Runetotem if carrying this alternative introduction." when quest 1018 is active
  label: cp38_frontier_1018
  goto "Thunder Bluff" 78.6 28.5 radius=20 optional
  turnin 1018

step "ACCEPT [Rabine Saturna] from Hamuul after any Horde New Frontier introduction." when level >= 54 and (quest 1000 is completed or quest 1004 is completed or quest 1018 is completed) and quest 1123 is not active and quest 1123 is not completed and quest 1124 is not active and quest 1124 is not completed
  label: rabineFallback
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

step "FLY to Moonglade to continue the Southwind introduction." when (quest 1123 is active or (quest 1123 is completed and quest 1124 is not active and quest 1124 is not completed)) and zone is not "Moonglade"
  label: moongladeFallback
  fly "Moonglade"

step "TURN IN [Rabine Saturna] to Rabine Saturna." when quest 1123 is active
  label: rabineTurn
  goto "Moonglade" 51.7 45.1 radius=20 optional
  turnin 1123

step "ACCEPT [A Reliquary of Purity] from Rabine Saturna." when game is forever and level >= 56 and quest 5527 is not active and quest 5527 is not completed
  label: cp113_a5527
  goto "Moonglade" 51.69 45.09 radius=20 optional
  accept 5527
  note: Collect the dusty reliquary at Southwind Village on the next circuit.

step "ACCEPT [Wasteland] from Rabine Saturna if offered." when quest 1123 is completed and quest 1124 is not completed and quest 1124 is not active
  label: wasteAccept
  goto "Moonglade" 51.7 45.1 radius=20 optional
  accept 1124

step "FLY to Camp Taurajo for the Great Lift." when game is forever and quest 92101 is active
  label: cp122_vet_lift_fly
  fly "Camp Taurajo"

step "Ride south along the Gold Road to the Great Lift." when game is forever and quest 92101 is active
  label: cp122_vet_lift_road
  goto "The Barrens" 44.2 92.2 radius=20

step "Take the Great Lift down to the canyon floor." when game is forever and quest 92101 is active
  label: cp122_vet_lift_down
  goto "Thousand Needles" 31.94 24.06 radius=20
  note: Wait for the elevator and ride it down. Do not jump; the carving is between the lifts at the bottom.

step "USE Embroidered Scabbard beside the carving at the bottom of the lift." when game is forever and quest 92101 is active and quest 92101 is not complete
  label: cp122_vet_lift_use
  goto "Thousand Needles" 31.94 24.06 radius=20 optional
  use 274795 when item 274795 >= 1

step "Read the Carving and listen to the veteran’s memory." when game is forever and quest 92101 is active and quest 92101 is not complete
  label: cp122_vet_lift_read
  goto "Thousand Needles" 31.94 24.06 radius=20 optional
  complete 92101 objective=1

step "TURN IN [Lifted by Legacy] to the Carving." when game is forever and quest 92101 is active and quest 92101 is complete
  label: cp122_vet_lift_turn
  goto "Thousand Needles" 31.94 24.06 radius=20 optional
  turnin 92101

step "ACCEPT [Praise] from the Veteran of the Third War." when game is forever and level >= 54 and quest 92101 is completed and quest 92102 is not active and quest 92102 is not completed
  label: cp122_vet_lift_praise
  goto "Thousand Needles" 31.91 24.47 radius=20 optional
  accept 92102
  note: If he fades, inspect the Carving again.

step "Ride east along the canyon road to Freewind Post and use the north-side lift." when game is forever and quest 92102 is active
  label: cp122_vet_lift_freewind
  requires: cp122_vet_lift_praise
  goto "Thousand Needles" 44.9 48.9 radius=20
  goto "Thousand Needles" 45.0 49.1 radius=20
  note: Take the lift up to the flight master; do not try to climb the cliffs.

step "Fly to Freewind Post and take the east road to Mirage Raceway." when quest 1117 is active
  label: kravelTaxi
  fly "Freewind Post" when zone is not "Thousand Needles"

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

step "Fly to Gadgetzan to recover [Super Sticky] if it was missed earlier." when level >= 48 and quest 4504 is not completed and quest 4504 is not active and zone is not "Tanaris"
  label: cp40_sticky_fly
  fly "Gadgetzan"

step "ACCEPT [Super Sticky] from Tran'rek." when level >= 48 and quest 4504 is not completed and quest 4504 is not active
  label: cp40_sticky_accept
  goto "Tanaris" 51.6 26.8 radius=20 optional
  accept 4504

step "FLY to Gadgetzan for the D.E.L.T.A. expedition." when game is forever and level >= 55 and quest 84138 is not active and quest 84138 is not completed and zone is not "Tanaris"
  label: cp121_delta_fly
  fly "Gadgetzan"

step "SET HEARTH at Innkeeper Fizzgrimble." when game is forever and level >= 55 and quest 84138 is not active and quest 84138 is not completed
  label: cp121_delta_bind
  goto "Tanaris" 52.4 27.8 radius=20 optional
  hearth set="Gadgetzan"

step "Ride southeast to the coast south of Lost Rigger Cove." when game is forever and level >= 55 and quest 84138 is not active and quest 84138 is not completed
  label: cp121_delta_first_coast
  goto "Tanaris" 52.7 45.9 radius=20
  goto "Tanaris" 60.23 64.72 radius=20
  goto "Tanaris" 63 63 radius=20
  note: Approach the water at 63,63; do not cross the cliffs inland.

step "Swim south round the coastline to Land’s End Beach." when game is forever and level >= 55 and quest 84138 is not active and quest 84138 is not completed
  label: cp121_delta_first_beach
  goto "Tanaris" 59.2 91.5 radius=20
  note: Hug the coast, staying outside fatigue water, around the cliffs; go west along the southern beach to the buried mech.

step "ACCEPT [Beach Bot] from the Half-Buried Mech." when game is forever and level >= 55 and quest 84135 is not active and quest 84135 is not completed
  label: cp121_delta_accept_beach
  goto "Tanaris" 59.2 91.5 radius=20 optional
  accept 84135

step "TURN IN [Beach Bot] at the Access Hatch beside the mech." when game is forever and level >= 55 and quest 84135 is active
  label: cp121_delta_turn_beach
  goto "Tanaris" 59.3 91.6 radius=20 optional
  turnin 84135
  note: Interact with the hatch to dislodge the mech’s parts. Keep the three charges of Guided Buoyancy Accelerant.

step "ACCEPT [Mechanical Romance] from the Half-Buried Mech." when game is forever and level >= 55 and quest 84135 is completed and quest 84137 is not active and quest 84137 is not completed
  label: cp121_delta_accept_mech
  goto "Tanaris" 59.2 91.5 radius=20 optional
  accept 84137

step "USE one charge of Guided Buoyancy Accelerant while facing the offshore light." when game is forever and level >= 55 and quest 84137 is active
  label: cp121_delta_first_use
  goto "Tanaris" 59.2 91.5 radius=20 optional
  use 226856 when item 226856 >= 1
  note: If the potion is missing or expired, do not enter fatigue water. Save remaining charges for the return expedition.

step "Swim south directly toward the light, past the offshore island, and climb the oil rig ramp." when game is forever and level >= 55 and quest 84137 is active
  label: cp121_delta_first_rig
  goto "Tanaris" 59.2 99.6 radius=20 optional
  note: Use the boosted swim speed; do not detour. Go up the ramp to Sebastian Jurgens.

step "TURN IN [Mechanical Romance] to Sebastian Jurgens." when game is forever and level >= 55 and quest 84137 is active
  label: cp121_delta_turn_mech
  goto "Tanaris" 59.2 99.6 radius=20 optional
  turnin 84137

step "ACCEPT [Frosty Favors] from Sebastian Jurgens." when game is forever and level >= 55 and quest 84137 is completed and quest 84138 is not active and quest 84138 is not completed
  label: cp121_delta_accept_frost
  goto "Tanaris" 59.2 99.6 radius=20 optional
  accept 84138

step "HEARTH to Gadgetzan from the rig. Wait safely on the platform if the hearth is cooling down." when game is forever and level >= 55 and quest 84138 is active
  label: cp121_delta_hearth_first
  requires: cp121_delta_accept_frost
  hearth

step "Return to the Gadgetzan flight master." when game is forever and level >= 55 and quest 84138 is active
  label: cp121_delta_gadgetzan
  requires: cp121_delta_hearth_first
  goto "Tanaris" 51.6 25.5 radius=20

step "Fly to Marshal's Refuge for the west road to Valor's Rest." when zone is not "Un'Goro Crater"
  label: book0015
  fly "Marshal's Refuge"

step "ACCEPT [Hol'anyee's Big Book of Big Lizards] from Hol'anyee Marshal." when game is forever and level >= 55 and quest 92020 is not completed and quest 92020 is not active
  label: cp119_hyjal_book
  goto "Un'Goro Crater" 43.89 7.24 radius=20 optional
  accept 92020
  note: Carry it to Tiala Whitemane during the planned Hyjal recovery visit.

step "Follow the northern road east from Marshal's Refuge and then south along the eastern river." when game is forever and level >= 56 and quest 4291 is completed and quest 4292 is not completed
  label: cp119_lar_approach
  goto "Un'Goro Crater" 68.54 36.54 radius=20
  note: Keep to the valley floor by the river; avoid the gorilla cave and the high eastern shelf for now.

step "Follow the river south toward the southeastern entrance." when game is forever and level >= 56 and quest 4291 is completed and quest 4292 is not completed
  label: cp119_lar_south
  goto "Un'Goro Crater" 71.4 60.0 radius=20

step "ACCEPT [The Bait for Lar'korwi] from Torwa Pathfinder." when game is forever and level >= 56 and quest 4291 is completed and quest 4292 is not active and quest 4292 is not completed
  label: cp119_lar_accept
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  accept 4292

step "Approach the eastern shelf from the river." when game is forever and level >= 56 and quest 4292 is active and quest 4292 is not complete
  label: cp119_lar_ledge
  goto "Un'Goro Crater" 71.4 60.0 radius=20
  note: Follow the rising trail along the eastern wall, not the cliff face.

step "Follow the shelf past the eastern crystal pylon to the flat rock." when game is forever and level >= 56 and quest 4292 is active and quest 4292 is not complete
  label: cp119_lar_rock
  goto "Un'Goro Crater" 77.16 49.98 radius=20
  goto "Un'Goro Crater" 79.92 49.91 radius=10
  note: Clear nearby ordinary ravasaurs before beginning the summon. Do not use the bait from below the shelf.

step "USE Torwa's Pouch to take out the two bait items." when game is forever and level >= 56 and quest 4292 is active and quest 4292 is not complete and item 11568 >= 1
  label: cp119_lar_pouch
  use 11568

step "USE Preserved Threshadon Meat on the flat rock." when game is forever and level >= 56 and quest 4292 is active and quest 4292 is not complete and item 11569 >= 1
  label: cp119_lar_meat
  use 11569
  note: Apply the pheromones immediately in the next step before the carcass disappears.

step "USE Preserved Pheromone Mixture on the meat." when game is forever and level >= 56 and quest 4292 is active and quest 4292 is not complete and item 11570 >= 1
  label: cp119_lar_pheromone
  use 11570
  note: Lar'korwi approaches the rock from the west.

step "KILL Lar'korwi and LOOT Lar'korwi's Head." when game is forever and level >= 56 and quest 4292 is active and quest 4292 is not complete
  label: cp119_lar_kill
  goto "Un'Goro Crater" 79.70 49.80 radius=10 optional
  complete 4292
  > KILL 1 Lar'korwi and LOOT his head.
  note: Level 56 normal named raptor. If the bait was lost before summoning, abandon and retake from Torwa for fresh bait.

step "Retrace the eastern shelf to the river." when game is forever and level >= 56 and quest 4292 is active and quest 4292 is complete
  label: cp119_lar_exit
  requires: cp119_lar_rock
  goto "Un'Goro Crater" 77.16 49.98 radius=20
  goto "Un'Goro Crater" 71.4 60.0 radius=20
  note: Walk down the path; do not jump off the shelf.

step "TURN IN [The Bait for Lar'korwi] to Torwa Pathfinder." when game is forever and level >= 56 and quest 4292 is active and quest 4292 is complete
  label: cp119_lar_turn
  goto "Un'Goro Crater" 71.63 75.96 radius=20 optional
  turnin 4292

step "Return north along the river to Marshal's Refuge." when game is forever and quest 4292 is completed and zone is "Un'Goro Crater"
  label: cp119_lar_return
  requires: cp119_lar_approach
  goto "Un'Goro Crater" 71.4 60.0 radius=20
  goto "Un'Goro Crater" 68.54 36.54 radius=20
  goto "Un'Goro Crater" 45.2 5.8 radius=20

step "Use the Encased Corrupt Ooze on a living Primal Ooze; let them merge, kill the merged creature and loot its sample." when quest 4642 is active and quest 4642 is not complete
  label: cp36_melding_obj
  goto "Un'Goro Crater" 55.6 66.1 radius=20 optional
  use 12288
  complete 4642

step "Return to Marshal's Refuge before continuing west to Silithus." when quest 4642 is active and quest 4642 is complete
  label: cp36_melding_refuge
  goto "Un'Goro Crater" 45.2 5.8 radius=20

step "Collect 12 Super Sticky Tar from the tar beasts in northern Un'Goro." when quest 4504 is active and quest 4504 is not complete
  label: cp40_sticky_collect
  goto "Un'Goro Crater" 49.2 21.9 radius=20 optional
  complete 4504

step "Fly from Marshal's Refuge to Gadgetzan for the tar delivery." when quest 4504 is active and quest 4504 is complete
  label: cp40_sticky_delivery_fly
  goto "Un'Goro Crater" 45.2 5.8 radius=20 optional
  fly "Gadgetzan"

step "TURN IN [Super Sticky] to Tran'rek." when quest 4504 is active and quest 4504 is complete
  label: cp40_sticky_turn
  goto "Tanaris" 51.6 26.8 radius=20 optional
  turnin 4504

step "Return to Marshal's Refuge before the Silithus crossing." when zone is "Tanaris"
  label: cp40_sticky_return
  requires: cp40_sticky_delivery_fly
  fly "Marshal's Refuge"

step "Ride west from Marshal's Refuge along the road into Silithus; stop at Valor's Rest before Cenarion Hold."
  label: book0016
  goto "Silithus" 81.9 18.9 radius=20

step "TURN IN [Wasteland] to Layo Starstrike at Valor's Rest in SILITHUS." when quest 1124 is active
  label: book0035
  goto "Silithus" 81.9 18.9 radius=20 optional
  turnin 1124

step "ACCEPT [The Spirits of Southwind] from Layo Starstrike." when quest 1125 is not completed and quest 1125 is not active and quest 1124 is completed and level >= 54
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
  > KILL Tortured Druids (8) in Southwind Village.
  complete 1125 objective=2 when quest 1125 is active
  > KILL Tortured Sentinels (8).
  note: Each spirit may spawn a silithid; clear safe pulls.
  goto "Silithus" 62.7 52.7 radius=20 optional when quest 1125 is active

step "Open the Dusty Reliquary in Southwind Village." when game is forever and quest 5527 is active and quest 5527 is not complete
  label: cp113_reliquary
  goto "Silithus" 63.23 55.35 radius=20 optional
  complete 5527 objective=1
  > LOOT the Reliquary of Purity.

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
  complete 1126 when quest 1126 is active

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
  complete 8284
  > LOOT 8 glowing Twilight Tablet Fragments from the ground in Crystal Vale; kill only what blocks access

step "KILL isolated normal Twilight Avengers near Twilight Post and LOOT 10 Encrypted Twilight Texts." when quest 8318 is active
  label: book0027
  goto "Silithus" 25.9 35 radius=20 optional
  collect 20404 count=10 for=8318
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

step "ACCEPT [Dearest Natalia] from Commander Mar'alith." when level >= 58 and quest 8304 is not active and quest 8304 is not completed
  label: cp38_natalia_retry
  goto "Silithus" 49.2 34.2 radius=20 optional
  accept 8304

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
  complete 8279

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

step "ACCEPT [Dearest Natalia] from Commander Mar'alith." when level >= 58 and quest 8304 is not active and quest 8304 is not completed
  label: cp38_natalia_retry2
  goto "Silithus" 49.2 34.2 radius=20 optional
  accept 8304

step "TURN IN [The Twilight Lexicon] to Hermit Ortell." when (quest 8279 is active) and quest 8279 is complete
  label: book0053
  goto "Silithus" 67.2 69.8 radius=20 optional
  turnin 8279

step "ACCEPT [A Terrible Purpose] from Hermit Ortell." when quest 8279 is completed and quest 8287 is not completed and quest 8287 is not active
  label: book0054
  goto "Silithus" 67.2 69.8 radius=20 optional
  accept 8287

step "ACCEPT [True Believers] from Hermit Ortell." when quest 8279 is completed and quest 8323 is not completed and quest 8323 is not active and level >= 54
  label: book0055
  goto "Silithus" 67.2 69.8 radius=20 optional
  accept 8323

step "If fewer than 10 spare Encrypted Twilight Texts are in your bags, finish gathering them from nearby non-elite Twilight cultists; keep this first-time quest, not repeatable Still Believing." when quest 8323 is active and quest 8323 is not complete
  label: trueCollect
  goto "Silithus" 40.4 41.6 radius=20 optional
  collect 20404 count=10 for=8323
  complete 8323

step "TURN IN [True Believers] to Hermit Ortell with 10 additional Encrypted Twilight Texts." when (quest 8323 is active) and quest 8323 is complete
  label: book0056
  goto "Silithus" 67.2 69.8 radius=20 optional
  turnin 8323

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

step "Approach Noggle's Satchel along the path south of Bronzebeard's Encampment." when quest 8282 is active and quest 8282 is not complete
  label: cp38_satchel_path
  goto "Silithus" 41.3 88.5 radius=20
  goto "Silithus" 41 91 radius=20
  note: The ramp location is reported in Classic; verify the Forever approach if terrain differs. Avoid Deathclasp.

step "LOOT Noggle's Satchel at the southern ridge; avoid Deathclasp, an elite nearby. Wait for a safe opening." when quest 8282 is active and quest 8282 is not complete
  label: book0060
  goto "Silithus" 44.6 91.4 radius=20 optional
  collect 20379 count=1 for=8282 when quest 8282 is active
  complete 8282 when quest 8282 is active

step "Return down the same ramp to Bronzebeard's Encampment before riding north." when quest 8282 is active and quest 8282 is complete and zone is "Silithus"
  label: cp38_satchel_exit
  goto "Silithus" 41 91 radius=20
  goto "Silithus" 41.3 88.5 radius=20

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

step "FLY Cenarion Hold to Moonglade for any unfinished Southwind chain delivery." when zone is "Silithus" and (quest 5527 is active or quest 6844 is active or quest 6845 is active or quest 1185 is active or (quest 6844 is completed and quest 1185 is not completed))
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

step "TURN IN [A Reliquary of Purity] to Rabine Saturna." when game is forever and quest 5527 is active and quest 5527 is complete
  label: cp113_t5527
  goto "Moonglade" 51.69 45.09 radius=20 optional
  turnin 5527
  note: Do not accept the dungeon follow-up.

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

step "FLY to Orgrimmar for the completed Melding of Influences delivery." when quest 4642 is active and quest 4642 is complete
  label: cp36_melding_org
  fly "Orgrimmar"

step "Leave Orgrimmar for the Undercity zeppelin tower." when quest 4642 is active and quest 4642 is complete
  label: cp36_melding_tower
  goto "Durotar" 50.6 12.6 radius=20

step "Board the Undercity zeppelin and remain aboard until Tirisfal Glades." when quest 4642 is active and quest 4642 is complete
  label: cp36_melding_east
  enter "Tirisfal Glades"

step "TURN IN [Melding of Influences] to Chemist Fuely in the Undercity Apothecarium." when quest 4642 is active and quest 4642 is complete
  label: cp36_melding_turn
  goto "Undercity" 47.45 73.35 radius=20 optional
  turnin 4642

step "Board the Orgrimmar zeppelin outside Undercity to return to Kalimdor." when quest 4642 is completed and (zone is "Undercity" or zone is "Tirisfal Glades")
  label: cp36_melding_west
  goto "Tirisfal Glades" 60.6 58.9 radius=20 optional
  enter "Durotar"

step "Enter Orgrimmar for the return flight to Silithus." when quest 4642 is completed and zone is "Durotar"
  label: cp36_melding_city
  enter "Orgrimmar"

step "FLY to Cenarion Hold from your current flight master if you intend to proceed to the Silithus post-60 exploration chapter. If still in Moonglade and below 60, finish safe carried quest turn-ins before returning." when zone is not "Silithus"
  label: silithusReturn
  fly "Cenarion Hold"

step "ACCEPT [Dearest Natalia] from Commander Mar'alith." when level >= 58 and quest 8304 is not active and quest 8304 is not completed
  label: cp38_late_cp79_natalia_accept
  goto "Silithus" 49.2 34.2 radius=20 optional
  accept 8304

step "Question Frankal Stonebridge and Rutgar Glyphshaper at Bronzebeard's Encampment for [Dearest Natalia]." when quest 8304 is active and quest 8304 is not complete
  label: cp38_late_cp79_natalia_complete
  goto "Silithus" 41.3 88.5 radius=20 optional
  > Speak to Frankal Stonebridge and exhaust his quest dialogue.
  complete 8304 objective=1
  > Speak to Rutgar Glyphshaper and exhaust his quest dialogue.
  complete 8304 objective=2

step "TURN IN [Dearest Natalia] to Commander Mar'alith." when quest 8304 is active and quest 8304 is complete
  label: cp38_late_cp79_natalia_turnin
  goto "Silithus" 49.2 34.2 radius=20 optional
  turnin 8304
  note: SKIP the subsequent elite hive investigation.

step "FLY Cenarion Hold to Everlook for newly eligible Hyjal quests." when game is forever and level >= 56 and (((level >= 56 and (quest 84138 is active or quest 92020 is active or quest 96991 is not completed or quest 96959 is not completed or quest 92017 is not completed or quest 96302 is not completed or quest 92016 is not completed or quest 93197 is not completed or quest 93406 is not completed or quest 93269 is not completed or quest 92859 is not completed or (quest 97264 is not completed or quest 97403 is not completed or (level >= 57 and quest 97404 is not completed)) or (level >= 57 and quest 92592 is not completed and quest 95026 is completed and quest 94782 is completed) or (level >= 57 and (quest 93407 is not completed or quest 93547 is not completed))))) or quest 92102 is active or quest 93551 is active)
  label: cp113_recover_fly
  goto "Silithus" 50.6 34.4 radius=20 optional
  fly "Everlook"
  note: Only when the earlier Hyjal circuit was too low level. This is a deliberate recovery visit, not a grind.


step "TURN IN [Frosty Favors] to Nami by the telescope in Everlook." when game is forever and level >= 55 and quest 84138 is active
  label: cp121_delta_turn_frost
  goto "Winterspring" 61.3 36.9 radius=20 optional
  turnin 84138

step "ACCEPT [Red Bag Blues] from Nami." when game is forever and level >= 55 and quest 84138 is completed and quest 84146 is not active and quest 84146 is not completed
  label: cp121_delta_accept_bag
  goto "Winterspring" 61.3 36.9 radius=20 optional
  accept 84146
  note: Carry to the final recovery circuit. At level 58 combine the bag and components in one camp visit; below 58 still recover the bag.

step "ACCEPT [Shroud of the Winter Wilds] from Evie Whirlbrew." when game is forever and zone is "Winterspring" and (quest 92859 is not completed and quest 92859 is not active and level >= 55 and zone is "Winterspring")
  label: cp116_hjh_92859_accept
  requires: cp113_recover_fly
  goto "Winterspring" 60.80 37.80 radius=20 optional
  accept 92859
  note: For a safer ride through Darkwhisper Gorge.

step "Collect 5 Chillwind Chimaera Fur and 5 Winterspring Owl Feathers." when game is forever and zone is "Winterspring" and (quest 92859 is active and quest 92859 is not complete)
  label: cp116_hjh_92859_obj
  requires: cp113_recover_fly
  goto "Winterspring" 62.20 31.60 radius=20 optional
  complete 92859 objective=1 when quest 92859 is active
  > KILL Chillwind Chimaeras and LOOT 5 Chillwind Chimaera Fur.
  complete 92859 objective=2 when quest 92859 is active
  > KILL Winterspring Owls and LOOT 5 Winterspring Owl Feathers.
  note: Hunt owls and chimaeras north of Everlook. Chimaeras also roam near the Hidden Grove.

step "TURN IN [Shroud of the Winter Wilds] to Evie Whirlbrew." when game is forever and zone is "Winterspring" and ((quest 92859 is active) and quest 92859 is complete)
  label: cp116_hjh_92859_turnin
  requires: cp113_recover_fly
  goto "Winterspring" 60.80 37.80 radius=20 optional
  turnin 92859

step "ACCEPT [Luck Be With You] from Witch Doctor Mau'ari after returning from Hyjal." when game is forever and zone is "Winterspring" and level >= 55 and quest 92859 is completed and item 281234 >= 1 and quest 969 is not active and quest 969 is not completed and quest 975 is not active and quest 975 is not completed
  label: cp158_recovery_luck_pick
  requires: cp113_recover_fly
  goto "Winterspring" 61.92 38.30 radius=20 optional
  accept 969

step "Follow the road south to the northern rim of Frostwhisper Gorge." when game is forever and zone is "Winterspring" and quest 969 is active and quest 969 is not complete and item 281234 >= 1
  label: cp158_recovery_luck_road
  requires: cp113_recover_fly
  goto "Winterspring" 61.44 60.68 radius=20
  goto "Winterspring" 61.40 65.30 radius=20
  note: Stay on the north approach; do not enter the giant camps yet. Dismiss pets before using the shrouding potion.

step "USE Potion of Winterspring Shrouding before looting the Frostmaul Shards." when game is forever and zone is "Winterspring" and quest 969 is active and quest 969 is not complete and item 281234 >= 1
  label: cp158_recovery_luck_use
  requires: cp158_recovery_luck_road
  goto "Winterspring" 61.40 65.30 radius=20 optional
  use 281234
  note: Wait in a safe spot for the potion cooldown before using it if necessary. Confirm the shrouding buff before entering. It reduces detection for 10 minutes; it does not protect pets.

step "LOOT Frostmaul Shards from ground crystals along the rim and the northern slope." when game is forever and zone is "Winterspring" and quest 969 is active and quest 969 is not complete
  label: cp158_recovery_luck_shards
  requires: cp158_recovery_luck_use
  goto "Winterspring" 58.40 66.40 radius=20 optional
  goto "Winterspring" 60.80 68.80 radius=20 optional
  goto "Winterspring" 61.80 68.30 radius=20 optional
  goto "Winterspring" 64.30 68.20 radius=20 optional
  complete 969
  > LOOT exposed Frostmaul Shards until the quest objective is complete (current Forever quest record: 10 shards).
  note: Start on the northwestern rim and move east between exposed crystals. Do not fight giant elites. Avoid the southern rare at 63.4,70.2. If the shroud is about to expire, withdraw to the northern approach and use a spare potion when its cooldown is ready; do not enter deeper camps.

step "Retrace the northern road toward Everlook." when game is forever and zone is "Winterspring" and quest 969 is active and quest 969 is complete
  label: cp158_recovery_luck_exit
  requires: cp158_recovery_luck_road
  goto "Winterspring" 61.40 65.30 radius=20
  goto "Winterspring" 61.44 60.68 radius=20

step "TURN IN [Luck Be With You] to Witch Doctor Mau'ari." when game is forever and zone is "Winterspring" and quest 969 is active and quest 969 is complete
  label: cp158_recovery_luck_turn
  requires: cp113_recover_fly
  goto "Winterspring" 61.92 38.30 radius=20 optional
  turnin 969
  note: Do not route the repeatable E'ko buff hand-ins.

step "Follow the road north from Everlook toward the Horde encampment." when game is forever and zone is "Winterspring" and (quest 97264 is not completed or quest 97403 is not completed or (level >= 57 and quest 97404 is not completed))
  label: cp117_north_road
  requires: cp113_recover_fly
  goto "Winterspring" 58.3 23.0 radius=20
  note: Stay on the road north.

step "ACCEPT [Shardtooth Pulling] from Sarna Brownhorn." when game is forever and zone is "Winterspring" and level >= 55 and quest 97264 is not completed and quest 97264 is not active
  label: cp117_north_bear_accept
  requires: cp113_recover_fly
  goto "Winterspring" 58.3 12.9 radius=20 optional
  accept 97264

step "ACCEPT [Two-Headed Ravagers] from Rilan Howard." when game is forever and zone is "Winterspring" and level >= 55 and quest 97403 is not completed and quest 97403 is not active
  label: cp117_north_ravager_accept
  requires: cp113_recover_fly
  goto "Winterspring" 58.3 12.9 radius=20 optional
  accept 97403

step "KILL 12 Elder Shardtooth and 15 Chillwind Ravagers south of the camp." when game is forever and zone is "Winterspring" and (quest 97264 is active and quest 97264 is not complete) or (quest 97403 is active and quest 97403 is not complete)
  label: cp117_north_hunt
  requires: cp113_recover_fly
  goto "Winterspring" 59.0 24.0 radius=20 optional when quest 97264 is active
  complete 97264 when quest 97264 is active
  > KILL 12 Elder Shardtooth.
  goto "Winterspring" 57.9 22.8 radius=20 optional when quest 97403 is active
  complete 97403 objective=1 when quest 97403 is active
  > KILL 15 Chillwind Ravagers.

step "TURN IN [Shardtooth Pulling] to Sarna Brownhorn." when game is forever and zone is "Winterspring" and quest 97264 is active and quest 97264 is complete
  label: cp117_north_bear_turn
  requires: cp113_recover_fly
  goto "Winterspring" 58.3 12.9 radius=20 optional
  turnin 97264

step "TURN IN [Two-Headed Ravagers] to Rilan Howard." when game is forever and zone is "Winterspring" and quest 97403 is active and quest 97403 is complete
  label: cp117_north_ravager_turn
  requires: cp113_recover_fly
  goto "Winterspring" 58.3 12.9 radius=20 optional
  turnin 97403

step "ACCEPT [Too Bad to Bear] from Sarna Brownhorn." when game is forever and zone is "Winterspring" and level >= 57 and quest 97264 is completed and quest 97403 is completed and quest 97404 is not active and quest 97404 is not completed
  label: cp117_north_matriarch_accept
  requires: cp113_recover_fly
  goto "Winterspring" 58.3 12.9 radius=20 optional
  accept 97404

step "KILL Kuroma and Kamuro; loot both heads." when game is forever and zone is "Winterspring" and quest 97404 is active and quest 97404 is not complete
  label: cp117_north_matriarch_hunt
  requires: cp113_recover_fly
  goto "Winterspring" 59.6 11.7 radius=20 optional
  complete 97404 objective=1
  > KILL Kuroma and LOOT Kuroma's Head.
  goto "Winterspring" 59.5 11.8 radius=20 optional
  complete 97404 objective=2
  > KILL Kamuro and LOOT Kamuro's Head.
  note: Both are normal level-59 beasts and patrol together. Pull separately if possible; keep clear of other bears.

step "TURN IN [Too Bad to Bear] to Sarna Brownhorn." when game is forever and zone is "Winterspring" and quest 97404 is active and quest 97404 is complete
  label: cp117_north_matriarch_turn
  requires: cp113_recover_fly
  goto "Winterspring" 58.3 12.9 radius=20 optional
  turnin 97404

step "Follow the road south toward Everlook." when game is forever and zone is "Winterspring"
  label: cp117_north_return
  requires: cp117_north_road
  goto "Winterspring" 58.3 23.0 radius=20
  note: Continue south on the road.

step "FLY Everlook to Tainted Foothills." when game is forever and level >= 56 and (((level >= 56 and (quest 92020 is active or quest 96991 is not completed or quest 96959 is not completed or quest 92017 is not completed or quest 96302 is not completed or quest 92016 is not completed or quest 93197 is not completed or quest 93406 is not completed or quest 93269 is not completed or (level >= 57 and quest 92592 is not completed and quest 95026 is completed and quest 94782 is completed)))) or quest 92102 is active or quest 93551 is active)
  label: cp113_recover_tainted
  requires: cp113_recover_fly
  goto "Winterspring" 60.5 36.3 radius=20 optional
  fly "Tainted Foothills"


step "FLY directly to Summit of Eternity when the Cradle and bonfires are already complete." when game is forever and level >= 56 and zone is "Mount Hyjal" and (quest 96991 is completed or quest 96979 is not completed) and quest 96959 is completed and (level < 57 or quest 92592 is completed or quest 95026 is not completed or quest 94782 is not completed) and quest 92102 is not active and quest 93551 is not active
  label: cp113_recover_direct_summit
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 54.95 82.78 radius=20 optional
  fly "Summit of Eternity"

step "Follow the lower brick road south to the junction." when game is forever and level >= 56 and ((((quest 96991 is not completed and quest 96979 is completed) or quest 96959 is not completed or (level >= 57 and quest 92592 is not completed and quest 95026 is completed and quest 94782 is completed))) or quest 92102 is active or quest 93551 is active)
  label: cp113_recover_junction
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 54.92 87.06 radius=20
  note: Turn west toward Curious Crow.


step "Follow the lower road west to Curious Crow." when game is forever and level >= 56 and ((((quest 96991 is not completed and quest 96979 is completed) or quest 96959 is not completed or (level >= 57 and quest 92592 is not completed and quest 95026 is completed and quest 94782 is completed))) or quest 92102 is active or quest 93551 is active)
  label: cp113_recover_crow
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 48.3 85.7 radius=20
  note: Stay on the lower road.


step "Follow the road west, then north past Brerufa toward the Cradle." when game is forever and level >= 56 and ((((quest 96991 is not completed and quest 96979 is completed) or quest 96959 is not completed or (level >= 57 and quest 92592 is not completed and quest 95026 is completed and quest 94782 is completed))) or quest 92102 is active or quest 93551 is active)
  label: cp113_recover_brerufa
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 20.6 71.7 radius=20
  note: Follow the road to the base of Marrosis’ hill.


step "Follow the road north from Brerufa toward Elderwild." when game is forever and zone is "Mount Hyjal" and (level >= 57 and quest 92592 is not completed and quest 95026 is completed and quest 94782 is completed)
  label: cp117_final_road
  requires: cp113_recover_brerufa
  goto "Mount Hyjal" 18.8 61.8 radius=20

step "Enter Elderwild through its southern wooden gate." when game is forever and zone is "Mount Hyjal" and (level >= 57 and quest 92592 is not completed and quest 95026 is completed and quest 94782 is completed)
  label: cp117_final_gate
  requires: cp117_final_road
  goto "Mount Hyjal" 15.7 58.1 radius=10

step "ACCEPT [Final Death] from Zet'gan." when game is forever and zone is "Mount Hyjal" and (level >= 57 and quest 92592 is not completed and quest 95026 is completed and quest 94782 is completed) and quest 92592 is not active
  label: cp117_final_accept
  requires: cp117_final_gate
  goto "Mount Hyjal" 13.8 54.8 radius=20 optional
  accept 92592

step "Leave Elderwild through the southern gate." when game is forever and zone is "Mount Hyjal" and quest 92592 is active and quest 92592 is not complete
  label: cp117_final_exit
  requires: cp117_final_gate
  goto "Mount Hyjal" 15.7 58.1 radius=10

step "Follow the road east toward the ruins." when game is forever and zone is "Mount Hyjal" and quest 92592 is active and quest 92592 is not complete
  label: cp117_final_ruins_road
  requires: cp117_final_gate
  goto "Mount Hyjal" 18.8 61.8 radius=20

step "USE the Survivor's Torch at the Bone Pile." when game is forever and zone is "Mount Hyjal" and quest 92592 is active and quest 92592 is not complete
  label: cp117_final_use
  requires: cp117_final_gate
  goto "Mount Hyjal" 27.00 57.00 radius=10 optional
  use 274411
  > Defeat the summoned reanimator and LOOT the Reanimator's Amulet.
  collect 268573 count=1 for=92592
  complete 92592

step "Return along the ruins road toward Elderwild." when game is forever and zone is "Mount Hyjal" and quest 92592 is active and quest 92592 is complete
  label: cp117_final_return_road
  requires: cp117_final_gate
  goto "Mount Hyjal" 18.8 61.8 radius=20

step "Enter Elderwild by the southern gate." when game is forever and zone is "Mount Hyjal" and quest 92592 is active and quest 92592 is complete
  label: cp117_final_return_gate
  requires: cp117_final_gate
  goto "Mount Hyjal" 15.7 58.1 radius=10

step "TURN IN [Final Death] to Zet'gan." when game is forever and zone is "Mount Hyjal" and quest 92592 is active and quest 92592 is complete
  label: cp117_final_turnin
  requires: cp117_final_gate
  goto "Mount Hyjal" 13.8 54.8 radius=20 optional
  turnin 92592

step "ACCEPT [To the Summit of Eternity] from Zet'gan." when game is forever and zone is "Mount Hyjal" and quest 92592 is completed and quest 94782 is completed and quest 95026 is completed and quest 95248 is not active and quest 95248 is not completed
  label: cp117_final_delivery
  requires: cp117_final_gate
  goto "Mount Hyjal" 13.8 54.8 radius=20 optional
  accept 95248

step "Leave Elderwild through the southern gate." when game is forever and zone is "Mount Hyjal" and quest 92592 is completed
  label: cp117_final_depart
  requires: cp117_final_gate
  goto "Mount Hyjal" 15.7 58.1 radius=10

step "Follow the road east to the ruins junction." when game is forever and zone is "Mount Hyjal" and quest 92592 is completed
  label: cp117_final_depart_road
  requires: cp117_final_depart
  goto "Mount Hyjal" 18.8 61.8 radius=20

step "Ride north to the base of Marrosis’ hill." when game is forever and level >= 56 and zone is "Mount Hyjal"
  label: cp113_recover_marrosis
  requires: cp113_recover_brerufa
  goto "Mount Hyjal" 26.84 54.63 radius=20


step "USE the Embroidered Scabbard beside the broken cannon in Mourning’s Rest." when game is forever and (quest 92102 is active or quest 93551 is active)
  label: cp122_vet_cannon_use
  requires: cp113_recover_marrosis
  goto "Mount Hyjal" 27.5 50.9 radius=20 optional
  use 274795 when item 274795 >= 1
  note: Summon the veteran here. Approach from Marrosis’s hill; avoid the elite patrols.

step "Speak with the veteran at the broken cannon." when game is forever and quest 92102 is active and quest 92102 is not complete
  label: cp122_vet_meet_92102
  goto "Mount Hyjal" 27.5 50.9 radius=20 optional
  complete 92102 objective=1

step "TURN IN [Praise] to the Veteran of the Third War." when game is forever and quest 92102 is active and quest 92102 is complete
  label: cp122_vet_praise_turn_92102
  goto "Mount Hyjal" 27.5 50.9 radius=20 optional
  turnin 92102

step "Speak with the veteran at the broken cannon." when game is forever and quest 93551 is active and quest 93551 is not complete
  label: cp122_vet_meet_93551
  goto "Mount Hyjal" 27.5 50.9 radius=20 optional
  complete 93551 objective=1

step "TURN IN [Praise] to the Veteran of the Third War." when game is forever and quest 93551 is active and quest 93551 is complete
  label: cp122_vet_praise_turn_93551
  goto "Mount Hyjal" 27.5 50.9 radius=20 optional
  turnin 93551

step "ACCEPT [Ends Meet] from the Veteran of the Third War." when game is forever and level >= 56 and (quest 92102 is completed or quest 93551 is completed) and quest 93567 is not active and quest 93567 is not completed
  label: cp122_vet_ends_accept
  goto "Mount Hyjal" 27.5 50.9 radius=20 optional
  accept 93567

step "Speak to the veteran and listen to his story beside the cannon." when game is forever and quest 93567 is active and quest 93567 is not complete
  label: cp122_vet_ends_story
  goto "Mount Hyjal" 27.51 50.99 radius=20 optional
  complete 93567 objective=1

step "TURN IN [Ends Meet] to the Veteran of the Third War." when game is forever and quest 93567 is active and quest 93567 is complete
  label: cp122_vet_ends_turn
  goto "Mount Hyjal" 27.5 50.9 radius=20 optional
  turnin 93567
  note: SKIP Soldier’s Solace: the Battle Cache summons an elite Spectral Frostwyrm. Do not count Last Wishes, which follows it.

step "ACCEPT [Trail Assist] from Galvinquam Leafsyre." when game is forever and level >= 56 and ((level >= 56 and quest 96991 is not completed and quest 96991 is not active and quest 96979 is completed))
  label: cp113_recover_trail
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 32.70 53.84 radius=20 optional
  accept 96991

step "Follow the road east to the waterfall bridge." when game is forever and level >= 56 and zone is "Mount Hyjal"
  label: cp113_recover_bridge
  requires: cp113_recover_marrosis
  goto "Mount Hyjal" 42.25 51.82 radius=20
  note: Continue north toward Yashiro, avoiding elite demon patrols.


step "ACCEPT [Blademaster's Bonfires] from Yashiro." when game is forever and level >= 56 and ((level >= 56 and quest 96959 is not completed and quest 96959 is not active))
  label: cp113_recover_bonfires
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 49.30 32.70 radius=20 optional
  accept 96959

step "LIGHT the South Bonfire." when game is forever and level >= 56 and (quest 96959 is active and quest 96959 is not complete)
  label: cp113_recover_south
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 49.2 35.36 radius=10 optional
  complete 96959 objective=1


step "LIGHT the Southeast Bonfire." when game is forever and level >= 56 and (quest 96959 is active and quest 96959 is not complete)
  label: cp113_recover_east
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 54.78 39.2 radius=10 optional
  complete 96959 objective=2


step "TURN IN [Blademaster's Bonfires] to Yashiro." when game is forever and level >= 56 and (((quest 96959 is active) and quest 96959 is complete))
  label: cp113_recover_bonfires_reward
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 49.30 32.70 radius=20 optional
  turnin 96959
  note: SKIP [Yashiro's Windwalk]. Elite escort quest.

step "Follow the road east past Renalard to the summit." when game is forever and level >= 56 and zone is "Mount Hyjal"
  label: cp113_recover_renalard
  requires: cp113_recover_bridge
  goto "Mount Hyjal" 60.0 49.0 radius=20
  note: Follow the road uphill to the flight master.


step "TURN IN [Trail Assist] to Marn Euhorn." when game is forever and level >= 56 and ((quest 96991 is active))
  label: cp113_recover_trail_reward
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 68.34 46.16 radius=20 optional
  turnin 96991

step "TURN IN [To the Summit of Eternity] to Thisalee Crow." when game is forever and zone is "Mount Hyjal" and quest 95248 is active
  label: cp117_final_delivery_turn
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 69.0 50.0 radius=20 optional
  turnin 95248

step "TURN IN [Hol'anyee's Big Book of Big Lizards] to Tiala Whitemane." when game is forever and zone is "Mount Hyjal" and quest 92020 is active
  label: cp119_hyjal_book_turn
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  turnin 92020

step "ACCEPT [Cleansing Winds] from Marn Euhorn." when game is forever and level >= 56 and ((level >= 56 and quest 92017 is not completed and quest 92017 is not active))
  label: cp113_recover_winds
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 68.34 46.16 radius=20 optional
  accept 92017

step "ACCEPT [Mending Communications] from Sebelia." when game is forever and level >= 56 and ((quest 93197 is not completed and quest 93197 is not active and level >= 56))
  label: cp113_recover_mail
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 70.73 51.01 radius=20 optional
  accept 93197
  note: SKIP [Blackthorne Blackout] from Rhylin Stonethorn nearby. Requires killing an elite courier accompanied by two bodyguards. Group quest.

step "Collect 5 Grand Hippogryph Feathers." when game is forever and level >= 56 and (quest 92017 is active and quest 92017 is not complete)
  label: cp113_recover_feathers
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 74.6 44.0 radius=20 optional
  complete 92017 objective=1
  > KILL Mountain Squallclimbers and LOOT 5 Grand Hippogryph Feathers.


step "Collect 3 Oily Chimaera Hair." when game is forever and level >= 56 and (quest 92017 is active and quest 92017 is not complete)
  label: cp113_recover_hair
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 78.3 36.7 radius=20 optional
  complete 92017 objective=2
  > KILL Wildbreath Chimaeroks and LOOT 3 Oily Chimaera Hair.


step "TURN IN [Cleansing Winds] to Marn Euhorn." when game is forever and level >= 56 and (((quest 92017 is active) and quest 92017 is complete))
  label: cp113_recover_winds_reward
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 68.34 46.16 radius=20 optional
  turnin 92017

step "ACCEPT [Arch Absolution] from Marn Euhorn." when game is forever and level >= 56 and ((level >= 56 and quest 96302 is not completed and quest 96302 is not active and quest 92017 is completed))
  label: cp113_recover_arch
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 68.34 46.16 radius=20 optional
  accept 96302

step "ACCEPT [Rootwork] from Marn Euhorn." when game is forever and level >= 56 and (level >= 56 and quest 92016 is not active and quest 92016 is not completed and quest 92017 is completed)
  label: cp113_a92016
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 68.34 46.16 radius=20 optional
  accept 92016


step "Use the incense before Archimonde's remains." when game is forever and level >= 56 and ((quest 96302 is active and quest 96302 is not complete))
  label: cp113_recover_arch_obj
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 70.60 40.70 radius=10 optional
  use 273801
  complete 96302
  note: Follow the quest marker to the remains.

step "Follow the submerged root for [Rootwork]." when game is forever and level >= 56 and (quest 92016 is active and quest 92016 is not complete)
  label: cp113_recover_root
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 74.35 36.45 radius=20 optional
  complete 92016 objective=1
  note: Follow the root until credit appears, then surface.


step "TURN IN [Arch Absolution] to Marn Euhorn." when game is forever and level >= 56 and (((quest 96302 is active) and quest 96302 is complete))
  label: cp113_recover_arch_reward
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 68.34 46.16 radius=20 optional
  turnin 96302

step "TURN IN [Rootwork] to Marn Euhorn." when game is forever and level >= 56 and (quest 92016 is active and quest 92016 is complete)
  label: cp113_t92016
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 68.34 46.16 radius=20 optional
  turnin 92016


step "ACCEPT [Challenger of the Gods] from the bookshelf in Nordrassil Lodge." when game is forever and level >= 56 and ((level >= 57 and quest 93521 is not completed and quest 93521 is not active and (quest 92833 is complete or quest 92833 is completed)))
  label: cp113_recover_book
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 76.90 35.40 radius=20 optional
  note: After defeating Ve'han, inspect the bookshelf in the southeast corner of the lodge.
  accept 93521

step "TURN IN [Challenger of the Gods] to Tiala Whitemane." when game is forever and level >= 56 and ((quest 93521 is active))
  label: cp113_recover_book_reward
  requires: cp113_recover_tainted
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  turnin 93521

step "FLY Summit of Eternity to Tainted Foothills." when game is forever and level >= 56 and (level >= 56 and zone is "Mount Hyjal")
  label: cp113_recover_fly_down
  requires: cp113_recover_fly
  goto "Mount Hyjal" 68.6 44.1 radius=20 optional
  fly "Tainted Foothills"


step "FLY Tainted Foothills to Everlook." when game is forever and level >= 56 and (level >= 56 and zone is "Mount Hyjal")
  label: cp113_recover_fly_everlook
  requires: cp113_recover_fly
  goto "Mount Hyjal" 54.95 82.78 radius=20 optional
  fly "Everlook"


step "TURN IN [Mending Communications] to Innkeeper Vizzie." when game is forever and level >= 56 and ((quest 93197 is active))
  label: cp113_recover_93197_turnin
  requires: cp113_recover_fly
  goto "Winterspring" 61.30 38.80 radius=20 optional
  turnin 93197
  note: Find Innkeeper Vizzie in Everlook.

step "ACCEPT [Unfrozen Deliveries] from Innkeeper Vizzie." when game is forever and level >= 56 and ((level >= 56 and quest 93406 is not completed and quest 93406 is not active and quest 93197 is completed))
  label: cp113_recover_93406_accept
  requires: cp113_recover_fly
  goto "Winterspring" 61.30 38.80 radius=20 optional
  accept 93406

step "KILL Ice Thistle Yetis and LOOT 4 pieces of Missing Mail." when game is forever and level >= 56 and ((quest 93406 is active and quest 93406 is not complete))
  label: cp113_recover_93406_obj
  requires: cp113_recover_fly
  goto "Winterspring" 66.90 43.70 radius=20 optional
  complete 93406
  note: Search the Ice Thistle Hills east and southeast of Everlook.

step "TURN IN [Unfrozen Deliveries] to Innkeeper Vizzie." when game is forever and level >= 56 and (((quest 93406 is active) and quest 93406 is complete))
  label: cp113_recover_93406_turnin
  requires: cp113_recover_fly
  goto "Winterspring" 61.30 38.80 radius=20 optional
  turnin 93406

step "ACCEPT [Top of the Post] from Innkeeper Vizzie." when game is forever and level >= 56 and ((level >= 56 and quest 93269 is not completed and quest 93269 is not active and quest 93406 is completed))
  label: cp113_recover_93269_accept
  requires: cp113_recover_fly
  goto "Winterspring" 61.30 38.80 radius=20 optional
  accept 93269

step "FLY Everlook to Tainted Foothills." when game is forever and level >= 56 and ((quest 93269 is active or (level >= 57 and (quest 93407 is not completed or (quest 93407 is completed and quest 93547 is not completed)))))
  label: cp113_recover_post_tainted
  requires: cp113_recover_fly
  goto "Winterspring" 60.5 36.3 radius=20 optional
  fly "Tainted Foothills"


step "FLY Tainted Foothills to Summit of Eternity." when game is forever and level >= 56 and ((quest 93269 is active or (level >= 57 and (quest 93407 is not completed or (quest 93407 is completed and quest 93547 is not completed)))))
  label: cp113_recover_post_summit
  requires: cp113_recover_fly
  goto "Mount Hyjal" 54.95 82.78 radius=20 optional
  fly "Summit of Eternity"


step "TURN IN [Top of the Post] to Sebelia." when game is forever and level >= 56 and ((quest 93269 is active))
  label: cp113_recover_post_reward
  requires: cp113_recover_fly
  goto "Mount Hyjal" 70.73 51.01 radius=20 optional
  turnin 93269

step "ACCEPT [A Thorn in the Paw] from Tiala Whitemane." when game is forever and zone is "Mount Hyjal" and (quest 93407 is not completed and quest 93407 is not active and level >= 57)
  label: cp116_hjh_93407_accept
  requires: cp113_recover_post_summit
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  accept 93407

step "LOOT 18 Thorn Seeds from the shrubs around the Well of Eternity." when game is forever and zone is "Mount Hyjal" and quest 93407 is active and quest 93407 is not complete
  label: cp116_thorn_seeds
  requires: cp113_recover_post_summit
  goto "Mount Hyjal" 76.00 40.00 radius=20 optional
  complete 93407
  note: Gather the shrubs around the shore; avoid Blackthorne packs and elite patrols.

step "TURN IN [A Thorn in the Paw] to Tiala Whitemane." when game is forever and zone is "Mount Hyjal" and ((quest 93407 is active) and quest 93407 is complete)
  label: cp116_hjh_93407_turnin
  requires: cp113_recover_post_summit
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  turnin 93407

step "ACCEPT [A Thorny Solution] from Tiala Whitemane." when game is forever and zone is "Mount Hyjal" and (quest 93547 is not completed and quest 93547 is not active and quest 93407 is completed and level >= 57)
  label: cp116_hjh_93547_accept
  requires: cp113_recover_post_summit
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  accept 93547

step "Plant thorn seeds near the inn." when game is forever and zone is "Mount Hyjal" and (quest 93547 is active and quest 93547 is not complete)
  label: cp116_hjh_93547_objective1
  requires: cp113_recover_post_summit
  goto "Mount Hyjal" 70.93 48.31 radius=20 optional
  use 259268
  complete 93547 objective=1

step "Plant thorn seeds near the storage tower." when game is forever and zone is "Mount Hyjal" and (quest 93547 is active and quest 93547 is not complete)
  label: cp116_hjh_93547_objective2
  requires: cp113_recover_post_summit
  goto "Mount Hyjal" 69.34 45.27 radius=20 optional
  use 259268
  complete 93547 objective=2

step "Plant thorn seeds near the trees." when game is forever and zone is "Mount Hyjal" and (quest 93547 is active and quest 93547 is not complete)
  label: cp116_hjh_93547_objective3
  requires: cp113_recover_post_summit
  goto "Mount Hyjal" 69.93 48.01 radius=20 optional
  use 259268
  complete 93547 objective=3

step "TURN IN [A Thorny Solution] to Tiala Whitemane." when game is forever and zone is "Mount Hyjal" and ((quest 93547 is active) and quest 93547 is complete)
  label: cp116_hjh_93547_turnin
  requires: cp113_recover_post_summit
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  turnin 93547

step "FLY Summit of Eternity to Tainted Foothills." when game is forever and level >= 56 and (level >= 56 and zone is "Mount Hyjal")
  label: cp113_recover_post_down
  requires: cp113_recover_fly
  goto "Mount Hyjal" 68.6 44.1 radius=20 optional
  fly "Tainted Foothills"


step "FLY Tainted Foothills to Everlook." when game is forever and level >= 56 and (level >= 56 and zone is "Mount Hyjal")
  label: cp113_recover_post_everlook
  requires: cp113_recover_fly
  goto "Mount Hyjal" 54.95 82.78 radius=20 optional
  fly "Everlook"


step "FLY Everlook to Cenarion Hold." when game is forever and level >= 56 and (level >= 56 and zone is "Winterspring")
  label: cp113_recover_return_silithus
  requires: cp113_recover_fly
  goto "Winterspring" 60.5 36.3 radius=20 optional
  fly "Cenarion Hold"

step "ACCEPT [Secret Communication] from Bor Wildmane." when game is forever and zone is "Silithus" and level >= 57 and quest 8318 is not completed and quest 8318 is not active
  label: cp116_secret_accept
  goto "Silithus" 48.6 37.8 radius=20 optional
  accept 8318

step "KILL isolated normal Twilight Avengers and LOOT 10 Encrypted Twilight Texts." when game is forever and quest 8318 is active and quest 8318 is not complete
  label: cp116_secret_collect
  goto "Silithus" 25.9 35.0 radius=20 optional
  collect 20404 count=10 for=8318
  complete 8318
  note: Use any spare texts already in your bags; avoid Twilight Prophets and elite patrols.

step "TURN IN [Secret Communication] to Bor Wildmane." when game is forever and quest 8318 is active and quest 8318 is complete
  label: cp116_secret_turnin
  goto "Silithus" 48.6 37.8 radius=20 optional
  turnin 8318

step "ACCEPT [Dearest Natalia] from Commander Mar'alith, now eligible at 58." when game is forever and level >= 58 and quest 8304 is not active and quest 8304 is not completed
  label: cp119_natalia_accept
  goto "Silithus" 49.2 34.2 radius=20 optional
  accept 8304

step "Ride south toward Bronzebeard's Encampment, avoiding the hives." when game is forever and quest 8304 is active and quest 8304 is not complete
  label: cp119_natalia_road
  goto "Silithus" 49.0 58.0 radius=20
  goto "Silithus" 42.0 74.0 radius=20
  note: Keep to open desert and avoid Hive'Zora to the west and Hive'Regal to the east.

step "SPEAK with Frankal Stonebridge and finish his conversation about Natalia." when game is forever and quest 8304 is active and quest 8304 is not complete
  label: cp119_natalia_frankal
  goto "Silithus" 40.8 88.9 radius=20 optional
  complete 8304 objective=1

step "SPEAK with Rutgar Glyphshaper and finish his conversation about Natalia." when game is forever and quest 8304 is active and quest 8304 is not complete
  label: cp119_natalia_rutgar
  goto "Silithus" 41.3 88.5 radius=20 optional
  complete 8304 objective=2

step "Return north through the open desert to Cenarion Hold." when game is forever and quest 8304 is active and quest 8304 is complete
  label: cp119_natalia_return
  requires: cp119_natalia_road
  goto "Silithus" 42.0 74.0 radius=20
  goto "Silithus" 49.0 58.0 radius=20

step "TURN IN [Dearest Natalia] to Commander Mar'alith." when game is forever and quest 8304 is active and quest 8304 is complete
  label: cp119_natalia_turn
  goto "Silithus" 49.2 34.2 radius=20 optional
  turnin 8304
  note: Leave the hive investigation follow-ups for groups; they require elite enemies or entering elite hives.

step "SET HEARTH at Calandrath in Cenarion Hold before the final courier trips." when game is forever and level < 60 and zone is "Silithus"
  label: cp167_h_final_bind
  goto "Silithus" 51.9 39.2 radius=20 optional
  hearth set="Cenarion Hold"

step "SET HEARTH at Calandrath in the Cenarion Hold inn." when game is forever and level >= 55 and (quest 84146 is active or (level >= 58 and (quest 84211 is active or (quest 84146 is completed and quest 84211 is not completed))))
  label: cp121_delta_bind_silithus
  goto "Silithus" 51.9 39.2 radius=20 optional
  hearth set="Cenarion Hold"

step "FLY Cenarion Hold to Orgrimmar." when game is forever and level >= 55 and (quest 84146 is active or (level >= 58 and (quest 84211 is active or (quest 84146 is completed and quest 84211 is not completed))))
  label: cp121_delta_org
  goto "Silithus" 50.6 34.4 radius=20 optional
  fly "Orgrimmar"

step "Leave Orgrimmar for the Undercity zeppelin tower." when game is forever and level >= 55 and (quest 84146 is active or (level >= 58 and (quest 84211 is active or (quest 84146 is completed and quest 84211 is not completed))))
  label: cp121_delta_east_tower
  goto "Durotar" 50.6 12.6 radius=20

step "Board the Undercity zeppelin and stay aboard until Tirisfal Glades." when game is forever and level >= 55 and (quest 84146 is active or (level >= 58 and (quest 84211 is active or (quest 84146 is completed and quest 84211 is not completed))))
  label: cp121_delta_east_ship
  enter "Tirisfal Glades"

step "Enter Undercity and use the lift to the flight master." when game is forever and level >= 55 and (quest 84146 is active or (level >= 58 and (quest 84211 is active or (quest 84146 is completed and quest 84211 is not completed))))
  label: cp121_delta_east_uc
  goto "Undercity" 63.3 48.6 radius=20

step "FLY to Flame Crest." when game is forever and level >= 55 and (quest 84146 is active or (level >= 58 and (quest 84211 is active or (quest 84146 is completed and quest 84211 is not completed))))
  label: cp121_delta_flame
  fly "Flame Crest"

step "Ride southwest to the mountain path; follow it northwest up to the poacher camp." when game is forever and level >= 55 and (quest 84146 is active or (level >= 58 and (quest 84211 is active or (quest 84146 is completed and quest 84211 is not completed))))
  label: cp121_delta_camp
  goto "Burning Steppes" 59 29 radius=20
  goto "Burning Steppes" 53 24.4 radius=20
  note: Climb the path from 59,29; do not try to climb the steep mountain directly.

step "TURN IN [Red Bag Blues] at the Red Bag on the table." when game is forever and level >= 55 and quest 84146 is active
  label: cp121_delta_turn_bag
  goto "Burning Steppes" 53 24.4 radius=20 optional
  turnin 84146

step "ACCEPT [Poacher’s Den] from the same Red Bag." when game is forever and level >= 58 and quest 84146 is completed and quest 84211 is not active and quest 84211 is not completed
  label: cp121_delta_accept_poach
  goto "Burning Steppes" 53 24.4 radius=20 optional
  accept 84211

step "COLLECT telescope components for [Poacher’s Den]." when game is forever and level >= 58 and quest 84211 is active and quest 84211 is not complete
  label: cp121_delta_parts
  goto "Burning Steppes" 52.5 25.1 radius=20 optional
  goto "Burning Steppes" 51.6 29.5 radius=20 optional
  goto "Burning Steppes" 51.1 29.9 radius=20 optional
  complete 84211 objective=1
  > COLLECT 5 Vertically Composited Patch Hampler.
  complete 84211 objective=2
  > COLLECT 5 Brass-fitted Flam-Tamp Flange.
  note: Collect both sets while circling the camp; one Hampler is supplied at acceptance. Pick up loose parts and loot normal Blackrock Bootleggers and Sulfuron Smugglers as needed. Avoid elite Firesworn.

step "Below 58: leave the poacher camp by the mountain path and return to Flame Crest." when game is forever and level < 58 and quest 84146 is completed
  label: cp121_delta_low_exit
  requires: cp121_delta_turn_bag
  goto "Burning Steppes" 59 29 radius=20
  goto "Burning Steppes" 65.7 24.2 radius=20
  note: Poacher's Den is unavailable until level 58. Return safely; do not grind to unlock it.

step "HEARTH to Cenarion Hold from Flame Crest." when game is forever and level < 58 and quest 84146 is completed
  label: cp121_delta_low_hearth
  requires: cp121_delta_low_exit
  hearth

step "Return to Cenarion Hold flight master." when game is forever and level < 58 and quest 84146 is completed
  label: cp121_delta_low_end
  requires: cp121_delta_low_hearth
  goto "Silithus" 50.6 34.4 radius=20

step "Return down the mountain path to the Flame Crest flight master." when game is forever and level >= 58 and quest 84211 is active
  label: cp121_delta_return_path
  goto "Burning Steppes" 53 24.4 radius=20
  goto "Burning Steppes" 59 29 radius=20
  goto "Burning Steppes" 65.7 24.2 radius=20

step "FLY Flame Crest to Undercity." when game is forever and level >= 58 and quest 84211 is active
  label: cp121_delta_return_uc
  fly "Undercity"

step "Exit Undercity; board the Orgrimmar zeppelin at the Tirisfal tower." when game is forever and level >= 58 and quest 84211 is active
  label: cp121_delta_west_ship
  goto "Tirisfal Glades" 60.6 58.9 radius=20 optional
  enter "Durotar"

step "Enter Orgrimmar for the flight to Everlook." when game is forever and level >= 58 and quest 84211 is active
  label: cp121_delta_west_org
  enter "Orgrimmar"

step "FLY Orgrimmar to Everlook." when game is forever and level >= 58 and quest 84211 is active
  label: cp121_delta_return_nami
  fly "Everlook"

step "TURN IN [Poacher’s Den] to Nami at Everlook." when game is forever and level >= 58 and quest 84211 is active
  label: cp121_delta_turn_poach
  goto "Winterspring" 61.3 36.9 radius=20 optional
  turnin 84211

step "ACCEPT [Bookin’ it Back] from Nami." when game is forever and level >= 58 and quest 84211 is completed and quest 84212 is not active and quest 84212 is not completed
  label: cp121_delta_accept_book
  goto "Winterspring" 61.3 36.9 radius=20 optional
  accept 84212
  note: Keep Fantastic Inventions for Jurgens.

step "FLY to Gadgetzan for the second rig visit." when game is forever and level >= 58 and quest 84212 is active
  label: cp121_delta_final_fly
  fly "Gadgetzan"

step "Ride southeast to the coast south of Lost Rigger Cove." when game is forever and level >= 58 and quest 84212 is active
  label: cp121_delta_final_coast
  goto "Tanaris" 52.7 45.9 radius=20
  goto "Tanaris" 60.23 64.72 radius=20
  goto "Tanaris" 63 63 radius=20
  note: Approach the water at 63,63; do not cross the cliffs inland.

step "Swim south round the coastline to Land’s End Beach." when game is forever and level >= 58 and quest 84212 is active
  label: cp121_delta_final_beach
  goto "Tanaris" 59.2 91.5 radius=20
  note: Hug the coast, staying outside fatigue water, around the cliffs; go west along the southern beach to the buried mech.

step "USE one charge of Guided Buoyancy Accelerant while facing the offshore light." when game is forever and level >= 58 and quest 84212 is active
  label: cp121_delta_final_use
  goto "Tanaris" 59.2 91.5 radius=20 optional
  use 226856 when item 226856 >= 1
  note: If the potion is missing or expired, do not enter fatigue water. Save remaining charges for the return expedition.

step "Swim south directly toward the light, past the offshore island, and climb the oil rig ramp." when game is forever and level >= 58 and quest 84212 is active
  label: cp121_delta_final_rig
  goto "Tanaris" 59.2 99.6 radius=20 optional
  note: Use the boosted swim speed; do not detour. Go up the ramp to Sebastian Jurgens.

step "TURN IN [Bookin’ it Back] to Sebastian Jurgens." when game is forever and level >= 58 and quest 84212 is active
  label: cp121_delta_turn_book
  goto "Tanaris" 59.2 99.6 radius=20 optional
  turnin 84212
  note: Skip Rift Away, the group fight.

step "HEARTH to Cenarion Hold from the rig." when game is forever and level >= 58 and quest 84212 is completed
  label: cp121_delta_hearth_final
  requires: cp121_delta_turn_book
  hearth
  note: Wait safely on the platform if cooldown is active.

step "Return to the Cenarion Hold flight master." when game is forever and level >= 58 and quest 84212 is completed
  label: cp121_delta_end
  requires: cp121_delta_hearth_final
  goto "Silithus" 50.6 34.4 radius=20

step "USE Hearthstone to return to Cenarion Hold after the last courier reward." when game is forever and level < 60 and zone is not "Silithus"
  label: cp167_h_final_hearth
  use 6948
  enter "Silithus"
  note: Wait safely for the cooldown if needed. Your hearth was set at Calandrath. Do not start the hunt in a capital city.

step "Ride west from Cenarion Hold toward the central Twilight camp." when game is forever and level < 60
  label: cp167_h_final_approach
  goto "Silithus" 40.4 41.6 radius=20
  note: Stay on the desert surface. Approach isolated cultists from outside the camp.

step "KILL normal Twilight Avengers until level 60." when game is forever and level < 60
  label: cp167_h_final_grind
  goto "Silithus" 39.72 40.81 radius=20 optional
  grind 60
  note: Work the camp perimeter clockwise: 39.72,40.81; 42.03,43.64; 40.69,44.35; 39.93,44.92; 37.81,44.38; 38.09,43.60; back to 39.72,40.81. Pull one ordinary Twilight Avenger at a time. Avoid wind stones, named Keepers, summoned elementals and elite patrols. Wait for respawns if necessary. Stop immediately at level 60; no fixed kill quota or XP buff is required.

step "Return to Cenarion Hold at level 60." when game is forever and level >= 60 and zone is "Silithus"
  label: cp167_h_final_return
  goto "Silithus" 50.6 34.4 radius=20

step "LEVEL CHECK: Reach 60 before proceeding to Chapter 28. If below 60, finish available solo quests first." when game is classic
  label: book0063
  note: Unresolved XP progression checkpoint. Do not count level-60 quests toward reaching level 60. If quests are exhausted, the remaining deficit is not yet solved by this guide.
  goto "Silithus" 50.6 34.4 radius=20
  grind 60
]])
