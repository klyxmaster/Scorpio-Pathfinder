ScorpioPathfinder.LoadBundled([[
format 2
names
  item 277198 "Gatehouse Shipment"
  quest 97222 "Gatehouse Goods"
  quest 1452 "Rhapsody's Kalimdor Kocktail"
  quest 1469 "Rhapsody's Tale"
  quest 97220 "Philmor's Favor"
  quest 96812 "Thicker Than Water"
  quest 4971 "A Matter of Time"
  quest 4972 "Counting Out Time"
  quest 4984 "The Wildlife Suffers Too"
  quest 4985 "The Wildlife Suffers Too"
  quest 4986 "Glyphed Oaken Branch"
  quest 5021 "Better Late Than Never"
  quest 5022 "Better Late Than Never"
  quest 5048 "Good Natured Emma"
  quest 5050 "Good Luck Charm"
  quest 5051 "Two Halves Become One"
  quest 5058 "Mrs. Dalson's Diary"
  quest 5059 "Locked Away"
  quest 5060 "Locked Away"
  quest 5066 "A Call to Arms: The Plaguelands!"
  quest 5090 "A Call to Arms: The Plaguelands!"
  quest 5091 "A Call to Arms: The Plaguelands!"
  quest 5092 "Clear the Way"
  quest 5097 "All Along the Watchtowers"
  quest 5142 "Little Pamela"
  quest 5215 "The Scourge Cauldrons"
  quest 5216 "Target: Felstone Field"
  quest 5217 "Return to Chillwind Camp"
  quest 5219 "Target: Dalson's Tears"
  quest 5220 "Return to Chillwind Camp"
  quest 5222 "Target: Writhing Haunt"
  quest 5223 "Return to Chillwind Camp"
  quest 5225 "Target: Gahrron's Withering"
  quest 5226 "Return to Chillwind Camp"
  quest 5237 "Mission Accomplished!"
  quest 5401 "Argent Dawn Commission"
  quest 5533 "Scholomance"
  quest 5537 "Skeletal Fragments"
  quest 5903 "A Plague Upon Thee"
  quest 5904 "A Plague Upon Thee"
  quest 6004 "Unfinished Business"
  quest 6023 "Unfinished Business"
  quest 6028 "The Everlook Report"
  quest 6389 "A Plague Upon Thee"
  quest 92842 "A Cousin Abroad"
  zone 1424 "Hillsbrad Foothills"
  zone 1416 "Alterac Mountains"
  zone 1435 "Swamp of Sorrows"
  zone 1419 "Blasted Lands"
  zone 1423 "Eastern Plaguelands"
  zone 1453 "Stormwind City"
  zone 1422 "Western Plaguelands"

guide a-35-western-plaguelands
title: Chapter 35: Western Plaguelands (54-57)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 54-57
version: 14
next: a-36-eastern-plaguelands

step "Ride to Alexandra Constantine at Nethergarde Keep." when zone is "Blasted Lands" or zone is "Swamp of Sorrows"
  label: keep_fp
  goto "Blasted Lands" 65.5 24.3 radius=20
  note: From the coast return west to Stonard, then take the southern pass. Keep clear of the Horde guards.

step "FLY to Stormwind City."
  label: book1814
  requires: keep_fp
  fly "Stormwind City" when zone is not "Stormwind City"
  enter "Stormwind City"

step "TURN IN [Philmor's Favor] to Elaine Trias." when game is forever and zone is "Stormwind City" and quest 97220 is active
  label: a35_philmor_elaine
  goto "Stormwind City" 66.56 73.35 radius=20 optional
  turnin 97220

step "ACCEPT [Gatehouse Goods] from Elaine Trias." when game is forever and zone is "Stormwind City" and quest 97220 is completed and level >= 9 and quest 97222 is not active and quest 97222 is not completed
  label: a35_philmor_goods
  goto "Stormwind City" 66.56 73.35 radius=20 optional
  accept 97222

step "Carry the shipment upstairs to the Gatehouse Door." when game is forever and zone is "Stormwind City" and quest 97222 is active and quest 97222 is not complete
  label: a35_philmor_door
  goto "Stormwind City" 66.42 74.61 radius=20 optional
  use 277198
  complete 97222 objective=1
  > Leave the shipment outside the upstairs door.

step "TURN IN [Gatehouse Goods] to Elaine Trias." when game is forever and zone is "Stormwind City" and quest 97222 is complete and quest 97222 is active
  label: a35_philmor_done
  goto "Stormwind City" 66.56 73.35 radius=20 optional
  turnin 97222
  note: Go back downstairs to Elaine.

step "TURN IN [Rhapsody's Tale] to Brohann Caskbelly." when zone is "Stormwind City" and quest 1469 is active and (quest 1469 is complete or item 6287 >= 1)
  label: a35_rhapsody_city_early
  goto "Stormwind City" 64.33 20.63 radius=20 optional when game is classic
  goto "Stormwind City" 69.46 40.42 radius=20 optional when game is forever
  turnin 1469
  note: Find Brohann inside the Dwarven District tavern. SKIP [Into The Temple of Atal'Hakkar]. It requires the Sunken Temple dungeon.

step "TURN IN [Better Late Than Never] to Royal Factor Bathrilor." when zone is "Stormwind City" and quest 5022 is active and quest 5022 is complete
  label: resume_book1834b
  goto "Stormwind City" 48.5 30.5 radius=20 optional when game is classic
  goto "Stormwind City" 57.2 48.2 radius=20 optional when game is forever
  turnin 5022
  note: Enter City Hall in the northeast corner of Cathedral Square.

step "ACCEPT [Good Natured Emma] from Bathrilor." when zone is "Stormwind City" and quest 5022 is completed and quest 5048 is not active and quest 5048 is not completed and zone is "Stormwind City"
  label: resume_book1834c
  goto "Stormwind City" 48.5 30.5 radius=20 optional when game is classic
  goto "Stormwind City" 57.2 48.2 radius=20 optional when game is forever
  accept 5048

step "TURN IN [Good Natured Emma] to Ol' Emma." when zone is "Stormwind City" and quest 5048 is active
  label: resume_book1834d
  goto "Stormwind City" 52.4 42.1 radius=20 optional when game is classic
  goto "Stormwind City" 60.3 57.1 radius=20 optional when game is forever
  turnin 5048
  note: She walks the canals. Use /target Ol' Emma near Cathedral Square.

step "ACCEPT [Good Luck Charm] from Ol' Emma." when zone is "Stormwind City" and quest 5048 is completed and quest 5050 is not active and quest 5050 is not completed and zone is "Stormwind City"
  label: resume_book1815
  goto "Stormwind City" 52.4 42.1 radius=20 optional when game is classic
  goto "Stormwind City" 60.3 57.1 radius=20 optional when game is forever
  accept 5050

step "ACCEPT [A Call to Arms: The Plaguelands!] from Crier Goodman." when zone is "Stormwind City" and level >= 50 and quest 5066 is not active and quest 5066 is not completed and quest 5090 is not active and quest 5090 is not completed and quest 5091 is not active and quest 5091 is not completed and quest 5092 is not active and quest 5092 is not completed
  label: cp19_call5066_accept
  goto "Stormwind City" 55.0 62.8 radius=20 optional when game is classic
  goto "Stormwind City" 56.39 74.09 radius=20 optional when game is forever
  accept 5066
  note: Crier Goodman patrols the city. Use /target Crier Goodman. The other city introductions are alternatives, not additional required quests.

step "Return to Dungar Longdrink." when zone is "Stormwind City" and taxi "Chillwind Camp" is known and quest 96812 is not active
  label: resume_charm_depart
  goto "Stormwind City" 66.3 62.1 radius=20 when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 when game is forever

step "FLY to Chillwind Camp." when zone is "Stormwind City" and taxi "Chillwind Camp" is known and quest 96812 is not active
  label: resume_book1815a
  requires: resume_charm_depart
  fly "Chillwind Camp" when zone is not "Western Plaguelands"
  enter "Western Plaguelands"

step "Go to Dungar Longdrink above the Trade District." when zone is "Stormwind City" and (taxi "Chillwind Camp" is not known or quest 96812 is active)
  label: sw_depart
  goto "Stormwind City" 66.3 62.1 radius=20 when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 when game is forever

step "FLY to Southshore." when zone is "Stormwind City"
  label: book1816
  requires: sw_depart
  fly "Southshore" when zone is not "Hillsbrad Foothills"
  enter "Hillsbrad Foothills"
  note: Change flights at Ironforge if necessary.

step "Follow the northwest road past Hillsbrad Fields toward Dalaran." when game is forever and quest 96812 is active and (zone is "Hillsbrad Foothills" or zone is "Alterac Mountains")
  label: spf_96812_road
  goto "Hillsbrad Foothills" 36 46 radius=20
  goto "Hillsbrad Foothills" 27.5 24.8 radius=20
  note: Keep west of Tarren Mill.

step "TURN IN [Thicker Than Water] to Orphan Matron Aria." when game is forever and quest 96812 is active
  label: spf_96812_deliver
  goto "Alterac Mountains" 21.6 73.2 radius=20 optional
  turnin 96812

step "Take the north road from Southshore into Alterac." when zone is "Hillsbrad Foothills"
  label: southshore
  enter "Alterac Mountains"
  note: Keep west of Tarren Mill. Follow the road north, then turn east below the snowy ruins toward Chillwind Point.

step "Ride through Chillwind Point to Chillwind Camp." when zone is "Hillsbrad Foothills" or zone is "Alterac Mountains"
  label: book1817
  goto "Western Plaguelands" 42.9 85.0 radius=20
  note: Stay on the road to the Alliance tents across the zone boundary.

step "TAKE FP Bibilfaz Featherwhistle, Chillwind Camp (42.9, 85.1)." when taxi "Chillwind Camp" is not known
  label: book1818
  goto "Western Plaguelands" 42.9 85.1 radius=20 optional
  taxi "Chillwind Camp"
  note: SKIP [Barov Family Fortune]. It requires Scholomance.

step "TURN IN [The Everlook Report] to Argent Officer Pureheart." when quest 6028 is active
  label: book1819
  goto "Western Plaguelands" 43.0 83.5 radius=20 optional
  turnin 6028

step "ACCEPT [Argent Dawn Commission] from Argent Officer Pureheart." when quest 5401 is not active and quest 5401 is not completed and quest 5405 is not active and quest 5405 is not completed and quest 5503 is not active and quest 5503 is not completed and item 12846 < 1
  label: commission
  optional
  goto "Western Plaguelands" 43 83.5 radius=20 optional
  accept 5401

step "TURN IN [Argent Dawn Commission] to Argent Officer Pureheart." when quest 5401 is active
  label: commission_end
  goto "Western Plaguelands" 43 83.5 radius=20 optional
  turnin 5401
  note: Equip the trinket before killing undead. SKIP the repeatable Scourgestone exchanges unless farming reputation.

step "ACCEPT [A Cousin Abroad] from Argent Officer Pureheart." when quest 92842 is not active and quest 92842 is not completed and game is forever and level >= 55
  label: cousin
  goto "Western Plaguelands" 43 83.5 radius=20 optional
  accept 92842
  note: Carry this to Quintus Wainworth in Mount Hyjal, Chapter 36a.

step "TURN IN [A Call to Arms: The Plaguelands!] to Commander Ashlam Valorfist." when quest 5066 is active
  label: call5066
  goto "Western Plaguelands" 42.7 84 radius=20 optional
  turnin 5066

step "TURN IN [A Call to Arms: The Plaguelands!] to Commander Ashlam Valorfist." when quest 5090 is active
  label: call5090
  goto "Western Plaguelands" 42.7 84 radius=20 optional
  turnin 5090

step "TURN IN [A Call to Arms: The Plaguelands!] to Commander Ashlam Valorfist." when quest 5091 is active
  label: call5091
  goto "Western Plaguelands" 42.7 84 radius=20 optional
  turnin 5091

step "ACCEPT [Clear the Way] from Commander Ashlam Valorfist." when quest 5092 is not completed and quest 5092 is not active
  label: book1820
  goto "Western Plaguelands" 42.7 84.0 radius=20 optional
  accept 5092

step "ACCEPT [A Plague Upon Thee] from Nathaniel Dumah." when quest 5903 is not completed and quest 5903 is not active
  label: book1821
  goto "Western Plaguelands" 43.4 84.8 radius=20 optional
  accept 5903
  note: Keep the jar until the eastern farm circuit.

step "Clear the undead around Sorrow Hill." when quest 5092 is active and quest 5092 is not complete
  label: grouped_book1823
  goto "Western Plaguelands" 50.3 79.1 radius=20 optional
  complete 5092 objective=1
  > KILL 10 Skeletal Flayers.
  complete 5092 objective=2
  > KILL 10 Slavering Ghouls.
  note: Work back toward the house by the cemetery. Avoid the tomb guards.

step "ACCEPT [Little Pamela] from Marlene Redpath." when quest 5142 is not active and quest 5142 is not completed and (quest 5601 is not active and quest 5601 is not completed and quest 5149 is not active and quest 5149 is not completed and level >= 50)
  label: book1822
  optional
  goto "Western Plaguelands" 49.2 78.6 radius=20 optional
  accept 5142
  note: Inside the house. Keep this for Darrowshire in Chapter 36.

step "TURN IN [Clear the Way] to Commander Ashlam Valorfist." when quest 5092 is active
  label: book1825
  goto "Western Plaguelands" 42.7 84.0 radius=20 optional
  turnin 5092

step "ACCEPT [All Along the Watchtowers] from Commander Ashlam Valorfist." when (quest 5097 is not completed and quest 5097 is not active) and quest 5092 is completed
  label: book1829
  goto "Western Plaguelands" 42.7 84.0 radius=20 optional
  accept 5097

step "ACCEPT [The Scourge Cauldrons] from Commander Ashlam Valorfist." when (quest 5215 is not completed and quest 5215 is not active) and quest 5092 is completed
  label: book1826
  goto "Western Plaguelands" 42.7 84.0 radius=20 optional
  accept 5215

step "TURN IN [The Scourge Cauldrons] to High Priestess MacDonnell." when quest 5215 is active
  label: book1827
  goto "Western Plaguelands" 43.0 84.5 radius=20 optional
  turnin 5215

step "ACCEPT [Target: Felstone Field] from High Priestess MacDonnell." when (quest 5216 is not completed and quest 5216 is not active) and quest 5215 is completed
  label: book1828
  goto "Western Plaguelands" 43.0 84.5 radius=20 optional
  accept 5216

step "ACCEPT [Better Late Than Never] from Janice Felstone." when quest 5021 is not completed and quest 5021 is not active
  label: book1832
  goto "Western Plaguelands" 38.4 54.1 radius=20 optional
  accept 5021
  note: Upstairs in the farmhouse. The parcel is in the barn to the southeast.

step "TURN IN [Better Late Than Never] at Janice's Parcel." when quest 5021 is active
  label: book1833
  goto "Western Plaguelands" 38.7 55.2 radius=20 optional
  turnin 5021

step "ACCEPT [Better Late Than Never] from the parcel." when quest 5021 is completed and quest 5022 is not active and quest 5022 is not completed
  label: book1834
  optional
  goto "Western Plaguelands" 38.7 55.2 radius=20 optional
  accept 5022
  note: Optional round trip after Andorhal. Take it now for the charm chain.

step "KILL Cauldron Lord Bilemaw beside the cauldron." when quest 5216 is active and quest 5216 is not complete
  label: book1835
  goto "Western Plaguelands" 37.2 56.8 radius=20 optional
  collect 13194 count=1 for=5216
  > LOOT the cauldron key.
  note: Keep the empty bottle. If the lord is missing, clear nearby undead and wait by the cauldron.

step "TURN IN [Target: Felstone Field] at Scourge Cauldron." when quest 5216 is active
  label: book1836
  goto "Western Plaguelands" 37.2 56.8 radius=20 optional
  turnin 5216

step "ACCEPT [Return to Chillwind Camp] from Scourge Cauldron." when (quest 5217 is not completed and quest 5217 is not active) and quest 5216 is completed
  label: book1837
  goto "Western Plaguelands" 37.2 56.8 radius=20 optional
  accept 5217
  note: Take the sample back to MacDonnell. SKIP the repeatable cauldron reagent exchange.

step "ACCEPT [A Matter of Time] from Chromie." when quest 4971 is not completed and quest 4971 is not active
  label: book1853
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  accept 4971
  note: Upstairs in the ruined inn on the west side of Andorhal.

step "Mark tower 1 from the doorway." when quest 5097 is active and quest 5097 is not complete
  label: book1854
  goto "Western Plaguelands" 40 71.6 radius=20 optional
  use 12815
  complete 5097 objective=1
  > USE the Beacon Torch at tower 1.
  note: Stay outside. Avoid the elite inside and Araj in the square.

step "Mark tower 2 from the doorway." when quest 5097 is active and quest 5097 is not complete
  label: book1855
  goto "Western Plaguelands" 42.3 66.2 radius=20 optional
  use 12815
  complete 5097 objective=2
  > USE the Beacon Torch at tower 2.
  note: Stay outside. Avoid the elite inside and Araj in the square.

step "Mark tower 3 from the doorway." when quest 5097 is active and quest 5097 is not complete
  label: book1856
  goto "Western Plaguelands" 44.3 63.3 radius=20 optional
  use 12815
  complete 5097 objective=3
  > USE the Beacon Torch at tower 3.
  note: Stay outside. Avoid the elite inside and Araj in the square.

step "Clear the grain silos east of tower three." when quest 4971 is active and quest 4971 is not complete
  label: book1858
  goto "Western Plaguelands" 45.2 62.8 radius=20 optional
  use 12627
  complete 4971
  > KILL 15 Temporal Parasites.
  note: USE the Temporal Displacer beside a shimmering silo. Move east to the next rift if needed.

step "Mark tower 4 from the doorway." when quest 5097 is active and quest 5097 is not complete
  label: book1857
  goto "Western Plaguelands" 46.6 71 radius=20 optional
  use 12815
  complete 5097 objective=4
  > USE the Beacon Torch at tower 4.
  note: Stay outside. Avoid the elite inside and Araj in the square.

step "TURN IN [A Matter of Time] to Chromie." when quest 4971 is active
  label: book1859
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  turnin 4971

step "ACCEPT [Counting Out Time] from Chromie." when (quest 4972 is not completed and quest 4972 is not active) and quest 4971 is completed
  label: book1860
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  accept 4972

step "Search the ruined buildings around the inn." when quest 4972 is active and quest 4972 is not complete
  label: book1861
  goto "Western Plaguelands" 40.8 67.1 radius=20 optional
  complete 4972
  > LOOT 5 Andorhal Watches from Small Lockboxes.
  note: Check the interiors east toward 42.4, 68.8. Avoid the square.

step "TURN IN [Counting Out Time] to Chromie." when quest 4972 is active
  label: book1862
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  turnin 4972
  note: SKIP the repeat [Counting Out Time]. It only awards more consumables.

step "Return to Chillwind Camp." when quest 5217 is active or quest 5097 is active
  label: book1848
  goto "Western Plaguelands" 42.9 85.1 radius=20
  note: Leave by the western edge and follow the road south.

step "TURN IN [Return to Chillwind Camp] to High Priestess MacDonnell." when quest 5217 is active
  label: book1849
  goto "Western Plaguelands" 43.0 84.5 radius=20 optional
  turnin 5217

step "ACCEPT [Target: Dalson's Tears] from High Priestess MacDonnell." when (quest 5219 is not completed and quest 5219 is not active) and quest 5217 is completed
  label: book1850
  goto "Western Plaguelands" 43.0 84.5 radius=20 optional
  accept 5219

step "TURN IN [All Along the Watchtowers] to Commander Ashlam Valorfist." when quest 5097 is active
  label: book1872
  goto "Western Plaguelands" 42.7 84.0 radius=20 optional
  turnin 5097
  note: SKIP [Alas, Andorhal]. Araj is elite.

step "ACCEPT [Scholomance] from Commander Ashlam Valorfist." when quest 5533 is not active and quest 5533 is not completed and quest 5097 is completed and (game is classic or level >= 55)
  label: scholo
  goto "Western Plaguelands" 42.7 84 radius=20 optional
  accept 5533

step "TURN IN [Scholomance] to Alchemist Arbington." when quest 5533 is active
  label: arbington
  goto "Western Plaguelands" 42.7 83.8 radius=20 optional
  turnin 5533

step "ACCEPT [Skeletal Fragments] from Alchemist Arbington." when quest 5537 is not active and quest 5537 is not completed and quest 5533 is completed and (game is classic or level >= 55)
  label: fragments
  goto "Western Plaguelands" 42.7 83.8 radius=20 optional
  accept 5537
  note: Loot skeletal undead at the farms as you go.

step "ACCEPT [A Cousin Abroad] from Argent Officer Pureheart." when quest 92842 is not active and quest 92842 is not completed and game is forever and level >= 55
  label: cousin_second
  goto "Western Plaguelands" 43 83.5 radius=20 optional
  accept 92842
  note: Carry this to Quintus Wainworth in Mount Hyjal, Chapter 36a.

step "Go to Bibilfaz at Chillwind Camp for Aerie Peak." when zone is "Western Plaguelands" and ((quest 1452 is active and quest 1452 is complete) or (quest 1452 is completed and quest 1469 is not completed and quest 1469 is not active))
  label: a35_rhapsody_depart
  goto "Western Plaguelands" 42.93 85.06 radius=20

step "Fly to Aerie Peak."
  label: a35_rhapsody_fly
  requires: a35_rhapsody_depart
  fly "Aerie Peak" when zone is not "The Hinterlands"
  enter "The Hinterlands"

step "Land at the Aerie Peak flight platform."
  label: a35_rhapsody_land
  requires: a35_rhapsody_fly
  goto "The Hinterlands" 11.07 46.15 radius=20

step "Ride east to the uphill trail at Shindigger's Camp." when zone is "The Hinterlands" and ((quest 1452 is active and quest 1452 is complete) or (quest 1452 is completed and quest 1469 is not completed and quest 1469 is not active))
  label: a35_rhapsody_path
  goto "The Hinterlands" 20.2 48.3 radius=20
  note: Follow the path up from the west to the camp on the ridge.

step "TURN IN [Rhapsody's Kalimdor Kocktail] to Rhapsody Shindigger." when zone is "The Hinterlands" and (quest 1452 is active and quest 1452 is complete)
  label: a35_rhapsody_turn
  goto "The Hinterlands" 26.94 48.59 radius=20 optional
  turnin 1452

step "ACCEPT [Rhapsody's Tale] from Rhapsody." when zone is "The Hinterlands" and (quest 1452 is completed and quest 1469 is not completed and quest 1469 is not active)
  label: a35_rhapsody_tale
  goto "The Hinterlands" 26.94 48.59 radius=20 optional
  accept 1469
  note: Rhapsody supplies the tablet fragment. Take it to Brohann in Stormwind.

step "Follow the trail back down to the western road."
  label: a35_rhapsody_descent
  requires: a35_rhapsody_path
  goto "The Hinterlands" 20.2 48.3 radius=20

step "Return to Guthrum on the Aerie Peak flight platform."
  label: a35_rhapsody_fp
  requires: a35_rhapsody_descent
  goto "The Hinterlands" 11.07 46.15 radius=20

step "Fly directly to Stormwind City." when (quest 5022 is active or quest 5048 is active or quest 1469 is active)
  label: a35_rhapsody_city
  requires: a35_rhapsody_fp
  fly "Stormwind City" when zone is not "Stormwind City"
  enter "Stormwind City"
  note: Stay on the same flight for your Stormwind deliveries.

step "Fly back to Chillwind Camp." when quest 5022 is not active and quest 5048 is not active and quest 1469 is not active
  label: a35_rhapsody_back
  requires: a35_rhapsody_fp
  fly "Chillwind Camp" when zone is not "Western Plaguelands"
  enter "Western Plaguelands"

step "GO TO Bibilfaz at the flight point." when zone is "Western Plaguelands" and (quest 5022 is active or quest 5048 is active or quest 1469 is active)
  label: parcel_depart
  goto "Western Plaguelands" 42.93 85.06 radius=20

step "FLY to Stormwind City."
  label: book1834a
  requires: parcel_depart
  fly "Stormwind City" when zone is not "Stormwind City"
  enter "Stormwind City"

step "TURN IN [Rhapsody's Tale] to Brohann Caskbelly." when zone is "Stormwind City" and quest 1469 is active and (quest 1469 is complete or item 6287 >= 1)
  label: a35_rhapsody_brohann
  goto "Stormwind City" 64.33 20.63 radius=20 optional when game is classic
  goto "Stormwind City" 69.46 40.42 radius=20 optional when game is forever
  turnin 1469
  note: Find Brohann inside the Dwarven District tavern. SKIP [Into The Temple of Atal'Hakkar]. It requires the Sunken Temple dungeon.

step "TURN IN [Better Late Than Never] to Royal Factor Bathrilor." when quest 5022 is active
  label: book1834b
  goto "Stormwind City" 48.5 30.5 radius=20 optional when game is classic
  goto "Stormwind City" 57.2 48.2 radius=20 optional when game is forever
  turnin 5022
  note: Enter City Hall in the northeast corner of Cathedral Square.

step "ACCEPT [Good Natured Emma] from Bathrilor." when quest 5022 is completed and quest 5048 is not active and quest 5048 is not completed and zone is "Stormwind City"
  label: book1834c
  goto "Stormwind City" 48.5 30.5 radius=20 optional when game is classic
  goto "Stormwind City" 57.2 48.2 radius=20 optional when game is forever
  accept 5048

step "TURN IN [Good Natured Emma] to Ol' Emma." when quest 5048 is active
  label: book1834d
  goto "Stormwind City" 52.4 42.1 radius=20 optional when game is classic
  goto "Stormwind City" 60.3 57.1 radius=20 optional when game is forever
  turnin 5048
  note: She walks the canals. Use /target Ol' Emma near Cathedral Square.

step "ACCEPT [Good Luck Charm] from Ol' Emma." when quest 5048 is completed and quest 5050 is not active and quest 5050 is not completed and zone is "Stormwind City"
  label: book1815
  goto "Stormwind City" 52.4 42.1 radius=20 optional when game is classic
  goto "Stormwind City" 60.3 57.1 radius=20 optional when game is forever
  accept 5050

step "Return to Dungar Longdrink." when (quest 5050 is active or quest 1469 is completed) and zone is "Stormwind City"
  label: charm_depart
  goto "Stormwind City" 66.3 62.1 radius=20 when game is classic
  goto "Stormwind City" 71.2 72.4 radius=20 when game is forever

step "FLY to Chillwind Camp."
  label: book1815a
  requires: charm_depart
  fly "Chillwind Camp" when zone is not "Western Plaguelands"
  enter "Western Plaguelands"

step "TURN IN [Good Luck Charm] to Janice Felstone." when quest 5050 is active
  label: book1830
  goto "Western Plaguelands" 38.4 54.1 radius=20 optional
  turnin 5050

step "ACCEPT [Two Halves Become One] from Janice Felstone." when (quest 5051 is not completed and quest 5051 is not active) and quest 5050 is completed
  label: book1831
  goto "Western Plaguelands" 38.4 54.1 radius=20 optional
  accept 5051

step "Hunt the Jabbering Ghoul below the farmhouse." when quest 5051 is active and quest 5051 is not complete and item 12722 < 1
  label: charm_half
  goto "Western Plaguelands" 36.8 58.2 radius=20 optional
  collect 12722 count=1 for=5051
  > LOOT the other half of the charm.

step "Combine the halves in your bags." when quest 5051 is active and quest 5051 is not complete
  label: book1831a
  goto "Western Plaguelands" 36.8 58.2 radius=20 optional
  use 12722
  complete 5051
  > USE the other half to assemble the charm.

step "TURN IN [Two Halves Become One] to Janice Felstone." when quest 5051 is active
  label: book1831b
  goto "Western Plaguelands" 38.4 54.1 radius=20 optional
  turnin 5051

step "KILL Cauldron Lord Malvinious beside the cauldron." when quest 5219 is active and quest 5219 is not complete
  label: book1863
  goto "Western Plaguelands" 46.2 51.9 radius=20 optional
  collect 13195 count=1 for=5219
  > LOOT the cauldron key.
  note: Keep the empty bottle. If the lord is missing, clear nearby undead and wait by the cauldron.

step "TURN IN [Target: Dalson's Tears] at Scourge Cauldron." when quest 5219 is active
  label: book1864
  goto "Western Plaguelands" 46.2 51.9 radius=20 optional
  turnin 5219

step "ACCEPT [Return to Chillwind Camp] from Scourge Cauldron." when (quest 5220 is not completed and quest 5220 is not active) and quest 5219 is completed
  label: book1865
  goto "Western Plaguelands" 46.2 51.9 radius=20 optional
  accept 5220
  note: Take the sample back to MacDonnell. SKIP the repeatable cauldron reagent exchange.

step "ACCEPT [Mrs. Dalson's Diary] from Mrs. Dalson's Diary." when quest 5058 is not completed and quest 5058 is not active
  label: book1838
  goto "Western Plaguelands" 47.8 50.7 radius=20 optional
  accept 5058
  note: Read the diary inside the barn.

step "TURN IN [Mrs. Dalson's Diary] at Mrs. Dalson's Diary." when quest 5058 is active
  label: book1839
  goto "Western Plaguelands" 47.8 50.7 radius=20 optional
  turnin 5058

step "KILL the Wandering Skeleton by the outhouse." when quest 5058 is completed and quest 5059 is not completed and item 12738 < 1
  label: book1841
  goto "Western Plaguelands" 47.7 49.9 radius=20 optional
  collect 12738 count=1
  > LOOT the outhouse key.
  note: Circle the barn and farmhouse.

step "ACCEPT [Locked Away] from Outhouse." when quest 5059 is not active and quest 5059 is not completed and item 12738 >= 1
  label: book1840
  goto "Western Plaguelands" 48.1 49.7 radius=20 optional
  accept 5059
  note: Use the key at the door.

step "TURN IN [Locked Away] at Outhouse." when quest 5059 is active
  label: book1842
  goto "Western Plaguelands" 48.1 49.7 radius=20 optional
  turnin 5059

step "KILL Farmer Dalson by the outhouse." when quest 5059 is completed and quest 5060 is not completed and item 12739 < 1
  label: book1842a
  goto "Western Plaguelands" 48.1 49.7 radius=20 optional
  collect 12739 count=1
  > LOOT the cabinet key.
  note: Opening the outhouse releases him. If he is gone, use the outhouse again.

step "ACCEPT [Locked Away] from Locked Cabinet." when quest 5060 is not active and quest 5060 is not completed and item 12739 >= 1
  label: book1843
  goto "Western Plaguelands" 47.4 49.6 radius=20 optional
  accept 5060
  note: Upstairs in the farmhouse.

step "TURN IN [Locked Away] at Locked Cabinet." when quest 5060 is active
  label: book1844
  goto "Western Plaguelands" 47.4 49.6 radius=20 optional
  turnin 5060

step "TURN IN [Return to Chillwind Camp] to High Priestess MacDonnell." when quest 5220 is active
  label: book1870
  goto "Western Plaguelands" 43.0 84.5 radius=20 optional
  turnin 5220

step "ACCEPT [Target: Writhing Haunt] from High Priestess MacDonnell." when (quest 5222 is not completed and quest 5222 is not active) and quest 5220 is completed
  label: book1871
  goto "Western Plaguelands" 43.0 84.5 radius=20 optional
  accept 5222

step "TURN IN [Skeletal Fragments] to Alchemist Arbington." when quest 5537 is active and quest 5537 is complete
  label: early_bones
  goto "Western Plaguelands" 42.7 83.8 radius=20 optional
  turnin 5537
  note: SKIP [Mold Rhymes With...]. Dungeon key chain with an elite finish.

step "ACCEPT [Little Pamela] from Marlene Redpath." when quest 5142 is not active and quest 5142 is not completed and (quest 5601 is not active and quest 5601 is not completed and quest 5149 is not active and quest 5149 is not completed and level >= 50)
  label: pam_return
  optional
  goto "Western Plaguelands" 49.2 78.6 radius=20 optional
  accept 5142
  note: Inside the house. Keep this for Darrowshire in Chapter 36.

step "ACCEPT [The Wildlife Suffers Too] from Mulgris Deepriver." when quest 4984 is not completed and quest 4984 is not active
  label: book1845
  goto "Western Plaguelands" 53.7 64.7 radius=20 optional
  accept 4984
  note: Find the dying druid inside the house above the cauldron.

step "KILL Cauldron Lord Razarch beside the cauldron." when quest 5222 is active and quest 5222 is not complete
  label: book1873
  goto "Western Plaguelands" 53 65.6 radius=20 optional
  collect 13197 count=1 for=5222
  > LOOT the cauldron key.
  note: Keep the empty bottle. If the lord is missing, clear nearby undead and wait by the cauldron.

step "TURN IN [Target: Writhing Haunt] at Scourge Cauldron." when quest 5222 is active
  label: book1874
  goto "Western Plaguelands" 53.0 65.6 radius=20 optional
  turnin 5222

step "ACCEPT [Return to Chillwind Camp] from Scourge Cauldron." when (quest 5223 is not completed and quest 5223 is not active) and quest 5222 is completed
  label: book1875
  goto "Western Plaguelands" 53.0 65.6 radius=20 optional
  accept 5223
  note: Take the sample back to MacDonnell. SKIP the repeatable cauldron reagent exchange.

step "TURN IN [Return to Chillwind Camp] to High Priestess MacDonnell." when quest 5223 is active
  label: book1876
  goto "Western Plaguelands" 43.0 84.5 radius=20 optional
  turnin 5223

step "ACCEPT [Target: Gahrron's Withering] from High Priestess MacDonnell." when (quest 5225 is not completed and quest 5225 is not active) and quest 5223 is completed
  label: book1877
  goto "Western Plaguelands" 43.0 84.5 radius=20 optional
  accept 5225

step "ACCEPT [A Cousin Abroad] from Argent Officer Pureheart." when quest 92842 is not active and quest 92842 is not completed and game is forever and level >= 55
  label: cousin_haunt
  goto "Western Plaguelands" 43 83.5 radius=20 optional
  accept 92842
  note: Carry this to Quintus Wainworth in Mount Hyjal, Chapter 36a.

step "KILL Cauldron Lord Soulwrath beside the cauldron." when quest 5225 is active and quest 5225 is not complete
  label: book1878
  goto "Western Plaguelands" 62.5 58.5 radius=20 optional
  collect 13196 count=1 for=5225
  > LOOT the cauldron key.
  note: Keep the empty bottle. If the lord is missing, clear nearby undead and wait by the cauldron.

step "TURN IN [Target: Gahrron's Withering] at Scourge Cauldron." when quest 5225 is active
  label: book1879
  goto "Western Plaguelands" 62.5 58.5 radius=20 optional
  turnin 5225

step "ACCEPT [Return to Chillwind Camp] from Scourge Cauldron." when (quest 5226 is not completed and quest 5226 is not active) and quest 5225 is completed
  label: book1880
  goto "Western Plaguelands" 62.5 58.5 radius=20 optional
  accept 5226
  note: Take the sample back to MacDonnell. SKIP the repeatable cauldron reagent exchange.

step "Follow the east road to the Thondroril crossing." when zone is "Western Plaguelands" and quest 5903 is active and quest 5903 is not complete
  label: bridge
  goto "Western Plaguelands" 69.2 49.6 radius=20
  note: Cross the river and follow its east bank north. Save the river quests for Chapter 36.

step "Collect termites on the western edge of Plaguewood." when quest 5903 is active and quest 5903 is not complete
  label: book1847
  goto "Eastern Plaguelands" 15.9 26.8 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 19.5 34 radius=20 optional when game is classic
  use 15042
  collect 15043 count=100 for=5903
  > Collect 100 Plagueland Termites.
  note: USE the Empty Termite Jar at Large Termite Mounds. Search south and east along the tree line. Avoid elite patrols.

step "Return south along the river and cross west." when zone is "Eastern Plaguelands"
  label: west_bridge
  goto "Western Plaguelands" 69.2 49.6 radius=20
  note: Ride southwest past the farms to Chillwind Camp.

step "TURN IN [Return to Chillwind Camp] to High Priestess MacDonnell." when quest 5226 is active
  label: book1894
  goto "Western Plaguelands" 43.0 84.5 radius=20 optional
  turnin 5226

step "ACCEPT [Mission Accomplished!] from Commander Ashlam Valorfist." when (quest 5237 is not completed and quest 5237 is not active) and quest 5226 is completed
  label: book1895
  goto "Western Plaguelands" 42.7 84.0 radius=20 optional
  accept 5237

step "TURN IN [Mission Accomplished!] to Commander Ashlam Valorfist." when quest 5237 is active
  label: book1896
  goto "Western Plaguelands" 42.7 84.0 radius=20 optional
  turnin 5237

step "TURN IN [A Plague Upon Thee] to Nathaniel Dumah." when quest 5903 is active and quest 5903 is complete
  label: book1851
  goto "Western Plaguelands" 43.4 84.8 radius=20 optional
  turnin 5903

step "ACCEPT [A Plague Upon Thee] from Nathaniel Dumah." when (quest 5904 is not completed and quest 5904 is not active) and quest 5903 is completed
  label: book1852
  goto "Western Plaguelands" 43.4 84.8 radius=20 optional
  accept 5904

step "ACCEPT [A Cousin Abroad] from Argent Officer Pureheart." when quest 92842 is not active and quest 92842 is not completed and game is forever and level >= 55
  label: cousin_last
  goto "Western Plaguelands" 43 83.5 radius=20 optional
  accept 92842
  note: Carry this to Quintus Wainworth in Mount Hyjal, Chapter 36a.

step "ACCEPT [Little Pamela] from Marlene Redpath." when quest 5142 is not active and quest 5142 is not completed and (quest 5601 is not active and quest 5601 is not completed and quest 5149 is not active and quest 5149 is not completed and level >= 50)
  label: pam_last
  optional
  goto "Western Plaguelands" 49.2 78.6 radius=20 optional
  accept 5142
  note: Inside the house. Keep this for Darrowshire in Chapter 36.

step "Hunt Diseased Wolves north of Dalson's Tears." when quest 4984 is active and quest 4984 is not complete
  label: book1846
  goto "Western Plaguelands" 46.6 43.8 radius=20 optional
  complete 4984
  > KILL 8 Diseased Wolves.
  note: Sweep east along the fields toward 51.8, 47.0 if needed.

step "PLACE the termite barrel at the Northridge Lumber Mill and interact with the barrel." when quest 5904 is active
  label: book1891
  goto "Western Plaguelands" 48.3 32.0 radius=20 optional
  use 15044
  turnin 5904
  note: Inside the mill, use the Barrel of Plagueland Termites on the crate, then click the barrel.

step "ACCEPT [A Plague Upon Thee] from the barrel." when (quest 6389 is not completed and quest 6389 is not active) and quest 5904 is completed
  label: book1892
  goto "Western Plaguelands" 48.3 32.0 radius=20 optional
  accept 6389
  note: Release the termites here before leaving. Keep the barrel for Nathaniel.

step "ACCEPT [Unfinished Business] from Kirsta Deepshadow." when quest 6004 is not active and quest 6004 is not completed and level >= 50
  label: book1881
  goto "Western Plaguelands" 51.9 28.1 radius=20 optional
  accept 6004
  note: Look down in the ravine. Approach from the south.

step "Hunt Scarlet Knights near the mill road." when quest 6004 is active and quest 6004 is not complete
  label: knights
  goto "Western Plaguelands" 49.6 33.2 radius=20 optional
  complete 6004 objective=4
  > KILL 2 Scarlet Knights.

step "Follow the road south toward the Scarlet camps." when quest 6004 is active and quest 6004 is not complete
  label: mages
  goto "Western Plaguelands" 51.3 40.5 radius=20 optional
  complete 6004 objective=3
  > KILL 2 Scarlet Mages.

step "Clear the southern Scarlet camp." when quest 6004 is active and quest 6004 is not complete
  label: grouped_book1882
  goto "Western Plaguelands" 51.9 43.8 radius=20 optional
  complete 6004 objective=1
  > KILL 2 Scarlet Medics.
  complete 6004 objective=2
  > KILL 2 Scarlet Hunters.

step "TURN IN [Unfinished Business] to Kirsta Deepshadow." when quest 6004 is active
  label: book1886
  goto "Western Plaguelands" 51.9 28.1 radius=20 optional
  turnin 6004

step "ACCEPT [Unfinished Business] from Kirsta Deepshadow." when (quest 6023 is not completed and quest 6023 is not active) and quest 6004 is completed
  label: book1887
  goto "Western Plaguelands" 51.9 28.1 radius=20 optional
  accept 6023

step "Find Radley by the eastern camp." when quest 6023 is active and quest 6023 is not complete
  label: book1888
  goto "Western Plaguelands" 57.8 36.1 radius=20 optional
  complete 6023 objective=1
  > KILL Huntsman Radley.

step "Check the watchtower by the Hearthglen road." when quest 6023 is active and quest 6023 is not complete
  label: book1889
  goto "Western Plaguelands" 55.2 23.6 radius=20 optional
  complete 6023 objective=2
  > KILL Cavalier Durgen.
  note: Look upstairs and along the road. Avoid the elite patrol.

step "TURN IN [Unfinished Business] to Kirsta Deepshadow." when quest 6023 is active
  label: book1890
  goto "Western Plaguelands" 51.9 28.1 radius=20 optional
  turnin 6023
  note: SKIP the third [Unfinished Business]. The Hearthglen lookout is an elite objective.

step "TURN IN [The Wildlife Suffers Too] to Mulgris Deepriver." when quest 4984 is active
  label: book1866
  goto "Western Plaguelands" 53.7 64.7 radius=20 optional
  turnin 4984

step "ACCEPT [The Wildlife Suffers Too] from Mulgris Deepriver." when (quest 4985 is not completed and quest 4985 is not active) and quest 4984 is completed
  label: book1867
  goto "Western Plaguelands" 53.7 64.7 radius=20 optional
  accept 4985

step "Circle the fields northeast of Mulgris." when quest 4985 is active and quest 4985 is not complete
  label: book1868
  goto "Western Plaguelands" 55.8 58.6 radius=20 optional
  complete 4985
  > KILL 8 Diseased Grizzlies.
  note: Follow the fields east toward 58, 60 and loop back to the house.

step "TURN IN [The Wildlife Suffers Too] to Mulgris Deepriver." when quest 4985 is active
  label: book1869
  goto "Western Plaguelands" 53.7 64.7 radius=20 optional
  turnin 4985

step "ACCEPT [Glyphed Oaken Branch] from Mulgris Deepriver." when quest 4986 is not active and quest 4986 is not completed and quest 4985 is completed
  label: branch
  optional
  goto "Western Plaguelands" 53.7 64.7 radius=20 optional
  accept 4986
  note: Keep the branch for Mathrengyl Bearwalker in Darnassus. Chapter 36 stops there on the way through Auberdine on Forever.

step "ACCEPT [Scholomance] from Commander Ashlam Valorfist." when game is forever and level >= 55 and (quest 5533 is not active and quest 5533 is not completed and quest 5097 is completed and (game is classic or level >= 55))
  label: cp144_scholo
  goto "Western Plaguelands" 42.7 84 radius=20 optional
  accept 5533

step "TURN IN [Scholomance] to Alchemist Arbington." when game is forever and level >= 55 and (quest 5533 is active)
  label: cp144_arbington
  goto "Western Plaguelands" 42.7 83.8 radius=20 optional
  turnin 5533

step "ACCEPT [Skeletal Fragments] from Alchemist Arbington." when game is forever and level >= 55 and (quest 5537 is not active and quest 5537 is not completed and quest 5533 is completed and (game is classic or level >= 55))
  label: cp144_fragments
  goto "Western Plaguelands" 42.7 83.8 radius=20 optional
  accept 5537
  note: Loot skeletal undead at the farms as you go.

step "Finish collecting Skeletal Fragments on Sorrow Hill." when quest 5537 is active and quest 5537 is not complete
  label: bone_loot
  goto "Western Plaguelands" 50.3 79.1 radius=20 optional
  collect 14619 count=15 for=5537
  > LOOT 15 Skeletal Fragments from skeletons.

step "TURN IN [A Plague Upon Thee] to Nathaniel Dumah." when quest 6389 is active
  label: book1893
  goto "Western Plaguelands" 43.4 84.8 radius=20 optional
  turnin 6389

step "TURN IN [Skeletal Fragments] to Alchemist Arbington." when quest 5537 is active
  label: bone_end
  goto "Western Plaguelands" 42.7 83.8 radius=20 optional
  turnin 5537
  note: SKIP [Mold Rhymes With...]. The dungeon key chain requires materials, gold and an elite kill.

step "ACCEPT [A Cousin Abroad] from Argent Officer Pureheart." when quest 92842 is not active and quest 92842 is not completed and game is forever and level >= 55
  label: cousin_finish
  goto "Western Plaguelands" 43 83.5 radius=20 optional
  accept 92842
  note: Carry this to Quintus Wainworth in Mount Hyjal, Chapter 36a.

step "Continue to the eligible eastern quests before the higher-level Chillwind assignments." when game is forever and level < 56
  label: level56
  goto "Western Plaguelands" 42.93 85.06 radius=20 optional
  note: The eastern river chain opens at 53. The Scholomance introduction and Skeletal Fragments open at 55; retry them on the later Chillwind visit.

step "Regroup at the Chillwind flight point."
  label: handoff
  goto "Western Plaguelands" 42.93 85.06 radius=20
  note: Continue east with Chapter 36. Keep any Pamela or Hyjal deliveries in your log.
]])
