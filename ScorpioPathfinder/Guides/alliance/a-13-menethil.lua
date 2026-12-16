ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 95737 "Seeking Caitlin"
  quest 98461 "Unrequited Love"
  quest 93963 "Exploring the Alliance"
  quest 994 "Escape Through Force"
  quest 1081 "Reception from Tyrande"
  quest 1082 "Update for Sentinel Thenysil"
  quest 942 "The Absent Minded Prospector"
  quest 741 "The Absent Minded Prospector"
  zone 1440 "Ashenvale"
  zone 1437 "Wetlands"
  zone 1439 "Darkshore"
  zone 1457 "Darnassus"
  zone 1438 "Teldrassil"
  quest 1134 "Pridewings of Stonetalon"
  quest 87760 "Holy Diver"
  quest 97914 "Expanding Horizons"
  quest 98209 "Bloom of the Heavens"

guide a-13-menethil
title: Chapter 13: Astranaar to Menethil Harbor via Darnassus (Level 25)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 25-25
version: 9
next: a-14-wetlands

step "GO TO Astranaar flight master (34.5, 48.0)."
  label: book0610
  goto "Ashenvale" 34.5 48.0 radius=20

step "TURN IN [Pridewings of Stonetalon] to Shindrell Swiftfire." when quest 1134 is active and quest 1134 is complete
  label: book0611
  goto "Ashenvale" 34.7 48.8 radius=20 optional
  turnin 1134

step "TURN IN [Update for Sentinel Thenysil] to Sentinel Thenysil." when (quest 1082 is active) and quest 1082 is complete
  label: book0612
  optional
  goto "Ashenvale" 34.9 49.8 radius=20 optional
  note: Check the follow-up from the completed Stonetalon circuit; skip the Tyrande branch if it is not yet unlocked. The Darnassus fossil delivery still proceeds.
  turnin 1082

step "ACCEPT [Reception from Tyrande] from Sentinel Thenysil. Carry to Tyrande Whisperwind (Darnassus)." when quest 1082 is completed and quest 1081 is not completed and quest 1081 is not active
  label: book0613
  optional
  goto "Ashenvale" 34.9 49.8 radius=20 optional
  accept 1081

step "ACCEPT [Seeking Caitlin] from Llana if offered." when game is forever and level >= 24 and quest 95737 is not active and quest 95737 is not completed
  label: cp07_caitlin_accept
  optional
  goto "Ashenvale" 35.0 48.5 radius=20 optional
  accept 95737
  note: This delivery is solo despite its dungeon classification. If unavailable, continue normally; do not abandon another quest.

step "FLY Astranaar  to  Auberdine (34.4, 48.0)."
  label: book0614
  goto "Ashenvale" 34.4 48.0 radius=20 optional
  fly "Auberdine"

step "TURN IN [Escape Through Force] to Terenthis." when quest 994 is active and quest 994 is complete
  label: spf13_994_turnin
  goto "Darkshore" 39.3 43.4 radius=20 optional
  turnin 994

step "TURN IN [Bloom of the Heavens] to Thundris Windweaver." when game is forever and quest 98209 is active
  label: give98209
  goto "Darkshore" 37.39 40.13 radius=20 optional
  turnin 98209

step "ACCEPT [Expanding Horizons] from Thundris Windweaver." when game is forever and level >= 13 and quest 97914 is not active and quest 97914 is not completed
  label: get97914
  goto "Darkshore" 37.39 40.13 radius=20 optional
  accept 97914
  note: Carry the letter to Baros Alexston in Chapter 15.

step "TURN IN [Holy Diver] to Gwennyth Bly'Leggonde." when game is forever and quest 87760 is active and quest 87760 is complete
  label: give87760
  goto "Darkshore" 36.6 45.6 radius=20 optional
  turnin 87760

step "ACCEPT [Unrequited Love] from Archaeologist Hollee" when game is forever and level >= 18 and quest 98461 is not active and quest 98461 is not completed
  label: cp07_hollee_early
  goto "Darkshore" 37.44 41.84 radius=20 optional
  accept 98461

step "BOAT Take the northern Auberdine dock to Rut'theran Village (Darkshore 33.3, 39.8)."
  label: book0615
  goto "Darkshore" 33.3 39.8 radius=20

step "Ride to Rut'theran and disembark."
  label: landbook0615
  enter "Teldrassil"

step "TAKE FP Vesprystus, Rut'theran Village (Teldrassil 58.4, 94.0)."
  label: book0616
  goto "Teldrassil" 58.4 94.0 radius=20 optional
  taxi "Rut'theran Village"

step "GO TO Enter the pink portal in Rut'theran Village to reach Darnassus (Teldrassil 55.9, 89.6). [approximate]"
  label: book0617
  goto "Teldrassil" 55.9 89.6 radius=20

step "Step through the pink portal into Darnassus."
  label: landbook0617
  enter "Darnassus"

step "TURN IN [Reception from Tyrande] to Tyrande Whisperwind." when (quest 1081 is active) and quest 1081 is complete
  label: book0618
  optional
  goto "Darnassus" 39.1 81.6 radius=20 optional
  turnin 1081

step "Speak with Tyrande on the upper floor of the Temple of the Moon." when game is forever and (quest 93963 is active and quest 93963 is not complete)
  label: a13_tyrande
  goto "Darnassus" 39.07 81.33 radius=20 optional
  complete 93963 objective=4
  > Speak with Tyrande Whisperwind.

step "TURN IN [The Absent Minded Prospector] to Chief Archaeologist Greywhisker." when quest 741 is active
  label: book0619
  goto "Darnassus" 31.2 84.5 radius=20 optional
  turnin 741

step "ACCEPT [The Absent Minded Prospector] from Chief Archaeologist Greywhisker. Carry the fossil to Archaeologist Flagongut in Menethil Harbor." when (quest 942 is not completed and quest 942 is not active) and quest 741 is completed
  label: book0620
  goto "Darnassus" 31.2 84.5 radius=20 optional
  accept 942

step "GO TO Take the portal back down to Rut'theran Village (Darnassus 36.6, 85.8). [approximate]"
  label: book0621
  goto "Darnassus" 36.6 85.8 radius=20

step "Use the portal back to Rut'theran Village."
  label: landbook0621
  enter "Teldrassil"

step "FLY Rut'theran Village  to  Auberdine (Teldrassil 58.4, 94.0)."
  label: book0622
  goto "Teldrassil" 58.4 94.0 radius=20 optional
  fly "Auberdine"

step "ACCEPT [Unrequited Love] from Archaeologist Hollee" when game is forever and level >= 18 and quest 98461 is not active and quest 98461 is not completed
  label: cp05_98461_late
  goto "Darkshore" 37.44 41.84 radius=20 optional
  accept 98461

step "BOAT Take the southern Auberdine dock to Menethil Harbor (Darkshore 32.3, 44.1)."
  label: book0623
  goto "Darkshore" 32.3 44.1 radius=20
  note: In Forever, Auberdine to Menethil is the first leg of the circular route. Disembark at Menethil.

step "Leave the ship at Menethil Harbor."
  label: landbook0623
  enter "Wetlands"
]])
