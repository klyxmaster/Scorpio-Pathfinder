ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1444 "Feralas"
  zone 1446 "Tanaris"
  zone 1448 "Felwood"
  zone 1449 "Un'Goro Crater"
  zone 1450 "Moonglade"
  zone 1452 "Winterspring"
  quest 977 "Are We There, Yeti?"
  quest 980 "The New Springs"
  quest 1123 "Rabine Saturna"
  quest 1124 "Wasteland"
  quest 3783 "Are We There, Yeti?"
  quest 3908 "It's a Secret to Everybody"
  quest 3909 "The Videre Elixir"
  quest 3912 "Meet at the Grave"
  quest 3913 "A Grave Situation"
  quest 3914 "Linken's Sword"
  quest 3941 "A Gnome's Assistance"
  quest 3942 "Linken's Memory"
  quest 3961 "Linken's Adventure"
  quest 3962 "It's Dangerous to Go Alone"
  quest 4005 "Aquementas"
  quest 4084 "Silver Heart"
  quest 4108 "Salve via Hunting"
  quest 4120 "The Strength of Corruption"
  quest 4505 "Well of Corruption"
  quest 4521 "Wild Guardians"
  quest 4721 "Wild Guardians"
  quest 4741 "Wild Guardians"
  quest 4808 "Felnok Steelspring"
  quest 4809 "Chillwind Horns"
  quest 4810 "Return to Tinkee"
  quest 4842 "Strange Sources"
  quest 4882 "Guarding Secrets"
  quest 4883 "Guarding Secrets"
  quest 4907 "Tinkee Steamboil"
  quest 5082 "Threat of the Winterfall"
  quest 5083 "Winterfall Firewater"
  quest 5084 "Falling to Corruption"
  quest 5085 "Mystery Goo"
  quest 5086 "Toxic Horrors"
  quest 5087 "Winterfall Runners"
  quest 5121 "High Chief Winterfall"
  quest 5123 "The Final Piece"
  quest 5128 "Words of the High Chief"
  quest 5163 "Are We There, Yeti?"
  quest 5601 "Sister Pamela"
  quest 6029 "The Everlook Report"
  quest 6030 "Duke Nicholas Zverenhoff"
  quest 6603 "Trouble in Winterspring!"
  quest 6605 "A Strange One"
  quest 6762 "Rabine Saturna"
  quest 8464 "Winterfall Activity"
  quest 8471 "Winterfall Ritual Totem"
  quest 86577 "A Sampling of Putrescence"
  quest 92859 "Shroud of the Winter Wilds"
  quest 97264 "Shardtooth Pulling"
  quest 97403 "Two-Headed Ravagers"
  quest 97404 "Too Bad to Bear"
  quest 5887 "Salve via Hunting"
  item 12842 "Crudely-written Log"
  item 12771 "Empty Firewater Flask"
  quest 91952 "The Source of the Corruption"

  item 11515 "Corrupted Soul Shard"

guide h-23-winterspring
title: Chapter 23: Winterspring (53-56)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 53-56
version: 15
next: h-24-burning-steppes-blasted-lands

step "Cross Timbermaw Hold from Felwood to Winterspring if not already here. Do not attack friendly Timbermaw."
  label: book0001
  goto "Winterspring" 27.7 34.5 radius=20

step "ACCEPT [Winterfall Activity] from Salfa." when quest 8464 is not completed and quest 8464 is not active
  label: salfaFallback
  goto "Winterspring" 27.7 34.5 radius=20 optional
  accept 8464

step "TURN IN [The New Springs] to Donova Snowden." when quest 980 is active
  label: book0002
  goto "Winterspring" 31.3 45.2 radius=20 optional
  turnin 980

step "TURN IN [It's a Secret to Everybody] to Donova Snowden." when quest 3908 is active
  label: book0007
  goto "Winterspring" 31.3 45.2 radius=20 optional
  turnin 3908

step "ACCEPT [The Videre Elixir] from Donova Snowden." when quest 3908 is completed and quest 3909 is not completed and quest 3909 is not active and softcore
  label: book0003
  goto "Winterspring" 31.3 45.2 radius=20 optional
  accept 3909

step "ACCEPT [Strange Sources] from Donova Snowden." when quest 980 is completed and quest 4842 is not completed and quest 4842 is not active
  label: book0008
  goto "Winterspring" 31.3 45.2 radius=20 optional
  accept 4842

step "KILL 15 Ragged Owlbeasts south of the road while riding east; finish all kills before the first Felwood return." when quest 4521 is active
  label: ragged1
  goto "Winterspring" 47 44 radius=20 optional
  complete 4521 objective="Ragged Owlbeast" when quest 4521 is active

step "Ride east to Everlook."
  label: book0029
  goto "Winterspring" 61 38 radius=20

step "TAKE the Horde flight path from Yugrek."
  label: book0030
  goto "Winterspring" 60.5 36.3 radius=20
  taxi "Everlook"

step "SET hearthstone at Everlook with Innkeeper Vizzie."
  label: book0031
  goto "Winterspring" 61.4 38.8 radius=20
  hearth set="Everlook"

step "ACCEPT [The Everlook Report] from Gregor Greystone; carry to the Bulwark." when quest 6029 is not completed and quest 6029 is not active
  label: book0032
  goto "Winterspring" 61.3 39 radius=20 optional
  accept 6029

step "ACCEPT [Duke Nicholas Zverenhoff] from Gregor Greystone; carry to Light's Hope." when quest 6030 is not completed and quest 6030 is not active
  label: book0033
  goto "Winterspring" 61.3 39 radius=20 optional
  accept 6030

step "ACCEPT [Sister Pamela] from Jessica Redpath; carry to Darrowshire." when quest 5601 is not completed and quest 5601 is not active
  label: book0034
  goto "Winterspring" 61.3 39 radius=20 optional
  accept 5601

step "ACCEPT [Are We There, Yeti?] from Umi Rumplesnicker." when quest 3783 is not completed and quest 3783 is not active
  label: book0035
  goto "Winterspring" 60.9 37.6 radius=20 optional
  accept 3783

step "TURN IN [Felnok Steelspring] to Felnok Steelspring." when quest 4808 is active
  label: felnokLetter
  goto "Winterspring" 61.6 38.6 radius=20 optional
  turnin 4808

step "ACCEPT [Chillwind Horns] from Felnok Steelspring if offered." when quest 4809 is not completed and quest 4809 is not active and quest 4808 is completed
  label: chillhorns
  goto "Winterspring" 61.6 38.6 radius=20 optional
  optional
  accept 4809

step "ACCEPT [Tinkee Steamboil] from Felnok Steelspring if offered; carry to Burning Steppes." when quest 4907 is not completed and quest 4907 is not active and quest 4810 is completed
  label: tinkeeBreadcrumb
  goto "Winterspring" 61.6 38.6 radius=20 optional
  optional
  accept 4907

step "ACCEPT [Trouble in Winterspring!] from Meggi Peppinrocker." when quest 6603 is not active and quest 6603 is not completed and quest 5082 is not active and quest 5082 is not completed
  label: troubleBreadcrumb
  goto "Winterspring" 61.67 38.47 radius=20 optional
  accept 6603

step "ACCEPT [A Strange One] from Harlo Wigglesworth if offered." when quest 4505 is not completed and quest 6605 is not completed and quest 6605 is not active
  label: strangeOne
  goto "Winterspring" 61.7 38.9 radius=20 optional
  optional
  accept 6605

step "ACCEPT [Shroud of the Winter Wilds] from Evie Whirlbrew." when game is forever and level >= 55 and quest 92859 is not completed and quest 92859 is not active
  label: shroudAccept
  goto "Winterspring" 60.8 37.8 radius=20 optional
  accept 92859

step "KILL 15 Raging Owlbeasts north of Winterfall Village and in the central area." when quest 4521 is active
  label: raging1
  goto "Winterspring" 62 30 radius=20 optional
  complete 4521 objective="Raging Owlbeast" when quest 4521 is active

step "Complete Winterfall Activity at Winterfall Village." when quest 8464 is active and quest 8464 is not complete
  label: book0015
  goto "Winterspring" 67.2 37.5 radius=20 optional
  complete 8464 objective=1
  > KILL 8 Winterfall Shaman.
  complete 8464 objective=2
  > KILL 8 Winterfall Den Watchers.
  complete 8464 objective=3
  > KILL 8 Winterfall Ursa.
  note: Pull Shamans first; avoid the elite chief and cave.

step "MANDATORY DROP: Continue farming Winterfall furbolgs until the Winterfall Ritual Totem drops." when quest 8471 is not completed and quest 8471 is not active and item 20742 < 1
  label: book0052
  goto "Winterspring" 67 38 radius=20
  collect 20742 count=1

step "USE the Winterfall Ritual Totem in your bags to start the quest." when quest 8471 is not completed and quest 8471 is not active and item 20742 >= 1
  label: book0053
  goto "Winterspring" 67 38 radius=20 optional
  use 20742
  accept 8471

step "KILL Ice Thistle Yetis, Matriarchs and Patriarchs for 10 Thick Yeti Furs." when quest 3783 is active
  label: book0039
  goto "Winterspring" 67.4 42.3 radius=20 optional
  complete 3783
  > KILL Ice Thistle Yetis, Matriarchs and Patriarchs for 10 Thick Yeti Furs

step "TURN IN [Are We There, Yeti?] to Umi Rumplesnicker." when (quest 3783 is active) and quest 3783 is complete
  label: book0040
  goto "Winterspring" 60.9 37.6 radius=20 optional
  turnin 3783

step "ACCEPT [Are We There, Yeti?] from Umi Rumplesnicker." when quest 3783 is completed and quest 977 is not completed and quest 977 is not active
  label: book0041
  goto "Winterspring" 60.9 37.6 radius=20 optional
  accept 977

step "KILL Ice Thistle Matriarchs and Patriarchs for 2 Pristine Yeti Horns; ordinary Ice Thistle Yetis do not drop these." when quest 977 is active
  label: book0042
  goto "Winterspring" 69.2 40.7 radius=20 optional
  complete 977
  > KILL Ice Thistle Matriarchs and Patriarchs for 2 Pristine Yeti Horns; ordinary Ice Thistle Yetis do not drop these

step "TURN IN [Are We There, Yeti?] to Umi Rumplesnicker." when (quest 977 is active) and quest 977 is complete
  label: book0043
  goto "Winterspring" 60.9 37.6 radius=20 optional
  turnin 977

step "ACCEPT [Are We There, Yeti?] from Umi Rumplesnicker." when quest 977 is completed and quest 5163 is not completed and quest 5163 is not active
  label: book0044
  goto "Winterspring" 60.9 37.6 radius=20 optional
  accept 5163

step "TARGET Legacki and USE Umi's Mechanical Yeti. Do not attack the NPC." when quest 5163 is active
  label: book0045
  goto "Winterspring" 61.5 38.6 radius=20
  use 12928
  complete 5163 objective=1

step "Chillwind Horns and nearby quests" when (quest 4809 is active) or (game is forever and quest 92859 is active)
  label: grouped_chillCollect
  goto "Winterspring" 55 51 radius=20 optional when quest 4809 is active
  complete 4809 when quest 4809 is active
  > KILL Chillwind chimaeras for 8 Uncracked Chillwind Horns
  goto "Winterspring" 55 51 radius=20 optional when game is forever and quest 92859 is active
  complete 92859 objective=1 when game is forever and quest 92859 is active
  complete 92859 objective=2 when game is forever and quest 92859 is active
  note: LOOT 5 Chillwind Chimaera Fur while killing chimaeras; KILL neutral Winterspring owls (not owlbeasts) for 5 Winterspring Owl Feathers.
  goto "Winterspring" 55 52 radius=20 optional when game is forever and quest 92859 is active

step "Ride south to the entrance to Darkwhisper Gorge for discovery credit only. Do not enter elite demon packs." when quest 4842 is active
  label: book0014
  goto "Winterspring" 59.8 74.2 radius=20

step "Ride northwest to Donova, then Salfa and Timbermaw Hold."
  label: westReturn1
  goto "Winterspring" 31.3 45.2 radius=20

step "TURN IN [Trouble in Winterspring!] to Donova Snowden." when quest 6603 is active
  label: troubleTurn
  goto "Winterspring" 31.3 45.2 radius=20 optional
  optional
  turnin 6603

step "TURN IN [Strange Sources] to Donova Snowden." when quest 4842 is active
  label: book0019
  goto "Winterspring" 31.3 45.2 radius=20 optional
  turnin 4842

step "ACCEPT [Threat of the Winterfall] from Donova Snowden." when (quest 5082 is not completed and quest 5082 is not active) and quest 6603 is completed
  label: book0009
  goto "Winterspring" 31.3 45.2 radius=20 optional
  accept 5082

step "Complete Threat of the Winterfall" when (quest 5082 is active)
  label: grouped_book0010
  goto "Winterspring" 31 35.6 radius=20 optional when quest 5082 is active
  complete 5082 objective=1 when quest 5082 is active
  complete 5082 objective=2 when quest 5082 is active
  complete 5082 objective=3 when quest 5082 is active
  note: KILL 8 Winterfall Pathfinders in the western camp; KILL 8 Winterfall Den Watchers; these also count toward Winterfall Activity; KILL 8 Winterfall Totemics.
  goto "Winterspring" 31.4 36.6 radius=20 optional when quest 5082 is active

step "Kill Winterfall furbolgs until you loot the Empty Firewater Flask." when quest 5083 is not active and quest 5083 is not completed and item 12771 < 1
  label: flask23
  goto "Winterspring" 31 37 radius=20 optional
  collect 12771 count=1

step "Use the Empty Firewater Flask to accept [Winterfall Firewater]." when (quest 5083 is not completed and quest 5083 is not active) and item 12771 >= 1
  label: book0013
  goto "Winterspring" 31 37 radius=20 optional
  use 12771
  accept 5083

step "TURN IN [Threat of the Winterfall] to Donova Snowden." when (quest 5082 is active) and quest 5082 is complete
  label: book0018
  goto "Winterspring" 31.3 45.2 radius=20 optional
  turnin 5082

step "TURN IN [Winterfall Firewater] to Donova Snowden." when quest 5083 is active
  label: book0020
  goto "Winterspring" 31.3 45.2 radius=20 optional
  turnin 5083

step "ACCEPT [Falling to Corruption] from Donova Snowden." when quest 5083 is completed and quest 5084 is not completed and quest 5084 is not active
  label: book0021
  goto "Winterspring" 31.3 45.2 radius=20 optional
  accept 5084

step "TURN IN [Winterfall Activity] to Salfa at the Winterspring tunnel exit." when (quest 8464 is active) and quest 8464 is complete
  label: book0064
  goto "Winterspring" 27.7 34.5 radius=20 optional
  turnin 8464

step "TURN IN [Winterfall Ritual Totem] to Kernda inside Timbermaw Hold." when quest 8471 is active
  label: book0056
  goto "Felwood" 65.4 2.6 radius=20 optional
  turnin 8471

step "TURN IN [Falling to Corruption] to Deadwood Cauldron." when quest 5084 is active
  label: book0022
  goto "Felwood" 60.2 5.8 radius=20 optional
  turnin 5084

step "ACCEPT [Mystery Goo] from Deadwood Cauldron." when quest 5084 is completed and quest 5085 is not completed and quest 5085 is not active
  label: book0023
  goto "Felwood" 60.2 5.8 radius=20 optional
  accept 5085

step "Ride south to Bloodvenom Post while on the Felwood side."
  label: trullRide1
  goto "Felwood" 34.7 52.8 radius=20

step "TURN IN [A Strange One] to Winna Hazzard." when quest 6605 is active
  label: strangeOneTurn
  goto "Felwood" 34.2 52.3 radius=20 optional
  optional
  turnin 6605

step "TURN IN [Wild Guardians] to Trull Failbane." when (quest 4521 is active) and quest 4521 is complete
  label: guardians1turn
  goto "Felwood" 34.7 52.8 radius=20 optional
  turnin 4521

step "ACCEPT [Wild Guardians] from Trull Failbane." when quest 4521 is completed and quest 4741 is not completed and quest 4741 is not active
  label: guardians2accept
  goto "Felwood" 34.7 52.8 radius=20 optional
  accept 4741

step "FLY Bloodvenom Post to Camp Mojache if Videre Elixir is active; reserve hearth for the return to Everlook." when quest 3909 is active
  label: elixirFly
  goto "Felwood" 34.4 54 radius=20 optional
  fly "Camp Mojache"

step "TURN IN [The Strength of Corruption] to Talo Thornhoof at Camp Mojache." when quest 3909 is active and quest 4120 is active
  label: strengthDelivery
  goto "Feralas" 76.2 43.8 radius=20 optional
  optional
  turnin 4120

step "BUY Bait from Gregan Brewspewer near the Twin Colossals." when quest 3909 is active and quest 3909 is not complete and item 11242 < 1 and item 11141 < 1
  label: book0004
  goto "Feralas" 45 25 radius=20 optional
  collect 11141 count=1

step "Use the Bait to distract Miblon Snarltooth; enter the enclosure and loot Evoroot." when quest 3909 is active and quest 3909 is not complete and item 11242 < 1
  label: baitEvoroot
  goto "Feralas" 44 10 radius=20 optional
  use 11141
  collect 11242 count=1
  > Use the Bait to distract Miblon Snarltooth; enter the enclosure and loot Evoroot

step "Return to Gregan and exchange Evoroot for Videre Elixir." when quest 3909 is active and quest 3909 is not complete
  label: greganElixir
  goto "Feralas" 45 25 radius=20 optional
  complete 3909
  > Receive the Videre Elixir (11243).
  note: Hand in the Evoroot to Gregan (exchange quest 4041); do not leave until the elixir is received.

step "HEARTH Everlook if available; otherwise fly from Camp Mojache." when quest 3909 is active
  label: returnFromFeralas
  goto "Feralas" 76.2 43.8 radius=20 optional
  hearth

step "FLY Bloodvenom Post to Everlook if you did not make the Feralas trip." when quest 3909 is not active
  label: returnFromBloodvenom
  goto "Felwood" 34.4 54 radius=20 optional
  fly "Everlook"

step "TURN IN [Chillwind Horns] to Felnok Steelspring." when (quest 4809 is active) and quest 4809 is complete
  label: hornsTurn
  goto "Winterspring" 61.6 38.6 radius=20 optional
  turnin 4809

step "ACCEPT [Return to Tinkee] from Felnok Steelspring; carry to Tinkee Steamboil in Burning Steppes (Chapter 24)." when quest 4809 is completed and quest 4810 is not completed and quest 4810 is not active
  label: hornsDelivery
  goto "Winterspring" 61.6 38.6 radius=20 optional
  accept 4810

step "TURN IN [Shroud of the Winter Wilds] to Evie Whirlbrew." when (game is forever and quest 92859 is active) and quest 92859 is complete
  label: shroudTurn
  goto "Winterspring" 60.8 37.8 radius=20 optional
  turnin 92859

step "ACCEPT [Shroud of the Winter Wilds] from Evie Whirlbrew if now level 55." when game is forever and level >= 55 and quest 92859 is not completed and quest 92859 is not active
  label: shroudLate
  goto "Winterspring" 60.8 37.8 radius=20 optional
  accept 92859

step "Head north to Hidden Grove for the next owlbeast circuit."
  label: northLoop
  goto "Winterspring" 64.9 21 radius=20

step "ACCEPT [Shardtooth Pulling] from Sarna Brownhorn." when game is forever and level >= 55 and quest 97264 is not completed and quest 97264 is not active
  label: shardtoothAccept
  goto "Winterspring" 58.3 12.9 radius=20 optional
  accept 97264

step "ACCEPT [Two-Headed Ravagers] from Rilan Howard." when game is forever and level >= 55 and quest 97403 is not completed and quest 97403 is not active
  label: ravagersAccept
  goto "Winterspring" 58.3 12.9 radius=20 optional
  accept 97403

step "KILL 12 Elder Shardtooth in the surrounding northern hills." when game is forever and quest 97264 is active
  label: shardtoothKill
  goto "Winterspring" 58 15 radius=20 optional

step "KILL 15 Chillwind Ravagers near the northern camp." when game is forever and quest 97403 is active
  label: ravagersKill
  goto "Winterspring" 58 17 radius=20 optional
  complete 97403 objective=1

step "Finish any remaining Chillwind Chimaera Fur while killing ravagers." when game is forever and quest 92859 is active
  label: shroudNorthFur
  goto "Winterspring" 58 17 radius=20
  complete 92859 objective=1

step "Finish any remaining feathers from neutral owls." when game is forever and quest 92859 is active
  label: shroudNorthFeathers
  goto "Winterspring" 60 20 radius=20
  complete 92859 objective=2

step "KILL 13 Moontouched Owlbeasts; search the northern Hidden Grove and adjacent camps." when quest 4741 is active
  label: moontouched
  goto "Winterspring" 64.9 21 radius=20 optional
  complete 4741
  > KILL 13 Moontouched Owlbeasts; search the northern Hidden Grove and adjacent camps

step "TURN IN [Shardtooth Pulling] to Sarna Brownhorn." when game is forever and quest 97264 is active
  label: shardtoothTurn
  goto "Winterspring" 58.3 12.9 radius=20 optional
  turnin 97264

step "TURN IN [Two-Headed Ravagers] to Rilan Howard." when game is forever and quest 97403 is active and quest 97403 is complete
  label: ravagersTurn
  goto "Winterspring" 58.3 12.9 radius=20 optional
  turnin 97403

step "ACCEPT [Too Bad to Bear] from Sarna Brownhorn." when game is forever and quest 97264 is completed and quest 97403 is completed and quest 97404 is not completed and quest 97404 is not active
  label: bearAccept
  goto "Winterspring" 58.3 12.9 radius=20 optional
  accept 97404

step "KILL Kuroma and loot her head; check nearby spawn positions." when game is forever and quest 97404 is active
  label: bearKill1
  goto "Winterspring" 59 10.6 radius=20 optional

step "KILL Kamuro and loot her head; search the hills near Kuroma and the northern camp." when game is forever and quest 97404 is active
  label: bearKill2
  goto "Winterspring" 59 11 radius=20 optional

step "TURN IN [Too Bad to Bear] to Sarna Brownhorn." when game is forever and quest 97404 is active
  label: bearTurn
  goto "Winterspring" 58.3 12.9 radius=20 optional
  turnin 97404

step "Ride west to Donova with the Mystery Goo and any Videre Elixir."
  label: donovaReturn
  goto "Winterspring" 31.3 45.2 radius=20

step "TURN IN [Mystery Goo] to Donova Snowden." when quest 5085 is active
  label: book0024
  goto "Winterspring" 31.3 45.2 radius=20 optional
  turnin 5085

step "ACCEPT [Toxic Horrors] from Donova Snowden." when quest 5085 is completed and quest 5086 is not completed and quest 5086 is not active
  label: book0025
  goto "Winterspring" 31.3 45.2 radius=20 optional
  accept 5086

step "TURN IN [The Videre Elixir] to Donova Snowden." when (quest 3909 is active) and quest 3909 is complete
  label: book0005
  goto "Winterspring" 31.3 45.2 radius=20 optional
  turnin 3909

step "ACCEPT [Meet at the Grave] from Donova Snowden." when quest 3909 is completed and quest 3912 is not completed and quest 3912 is not active and softcore
  label: book0006
  goto "Winterspring" 31.3 45.2 radius=20 optional
  accept 3912

step "Enter Timbermaw Hold and take the Moonglade exit; ride to Nighthaven."
  label: book0057
  goto "Moonglade" 51 45 radius=20

step "TURN IN [Rabine Saturna] to Rabine Saturna." when quest 1123 is active
  label: rabineBreadcrumb
  goto "Moonglade" 51.7 45.1 radius=20 optional
  turnin 1123

step "TURN IN [Rabine Saturna] to Rabine Saturna." when quest 6762 is active
  label: rabineBreadcrumbAlt
  goto "Moonglade" 51.7 45.1 radius=20 optional
  turnin 6762

step "ACCEPT [Wasteland] from Rabine Saturna if offered; carry to Layo Starstrike on the next Silithus visit. If unavailable, finish the New Frontier / Rabine Saturna breadcrumb on the next capital visit.." when level >= 54 and quest 1124 is not completed and quest 1124 is not active
  label: book0058
  goto "Moonglade" 51.7 45.1 radius=20 optional
  optional
  accept 1124

step "TAKE the Horde flight path from Faustron, not the Alliance hippogryph master."
  label: book0059
  goto "Moonglade" 32.1 66.6 radius=20

step "Return through Timbermaw Hold to Felwood; ride south to Irontree Woods before going to Bloodvenom Post."
  label: book0060
  goto "Felwood" 64.8 8.1 radius=20

step "KILL Toxic Horrors for 3 Toxic Horror Droplets." when quest 5086 is active
  label: book0026
  goto "Felwood" 49.7 25 radius=20 optional
  complete 5086
  > KILL Toxic Horrors for 3 Toxic Horror Droplets

step "TURN IN [Wild Guardians] to Trull Failbane." when (quest 4741 is active) and quest 4741 is complete
  label: guardians2turn
  goto "Felwood" 34.7 52.8 radius=20 optional
  turnin 4741

step "ACCEPT [Wild Guardians] from Trull Failbane." when quest 4741 is completed and quest 4721 is not completed and quest 4721 is not active
  label: guardians3accept
  goto "Felwood" 34.7 52.8 radius=20 optional
  accept 4721

step "FLY or hearth to Everlook."
  label: everlookReturn2
  goto "Felwood" 34.4 54 radius=20 optional
  fly "Everlook"

step "TURN IN [Shroud of the Winter Wilds] to Evie Whirlbrew." when (game is forever and quest 92859 is active) and quest 92859 is complete
  label: shroudFinal
  goto "Winterspring" 60.8 37.8 radius=20 optional
  turnin 92859

step "FLY Everlook to Gadgetzan for Meet at the Grave and the Mechanical Yeti errand. If neither is active, skip these southern travel steps." when (quest 3912 is active and softcore) or quest 5163 is active
  label: tanarisFly
  goto "Winterspring" 60.5 36.3 radius=20 optional
  fly "Gadgetzan"

step "TARGET Sprinkle in Gadgetzan and USE Umi's Mechanical Yeti." when quest 5163 is active
  label: book0046
  goto "Tanaris" 51.1 26.9 radius=20
  use 12928

step "At the graveyard outside Gadgetzan, use the Videre Elixir, release spirit, and walk north as a ghost to Gaeriyan." when quest 3912 is active and softcore
  label: book0067
  goto "Tanaris" 54 28 radius=20
  use 11243

step "TURN IN [Meet at the Grave] to Gaeriyan while in ghost form." when quest 3912 is active and softcore
  label: book0068
  goto "Tanaris" 53.8 23.4 radius=20 optional
  turnin 3912

step "ACCEPT [A Grave Situation] from Gaeriyan while in ghost form." when quest 3912 is completed and quest 3913 is not completed and quest 3913 is not active
  label: graveAccept
  goto "Tanaris" 53.8 23.4 radius=20 optional
  accept 3913

step "TURN IN [A Grave Situation] to the conspicuous grave after resurrecting." when quest 3913 is active
  label: book0069
  goto "Tanaris" 53.9 28.8 radius=20 optional
  turnin 3913

step "ACCEPT [Linken's Sword] from the gravestone." when quest 3913 is completed and quest 3914 is not completed and quest 3914 is not active
  label: swordAccept
  goto "Tanaris" 53.9 28.8 radius=20 optional
  accept 3914

step "FLY Gadgetzan to Marshal's Refuge; ride if flight path unavailable." when quest 3914 is active or quest 5163 is active
  label: unGoroFly
  goto "Tanaris" 51.6 25.5 radius=20 optional
  fly "Marshal's Refuge"

step "TARGET Quixxil in Marshal's Refuge and USE Umi's Mechanical Yeti." when quest 5163 is active
  label: book0047
  goto "Un'Goro Crater" 43.7 9.6 radius=20
  use 12928

step "TURN IN [Linken's Sword] to Linken." when quest 3914 is active
  label: book0070
  goto "Un'Goro Crater" 44.7 8.1 radius=20 optional
  turnin 3914

step "ACCEPT [A Gnome's Assistance] from Linken." when quest 3914 is completed and quest 3941 is not completed and quest 3941 is not active
  label: gnomeAccept
  goto "Un'Goro Crater" 44.7 8.1 radius=20 optional
  accept 3941

step "TURN IN [A Gnome's Assistance] to J.D. Collie inside the cave at Marshal's Refuge." when quest 3941 is active
  label: book0071
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  turnin 3941

step "ACCEPT [Linken's Memory] from J.D. Collie." when quest 3941 is completed and quest 3942 is not completed and quest 3942 is not active
  label: memoryAccept
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  accept 3942

step "HEARTH to Everlook or fly there from Marshal's Refuge." when quest 5163 is active or quest 3942 is active
  label: hearthAfterSouthern
  goto "Un'Goro Crater" 45.2 5.8 radius=20 optional
  hearth

step "TURN IN [Are We There, Yeti?] to Umi Rumplesnicker." when quest 5163 is active
  label: book0048
  goto "Winterspring" 60.9 37.6 radius=20 optional
  turnin 5163

step "ACCEPT [Shroud of the Winter Wilds] from Evie Whirlbrew if now level 55." when game is forever and level >= 55 and quest 92859 is not completed and quest 92859 is not active
  label: shroudLastAccept
  goto "Winterspring" 60.8 37.8 radius=20 optional
  accept 92859

step "KILL 10 Berserk Owlbeasts in and around Hidden Grove." when quest 4721 is active
  label: book0036
  goto "Winterspring" 64.9 21 radius=20 optional
  complete 4721
  > KILL 10 Berserk Owlbeasts in and around Hidden Grove

step "MANDATORY DROP: With Wild Guardians part 3 active, farm Berserk Owlbeasts until the Blue-feathered Necklace drops." when quest 4721 is active
  label: book0037
  goto "Winterspring" 64 24 radius=20
  complete 4721 when quest 4721 is active

step "USE the Blue-feathered Necklace to start Guarding Secrets." when quest 4721 is active and quest 4882 is not completed and quest 4882 is not active
  label: book0038
  goto "Winterspring" 64 24 radius=20 optional
  use 12558
  accept 4882

step "ACCEPT [Shardtooth Pulling] from Sarna Brownhorn if you reached 55 since the previous loop." when game is forever and level >= 55 and quest 97264 is not completed and quest 97264 is not active
  label: shardtoothLate
  goto "Winterspring" 58.3 12.9 radius=20 optional
  accept 97264

step "ACCEPT [Two-Headed Ravagers] from Rilan Howard if now level 55." when game is forever and level >= 55 and quest 97403 is not completed and quest 97403 is not active
  label: ravagersLate
  goto "Winterspring" 58.3 12.9 radius=20 optional
  accept 97403

step "Finish 12 Elder Shardtooth." when game is forever and quest 97264 is active
  label: shardtoothLateKill
  goto "Winterspring" 58 15 radius=20

step "Finish 15 Chillwind Ravagers." when game is forever and quest 97403 is active
  label: ravagersLateKill
  goto "Winterspring" 58 17 radius=20
  complete 97403 objective=1

step "TURN IN [Shardtooth Pulling] to Sarna Brownhorn." when game is forever and quest 97264 is active
  label: shardtoothLateTurn
  goto "Winterspring" 58.3 12.9 radius=20 optional
  turnin 97264

step "TURN IN [Two-Headed Ravagers] to Rilan Howard." when game is forever and quest 97403 is active and quest 97403 is complete
  label: ravagersLateTurn
  goto "Winterspring" 58.3 12.9 radius=20 optional
  turnin 97403

step "ACCEPT [Too Bad to Bear] from Sarna Brownhorn." when game is forever and quest 97264 is completed and quest 97403 is completed and quest 97404 is not completed and quest 97404 is not active
  label: bearLate
  goto "Winterspring" 58.3 12.9 radius=20 optional
  accept 97404

step "Kill Kuroma and Kamuro; loot both heads." when game is forever and quest 97404 is active
  label: bearLateKill
  goto "Winterspring" 59 11 radius=20 optional

step "TURN IN [Too Bad to Bear] to Sarna Brownhorn." when game is forever and quest 97404 is active
  label: bearLateTurn
  goto "Winterspring" 58.3 12.9 radius=20 optional
  turnin 97404

step "Finish any remaining chimaera fur on the northern circuit." when game is forever and quest 92859 is active
  label: finalShroudFur
  goto "Winterspring" 58 17 radius=20
  complete 92859 objective=1

step "Finish any remaining neutral owl feathers on the northern circuit." when game is forever and quest 92859 is active
  label: finalShroudOwl
  goto "Winterspring" 60 20 radius=20
  complete 92859 objective=2

step "TURN IN [Shroud of the Winter Wilds] to Evie Whirlbrew." when (game is forever and quest 92859 is active) and quest 92859 is complete
  label: lastShroudTurn
  goto "Winterspring" 60.8 37.8 radius=20 optional
  turnin 92859

step "Ride west to Donova for the Toxic Horrors turn-in."
  label: donovaReturn2
  goto "Winterspring" 31.3 45.2 radius=20

step "TURN IN [Toxic Horrors] to Donova Snowden." when (quest 5086 is active) and quest 5086 is complete
  label: book0027
  goto "Winterspring" 31.3 45.2 radius=20 optional
  turnin 5086

step "ACCEPT [Winterfall Runners] from Donova Snowden." when quest 5086 is completed and quest 5087 is not completed and quest 5087 is not active
  label: book0028
  goto "Winterspring" 31.3 45.2 radius=20 optional
  accept 5087

step "KILL one Winterfall Runner and loot a Winterfall Crate. Patrols travel the main road between the western hot springs and Winterfall Village; wait for a safe single pull." when quest 5087 is active
  label: book0054
  goto "Winterspring" 53.1 34.7 radius=20 optional
  complete 5087
  > KILL one Winterfall Runner and loot a Winterfall Crate. Patrols travel the main road between the western hot springs and Winterfall Village; wait for a safe single pull

step "TURN IN [Winterfall Runners] to Donova Snowden; be ready to move away from any spawning ambushers." when (quest 5087 is active) and quest 5087 is complete
  label: book0055
  goto "Winterspring" 31.3 45.2 radius=20 optional
  turnin 5087

step "SKIP [High Chief Winterfall] on the solo route. Elite High Chief." when quest 5087 is completed and quest 5121 is not completed and quest 5121 is not active
  label: chief
  goto "Winterspring" 31.3 45.2 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "If safely soloable, defeat elite High Chief Winterfall and loot the Crudely-written Log; otherwise reserve the encounter for a stronger level." when quest 5121 is active
  label: chiefKill
  goto "Winterspring" 69.2 38.2 radius=20
  optional

step "MANDATORY DROP if High Chief was killed: read the Crudely-written Log to start The Final Piece. Do not discard it." when (quest 5121 is active and quest 5123 is not completed and quest 5123 is not active) and item 12842 >= 1
  label: chiefLog
  goto "Winterspring" 69.2 38.2 radius=20 optional
  optional
  use 12842
  accept 5123

step "TURN IN [High Chief Winterfall] to Donova Snowden." when (quest 5121 is active) and quest 5121 is complete
  label: chiefTurn
  goto "Winterspring" 31.3 45.2 radius=20 optional
  optional
  turnin 5121

step "TURN IN [The Final Piece] to Donova Snowden." when quest 5123 is active
  label: finalPieceTurn
  goto "Winterspring" 31.3 45.2 radius=20 optional
  optional
  turnin 5123

step "ACCEPT [Words of the High Chief] from Donova Snowden; carry to Kelek Skykeeper in Felwood." when quest 5123 is completed and quest 5128 is not completed and quest 5128 is not active
  label: wordsChief
  goto "Winterspring" 31.3 45.2 radius=20 optional
  optional
  accept 5128

step "Ride through Timbermaw Hold into Felwood and continue to Bloodvenom Post."
  label: lastFelwood
  goto "Felwood" 64.8 8.1 radius=20

step "TURN IN [Wild Guardians] to Trull Failbane." when (quest 4721 is active) and quest 4721 is complete
  label: book0061
  goto "Felwood" 34.7 52.8 radius=20 optional
  turnin 4721

step "TURN IN [Guarding Secrets] to Trull Failbane." when quest 4882 is active
  label: book0062
  goto "Felwood" 34.7 52.8 radius=20 optional
  turnin 4882

step "ACCEPT [Guarding Secrets] from Trull Failbane; carry to Nara Wildmane in Thunder Bluff." when quest 4882 is completed and quest 4883 is not completed and quest 4883 is not active
  label: book0063
  goto "Felwood" 34.7 52.8 radius=20 optional
  accept 4883

step "With the Cenarion Beacon in your bags, kill corrupted bears and wolves for 6 Corrupted Soul Shards during this southbound ride." when (quest 5887 is active and quest 5887 is not complete) or (quest 4108 is active and quest 4108 is not complete)
  label: book0065
  goto "Felwood" 49 80 radius=20
  complete 5887 when quest 5887 is active
  complete 4108 when quest 4108 is active

step "Collect 6 Corrupted Soul Shards with your Cenarion Beacon on the way south." when quest 4102 is completed and quest 5887 is not active and quest 5887 is not completed and quest 4108 is not active and quest 4108 is not completed and item 11515 < 6
  label: salve_shards_south
  optional
  goto "Felwood" 49 80 radius=20 optional
  collect 11515 count=6
  note: Hunt corrupted wildlife as you travel. Skip this trade if you have no Beacon.

step "TURN IN [Words of the High Chief] to Kelek Skykeeper." when quest 5128 is active
  label: wordsTurn
  goto "Felwood" 51.1 81.8 radius=20 optional
  optional
  turnin 5128

step "ACCEPT [A Sampling of Putrescence] from Kelek Skykeeper." when game is forever and level >= 48 and quest 86577 is not completed and quest 86577 is not active
  label: forever86577accept
  goto "Felwood" 51.1 81.8 radius=20 optional
  accept 86577

step "Collect 8 Putrescent Bear Organs. Loot wolves along the way." when game is forever and quest 86577 is active
  label: forever86577target1
  goto "Felwood" 49 80 radius=20 optional
  complete 86577 objective=1

step "Finish collecting 10 Putrescent Wolf Organs." when game is forever and quest 86577 is active
  label: forever86577complete
  goto "Felwood" 50 80 radius=20 optional
  complete 86577 objective=2

step "TURN IN [A Sampling of Putrescence] to Kelek Skykeeper." when (game is forever and quest 86577 is active) and quest 86577 is complete
  label: forever86577turnin
  goto "Felwood" 51.1 81.8 radius=20 optional
  turnin 86577

step "ACCEPT [The Source of the Corruption] from Greta Mosshoof." when game is forever and quest 91952 is not active and quest 91952 is not completed and level >= 55
  label: hyjal
  optional
  goto "Felwood" 51.21 82.11 radius=20 optional
  accept 91952
  note: Optional. Deliver this to Ketharas in Hyjal at 73.3, 81.9 during Chapter 26a.

step "TURN IN [Linken's Memory] to Eridan Bluewind." when quest 3942 is active
  label: book0072
  goto "Felwood" 51.3 81.5 radius=20 optional
  turnin 3942

step "ACCEPT [Silver Heart] from Eridan Bluewind." when quest 3942 is completed and quest 4084 is not completed and quest 4084 is not active
  label: book0073
  goto "Felwood" 51.3 81.5 radius=20 optional
  accept 4084

step "KILL Felwood bears and wolves for 11 Silvery Claws." when quest 4084 is active
  label: book0074
  goto "Felwood" 49 80 radius=20 optional
  collect 11172 count=11 for=4084

step "ACCEPT [Salve via Hunting] from Maybess Riverbreeze if offered." when quest 4102 is completed and quest 5887 is not active and quest 5887 is not completed and quest 4108 is not active and quest 4108 is not completed and item 11515 >= 6
  label: salve_shards_trade
  optional
  goto "Felwood" 46.7 83.1 radius=20 optional
  accept 5887
  note: Trade the shards now. SKIP repeatable [Salve via Hunting].

step "TURN IN the first [Salve via Hunting] to Maybess Riverbreeze." when quest 5887 is active and quest 5887 is complete
  label: book0066
  goto "Felwood" 46.7 83.1 radius=20 optional
  turnin 5887

step "TURN IN [Salve via Hunting] to Maybess Riverbreeze if the repeatable quest is already complete." when quest 4108 is active and quest 4108 is complete
  label: cp74_salve_repeat_turnin
  goto "Felwood" 46.7 83.1 radius=20 optional
  turnin 4108

step "KILL Irontree Wanderers or Stompers for 1 Irontree Heart." when quest 4084 is active
  label: irontreeHeart
  goto "Felwood" 56 20 radius=20 optional
  collect 11173 count=1 for=4084

step "TURN IN [Silver Heart] to Eridan Bluewind." when quest 4084 is active
  label: book0075
  goto "Felwood" 51.3 81.5 radius=20 optional
  turnin 4084

step "ACCEPT [Aquementas] from Eridan Bluewind." when quest 4084 is completed and quest 4005 is not completed and quest 4005 is not active
  label: aquementasAccept
  goto "Felwood" 51.3 81.5 radius=20 optional
  accept 4005

step "FLY Bloodvenom Post to Gadgetzan if Aquementas is active. Keep the required quest materials in your bags." when quest 4005 is active
  label: southFlyFinal
  goto "Felwood" 34.4 54 radius=20 optional
  fly "Gadgetzan"

step "At the stone circle in Lost Rigger Cove, use the Book of Aquor to summon Aquementas with the supplied materials. Stay in the circle until the Silver Totem is received; avoid the elemental if unsafe." when quest 4005 is active
  label: book0076
  goto "Tanaris" 74 48 radius=20
  use 11169
  complete 4005 when quest 4005 is active

step "Return to Gadgetzan and fly to Marshal's Refuge." when quest 4005 is active
  label: aquementasFly
  goto "Tanaris" 51.6 25.5 radius=20 optional
  fly "Marshal's Refuge"

step "TURN IN [Aquementas] to J.D. Collie at Marshal's Refuge, NOT Eridan Bluewind." when (quest 4005 is active) and quest 4005 is complete
  label: book0077
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  turnin 4005

step "ACCEPT [Linken's Adventure] from J.D. Collie." when quest 4005 is completed and quest 3961 is not completed and quest 3961 is not active
  label: linkAdventureAccept
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  accept 3961

step "TURN IN [Linken's Adventure] to Linken." when quest 3961 is active
  label: book0078
  goto "Un'Goro Crater" 44.7 8.1 radius=20 optional
  turnin 3961

step "SKIP [It's Dangerous to Go Alone] on the solo route. Elite Blazerunner." when quest 3961 is completed and quest 3962 is not completed and quest 3962 is not active
  label: linkFinal
  goto "Un'Goro Crater" 44.7 8.1 radius=20 optional
  optional
  note: Accept manually only if you choose this detour.

step "Use your nearest learned Horde flight path to travel to Orgrimmar. Follow Chapter 24 for the crossing to Eastern Kingdoms. Keep delivery quests in your log."
  label: nextChapter
  note: Chapter 24 handoff
]])
