ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1439 "Darkshore"
  item 11955 "Bag of Empty Ooze Containers"
  item 11953 "Empty Pure Sample Jar"
  item 20404 "Encrypted Twilight Text"
  item 14047 "Runecloth"
  quest 7805 "A Donation of Runecloth"
  quest 7811 "A Donation of Runecloth"
  quest 9415 "Report to Marshal Bluewall"
  quest 8343 "Goldleaf's Discovery"
  zone 1425 "The Hinterlands"
  quest 2662 "Noggenfogger Elixir"
  quest 2661 "Delivery for Marin"
  quest 2641 "Sprinkle's Secret Ingredient"
  quest 8323 "True Believers"
  quest 1124 "Wasteland"
  quest 1185 "Under the Chitin Was..."
  quest 6845 "Uncovering Past Secrets"
  quest 8321 "Vyral the Vile"
  quest 8320 "Twilight Geolords"
  quest 8282 "Noggle's Lost Satchel"
  quest 6844 "Umber, Archivist"
  quest 1126 "Hive in the Tower"
  quest 4450 "Ledger from Tanaris"
  quest 4513 "A Little Slime Goes a Long Way"
  quest 4512 "A Little Slime Goes a Long Way"
  zone 1446 "Tanaris"
  zone 1449 "Un'Goro Crater"
  zone 1422 "Western Plaguelands"
  zone 1445 "Dustwallow Marsh"
  zone 1423 "Eastern Plaguelands"
  zone 1455 "Ironforge"
  zone 1450 "Moonglade"
  zone 1451 "Silithus"
  zone 1437 "Wetlands"
  quest 1125 "The Spirits of Southwind"
  quest 8275 "Taking Back Silithus"
  quest 8277 "Deadly Desert Venom"
  quest 8278 "Noggle's Last Hope"
  quest 8279 "The Twilight Lexicon"
  quest 8280 "Securing the Supply Lines"
  quest 8281 "Stepping Up Security"
  quest 8284 "The Twilight Mystery"
  quest 8285 "The Deserter"
  quest 8287 "A Terrible Purpose"
  quest 8318 "Secret Communication"

guide a-37-silithus
title: Chapter 37: Silithus (58-60)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 58-60
version: 8

step "GO TO the flight master for Aerie Peak." when (zone is "Western Plaguelands") and (quest 2641 is active and quest 2641 is not complete)
  label: fp_1937a
  goto "Western Plaguelands" 42.9 85.1 radius=20

step "FLY to Aerie Peak."
  label: book1937a
  requires: fp_1937a
  fly "Aerie Peak" when zone is not "The Hinterlands"
  enter "The Hinterlands"

step "GO TO the flight master for Aerie Peak." when (zone is "Ironforge") and (quest 2641 is active and quest 2641 is not complete)
  label: fp_spf37_aerie_from_ironforge
  goto "Ironforge" 55.5 47.7 radius=20

step "FLY to Aerie Peak."
  label: spf37_aerie_from_ironforge
  requires: fp_spf37_aerie_from_ironforge
  fly "Aerie Peak" when zone is not "The Hinterlands"
  enter "The Hinterlands"

step "Land at Aerie Peak before leaving the mountain." when (zone in ("Western Plaguelands", "Ironforge", "The Hinterlands")) and (quest 2641 is active and quest 2641 is not complete)
  label: spf37_aerie_arrival
  goto "The Hinterlands" 11.1 46.1 radius=20

step "LOOT Violet Tragan underwater in Valorwind Lake." when (zone in ("Western Plaguelands", "Ironforge", "The Hinterlands")) and (quest 2641 is active and quest 2641 is not complete)
  label: book1937b
  goto "The Hinterlands" 40.6 59.7 radius=20 optional
  complete 2641
  note: From Aerie Peak, follow the main road east and turn south toward Valorwind Lake.

step "RETURN to Guthrum Thunderfist at Aerie Peak." when zone is "The Hinterlands"
  label: book1937c
  goto "The Hinterlands" 11.1 46.1 radius=20

step "FLY to Ironforge."
  label: spf37_aerie_to_ironforge
  requires: book1937c
  fly "Ironforge" when zone is not "Ironforge"
  enter "Ironforge"

step "GO TO the Chillwind Camp flight master." when zone is "Western Plaguelands"
  label: chillwind_fp
  goto "Western Plaguelands" 42.9 85.1 radius=20

step "FLY to Ironforge."
  label: book1937
  requires: chillwind_fp
  fly "Ironforge" when zone is not "Ironforge"
  enter "Ironforge"

step "Arrive in Ironforge." when zone in ("Western Plaguelands", "Ironforge", "The Hinterlands")
  label: spf37_ironforge_arrival
  enter "Ironforge"

step "ACCEPT [Taking Back Silithus] from Cenarion Emissary Jademoon." when (zone is "Ironforge") and (quest 8275 is not active and quest 8275 is not completed and quest 8280 is not active and quest 8280 is not completed)
  label: book1938
  goto "Ironforge" 58.5 47.3 radius=20 optional
  accept 8275
  note: If you already started the Cenarion Hold campaign and Jademoon has no quest, continue.

step "ACCEPT [A Donation of Runecloth] from Mistina Steelshield." when (zone is "Ironforge" and item 14047 >= 60 and quest 7802 is completed and quest 7803 is completed and quest 7804 is completed) and (quest 7805 is not active and quest 7805 is not completed)
  label: book1939
  optional
  goto "Ironforge" 43.2 31.6 radius=20 optional
  accept 7805
  note: Optional. Spend 60 Runecloth only if you want the reputation. Otherwise press Next.

step "TURN IN [A Donation of Runecloth] to Mistina Steelshield." when (zone is "Ironforge") and (quest 7805 is complete)
  label: book1940
  goto "Ironforge" 43.2 31.6 radius=20 optional
  turnin 7805

step "ACCEPT [A Donation of Runecloth] from Bubulo Acerbus." when (zone is "Ironforge" and item 14047 >= 60 and quest 7807 is completed and quest 7808 is completed and quest 7809 is completed) and (quest 7811 is not active and quest 7811 is not completed)
  label: book1941
  optional
  goto "Ironforge" 74.1 48.2 radius=20 optional
  accept 7811
  note: Optional. Spend 60 Runecloth only if you want the reputation. Otherwise press Next.

step "TURN IN [A Donation of Runecloth] to Bubulo Acerbus." when (zone is "Ironforge") and (quest 7811 is complete)
  label: book1942
  goto "Ironforge" 74.1 48.2 radius=20 optional
  turnin 7811

step "TURN IN [A Little Slime Goes a Long Way] to Laris Geardawdle. [IF COMPLETED]" when (zone is "Ironforge") and (quest 4512 is complete)
  label: book1943
  goto "Ironforge" 75.8 23.4 radius=20 optional
  turnin 4512

step "ACCEPT [A Little Slime Goes a Long Way] (pure samples) from Laris." when (zone is "Ironforge") and (quest 4512 is completed and quest 4513 is not active and quest 4513 is not completed)
  label: book1944
  goto "Ironforge" 75.8 23.4 radius=20 optional
  accept 4513
  note: Keep the bag of containers for Un'Goro.

step "GO TO Gryth Thurden in the Great Forge." when zone is "Ironforge"
  label: menethil_fp
  goto "Ironforge" 55.5 47.7 radius=20

step "FLY to Menethil Harbor."
  label: book1946
  requires: menethil_fp
  fly "Menethil Harbor" when zone is not "Wetlands"
  enter "Wetlands"

step "GO TO the southern pier for Theramore." when zone is "Wetlands"
  label: book1947
  goto "Wetlands" 5.0 63.5 radius=20
  note: Confirm Theramore with the dock crew. If the boat docks away from the marker, board it and press Next once.

step "SAIL to Theramore and disembark at the dock."
  label: spf37_theramore_arrival
  requires: book1947
  enter "Dustwallow Marsh"

step "GO TO Baldruc at Theramore." when zone is "Dustwallow Marsh"
  label: book1948
  goto "Dustwallow Marsh" 67.5 51.3 radius=20
  note: Open the flight map to refresh known routes. Rabine in Moonglade offers [Wasteland] if you missed it.

step "Use the Moonglade connection for the missing Wasteland quest." when (zone is "Dustwallow Marsh") and (quest 1124 is not active and quest 1124 is not completed and taxi "Moonglade" is known)
  label: rabine_detour
  enter "Dustwallow Marsh"

step "FLY to Moonglade."
  label: wasteland_flight
  requires: rabine_detour
  fly "Moonglade" when zone is not "Moonglade"
  enter "Moonglade"
  note: Pick up the missing Southwind introduction before heading south. Change flights as needed.

step "ACCEPT [Wasteland] from Rabine Saturna." when (zone is "Moonglade") and (quest 1124 is not active and quest 1124 is not completed)
  label: wasteland_pickup
  goto "Moonglade" 51.7 45.1 radius=20 optional
  accept 1124
  note: Keep the letter for Layo at the entrance to Silithus.

step "RETURN to Sindrayl at the Alliance flight point." when zone is "Moonglade"
  label: moonglade_depart
  goto "Moonglade" 48.0 67.3 radius=20

step "Use the known flight path straight to Cenarion Hold." when zone in ("Dustwallow Marsh", "Moonglade") and taxi "Cenarion Hold" is known and quest 1124 is completed and quest 1125 is completed and quest 1126 is completed and (quest 6844 is active or quest 6844 is completed) and quest 4513 is not active and quest 4450 is not complete and quest 2641 is not active and quest 2661 is not active and quest 2662 is not active and (quest 2641 is not completed or quest 2662 is completed)
  label: direct_origin
  enter "Dustwallow Marsh" when zone is "Dustwallow Marsh"
  enter "Moonglade" when zone is "Moonglade"

step "FLY to Cenarion Hold."
  label: direct_hold
  requires: direct_origin
  fly "Cenarion Hold" when zone is not "Silithus"
  enter "Silithus"

step "Continue south by flight path." when zone in ("Dustwallow Marsh", "Moonglade")
  label: tanaris_origin
  enter "Dustwallow Marsh" when zone is "Dustwallow Marsh"
  enter "Moonglade" when zone is "Moonglade"

step "FLY to Gadgetzan."
  label: spf37_gadgetzan_fly
  requires: tanaris_origin
  fly "Gadgetzan" when zone is not "Tanaris"
  enter "Tanaris"
  note: Use connecting flights if necessary. If Gadgetzan is unknown, follow the road west from Theramore, then south through the Barrens and Thousand Needles.

step "Land beside Bera Stonehammer at Gadgetzan." when zone is "Tanaris"
  label: spf37_gadgetzan_arrival
  goto "Tanaris" 51.0 29.3 radius=20

step "TURN IN [Ledger from Tanaris] to Krinkle Goodsteel if all four objectives are complete." when (zone is "Tanaris") and (quest 4450 is complete)
  label: book1948a
  goto "Tanaris" 51.5 28.8 radius=20 optional
  turnin 4450

step "TURN IN [Sprinkle's Secret Ingredient] to Sprinkle" when (zone is "Tanaris") and (quest 2641 is complete)
  label: book1948d
  goto "Tanaris" 51.1 26.9 radius=20 optional
  turnin 2641

step "ACCEPT [Delivery for Marin] from Sprinkle" when (zone is "Tanaris") and (quest 2641 is completed and quest 2661 is not completed and quest 2661 is not active)
  label: book1948e
  goto "Tanaris" 51.1 26.9 radius=20 optional
  accept 2661

step "TURN IN [Delivery for Marin] to Marin Noggenfogger" when (zone is "Tanaris") and (quest 2661 is active)
  label: book1948f
  goto "Tanaris" 51.8 28.7 radius=20 optional
  turnin 2661

step "ACCEPT [Noggenfogger Elixir] from Marin" when (zone is "Tanaris") and (quest 2661 is completed and quest 2662 is not completed and quest 2662 is not active)
  label: book1948g
  goto "Tanaris" 51.8 28.7 radius=20 optional
  accept 2662

step "TURN IN [Noggenfogger Elixir] to Marin" when (zone is "Tanaris") and (quest 2662 is active)
  label: book1948h
  goto "Tanaris" 51.8 28.7 radius=20 optional
  turnin 2662

step "GO TO Bera Stonehammer south of town." when zone is "Tanaris"
  label: gadgetzan_return
  goto "Tanaris" 51.0 29.3 radius=20

step "FLY to Marshal's Refuge."
  label: book1948b
  requires: gadgetzan_return
  fly "Marshal's Refuge" when zone is not "Un'Goro Crater"
  enter "Un'Goro Crater"
  note: If unavailable, ride southwest to the crater pass at Tanaris 27, 57. Follow the eastern rim north to the refuge.

step "GO TO Gryfe at Marshal's Refuge." when zone is "Un'Goro Crater"
  label: refuge_land
  goto "Un'Goro Crater" 45.2 5.9 radius=20
  note: Learn the flight path if you came overland. Leave by the south trail.

step "Collect pure samples from dead Un'Goro oozes." when (zone is "Un'Goro Crater") and (quest 4513 is active and quest 4513 is not complete)
  label: book1948c
  goto "Un'Goro Crater" 31 33 radius=20 optional
  use 11955 when item 11955 >= 1 and item 11953 < 1
  use 11953 when item 11953 >= 1
  complete 4513
  > FILL 10 Pure Sample Jars.
  note: Open the bag first. Kill Glutinous Oozes one at a time and use an empty jar on each corpse.

step "Follow the northwest wall to the ramp up to Silithus." when zone is "Un'Goro Crater"
  label: crater_ramp
  goto "Un'Goro Crater" 29.0 22.0 radius=20
  note: Climb the winding trail west. [Wasteland] from Rabine in Moonglade unlocks Southwind.

step "Stay on the trail into Silithus." when zone is "Un'Goro Crater"
  label: crater_crossing
  enter "Silithus"

step "Follow the road to the Valor's Rest graveyard." when quest 1124 is active or (quest 1124 is completed and quest 1125 is not active and quest 1125 is not completed)
  label: book1949
  goto "Silithus" 81.9 18.9 radius=20

step "TURN IN [Wasteland] to Layo Starstrike. [IF CARRIED]" when quest 1124 is active
  label: book1971
  goto "Silithus" 81.9 18.9 radius=20 optional
  turnin 1124

step "ACCEPT [The Spirits of Southwind] from Layo Starstrike." when (quest 1125 is not completed and quest 1125 is not active) and quest 1124 is completed
  label: book1972
  goto "Silithus" 81.9 18.9 radius=20 optional
  accept 1125

step "Follow the main road west to Cenarion Hold." when taxi "Cenarion Hold" is not known
  label: hold_approach
  goto "Silithus" 51.2 38.3 radius=20
  note: Stay on the surface. Avoid the tunnels to the north.

step "TURN IN [Taking Back Silithus] to Windcaller Proudhorn." when quest 8275 is active
  label: book1951
  goto "Silithus" 51.2 38.3 radius=20 optional
  turnin 8275

step "ACCEPT [Securing the Supply Lines] from Windcaller Proudhorn." when quest 8280 is not completed and quest 8280 is not active
  label: book1952
  goto "Silithus" 51.2 38.3 radius=20 optional
  accept 8280
  note: SKIP [WANTED: Deathclasp, Terror of the Sands] on the poster. Elite target.

step "ACCEPT [Deadly Desert Venom] from Beetix Ficklespragg." when quest 8277 is not completed and quest 8277 is not active
  label: book1953
  goto "Silithus" 51.6 38.6 radius=20 optional
  accept 8277
  note: SKIP [Desert Recipe] and [Kitchen Assistance] from Calandrath. Cooking quests.

step "ACCEPT [The Twilight Mystery] from Geologist Larksbane." when quest 8284 is not completed and quest 8284 is not active
  label: book1954
  goto "Silithus" 49.7 37.3 radius=20 optional
  accept 8284
  note: SKIP [What Tomorrow Brings]. Level 60 raid chain. SKIP [Allegiance to Cenarion Circle] for repeatable reputation.

step "ACCEPT [Secret Communication] from Bor Wildmane." when quest 8318 is not completed and quest 8318 is not active
  label: book1955
  goto "Silithus" 48.6 37.8 radius=20 optional
  accept 8318
  note: SKIP [Abyssal Contacts] and [Aurel Goldleaf]. Both lead into elite summons.

step "ACCEPT [Twilight Geolords] from Huum Wildmane." when level >= 60 and quest 8320 is not completed and quest 8320 is not active
  label: book1956
  optional
  goto "Silithus" 48.6 37.9 radius=20 optional
  accept 8320
  note: Optional at 60. Press Next to leave this chain for later.

step "ACCEPT [Goldleaf's Discovery] from Huum Wildmane." when (level >= 60 and rep 609 >= revered) and (quest 8343 is not active and quest 8343 is not completed)
  label: goldleaf
  goto "Silithus" 48.6 37.9 radius=20 optional
  accept 8343

step "TURN IN [Goldleaf's Discovery] to Aurel Goldleaf." when quest 8343 is active
  label: goldleaf_end
  goto "Silithus" 52.0 38.2 radius=20 optional
  turnin 8343
  note: SKIP [Lords of the Council] and [A Humble Offering]. Both require group summon loot.

step "TAKE FP Cloud Skydancer, Cenarion Hold (50.6, 34.5)."
  label: book1950
  goto "Silithus" 50.6 34.5 radius=20 optional
  taxi "Cenarion Hold"
  note: Climb the ramp and speak to Cloud. SKIP [The Perfect Poison] and [Field Duty]. Raid and elite content.

step "ACCEPT [Report to Marshal Bluewall] from Rifleman Torrig." when quest 9415 is not active and quest 9415 is not completed
  label: torrig
  optional
  goto "Silithus" 50.7 34.7 radius=20 optional
  accept 9415
  note: Deliver this after the Twilight camp. If the Silithyst event is unavailable, press Next.

step "Hunt north of the Hold, then sweep west." when (quest 8280 is active and quest 8280 is not complete) or (quest 8277 is active and quest 8277 is not complete)
  label: grouped_book1957
  goto "Silithus" 53.4 29.1 radius=20 optional
  complete 8280 when quest 8280 is active
  > KILL 15 Dredge Strikers.
  complete 8277 objective=1 when quest 8277 is active
  > LOOT 8 Stonelash Scorpid Stingers.
  complete 8277 objective=2 when quest 8277 is active
  > LOOT 8 Sand Skitterer Fangs.
  note: Circle west toward 36, 30 for more spawns. Stay outside the hive entrances.

step "LOOT Twilight Tablet Fragments in the Crystal Vale." when quest 8284 is active and quest 8284 is not complete
  label: book1960
  goto "Silithus" 20.0 26.5 radius=20 optional
  complete 8284
  > Gather 8 fragments from the ground.
  note: Search between the crystals north toward 19, 21. Avoid the elementals where possible.

step "Clear the Twilight camp south of the Crystal Vale." when (quest 8318 is active and quest 8318 is not complete) or (quest 8320 is active and quest 8320 is not complete)
  label: book1962
  goto "Silithus" 25.9 35.0 radius=20 optional
  complete 8318 when quest 8318 is active
  > LOOT 10 Encrypted Twilight Texts.
  complete 8320 when quest 8320 is active
  > KILL 10 Twilight Geolords.
  note: Keep all extra texts. Ortell needs another 10 later. Avoid the wind stones.

step "TURN IN [Report to Marshal Bluewall] to Marshal Bluewall." when quest 9415 is active
  label: bluewall
  goto "Silithus" 33.3 51.1 radius=20 optional
  turnin 9415
  note: SKIP [Scouring the Desert]. Collecting Silithyst involves world PvP.

step "TURN IN [Secret Communication] to Bor Wildmane." when quest 8318 is active
  label: book1970
  goto "Silithus" 48.6 37.8 radius=20 optional
  turnin 8318
  note: Save spare texts for Ortell. SKIP [Encrypted Twilight Texts], the repeatable turn-in.

step "TURN IN [Twilight Geolords] to Huum Wildmane." when (quest 8320 is active) and quest 8320 is complete
  label: book1969
  goto "Silithus" 48.6 37.9 radius=20 optional
  turnin 8320

step "ACCEPT [Vyral the Vile] from Huum Wildmane. [LEVEL 60]" when (level >= 60 and quest 8321 is not completed and quest 8321 is not active) and quest 8320 is completed
  label: book1998
  optional
  goto "Silithus" 48.6 37.9 radius=20 optional
  accept 8321
  note: Optional at 60. Skip this quest before accepting if you cannot handle two enemies at once.

step "TURN IN [The Twilight Mystery] to Geologist Larksbane." when quest 8284 is active
  label: book1967
  goto "Silithus" 49.7 37.3 radius=20 optional
  turnin 8284

step "ACCEPT [The Deserter] from Geologist Larksbane." when (quest 8285 is not completed and quest 8285 is not active) and quest 8284 is completed
  label: book1968
  goto "Silithus" 49.7 37.3 radius=20 optional
  accept 8285

step "TURN IN [Securing the Supply Lines] to Windcaller Proudhorn." when quest 8280 is active
  label: book1963
  goto "Silithus" 51.2 38.3 radius=20 optional
  turnin 8280

step "ACCEPT [Stepping Up Security] from Windcaller Proudhorn." when (quest 8281 is not completed and quest 8281 is not active) and quest 8280 is completed
  label: book1964
  goto "Silithus" 51.2 38.3 radius=20 optional
  accept 8281

step "TURN IN [Deadly Desert Venom] to Beetix Ficklespragg." when quest 8277 is active
  label: book1965
  goto "Silithus" 51.6 38.6 radius=20 optional
  turnin 8277

step "ACCEPT [Noggle's Last Hope] from Beetix Ficklespragg." when (quest 8278 is not completed and quest 8278 is not active) and quest 8277 is completed
  label: book1966
  goto "Silithus" 51.6 38.6 radius=20 optional
  accept 8278

step "Approach Twilight's Run at the base of Staghelm Point." when quest 8321 is active and quest 8321 is not complete
  label: run_mouth
  goto "Silithus" 70.1 16.2 radius=20
  note: Clear the guards outside first. Leave yourself room to retreat.

step "Follow the passage toward the first fork." when quest 8321 is active and quest 8321 is not complete
  label: run_ledge
  goto "Silithus" 71.0 14.4 radius=20
  note: Clear the approach and take the right fork. Avoid jumping from the ledge. If already at the fork, press Next.

step "KILL Vyral the Vile and loot his ring." when quest 8321 is active and quest 8321 is not complete
  label: book1999
  goto "Silithus" 72.4 15.6 radius=20 optional
  complete 8321
  > LOOT Vyral's Signet Ring.
  note: Clear the nearby cultists first. Watch for a guard joining the fight.

step "Retrace your steps to the mouth of Twilight's Run." when (quest 8321 is complete) and (subzone is "Twilight's Run")
  label: run_exit
  goto "Silithus" 70.1 16.2 radius=20

step "Clear Southwind Village from the outskirts inward." when (quest 1125 is active and quest 1125 is not complete)
  label: grouped_book1973
  goto "Silithus" 62.7 52.4 radius=20 optional
  complete 1125 objective=1 when quest 1125 is active
  > KILL 8 Tortured Druids.
  complete 1125 objective=2 when quest 1125 is active
  > KILL 8 Tortured Sentinels.
  note: Pull one at a time. Watch for insects after each kill. Leave the tower pod for the next quest.

step "TURN IN [The Spirits of Southwind] to Layo Starstrike." when quest 1125 is active
  label: book1975
  goto "Silithus" 81.9 18.9 radius=20 optional
  turnin 1125

step "ACCEPT [Hive in the Tower] from Layo Starstrike." when (quest 1126 is not completed and quest 1126 is not active) and quest 1125 is completed
  label: book1976
  goto "Silithus" 81.9 18.9 radius=20 optional
  accept 1126

step "Climb the Southwind tower and open the Hive'Ashi Pod." when quest 1126 is active and quest 1126 is not complete
  label: book1977
  goto "Silithus" 60.4 52.6 radius=20 optional
  complete 1126
  > KILL the Hive'Ashi Ambusher and loot the Encrusted Silithid Object.
  note: Clear the stairs before opening the pod. If the object does not drop, open the next pod when it reappears. Return by the stairs.

step "TURN IN [Hive in the Tower] to Layo Starstrike." when quest 1126 is active
  label: book1978
  goto "Silithus" 81.9 18.9 radius=20 optional
  turnin 1126

step "ACCEPT [Umber, Archivist] from Layo Starstrike. Carry to Umber in Moonglade (final circuit)." when (quest 6844 is not completed and quest 6844 is not active) and quest 1126 is completed
  label: book1979
  goto "Silithus" 81.9 18.9 radius=20 optional
  accept 6844

step "Approach Hermit Ortell's cave against the eastern hills." when quest 8285 is active or (quest 8285 is completed and quest 8279 is not active and quest 8279 is not completed)
  label: ortell_first
  goto "Silithus" 65.4 69.0 radius=20
  note: Look east along the rock face for the cave. If you see Ortell first, go straight to him and press Next.

step "TURN IN [The Deserter] to Hermit Ortell." when quest 8285 is active
  label: book1984
  goto "Silithus" 67.2 69.8 radius=20 optional
  turnin 8285

step "ACCEPT [The Twilight Lexicon] from Hermit Ortell." when (quest 8279 is not completed and quest 8279 is not active) and quest 8285 is completed
  label: book1985
  goto "Silithus" 67.2 69.8 radius=20 optional
  accept 8279
  note: Leave through the same cave mouth. Keep 10 spare Encrypted Twilight Texts for your return.

step "Hunt outside Ortell's cave for Noggle." when (quest 8278 is active and quest 8278 is not complete)
  label: book1981
  goto "Silithus" 64.7 70.4 radius=20 optional
  complete 8278 objective=1 when quest 8278 is active
  > LOOT 3 Stonelash Flayer Stingers.
  complete 8278 objective=3 when quest 8278 is active
  > LOOT 3 Rock Stalker Fangs.
  note: Hunt along the surface to the south. Leave the hive entrances alone.

step "Sweep northwest back toward Cenarion Hold." when (quest 8281 is active and quest 8281 is not complete) or (quest 8278 is active and quest 8278 is not complete)
  label: book1980
  goto "Silithus" 48.8 55.3 radius=20 optional
  complete 8281 when quest 8281 is active
  > KILL 20 Dredge Crushers.
  complete 8278 objective=2 when quest 8278 is active
  > LOOT 3 Stonelash Pincer Stingers.
  note: More Crushers and Pincers patrol west toward 32, 48. Finish both before returning.

step "Finish any missing venom samples before returning." when quest 8278 is active and quest 8278 is not complete
  label: venom_finish
  goto "Silithus" 43.5 73.0 radius=20 optional
  complete 8278 objective=1
  > LOOT 3 Stonelash Flayer Stingers.
  complete 8278 objective=2
  > LOOT 3 Stonelash Pincer Stingers near 50, 63.
  complete 8278 objective=3
  > LOOT 3 Rock Stalker Fangs.
  note: Check which counter is short. Flayers and Rock Stalkers share the southern flats.

step "TURN IN [Noggle's Last Hope] to Beetix Ficklespragg." when quest 8278 is active
  label: book1993
  goto "Silithus" 51.6 38.6 radius=20 optional
  turnin 8278

step "ACCEPT [Noggle's Lost Satchel] from Noggle Ficklespragg." when (quest 8282 is not completed and quest 8282 is not active) and quest 8278 is completed
  label: book1994
  goto "Silithus" 51.6 38.5 radius=20 optional
  accept 8282

step "TURN IN [Stepping Up Security] to Windcaller Proudhorn." when quest 8281 is active
  label: book1992
  goto "Silithus" 51.2 38.3 radius=20 optional
  turnin 8281

step "TURN IN [Vyral the Vile] to Huum Wildmane." when (quest 8321 is active) and quest 8321 is complete
  label: book2000
  goto "Silithus" 48.6 37.9 radius=20 optional
  turnin 8321

step "KILL Twilight Keeper Havunth and loot the chapter." when quest 8279 is active and quest 8279 is not complete
  label: book1988
  goto "Silithus" 40.4 41.6 radius=20 optional
  complete 8279 objective=3
  > LOOT Twilight Lexicon - Chapter 3.
  note: Ride southwest from the Hold. Collect spare texts from the cultists while clearing each camp.

step "KILL Twilight Keeper Mayna and loot the chapter." when quest 8279 is active and quest 8279 is not complete
  label: book1986
  goto "Silithus" 26.3 36.6 radius=20 optional
  complete 8279 objective=1
  > LOOT Twilight Lexicon - Chapter 1.
  note: Ride northwest to the camp below the Crystal Vale.

step "KILL Twilight Keeper Exeter and loot the chapter." when quest 8279 is active and quest 8279 is not complete
  label: book1987
  goto "Silithus" 16.0 85.9 radius=20 optional
  complete 8279 objective=2
  > LOOT Twilight Lexicon - Chapter 2.
  note: Follow the western edge south around Hive'Zora. Stay above ground and avoid the elite patrols.

step "Gather a second stack of texts for Ortell." when ((quest 8279 is active or quest 8279 is completed)) and (quest 8323 is not active and quest 8323 is not completed and item 20404 < 10)
  label: ortell_texts
  goto "Silithus" 18.1 84.5 radius=20 optional
  collect 20404 count=10 for=8323
  > SAVE 10 Encrypted Twilight Texts.
  note: Kill Geolords and Avengers around the camp. Carry all 10 in your bags.

step "Finish collecting texts for [True Believers]." when quest 8323 is active and quest 8323 is not complete
  label: ortell_active
  goto "Silithus" 18.1 84.5 radius=20 optional
  complete 8323
  > LOOT 10 Encrypted Twilight Texts.

step "Ride to Bronzebeard's Encampment below the southern ridge." when quest 8282 is active and quest 8282 is not complete
  label: satchel_approach
  goto "Silithus" 41.3 88.5 radius=20
  note: Take the uphill path south of the camp. SKIP [Unraveling the Mystery] if offered. It belongs to the elite hive chain.

step "LOOT Noggle's Satchel on the southern ledge." when quest 8282 is active and quest 8282 is not complete
  label: book1995
  goto "Silithus" 44.6 91.4 radius=20 optional
  complete 8282
  > Pick up Noggle's Satchel.
  note: Wait for Deathclasp to move away. Do not fight the elite. Leave by the same path.

step "Approach Hermit Ortell's cave against the eastern hills." when quest 8279 is active or quest 8323 is active or (quest 8279 is completed and (quest 8287 is not active and quest 8287 is not completed or quest 8323 is not active and quest 8323 is not completed))
  label: ortell_return
  goto "Silithus" 65.4 69.0 radius=20
  note: Look east along the rock face for the cave. If you see Ortell first, go straight to him and press Next.

step "TURN IN [The Twilight Lexicon] to Hermit Ortell." when quest 8279 is active
  label: book1989
  goto "Silithus" 67.2 69.8 radius=20 optional
  turnin 8279

step "ACCEPT [A Terrible Purpose] from Hermit Ortell." when (quest 8287 is not completed and quest 8287 is not active) and quest 8279 is completed
  label: book1990
  goto "Silithus" 67.2 69.8 radius=20 optional
  accept 8287

step "ACCEPT [True Believers] from Hermit Ortell when offered." when (quest 8323 is not completed and quest 8323 is not active) and quest 8279 is completed
  label: book1991
  goto "Silithus" 67.2 69.8 radius=20 optional
  accept 8323

step "Collect any missing texts before returning to Ortell." when quest 8323 is active and quest 8323 is not complete
  label: texts_missing
  goto "Silithus" 40.4 41.6 radius=20 optional
  complete 8323
  > LOOT 10 Encrypted Twilight Texts.
  note: Check your bags first. Use the nearest Twilight camp west of the Hold.

step "TURN IN [True Believers] to Hermit Ortell." when quest 8323 is active
  label: book1991a
  goto "Silithus" 67.2 69.8 radius=20 optional
  turnin 8323
  note: SKIP [Still Believing]. Repeatable reputation turn-in. Leave the cave the way you came in.

step "TURN IN [Noggle's Lost Satchel] to Noggle Ficklespragg." when quest 8282 is active
  label: book1996
  goto "Silithus" 51.6 38.5 radius=20 optional
  turnin 8282

step "TURN IN [A Terrible Purpose] to Commander Mar'alith." when quest 8287 is active
  label: book1997
  goto "Silithus" 49.2 34.2 radius=20 optional
  turnin 8287
  note: SKIP [Dearest Natalia]. Elite hive quest. SKIP [Brann Bronzebeard's Lost Letter] if it drops. Elite chain.

step "Climb to Cloud Skydancer on the Alliance platform." when (zone is "Silithus") and (quest 6844 is active or quest 6845 is active or quest 1185 is active or (quest 6844 is completed and quest 1185 is not completed) or quest 4513 is complete)
  label: book2002
  goto "Silithus" 50.6 34.5 radius=20

step "Continue the Southwind chain in Moonglade." when (zone is "Silithus") and (quest 6844 is active or quest 6845 is active or quest 1185 is active or (quest 6844 is completed and quest 1185 is not completed))
  label: moon_origin
  enter "Silithus"

step "FLY to Moonglade."
  label: north_flight
  requires: moon_origin
  fly "Moonglade" when zone is not "Moonglade"
  enter "Moonglade"
  note: Use connecting flights if necessary. If the node is missing, fly to Everlook and follow the western road through Timbermaw Hold to Moonglade.

step "TURN IN [Umber, Archivist] to Umber." when quest 6844 is active
  label: book2003
  goto "Moonglade" 44.9 35.6 radius=20 optional
  turnin 6844

step "ACCEPT [Uncovering Past Secrets] from Umber." when (quest 6845 is not completed and quest 6845 is not active) and quest 6844 is completed
  label: book2004
  goto "Moonglade" 44.9 35.6 radius=20 optional
  accept 6845

step "TURN IN [Uncovering Past Secrets] to Rabine Saturna." when quest 6845 is active
  label: book2005
  goto "Moonglade" 51.7 45.1 radius=20 optional
  turnin 6845

step "ACCEPT [Under the Chitin Was...] from Umber." when (quest 1185 is not completed and quest 1185 is not active) and quest 6845 is completed
  label: book2006
  goto "Moonglade" 44.9 35.6 radius=20 optional
  accept 1185

step "TURN IN [Under the Chitin Was...] to Umber." when quest 1185 is active
  label: book2007
  goto "Moonglade" 44.9 35.6 radius=20 optional
  turnin 1185

step "RETURN to Sindrayl south of Nighthaven." when (quest 4513 is complete) and (zone is "Moonglade")
  label: south_fp
  goto "Moonglade" 48.0 67.3 radius=20

step "Use the flight network to reach the coast." when (quest 4513 is complete) and (zone in ("Silithus", "Moonglade"))
  label: boat_origin
  enter "Silithus" when zone is "Silithus"
  enter "Moonglade" when zone is "Moonglade"

step "FLY to Auberdine."
  label: book2007a
  requires: boat_origin
  fly "Auberdine" when zone is not "Darkshore"
  enter "Darkshore"

step "Follow the long pier to the southern berth for Menethil." when (quest 4513 is complete) and (zone is "Darkshore")
  label: auberdine_pier
  goto "Darkshore" 32.3 44.1 radius=20

step "SAIL to Menethil Harbor. Disembark in the Wetlands." when quest 4513 is complete
  label: menethil_boat
  requires: auberdine_pier
  enter "Wetlands"

step "GO TO Shellei Brondir in Menethil Harbor." when (quest 4513 is complete) and (zone is "Wetlands")
  label: wetlands_return
  goto "Wetlands" 9.5 59.7 radius=20

step "FLY to Ironforge."
  label: if_return
  requires: wetlands_return
  fly "Ironforge" when zone is not "Ironforge"
  enter "Ironforge"

step "TURN IN [A Little Slime Goes a Long Way] to Laris in Ironforge." when quest 4513 is complete
  label: book2007b
  goto "Ironforge" 75.8 23.4 radius=20 optional
  turnin 4513

step "Alliance finale. Reach level 60."
  label: book2001
  grind 60
  note: Finish open solo quests first. For more XP, hunt ordinary Twilight cultists west of Cenarion Hold. At 60, check Huum Wildmane for [Twilight Geolords] if you leveled on this trip.

]])
