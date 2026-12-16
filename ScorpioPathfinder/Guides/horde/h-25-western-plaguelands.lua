ScorpioPathfinder.LoadBundled([[
format 2
names
  item 12722 "Good Luck Other-Half-Charm"
  item 12807 "Scourge Banner"
  item 12814 "Flame in a Bottle"
  item 12738 "Dalson Outhouse Key"
  item 12739 "Dalson Cabinet Key"
  item 12236 "Pure Un'Goro Sample"
  item 12234 "Corrupted Felwood Sample"
  quest 4642 "Melding of Influences"
  quest 4294 "... and a Batch of Ooze"
  quest 4293 "A Sample of Slime..."
  quest 3570 "Seeping Corruption"
  quest 3569 "Seeping Corruption"
  quest 3568 "Seeping Corruption"
  quest 5961 "The Champion of the Banshee Queen"
  zone 1420 "Tirisfal Glades"
  zone 1422 "Western Plaguelands"
  zone 1423 "Eastern Plaguelands"
  zone 1458 "Undercity"
  quest 838 "Scholomance"
  quest 864 "Return to Apothecary Zinge"
  quest 964 "Skeletal Fragments"
  quest 4971 "A Matter of Time"
  quest 4972 "Counting Out Time"
  quest 4984 "The Wildlife Suffers Too"
  quest 4985 "The Wildlife Suffers Too"
  quest 4987 "Glyphed Oaken Branch"
  quest 5021 "Better Late Than Never"
  quest 5023 "Better Late Than Never"
  quest 5049 "The Jeremiah Blues"
  quest 5050 "Good Luck Charm"
  quest 5051 "Two Halves Become One"
  quest 5058 "Mrs. Dalson's Diary"
  quest 5059 "Locked Away"
  quest 5060 "Locked Away"
  quest 5093 "A Call to Arms: The Plaguelands!"
  quest 5094 "A Call to Arms: The Plaguelands!"
  quest 5095 "A Call to Arms: The Plaguelands!"
  quest 5096 "Scarlet Diversions"
  quest 5098 "All Along the Watchtowers"
  quest 5142 "Little Pamela"
  quest 5152 "Auntie Marlene"
  quest 5153 "A Strange Historian"
  quest 5154 "The Annals of Darrowshire"
  quest 5210 "Brother Carlin"
  quest 5228 "The Scourge Cauldrons"
  quest 5229 "Target: Felstone Field"
  quest 5230 "Return to the Bulwark"
  quest 5231 "Target: Dalson's Tears"
  quest 5232 "Return to the Bulwark"
  quest 5233 "Target: Writhing Haunt"
  quest 5234 "Return to the Bulwark"
  quest 5235 "Target: Gahrron's Withering"
  quest 5236 "Return to the Bulwark"
  quest 5238 "Mission Accomplished!"
  quest 5405 "Argent Dawn Commission"
  quest 5514 "Mold Rhymes With..."
  quest 5901 "A Plague Upon Thee"
  quest 5902 "A Plague Upon Thee"
  quest 6004 "Unfinished Business"
  quest 6023 "Unfinished Business"
  quest 6025 "Unfinished Business"
  quest 6029 "The Everlook Report"
  quest 6390 "A Plague Upon Thee"
  quest 97319 "A Cousin Abroad"
  item 12900 "Annals of Darrowshire"

  item 12885 "Pamela's Doll"
  item 12886 "Pamela's Doll's Head"
  item 12887 "Pamela's Doll's Left Side"
  item 12888 "Pamela's Doll's Right Side"
  quest 5149 "Pamela's Doll"
  quest 5241 "Uncle Carlin"
  quest 5542 "Demon Dogs"
  quest 5543 "Blood Tinged Skies"
  quest 5544 "Carrion Grubbage"
  quest 5601 "Sister Pamela"

guide h-25-western-plaguelands
title: Chapter 25: Western Plaguelands (55-58)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 55-58
version: 16
next: h-26-eastern-plaguelands

step "If not already in Undercity, FLY there from your current Horde flight path. Chapter 24 ends at Stonard or Booty Bay."
  label: book0001
  goto "Undercity" 63.3 48.5 radius=20

step "TURN IN [Return to Apothecary Zinge] to Apothecary Zinge." when quest 864 is active
  label: book0002
  goto "Undercity" 50.1 68 radius=20 optional
  turnin 864

step "Use the Testing Equipment beside Chemist Fuely to obtain 5 Corrupted Felwood Samples." when quest 4293 is active and quest 4293 is not complete and item 12230 >= 1
  label: cp71_felwood_test
  goto "Undercity" 47.85 73.48 radius=20 optional
  optional
  collect 12234 count=5 for=4293
  note: Test raw Felwood samples until five corrupted samples are obtained. If raw samples run out first, skip this step and carry the quest for later recovery; do not abandon normal leveling.

step "TURN IN [A Sample of Slime...] to Chemist Fuely." when quest 4293 is active and quest 4293 is complete
  label: cp71_felwood_turn
  goto "Undercity" 47.85 73.48 radius=20 optional
  turnin 4293

step "Use the Testing Equipment beside Chemist Fuely to obtain 5 Pure Un'Goro Samples." when quest 4294 is active and quest 4294 is not complete and item 12235 >= 1
  label: cp71_ungoro_test
  goto "Undercity" 47.85 73.48 radius=20 optional
  optional
  collect 12236 count=5 for=4294
  note: Test raw Un'Goro samples until five pure samples are obtained. If raw samples run out first, skip this step and carry the quest for later recovery; do not abandon normal leveling.

step "TURN IN [... and a Batch of Ooze] to Chemist Fuely." when quest 4294 is active and quest 4294 is complete
  label: cp71_ungoro_turn
  goto "Undercity" 47.85 73.48 radius=20 optional
  turnin 4294

step "ACCEPT [Melding of Influences] from Chemist Fuely; take the Encased Corrupt Ooze for the later Un'Goro crossing." when level >= 48 and quest 4293 is completed and quest 4294 is completed and quest 4642 is not active and quest 4642 is not completed
  label: cp36_melding_accept
  goto "Undercity" 47.45 73.35 radius=20 optional
  accept 4642

step "TURN IN [Seeping Corruption] to Chemist Cuely in the Apothecarium." when quest 3568 is active and quest 3568 is complete
  label: cp69_seeping_turnin
  turnin 3568

step "ACCEPT [Seeping Corruption] from Chemist Cuely." when quest 3568 is completed and quest 3569 is not active and quest 3569 is not completed
  label: cp69_elixir_accept
  accept 3569

step "TURN IN [Seeping Corruption] to Thersa Windsong beside Chemist Cuely." when quest 3569 is active and quest 3569 is complete
  label: cp69_elixir_turnin
  turnin 3569

step "ACCEPT [Seeping Corruption] from Chemist Cuely if offered." when quest 3569 is completed and quest 3570 is not active and quest 3570 is not completed
  label: cp69_last_accept
  optional
  accept 3570

step "TURN IN [Seeping Corruption] to Chemist Cuely." when quest 3570 is active and quest 3570 is complete
  label: cp69_last_turnin
  turnin 3570
  note: Optional cloth reputation donations are available from Ralston Farnsley; not required for progression.

step "ACCEPT [A Call to Arms: The Plaguelands!] from Harbinger Balthazad, patrolling the inner canal/Auction House ring; only if no other Call to Arms is carried or completed." when quest 5093 is not active and quest 5095 is not active and quest 5093 is not completed and quest 5095 is not completed and quest 5096 is not completed and quest 5094 is not completed and quest 5094 is not active
  label: callAccept
  goto "Undercity" 64 44 radius=20 optional
  accept 5094

step "SET HEARTH in Undercity if convenient for the upcoming Janice parcel return."
  label: hearthUC
  goto "Undercity" 67.7 38.6 radius=20
  optional
  hearth set="Undercity"

step "ACCEPT [The Champion of the Banshee Queen] from Lady Sylvanas Windrunner if offered." when zone is "Undercity" and quest 5961 is not active and quest 5961 is not completed
  label: cp61_5961_accept
  optional
  note: Visit Lady Sylvanas in the Royal Quarter before leaving Undercity. Carry the quest to Nathanos in Chapter 26. If not offered, skip.
  accept 5961

step "Ride east along the Tirisfal road to the Bulwark."
  label: book0005
  goto "Tirisfal Glades" 83.1 68.9 radius=20

step "TURN IN [A Call to Arms: The Plaguelands!] to High Executor Derrington." when quest 5093 is active
  label: callTurn5093
  goto "Tirisfal Glades" 83.1 68.9 radius=20 optional
  turnin 5093

step "TURN IN [A Call to Arms: The Plaguelands!] to High Executor Derrington." when quest 5094 is active
  label: callTurn5094
  goto "Tirisfal Glades" 83.1 68.9 radius=20 optional
  turnin 5094

step "TURN IN [A Call to Arms: The Plaguelands!] to High Executor Derrington." when quest 5095 is active
  label: callTurn5095
  goto "Tirisfal Glades" 83.1 68.9 radius=20 optional
  turnin 5095

step "ACCEPT [Scarlet Diversions] from High Executor Derrington." when quest 5096 is not completed and quest 5096 is not active and (quest 5093 is completed or quest 5094 is completed or quest 5095 is completed) and level >= 50
  label: book0006
  goto "Tirisfal Glades" 83.1 68.9 radius=20 optional
  accept 5096

step "Take Flame in a Bottle from the nearby box beside Derrington. Confirm that you have the Scourge Banner too." when quest 5096 is active and quest 5096 is not complete and item 12814 < 1
  label: flameBottle
  goto "Tirisfal Glades" 83.1 69.1 radius=20
  collect 12814 count=1

step "ACCEPT [A Plague Upon Thee] from Mickey Levine; take the Empty Termite Jar and carry it until the Plaguewood collection." when quest 5901 is not completed and quest 5901 is not active
  label: book0007
  goto "Tirisfal Glades" 83.3 72.3 radius=20 optional
  accept 5901

step "TURN IN [The Everlook Report] to Argent Officer Garush." when quest 6029 is active
  label: book0010
  goto "Tirisfal Glades" 83.2 68.5 radius=20 optional
  turnin 6029

step "ACCEPT [Argent Dawn Commission] from Argent Officer Garush, if offered." when quest 5405 is not completed and quest 5405 is not active
  label: commissionAccept
  goto "Tirisfal Glades" 83.2 68.5 radius=20 optional
  accept 5405

step "TURN IN [Argent Dawn Commission] to Argent Officer Garush." when quest 5405 is active
  label: commissionTurn
  goto "Tirisfal Glades" 83.2 68.5 radius=20 optional
  turnin 5405

step "EQUIP the Argent Dawn Commission to collect Scourgestones during all undead kills. If not offered as a quest, ask Garush for the trinket."
  label: commissionEquip
  goto "Tirisfal Glades" 83.2 68.5 radius=20 optional

step "ACCEPT [A Cousin Abroad] from Argent Officer Garush; carry this Mount Hyjal breadcrumb for that zone rather than detouring now." when game is forever and level >= 55 and quest 97319 is not completed and quest 97319 is not active
  label: cousinAccept
  goto "Tirisfal Glades" 83.2 68.5 radius=20 optional
  accept 97319

step "ACCEPT [Better Late Than Never] from Janice Felstone upstairs in the farmhouse." when quest 5021 is not completed and quest 5021 is not active
  label: book0016
  goto "Western Plaguelands" 38.4 54.1 radius=20 optional
  accept 5021

step "TURN IN [Better Late Than Never] to Janice's Parcel downstairs in the nearby building." when quest 5021 is active
  label: book0017
  goto "Western Plaguelands" 38.7 55.2 radius=20 optional
  turnin 5021

step "ACCEPT [Better Late Than Never] from Janice's Parcel; carry to Undercity." when quest 5021 is completed and quest 5023 is not completed and quest 5023 is not active
  label: book0018
  goto "Western Plaguelands" 38.7 55.2 radius=20 optional
  accept 5023

step "USE Flame in a Bottle to burn the Scarlet command tent." when quest 5096 is active and quest 5096 is not complete and item 12814 >= 1
  label: cp97_scarlet_burn
  goto "Western Plaguelands" 40.7 51.9 radius=20 optional
  use 12814
  note: Burn the tent, then press Next if the step does not advance automatically. Clear only necessary Scarlet mobs.

step "USE the Scourge Banner at the burning Scarlet command tent." when quest 5096 is active and quest 5096 is not complete
  label: book0011
  goto "Western Plaguelands" 40.7 51.9 radius=20 optional
  use 12807
  complete 5096

step "TURN IN [Scarlet Diversions] to High Executor Derrington." when quest 5096 is active and quest 5096 is complete
  label: book0012
  goto "Tirisfal Glades" 83.1 68.9 radius=20 optional
  turnin 5096

step "ACCEPT [The Scourge Cauldrons] from High Executor Derrington." when quest 5096 is completed and quest 5228 is not completed and quest 5228 is not active
  label: book0013
  goto "Tirisfal Glades" 83.1 68.9 radius=20 optional
  accept 5228
  note: SKIP [All Along the Watchtowers]: elite tower guards; manually accept only if safely soloable.

step "TURN IN [The Scourge Cauldrons] to Shadow Priestess Vandis." when quest 5228 is active
  label: book0014
  goto "Tirisfal Glades" 83 71.9 radius=20 optional
  turnin 5228

step "ACCEPT [Target: Felstone Field] from Shadow Priestess Vandis." when quest 5228 is completed and quest 5229 is not completed and quest 5229 is not active
  label: book0015
  goto "Tirisfal Glades" 83 71.9 radius=20 optional
  accept 5229

step "HEARTH or ride to Undercity now to complete the parcel chain before the Felstone cauldron loop." when quest 5023 is active
  label: janiceReturnCity
  goto "Undercity" 69 43 radius=20 optional
  enter "Undercity"

step "TURN IN [Better Late Than Never] to Royal Overseer Bauhaus." when quest 5023 is active
  label: parcelTurn
  goto "Undercity" 69 43 radius=20 optional
  turnin 5023

step "ACCEPT [The Jeremiah Blues] from Royal Overseer Bauhaus." when quest 5023 is completed and quest 5049 is not completed and quest 5049 is not active
  label: jeremiahAccept
  goto "Undercity" 69 43 radius=20 optional
  accept 5049

step "TURN IN [The Jeremiah Blues] to Jeremiah Payson below the bank walkway." when quest 5049 is active
  label: jeremiahTurn
  goto "Undercity" 67.6 44.2 radius=20 optional
  turnin 5049

step "ACCEPT [Good Luck Charm] from Jeremiah Payson." when quest 5049 is completed and quest 5050 is not completed and quest 5050 is not active
  label: charmAccept
  goto "Undercity" 67.6 44.2 radius=20 optional
  accept 5050

step "Ride back through the Bulwark to Felstone Field with the half-charm and the first cauldron quest." when quest 5050 is active
  label: janiceReturnField
  goto "Western Plaguelands" 38.4 54.1 radius=20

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

step "KILL Cauldron Lord Bilemaw, loot the Felstone Field Cauldron Key, then interact with the Scourge Cauldron with your provided empty bottle." when quest 5229 is active
  label: book0019
  goto "Western Plaguelands" 37.2 56.8 radius=20 optional
  collect 13194 count=1 for=5229

step "TURN IN [Target: Felstone Field] to Scourge Cauldron." when quest 5229 is active
  label: book0020
  goto "Western Plaguelands" 37.2 56.8 radius=20 optional
  turnin 5229

step "ACCEPT [Return to the Bulwark] from Scourge Cauldron; take the filled sample." when quest 5229 is completed and quest 5230 is not completed and quest 5230 is not active
  label: book0021
  goto "Western Plaguelands" 37.2 56.8 radius=20 optional
  accept 5230

step "ACCEPT [A Matter of Time] from Chromie in the ruined inn." when game is classic and (quest 4971 is not completed and quest 4971 is not active)
  label: book0038
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  accept 4971

step "Use the Beacon Torch beside the doorway of tower 1, staying outside the elite guard's aggro range. Skip if unsafe." when (quest 5098 is active) and quest 5098 is not complete
  label: tower1
  goto "Western Plaguelands" 40 71.6 radius=20 optional
  optional
  use 12815
  complete 5098 objective=1

step "Use the Beacon Torch beside the doorway of tower 2, staying outside the elite guard's aggro range. Skip if unsafe." when (quest 5098 is active) and quest 5098 is not complete
  label: tower2
  goto "Western Plaguelands" 42.3 66.2 radius=20 optional
  optional
  use 12815
  complete 5098 objective=2

step "Use the Beacon Torch beside the doorway of tower 3, staying outside the elite guard's aggro range. Skip if unsafe." when (quest 5098 is active) and quest 5098 is not complete
  label: tower3
  goto "Western Plaguelands" 44.3 63.3 radius=20 optional
  optional
  use 12815
  complete 5098 objective=3

step "Use the Beacon Torch beside the doorway of tower 4, staying outside the elite guard's aggro range. Skip if unsafe." when (quest 5098 is active) and quest 5098 is not complete
  label: tower4
  goto "Western Plaguelands" 46.6 71 radius=20 optional
  optional
  use 12815
  complete 5098 objective=4

step "USE the Temporal Displacer by the grain silos to summon Temporal Parasites. Kill 15; repeat the summon at other silos as needed." when game is classic and (quest 4971 is active)
  label: book0039
  goto "Western Plaguelands" 44 63 radius=20 optional
  use 12627
  complete 4971 objective="Temporal Parasite" when quest 4971 is active

step "TURN IN [A Matter of Time] to Chromie." when game is classic and ((quest 4971 is active) and quest 4971 is complete)
  label: book0040
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  turnin 4971

step "ACCEPT [Counting Out Time] from Chromie." when game is classic and (quest 4971 is completed and quest 4972 is not completed and quest 4972 is not active)
  label: book0041
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  accept 4972

step "LOOT 5 Andorhal Watches from the Small Lockboxes in the ruined houses; avoid elite patrols." when game is classic and (quest 4972 is active)
  label: book0042
  goto "Western Plaguelands" 43 70.1 radius=20 optional
  complete 4972 when quest 4972 is active

step "TURN IN [Counting Out Time] to Chromie." when game is classic and ((quest 4972 is active) and quest 4972 is complete)
  label: book0043
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  turnin 4972

step "TURN IN [Return to the Bulwark] to Shadow Priestess Vandis." when quest 5230 is active
  label: book0031
  goto "Tirisfal Glades" 83 71.9 radius=20 optional
  turnin 5230

step "ACCEPT [Target: Dalson's Tears] from Shadow Priestess Vandis." when quest 5230 is completed and quest 5231 is not completed and quest 5231 is not active
  label: book0032
  goto "Tirisfal Glades" 83 71.9 radius=20 optional
  accept 5231

step "TURN IN [All Along the Watchtowers] to High Executor Derrington, if all four towers marked." when (quest 5098 is active) and quest 5098 is complete
  label: watchTurn
  goto "Tirisfal Glades" 83.1 68.9 radius=20 optional
  optional
  turnin 5098

step "ACCEPT [Scholomance] from High Executor Derrington." when quest 5098 is completed and quest 838 is not completed and quest 838 is not active
  label: scholoAccept
  goto "Tirisfal Glades" 83.1 68.9 radius=20 optional
  accept 838

step "TURN IN [Scholomance] to Apothecary Dithers." when quest 838 is active
  label: scholoTurn
  goto "Tirisfal Glades" 83.3 69.2 radius=20 optional
  turnin 838

step "ACCEPT [Skeletal Fragments] from Apothecary Dithers if offered after Watchtowers; collect 15 Skeletal Fragments on remaining undead circuits." when quest 838 is completed and quest 964 is not completed and quest 964 is not active
  label: skeletalAccept
  goto "Tirisfal Glades" 83.3 69.2 radius=20 optional
  accept 964

step "KILL the Cauldron Lord at Dalson's Tears (Malvinious), loot the Dalson's Tears Cauldron Key, then open the cauldron with the provided empty bottle." when quest 5231 is active
  label: book0044
  goto "Western Plaguelands" 46.2 51.9 radius=20 optional
  collect 13195 count=1 for=5231

step "TURN IN [Target: Dalson's Tears] to Scourge Cauldron." when quest 5231 is active
  label: book0045
  goto "Western Plaguelands" 46.2 51.9 radius=20 optional
  turnin 5231

step "ACCEPT [Return to the Bulwark] from Scourge Cauldron; take the filled sample." when quest 5231 is completed and quest 5232 is not completed and quest 5232 is not active
  label: book0046
  goto "Western Plaguelands" 46.2 51.9 radius=20 optional
  accept 5232

step "ACCEPT [Mrs. Dalson's Diary] from Mrs. Dalson's Diary inside the farmhouse." when quest 5058 is not completed and quest 5058 is not active
  label: book0022
  goto "Western Plaguelands" 47.8 50.7 radius=20 optional
  accept 5058

step "TURN IN [Mrs. Dalson's Diary] to Mrs. Dalson's Diary." when quest 5058 is active
  label: book0023
  goto "Western Plaguelands" 47.8 50.7 radius=20 optional
  turnin 5058

step "After reading the diary, kill Wandering Skeletons near the outhouse for the Dalson Outhouse Key." when quest 5058 is completed and quest 5059 is not completed and quest 5059 is not active and item 12738 < 1
  label: book0025
  goto "Western Plaguelands" 47.7 49.9 radius=20
  collect 12738 count=1

step "ACCEPT [Locked Away] from the locked Outhouse using the looted key." when quest 5058 is completed and quest 5059 is not completed and quest 5059 is not active and item 12738 >= 1
  label: book0024
  goto "Western Plaguelands" 48.1 49.7 radius=20 optional
  accept 5059

step "TURN IN [Locked Away] to the Outhouse; opening it releases Farmer Dalson." when quest 5059 is active
  label: book0026
  goto "Western Plaguelands" 48.1 49.7 radius=20 optional
  turnin 5059

step "KILL the spawned Farmer Dalson and loot the Dalson Cabinet Key. Clear nearby enemies before opening the outhouse so the fight is safe." when quest 5059 is completed and quest 5060 is not completed and item 12739 < 1 and quest 5060 is not active
  label: farmerDrop
  goto "Western Plaguelands" 48.1 49.7 radius=20 optional
  collect 12739 count=1

step "ACCEPT [Locked Away] from the Locked Cabinet inside the farmhouse." when quest 5059 is completed and quest 5060 is not completed and quest 5060 is not active and item 12739 >= 1
  label: book0027
  goto "Western Plaguelands" 47.4 49.7 radius=20 optional when game is forever
  goto "Western Plaguelands" 47.4 49.6 radius=20 optional when game is classic
  accept 5060

step "TURN IN [Locked Away] to the Locked Cabinet using the Cabinet Key." when quest 5060 is active
  label: book0028
  goto "Western Plaguelands" 47.4 49.7 radius=20 optional when game is forever
  goto "Western Plaguelands" 47.4 49.6 radius=20 optional when game is classic
  turnin 5060

step "ACCEPT [The Wildlife Suffers Too] from Mulgris Deepriver." when quest 4984 is not completed and quest 4984 is not active
  label: book0029
  goto "Western Plaguelands" 53.7 64.7 radius=20 optional
  accept 4984

step "ACCEPT [Little Pamela] from Marlene Redpath; carry to Pamela in Darrowshire for Chapter 26 if offered; Sister Pamela is an alternate breadcrumb." when quest 5142 is not completed and quest 5142 is not active and quest 5601 is not active and quest 5601 is not completed
  label: book0074
  goto "Western Plaguelands" 49.2 78.6 radius=20 optional
  accept 5142

step "SKIP [A Strange Historian] on the solo route. Elite-tagged Andorhal trip." when quest 5152 is completed and quest 5153 is not completed and quest 5153 is not active
  label: book0033
  goto "Western Plaguelands" 49.2 78.6 radius=20 optional
  note: Accept manually only if you choose this detour.

step "LOOT Joseph Redpath's wedding ring from his monument in the graveyard just east of Marlene's house." when quest 5153 is active
  label: redpathRing
  goto "Western Plaguelands" 49.7 76.8 radius=20 optional
  complete 5153 when quest 5153 is active

step "TURN IN [A Strange Historian] to Chromie." when (quest 5153 is active) and quest 5153 is complete
  label: book0034
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  turnin 5153

step "ACCEPT [The Annals of Darrowshire] from Chromie." when quest 5153 is completed and quest 5154 is not completed and quest 5154 is not active
  label: book0035
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  accept 5154

step "Inspect Musty Tomes inside the Andorhal town hall at 43,69; obtain the real Annals of Darrowshire. Wrong books can summon hostile guardians, so be cautious." when (quest 5154 is active) and quest 5154 is active and quest 5154 is not complete
  label: book0036
  goto "Western Plaguelands" 43 69 radius=20 optional
  collect 12900 count=1 for=5154
  complete 5154

step "TURN IN [The Annals of Darrowshire] to Chromie." when (quest 5154 is active) and quest 5154 is complete
  label: book0037
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  turnin 5154

step "ACCEPT [Brother Carlin] from Chromie; carry to Carlin Redpath at Light's Hope Chapel." when quest 5154 is completed and quest 5210 is not completed and quest 5210 is not active
  label: carlinAccept
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  accept 5210

step "If Auntie Marlene has not yet been unlocked, leave the A Strange Historian and Annals stages for Chapter 26 after visiting Pamela. Do not force a return before the prerequisite." when quest 5152 is not completed
  label: pamelaDeferred
  goto "Western Plaguelands" 49.2 78.6 radius=20

step "The Wildlife Suffers Too and nearby quests" when (quest 4984 is active) or (quest 964 is active)
  label: grouped_book0030
  goto "Western Plaguelands" 46.6 43.8 radius=20 optional when quest 4984 is active
  complete 4984 when quest 4984 is active
  > KILL 8 Diseased Wolves north of the Writhing Haunt and along the northbound road. Clear spiders if wolves are scarce
  goto "Western Plaguelands" 46.2 51.9 radius=20 optional when quest 964 is active
  complete 964 when quest 964 is active
  > Collect 15 Skeletal Fragments from skeletons at Dalson's Tears and Andorhal while questing. Check the log before returning

step "TURN IN [Return to the Bulwark] to Shadow Priestess Vandis." when quest 5232 is active
  label: book0052
  goto "Tirisfal Glades" 83 71.9 radius=20 optional
  turnin 5232

step "ACCEPT [Target: Writhing Haunt] from Shadow Priestess Vandis." when quest 5232 is completed and quest 5233 is not completed and quest 5233 is not active
  label: book0053
  goto "Tirisfal Glades" 83 71.9 radius=20 optional
  accept 5233

step "TURN IN [Skeletal Fragments] to Apothecary Dithers." when (quest 964 is active) and quest 964 is complete
  label: skeletalTurn
  goto "Tirisfal Glades" 83.3 69.2 radius=20 optional
  turnin 964
  note: SKIP [Mold Rhymes With...]: Scholomance key chain and 15 gold cost.

step "TURN IN [The Wildlife Suffers Too] to Mulgris Deepriver." when (quest 4984 is active) and quest 4984 is complete
  label: book0047
  goto "Western Plaguelands" 53.7 64.7 radius=20 optional
  turnin 4984

step "ACCEPT [The Wildlife Suffers Too] from Mulgris Deepriver." when quest 4984 is completed and quest 4985 is not completed and quest 4985 is not active
  label: book0048
  goto "Western Plaguelands" 53.7 64.7 radius=20 optional
  accept 4985

step "KILL Cauldron Lord Razarch, loot the Writhing Haunt Cauldron Key, then interact with the cauldron with your empty bottle." when quest 5233 is active
  label: book0054
  goto "Western Plaguelands" 53 65.6 radius=20 optional
  collect 13197 count=1 for=5233

step "TURN IN [Target: Writhing Haunt] to Scourge Cauldron." when quest 5233 is active
  label: book0055
  goto "Western Plaguelands" 53 65.6 radius=20 optional
  turnin 5233

step "ACCEPT [Return to the Bulwark] from Scourge Cauldron; take filled sample." when quest 5233 is completed and quest 5234 is not completed and quest 5234 is not active
  label: book0056
  goto "Western Plaguelands" 53 65.6 radius=20 optional
  accept 5234

step "KILL 8 Diseased Grizzlies along the woods northeast of Writhing Haunt." when quest 4985 is active
  label: book0049
  goto "Western Plaguelands" 57.4 56.3 radius=20 optional
  complete 4985
  > KILL 8 Diseased Grizzlies along the woods northeast of Writhing Haunt

step "TURN IN [The Wildlife Suffers Too] to Mulgris Deepriver." when (quest 4985 is active) and quest 4985 is complete
  label: book0050
  goto "Western Plaguelands" 53.7 64.7 radius=20 optional
  turnin 4985

step "ACCEPT [Glyphed Oaken Branch] from Mulgris Deepriver; carry to Nara Wildmane in Thunder Bluff for Chapter 27." when quest 4985 is completed and quest 4987 is not completed and quest 4987 is not active
  label: book0051
  goto "Western Plaguelands" 53.7 64.7 radius=20 optional
  accept 4987

step "TURN IN [Return to the Bulwark] to Shadow Priestess Vandis." when quest 5234 is active
  label: book0057
  goto "Tirisfal Glades" 83 71.9 radius=20 optional
  turnin 5234

step "ACCEPT [Target: Gahrron's Withering] from Shadow Priestess Vandis." when quest 5234 is completed and quest 5235 is not completed and quest 5235 is not active
  label: book0058
  goto "Tirisfal Glades" 83 71.9 radius=20 optional
  accept 5235

step "KILL Cauldron Lord Soulwrath, loot the Gahrron's Withering Cauldron Key, then interact with the cauldron with the provided bottle." when game is classic and (quest 5235 is active)
  label: book0059
  goto "Western Plaguelands" 62.5 58.5 radius=20 optional
  collect 13196 count=1 for=5235

step "TURN IN [Target: Gahrron's Withering] to Scourge Cauldron." when game is classic and (quest 5235 is active)
  label: book0060
  goto "Western Plaguelands" 62.5 58.5 radius=20 optional
  turnin 5235

step "ACCEPT [Return to the Bulwark] from Scourge Cauldron; take filled sample." when game is classic and (quest 5235 is completed and quest 5236 is not completed and quest 5236 is not active)
  label: book0061
  goto "Western Plaguelands" 62.5 58.5 radius=20 optional
  accept 5236

step "Ride into Eastern Plaguelands and reach the eastern side of Terrordale. USE the Empty Termite Jar on termite mounds until you have 100 Plagueland Termites. Avoid elite patrols and the ziggurats." when quest 5901 is active and quest 5901 is not complete
  label: termiteCollect
  goto "Eastern Plaguelands" 21.0 30.36 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 34 34 radius=20 optional when game is classic
  use 15042
  collect 15043 count=100 for=5901

step "TURN IN [Return to the Bulwark] to Shadow Priestess Vandis." when game is classic and (quest 5236 is active)
  label: book0075
  goto "Tirisfal Glades" 83 71.9 radius=20 optional
  turnin 5236

step "ACCEPT [Mission Accomplished!] from High Executor Derrington." when game is classic and (quest 5236 is completed and quest 5238 is not completed and quest 5238 is not active)
  label: book0077
  goto "Tirisfal Glades" 83.1 68.9 radius=20 optional
  accept 5238

step "TURN IN [Mission Accomplished!] to High Executor Derrington." when game is classic and (quest 5238 is active)
  label: book0078
  goto "Tirisfal Glades" 83.1 68.9 radius=20 optional
  turnin 5238

step "TURN IN [A Plague Upon Thee] to Mickey Levine with 100 Plagueland Termites." when quest 5901 is active and quest 5901 is complete
  label: book0008
  goto "Tirisfal Glades" 83.3 72.3 radius=20 optional
  turnin 5901


step "ACCEPT [A Plague Upon Thee] from Mickey Levine; take Barrel of Plagueland Termites." when quest 5901 is completed and quest 5902 is not completed and quest 5902 is not active
  label: book0009
  goto "Tirisfal Glades" 83.3 72.3 radius=20 optional
  accept 5902

step "Ride north to Kirsta Deepshadow; the lumber mill and Scarlet objectives are on the same northern circuit."
  label: northLoop
  goto "Western Plaguelands" 51.9 28.1 radius=20

step "ACCEPT [Unfinished Business] from Kirsta Deepshadow." when quest 6004 is not completed and quest 6004 is not active
  label: book0062
  goto "Western Plaguelands" 51.9 28.1 radius=20 optional
  accept 6004

step "USE the Barrel of Plagueland Termites on the crate, then TURN IN [A Plague Upon Thee] to Termite Barrel inside the Northridge Lumber Mill." when quest 5902 is active
  label: book0072
  goto "Western Plaguelands" 48.3 32 radius=20 optional
  use 15044
  turnin 5902

step "ACCEPT [A Plague Upon Thee] from Termite Barrel." when quest 5902 is completed and quest 6390 is not completed and quest 6390 is not active
  label: book0073
  goto "Western Plaguelands" 48.3 32 radius=20 optional
  accept 6390

step "Place/release the termites at the barrel; wait for green smoke, then interact with the barrel again to obtain completion credit. Avoid elite patrols." when quest 6390 is active and quest 6390 is not complete
  label: termiteRelease
  goto "Western Plaguelands" 48.3 32 radius=20
  complete 6390

step "Complete Unfinished Business" when (quest 6004 is active)
  label: grouped_book0065
  goto "Western Plaguelands" 52.4 38.9 radius=20 optional when quest 6004 is active
  complete 6004 objective=1 when quest 6004 is active
  complete 6004 objective=2 when quest 6004 is active
  complete 6004 objective=3 when quest 6004 is active
  complete 6004 objective=4 when quest 6004 is active
  note: KILL 2 Scarlet Magi near the Scarlet camp; KILL 2 Scarlet Knights; KILL 2 Scarlet Medics; KILL 2 Scarlet Hunters.
  goto "Western Plaguelands" 51.3 37.5 radius=20 optional when quest 6004 is active
  goto "Western Plaguelands" 50.8 46 radius=20 optional when quest 6004 is active

step "TURN IN [Unfinished Business] to Kirsta Deepshadow." when (quest 6004 is active) and quest 6004 is complete
  label: book0067
  goto "Western Plaguelands" 51.9 28.1 radius=20 optional
  turnin 6004

step "ACCEPT [Unfinished Business] from Kirsta Deepshadow." when quest 6004 is completed and quest 6023 is not completed and quest 6023 is not active
  label: book0068
  goto "Western Plaguelands" 51.9 28.1 radius=20 optional
  accept 6023

step "KILL 1 Huntsman Radley, pull him away from other Scarlet mobs if possible." when quest 6023 is active
  label: book0069
  goto "Western Plaguelands" 57.8 36.1 radius=20 optional
  complete 6023 objective="Huntsman Radley" when quest 6023 is active

step "KILL 1 Cavalier Durgen on Hearthglen Pass." when quest 6023 is active
  label: book0070
  goto "Western Plaguelands" 55.2 23.6 radius=20 optional
  complete 6023 objective="Cavalier Durgen" when quest 6023 is active

step "TURN IN [Unfinished Business] to Kirsta Deepshadow." when (quest 6023 is active) and quest 6023 is complete
  label: book0071
  goto "Western Plaguelands" 51.9 28.1 radius=20 optional
  turnin 6023
  note: SKIP [Unfinished Business] final stage: elite Hearthglen lookout.

step "If safely accessible, reach the Hearthglen tower vantage point to scout the Scarlet forces. Do not fight elites or force this if unsafe." when (quest 6025 is active) and quest 6025 is active and quest 6025 is not complete
  label: scoutObjective
  goto "Western Plaguelands" 45.7 18.6 radius=20
  optional
  complete 6025

step "TURN IN [Unfinished Business] to Kirsta Deepshadow." when (quest 6025 is active and quest 6025 is complete) and quest 6025 is complete
  label: scoutTurn
  goto "Western Plaguelands" 51.9 28.1 radius=20 optional
  optional
  turnin 6025

step "TURN IN [A Plague Upon Thee] to Mickey Levine at the Bulwark." when quest 6390 is active and quest 6390 is complete
  label: book0076
  goto "Tirisfal Glades" 83.3 72.3 radius=20 optional
  turnin 6390


step "At Garush, turn in the first-time Scourgestone quests when you have enough: 20 Minion's or 10 Invader's. Save any remaining stones for Light's Hope Chapel; do not grind repeatable reputation quests for leveling."
  label: scourgestones
  goto "Tirisfal Glades" 83.2 68.5 radius=20
  optional

step "ACCEPT [Demon Dogs] from Tirion Fordring." when game is forever and level >= 52 and (quest 5542 is not completed and quest 5542 is not active)
  label: cp109_ep_book0002
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  accept 5542

step "ACCEPT [Blood Tinged Skies] from Tirion Fordring." when game is forever and level >= 52 and (quest 5543 is not completed and quest 5543 is not active)
  label: cp109_ep_book0003
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  accept 5543

step "ACCEPT [Carrion Grubbage] from Tirion Fordring." when game is forever and level >= 52 and (quest 5544 is not completed and quest 5544 is not active)
  label: cp109_ep_book0004
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  accept 5544

step "KILL Carrion Grubs and loot 15 Slabs of Carrion Worm Meat; search the southwestern hills, avoid elite patrols." when game is forever and (quest 5544 is active)
  label: cp109_ep_book0022
  goto "Eastern Plaguelands" 3.9 37.9 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 5.6 42.1 radius=20 optional
  collect 13853 count=15 for=5544
  complete 5544
  note: Search the river-side hills first, then the southwest at 13.25,63.69 if needed.

step "Southwestern plaguebeasts" when game is forever and ((quest 5543 is active) or (quest 5542 is active))
  label: cp109_ep_south_plaguebeasts
  goto "Eastern Plaguelands" 21.8 56.6 radius=45 optional when (quest 5543 is active) and (game is forever)
  goto "Eastern Plaguelands" 26.1 67 radius=45 optional when (quest 5543 is active) and (game is classic)
  complete 5543 when quest 5543 is active
  > Kill 30 Plaguebats
  goto "Eastern Plaguelands" 21.8 56.6 radius=45 optional when (quest 5542 is active) and (game is forever)
  goto "Eastern Plaguelands" 26.1 67 radius=45 optional when (quest 5542 is active) and (game is classic)
  complete 5542 objective=1 when quest 5542 is active
  > Kill 20 Plaguehound Runts

step "TURN IN [Sister Pamela] to Pamela Redpath." when game is forever and (quest 5601 is active)
  label: cp109_ep_book0028
  goto "Eastern Plaguelands" 31.2 78 radius=20 optional when game is forever
  turnin 5601

step "TURN IN [Little Pamela] to Pamela Redpath." when game is forever and (quest 5142 is active)
  label: cp109_ep_book0030
  goto "Eastern Plaguelands" 31.2 78 radius=20 optional when game is forever
  turnin 5142

step "ACCEPT [Pamela's Doll] from Pamela Redpath." when game is forever and (quest 5149 is not completed and quest 5149 is not active and (quest 5142 is completed or quest 5601 is completed))
  label: cp109_ep_book0031
  goto "Eastern Plaguelands" 31.2 78 radius=20 optional when game is forever
  accept 5149

step "Search the houses east of Pamela for all three pieces." when game is forever and (quest 5149 is active and quest 5149 is not complete and item 12885 < 1)
  label: cp109_ep_book0032
  goto "Eastern Plaguelands" 32.6 79.4 radius=20 optional when game is forever
  collect 12886 count=1 for=5149
  > LOOT the doll's head.
  collect 12887 count=1 for=5149
  > LOOT the left side.
  collect 12888 count=1 for=5149
  > LOOT the right side.
  note: Check the floor and upper landing, then the next house east and the house north of it. Search beside furniture.

step "Combine the three pieces in your bags." when game is forever and (quest 5149 is active and quest 5149 is not complete)
  label: cp109_ep_cp37_doll_combine
  goto "Eastern Plaguelands" 31.13 77.98 radius=20 optional when game is forever
  use 12886
  complete 5149
  > USE the head to assemble Pamela's Doll.

step "TURN IN [Pamela's Doll] to Pamela Redpath." when game is forever and (quest 5149 is active and quest 5149 is complete)
  label: cp109_ep_book0033
  goto "Eastern Plaguelands" 31.2 78 radius=20 optional when game is forever
  turnin 5149

step "ACCEPT [Uncle Carlin] from Pamela Redpath." when game is forever and (quest 5149 is completed and quest 5241 is not completed and quest 5241 is not active)
  label: cp109_ep_book0037
  goto "Eastern Plaguelands" 31.2 78 radius=20 optional when game is forever
  accept 5241

step "ACCEPT [Auntie Marlene] from Pamela Redpath; carry to Marlene in WPL." when game is forever and (quest 5149 is completed and quest 5152 is not completed and quest 5152 is not active)
  label: cp109_ep_auntAccept
  goto "Eastern Plaguelands" 31.2 78 radius=20 optional when game is forever
  accept 5152

step "TURN IN [Blood Tinged Skies] to Tirion Fordring." when game is forever and (quest 5543 is active and quest 5543 is complete)
  label: cp109_ep_book0062
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  turnin 5543

step "TURN IN [Carrion Grubbage] to Tirion Fordring." when game is forever and (quest 5544 is active and quest 5544 is complete)
  label: cp109_ep_book0063
  goto "Eastern Plaguelands" 5.2 35.6 radius=20 optional when game is forever
  turnin 5544

step "TURN IN [Auntie Marlene] to Marlene Redpath." when game is forever and (quest 5152 is active)
  label: cp109_ep_auntTurn
  goto "Western Plaguelands" 49.2 78.6 radius=20 optional
  turnin 5152

step "ACCEPT [A Matter of Time] from Chromie in the ruined inn." when game is forever and (quest 4971 is not completed and quest 4971 is not active)
  label: cp109_book0038
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  accept 4971

step "USE the Temporal Displacer by the grain silos to summon Temporal Parasites. Kill 15; repeat the summon at other silos as needed." when game is forever and (quest 4971 is active)
  label: cp109_book0039
  goto "Western Plaguelands" 44 63 radius=20 optional
  use 12627
  complete 4971 objective="Temporal Parasite" when quest 4971 is active

step "TURN IN [A Matter of Time] to Chromie." when game is forever and ((quest 4971 is active) and quest 4971 is complete)
  label: cp109_book0040
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  turnin 4971

step "ACCEPT [Counting Out Time] from Chromie." when game is forever and (quest 4971 is completed and quest 4972 is not completed and quest 4972 is not active)
  label: cp109_book0041
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  accept 4972

step "LOOT 5 Andorhal Watches from the Small Lockboxes in the ruined houses; avoid elite patrols." when game is forever and (quest 4972 is active)
  label: cp109_book0042
  goto "Western Plaguelands" 43 70.1 radius=20 optional
  complete 4972 when quest 4972 is active

step "TURN IN [Counting Out Time] to Chromie." when game is forever and ((quest 4972 is active) and quest 4972 is complete)
  label: cp109_book0043
  goto "Western Plaguelands" 39.5 66.8 radius=20 optional
  turnin 4972

step "KILL Cauldron Lord Soulwrath, loot the Gahrron's Withering Cauldron Key, then interact with the cauldron with the provided bottle. Pull the level-58 normal target alone; clear nearby undead first." when game is forever and (quest 5235 is active) and level >= 53
  label: cp109_book0059
  goto "Western Plaguelands" 62.5 58.5 radius=20 optional
  collect 13196 count=1 for=5235

step "TURN IN [Target: Gahrron's Withering] to Scourge Cauldron." when game is forever and (quest 5235 is active)
  label: cp109_book0060
  goto "Western Plaguelands" 62.5 58.5 radius=20 optional
  turnin 5235

step "ACCEPT [Return to the Bulwark] from Scourge Cauldron; take filled sample." when game is forever and (quest 5235 is completed and quest 5236 is not completed and quest 5236 is not active)
  label: cp109_book0061
  goto "Western Plaguelands" 62.5 58.5 radius=20 optional
  accept 5236

step "TURN IN [Return to the Bulwark] to Shadow Priestess Vandis." when game is forever and (quest 5236 is active)
  label: cp109_book0075
  goto "Tirisfal Glades" 83 71.9 radius=20 optional
  turnin 5236

step "ACCEPT [Mission Accomplished!] from High Executor Derrington." when game is forever and (quest 5236 is completed and quest 5238 is not completed and quest 5238 is not active)
  label: cp109_book0077
  goto "Tirisfal Glades" 83.1 68.9 radius=20 optional
  accept 5238

step "TURN IN [Mission Accomplished!] to High Executor Derrington." when game is forever and (quest 5238 is active)
  label: cp109_book0078
  goto "Tirisfal Glades" 83.1 68.9 radius=20 optional
  turnin 5238

step "Continue east along the Western Plaguelands road into Eastern Plaguelands for Chapter 26. Carry Little Pamela or Sister Pamela, Duke Nicholas Zverenhoff, and Brother Carlin if active. Keep unfinished optional elite content for later."
  label: chapter26
  note: Chapter 26 handoff | Eastern Plaguelands
  goto "Western Plaguelands" 69 50 radius=20
]])
