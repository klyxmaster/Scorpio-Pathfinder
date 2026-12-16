ScorpioPathfinder.LoadBundled([[
format 2
names
  item 211527 "Cozy Sleeping Bag"
  quest 564 "Costly Menace"
  quest 500 "Crushridge Bounty"
  quest 98209 "Bloom of the Heavens"
  quest 98096 "Sisters In Duty"
  quest 1044 "Answered Questions"
  quest 96797 "The Orphan"
  quest 603 "Ansirem's Key"
  quest 602 "Magical Analysis"
  quest 162 "Rise of the Silithid"
  quest 485 "Find OOX-09/HL!"
  quest 522 "Assassin's Contract"
  quest 523 "Baron's Demise"
  quest 525 "Further Mysteries"
  quest 537 "Dark Council"
  quest 551 "The Ensorcelled Parchment"
  quest 554 "Stormpike's Deciphering"
  quest 580 "Whiskey Slim's Lost Grog"
  quest 626 "Cortello's Riddle"
  quest 647 "MacKreel's Moonshine"
  quest 661 "Hints of a New Plague?"
  quest 836 "Rescue OOX-09/HL!"
  quest 978 "Moontouched Wildkin"
  quest 979 "Find Ranshalla"
  quest 1052 "Down the Scarlet Path"
  quest 1081 "Reception from Tyrande"
  quest 1449 "To The Hinterlands"
  quest 1450 "Gryphon Master Talonaxe"
  quest 1451 "Rhapsody Shindigger"
  quest 1452 "Rhapsody's Kalimdor Kocktail"
  quest 1469 "Rhapsody's Tale"
  quest 2877 "Skulk Rock Clean-up"
  quest 2880 "Troll Necklace Bounty"
  quest 2881 "Troll Necklace Bounty"
  quest 2939 "In Search of Knowledge"
  quest 2940 "Feralas: A History"
  quest 2941 "The Borrower"
  quest 2943 "Return to Troyas"
  quest 2944 "The Super Snapper FX"
  quest 2972 "Doling Justice"
  quest 2988 "Witherbark Cages"
  quest 2989 "The Altar of Zul"
  quest 2990 "Thadius Grimshade"
  quest 3022 "Handle With Care"
  quest 3661 "Favored of Elune?"
  quest 3843 "The Newest Member of the Family"
  quest 4267 "Rise of the Silithid"
  quest 4297 "Food for Baby"
  quest 4298 "Becoming a Parent"
  quest 4493 "March of the Silithid"
  quest 79975 "Eagle's Fist"
  quest 79976 "This Must Be The Place"
  quest 86615 "Treaty Obligations"
  quest 86616 "Repurposed Totems"
  quest 86620 "Fledgling Rescue"
  quest 92432 "An Alarming Request"
  quest 95534 "Strahnbrad Mystery"
  quest 95786 "An Acquaintance in Southshore"
  quest 95787 "Take Two With Water"
  quest 95788 "Magics of the Drowned City"
  quest 95798 "The Web of Magic"
  quest 95799 "Findings for the Explorer's League"
  quest 98059 "Hillsbrad's Hoard"
  quest 98071 "Brewer's Trade"
  quest 98219 "The Shamed Lieutenant"
  quest 98459 "A Lack of Virtue"
  quest 98463 "Talk of the Town"
  item 3668 "Assassin's Contract"
  item 3706 "Ensorcelled Parchment"
  item 8704 "OOX-09/HL Distress Beacon"
  item 213421 "Singed Note"
  item 279386 "Sealed Company Request"
  item 279390 "Case of Fallrook Varietal"
  zone 1417 "Arathi Highlands"
  zone 1438 "Teldrassil"
  zone 1457 "Darnassus"
  zone 1425 "The Hinterlands"
  zone 1416 "Alterac Mountains"
  zone 1439 "Darkshore"
  zone 1444 "Feralas"
  zone 1424 "Hillsbrad Foothills"
  zone 1437 "Wetlands"

guide a-29-hinterlands-alterac
title: Chapter 29: The Hinterlands & Alterac (41-44)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 41-44
version: 19
next: a-30-searing-gorge

step "Meet the flight master at Feathermoon Stronghold." when zone is "Feralas"
  label: book1423_fp
  goto "Feralas" 30.24 43.25 radius=20
  note: If carrying the timed egg, deliver it first. Save the island errands for your next visit.

step "FLY to Auberdine."
  label: book1423
  requires: book1423_fp
  fly "Auberdine" when zone is not "Darkshore"
  enter "Darkshore"
  note: Connect through a known Alliance flight point if needed.

step "TURN IN [Bloom of the Heavens] to Thundris Windweaver if carried from Menethil." when game is forever and zone is "Darkshore" and quest 98209 is active
  label: cp50_bloom_recovery
  goto "Darkshore" 37.39 40.13 radius=20 optional
  turnin 98209

step "Take the north pier for Rut'theran Village." when ((zone is "Darkshore" and quest 3843 is not active and ((quest 2972 is active or quest 1081 is active or quest 4267 is active or quest 162 is active) or quest 3022 is active or quest 2939 is active or quest 2940 is active or (quest 2939 is completed and quest 2940 is not active and quest 2940 is not completed and level >= 42) or (quest 2940 is completed and quest 2941 is not active and quest 2941 is not completed and level >= 42) or (quest 3661 is active and quest 3661 is complete) or (quest 3661 is not active and quest 3661 is not completed and level >= 42) or (quest 3661 is completed and quest 978 is not active and quest 978 is not completed and level >= 52) or (quest 978 is active and quest 978 is complete) or (quest 978 is completed and quest 979 is not active and quest 979 is not completed and level >= 52) or (quest 2944 is active and quest 2944 is complete) or (quest 2944 is completed and quest 2943 is not active and quest 2943 is not completed and level >= 42))) or zone is "Darkshore" and quest 3843 is not active and quest 1044 is active)
  label: book1423a
  goto "Darkshore" 33.2 40.2 radius=20
  note: The southern boat goes to Menethil. Save that crossing for after the deliveries.

step "Sail to Rut'theran Village and disembark."
  label: spf29_ruttheran_arrival
  requires: book1423a
  enter "Teldrassil"

step "TURN IN [Handle With Care] to Erelas Ambersky." when quest 3843 is not active and quest 3022 is active
  label: spf29_3022_turnin
  goto "Teldrassil" 55.45 92 radius=20 optional
  turnin 3022

step "TURN IN [Favored of Elune?] to Erelas Ambersky." when quest 3843 is not active and quest 3661 is active and quest 3661 is complete
  label: feathers_old
  goto "Teldrassil" 55.45 92 radius=20 optional
  turnin 3661

step "ACCEPT [Favored of Elune?] from Erelas Ambersky." when quest 3843 is not active and quest 3661 is not active and quest 3661 is not completed and zone is "Teldrassil" and level >= 42
  label: feathers
  goto "Teldrassil" 55.45 92 radius=20 optional
  accept 3661
  note: Pick up loose feathers in the Hinterlands. Return them to Erelas on the Chapter 31 Rut'theran stop.

step "ACCEPT [Moontouched Wildkin] from Erelas Ambersky." when quest 3843 is not active and quest 978 is not active and quest 978 is not completed and quest 3661 is completed and zone is "Teldrassil" and level >= 52
  label: snow
  goto "Teldrassil" 55.45 92 radius=20 optional
  accept 978
  note: Gather the feathers during Chapter 33. Return them to Erelas for [Find Ranshalla].

step "TURN IN [Moontouched Wildkin] to Erelas Ambersky." when quest 978 is active and quest 978 is complete and quest 3843 is not active
  label: ch29_978_turnin
  goto "Teldrassil" 55.45 92 radius=20 optional
  turnin 978

step "ACCEPT [Find Ranshalla] from Erelas Ambersky." when quest 979 is not active and quest 979 is not completed and level >= 52 and quest 978 is completed and quest 3843 is not active
  label: ch29_979_accept
  goto "Teldrassil" 55.45 92 radius=20 optional
  accept 979
  note: Chapter 33 visits Ranshalla.

step "TURN IN [In Search of Knowledge] to Daryn Lightwind." when quest 2939 is active and quest 3843 is not active
  label: ch29_2939_turnin
  goto "Teldrassil" 55.4 92.2 radius=20 optional
  turnin 2939
  note: Go upstairs in the building beside Erelas. Look for the book nearby.

step "ACCEPT [Feralas: A History] from the book on the upper floor." when quest 2940 is not active and quest 2940 is not completed and level >= 42 and quest 2939 is completed and quest 3843 is not active
  label: ch29_2940_accept
  goto "Teldrassil" 55.2 91.5 radius=20 optional
  accept 2940
  note: Click the book upstairs, then speak to Daryn again.

step "TURN IN [Feralas: A History] to Daryn Lightwind." when quest 2940 is active and quest 3843 is not active
  label: ch29_2940_turnin
  goto "Teldrassil" 55.4 92.2 radius=20 optional
  turnin 2940

step "ACCEPT [The Borrower] from Daryn Lightwind." when quest 2941 is not active and quest 2941 is not completed and level >= 42 and quest 2940 is completed and quest 3843 is not active
  label: ch29_2941_accept
  goto "Teldrassil" 55.4 92.2 radius=20 optional
  accept 2941
  note: In Chapter 31, give the letter to Curgle Cranklehop in Gadgetzan at 52.4, 26.9. SKIP [The Super Snapper FX] on the solo route. Gammerita is elite.

step "TURN IN [The Super Snapper FX] to Daryn Lightwind." when quest 2944 is active and quest 2944 is complete and quest 3843 is not active
  label: ch29_2944_turnin
  goto "Teldrassil" 55.4 92.2 radius=20 optional
  turnin 2944

step "ACCEPT [Return to Troyas] from Daryn Lightwind." when quest 2943 is not active and quest 2943 is not completed and level >= 42 and quest 2944 is completed and quest 3843 is not active
  label: ch29_2943_accept
  goto "Teldrassil" 55.4 92.2 radius=20 optional
  accept 2943
  note: Bring the book to Troyas Moonbreeze on your next Feathermoon visit.

step "Take the pink portal to Darnassus." when ((zone is "Teldrassil" and quest 3843 is not active and (quest 2972 is active or quest 1081 is active or quest 4267 is active or quest 162 is active)) or zone is "Teldrassil" and quest 3843 is not active and quest 1044 is active)
  label: temple_in
  goto "Teldrassil" 55.9 89.6 radius=20
  note: Take the portal, then head south to the Temple of the Moon. SKIP [Starfall] if offered. Chapter 32 uses the alternate [To Winterspring!] lead.

step "TURN IN [Rise of the Silithid] to Gracina Spiritmight." when quest 4267 is active and quest 3843 is not active
  label: ch29_4267_turnin
  goto "Darnassus" 41.8 85.6 radius=20 optional
  turnin 4267
  note: Give her Raschal's Report on the lower floor. Tyrande is upstairs.

step "TURN IN [Rise of the Silithid] to Gracina Spiritmight." when quest 162 is active and quest 3843 is not active
  label: ch29_162_turnin
  goto "Darnassus" 41.8 85.6 radius=20 optional
  turnin 162
  note: This is the Insect Analysis Report from Tanaris.

step "ACCEPT [March of the Silithid] from Gracina Spiritmight." when quest 4493 is not active and quest 4493 is not completed and level >= 50 and quest 162 is completed and quest 3843 is not active and zone is "Darnassus"
  label: ch29_4493_accept
  goto "Darnassus" 41.8 85.6 radius=20 optional
  accept 4493
  note: Deliver this in Gadgetzan in Chapter 31.

step "TURN IN [Doling Justice] to Tyrande Whisperwind." when quest 3843 is not active and quest 2972 is active
  label: book1423b
  goto "Darnassus" 39.1 81.6 radius=20 optional
  turnin 2972
  note: [An Orphan Looking For a Home] starts with Kindal back in Feralas. Plan the one-hour egg delivery on a separate trip.

step "TURN IN [Reception from Tyrande] to Tyrande Whisperwind." when quest 3843 is not active and quest 1081 is active
  label: book1423c
  goto "Darnassus" 39.1 81.6 radius=20 optional
  turnin 1081

step "ACCEPT [Sisters In Duty] from Sentinel Dalia Sunblade." when game is forever and zone is "Darnassus" and quest 3843 is not active and level >= 45 and quest 98067 is completed and quest 98096 is not active and quest 98096 is not completed
  label: spf16_a98096
  goto "Darnassus" 39.67 89.53 radius=20 optional
  accept 98096

step "TURN IN [Answered Questions] to Thyn'tel Bladeweaver." when quest 1044 is active and (zone is "Darnassus" and quest 3843 is not active)
  label: spf16_t1044
  goto "Darnassus" 61.78 39.15 radius=20 optional
  turnin 1044

step "Return to the pink portal northwest of the temple." when zone is "Darnassus"
  label: temple_out
  goto "Darnassus" 30 41 radius=20
  note: Step through to Rut'theran Village.

step "Meet Vesprystus at the village flight point." when zone is "Darnassus" or zone is "Teldrassil"
  label: spf29_auberdine_fly_fp
  goto "Teldrassil" 58.4 94 radius=20

step "Learn the Rut'theran Village flight path from Vesprystus." when zone is "Teldrassil" and taxi "Rut'theran Village" is not known
  label: village_taxi
  requires: spf29_auberdine_fly_fp
  goto "Teldrassil" 58.4 94 radius=20 optional
  taxi "Rut'theran Village"

step "FLY to Auberdine."
  label: spf29_auberdine_fly
  requires: spf29_auberdine_fly_fp
  fly "Auberdine" when zone is not "Darkshore"
  enter "Darkshore"
  note: If no flight is available, use the boat to Auberdine. The step clears when you reach Darkshore.

step "Take the southern pier for Menethil Harbor." when zone is "Darkshore"
  label: book1424
  goto "Darkshore" 32.3 44.1 radius=20
  note: Forever sails to Menethil, then Southshore. Stay aboard for Southshore unless delivering to Bart. Classic disembarks at Menethil.

step "Sail to Menethil Harbor and leave the ship." when game is classic or (game is forever and quest 98459 is active and quest 98459 is complete)
  label: menethil
  requires: book1424
  enter "Wetlands"
  note: On Forever, reboard the Southshore boat after visiting Bart.

step "Learn the Menethil Harbor flight path from Shellei Brondir." when zone is "Wetlands" and taxi "Menethil Harbor" is not known and (game is classic or (game is forever and quest 98459 is active and quest 98459 is complete))
  label: harbor_taxi
  goto "Wetlands" 9.5 59.7 radius=20 optional
  taxi "Menethil Harbor"

step "TURN IN [A Lack of Virtue] to Bart Tidewater." when game is forever and quest 98459 is active and quest 98459 is complete and zone is "Wetlands"
  label: ch29_98459_turnin
  goto "Wetlands" 9.4 59 radius=20 optional
  turnin 98459

step "Stay on the boat through Menethil. Get off at Southshore." when game is forever and (quest 98459 is not active or quest 98459 is not complete)
  label: south_ship
  requires: book1424
  enter "Hillsbrad Foothills"
  note: If you got off in Menethil, board the next Southshore boat.

step "Go to Shellei Brondir at Menethil Harbor." when game is classic and zone is "Wetlands"
  label: book1425_fp
  goto "Wetlands" 9.5 59.7 radius=20

step "FLY to Southshore."
  label: book1425
  requires: book1425_fp
  fly "Southshore" when zone is not "Hillsbrad Foothills"
  enter "Hillsbrad Foothills"
  note: If Southshore is unknown, fly to Refuge Pointe and ride west through Thoradin's Wall.

step "Learn the Southshore flight path from Darla Harris." when taxi "Southshore" is not known
  label: south_fp
  goto "Hillsbrad Foothills" 49.3 52.3 radius=20 optional
  taxi "Southshore"

step "Go straight to Darla Harris for the timed egg." when quest 3843 is active and zone is "Hillsbrad Foothills" and taxi "Aerie Peak" is known
  label: rush_fp
  goto "Hillsbrad Foothills" 49.3 52.3 radius=20

step "FLY to Aerie Peak with the egg." when quest 3843 is active
  label: rush_fly
  requires: rush_fp
  fly "Aerie Peak" when zone is not "The Hinterlands"
  enter "The Hinterlands"
  note: If disconnected, ride northeast past Durnholde to the pass at 84, 32.

step "Ride east past Durnholde with the egg." when quest 3843 is active and zone is "Hillsbrad Foothills"
  label: rush_road
  goto "Hillsbrad Foothills" 68 58 radius=20

step "Take the trail northeast of the keep." when quest 3843 is active and zone is "Hillsbrad Foothills"
  label: rush_pass
  goto "Hillsbrad Foothills" 84 32 radius=20
  note: Stay on the uphill trail into the Hinterlands.

step "Follow the uphill trail between the cliffs." when quest 3843 is active
  label: rush_climb
  requires: rush_pass
  goto "The Hinterlands" 6.6 61.5 radius=20

step "Reach Agnar on the lower level before the egg expires." when quest 3843 is active
  label: rush_arrival
  goto "The Hinterlands" 14.2 43.6 radius=20
  note: Use the lower entrance. Skip the upper flight platform until the egg is delivered.

step "TURN IN [The Newest Member of the Family] to Agnar Beastamer." when quest 3843 is active
  label: pet
  goto "The Hinterlands" 14.2 43.6 radius=20 optional
  turnin 3843
  note: Finish the timed delivery now. The main route returns after Southshore.

step "ACCEPT [Food for Baby] from Agnar Beastamer." when quest 4297 is not active and quest 4297 is not completed and level >= 38 and quest 3843 is completed and zone is "The Hinterlands"
  label: rush_baby
  requires: rush_arrival
  goto "The Hinterlands" 14.2 43.6 radius=20 optional
  accept 4297
  note: The stalkers are on the later eastern loop.

step "Climb to Guthrum for the Southshore return." when zone is "The Hinterlands" and quest 3843 is completed
  label: rush_back
  requires: rush_arrival
  goto "The Hinterlands" 11.07 46.15 radius=20
  note: Learn the flight path before leaving.

step "Learn the Aerie Peak flight path before leaving." when taxi "Aerie Peak" is not known
  label: rush_taxi
  requires: rush_back
  goto "The Hinterlands" 11.07 46.15 radius=20 optional
  taxi "Aerie Peak"

step "FLY back to Southshore for the mainland quests."
  label: rush_return
  requires: rush_back
  fly "Southshore" when zone is not "Hillsbrad Foothills"
  enter "Hillsbrad Foothills"
  note: If unavailable, return through the pass and follow the road west.

step "TURN IN [MacKreel's Moonshine] to Brewmeister Bilger." when quest 647 is active
  label: ch29_647_turnin
  goto "Hillsbrad Foothills" 52.1 58.7 radius=20 optional
  turnin 647

step "TURN IN [Brewer's Trade] to Brewmeister Bilger." when game is forever and quest 98071 is active and quest 98071 is complete
  label: ch29_98071_turnin
  goto "Hillsbrad Foothills" 52.1 58.7 radius=20 optional
  turnin 98071

step "ACCEPT [Brewer's Trade] from Brewmeister Bilger." when game is forever and quest 98071 is not active and quest 98071 is not completed and level >= 23
  label: ch29_98071_accept
  goto "Hillsbrad Foothills" 52.1 58.7 radius=20 optional
  accept 98071
  note: Take the case to Dun Garok after the northern loop.

step "ACCEPT [A Lack of Virtue] from Tom Half-fish Wilson at the docks." when game is forever and quest 98459 is not active and quest 98459 is not completed and level >= 18 and zone is "Hillsbrad Foothills"
  label: ch29_98459_accept
  optional
  goto "Hillsbrad Foothills" 51.2 66.4 radius=20 optional
  accept 98459
  note: Carry Tom's Gift to Bart at Menethil Harbor on your next visit. Choose Next to save a quest slot.

step "TURN IN [The Shamed Lieutenant] to Lieutenant Farren Orinelle." when game is forever and quest 98219 is active
  label: ch29_98219_turnin
  goto "Hillsbrad Foothills" 51.5 58.4 radius=20 optional
  turnin 98219

step "TURN IN [Down the Scarlet Path] to Raleigh the Devout." when quest 1052 is active
  label: ch29_1052_turnin
  goto "Hillsbrad Foothills" 51.5 58.4 radius=20 optional
  turnin 1052
  note: SKIP [In the Name of the Light]. Scarlet Monastery dungeon.

step "ACCEPT [Talk of the Town] from Barkeep Kelly." when game is forever and quest 98463 is not active and quest 98463 is not completed and level >= 28
  label: ch29_98463_accept
  goto "Hillsbrad Foothills" 51.6 58.6 radius=20 optional
  accept 98463
  note: Keep this for Nixxrax Fillamug in the Booty Bay tavern. Chapter 34 tracks the delivery.

step "ACCEPT [The Ensorcelled Parchment] from the Ensorcelled Parchment." when level >= 30 and quest 551 is not active and quest 551 is not completed and item 3706 >= 1
  label: seal_early
  use 3706
  accept 551

step "TURN IN [Costly Menace] to Darren Malvew." when quest 564 is active and quest 564 is complete
  label: cp123_lion_turn
  goto "Hillsbrad Foothills" 52.4 56 radius=20 optional
  turnin 564

step "TURN IN [Crushridge Bounty] to Marshal Redpath." when quest 500 is active and quest 500 is complete
  label: cp123_ogre_turn
  goto "Hillsbrad Foothills" 49.5 58.7 radius=20 optional
  turnin 500

step "TURN IN [The Ensorcelled Parchment] to Loremaster Dibbs." when zone is "Hillsbrad Foothills" and quest 551 is active
  label: dibbs_early
  goto "Hillsbrad Foothills" 50.6 57.1 radius=20 optional
  turnin 551

step "ACCEPT [Stormpike's Deciphering] from Loremaster Dibbs." when level >= 28 and quest 554 is not active and quest 554 is not completed and quest 551 is completed
  label: stormpike
  goto "Hillsbrad Foothills" 50.6 57.1 radius=20 optional
  accept 554
  note: Visit Prospector Stormpike at 74.6, 11.7 in Ironforge in Chapter 30. SKIP [Preserving Knowledge] if offered. It requires elite ogres.

step "TURN IN [An Acquaintance in Southshore] to Loremaster Dibbs." when game is forever and quest 95786 is active
  label: ch29_95786_turnin
  goto "Hillsbrad Foothills" 50.6 57.1 radius=20 optional
  turnin 95786
  note: SKIP [Take Two With Water] and [Magics of the Drowned City]. Both require the dungeon.

step "TURN IN [Take Two With Water] to Loremaster Dibbs." when game is forever and quest 95787 is active and quest 95787 is complete
  label: ch29_95787_turnin
  goto "Hillsbrad Foothills" 50.6 57.1 radius=20 optional
  turnin 95787

step "ACCEPT [Findings for the Explorer's League] from Loremaster Dibbs." when game is forever and quest 95799 is not active and quest 95799 is not completed and level >= 30 and quest 95787 is completed
  label: ch29_95799_accept
  optional
  goto "Hillsbrad Foothills" 50.6 57.1 radius=20 optional
  accept 95799
  note: Visit Historian Karnik in Ironforge in Chapter 30. If Dibbs has no follow-up, choose Next.

step "TURN IN [Magics of the Drowned City] to Loremaster Dibbs." when game is forever and quest 95788 is active and quest 95788 is complete
  label: ch29_95788_turnin
  goto "Hillsbrad Foothills" 50.6 57.1 radius=20 optional
  turnin 95788

step "ACCEPT [The Web of Magic] from Loremaster Dibbs." when game is forever and quest 95798 is not active and quest 95798 is not completed and level >= 30 and quest 95788 is completed
  label: ch29_95798_accept
  optional
  goto "Hillsbrad Foothills" 50.6 57.1 radius=20 optional
  accept 95798
  note: Deliver the fetish to Abra Cadabra during the Dalaran visit in this chapter.

step "ACCEPT [Costly Menace] from Darren Malvew if deferred in Chapter 19." when level >= 30 and quest 564 is not active and quest 564 is not completed
  label: cp123_lion_accept
  goto "Hillsbrad Foothills" 52.4 56 radius=20 optional
  accept 564

step "ACCEPT [Crushridge Bounty] from Marshal Redpath if deferred in Chapter 19." when level >= 30 and quest 500 is not active and quest 500 is not completed
  label: cp123_ogre_accept
  goto "Hillsbrad Foothills" 49.5 58.7 radius=20 optional
  accept 500

step "TURN IN [Hints of a New Plague?] to Phin Odelic." when quest 661 is active
  label: ch29_661_turnin
  goto "Hillsbrad Foothills" 50.35 59.05 radius=20 optional
  turnin 661

step "TURN IN [Further Mysteries] to Magistrate Henry Maleb." when quest 525 is active
  label: ch29_525_turnin
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  turnin 525

step "ACCEPT [Dark Council] from Magistrate Henry Maleb." when level >= 30 and quest 537 is not active and quest 537 is not completed and quest 525 is completed
  label: dark
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  accept 537
  note: The first targets are in Strahnbrad. Keep the quest through the lake camps for Nagaz.

step "TURN IN [Baron's Demise] to Magistrate Henry Maleb." when quest 523 is active and quest 523 is complete
  label: baron_end_early
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  turnin 523

step "TURN IN [Dark Council] to Magistrate Henry Maleb." when quest 537 is active and quest 537 is complete
  label: book1428_early
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  turnin 537

step "TURN IN [Strahnbrad Mystery] to Kundric Zanden." when game is forever and quest 95534 is active and quest 95534 is complete
  label: kundric_early
  goto "Hillsbrad Foothills" 48.6 59 radius=20 optional
  turnin 95534

step "Check for the Southshore assassin attack." when quest 522 is not active and quest 522 is not completed and item 3668 < 1
  label: assassin_event
  optional
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  collect 3668 count=1
  note: If the crier raises the alarm, tag and loot a Shadowy Assassin behind the hall. Choose Next if the event is down.

step "ACCEPT [Assassin's Contract] from the Assassin's Contract." when level >= 30 and quest 522 is not active and quest 522 is not completed and item 3668 >= 1
  label: contract
  use 3668
  accept 522

step "TURN IN [Assassin's Contract] to Magistrate Henry Maleb." when quest 522 is active
  label: contract_end
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  turnin 522

step "ACCEPT [Baron's Demise] from Magistrate Henry Maleb." when level >= 30 and quest 523 is not active and quest 523 is not completed and quest 522 is completed
  label: baron
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  accept 523
  note: Check the inn basement at 60.3, 43.1 before riding to the lake camps.

step "ACCEPT [An Alarming Request] from Emissary Jacques." when game is forever and quest 92432 is not active and quest 92432 is not completed and level >= 30
  label: ch29_92432_accept
  goto "Hillsbrad Foothills" 48.2 60 radius=20 optional
  accept 92432
  note: Visit the image outside Dalaran on the western loop. Stay outside the dungeon.

step "TURN IN [Hillsbrad's Hoard] to Captain McManus." when game is forever and quest 98059 is active and quest 98059 is complete
  label: hoard_ready
  goto "Hillsbrad Foothills" 46.4 50.2 radius=20 optional
  turnin 98059

step "ACCEPT [Hillsbrad's Hoard] from Captain McManus." when game is forever and quest 98059 is not active and quest 98059 is not completed and level >= 23
  label: ch29_98059_accept
  goto "Hillsbrad Foothills" 46.4 50.2 radius=20 optional
  accept 98059
  note: Use the request in the town hall west of here. Return after the lakeshore visit if you are also carrying [An Alarming Request].

step "Follow the west road to Hillsbrad Fields." when game is forever and quest 98059 is active and quest 98059 is not complete
  label: fields
  goto "Hillsbrad Foothills" 36 46 radius=20
  note: Stay on the road toward the town hall.

step "Use the Sealed Company Request at the town hall lectern." when game is forever and quest 98059 is active and quest 98059 is not complete
  label: lectern
  goto "Hillsbrad Foothills" 29.7 41.7 radius=20 optional
  use 279386
  complete 98059
  > Deliver the request to the Hillsbrad council.
  note: Stand at the lectern in front of the magistrate's usual spot.

step "Ride northwest toward Lordamere Lake." when (game is forever and (quest 92432 is active or quest 95798 is active)) or quest 602 is active
  label: mod_west
  goto "Hillsbrad Foothills" 27.5 24.8 radius=20
  note: Skirt the hills west of the ruins. Avoid the ogres.

step "Follow the lakeside path north." when game is forever and (quest 92432 is active or quest 95798 is active)
  label: mod_lake
  goto "Hillsbrad Foothills" 17.8 13.5 radius=20
  note: Watch for the image outside the city at water level.

step "TURN IN [An Alarming Request] to the Image of Archmage Modera." when game is forever and quest 92432 is active
  label: ch29_92432_turnin
  goto "Alterac Mountains" 7.36 59.17 radius=20 optional
  turnin 92432
  note: Find the image outside the city at lake level. SKIP [Heart of Disruption] and [Starving Arcane]. Both require the City of Dalaran dungeon.
  note: SKIP [Friend of the Kirin Tor] on the solo route. Its prerequisite [Heart of Disruption] takes place in the City of Dalaran dungeon.

step "ACCEPT [The Orphan] from Orphan Matron Aria." when game is forever and level >= 45 and quest 96797 is not active and quest 96797 is not completed
  label: a29_orphan_pick
  goto "Alterac Mountains" 21.62 73.18 radius=20 optional
  accept 96797

step "TURN IN [The Web of Magic] to Abra Cadabra." when game is forever and quest 95798 is active
  label: spf_95798_deliver
  goto "Alterac Mountains" 12 70.5 radius=20 optional
  turnin 95798
  note: Enter the city through the gate and follow the streets to Abra.

step "TURN IN [Magical Analysis] to Archmage Ansirem Runeweaver." when quest 602 is active
  label: spf_602_deliver
  goto "Alterac Mountains" 14.2 59.7 radius=20 optional when game is forever
  goto "Alterac Mountains" 18.8 78.5 radius=20 optional when game is classic
  turnin 602

step "ACCEPT [Ansirem's Key] from Archmage Ansirem Runeweaver." when quest 602 is completed and level >= 32 and quest 603 is not active and quest 603 is not completed
  label: spf_603_accept
  goto "Alterac Mountains" 14.2 59.7 radius=20 optional when game is forever
  goto "Alterac Mountains" 18.8 78.5 radius=20 optional when game is classic
  accept 603

step "Return south along the lakeshore."
  label: mod_out
  requires: mod_west
  goto "Hillsbrad Foothills" 18.6 20.1 radius=20

step "Ride southeast toward the Southshore road."
  label: mod_fields
  requires: mod_out
  goto "Hillsbrad Foothills" 31.9 30.3 radius=20

step "TURN IN [Hillsbrad's Hoard] to Captain McManus." when game is forever and quest 98059 is active and quest 98059 is complete
  label: ch29_98059_turnin
  goto "Hillsbrad Foothills" 46.4 50.2 radius=20 optional
  turnin 98059

step "ACCEPT [Strahnbrad Mystery] from the Singed Note." when level >= 25 and game is forever and quest 95534 is not active and quest 95534 is not completed and item 213421 >= 1
  label: note_start
  optional
  use 213421
  accept 95534

step "KILL 8 Mountain Lions for [Costly Menace]." when quest 564 is active and quest 564 is not complete
  label: cp123_lion_a
  goto "Hillsbrad Foothills" 38.5 22.5 radius=20 optional
  complete 564 objective=1
  > Kill 8 Mountain Lions.

step "KILL 10 Hulking Mountain Lions for [Costly Menace]." when quest 564 is active and quest 564 is not complete
  label: cp123_lion_b
  goto "Hillsbrad Foothills" 46.7 19.8 radius=20 optional
  complete 564 objective=2
  > Kill 10 Hulking Mountain Lions.

step "Leave Southshore on the road north." when (((quest 523 is active and quest 523 is not complete) or (quest 537 is active and quest 537 is not complete) or (quest 551 is not active and quest 551 is not completed and item 3706 < 1) or (game is forever and quest 95534 is not completed and quest 95534 is not complete)) or (quest 500 is active and quest 500 is not complete)) and zone is "Hillsbrad Foothills"
  label: north_road
  goto "Hillsbrad Foothills" 49.6 43.2 radius=20
  note: Keep west of Tarren Mill. Do not follow the arrow through the Horde guards.

step "Stay west of Tarren Mill and ride north." when (((quest 523 is active and quest 523 is not complete) or (quest 537 is active and quest 537 is not complete) or (quest 551 is not active and quest 551 is not completed and item 3706 < 1) or (game is forever and quest 95534 is not completed and quest 95534 is not complete)) or (quest 500 is active and quest 500 is not complete)) and zone is "Hillsbrad Foothills"
  label: mill_west
  goto "Hillsbrad Foothills" 55.1 18.2 radius=20
  note: Pass the town before turning east.

step "Turn east above Tarren Mill." when ((quest 523 is active and quest 523 is not complete) or (quest 537 is active and quest 537 is not complete) or (quest 551 is not active and quest 551 is not completed and item 3706 < 1) or (game is forever and quest 95534 is not completed and quest 95534 is not complete)) or (quest 500 is active and quest 500 is not complete)
  label: mill_north
  goto "Alterac Mountains" 58.8 74.8 radius=20
  note: Stay on the northern slope. Join the road to Strahnbrad.

step "Follow the mountain road north toward Strahnbrad." when ((quest 523 is active and quest 523 is not complete) or (quest 537 is active and quest 537 is not complete) or (quest 551 is not active and quest 551 is not completed and item 3706 < 1) or (game is forever and quest 95534 is not completed and quest 95534 is not complete)) or (quest 500 is active and quest 500 is not complete)
  label: uplands
  goto "Alterac Mountains" 62.1 62.3 radius=20
  note: Keep to the eastern road. Avoid the elite ogres in the ruins to the west.

step "Clear the streets of Strahnbrad." when quest 537 is active and quest 537 is not complete
  label: book1426
  goto "Alterac Mountains" 61 44 radius=20 optional
  complete 537 objective=1
  > Kill 4 Argus Shadow Mages.
  note: Loot every mage. On Forever, keep the Singed Note.

step "Hunt Argus Shadow Mages for the Singed Note." when game is forever and quest 95534 is not active and quest 95534 is not completed and item 213421 < 1
  label: note_hunt
  goto "Alterac Mountains" 61 44 radius=20 optional
  collect 213421 count=1
  note: Loot every Argus Shadow Mage and Syndicate Wizard in town until the rare note drops.

step "ACCEPT [Strahnbrad Mystery] from the Singed Note." when level >= 25 and game is forever and quest 95534 is not active and quest 95534 is not completed and item 213421 >= 1
  label: found_note
  optional
  use 213421
  accept 95534

step "Trigger both bellows at the Strahnbrad forge." when game is forever and quest 95534 is active and quest 95534 is not complete
  label: bellows
  optional
  goto "Alterac Mountains" 61 46.9 radius=20 optional
  complete 95534
  > Defeat the Ancient Fire Elemental.
  note: Hit both forge bellows with fire damage in quick succession. Use other damage against the elemental. If you lack fire damage, return with help.

step "Check the basement of the Strahnbrad inn." when quest 523 is active and quest 523 is not complete
  label: inn_search
  goto "Alterac Mountains" 60.31 43.11 radius=20
  note: Loot the baron if here. If absent, continue to the lake camps.

step "Ride northwest through the Uplands toward Dandred's Fold." when (quest 523 is active and quest 523 is not complete) or (quest 537 is active and quest 537 is not complete) or (quest 551 is not active and quest 551 is not completed and item 3706 < 1)
  label: fold
  goto "Alterac Mountains" 57.9 35.1 radius=20
  note: Follow the road north, then turn west along the lake toward the farmhouse.

step "Check the next Syndicate camp for Baron Vardus." when quest 523 is active and quest 523 is not complete
  label: camp0
  goto "Alterac Mountains" 58.15 29.88 radius=20
  note: Loot his head if present. Otherwise continue northwest.

step "Check the next Syndicate camp for Baron Vardus." when quest 523 is active and quest 523 is not complete
  label: camp1
  goto "Alterac Mountains" 56.21 26.74 radius=20
  note: Loot his head if present. Otherwise continue northwest.

step "Check the next Syndicate camp for Baron Vardus." when quest 523 is active and quest 523 is not complete
  label: camp2
  goto "Alterac Mountains" 53.68 20.37 radius=20
  note: Loot his head if present. Otherwise continue northwest.

step "Search the Syndicate camps for Baron Vardus." when quest 523 is active and quest 523 is not complete
  label: vardus
  goto "Alterac Mountains" 47.83 17.11 radius=20 optional
  complete 523
  > KILL Baron Vardus (1) and LOOT his head.
  note: Check the last camp. If he is missing, retrace the camps and inn basement at 60.3, 43.1.

step "Follow the lake west to the farmhouse." when (quest 537 is active and quest 537 is not complete) or (quest 551 is not active and quest 551 is not completed and item 3706 < 1)
  label: fold_road
  goto "Alterac Mountains" 44.5 17.2 radius=20
  note: Stay on the shore. The chest is inside the house.

step "Find Nagaz inside the house at Dandred's Fold." when quest 537 is active and quest 537 is not complete
  label: book1427
  goto "Alterac Mountains" 39.2 14.3 radius=20 optional
  complete 537 objective=2
  > Loot the Head of Nagaz.
  note: Check the Worn Wooden Chest before leaving the house.

step "Open the Worn Wooden Chest beside Nagaz." when quest 551 is not active and quest 551 is not completed and item 3706 < 1
  label: parchment
  goto "Alterac Mountains" 39.2 14.6 radius=20 optional
  collect 3706 count=1
  note: Open the Worn Wooden Chest inside the house near Nagaz. Wait for it to reappear if recently looted.

step "ACCEPT [The Ensorcelled Parchment] from the Ensorcelled Parchment." when level >= 30 and quest 551 is not active and quest 551 is not completed and item 3706 >= 1
  label: seal
  use 3706
  accept 551

step "Leave the farmhouse and follow the lake east." when zone is "Alterac Mountains"
  label: return_fold
  requires: fold_road
  goto "Alterac Mountains" 47.2 19.9 radius=20
  note: Turn southeast through the Uplands.

step "Ride southeast to the Strahnbrad road." when zone is "Alterac Mountains"
  label: return_camps
  requires: fold
  goto "Alterac Mountains" 57.9 35.9 radius=20

step "Retrace the road southeast through Strahnbrad." when zone is "Alterac Mountains"
  label: south_road
  goto "Alterac Mountains" 61 44 radius=20
  note: Ride south down the eastern pass. Keep west of Tarren Mill on the way to Southshore.

step "KILL normal Crushridge Ogres for 9 Dirty Knucklebones." when quest 500 is active and quest 500 is not complete
  label: cp123_ogre_hunt
  goto "Alterac Mountains" 49.9 61.5 radius=20 optional
  complete 500
  note: Use the existing southern foothill camp, not the elite ruins. Return to the eastern pass at 62.1,62.3.

step "Descend the eastern pass." when zone is "Alterac Mountains"
  label: return_pass
  goto "Alterac Mountains" 62.1 62.3 radius=20
  note: Turn west before Tarren Mill.

step "Turn west above the Horde guards." when zone is "Alterac Mountains"
  label: return_west
  requires: return_pass
  goto "Alterac Mountains" 58.8 74.8 radius=20

step "Head south along the west side of Tarren Mill."
  label: return_mill
  requires: return_west
  goto "Hillsbrad Foothills" 55.1 18.2 radius=20

step "Return to the north road into Southshore."
  label: return_town
  requires: return_mill
  goto "Hillsbrad Foothills" 49.6 43.2 radius=20

step "TURN IN [Crushridge Bounty] to Marshal Redpath." when quest 500 is active and quest 500 is complete
  label: cp148_ogre_return
  goto "Hillsbrad Foothills" 49.5 58.7 radius=20 optional
  turnin 500

step "TURN IN [Costly Menace] to Darren Malvew." when quest 564 is active and quest 564 is complete
  label: cp148_lion_return
  goto "Hillsbrad Foothills" 52.4 56 radius=20 optional
  turnin 564

step "TURN IN [The Ensorcelled Parchment] to Loremaster Dibbs." when quest 551 is active
  label: dibbs
  goto "Hillsbrad Foothills" 50.6 57.1 radius=20 optional
  turnin 551

step "ACCEPT [Stormpike's Deciphering] from Loremaster Dibbs." when level >= 28 and quest 554 is not active and quest 554 is not completed and quest 551 is completed
  label: stormpike_late
  goto "Hillsbrad Foothills" 50.6 57.1 radius=20 optional
  accept 554
  note: Visit Prospector Stormpike at 74.6, 11.7 in Ironforge in Chapter 30. SKIP [Preserving Knowledge] if offered. It requires elite ogres.

step "TURN IN [Strahnbrad Mystery] to Kundric Zanden." when game is forever and quest 95534 is active and quest 95534 is complete
  label: kundric
  goto "Hillsbrad Foothills" 48.6 59 radius=20 optional
  turnin 95534

step "TURN IN [Baron's Demise] to Magistrate Henry Maleb." when quest 523 is active and quest 523 is complete
  label: baron_end
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  turnin 523

step "TURN IN [Dark Council] to Magistrate Henry Maleb." when quest 537 is active and quest 537 is complete
  label: book1428
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  turnin 537

step "Take the southeast road toward Dun Garok." when game is forever and quest 98071 is active and quest 98071 is not complete
  label: dun_road
  goto "Hillsbrad Foothills" 63.7 65.8 radius=20
  note: Stay south of Durnholde Keep.

step "Approach Dun Garok from the north." when game is forever and quest 98071 is active and quest 98071 is not complete
  label: dun_gate
  goto "Hillsbrad Foothills" 70.34 77.17 radius=20
  note: Enter from the courtyard. Follow the interior stairs down to the bottom floor. Stay inside for the hops.

step "Leave the Case of Fallrook Varietal at the fireplace." when game is forever and quest 98071 is active and quest 98071 is not complete
  label: wine
  goto "Hillsbrad Foothills" 72.1 80.4 radius=20 optional
  use 279390
  complete 98071 objective=1
  > Deliver the Fallrook Varietal.
  note: Use the case at the bottom-floor fireplace. The marker is near the lower hops sack. Follow the interior stairs, not the hill above.

step "Loot Homebrew Hops in the fort." when game is forever and quest 98071 is active and quest 98071 is not complete
  label: hops
  goto "Hillsbrad Foothills" 72 80.45 radius=20 optional
  complete 98071 objective=2
  > Collect a Sack of Homebrew Hops.
  note: Try the lower sack first. More sacks are upstairs at 71.8, 81.7 and 72.9, 80.3.

step "Climb back up and leave by the courtyard." when game is forever and quest 98071 is active and quest 98071 is complete
  label: dun_out
  requires: dun_gate
  goto "Hillsbrad Foothills" 70.34 77.17 radius=20
  note: Return northwest to Southshore.

step "Take the road northwest back to the inn." when game is forever and quest 98071 is active and quest 98071 is complete
  label: dun_return
  requires: dun_out
  goto "Hillsbrad Foothills" 63.7 65.8 radius=20

step "TURN IN [Brewer's Trade] to Brewmeister Bilger." when game is forever and quest 98071 is active and quest 98071 is complete
  label: brew_return
  goto "Hillsbrad Foothills" 52.1 58.7 radius=20 optional
  turnin 98071

step "Follow the main road east toward Durnholde Keep." when zone is "Hillsbrad Foothills"
  label: east_road
  goto "Hillsbrad Foothills" 68 58 radius=20
  note: Avoid the keep. SKIP [Crushridge Warmongers] if offered by Redpath in town. It requires elite ogres.

step "Pass east of Durnholde Keep." when zone is "Hillsbrad Foothills"
  label: keep_east
  goto "Hillsbrad Foothills" 79.6 44.7 radius=20
  note: Stay outside the walls. If carrying Eagle's Fist, visit the wall before climbing the pass.

step "Climb the broken cart at Thoradin's Wall." when game is forever and (quest 79975 is active or quest 79976 is active or (quest 79975 is completed and quest 79976 is not active and quest 79976 is not completed))
  label: spf29_bag_cart
  goto "Hillsbrad Foothills" 87.36 49.62 radius=20
  note: On the Hillsbrad side turn right along the wall. Jump from the cart onto the rubble.

step "TURN IN [Eagle's Fist] to the Messenger Bag." when game is forever and quest 79975 is active
  label: spf29_79975_turnin
  goto "Arathi Highlands" 22.5 24.2 radius=20 optional
  turnin 79975
  note: Look above the rubble for the hanging bag. Stay on the wall.

step "ACCEPT [This Must Be The Place] from the Messenger Bag." when level >= 14 and game is forever and quest 79976 is not active and quest 79976 is not completed and quest 79975 is completed
  label: spf29_79976_accept
  goto "Arathi Highlands" 22.5 24.2 radius=20 optional
  accept 79976

step "TURN IN [This Must Be The Place] to the Hastily Rolled-Up Satchel." when game is forever and quest 79976 is active
  label: spf29_79976_turnin
  goto "Arathi Highlands" 22.6 24.2 radius=20 optional
  turnin 79976
  note: Look just beneath the bag, then return to the Hillsbrad side.

step "Retrace the rubble to the broken cart on the Hillsbrad side." when game is forever and quest 79976 is completed
  label: cp150_late_wall_exit
  requires: spf29_bag_cart
  goto "Hillsbrad Foothills" 87.36 49.62 radius=20
  note: Do not jump from the wall.

step "USE the Cozy Sleeping Bag if the Well Rested XP bonus has expired." when game is forever and quest 79976 is completed and item 211527 >= 1
  label: cp150_late_refresh
  optional
  use 211527
  note: Only on safe outdoor ground. Dismount and remain on the bag for three minutes for the full bonus. Skip if the bonus is still active or the item is on cooldown. Repeat when expired at safe stops.

step "Enter the mountain pass northeast of Durnholde Keep." when zone is "Hillsbrad Foothills" or zone is "Arathi Highlands"
  label: pass
  goto "Hillsbrad Foothills" 84 32 radius=20
  note: Follow the trail uphill between the cliffs. You do not need to enter the keep.

step "Follow the winding trail into the Hinterlands." when zone is "Hillsbrad Foothills" or zone is "The Hinterlands"
  label: climb
  requires: pass
  goto "The Hinterlands" 6.6 61.5 radius=20
  note: Stay between the cliffs until the trail opens.

step "Follow the trail into Aerie Peak."
  label: book1429
  requires: climb
  goto "The Hinterlands" 14.83 44.57 radius=20
  note: Agnar is on the lower level. Follow the path to Fraggar and the inn, then climb toward the flight master.

step "ACCEPT [Food for Baby] from Agnar Beastamer." when level >= 38 and quest 4297 is not active and quest 4297 is not completed and quest 3843 is completed
  label: flanks
  goto "The Hinterlands" 14.2 43.6 radius=20 optional
  accept 4297
  note: Hunt stalkers on the eastern circuit. If carrying the flanks already, hand them in now.

step "TURN IN [Food for Baby] to Agnar Beastamer." when quest 4297 is active and quest 4297 is complete
  label: wolf_end_arrival
  goto "The Hinterlands" 14.2 43.6 radius=20 optional
  turnin 4297

step "ACCEPT [Becoming a Parent] from Agnar Beastamer." when level >= 37 and quest 4298 is not active and quest 4298 is not completed and quest 4297 is completed
  label: parent_arrival
  goto "The Hinterlands" 14.2 43.6 radius=20 optional
  accept 4298
  note: If Agnar completes this through dialogue, speak to him again.

step "TURN IN [Becoming a Parent] to Agnar Beastamer." when quest 4298 is active
  label: parent_end_arrival
  goto "The Hinterlands" 14.2 43.6 radius=20 optional
  turnin 4298

step "ACCEPT [Troll Necklace Bounty] from Fraggar Thundermantle." when quest 2880 is not active and quest 2880 is not completed and level >= 40
  label: book1433
  goto "The Hinterlands" 14.83 44.57 radius=20 optional
  accept 2880
  note: Gather five necklaces at the Witherbark cages. SKIP the repeat bounty unless you have five spare.

step "TURN IN [Troll Necklace Bounty] to Fraggar Thundermantle." when quest 2880 is active and quest 2880 is complete
  label: necklace_arrival
  goto "The Hinterlands" 14.83 44.57 radius=20 optional
  turnin 2880
  note: SKIP the repeat [Troll Necklace Bounty] unless you already have five more necklaces.

step "TURN IN [Troll Necklace Bounty] to Fraggar Thundermantle." when quest 2881 is active and quest 2881 is complete
  label: book1452_arrival
  goto "The Hinterlands" 14.83 44.57 radius=20 optional
  turnin 2881

step "ACCEPT [Skulk Rock Clean-up] from Fraggar Thundermantle." when quest 2877 is not active and quest 2877 is not completed and level >= 40
  label: book1434
  goto "The Hinterlands" 14.83 44.57 radius=20 optional
  accept 2877
  note: Loot both slime types on the eastern loop. SKIP [Troll Necklace Bounty] if you have already completed the first bounty. The second offer is repeatable.

step "TURN IN [Skulk Rock Clean-up] to Fraggar Thundermantle." when quest 2877 is active and quest 2877 is complete
  label: book1451_arrival
  goto "The Hinterlands" 14.83 44.57 radius=20 optional
  turnin 2877

step "TURN IN [Repurposed Totems] to Farseer Maret Firetend." when game is forever and quest 86616 is active and quest 86616 is complete
  label: totems_ready
  goto "The Hinterlands" 14.4 42.6 radius=20 optional
  turnin 86616

step "ACCEPT [Repurposed Totems] from Farseer Maret Firetend." when game is forever and quest 86616 is not active and quest 86616 is not completed and level >= 45
  label: totems
  goto "The Hinterlands" 14.4 42.6 radius=20 optional
  accept 86616
  note: Loot the wards and Vilebranch Soothsayers around the base of the altar. Avoid elite guards.

step "Set your hearthstone with Innkeeper Thulfram."
  label: book1431
  goto "The Hinterlands" 13.6 41.8 radius=20 optional
  hearth set="Aerie Peak"
  note: Save your hearthstone for the far side of the Hinterlands. The upper path climbs to the aviary.

step "Take the ramp up to the aviary."
  label: upper
  goto "The Hinterlands" 11.8 46.8 radius=20
  note: Take the winding uphill path. Falstad is below Guthrum. Talonaxe is inside the aviary.

step "TURN IN [To The Hinterlands] to Falstad Wildhammer." when quest 1449 is active
  label: falstad
  goto "The Hinterlands" 11.8 46.8 radius=20 optional
  turnin 1449

step "ACCEPT [Gryphon Master Talonaxe] from Falstad Wildhammer." when level >= 38 and quest 1450 is not active and quest 1450 is not completed and quest 1449 is completed
  label: talon
  goto "The Hinterlands" 11.8 46.8 radius=20 optional
  accept 1450

step "ACCEPT [Treaty Obligations] from Tove Redstone." when game is forever and quest 86615 is not active and quest 86615 is not completed and level >= 40
  label: treaty
  goto "The Hinterlands" 12 47 radius=20 optional
  accept 86615
  note: Search downstairs for the Diplomatic Satchel after visiting Talonaxe.

step "Learn the Aerie Peak flight path from Guthrum Thunderfist." when taxi "Aerie Peak" is not known
  label: book1430
  goto "The Hinterlands" 11.07 46.15 radius=20 optional
  taxi "Aerie Peak"
  note: Learn this flight path before the eastern loop. Chapter 30 flies from here to Ironforge.

step "TURN IN [Gryphon Master Talonaxe] to Gryphon Master Talonaxe." when quest 1450 is active
  label: talon_end
  goto "The Hinterlands" 9.75 44.47 radius=20 optional
  turnin 1450

step "ACCEPT [Rhapsody Shindigger] from Gryphon Master Talonaxe." when level >= 38 and quest 1451 is not active and quest 1451 is not completed and quest 1450 is completed
  label: rhapsody
  goto "The Hinterlands" 9.75 44.47 radius=20 optional
  accept 1451

step "TURN IN [The Altar of Zul] to Gryphon Master Talonaxe." when quest 2989 is active and quest 2989 is complete
  label: book1450_arrival
  goto "The Hinterlands" 9.75 44.47 radius=20 optional
  turnin 2989

step "ACCEPT [Thadius Grimshade] from Gryphon Master Talonaxe." when level >= 40 and quest 2990 is not active and quest 2990 is not completed and quest 2989 is completed
  label: feather_delivery_arrival
  goto "The Hinterlands" 9.75 44.47 radius=20 optional
  accept 2990
  note: Keep Sharpbeak's Feather. Visit Thadius in Nethergarde Keep manually during Chapter 34. SKIP [Nekrum's Medallion]. Zul'Farrak dungeon.

step "ACCEPT [Witherbark Cages] from Gryphon Master Talonaxe." when quest 2988 is not active and quest 2988 is not completed and level >= 40
  label: book1432
  goto "The Hinterlands" 9.75 44.47 radius=20 optional
  accept 2988
  note: Inspect all three cages. The first pair are side by side. SKIP [Saving Sharpbeak] if offered. Elite rescue.

step "ACCEPT [Fledgling Rescue] from Gryphon Master Talonaxe." when game is forever and quest 86620 is not active and quest 86620 is not completed and level >= 40
  label: eggs
  goto "The Hinterlands" 9.75 44.47 radius=20 optional
  accept 86620
  note: Look for six eggs in the grass south of the keep.

step "Descend into Wildhammer Keep." when game is forever and quest 86615 is active and quest 86615 is not complete
  label: satchel
  goto "The Hinterlands" 13.5 42.6 radius=20 optional
  complete 86615
  > Loot the Diplomatic Satchel.
  note: Look downstairs at 13.5, 42.6 near the inn. Turn it in before leaving Aerie Peak.

step "TURN IN [Treaty Obligations] to Tove Redstone." when game is forever and quest 86615 is active and quest 86615 is complete
  label: treaty_end
  goto "The Hinterlands" 12 47 radius=20 optional
  turnin 86615

step "Sweep the grass south of Aerie Peak." when game is forever and quest 86620 is active and quest 86620 is not complete
  label: egg_hunt
  goto "The Hinterlands" 15 50.5 radius=20 optional
  complete 86620
  > Collect 6 Lost Gryphon Eggs.
  note: Check 14.4, 49.5 and 17.2, 52.3. Continue east to 21.4, 53.6 for more.

step "Check the first Witherbark cage." when quest 2988 is active and quest 2988 is not complete
  label: grouped_book1435
  goto "The Hinterlands" 23.28 58.81 radius=20 optional
  complete 2988 objective=1
  > Inspect the first cage.
  note: Clear the guards. Loot necklaces and watch for the OOX-09/HL Distress Beacon.

step "Check the second Witherbark cage." when quest 2988 is active and quest 2988 is not complete
  label: cage_two
  goto "The Hinterlands" 23.13 58.82 radius=20 optional
  complete 2988 objective=2
  > Inspect the second cage.
  note: Use the adjacent cage just west of the first.

step "Check the third Witherbark cage." when quest 2988 is active and quest 2988 is not complete
  label: cage_three
  goto "The Hinterlands" 31.99 57.31 radius=20 optional
  complete 2988 objective=3
  > Inspect the third cage.
  note: Ride east to the second village. Check the cage by the huts.

step "Finish the necklace hunt at the Witherbark village." when quest 2880 is active and quest 2880 is not complete
  label: book1443
  goto "The Hinterlands" 31.99 57.31 radius=20 optional
  complete 2880
  > Loot 5 Troll Tribal Necklaces.
  note: Prefer ordinary Witherbark Hideskinners or Scalpers. SKIP [Jammal'an the Prophet] if you pass the Atal'ai Exile. Dungeon.

step "Finish an existing repeat bounty." when quest 2881 is active and quest 2881 is not complete
  label: repeat
  goto "The Hinterlands" 31.99 57.31 radius=20 optional
  complete 2881
  > Loot 5 Troll Tribal Necklaces.

step "Take the hillside path up to Shindigger's Camp." when quest 1451 is active or (quest 1451 is completed and quest 1452 is not completed and quest 1452 is not active) or (quest 1452 is active and quest 1452 is complete) or (quest 1452 is completed and quest 1469 is not active and quest 1469 is not completed)
  label: a29_shindigger_trail
  goto "The Hinterlands" 20.2 48.3 radius=20
  note: Approach from the west. Follow the uphill trail east along the ridge to Rhapsody.

step "TURN IN [Rhapsody Shindigger] to Rhapsody Shindigger." when quest 1451 is active
  label: rhapsody_end
  goto "The Hinterlands" 26.9 48.6 radius=20 optional
  turnin 1451
  note: Speak to Rhapsody again for his Kalimdor errand.

step "ACCEPT [Rhapsody's Kalimdor Kocktail] from Rhapsody Shindigger." when game is forever and level >= 38 and quest 1451 is completed and quest 1452 is not active and quest 1452 is not completed
  label: cp147_rhapsody_pick
  goto "The Hinterlands" 26.9 48.6 radius=20 optional
  accept 1452
  note: Carry to the planned Tanaris and Feralas collection stops in Chapter 31. Deliver during Chapter 35's recovery flight from Chillwind Camp.

step "ACCEPT [Rhapsody's Kalimdor Kocktail] from Rhapsody Shindigger." when quest 1452 is not active and quest 1452 is not completed and level >= 38 and quest 1451 is completed
  label: ch29_1452_accept
  optional
  goto "The Hinterlands" 26.9 48.6 radius=20 optional
  accept 1452
  note: Chapter 31 collects all three ingredients. Chapter 35 returns to Rhapsody from Chillwind Camp. Choose Next to decline this long errand.

step "TURN IN [Rhapsody's Kalimdor Kocktail] to Rhapsody Shindigger." when quest 1452 is active and quest 1452 is complete
  label: kocktail
  goto "The Hinterlands" 26.9 48.6 radius=20 optional
  turnin 1452

step "ACCEPT [Rhapsody's Tale] from Rhapsody Shindigger." when level >= 38 and quest 1469 is not active and quest 1469 is not completed and quest 1452 is completed
  label: tale
  optional
  goto "The Hinterlands" 26.9 48.6 radius=20 optional
  accept 1469
  note: Take the tablet to Brohann Caskbelly in Stormwind. SKIP [Into The Temple of Atal'Hakkar]. Dungeon.

step "TURN IN [Troll Necklace Bounty] to Fraggar Thundermantle." when quest 2880 is active and quest 2880 is complete
  label: necklace
  goto "The Hinterlands" 14.83 44.57 radius=20 optional
  turnin 2880
  note: SKIP the repeat [Troll Necklace Bounty] unless you already have five more necklaces.

step "TURN IN [Troll Necklace Bounty] to Fraggar Thundermantle." when quest 2881 is active and quest 2881 is complete
  label: book1452
  goto "The Hinterlands" 14.83 44.57 radius=20 optional
  turnin 2881
  note: SKIP another [Troll Necklace Bounty]. This is the repeat reward.

step "TURN IN [Fledgling Rescue] to Gryphon Master Talonaxe." when game is forever and quest 86620 is active and quest 86620 is complete
  label: egg_end
  goto "The Hinterlands" 9.75 44.47 radius=20 optional
  turnin 86620

step "TURN IN [Witherbark Cages] to Gryphon Master Talonaxe." when quest 2988 is active and quest 2988 is complete
  label: book1438
  goto "The Hinterlands" 9.75 44.47 radius=20 optional
  turnin 2988

step "ACCEPT [The Altar of Zul] from Gryphon Master Talonaxe." when level >= 40 and quest 2989 is not active and quest 2989 is not completed and quest 2988 is completed
  label: book1439
  goto "The Hinterlands" 9.75 44.47 radius=20 optional
  accept 2989
  note: Search the summit without fighting the elites. The next circuit goes to the altar.

step "ACCEPT [Repurposed Totems] from Farseer Maret Firetend." when game is forever and quest 86616 is not active and quest 86616 is not completed and level >= 45
  label: totems_second
  goto "The Hinterlands" 14.4 42.6 radius=20 optional
  accept 86616
  note: Loot the wards and Vilebranch Soothsayers around the base of the altar. Avoid elite guards.

step "Ride east past the Witherbark villages." when (quest 2989 is active and quest 2989 is not complete) or (quest 2877 is active and quest 2877 is not complete) or (quest 485 is not active and quest 485 is not completed and item 8704 >= 1 and level >= 43) or quest 485 is active or (game is forever and quest 86616 is active and quest 86616 is not complete) or (quest 3661 is active and quest 3661 is not complete) or (quest 4297 is active and quest 4297 is not complete) or quest 626 is active or (quest 580 is active and quest 580 is not complete)
  label: mid
  goto "The Hinterlands" 32 53 radius=20
  note: Follow the open trail. Gather Wildkin Feathers from the ground as you ride.

step "Follow the open ground southeast toward the altar." when (quest 2989 is active and quest 2989 is not complete) or (game is forever and quest 86616 is active and quest 86616 is not complete)
  label: zul_trail
  goto "The Hinterlands" 40.6 62.2 radius=20
  note: Stay north of the troll strongholds.

step "Approach the Altar of Zul from the north." when (quest 2989 is active and quest 2989 is not complete) or (game is forever and quest 86616 is active and quest 86616 is not complete)
  label: zul_base
  goto "The Hinterlands" 48 65.6 radius=20
  note: Clear single trolls around the base. On Forever, loot Soothsayers for totems if you have the quest.

step "Climb the altar stairs for exploration credit." when quest 2989 is active and quest 2989 is not complete
  label: book1440
  goto "The Hinterlands" 49 68.7 radius=20 optional
  complete 2989
  > Search the Altar of Zul.
  note: Wait for a clear staircase. Turn around when the quest updates. If elite guards block the way, choose Next and return later.

step "Circle the lower altar for Vilebranch Soothsayers." when game is forever and quest 86616 is active and quest 86616 is not complete
  label: totem_hunt
  goto "The Hinterlands" 47.6 66.5 radius=20 optional
  complete 86616
  > Loot 12 Vilebranch Totems.
  note: Check 45.3, 66.7 and 49.6, 62.9. Keep away from the elite camp. More Soothsayers patrol near 53.1, 39.2.

step "Search the grass north of the altar." when quest 3661 is active and quest 3661 is not complete
  label: wildkin
  goto "The Hinterlands" 52 57.9 radius=20 optional
  complete 3661
  > Pick up 15 Wildkin Feathers.
  note: Check the ground between here and Skulk Rock. Save the feathers for Erelas at Rut'theran Village.

step "Hunt stealthed Silvermane Stalkers east of the altar." when quest 4297 is active and quest 4297 is not complete
  label: wolves
  goto "The Hinterlands" 53.5 56 radius=20 optional
  complete 4297
  > Loot 5 Silvermane Stalker Flanks.
  note: More stalkers prowl at 51.5, 54.3 and 52.2, 49.1. Pick up loose feathers and kill both slime types on the way.

step "Approach the outdoor slimes north of the altar." when quest 2877 is active and quest 2877 is not complete
  label: skulk
  goto "The Hinterlands" 49.46 53.1 radius=20
  note: Kill both types together. Follow the west side of the hill toward 45.7, 44.2. Watch for feathers and the beacon.

step "Approach the outdoor slime spawns and kill any in your way." when quest 2877 is active and quest 2877 is not complete
  label: jade
  goto "The Hinterlands" 47.57 51.6 radius=20 optional
  note: Any Jade Ooze killed here counts toward the ten below.
  goto "The Hinterlands" 48.72 53.07 radius=20 optional
  note: Any Green Sludge killed here counts toward the ten below.
  note: Move northwest for more spawns. No cave entry is needed.

step "Finish both slime counts west of Skulk Rock." when quest 2877 is active and quest 2877 is not complete
  label: grouped_book1441
  goto "The Hinterlands" 45.72 44.19 radius=20 optional
  complete 2877 objective=1
  > Kill 10 Green Sludges in total.
  goto "The Hinterlands" 45.46 40.34 radius=20 optional
  complete 2877 objective=2
  > Kill 10 Jade Oozes in total.
  note: Clear the outdoor spawns from 44.7, 42.9 to 47.5, 41.6. Loot the beacon if it drops. Do not grind solely for it; keep it for later if below level 43.

step "ACCEPT [Find OOX-09/HL!] from the OOX-09/HL Distress Beacon." when level >= 43 and quest 485 is not active and quest 485 is not completed and item 8704 >= 1
  label: book1445
  use 8704
  accept 485

step "Follow the river to the disabled robot." when quest 485 is active
  label: robot_bank
  goto "The Hinterlands" 49.35 37.66 radius=20
  note: Clear the bank. The beacon delivery ends here.

step "TURN IN [Find OOX-09/HL!] to Homing Robot OOX-09/HL." when quest 485 is active
  label: book1446
  goto "The Hinterlands" 49.35 37.66 radius=20 optional
  turnin 485
  note: Find the robot at the river source. SKIP [Rescue OOX-09/HL!] on the solo route because of the ambushes.

step "Choose whether to escort OOX-09/HL." when quest 485 is completed and quest 836 is not active and quest 836 is not completed and level >= 43
  label: book1447
  requires: robot_bank
  optional
  goto "The Hinterlands" 49.35 37.66 radius=20 optional
  note: SKIP [Rescue OOX-09/HL!] with Next for solo play. For the ambush escort, accept manually now. Chapter 34 handles the Booty Bay reward.

step "Stay beside OOX-09/HL until it reaches the shore." when quest 836 is active and quest 836 is not complete
  label: escort
  optional
  complete 836
  > Protect the robot until the escort finishes.
  note: Stay with the robot during both ambushes. The Booty Bay reward is in Chapter 34. If the escort fails, choose Next; do not block the remaining solo route.

step "Follow the eastbound trail below Skulk Rock." when (quest 626 is active or (quest 580 is active and quest 580 is not complete)) and subzone is not "The Overlook Cliffs"
  label: coast_east
  goto "The Hinterlands" 58.5 48.9 radius=20
  note: Stay on the plateau. Avoid the caves and the elite city to the south.

step "Bear southeast toward the coastal path." when (quest 626 is active or (quest 580 is active and quest 580 is not complete)) and subzone is not "The Overlook Cliffs"
  label: coast_bend
  goto "The Hinterlands" 65.7 57 radius=20

step "Follow the eastern road to the coastal descent." when (quest 626 is active or (quest 580 is active and quest 580 is not complete)) and subzone is not "The Overlook Cliffs"
  label: overlook
  goto "The Hinterlands" 71 64 radius=20
  note: Follow the switchbacks down the cliff. Stay north of Revantusk Village. Do not jump from the waterfall.

step "Take the switchback below the ridge." when (quest 626 is active or (quest 580 is active and quest 580 is not complete))
  label: bend
  requires: overlook
  goto "The Hinterlands" 72.8 66.1 radius=20
  note: Follow the trail northeast along the cliff face.

step "Follow the slope down to the sand." when (quest 626 is active or (quest 580 is active and quest 580 is not complete))
  label: beach
  requires: bend
  goto "The Hinterlands" 76.7 60.2 radius=20
  note: Collect washed-up bottles as you head north if carrying [Whiskey Slim's Lost Grog]. Avoid Revantusk Village.

step "Follow the beach north to the waterfall." when quest 626 is active or (quest 580 is active and quest 580 is not complete)
  label: shore
  goto "The Hinterlands" 80 57.3 radius=20
  note: Check the waterline south to 77.7, 62.6 first if collecting bottles. Then follow the beach north. Stay away from Revantusk Village.

step "Search the northern shoreline for washed-up bottles." when quest 580 is active and quest 580 is not complete
  label: grog
  goto "The Hinterlands" 81.9 52.9 radius=20 optional
  complete 580
  > Loot 12 bottles of Pupellyverbos Port.
  note: Collect bottles from 77.7, 62.6 north to 81.7, 49.3. Check the waterline for respawns. Return to Whiskey Slim in Booty Bay during Chapter 34.

step "TURN IN [Cortello's Riddle] to Cortello's Treasure." when quest 626 is active
  label: book1448
  goto "The Hinterlands" 80.79 46.82 radius=20 optional
  turnin 626
  note: Dive to the bottom of the pool and open the submerged chest.

step "Hearth to Aerie Peak." when zone is "The Hinterlands" and subzone is not "Aerie Peak" and subzone is not "Wildhammer Keep"
  label: book1449
  goto "The Hinterlands" 14.83 44.57 radius=20
  note: If your hearth is unavailable, climb the switchbacks and ride west. Choose Next at Aerie Peak. This step completes when you arrive, whether you hearth or travel.

step "TURN IN [Skulk Rock Clean-up] to Fraggar Thundermantle." when quest 2877 is active and quest 2877 is complete
  label: book1451
  goto "The Hinterlands" 14.83 44.57 radius=20 optional
  turnin 2877

step "TURN IN [Repurposed Totems] to Farseer Maret Firetend." when game is forever and quest 86616 is active and quest 86616 is complete
  label: totems_end
  goto "The Hinterlands" 14.4 42.6 radius=20 optional
  turnin 86616

step "TURN IN [Food for Baby] to Agnar Beastamer." when quest 4297 is active and quest 4297 is complete
  label: wolf_end
  goto "The Hinterlands" 14.2 43.6 radius=20 optional
  turnin 4297

step "ACCEPT [Becoming a Parent] from Agnar Beastamer." when level >= 37 and quest 4298 is not active and quest 4298 is not completed and quest 4297 is completed
  label: parent
  goto "The Hinterlands" 14.2 43.6 radius=20 optional
  accept 4298
  note: If Agnar completes this through dialogue, speak to him again.

step "TURN IN [Becoming a Parent] to Agnar Beastamer." when quest 4298 is active
  label: parent_end
  goto "The Hinterlands" 14.2 43.6 radius=20 optional
  turnin 4298

step "TURN IN [The Altar of Zul] to Gryphon Master Talonaxe." when quest 2989 is active and quest 2989 is complete
  label: book1450
  goto "The Hinterlands" 9.75 44.47 radius=20 optional
  turnin 2989

step "ACCEPT [Thadius Grimshade] from Gryphon Master Talonaxe." when level >= 40 and quest 2990 is not active and quest 2990 is not completed and quest 2989 is completed
  label: feather_delivery
  goto "The Hinterlands" 9.75 44.47 radius=20 optional
  accept 2990
  note: Keep Sharpbeak's Feather. Visit Thadius in Nethergarde Keep manually during Chapter 34. SKIP [Nekrum's Medallion]. Zul'Farrak dungeon.

step "ACCEPT [Repurposed Totems] from Farseer Maret Firetend." when game is forever and quest 86616 is not active and quest 86616 is not completed and level >= 45
  label: cp16_totems_late
  goto "The Hinterlands" 14.4 42.6 radius=20 optional
  accept 86616
  note: Loot the wards and Vilebranch Soothsayers around the base of the altar. Avoid elite guards.

step "Ride east past the Witherbark villages." when game is forever and quest 86616 is active and quest 86616 is not complete
  label: cp16_totems_mid
  goto "The Hinterlands" 32 53 radius=20
  note: Follow the open trail. Gather Wildkin Feathers from the ground as you ride.

step "Follow the open ground southeast toward the altar." when game is forever and quest 86616 is active and quest 86616 is not complete
  label: cp16_totems_zul_trail
  goto "The Hinterlands" 40.6 62.2 radius=20
  note: Stay north of the troll strongholds.

step "Approach the Altar of Zul from the north." when game is forever and quest 86616 is active and quest 86616 is not complete
  label: cp16_totems_zul_base
  goto "The Hinterlands" 48 65.6 radius=20
  note: Clear single trolls around the base. On Forever, loot Soothsayers for totems if you have the quest.

step "Circle the lower altar for Vilebranch Soothsayers." when game is forever and quest 86616 is active and quest 86616 is not complete
  label: cp16_totems_totem_hunt
  goto "The Hinterlands" 47.6 66.5 radius=20 optional
  complete 86616
  > Loot 12 Vilebranch Totems.
  note: Check 45.3, 66.7 and 49.6, 62.9. Keep away from the elite camp. More Soothsayers patrol near 53.1, 39.2.

step "Return to Aerie Peak after the totem recovery hunt." when game is forever and quest 86616 is active and quest 86616 is complete
  label: cp16_totems_return
  requires: cp16_totems_zul_base
  goto "The Hinterlands" 14.83 44.57 radius=20
  note: Hearth if ready; otherwise retrace the northwestern trail.

step "TURN IN [Repurposed Totems] to Farseer Maret Firetend." when game is forever and quest 86616 is active and quest 86616 is complete
  label: cp16_totems_turnin
  goto "The Hinterlands" 14.4 42.6 radius=20 optional
  turnin 86616

step "Meet Guthrum Thunderfist on the upper flight platform."
  label: handoff
  goto "The Hinterlands" 11.07 46.15 radius=20
  note: Chapter 30 flies to Ironforge. Take the parchment to Stormpike at 74.6, 11.7 before flying onward. In Chapter 31, visit Curgle in Gadgetzan and Erelas at Rut'theran.
]])
