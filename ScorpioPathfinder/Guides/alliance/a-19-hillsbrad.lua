ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 79975 "Eagle's Fist"
  quest 79976 "This Must Be The Place"
  item 211527 "Cozy Sleeping Bag"
  quest 98459 "A Lack of Virtue"
  quest 511 "Encrypted Letter"
  quest 561 "Farren's Proof"
  quest 560 "Farren's Proof"
  quest 559 "Farren's Proof"
  quest 565 "Bartolo's Yeti Fur Cloak"
  quest 659 "Hints of a New Plague?"
  quest 540 "Preserving Knowledge"
  quest 538 "Southshore"
  quest 647 "MacKreel's Moonshine"
  zone 1416 "Alterac Mountains"
  zone 1417 "Arathi Highlands"
  zone 1424 "Hillsbrad Foothills"
  quest 500 "Crushridge Bounty"
  quest 505 "Syndicate Assassins"
  quest 510 "Foreboding Plans"
  quest 512 "Noble Deaths"
  quest 514 "Letter to Stormpike"
  quest 536 "Down the Coast"
  quest 555 "Soothing Turtle Bisque"
  quest 562 "Stormwind Ho!"
  quest 563 "Reassignment"
  quest 564 "Costly Menace"
  item 279390 "Case of Fallrook Varietal"
  item 279386 "Sealed Company Request"
  item 3713 "Soothing Spices"
  item 3720 "Yeti Fur"
  quest 92432 "An Alarming Request"
  quest 95786 "An Acquaintance in Southshore"
  quest 98059 "Hillsbrad's Hoard"
  quest 98071 "Brewer's Trade"
  quest 98219 "The Shamed Lieutenant"

guide a-19-hillsbrad
title: Chapter 19: Hillsbrad Foothills (30-33)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 30-33
version: 10
next: a-20-ashenvale

step "GO TO Take the west road from Refuge Pointe through Thoradin's Wall into Hillsbrad and south to Southshore (Arathi Highlands 20.0, 30.0)."
  label: book0888
  goto "Arathi Highlands" 20.0 30.0 radius=20
  note: If arriving from Chapter 18 with the timed moonshine, take the road directly to Southshore; avoid all unrelated stops.

step "TURN IN [MacKreel's Moonshine] to Brewmeister Bilger." when quest 647 is active
  label: book0891
  goto "Hillsbrad Foothills" 52.1 58.7 radius=20 optional
  note: Turn in before visiting the flight master, binding hearth or collecting other quests if the timer is running.
  turnin 647

step "TAKE FP Darla Harris, Southshore (49.3, 52.3)."
  label: book0889
  goto "Hillsbrad Foothills" 49.3 52.3 radius=20 optional
  taxi "Southshore"

step "TURN IN [Brewer's Trade] to Brewmeister Bilger." when game is forever and quest 98071 is active and quest 98071 is complete
  label: a23_98071_turnin
  goto "Hillsbrad Foothills" 52.1 58.7 radius=20 optional
  turnin 98071

step "ACCEPT [Brewer's Trade] from Brewmeister Bilger." when game is forever and quest 98071 is not active and quest 98071 is not completed and level >= 23
  label: a23_98071_accept
  goto "Hillsbrad Foothills" 52.1 58.7 radius=20 optional
  accept 98071
  note: Carry the case until the southeast naga circuit; visit Dun Garok before returning to town. Save [Talk of the Town] for departure in Chapter 24. SKIP [In the Name of the Light] if offered by Raleigh here. Dungeon.

step "TURN IN [The Shamed Lieutenant] to Lieutenant Farren Orinelle." when game is forever and quest 98219 is active
  label: a23_98219_turnin
  goto "Hillsbrad Foothills" 51.5 58.4 radius=20 optional
  turnin 98219
  note: Finish the Arathi deliveries in town before the Dun Garok run.

step "SET HEARTH Make Southshore your home with Innkeeper Anderson (51.2, 58.9)."
  label: book0890
  goto "Hillsbrad Foothills" 51.2 58.9 radius=20
  hearth set="Southshore"

step "Follow the Hillsbrad road east to Thoradin’s Wall; climb the broken cart." when game is forever and (quest 79975 is active or quest 79976 is active or (quest 79975 is completed and quest 79976 is not active and quest 79976 is not completed))
  label: cp150_wall_cart
  goto "Hillsbrad Foothills" 87.36 49.62 radius=20
  note: On the Hillsbrad side turn right along the wall. Jump from the cart onto rubble and through the room. Look outside to the right.


step "TURN IN [Eagle's Fist]." when game is forever and quest 79975 is active
  label: cp150_wall_eagle_reward
  goto "Arathi Highlands" 22.48 24.19 radius=20 optional
  turnin 79975
  note: Click the hanging Messenger Bag outside the room.


step "ACCEPT [This Must Be The Place]." when game is forever and level >= 14 and quest 79976 is not active and quest 79976 is not completed and quest 79975 is completed
  label: cp150_wall_final
  goto "Arathi Highlands" 22.48 24.19 radius=20 optional
  accept 79976
  note: Accept from the Messenger Bag.


step "TURN IN [This Must Be The Place]." when game is forever and quest 79976 is active
  label: cp150_wall_final_reward
  goto "Arathi Highlands" 22.47 24.2 radius=20 optional
  turnin 79976
  note: Click the Hastily Rolled-Up Satchel just below the bag.


step "Retrace the rubble and cart to safe ground on the Hillsbrad side." when game is forever and quest 79976 is completed
  label: cp150_wall_cart_return
  requires: cp150_wall_cart
  goto "Hillsbrad Foothills" 87.36 49.62 radius=20
  note: Do not jump off the wall.


step "USE the Cozy Sleeping Bag on safe outdoor ground." when game is forever and quest 79976 is completed and item 211527 >= 1
  label: cp150_wall_use
  requires: cp150_wall_cart_return
  use 211527
  note: Dismount and remain on the bag for three minutes to build the XP bonus. Refresh when it expires and you are in a safe outdoor spot. If already fully buffed, advance manually. Mark the step after the three minutes.

step "HEARTH back to Southshore, or follow the main road west if not ready." when game is forever and quest 79976 is completed
  label: cp150_wall_return
  requires: cp150_wall_cart_return
  goto "Hillsbrad Foothills" 51.2 58.9 radius=20
  note: Use the hearthstone if ready and bound to Southshore; otherwise take the road west and then south to the inn.

step "ACCEPT [Down the Coast] from Lieutenant Farren Orinelle." when quest 536 is not completed and quest 536 is not active
  label: book0892
  goto "Hillsbrad Foothills" 51.5 58.4 radius=20 optional
  accept 536

step "ACCEPT [Syndicate Assassins] from Magistrate Henry Maleb." when quest 505 is not completed and quest 505 is not active
  label: book0894
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  accept 505

step "ACCEPT [Hints of a New Plague?] from Phin Odelic. Carry to Quae in Arathi (Chapter 23)." when level >= 30 and quest 659 is not completed and quest 659 is not active
  label: book0895
  goto "Hillsbrad Foothills" 50.3 59.0 radius=20 optional
  note: Carry this to Quae on the next Arathi visit; Chapter 20 is a city and Ashenvale trip, not an Arathi visit.
  accept 659

step "TURN IN [Southshore] to Loremaster Dibbs." when quest 538 is active
  label: book0895a
  goto "Hillsbrad Foothills" 50.6 57.1 radius=20 optional
  note: Preserving Knowledge is an elite-area follow-up, so defer it until a safe later visit rather than forcing level 40 elites solo.
  turnin 538

step "TURN IN [An Acquaintance in Southshore] to Loremaster Dibbs." when game is forever and quest 95786 is active
  label: give95786
  goto "Hillsbrad Foothills" 50.6 57.1 radius=20 optional
  turnin 95786

step "ACCEPT [Costly Menace] from Darren Malvew." when level >= 30 and quest 564 is not completed and quest 564 is not active
  label: book0896
  goto "Hillsbrad Foothills" 52.4 56.0 radius=20 optional
  accept 564
  note: SKIP [Bartolo's Yeti Fur Cloak] without a Bolt of Woolen Cloth, Fine Thread and a Hillman's Cloak.

step "ACCEPT [Bartolo's Yeti Fur Cloak] from Bartolo Ginsetti. [OPTIONAL  -  needs a Bolt of Woolen Cloth, Fine Thread and a Hillman's Cloak (tailoring/vendor)]" when (quest 565 is not completed and quest 565 is not active) and item 2997 >= 1 and item 2321 >= 1 and item 3719 >= 1
  label: book0897
  optional
  goto "Hillsbrad Foothills" 49.4 55.5 radius=20 optional
  accept 565

step "ACCEPT [An Alarming Request] from Emissary Jacques." when game is forever and quest 92432 is not active and quest 92432 is not completed and level >= 30
  label: a23_92432_accept
  goto "Hillsbrad Foothills" 48.2 60 radius=20 optional
  accept 92432
  note: Visit the image outside Dalaran on the western loop. Stay outside the dungeon. The dock delivery can be picked up on the coastal circuit and delivered during Chapter 22 or 23.

step "ACCEPT [A Lack of Virtue] from Tom Half-fish Wilson at the docks." when game is forever and quest 98459 is not active and quest 98459 is not completed and level >= 18 and zone is "Hillsbrad Foothills"
  label: a19_tom_delivery
  optional
  goto "Hillsbrad Foothills" 51.2 66.4 radius=20 optional
  accept 98459
  note: Carry Tom's Gift to Bart at Menethil Harbor on your next visit. Choose Next to save a quest slot.

step "Complete Down the Coast" when (quest 536 is active)
  label: grouped_book0898
  goto "Hillsbrad Foothills" 41.7 68.9 radius=20 optional when quest 536 is active
  complete 536 objective=1 when quest 536 is active
  > KILL 10 Torn Fin Tidehunter.
  goto "Hillsbrad Foothills" 41.8 68.4 radius=20 optional when quest 536 is active
  complete 536 objective=2 when quest 536 is active
  > KILL 10 Torn Fin Oracle.

step "TURN IN [Down the Coast] to Lieutenant Farren Orinelle." when (quest 536 is active) and quest 536 is complete
  label: book0900
  goto "Hillsbrad Foothills" 51.5 58.4 radius=20 optional
  turnin 536

step "ACCEPT [Farren's Proof] from Lieutenant Farren Orinelle." when (quest 559 is not completed and quest 559 is not active) and quest 536 is completed
  label: book0901
  goto "Hillsbrad Foothills" 51.5 58.4 radius=20 optional
  accept 559

step "KILL Torn Fin Muckdweller / Torn Fin Coastrunner / Scargil around (28.3, 72.4) until you have 10 Murloc Head for [Farren's Proof]." when quest 559 is active
  label: book0902
  goto "Hillsbrad Foothills" 28.3 72.4 radius=20 optional
  complete 559

step "TURN IN [Farren's Proof] to Lieutenant Farren Orinelle." when (quest 559 is active) and quest 559 is complete
  label: book0905
  goto "Hillsbrad Foothills" 51.5 58.4 radius=20 optional
  turnin 559

step "ACCEPT [Farren's Proof] from Lieutenant Farren Orinelle." when (quest 560 is not completed and quest 560 is not active) and quest 559 is completed
  label: book0906
  goto "Hillsbrad Foothills" 51.5 58.4 radius=20 optional
  accept 560

step "TURN IN [Farren's Proof] to Marshal Redpath." when quest 560 is active
  label: book0907
  goto "Hillsbrad Foothills" 49.5 58.7 radius=20 optional
  turnin 560

step "ACCEPT [Farren's Proof] from Marshal Redpath." when (quest 561 is not completed and quest 561 is not active) and quest 560 is completed
  label: book0908
  goto "Hillsbrad Foothills" 49.5 58.7 radius=20 optional
  accept 561

step "TURN IN [Farren's Proof] to Lieutenant Farren Orinelle." when quest 561 is active
  label: book0909
  goto "Hillsbrad Foothills" 51.5 58.4 radius=20 optional
  turnin 561

step "ACCEPT [Soothing Turtle Bisque] from Chef Jessen." when level >= 28 and quest 555 is not completed and quest 555 is not active
  label: book0893
  goto "Hillsbrad Foothills" 51.9 58.7 radius=20 optional
  accept 555

step "BUY 1 Soothing Spices from Micha Yance in Southshore for [Soothing Turtle Bisque]." when quest 555 is active and quest 555 is not complete and item 3713 < 1
  label: book0904
  goto "Hillsbrad Foothills" 48 55 radius=20 optional
  buy 3713 count=1
  collect 3713 count=1 for=555

step "ACCEPT [Stormwind Ho!] from Lieutenant Farren Orinelle." when (quest 562 is not completed and quest 562 is not active) and quest 561 is completed
  label: book0910
  goto "Hillsbrad Foothills" 51.5 58.4 radius=20 optional
  accept 562

step "Complete Stormwind Ho!" when (quest 562 is active)
  label: grouped_book0911
  goto "Hillsbrad Foothills" 57.5 71.7 radius=20 optional when quest 562 is active
  complete 562 objective=1 when quest 562 is active
  > KILL 10 Daggerspine Shorehunter.
  goto "Hillsbrad Foothills" 57.8 70.3 radius=20 optional when quest 562 is active
  complete 562 objective=2 when quest 562 is active
  > KILL 10 Daggerspine Siren.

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
  note: Use the road back to Bilger at the Southshore inn.

step "TURN IN [Stormwind Ho!] to Lieutenant Farren Orinelle." when (quest 562 is active) and quest 562 is complete
  label: book0913
  goto "Hillsbrad Foothills" 51.5 58.4 radius=20 optional
  turnin 562

step "ACCEPT [Reassignment] from Lieutenant Farren Orinelle. Carry to Major Samuelson (Stormwind keep)." when (quest 563 is not completed and quest 563 is not active) and quest 562 is completed
  label: book0914
  goto "Hillsbrad Foothills" 51.5 58.4 radius=20 optional
  accept 563

step "TURN IN [Brewer's Trade] to Brewmeister Bilger." when game is forever and quest 98071 is active and quest 98071 is complete
  label: brew_return
  goto "Hillsbrad Foothills" 52.1 58.7 radius=20 optional
  turnin 98071

step "TURN IN [Hillsbrad's Hoard] to Captain McManus." when game is forever and quest 98059 is active and quest 98059 is complete
  label: hoard_ready
  goto "Hillsbrad Foothills" 46.4 50.2 radius=20 optional
  turnin 98059

step "ACCEPT [Hillsbrad's Hoard] from Captain McManus." when game is forever and quest 98059 is not active and quest 98059 is not completed and level >= 23
  label: a23_98059_accept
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

step "Ride northwest toward Lordamere Lake." when game is forever and quest 92432 is active
  label: mod_west
  goto "Hillsbrad Foothills" 27.5 24.8 radius=20
  note: Skirt the hills west of the ruins. Avoid the ogres.

step "Follow the lakeside path north." when game is forever and quest 92432 is active
  label: mod_lake
  goto "Hillsbrad Foothills" 17.8 13.5 radius=20
  note: Watch for the image outside the city at water level.

step "TURN IN [An Alarming Request] to the Image of Archmage Modera." when game is forever and quest 92432 is active
  label: a23_92432_turnin
  goto "Alterac Mountains" 7.36 59.17 radius=20 optional
  turnin 92432
  note: Find the image outside the city at lake level. SKIP [Heart of Disruption] and [Starving Arcane]. Both require the City of Dalaran dungeon.
  note: SKIP [Friend of the Kirin Tor] on the solo route. Its prerequisite [Heart of Disruption] takes place in the City of Dalaran dungeon.

step "KILL Snapjaw around (Alterac Mountains 18.3, 73.7) until you have 10 Turtle Meat for [Soothing Turtle Bisque]." when quest 555 is active and quest 555 is not complete
  label: book0903
  goto "Alterac Mountains" 18.3 73.7 radius=20 optional
  note: Farm Lake Lordamere Snapjaws, including underwater, while on the western lakeshore circuit. Avoid the Horde town Tarren Mill and Dalaran guards. The river east of Southshore is an alternative, but recent Forever comments favor the lake.
  complete 555 objective="Turtle Meat"

step "Return south along the lakeshore." when game is forever and quest 92432 is completed
  label: mod_out
  requires: mod_lake
  goto "Hillsbrad Foothills" 18.6 20.1 radius=20

step "Ride southeast toward the Southshore road." when game is forever and quest 92432 is completed
  label: mod_fields
  requires: mod_out
  goto "Hillsbrad Foothills" 31.9 30.3 radius=20

step "KILL Cave Yeti / Ferocious Yeti around (44.4, 30.2) until you have 10 Yeti Fur for [Bartolo's Yeti Fur Cloak]. [OPTIONAL]" when quest 565 is active and quest 565 is not complete
  label: book0918
  optional
  goto "Hillsbrad Foothills" 44.4 30.2 radius=20 optional
  note: Do the yeti cave before the northbound lion and Syndicate sweep; retain the fur if already looted.
  collect 3720 count=10 for=565

step "Complete Costly Menace" when (quest 564 is active)
  label: grouped_book0916
  goto "Hillsbrad Foothills" 38.5 22.5 radius=20 optional when quest 564 is active
  complete 564 objective=1 when quest 564 is active
  > KILL 8 Mountain Lion.
  goto "Hillsbrad Foothills" 46.7 19.8 radius=20 optional when quest 564 is active
  complete 564 objective=2 when quest 564 is active
  > KILL 10 Hulking Mountain Lion.

step "Complete Syndicate Assassins" when (quest 505 is active)
  label: grouped_book0919
  goto "Alterac Mountains" 58.3 91.6 radius=20 optional when quest 505 is active
  complete 505 objective=1 when quest 505 is active
  > KILL 12 Syndicate Footpad.
  complete 505 objective=2 when quest 505 is active
  > KILL 8 Syndicate Thief.

step "ACCEPT [Foreboding Plans] from Syndicate Documents." when (quest 510 is not completed and quest 510 is not active) and level >= 26
  label: book0921
  goto "Alterac Mountains" 58.3 67.9 radius=20 optional
  accept 510

step "ACCEPT [Encrypted Letter] from Syndicate Documents." when (quest 511 is not completed and quest 511 is not active) and level >= 30
  label: book0922
  goto "Alterac Mountains" 58.3 67.9 radius=20 optional
  accept 511

step "HEARTH to Southshore if ready; otherwise follow the road back."
  label: book0923
  note: Use your Hearthstone only if ready and bound to Southshore. Otherwise follow the road; arrival advances this step.
  goto "Hillsbrad Foothills" 52.4 56.0 radius=20

step "TURN IN [Hillsbrad's Hoard] to Captain McManus." when game is forever and quest 98059 is active and quest 98059 is complete
  label: a23_98059_turnin
  goto "Hillsbrad Foothills" 46.4 50.2 radius=20 optional
  turnin 98059

step "TURN IN [Costly Menace] to Darren Malvew." when (quest 564 is active) and quest 564 is complete
  label: book0924
  goto "Hillsbrad Foothills" 52.4 56.0 radius=20 optional
  turnin 564

step "TURN IN [Bartolo's Yeti Fur Cloak] to Bartolo Ginsetti. [OPTIONAL]" when (quest 565 is active) and quest 565 is complete
  label: book0925
  optional
  goto "Hillsbrad Foothills" 49.4 55.5 radius=20 optional
  turnin 565

step "ACCEPT [Soothing Turtle Bisque] from Chef Jessen." when level >= 28 and quest 555 is not completed and quest 555 is not active
  label: cp57_bisque_recovery
  goto "Hillsbrad Foothills" 51.9 58.7 radius=20 optional
  accept 555

step "BUY 1 Soothing Spices from Micha Yance in Southshore for [Soothing Turtle Bisque]." when quest 555 is active and quest 555 is not complete and item 3713 < 1
  label: cp57_spices_recovery
  goto "Hillsbrad Foothills" 48 55 radius=20 optional
  buy 3713 count=1
  collect 3713 count=1 for=555

step "KILL Snapjaw around (Alterac Mountains 18.3, 73.7) until you have 10 Turtle Meat for [Soothing Turtle Bisque]." when quest 555 is active and quest 555 is not complete
  label: cp57_bisque_hunt_recovery
  goto "Alterac Mountains" 18.3 73.7 radius=20 optional
  note: Farm Lake Lordamere Snapjaws, including underwater, while on the western lakeshore circuit. Avoid the Horde town Tarren Mill and Dalaran guards. The river east of Southshore is an alternative, but recent Forever comments favor the lake.
  complete 555 objective="Turtle Meat"

step "TURN IN [Soothing Turtle Bisque] to Chef Jessen." when (quest 555 is active) and quest 555 is complete
  label: book0915
  goto "Hillsbrad Foothills" 51.9 58.7 radius=20 optional
  turnin 555

step "TURN IN [Syndicate Assassins] to Magistrate Henry Maleb." when (quest 505 is active) and quest 505 is complete
  label: book0926
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  turnin 505

step "TURN IN [Foreboding Plans] to Magistrate Henry Maleb." when quest 510 is active
  label: book0927
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  turnin 510

step "ACCEPT [Noble Deaths] from Magistrate Henry Maleb." when (quest 512 is not completed and quest 512 is not active) and quest 510 is completed
  label: book0928
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  accept 512

step "TURN IN [Encrypted Letter] to Loremaster Dibbs." when quest 511 is active
  label: book0929
  goto "Hillsbrad Foothills" 50.6 57.1 radius=20 optional
  turnin 511

step "ACCEPT [Letter to Stormpike] from Loremaster Dibbs. Carry to Prospector Stormpike (Ironforge)." when (quest 514 is not completed and quest 514 is not active) and quest 511 is completed
  label: book0930
  goto "Hillsbrad Foothills" 50.6 57.1 radius=20 optional
  accept 514

step "ACCEPT [Crushridge Bounty] from Marshal Redpath. [CAREFUL  -  level 36]" when level >= 30 and quest 500 is not completed and quest 500 is not active
  label: book0931
  goto "Hillsbrad Foothills" 49.5 58.7 radius=20 optional
  accept 500

step "KILL Syndicate Spy / Syndicate Mage / Syndicate Sentry around (Alterac Mountains 61.1, 67.6) until you have 7 Alterac Signet Ring for [Noble Deaths]." when quest 512 is active
  label: book0932
  goto "Alterac Mountains" 61.1 67.6 radius=20 optional
  complete 512

step "KILL Crushridge Ogre / Crushridge Mauler / Crushridge Brute around (Alterac Mountains 49.9, 61.5) until you have 9 Dirty Knucklebones for [Crushridge Bounty]." when quest 500 is active
  label: book0933
  goto "Alterac Mountains" 49.9 61.5 radius=20 optional
  note: Kill normal Crushridge ogres only; avoid elite ogres in the ruins of Alterac.
  complete 500

step "TURN IN [Noble Deaths] to Magistrate Henry Maleb." when (quest 512 is active) and quest 512 is complete
  label: book0934
  goto "Hillsbrad Foothills" 48.1 59.1 radius=20 optional
  turnin 512

step "TURN IN [Crushridge Bounty] to Marshal Redpath." when (quest 500 is active) and quest 500 is complete
  label: book0935
  goto "Hillsbrad Foothills" 49.5 58.7 radius=20 optional
  turnin 500
step "ACCEPT [Hints of a New Plague?] from Phin Odelic. Carry to Quae in Arathi (Chapter 23)." when level >= 30 and quest 659 is not completed and quest 659 is not active
  label: cp123_plague_late
  goto "Hillsbrad Foothills" 50.3 59.0 radius=20 optional
  note: Carry this to Quae on the next Arathi visit; Chapter 20 is a city and Ashenvale trip, not an Arathi visit.
  accept 659

]])
