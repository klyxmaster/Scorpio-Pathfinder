ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 1177 "Hungry!"
  item 15874 "Soft-shelled Clam"
  quest 5386 "Catch of the Day"
  quest 5501 "Bone Collector"
  quest 6142 "Clam Bait"
  quest 6143 "Other Fish to Fry"
  quest 5741 "Sceptre of Light"
  quest 6027 "Book of the Ancients"
  quest 1482 "The Corrupter"
  quest 1365 "Khan Dez'hepah"
  quest 1366 "Centaur Bounty"
  quest 98231 "Active Ingredient"
  zone 1413 "The Barrens"
  quest 857 "The Tear of the Moons"
  quest 3444 "The Stone Circle"
  quest 1205 "Deadmire"
  quest 98192 "Skin Careful, Skin Sharp"
  quest 2864 "Tran'rek"
  quest 1166 "Overlord Mok'Morokk's Concern"
  item 5834 "Mok'Morokk's Snuff"
  item 5835 "Mok'Morokk's Grog"
  item 5836 "Mok'Morokk's Strongbox"
  quest 1171 "The Brood of Onyxia"
  quest 1172 "The Brood of Onyxia"
  zone 1434 "Stranglethorn Vale"
  zone 1445 "Dustwallow Marsh"
  zone 1446 "Tanaris"
  quest 10 "The Scrimshank Redemption"
  quest 32 "Rise of the Silithid"
  quest 82 "Noxious Lair Investigation"
  quest 110 "Insect Part Analysis"
  quest 113 "Insect Part Analysis"
  quest 351 "Find OOX-17/TN!"
  quest 625 "Cortello's Riddle"
  quest 626 "Cortello's Riddle"
  quest 648 "Rescue OOX-17/TN!"
  quest 992 "Gadgetzan Water Survey"
  quest 1168 "Army of the Black Dragon"
  quest 1169 "Identifying the Brood"
  quest 1170 "The Brood of Onyxia"
  quest 1261 "Marg Speaks"
  quest 1262 "Report to Zor"
  quest 1690 "Wastewander Justice"
  quest 1691 "More Wastewander Justice"
  quest 1707 "Water Pouch Bounty"
  quest 2605 "The Thirsty Goblin"
  quest 2606 "In Good Taste"
  quest 2641 "Sprinkle's Secret Ingredient"
  quest 2741 "The Super Egg-O-Matic"
  quest 2781 "WANTED: Caliph Scorpidsting"
  quest 2872 "Stoley's Debt"
  quest 2873 "Stoley's Shipment"
  quest 2874 "Deliver to MacKinley"
  quest 2875 "WANTED: Andre Firebeard"
  quest 2876 "Ship Schedules"
  quest 2882 "Cuergo's Gold"
  quest 3161 "Gahz'ridian"
  quest 3362 "Thistleshrub Valley"
  quest 3520 "Screecher Spirits"
  quest 5863 "The Dunemaul Compound"
  quest 8365 "Pirate Hats Ahoy!"
  quest 8366 "Southsea Shakedown"
  quest 97534 "Gritty Business"
  quest 95296 "Shipping and Handling"
  quest 95383 "Shipping and Handling"
  quest 95312 "Coming to Collect"
  quest 95321 "Tazzik's Dues"
  quest 95472 "Consolation Prize"
  quest 95144 "Overseas Delivery"
  quest 97530 "Dunemaul Dues"
  quest 98205 "Whelps are the Worst!"
  quest 98215 "Dragon Scales, Post Burnt Tails"

guide h-18-tanaris
title: Chapter 18: Tanaris, Visit 1 (43-47)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 43-47
version: 22
next: h-19-feralas

step "Board the Ratchet boat at Booty Bay." when zone is "Stranglethorn Vale"
  label: book0001
  goto "Stranglethorn Vale" 26.1 73.1 radius=20 optional
  enter "The Barrens"

step "If earlier Desolace quests remain, fly Ratchet to Shadowprey for the recovery circuit" when game is classic and zone is "The Barrens" and (quest 5386 is not completed or quest 5501 is not completed or quest 6142 is not completed or quest 6143 is not completed or (quest 5741 is completed and quest 6027 is not completed) or quest 1365 is active or quest 1366 is active)
  label: cp76_final_fly
  goto "The Barrens" 63.1 37.2 radius=20 optional
  fly "Shadowprey Village"

step "ACCEPT [Catch of the Day] from Nataka Longhorn." when game is classic and zone is "Desolace" and level >= 32 and quest 5386 is not completed and quest 5386 is not active
  label: cp76_final_book0064
  goto "Desolace" 55.4 55.8 radius=20 optional
  accept 5386

step "ACCEPT [Bone Collector] from Bibbly F'utzbuckle." when game is classic and zone is "Desolace" and level >= 33 and quest 5501 is not completed and quest 5501 is not active
  label: cp76_final_book0033
  goto "Desolace" 62.3 39 radius=20 optional
  accept 5501

step "ACCEPT [Clam Bait] from Mai'Lahii." when game is classic and zone is "Desolace" and level >= 31 and quest 6142 is not completed and quest 6142 is not active
  label: cp76_final_book0061
  goto "Desolace" 22.6 72 radius=20 optional
  accept 6142

step "ACCEPT [Other Fish to Fry ] from Drulzegar Skraghook." when game is classic and zone is "Desolace" and level >= 32 and quest 6143 is not completed and quest 6143 is not active
  label: cp76_final_book0062
  goto "Desolace" 23.3 72.9 radius=20 optional
  accept 6143

step "Collect ten Kodo Bones if the later pickup is active" when game is classic and zone is "Desolace" and quest 5501 is active and quest 5501 is not complete
  label: cp76_final_cp76_late_bones
  goto "Desolace" 51.9 59.5 radius=20 optional
  complete 5501
  > LOOT 10 Kodo Bone from Kodo Bones.

step "TURN IN [Bone Collector] to Bibbly F'utzbuckle." when game is classic and zone is "Desolace" and (quest 5501 is active) and quest 5501 is complete
  label: cp76_final_cp76_late_bones_reward
  goto "Desolace" 62.3 39 radius=20 optional
  turnin 5501

step "COLLECT 10 shellfish from traps offshore Shadowprey Village; trade five at a time with Jinar'Zillen for two Bloodbelly Fish" when game is classic and zone is "Desolace" and quest 5386 is active
  label: cp76_final_cp76_late_fish
  goto "Desolace" 23 78 radius=20 optional
  complete 5386

step "Clam Bait and nearby quests" when game is classic and zone is "Desolace" and (quest 6142 is active and quest 6142 is not complete) or (quest 6143 is active and quest 6143 is not complete) or (quest 1482 is active and quest 1482 is not complete)
  label: cp76_final_cp76_late_naga
  goto "Desolace" 34 23 radius=20 optional when quest 6142 is active
  use 15874 when quest 6142 is active and quest 6142 is not complete
  complete 6142 when quest 6142 is active
  > KILL Slitherblade naga and open their clams for 10 Soft-shelled Clam Meat
  goto "Desolace" 32.5 21 radius=20 optional when quest 6143 is active
  complete 6143 objective=1 when quest 6143 is active
  > Kill 7 Slitherblade Myrmidons.
  complete 6143 objective=2 when quest 6143 is active
  > Kill 7 Slitherblade Naga.
  complete 6143 objective=3 when quest 6143 is active
  > Kill 5 Slitherblade Sorceresses.
  goto "Desolace" 37 23 radius=20 optional when quest 6143 is active
  goto "Desolace" 33.7 20.6 radius=20 optional when quest 6143 is active
  goto "Desolace" 33 22.1 radius=20 optional when quest 1482 is active
  complete 1482 when quest 1482 is active
  > KILL Slitherblade Oracle until you have 1 Oracle Crystal

step "TURN IN [Clam Bait] to Mai'Lahii." when game is classic and zone is "Desolace" and (quest 6142 is active) and quest 6142 is complete
  label: cp76_final_book0073
  goto "Desolace" 22.6 72 radius=20 optional
  turnin 6142

step "TURN IN [Other Fish to Fry ] to Drulzegar Skraghook." when game is classic and zone is "Desolace" and (quest 6143 is active) and quest 6143 is complete
  label: cp76_final_book0074
  goto "Desolace" 23.3 72.9 radius=20 optional
  turnin 6143

step "TURN IN [Catch of the Day] to Nataka Longhorn." when game is classic and zone is "Desolace" and (quest 5386 is active) and quest 5386 is complete
  label: cp76_final_book0076
  goto "Desolace" 55.4 55.8 radius=20 optional
  turnin 5386

step "ACCEPT [Book of the Ancients] from Azore Aldamort." when game is classic and zone is "Desolace" and level >= 34 and quest 6027 is not completed and quest 6027 is not active and quest 5741 is completed
  label: cp76_final_book0095
  goto "Desolace" 38.9 27.2 radius=20 optional
  accept 6027

step "USE the Gem of the Serpent at the Serpent Statue on Ranazjar Isle to summon Lord Kragaru; defeat him and loot the Book of the Ancients" when game is classic and zone is "Desolace" and quest 6027 is active
  label: cp76_final_book0096
  goto "Desolace" 28 6 radius=20 optional
  use 15766
  complete 6027

step "TURN IN [Book of the Ancients] to Azore Aldamort." when game is classic and zone is "Desolace" and (quest 6027 is active) and quest 6027 is complete
  label: cp76_final_book0097
  goto "Desolace" 38.9 27.2 radius=20 optional
  turnin 6027

step "Finish Khan Dez'hepah once level 31 is earned" when game is classic and zone is "Desolace" and level >= 31 and quest 1365 is active and quest 1365 is not complete
  label: cp76_final_cp76_khan_late
  goto "Desolace" 73 47 radius=20 optional
  complete 1365
  > Kill Khan Dez'hepah and loot his head.
  note: Level 35 normal named mob; pull alone.

step "TURN IN [Khan Dez'hepah] to Felgur Twocuts." when game is classic and zone is "Desolace" and (quest 1365 is active) and quest 1365 is complete
  label: cp76_final_book0052
  goto "Desolace" 56.2 59.6 radius=20 optional
  turnin 1365

step "ACCEPT [Centaur Bounty] from Felgur Twocuts." when game is classic and zone is "Desolace" and quest 1366 is not completed and quest 1366 is not active and quest 1365 is completed and level >= 30
  label: cp76_final_spf12_1366_accept
  goto "Desolace" 56.2 59.6 radius=20 optional
  accept 1366

step "Finish Centaur Bounty at Kolkar Village if the earlier centaur hunts did not finish it." when game is classic and zone is "Desolace" and quest 1366 is active and quest 1366 is not complete
  label: cp76_final_cp64_centaur_bounty_finish
  goto "Desolace" 69.3 42.5 radius=20 optional
  complete 1366
  > Kill Kolkar centaur for the remaining Centaur Ears (15 total).
  note: Pull ordinary centaurs at the edge of the camp; do not attack friendly Gelkis.

step "TURN IN [Centaur Bounty] to Felgur Twocuts. [back at Ghost Walker Post]" when game is classic and zone is "Desolace" and (quest 1366 is active) and quest 1366 is complete
  label: cp76_final_book0114
  goto "Desolace" 56.2 59.6 radius=20 optional
  turnin 1366

step "Fly Shadowprey Village to Brackenwall after the recovery" when game is classic and zone is "Desolace"
  label: cp76_final_exit
  goto "Desolace" 21.6 74 radius=20 optional
  fly "Brackenwall Village"

step "Fly from Ratchet to Brackenwall Village." when zone is "The Barrens"
  label: bracken18
  fly "Brackenwall Village"

step "Land in Dustwallow before visiting the village."
  label: arrive18
  enter "Dustwallow Marsh"

step "ACCEPT [Overlord Mok'Morokk's Concern] from Overlord Mok'Morokk." when level >= 38 and quest 1166 is not active and quest 1166 is not completed
  label: cp88_mok_accept
  goto "Dustwallow Marsh" 36.3 31.4 radius=20 optional
  accept 1166

step "ACCEPT [Identifying the Brood] from Draz'Zilb." when quest 1169 is not completed and quest 1169 is not active
  label: book0004
  goto "Dustwallow Marsh" 37.2 33.1 radius=20 optional
  accept 1169

step "ACCEPT [Army of the Black Dragon] from Tharg." when quest 1168 is not completed and quest 1168 is not active
  label: book0005
  goto "Dustwallow Marsh" 37.4 31.4 radius=20 optional
  accept 1168

step "ACCEPT [Skin Careful, Skin Sharp] from Krak." when game is forever and quest 98192 is not completed and quest 98192 is not active and level >= 38
  label: forever98192accept
  goto "Dustwallow Marsh" 36.4 30.9 radius=20 optional
  accept 98192

step "ACCEPT [Hungry!] from Mudcrush Durtfeet if missed on the earlier marsh circuit." when game is forever and level >= 32 and quest 1177 is not active and quest 1177 is not completed
  label: cp99_hungry_accept
  goto "Dustwallow Marsh" 35.2 38.3 radius=20 optional
  accept 1177

step "COLLECT 1 Mok'Morokk's Strongbox for [Overlord Mok'Morokk's Concern]." when quest 1166 is active and item 5836 < 1
  label: spf18_1166_obj3
  goto "Dustwallow Marsh" 36.64 69.57 radius=20 optional
  collect 5836 count=1 for=1166
  > Inside the cave.
  note: Approach by the cave mouth, follow the normal dragonkin path and back out the same way after looting; avoid elite patrols if present.

step "COLLECT 1 Mok'Morokk's Grog for [Overlord Mok'Morokk's Concern]." when quest 1166 is active and item 5835 < 1
  label: spf18_1166_obj2
  goto "Dustwallow Marsh" 38.67 65.58 radius=20 optional
  collect 5835 count=1 for=1166

step "COLLECT 1 Mok'Morokk's Snuff for [Overlord Mok'Morokk's Concern]." when quest 1166 is active and item 5834 < 1
  label: spf18_1166_obj1
  goto "Dustwallow Marsh" 44.53 66.04 radius=20 optional
  collect 5834 count=1 for=1166

step "Finish gathering all three belongings for Overlord Mok'Morokk." when quest 1166 is active and quest 1166 is not complete and item 5834 >= 1 and item 5835 >= 1 and item 5836 >= 1
  label: cp88_mok_complete
  complete 1166

step "KILL 15 Firemane Scout around (Dustwallow Marsh 41.9, 67.1) for [Army of the Black Dragon]." when quest 1168 is active
  label: book0008
  goto "Dustwallow Marsh" 41.9 67.1 radius=20 optional
  complete 1168 objective=1

step "KILL 10 Firemane Ash Tail around (Dustwallow Marsh 41.5, 67.2) for [Army of the Black Dragon]." when quest 1168 is active
  label: book0009
  goto "Dustwallow Marsh" 41.5 67.2 radius=20 optional
  complete 1168 objective=2

step "ACCEPT [Whelps are the Worst!] from Drazzit Dripvalve." when game is forever and level >= 39 and quest 98205 is not active and quest 98205 is not completed
  label: get98205
  goto "Dustwallow Marsh" 41 75.7 radius=20 optional
  accept 98205

step "ACCEPT [Dragon Scales, Post Burnt Tails] from Drazzit Dripvalve." when game is forever and level >= 39 and quest 98215 is not active and quest 98215 is not completed
  label: get98215
  goto "Dustwallow Marsh" 41 75.7 radius=20 optional
  accept 98215

step "ACCEPT [Active Ingredient] from Gizzix Grimegurgle." when game is forever and level >= 39 and quest 98231 is not active and quest 98231 is not completed
  label: cp80_wyrmtail_accept
  goto "Dustwallow Marsh" 40.97 75.68 radius=20 optional
  accept 98231

step "Complete the Searing Whelp and Hatchling circuit." when (game is forever and quest 98205 is active and quest 98205 is not complete) or (game is forever and quest 98215 is active and quest 98215 is not complete) or (quest 1169 is active) or (game is forever and quest 98231 is active and quest 98231 is not complete)
  label: do982051
  goto "Dustwallow Marsh" 46 74 radius=20 optional when game is forever and quest 98205 is active and quest 98205 is not complete
  complete 98205 objective=1 when game is forever and quest 98205 is active and quest 98205 is not complete
  > KILL 8 Searing Hatchlings.
  goto "Dustwallow Marsh" 45 75 radius=20 optional when game is forever and quest 98205 is active and quest 98205 is not complete
  complete 98205 objective=2 when game is forever and quest 98205 is active and quest 98205 is not complete
  > KILL 8 Searing Whelps.
  goto "Dustwallow Marsh" 47 74 radius=20 optional when game is forever and quest 98215 is active and quest 98215 is not complete
  complete 98215 when game is forever and quest 98215 is active and quest 98215 is not complete
  > LOOT 20 Shed Dark Dragonscales from the ground and the enemies already defeated on this circuit.
  goto "Dustwallow Marsh" 44.4 72.6 radius=20 optional when quest 1169 is active
  complete 1169 objective=1 when quest 1169 is active
  > KILL Searing Hatchlings or Searing Whelps until you have 15 Searing Tongues.
  complete 1169 objective=2 when quest 1169 is active
  > KILL the same whelps until you have 15 Searing Hearts.
  goto "Dustwallow Marsh" 46.2 80.2 radius=20 optional when game is forever and quest 98231 is active and quest 98231 is not complete
  complete 98231 objective=1 when game is forever and quest 98231 is active and quest 98231 is not complete
  > LOOT 10 Wyrmtail from the marsh plants.


step "KILL 5 Firemane Scalebane around (Dustwallow Marsh 53.2, 77.3) for [Army of the Black Dragon]." when quest 1168 is active
  label: book0010
  goto "Dustwallow Marsh" 53.2 77.3 radius=20 optional
  complete 1168 objective=3

step "TURN IN [Whelps are the Worst!] to Drazzit Dripvalve." when game is forever and quest 98205 is active and quest 98205 is complete
  label: give98205
  goto "Dustwallow Marsh" 41 75.7 radius=20 optional
  turnin 98205

step "TURN IN [Dragon Scales, Post Burnt Tails] to Drazzit Dripvalve." when game is forever and quest 98215 is active and quest 98215 is complete
  label: give98215
  goto "Dustwallow Marsh" 41 75.7 radius=20 optional
  turnin 98215

step "TURN IN [Active Ingredient] to Gizzix Grimegurgle." when game is forever and quest 98231 is active and quest 98231 is complete
  label: cp80_wyrmtail_turnin
  goto "Dustwallow Marsh" 40.97 75.68 radius=20 optional
  turnin 98231

step "LOOT a Jeweled Pendant from Muckshell crabs on the shore north of Firemane ground for [Marg Speaks]." when quest 1261 is active and item 5942 < 1
  label: spf18_1261_pendant
  goto "Dustwallow Marsh" 54.6 63.3 radius=25 optional
  optional
  collect 5942 count=1 for=1261
  note: Rare drop from Muckshell Clackers, Pincers and Scrabblers along the eastern shore (also around 49.3 37.3). If it will not drop, press > and keep Marg Speaks for a later Dustwallow visit; the turn-in below stays hidden until the quest is complete.


step "KILL Bloodfen Razormaws and Lashtails west of the Musty Scroll and LOOT 8 hides for [Skin Careful, Skin Sharp]." when game is forever and quest 98192 is active and quest 98192 is not complete
  label: forever98192complete
  goto "Dustwallow Marsh" 32.2 64.1 radius=25 optional
  complete 98192
  note: Not every Lashtail drops a hide, so expect a long hunt. Lashtails roam the swamp around 31 66.

step "TURN IN [Cortello's Riddle] to Musty Scroll" when quest 625 is active
  label: cortello625turn
  goto "Dustwallow Marsh" 33 66 radius=20 optional
  turnin 625

step "ACCEPT [Cortello's Riddle] from Musty Scroll" when quest 625 is completed and quest 626 is not completed and quest 626 is not active
  label: cortello626
  goto "Dustwallow Marsh" 33 66 radius=20 optional
  accept 626

step "KILL Deadmire in the central marsh and collect his tooth before returning to Brackenwall." when quest 1205 is active and quest 1205 is not complete and (game is classic or level >= 42)
  label: cp67_deadmire_tooth
  goto "Dustwallow Marsh" 50.2 52.7 radius=20 optional
  collect 5945 count=1 for=1205
  complete 1205 when game is forever and item 5945 >= 1
  note: Deadmire roams the central marsh; level 45 according to the combo reference.

step "KILL Mirefin Puddlejumpers until you have 12 Mirefin Heads for [Hungry!]." when game is forever and quest 1177 is active and quest 1177 is not complete
  label: cp99_hungry_hunt
  goto "Dustwallow Marsh" 56.2 20.8 radius=20 optional
  complete 1177

step "TURN IN [Hungry!] to Mudcrush Durtfeet." when game is forever and quest 1177 is active and quest 1177 is complete
  label: cp99_hungry_turn
  goto "Dustwallow Marsh" 35.2 38.3 radius=20 optional
  turnin 1177

step "TURN IN [Identifying the Brood] to Draz'Zilb." when (quest 1169 is active) and quest 1169 is complete
  label: book0011
  goto "Dustwallow Marsh" 37.2 33.1 radius=20 optional
  turnin 1169

step "ACCEPT [The Brood of Onyxia] from Draz'Zilb." when quest 1169 is completed and quest 1170 is not completed and quest 1170 is not active
  label: book0012
  goto "Dustwallow Marsh" 37.2 33.1 radius=20 optional
  accept 1170

step "TURN IN [Marg Speaks] to Nazeer Bloodpike." when quest 1261 is active and quest 1261 is complete
  label: book0002
  goto "Dustwallow Marsh" 35.2 30.7 radius=20 optional
  turnin 1261

step "ACCEPT [Report to Zor] from Nazeer Bloodpike. [carry to Zor Lonetree, Orgrimmar]" when quest 1261 is completed and quest 1262 is not completed and quest 1262 is not active
  label: book0003
  goto "Dustwallow Marsh" 35.2 30.7 radius=20 optional
  accept 1262

step "TURN IN [The Brood of Onyxia] to Overlord Mok'Morokk." when quest 1170 is active
  label: book0013
  goto "Dustwallow Marsh" 36.3 31.4 radius=20 optional
  turnin 1170

step "TURN IN [Overlord Mok'Morokk's Concern] to Overlord Mok'Morokk." when (quest 1166 is active) and quest 1166 is complete
  label: spf18_1166_turnin
  goto "Dustwallow Marsh" 36.30 31.42 radius=20 optional
  turnin 1166

step "ACCEPT [The Brood of Onyxia] from Overlord Mok'Morokk." when quest 1171 is not completed and quest 1171 is not active and quest 1170 is completed
  label: spf18_1171_accept
  goto "Dustwallow Marsh" 36.30 31.42 radius=20 optional
  accept 1171

step "TURN IN [The Brood of Onyxia] to Draz'Zilb." when quest 1171 is active
  label: spf18_1171_turnin
  goto "Dustwallow Marsh" 37.15 33.08 radius=20 optional
  turnin 1171
  > Inside the small cave.
  note: The egg follow-up uses the ordinary level-43/44 Firemane Scalebane guards. Pick it up for the southern cave when level 40 or higher.

step "ACCEPT [The Brood of Onyxia] from Draz'Zilb." when level >= 40 and quest 1171 is completed and quest 1172 is not completed and quest 1172 is not active
  label: cp88_eggs_accept
  goto "Dustwallow Marsh" 37.15 33.08 radius=20 optional
  accept 1172

step "USE (click) 5 Eggs of Onyxia to destroy them for [The Brood of Onyxia]." when quest 1172 is active and quest 1172 is not complete
  label: spf18_1172_obj1
  goto "Dustwallow Marsh" 48.39 75.98 radius=20 optional
  complete 1172 objective=1
  > Brown spiked eggs.
  note: Use the known dragon cave approach and destroy eggs near the entrance; avoid deep elite patrols. Retreat by the same corridor.

step "TURN IN [The Brood of Onyxia] to Draz'Zilb." when (quest 1172 is active) and quest 1172 is complete
  label: spf18_1172_turnin
  goto "Dustwallow Marsh" 37.15 33.08 radius=20 optional
  turnin 1172
  > Inside the small cave.

step "TURN IN [Army of the Black Dragon] to Tharg." when (quest 1168 is active) and quest 1168 is complete
  label: book0014
  goto "Dustwallow Marsh" 37.4 31.4 radius=20 optional
  turnin 1168

step "TURN IN [Skin Careful, Skin Sharp] to Krak." when game is forever and quest 98192 is active and quest 98192 is complete
  label: forever98192turnin
  goto "Dustwallow Marsh" 36.4 30.9 radius=20 optional
  turnin 98192

step "On the way to the Great Lift, visit Feegly the Exiled south of Bael Modan and ACCEPT [The Tear of the Moons]." when level >= 30 and quest 857 is not active and quest 857 is not completed
  label: cp70_tear_accept
  optional
  note: Follow the Southern Gold Road toward the Great Lift; Feegly camps east of the road, south of Bael Modan.
  accept 857

step "Collect the Tear of the Moons from General Twinbraid's Strongbox inside Bael'dun Keep." when quest 857 is active and quest 857 is not complete
  label: cp70_tear_collect
  goto "The Barrens" 49.1 84.2 radius=20 optional
  collect 5038 count=1 for=857
  note: Clear the nearby officers and riflemen, then General Twinbraid before looting the strongbox.

step "TURN IN [The Tear of the Moons] to Feegly the Exiled south of Bael Modan before travelling to the Great Lift." when quest 857 is active and quest 857 is complete
  label: cp70_tear_turn
  turnin 857

step "TRAVEL via the Barrens, Great Lift and Shimmering Flats to Gadgetzan; there is no direct road from Dustwallow to Tanaris."
  label: book0015
  goto "Tanaris" 52 28 radius=20

step "TAKE FP Bulkrek Ragefist, Gadgetzan (51.6, 25.5)."
  label: book0016
  goto "Tanaris" 51.6 25.5 radius=20 optional
  taxi "Gadgetzan"

step "TURN IN [Tran'rek] to Tran'rek." when quest 2864 is active
  label: spf18_2864_turnin
  goto "Tanaris" 51.57 26.76 radius=20 optional
  turnin 2864
  note: SKIP [Scarab Shells]: Zul'Farrak dungeon quest.

step "SET HEARTH Make Gadgetzan your home with Innkeeper Fizzgrimble (52.5, 27.9)."
  label: book0017
  goto "Tanaris" 52.5 27.9 radius=20
  hearth set="Gadgetzan"

step "ACCEPT [Overseas Delivery] from Innkeeper Fizzgrimble." when game is forever and level >= 36 and quest 95144 is not active and quest 95144 is not completed
  label: f27_get95144
  goto "Tanaris" 52.51 27.91 radius=20 optional
  accept 95144
  note: Keep the crate sealed for Friz. If the offer is unavailable after Riverglades, choose Next.

step "ACCEPT [Gritty Business] from Quinn." when game is forever and level >= 40 and quest 97534 is not completed and quest 97534 is not active
  label: forever97534accept
  goto "Tanaris" 51.1 27.9 radius=20 optional
  accept 97534

step "COMPLETE [Gritty Business]: Collect 7 Desert Debris." when game is forever and quest 97534 is active
  label: forever97534complete
  goto "Tanaris" 49 26 radius=20 optional
  complete 97534

step "TURN IN [Gritty Business] to Quinn." when (game is forever and quest 97534 is active) and quest 97534 is complete
  label: forever97534turnin
  goto "Tanaris" 51.1 27.9 radius=20 optional
  turnin 97534

step "ACCEPT [Wastewander Justice] from Chief Engineer Bilgewhizzle." when quest 1690 is not completed and quest 1690 is not active
  label: book0018
  goto "Tanaris" 52.5 28.5 radius=20 optional
  accept 1690
  note: SKIP [Divino-matic Rod]: Zul'Farrak dungeon quest.

step "ACCEPT [Water Pouch Bounty] from Spigot Operator Luglunket." when quest 1707 is not completed and quest 1707 is not active
  label: book0019
  goto "Tanaris" 52.5 28.4 radius=20 optional
  accept 1707

step "ACCEPT [WANTED: Caliph Scorpidsting] from Wanted Poster." when quest 2781 is not completed and quest 2781 is not active
  label: book0020
  goto "Tanaris" 51.8 27 radius=20 optional
  accept 2781

step "ACCEPT [Gadgetzan Water Survey] from Senior Surveyor Fizzledowser." when quest 992 is not completed and quest 992 is not active
  label: book0021
  goto "Tanaris" 50.2 27.5 radius=20 optional
  accept 992
  note: SKIP [The Dunemaul Compound], [Thistleshrub Valley], and [The Thirsty Goblin] on this pass. Accept when level 44 (Dunemaul/Thirsty Goblin) or 45 (Thistleshrub Valley), otherwise recover in Chapter 21.

step "USE Untapped Dowsing Widget at pool west of Gadgetzan; prepare for spawned insects." when quest 992 is active
  label: book0035
  goto "Tanaris" 39 29 radius=20 optional
  use 8584
  complete 992

step "TURN IN [Gadgetzan Water Survey] to Senior Surveyor Fizzledowser." when (quest 992 is active) and quest 992 is complete
  label: book0060
  goto "Tanaris" 50.2 27.5 radius=20 optional
  turnin 992

step "Complete Wastewander Justice" when (quest 1690 is active)
  label: grouped_book0026
  goto "Tanaris" 63.6 31.4 radius=20 optional when quest 1690 is active
  complete 1690 objective=1 when quest 1690 is active
  > KILL 10 Wastewander Bandit.
  complete 1690 objective=2 when quest 1690 is active
  > KILL 10 Wastewander Thief.

step "RIDE north-east to Steamwheedle Port and TURN IN [Shipping and Handling] to Wharfmaster Steamfizzle." when game is forever and quest 95296 is active
  label: spf18_95296_turnin
  goto "Tanaris" 67.4 23.0 radius=20 optional
  turnin 95296
  note: Carried from Riverglades (Chapter 16a). The "Customs cleared" objective is a 10 silver fee: have the coin on you. Done from the Wastewander camp because the port is only about 440 yd away here; back to Gadgetzan from the port is about 1,100 yd, against 845 yd straight from the camp (about 700 yd extra instead of a 2,200 yd round trip later).

step "ACCEPT [Shipping and Handling] (part 2) from Wharfmaster Steamfizzle." when game is forever and quest 95296 is completed and quest 95383 is not completed and quest 95383 is not active
  label: spf18_95383_accept
  goto "Tanaris" 67.4 23.0 radius=20 optional
  accept 95383

step "TURN IN [Shipping and Handling] (part 2) to Tazzik on the dock." when (quest 95383 is active) and game is forever
  label: spf18_95383_turnin
  goto "Tanaris" 67.4 23.8 radius=15 optional
  turnin 95383

step "ACCEPT [Coming to Collect] from Tazzik." when (quest 95383 is completed and quest 95312 is not completed and quest 95312 is not active) and game is forever
  label: spf18_95312_accept
  goto "Tanaris" 67.4 23.8 radius=15 optional
  accept 95312
  note: Fizbuz Mithril is in Gadgetzan; you hand it in with [Wastewander Justice].

step "TURN IN [Wastewander Justice] to Chief Engineer Bilgewhizzle." when (quest 1690 is active) and quest 1690 is complete
  label: book0028
  goto "Tanaris" 52.5 28.5 radius=20 optional
  turnin 1690

step "ACCEPT [More Wastewander Justice] from Chief Engineer Bilgewhizzle." when quest 1691 is not completed and quest 1691 is not active and quest 1690 is completed
  label: book0029
  goto "Tanaris" 52.5 28.5 radius=20 optional
  accept 1691

step "TURN IN [Coming to Collect] to Fizbuz Mithril." when (quest 95312 is active) and game is forever
  label: spf18_95312_turnin
  goto "Tanaris" 51.6 27.8 radius=20 optional
  turnin 95312

step "ACCEPT [Tazzik's Dues] from Fizbuz Mithril." when (quest 95312 is completed and quest 95321 is not completed and quest 95321 is not active) and game is forever
  label: spf18_95321_accept
  goto "Tanaris" 51.6 27.8 radius=20 optional
  accept 95321
  note: Tazzik is at Steamwheedle Port; you confront him on your port visit later in this chapter.

step "More Wastewander Justice and nearby quests" when (quest 1691 is active) or (quest 1707 is active) or (quest 2781 is active)
  label: grouped_book0030
  goto "Tanaris" 62 37.4 radius=20 optional when quest 1691 is active
  complete 1691 objective=1 when quest 1691 is active
  > KILL 8 Wastewander Rogue.
  complete 1691 objective=2 when quest 1691 is active
  > KILL 6 Wastewander Assassin.
  complete 1691 objective=3 when quest 1691 is active
  > KILL 10 Wastewander Shadow Mage.
  goto "Tanaris" 62 37.3 radius=20 optional when quest 1691 is active
  goto "Tanaris" 62.1 36.9 radius=20 optional when quest 1691 is active
  goto "Tanaris" 62.1 36.9 radius=20 optional when quest 1707 is active
  complete 1707 when quest 1707 is active
  > KILL Wastewander Shadow Mage / Wastewander Assassin / Wastewander Rogue until you have 5 Wastewander Water Pouch
  goto "Tanaris" 61.8 38.2 radius=20 optional when quest 2781 is active
  complete 2781 when quest 2781 is active
  > KILL Caliph Scorpidsting until you have 1 Caliph Scorpidsting's Head

step "CONFRONT Tazzik on the dock for [Tazzik's Dues]." when (quest 95321 is active and quest 95321 is not complete) and game is forever
  label: spf18_95321_obj
  goto "Tanaris" 67.4 23.8 radius=15 optional
  complete 95321 objective=1
  > Talk to Tazzik (objective "Tazzik confronted").

step "TURN IN [Tazzik's Dues] to Tazzik." when ((quest 95321 is active) and game is forever) and quest 95321 is complete
  label: spf18_95321_turnin
  goto "Tanaris" 67.4 23.8 radius=15 optional
  turnin 95321

step "ACCEPT [Consolation Prize] from Tazzik." when game is forever and level >= 36 and quest 95472 is not active and quest 95472 is not completed and quest 95321 is completed
  label: f27_get95472
  goto "Tanaris" 67.4 23.8 radius=20 optional
  accept 95472
  note: Finish all pirate work first. Then take the shirt and any other deliveries to Powderfuse together.

step "ACCEPT [WANTED: Andre Firebeard] from Wanted Poster." when quest 2875 is not completed and quest 2875 is not active
  label: book0036
  goto "Tanaris" 66.8 22.3 radius=20 optional
  accept 2875

step "TURN IN [Stoley's Debt] to Stoley." when quest 2872 is active
  label: book0037
  goto "Tanaris" 67.1 24 radius=20 optional
  turnin 2872

step "ACCEPT [Stoley's Shipment] from Stoley." when quest 2873 is not completed and quest 2873 is not active and quest 2872 is completed
  label: book0038
  goto "Tanaris" 67.1 24 radius=20 optional
  accept 2873

step "ACCEPT [Pirate Hats Ahoy!] from Haughty Modiste." when quest 8365 is not completed and quest 8365 is not active
  label: book0040
  goto "Tanaris" 66.6 22.3 radius=20 optional
  accept 8365

step "ACCEPT [Southsea Shakedown] from Security Chief Bilgewhizzle." when quest 8366 is not completed and quest 8366 is not active
  label: book0041
  goto "Tanaris" 67.1 23.9 radius=20 optional
  accept 8366

step "Southsea Shakedown and nearby quests" when (quest 8366 is active) or (quest 8365 is active) or (quest 2875 is active) or (quest 2873 is active)
  label: grouped_book0042
  goto "Tanaris" 72.9 45.9 radius=20 optional when quest 8366 is active
  complete 8366 objective=1 when quest 8366 is active
  > KILL 10 Southsea Pirate.
  complete 8366 objective=2 when quest 8366 is active
  > KILL 10 Southsea Freebooter.
  complete 8366 objective=3 when quest 8366 is active
  > KILL 10 Southsea Dock Worker.
  complete 8366 objective=4 when quest 8366 is active
  > KILL 10 Southsea Swashbuckler.
  goto "Tanaris" 74.1 47.7 radius=20 optional when quest 8366 is active
  goto "Tanaris" 74.7 46 radius=20 optional when quest 8366 is active
  goto "Tanaris" 72.9 45.9 radius=20 optional when quest 8365 is active
  complete 8365 when quest 8365 is active
  > KILL Southsea Freebooter / Southsea Pirate / Southsea Swashbuckler until you have 20 Southsea Pirate Hat
  goto "Tanaris" 73.4 47.1 radius=20 optional when quest 2875 is active
  complete 2875 when quest 2875 is active
  > KILL Andre Firebeard until you have 1 Firebeard's Head
  goto "Tanaris" 72.2 46.8 radius=20 optional when quest 2873 is active
  complete 2873 when quest 2873 is active
  > LOOT 1 Stoley's Shipment from Stolen Cargo

step "OPEN every Pirate's Footlocker from Southsea pirates; check for Ship Schedule and treasure-map fragments from normal quest kills."
  label: book0049
  optional
  complete-with: next
  goto "Tanaris" 72 47 radius=20 optional

step "USE Ship Schedule from the footlocker to start [Ship Schedules]." when quest 2876 is not completed and quest 2876 is not active and item 9250 >= 1
  label: book0053
  goto "Tanaris" 72 47 radius=20 optional
  use 9250
  accept 2876

step "COMBINE the Lower, Middle and Upper Map Fragments to start Cuergo's Gold; carry to the southern coast." when quest 2882 is not completed and quest 2882 is not active
  label: cuergo
  optional
  goto "Tanaris" 72 47 radius=20 optional
  accept 2882

step "TURN IN [WANTED: Andre Firebeard] to Security Chief Bilgewhizzle." when (quest 2875 is active) and quest 2875 is complete
  label: book0050
  goto "Tanaris" 67.1 23.9 radius=20 optional
  turnin 2875

step "ACCEPT [Dunemaul Dues] from Security Chief Bilgewhizzle." when (game is forever and quest 97530 is not active and quest 97530 is not completed and level >= 40) and quest 2875 is completed
  label: dues
  goto "Tanaris" 67.06 23.89 radius=20 optional
  accept 97530
  note: Loot the Dunemaul ogres while working for Andi Lynn.
  note: If the offer is absent after Andre, continue. Bring the bangle back on the next visit.
  note: Chapter 21 has a complete recovery pickup, objective and delivery.

step "TURN IN [Stoley's Shipment] to Stoley." when (quest 2873 is active) and quest 2873 is complete
  label: book0051
  goto "Tanaris" 67.1 24 radius=20 optional
  turnin 2873

step "ACCEPT [Deliver to MacKinley] from Stoley. [carry to \"Sea Wolf\" MacKinley, Booty Bay  -  Chapter 24]" when quest 2874 is not completed and quest 2874 is not active and quest 2873 is completed
  label: book0052
  goto "Tanaris" 67.1 24 radius=20 optional
  accept 2874

step "TURN IN [Ship Schedules] to Security Chief Bilgewhizzle. [IF ACCEPTED]" when quest 2876 is active
  label: book0054
  goto "Tanaris" 67.1 23.9 radius=20 optional
  turnin 2876

step "TURN IN [Southsea Shakedown] to Security Chief Bilgewhizzle." when (quest 8366 is active) and quest 8366 is complete
  label: book0055
  goto "Tanaris" 67.1 23.9 radius=20 optional
  turnin 8366

step "TURN IN [Pirate Hats Ahoy!] to Haughty Modiste." when (quest 8365 is active) and quest 8365 is complete
  label: book0056
  goto "Tanaris" 66.6 22.3 radius=20 optional
  turnin 8365

step "ACCEPT [Screecher Spirits] from Yeh'kinya. [Screecher Spirits  -  carry to Feralas]" when quest 3520 is not completed and quest 3520 is not active
  label: book0039
  goto "Tanaris" 67 22.4 radius=20 optional
  accept 3520

step "Go to the Powderfuse ship at the end of the Steamwheedle pier." when game is forever and (quest 95144 is active or quest 95472 is active) and zone is "Tanaris"
  label: friz_final_pier
  goto "Tanaris" 68.6 23.0 radius=20
  note: Keep your hearthstone set to Gadgetzan.

step "BOAT Board the ship and ride to Powderfuse Port." when game is forever and zone is "Tanaris" and (quest 95144 is active or quest 95472 is active)
  label: friz_final_sail
  requires: friz_final_pier
  enter "Riverglades"
  note: Wait for the ship to dock before leaving it.

step "Leave the ship at Powderfuse Port." when game is forever and (quest 95144 is active or quest 95472 is active) and zone is "Riverglades"
  label: friz_final_land
  goto "Riverglades" 80.6 54.6 radius=20
  note: Walk west along the pier toward Friz.

step "TURN IN [Overseas Delivery] to Friz Frazzlespark." when game is forever and quest 95144 is active and zone is "Riverglades"
  label: f27_return95144_final
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95144

step "TURN IN [Consolation Prize] to Friz Frazzlespark." when game is forever and quest 95472 is active and zone is "Riverglades"
  label: f27_return95472_final
  goto "Riverglades" 77.1 52.9 radius=20 optional
  turnin 95472

step "Return to the Steamwheedle ship at Powderfuse Port." when game is forever and zone is "Riverglades"
  label: friz_final_return
  goto "Riverglades" 80.6 54.6 radius=20
  note: SKIP [I Know a Guy]. Its Booty Bay branch is outside this trip. SKIP [Smuggler's Paradise] if offered here. Its inland circuit belongs to Chapter 16a.

step "BOAT Ride the return ship to Steamwheedle Port." when game is forever and zone is "Riverglades"
  label: friz_final_cross
  requires: friz_final_return
  enter "Tanaris"
  note: Get off at the Tanaris pier. Do not reset your hearthstone.

step "TURN IN [More Wastewander Justice] to Chief Engineer Bilgewhizzle." when (quest 1691 is active) and quest 1691 is complete
  label: book0057
  goto "Tanaris" 52.5 28.5 radius=20 optional
  turnin 1691

step "TURN IN [WANTED: Caliph Scorpidsting] to Chief Engineer Bilgewhizzle." when (quest 2781 is active) and quest 2781 is complete
  label: book0059
  goto "Tanaris" 52.5 28.5 radius=20 optional
  turnin 2781

step "TURN IN [Water Pouch Bounty] to Spigot Operator Luglunket." when (quest 1707 is active) and quest 1707 is complete
  label: book0058
  goto "Tanaris" 52.5 28.4 radius=20 optional
  turnin 1707

step "ACCEPT [The Dunemaul Compound] from Andi Lynn." when level >= 44 and (quest 5863 is not completed and quest 5863 is not active)
  label: book0023
  goto "Tanaris" 52.8 27.4 radius=20 optional
  accept 5863

step "ACCEPT [Thistleshrub Valley] from Tran'rek." when level >= 45 and (quest 3362 is not completed and quest 3362 is not active)
  label: book0024
  goto "Tanaris" 51.6 26.8 radius=20 optional
  accept 3362
  note: SKIP [Troll Temper]: Zul'Farrak dungeon quest at Trenton Lighthammer.

step "ACCEPT [The Thirsty Goblin] from Marin Noggenfogger." when level >= 44 and (quest 2605 is not completed and quest 2605 is not active)
  label: book0025
  goto "Tanaris" 51.8 28.7 radius=20 optional
  accept 2605

step "ACCEPT [Noxious Lair Investigation] from Senior Surveyor Fizzledowser." when quest 82 is not completed and quest 82 is not active and quest 992 is completed
  label: book0061
  goto "Tanaris" 50.2 27.5 radius=20 optional
  accept 82

step "KILL Centipaar Wasp around (33.6, 44.6) until you have 5 Centipaar Insect Parts for [Noxious Lair Investigation]." when level >= 43 and (quest 82 is active)
  label: book0062
  goto "Tanaris" 33.6 44.6 radius=20 optional
  complete 82
  > KILL Centipaar Wasp until you have 5 Centipaar Insect Parts.
  note: Choose level-47 Wasps on the outer edge; avoid the higher-level Stingers and Swarmers.

step "TURN IN [Noxious Lair Investigation] to Alchemist Pestlezugg." when (quest 82 is active) and quest 82 is complete
  label: book0075
  goto "Tanaris" 50.9 27 radius=20 optional
  turnin 82

step "ACCEPT [The Scrimshank Redemption] from Senior Surveyor Fizzledowser." when level >= 44 and (quest 10 is not completed and quest 10 is not active and quest 82 is completed)
  label: book0077
  goto "Tanaris" 50.2 27.5 radius=20 optional
  accept 10

step "ACCEPT [Gahz'ridian] from Marvon Rivetseeker." when level >= 43 and (quest 3161 is not completed and quest 3161 is not active)
  label: book0022
  goto "Tanaris" 52.7 45.9 radius=20 optional
  accept 3161

step "Complete the Dunemaul hunting and collection circuit." when (game is forever and quest 97530 is active and quest 97530 is not complete) or ((quest 5863 is active))
  label: bangle
  > LOOT 1 Brilliantly Polished Bangle from Dunemaul Ogres. when game is forever and quest 97530 is active and quest 97530 is not complete
  goto "Tanaris" 38.8 52.5 radius=20 optional when game is forever and quest 97530 is active and quest 97530 is not complete
  complete 97530 when game is forever and quest 97530 is active and quest 97530 is not complete
  note: Target ordinary level-45 Dunemaul Ogres if under level 44; otherwise use the north-western Enforcers.
  > Kill 10 Brutes, 10 Enforcers. when (quest 5863 is active)
  goto "Tanaris" 40 54.4 radius=20 optional when quest 5863 is active
  complete 5863 objective=1 when quest 5863 is active
  > KILL 10 Dunemaul Brute.
  complete 5863 objective=2 when quest 5863 is active
  > KILL 10 Dunemaul Enforcer.
  goto "Tanaris" 40 54.5 radius=20 optional when quest 5863 is active
  goto "Tanaris" 41.5 57.8 radius=20 optional when quest 5863 is active
  note: Start with the northwestern Enforcers around 38.8, 52.5; Gor'marok is level 49. If the named target is unsafe, defer until your next Tanaris visit.

step "KILL Gor'marok the Ravager if safe; otherwise defer to Chapter 21." when level >= 46 and (quest 5863 is active and quest 5863 is not complete)
  label: cp44_gormarok
  goto "Tanaris" 41.5 57.8 radius=20 optional
  complete 5863 objective=3
  optional

step "LOOT 30 Gahz'ridian Ornament from Gahz'ridian around (45.6, 66.8) for [Gahz'ridian]." when level >= 43 and (quest 3161 is active)
  label: book0067
  goto "Tanaris" 45.6 66.8 radius=20 optional
  complete 3161 objective=1

step "Thistleshrub Valley and nearby quests" when (quest 3362 is active) or (quest 2605 is active)
  label: grouped_book0071
  goto "Tanaris" 29.1 65.5 radius=20 optional when level >= 45 and quest 3362 is active
  complete 3362 objective=1 when level >= 45 and quest 3362 is active
  > KILL 8 Gnarled Thistleshrub.
  complete 3362 objective=2 when level >= 45 and quest 3362 is active
  > KILL 8 Thistleshrub Rootshaper.
  goto "Tanaris" 29.5 65.4 radius=20 optional when level >= 45 and quest 3362 is active
  goto "Tanaris" 27.58 67.86 radius=20 optional when level >= 44 and quest 2605 is active
  complete 2605 when level >= 44 and quest 2605 is active
  > KILL Thistleshrub Dew Collector until you have 1 Laden Dew Gland.
  note: Stay at the northern edge for the lower-level Dew Collectors; avoid the level-49/50 Rootshapers if only carrying the goblin quest.

step "SEARCH Land's End Beach for the mast indicated by the treasure map; activate it, defeat spawned pirates if safe and loot the treasure. Defer if blocked or unsafe." when quest 2882 is active
  label: cuergoComplete
  goto "Tanaris" 55 94 radius=20 optional
  optional
  turnin 2882

step "LOOT 1 Scrimshank's Surveying Gear from Scrimshank's Surveying Gear around (56.0, 71.2) for [The Scrimshank Redemption]." when level >= 44 and (quest 10 is active)
  label: book0082
  goto "Tanaris" 56 71.2 radius=20 optional
  complete 10
  > LOOT 1 Scrimshank's Surveying Gear.
  note: Gear is just inside the Centipaar hive mouth; approach carefully and avoid the deeper level-49/50 patrols.

step "Check bags for a naturally dropped OOX-17/TN Distress Beacon; do not farm indefinitely." when quest 351 is not completed and quest 351 is not active and item 8623 < 1
  label: book0063
  optional

step "ACCEPT [Find OOX-17/TN!] by right-clicking OOX-17/TN Distress Beacon in your bags. [WHEN THE BEACON DROPS]" when level >= 43 and quest 351 is not completed and quest 351 is not active and item 8623 >= 1
  label: book0064
  use 8623
  accept 351

step "TURN IN [Find OOX-17/TN!] to Homing Robot OOX-17/TN." when quest 351 is active
  label: book0065
  goto "Tanaris" 60.2 64.7 radius=20 optional
  turnin 351
  note: SKIP [Rescue OOX-17/TN!]: long ambush escort.

step "TURN IN [Gahz'ridian] to Marvon Rivetseeker." when (quest 3161 is active) and quest 3161 is complete
  label: book0078
  goto "Tanaris" 52.7 45.9 radius=20 optional
  turnin 3161

step "ACCEPT [The Stone Circle] from Marvon Rivetseeker if offered; retrieve it at his Ratchet workshop in Chapter 22." when level >= 46 and (quest 3380 is completed or quest 3445 is completed) and quest 3444 is not active and quest 3444 is not completed
  label: cp67_stone_accept
  goto "Tanaris" 52.7 45.9 radius=20 optional
  optional
  accept 3444

step "Hearth to Gadgetzan or ride north to the inn."
  label: book0074
  hearth

step "KEEP an eye out for Hippogryph Eggs in Feralas. Bring one to the Egg-O-Matic in Gadgetzan on the next visit."
  label: 1252.a
  goto "Tanaris" 52.4 27 radius=20

step "TURN IN [The Dunemaul Compound] to Andi Lynn." when (quest 5863 is active) and quest 5863 is complete
  label: book0079
  goto "Tanaris" 52.8 27.4 radius=20 optional
  turnin 5863

step "TURN IN [Thistleshrub Valley] to Tran'rek." when (quest 3362 is active) and quest 3362 is complete
  label: book0080
  goto "Tanaris" 51.6 26.8 radius=20 optional
  turnin 3362

step "TURN IN [The Thirsty Goblin] to Marin Noggenfogger. [IF COMPLETED]" when quest 2605 is active and quest 2605 is complete
  label: book0081
  goto "Tanaris" 51.8 28.7 radius=20 optional
  turnin 2605

step "ACCEPT [In Good Taste] from Marin Noggenfogger" when quest 2605 is completed and quest 2606 is not completed and quest 2606 is not active
  label: tasteAccept
  goto "Tanaris" 51.8 28.7 radius=20 optional
  accept 2606

step "TURN IN [In Good Taste] to Sprinkle" when quest 2606 is active
  label: tasteTurn
  goto "Tanaris" 51.1 26.9 radius=20 optional
  turnin 2606

step "ACCEPT Sprinkle's Secret Ingredient; collect Violet Tragan in the Hinterlands during Chapter 20." when quest 2606 is completed and quest 2641 is not completed and quest 2641 is not active
  label: sprinkleAccept
  goto "Tanaris" 51.1 26.9 radius=20 optional
  accept 2641

step "TURN IN [The Scrimshank Redemption] to Senior Surveyor Fizzledowser." when (quest 10 is active) and quest 10 is complete
  label: book0083
  goto "Tanaris" 50.2 27.5 radius=20 optional
  turnin 10

step "ACCEPT [Insect Part Analysis] from Senior Surveyor Fizzledowser." when quest 110 is not completed and quest 110 is not active and quest 10 is completed
  label: book0084
  goto "Tanaris" 50.2 27.5 radius=20 optional
  accept 110

step "TURN IN [Insect Part Analysis] to Alchemist Pestlezugg." when quest 110 is active
  label: book0085
  goto "Tanaris" 50.9 27 radius=20 optional
  turnin 110

step "ACCEPT [Insect Part Analysis] from Alchemist Pestlezugg." when quest 113 is not completed and quest 113 is not active and quest 110 is completed
  label: book0086
  goto "Tanaris" 50.9 27 radius=20 optional
  accept 113

step "TURN IN [Insect Part Analysis] to Senior Surveyor Fizzledowser." when quest 113 is active
  label: book0087
  goto "Tanaris" 50.2 27.5 radius=20 optional
  turnin 113

step "ACCEPT [Rise of the Silithid] from Senior Surveyor Fizzledowser. [carry to Zilzibin Drumlore, Orgrimmar]" when quest 32 is not completed and quest 32 is not active and quest 113 is completed
  label: book0088
  goto "Tanaris" 50.2 27.5 radius=20 optional
  accept 32
]])
