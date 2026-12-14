ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 92020 "Hol'anyee's Big Book of Big Lizards"
  quest 5527 "A Reliquary of Purity"
  quest 6606 "A Little Luck"
  quest 3791 "The Mystery of Morrowgrain"
  quest 3788 "Jonespyre's Request"
  quest 3787 "Jonespyre's Request"
  quest 6762 "Rabine Saturna"
  quest 977 "Are We There, Yeti?"
  quest 978 "Moontouched Wildkin"
  quest 979 "Find Ranshalla"
  quest 980 "The New Springs"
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
  quest 4005 "Aquementas"
  quest 4084 "Silver Heart"
  quest 4808 "Felnok Steelspring"
  quest 4809 "Chillwind Horns"
  quest 4810 "Return to Tinkee"
  quest 4842 "Strange Sources"
  quest 4861 "Enraged Wildkin"
  quest 4863 "Enraged Wildkin"
  quest 4864 "Enraged Wildkin"
  quest 5082 "Threat of the Winterfall"
  quest 5083 "Winterfall Firewater"
  quest 5084 "Falling to Corruption"
  quest 5085 "Mystery Goo"
  quest 5086 "Toxic Horrors"
  quest 5087 "Winterfall Runners"
  quest 5163 "Are We There, Yeti?"
  quest 5244 "The Ruins of Kel'Theril"
  quest 5245 "Troubled Spirits of Kel'Theril"
  quest 5248 "Tormented By the Past"
  quest 5249 "To Winterspring!"
  quest 5250 "Starfall"
  quest 5252 "Remorseful Highborne"
  quest 5253 "The Crystal of Zin-Malor"
  quest 6028 "The Everlook Report"
  quest 6030 "Duke Nicholas Zverenhoff"
  quest 6603 "Trouble in Winterspring!"
  quest 6604 "Enraged Wildkin"
  quest 8464 "Winterfall Activity"
  quest 8465 "Speak to Salfa"
  quest 8469 "Beads for Salfa"
  quest 8471 "Winterfall Ritual Totem"
  quest 86798 "Timbermaw Reinforcements"
  quest 86814 "Blackmaw Counter-Offensive"
  quest 87346 "Chieftain Bloodmaw"
  quest 92859 "Shroud of the Winter Wilds"
  zone 1444 "Feralas"
  zone 1440 "Ashenvale"
  zone 1439 "Darkshore"
  zone 1449 "Un'Goro Crater"
  zone 1446 "Tanaris"
  zone 1448 "Felwood"
  zone 1450 "Moonglade"
  zone 1452 "Winterspring"

guide a-33-winterspring
title: Chapter 33: Winterspring (53-56)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 53-56
version: 14
next: a-34-burning-steppes-blasted-lands

step "Meet Salfa outside the east tunnel exit."
  label: book1695
  goto "Winterspring" 27.73 34.5 radius=20
  note: Stay friendly with the Timbermaw. Save any Winterfall Spirit Beads.

step "TURN IN [Speak to Salfa] to Salfa." when quest 8465 is active
  label: salfa_intro
  goto "Winterspring" 27.73 34.5 radius=20 optional
  turnin 8465

step "ACCEPT [Winterfall Activity] from Salfa." when quest 8464 is not active and quest 8464 is not completed
  label: salfa_hunt
  goto "Winterspring" 27.73 34.5 radius=20 optional
  accept 8464
  note: Hunt the village east of Everlook first. Save the western Den Watchers for Donova.

step "Stay east on the road past the western camp."
  label: east_road
  goto "Winterspring" 31 35.6 radius=20

step "Follow the road toward Everlook. Stay south of Starfall."
  label: star_road
  goto "Winterspring" 53.1 34.7 radius=20
  note: Pick up the introductions in town before visiting Starfall and the hot springs. Keep at least ten quest slots open.

step "Enter Everlook and head for the Alliance flight master."
  label: book1719
  goto "Winterspring" 61 38 radius=20

step "Learn the Everlook flight path from Maethrya." when taxi "Everlook" is not known
  label: book1720
  goto "Winterspring" 62.33 36.61 radius=20 optional
  taxi "Everlook"
  note: Use the hippogryph master on the east side of town.

step "Set your hearthstone with Innkeeper Vizzie."
  label: book1721
  goto "Winterspring" 61.36 38.84 radius=20 optional
  hearth set="Everlook"
  note: Save it for the return from the southern circuit.

step "ACCEPT [The Everlook Report] from Gregor Greystone." when quest 6028 is not active and quest 6028 is not completed
  label: book1724
  goto "Winterspring" 61.35 38.97 radius=20 optional
  accept 6028
  note: Keep the report for Chillwind Camp in Chapter 35.

step "ACCEPT [Duke Nicholas Zverenhoff] from Gregor Greystone." when quest 6030 is not active and quest 6030 is not completed
  label: book1725
  goto "Winterspring" 61.35 38.97 radius=20 optional
  accept 6030
  note: Keep this for Light's Hope Chapel in Chapter 36.

step "ACCEPT [Trouble in Winterspring!] from Meggi Peppinrocker." when quest 6603 is not active and quest 6603 is not completed and quest 5082 is not active and quest 5082 is not completed
  label: book1723
  goto "Winterspring" 60.66 38.17 radius=20 optional
  accept 6603

step "ACCEPT [Enraged Wildkin] from Harlo Wigglesworth." when quest 6604 is not active and quest 6604 is not completed and level >= 53 and quest 4861 is not active and quest 4861 is not completed
  label: harlo
  goto "Winterspring" 61.12 38.43 radius=20 optional
  accept 6604

step "ACCEPT [A Little Luck] from Harlo Wigglesworth." when zone is "Winterspring" and level >= 55 and quest 6606 is not active and quest 6606 is not completed
  label: spf15_6606a
  goto "Winterspring" 61.12 38.43 radius=20 optional
  accept 6606

step "TURN IN [A Little Luck] to Witch Doctor Mau’ari." when zone is "Winterspring" and quest 6606 is active
  label: spf15_6606t
  goto "Winterspring" 61.92 38.3 radius=20 optional
  turnin 6606

step "TURN IN [Felnok Steelspring] to Felnok Steelspring." when quest 4808 is active
  label: felnok
  goto "Winterspring" 61.63 38.61 radius=20 optional
  turnin 4808

step "ACCEPT [Chillwind Horns] from Felnok Steelspring." when quest 4809 is not active and quest 4809 is not completed and quest 4808 is completed
  label: horns
  goto "Winterspring" 61.63 38.61 radius=20 optional
  accept 4809

step "ACCEPT [Are We There, Yeti?] from Umi Rumplesnicker." when quest 3783 is not active and quest 3783 is not completed
  label: book1722
  goto "Winterspring" 60.88 37.62 radius=20 optional
  accept 3783
  note: SKIP [Ursius of the Shardtooth] and [Luck Be With You]. Both involve elites.

step "ACCEPT [Shroud of the Winter Wilds] from Evie Whirlbrew." when game is forever and quest 92859 is not active and quest 92859 is not completed and level >= 55
  label: foreverShroudAccept
  optional
  goto "Winterspring" 60.75 37.78 radius=20 optional
  accept 92859
  note: Keep the potion for Darkwhisper Gorge in Chapter 36a.

step "Hunt chimaeras and owls north of Everlook." when game is forever and quest 92859 is active and quest 92859 is not complete
  label: foreverShroudObjective
  goto "Winterspring" 62.2 31.6 radius=20 optional
  complete 92859 objective=1 when quest 92859 is active
  > Loot 5 chimaera furs.
  complete 92859 objective=2 when quest 92859 is active
  > Loot 5 Winterspring Owl Feathers.
  note: Kill ordinary owls and screechers. Owlbeasts do not count. Save any Uncracked Chillwind Horns.

step "Finish the Chillwind hunt." when quest 4809 is active and quest 4809 is not complete
  label: horn_hunt
  goto "Winterspring" 57.36 39.99 radius=20 optional
  complete 4809
  > Loot 8 Uncracked Chillwind Horns from Fledgling Chillwinds along the road west of Everlook.

step "TURN IN [Shroud of the Winter Wilds] to Evie Whirlbrew." when game is forever and quest 92859 is active and quest 92859 is complete
  label: foreverShroudTurn
  goto "Winterspring" 60.75 37.78 radius=20 optional
  turnin 92859
  note: SKIP the repeat Shroud of the Winter Wilds if you already have the potion.

step "TURN IN [Chillwind Horns] to Felnok Steelspring." when quest 4809 is active and quest 4809 is complete
  label: horn_return
  goto "Winterspring" 61.63 38.61 radius=20 optional
  turnin 4809

step "ACCEPT [Return to Tinkee] from Felnok Steelspring." when quest 4810 is not active and quest 4810 is not completed and quest 4809 is completed
  label: tinkee
  goto "Winterspring" 61.63 38.61 radius=20 optional
  accept 4810
  note: Carry this to Flame Crest in Chapter 34.

step "Clear the edge of Winterfall Village." when quest 8464 is active and quest 8464 is not complete
  label: grouped_book1752
  goto "Winterspring" 67.2 37.5 radius=20 optional
  complete 8464 objective=1 when quest 8464 is active
  > Kill 8 Winterfall Shaman.
  complete 8464 objective=3 when quest 8464 is active
  > Kill 8 Winterfall Ursa.
  note: Avoid the elite High Chief. Loot every kill for the totem and flask.

step "Hunt Winterfall furbolgs for the Winterfall Ritual Totem." when quest 8471 is not active and quest 8471 is not completed and item 20742 < 1
  label: book1755
  goto "Winterspring" 67.2 37.5 radius=20 optional
  collect 20742 count=1
  note: Keep looting until the starter drops.

step "ACCEPT [Winterfall Ritual Totem] from the Winterfall Ritual Totem." when quest 8471 is not active and quest 8471 is not completed and item 20742 >= 1
  label: book1756
  use 20742
  accept 8471

step "Hunt yetis on the slopes of Ice Thistle Hills." when quest 3783 is active and quest 3783 is not complete
  label: book1735
  goto "Winterspring" 67.4 42.3 radius=20 optional
  complete 3783
  > Loot 10 Thick Yeti Fur.
  note: Work the slopes outside the cave and return to town.

step "TURN IN [Are We There, Yeti?] to Umi Rumplesnicker." when quest 3783 is active and quest 3783 is complete
  label: book1736
  goto "Winterspring" 60.88 37.62 radius=20 optional
  turnin 3783

step "ACCEPT [Are We There, Yeti?] from Umi Rumplesnicker." when quest 977 is not active and quest 977 is not completed and quest 3783 is completed
  label: book1737
  goto "Winterspring" 60.88 37.62 radius=20 optional
  accept 977

step "Hunt Ice Thistle Matriarchs and Patriarchs." when quest 977 is active and quest 977 is not complete
  label: book1738
  goto "Winterspring" 64.8 40.5 radius=20 optional
  complete 977
  > Loot 2 Pristine Yeti Horns.
  note: Sweep east along the outer slope toward 68, 41. Leave the younger yetis alone.

step "TURN IN [Are We There, Yeti?] to Umi Rumplesnicker." when quest 977 is active and quest 977 is complete
  label: book1739
  goto "Winterspring" 60.88 37.62 radius=20 optional
  turnin 977

step "ACCEPT [Are We There, Yeti?] from Umi Rumplesnicker." when quest 5163 is not active and quest 5163 is not completed and quest 977 is completed
  label: book1740
  goto "Winterspring" 60.88 37.62 radius=20 optional
  accept 5163

step "Target Legacki and use Umi's Mechanical Yeti." when quest 5163 is active and quest 5163 is not complete
  label: book1741
  goto "Winterspring" 61.54 38.61 radius=20 optional
  use 12928
  complete 5163 objective=1
  > Scare Legacki.
  note: Keep the yeti until you return to Umi.

step "TURN IN [To Winterspring!] to Wynd Nightchaser." when quest 5249 is active
  label: book1726
  goto "Winterspring" 51.97 30.39 radius=20 optional
  turnin 5249

step "TURN IN [Starfall] to Wynd Nightchaser." when quest 5250 is active
  label: alternate
  goto "Winterspring" 51.97 30.39 radius=20 optional
  turnin 5250

step "ACCEPT [The Ruins of Kel'Theril] from Wynd Nightchaser." when quest 5244 is not active and quest 5244 is not completed
  label: book1727
  goto "Winterspring" 51.97 30.39 radius=20 optional
  accept 5244

step "TURN IN [The Ruins of Kel'Theril] to Jaron Stoneshaper." when quest 5244 is active
  label: book1728
  goto "Winterspring" 52.14 30.43 radius=20 optional
  turnin 5244

step "ACCEPT [Troubled Spirits of Kel'Theril] from Jaron Stoneshaper." when quest 5245 is not active and quest 5245 is not completed and quest 5244 is completed
  label: book1729
  goto "Winterspring" 52.14 30.43 radius=20 optional
  accept 5245
  note: Keep all four fragments for Aurora Skycaller in Chapter 36.

step "TURN IN [Enraged Wildkin] to Jaron Stoneshaper." when quest 6604 is active
  label: harlo_end
  goto "Winterspring" 52.14 30.43 radius=20 optional
  turnin 6604

step "ACCEPT [Enraged Wildkin] from Jaron Stoneshaper." when quest 4861 is not active and quest 4861 is not completed and level >= 53
  label: book1730
  goto "Winterspring" 52.14 30.43 radius=20 optional
  accept 4861

step "TURN IN [Tormented By the Past] to the Remorseful Highborne." when quest 5248 is active
  label: highborne
  goto "Winterspring" 56.1 44.4 radius=20 optional
  turnin 5248

step "ACCEPT [Remorseful Highborne] from the Remorseful Highborne." when quest 5252 is not active and quest 5252 is not completed and quest 5248 is completed
  label: remorse
  goto "Winterspring" 56.1 44.4 radius=20 optional
  accept 5252
  note: Take the crystal back to Wynd on the final Starfall visit.

step "Use Jaron's Pick at the Highborne Relic." when quest 5245 is active and quest 5245 is not complete
  label: grouped_book1731
  goto "Winterspring" 55.14 42.98 radius=20 optional
  use 12891
  complete 5245 objective=1
  > Loot relic fragment 1.
  note: Stand beside the relic and loot the fragment before moving on.

step "Use Jaron's Pick at the Highborne Relic." when quest 5245 is active and quest 5245 is not complete
  label: book1732
  goto "Winterspring" 53.31 43.44 radius=20 optional
  use 12891
  complete 5245 objective=3
  > Loot relic fragment 3.
  note: Stand beside the relic and loot the fragment before moving on.

step "Use Jaron's Pick at the Highborne Relic." when quest 5245 is active and quest 5245 is not complete
  label: book1733
  goto "Winterspring" 52.42 41.5 radius=20 optional
  use 12891
  complete 5245 objective=4
  > Loot relic fragment 4.
  note: Stand beside the relic and loot the fragment before moving on.

step "Use Jaron's Pick at the Highborne Relic." when quest 5245 is active and quest 5245 is not complete
  label: book1734
  goto "Winterspring" 50.88 41.72 radius=20 optional
  use 12891
  complete 5245 objective=2
  > Loot relic fragment 2.
  note: Stand beside the relic and loot the fragment before moving on.

step "Gather feathers around the snowy owlbeast grounds." when quest 978 is active and quest 978 is not complete
  label: wildkin_feathers
  goto "Winterspring" 35.23 43.45 radius=20 optional
  complete 978
  > Collect 10 Moontouched Feathers.
  note: Return these to Erelas Ambersky on your next visit to Rut'theran Village.

step "TURN IN [It's a Secret to Everybody] to Donova Snowden." when quest 3908 is active
  label: book1696
  goto "Winterspring" 31.27 45.16 radius=20 optional
  turnin 3908

step "ACCEPT [The Videre Elixir] from Donova Snowden." when quest 3909 is not active and quest 3909 is not completed and quest 3908 is completed and softcore
  label: videre
  optional
  goto "Winterspring" 31.27 45.16 radius=20 optional
  accept 3909
  note: Optional Linken detour through Feralas. The later graveyard quest can require dying. Choose Next to pass.

step "TURN IN [The New Springs] to Donova Snowden." when quest 980 is active
  label: book1697
  goto "Winterspring" 31.27 45.16 radius=20 optional
  turnin 980

step "ACCEPT [Strange Sources] from Donova Snowden." when quest 4842 is not active and quest 4842 is not completed and quest 980 is completed
  label: book1698
  goto "Winterspring" 31.27 45.16 radius=20 optional
  accept 4842

step "TURN IN [Trouble in Winterspring!] to Donova Snowden." when quest 6603 is active
  label: spf33_6603_turnin
  goto "Winterspring" 31.27 45.16 radius=20 optional
  turnin 6603

step "ACCEPT [Threat of the Winterfall] from Donova Snowden." when quest 5082 is not active and quest 5082 is not completed and quest 6603 is completed
  label: book1699
  goto "Winterspring" 31.27 45.16 radius=20 optional
  accept 5082

step "Hunt the western Winterfall camp for Donova and Salfa." when (quest 5082 is active and quest 5082 is not complete) or (quest 8464 is active and quest 8464 is not complete)
  label: grouped_book1700
  goto "Winterspring" 31 35.6 radius=20 optional
  complete 5082 objective=1 when quest 5082 is active
  > Kill 8 Winterfall Pathfinders.
  complete 5082 objective=2 when quest 5082 is active
  > Kill 8 Winterfall Den Watchers.
  complete 8464 objective=2 when quest 8464 is active
  > The same 8 Den Watchers count for Salfa.
  complete 5082 objective=3 when quest 5082 is active
  > Kill 8 Winterfall Totemics.
  note: Save the Empty Firewater Flask and Winterfall Spirit Beads.

step "Hunt Winterfall furbolgs for the Empty Firewater Flask." when quest 5083 is not active and quest 5083 is not completed and item 12771 < 1
  label: flask
  goto "Winterspring" 31 35.6 radius=20 optional
  collect 12771 count=1
  note: Keep looting until the starter drops.

step "ACCEPT [Winterfall Firewater] from the Empty Firewater Flask." when quest 5083 is not active and quest 5083 is not completed and item 12771 >= 1
  label: book1703
  use 12771
  accept 5083

step "TURN IN [Threat of the Winterfall] to Donova Snowden." when quest 5082 is active and quest 5082 is complete
  label: book1708
  goto "Winterspring" 31.27 45.16 radius=20 optional
  turnin 5082

step "TURN IN [Winterfall Firewater] to Donova Snowden." when quest 5083 is active and quest 5083 is complete
  label: book1710
  goto "Winterspring" 31.27 45.16 radius=20 optional
  turnin 5083

step "ACCEPT [Falling to Corruption] from Donova Snowden." when quest 5084 is not active and quest 5084 is not completed and quest 5083 is completed
  label: book1711
  goto "Winterspring" 31.27 45.16 radius=20 optional
  accept 5084

step "TURN IN [Winterfall Activity] to Salfa." when quest 8464 is active and quest 8464 is complete
  label: book1764
  goto "Winterspring" 27.73 34.5 radius=20 optional
  turnin 8464
  note: If below Neutral, trade five Winterfall Spirit Beads at a time or hunt more furbolgs for Kernda.

step "ACCEPT [Beads for Salfa] from Salfa." when quest 8469 is not active and quest 8469 is not completed and quest 8464 is completed and item 21383 >= 5
  label: beads
  optional
  goto "Winterspring" 27.73 34.5 radius=20 optional
  accept 8469
  note: Optional reputation. Save five beads for this hand-in.

step "TURN IN [Beads for Salfa] to Salfa." when quest 8469 is active and item 21383 >= 5
  label: beads_end
  goto "Winterspring" 27.73 34.5 radius=20 optional
  turnin 8469
  note: SKIP further bead turn-ins once Neutral unless you want more reputation.

step "Enter Timbermaw Hold at Salfa." when quest 5084 is active or (game is forever and (quest 86798 is active or (quest 86798 is completed and quest 87346 is not active and quest 87346 is not completed) or quest 87346 is active)) or quest 8471 is active
  label: pot_west
  goto "Winterspring" 27.73 34.5 radius=20

step "Follow the tunnel to Kernda at the central fork." when quest 5084 is active or (game is forever and (quest 86798 is active or (quest 86798 is completed and quest 87346 is not active and quest 87346 is not completed) or quest 87346 is active)) or quest 8471 is active
  label: pot_fork
  goto "Felwood" 65.4 2.6 radius=20
  note: Stay on the main passage. Leave the Timbermaw alone.

step "TURN IN [Winterfall Ritual Totem] to Kernda." when quest 8471 is active and rep 576 >= neutral
  label: book1759
  goto "Felwood" 65.4 2.6 radius=20 optional
  turnin 8471

step "TURN IN [Timbermaw Reinforcements] to Gorn One Eye." when game is forever and quest 86798 is active
  label: reinforce
  goto "Felwood" 65.2 2.7 radius=20 optional
  turnin 86798

step "ACCEPT [Chieftain Bloodmaw] from Gorn One Eye." when game is forever and quest 87346 is not active and quest 87346 is not completed and quest 86798 is completed
  label: forever87346accept
  goto "Felwood" 65.2 2.7 radius=20 optional
  accept 87346

step "Take the southern passage to Nafien in Felwood." when quest 5084 is active or (game is forever and quest 87346 is active and quest 87346 is not complete)
  label: nafien
  goto "Felwood" 64.8 8.1 radius=20

step "Defeat Chieftain Bloodmaw in the Deadwood camp." when game is forever and quest 87346 is active and quest 87346 is not complete
  label: forever87346objective
  goto "Felwood" 62.7 7.63 radius=20 optional
  complete 87346 objective=1
  > Loot Bloodmaw's Basher.

step "TURN IN [Falling to Corruption] to the Deadwood Cauldron." when quest 5084 is active
  label: book1712
  goto "Felwood" 60.2 5.8 radius=20 optional
  turnin 5084

step "ACCEPT [Mystery Goo] from the Deadwood Cauldron." when quest 5085 is not active and quest 5085 is not completed and quest 5084 is completed
  label: book1713
  goto "Felwood" 60.2 5.8 radius=20 optional
  accept 5085

step "Go back into the tunnel past Nafien." when quest 5085 is active or (game is forever and quest 87346 is active)
  label: pot_return
  goto "Felwood" 64.8 8.1 radius=20

step "Follow the passage to the central junction." when quest 5085 is active or (game is forever and quest 87346 is active)
  label: pot_junction
  goto "Felwood" 65.4 2.6 radius=20

step "TURN IN [Chieftain Bloodmaw] to Gorn One Eye." when game is forever and quest 87346 is active and quest 87346 is complete
  label: forever87346turnin
  goto "Felwood" 65.2 2.7 radius=20 optional
  turnin 87346

step "SKIP [Blackmaw Counter-Offensive] from Gorn One Eye. Prince Halanox is elite." when game is forever and quest 86814 is not active and quest 86814 is not completed and quest 87346 is completed
  label: counter
  optional
  goto "Felwood" 65.2 2.7 radius=20 optional
  note: Leave the Azshara hunt for a group.

step "Follow the east branch out to Winterspring." when zone is "Felwood"
  label: pot_exit
  goto "Winterspring" 27.73 34.5 radius=20

step "TURN IN [Mystery Goo] to Donova Snowden." when quest 5085 is active
  label: book1714
  goto "Winterspring" 31.27 45.16 radius=20 optional
  turnin 5085

step "ACCEPT [Toxic Horrors] from Donova Snowden." when quest 5086 is not active and quest 5086 is not completed and quest 5085 is completed
  label: book1715
  goto "Winterspring" 31.27 45.16 radius=20 optional
  accept 5086

step "Enter Timbermaw Hold at Salfa." when (quest 5086 is active and quest 5086 is not complete) or (quest 3909 is active and quest 3909 is not complete)
  label: toxic_west
  goto "Winterspring" 27.73 34.5 radius=20

step "Follow the tunnel to Kernda at the central fork." when (quest 5086 is active and quest 5086 is not complete) or (quest 3909 is active and quest 3909 is not complete)
  label: toxic_fork
  goto "Felwood" 65.4 2.6 radius=20
  note: Stay on the main passage. Leave the Timbermaw alone.

step "Take the south branch past Nafien." when (quest 5086 is active and quest 5086 is not complete) or (quest 3909 is active and quest 3909 is not complete)
  label: toxic_pass
  goto "Felwood" 64.8 8.1 radius=20

step "Ride south to Talonbranch Glade." when (quest 5086 is active and quest 5086 is not complete) or (quest 3909 is active and quest 3909 is not complete)
  label: talon_road
  goto "Felwood" 62.5 24.2 radius=20

step "Ride west to Irontree Woods and hunt Toxic Horrors." when quest 5086 is active and quest 5086 is not complete
  label: book1716
  goto "Felwood" 49.7 25 radius=20 optional
  complete 5086
  > Loot 3 Toxic Horror Droplets.
  note: Stay near the pools. Return to Talonbranch Glade for the optional Feralas flight.

step "Return to Mishellena at Talonbranch Glade." when quest 3909 is active and quest 3909 is not complete
  label: feralas_fp
  goto "Felwood" 62.5 24.2 radius=20

step "FLY to Feathermoon Stronghold."
  label: feralas
  requires: feralas_fp
  fly "Feathermoon Stronghold" when zone is not "Feralas"
  enter "Feralas"
  note: Connect through Astranaar if necessary.

step "Ride the ferry east to the mainland dock." when quest 3909 is active and quest 3909 is not complete
  label: ferry
  goto "Feralas" 44.6 43.4 radius=20

step "Buy Bait from Gregan Brewspewer." when quest 3909 is active and quest 3909 is not complete and item 11242 < 1 and item 11141 < 1
  label: bait
  goto "Feralas" 45.1 25.6 radius=20 optional
  collect 11141 count=1

step "Lure Miblon Snarltooth away from the doorway." when quest 3909 is active and quest 3909 is not complete and item 11242 < 1
  label: root
  goto "Feralas" 44.6 10.5 radius=20 optional
  use 11141
  collect 11242 count=1
  note: Place the bait outside the door. Go inside as he moves and loot the Evoroot.

step "Trade the Evoroot to Gregan Brewspewer." when quest 3909 is active and quest 3909 is not complete
  label: elixir
  goto "Feralas" 45.1 25.6 radius=20 optional
  complete 3909
  > Receive the Videre Elixir (11243).
  note: Hand in the Evoroot to Gregan (exchange quest 4041); do not leave until the elixir is received.

step "Return to the mainland dock and board the ferry." when zone is "Feralas" and quest 3909 is active
  label: dock
  goto "Feralas" 44.6 43.4 radius=20

step "ACCEPT [Jonespyre's Request] from Innkeeper Shyria." when zone is "Feralas" and quest 3781 is completed and quest 3791 is not active and quest 3791 is not completed and quest 3787 is not active and quest 3787 is not completed and quest 3788 is not active and quest 3788 is not completed
  label: a33_jones
  goto "Feralas" 30.97 43.49 radius=20 optional
  accept 3788

step "TURN IN [Jonespyre's Request] to Quintis Jonespyre." when zone is "Feralas" and quest 3787 is active
  label: a33_jones_sw
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3787

step "TURN IN [Jonespyre's Request] to Quintis Jonespyre." when zone is "Feralas" and quest 3788 is active
  label: a33_jones_t
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3788

step "ACCEPT [The Mystery of Morrowgrain] from Quintis Jonespyre." when zone is "Feralas" and quest 3781 is completed and item 11040 >= 10 and quest 3791 is not active and quest 3791 is not completed
  label: a33_morrowgrain
  optional
  goto "Feralas" 32.45 43.79 radius=20 optional
  accept 3791

step "TURN IN [The Mystery of Morrowgrain] to Quintis Jonespyre." when zone is "Feralas" and item 11040 >= 10 and quest 3791 is active
  label: a33_grain_t
  optional
  goto "Feralas" 32.45 43.79 radius=20 optional
  turnin 3791

step "Cross to Feathermoon and reach the flight master." when zone is "Feralas" and quest 3909 is active
  label: fel_return_fp
  goto "Feralas" 30.2 43.2 radius=20

step "FLY to Talonbranch Glade."
  label: fel_return
  requires: fel_return_fp
  fly "Talonbranch Glade" when zone is not "Felwood"
  enter "Felwood"

step "Enter Timbermaw Hold beside Nafien." when quest 5086 is active or quest 3909 is active
  label: toxic_south
  goto "Felwood" 64.8 8.1 radius=20

step "Return to the central fork inside the hold." when quest 5086 is active or quest 3909 is active
  label: toxic_back
  goto "Felwood" 65.4 2.6 radius=20

step "Take the eastern passage back to Salfa." when quest 5086 is active or quest 3909 is active
  label: toxic_east
  goto "Winterspring" 27.73 34.5 radius=20
  note: Stay above the passage to Moonglade.

step "TURN IN [The Videre Elixir] to Donova Snowden." when quest 3909 is active and quest 3909 is complete
  label: vid_end
  goto "Winterspring" 31.27 45.16 radius=20 optional
  turnin 3909

step "ACCEPT [Meet at the Grave] from Donova Snowden." when quest 3912 is not active and quest 3912 is not completed and quest 3909 is completed and softcore
  label: grave
  optional
  goto "Winterspring" 31.27 45.16 radius=20 optional
  accept 3912
  note: Save the Videre Elixir until you reach the Gadgetzan graveyard.

step "TURN IN [Toxic Horrors] to Donova Snowden." when quest 5086 is active and quest 5086 is complete
  label: book1717
  goto "Winterspring" 31.27 45.16 radius=20 optional
  turnin 5086

step "ACCEPT [Winterfall Runners] from Donova Snowden." when quest 5087 is not active and quest 5087 is not completed and quest 5086 is completed
  label: book1718
  goto "Winterspring" 31.27 45.16 radius=20 optional
  accept 5087

step "Patrol the road east toward Everlook." when quest 5087 is active and quest 5087 is not complete
  label: book1757
  goto "Winterspring" 53.1 34.7 radius=20 optional
  complete 5087
  > Loot the Winterfall Crate from a Winterfall Runner.
  note: The runners travel together. Check back along the road if they have passed. Return the crate on the way to Moonglade.

step "ACCEPT [Shroud of the Winter Wilds] from Evie Whirlbrew." when game is forever and quest 92859 is not active and quest 92859 is not completed and level >= 55
  label: foreverShroudAccept_later
  optional
  goto "Winterspring" 60.75 37.78 radius=20 optional
  accept 92859
  note: Keep the potion for Darkwhisper Gorge in Chapter 36a.

step "Hunt chimaeras and owls north of Everlook." when game is forever and quest 92859 is active and quest 92859 is not complete
  label: foreverShroudObjective_later
  goto "Winterspring" 62.2 31.6 radius=20 optional
  complete 92859 objective=1 when quest 92859 is active
  > Loot 5 chimaera furs.
  complete 92859 objective=2 when quest 92859 is active
  > Loot 5 Winterspring Owl Feathers.
  note: Kill ordinary owls and screechers. Owlbeasts do not count. Save any Uncracked Chillwind Horns.

step "TURN IN [Shroud of the Winter Wilds] to Evie Whirlbrew." when game is forever and quest 92859 is active and quest 92859 is complete
  label: foreverShroudTurn_later
  goto "Winterspring" 60.75 37.78 radius=20 optional
  turnin 92859
  note: SKIP the repeat Shroud of the Winter Wilds if you already have the potion.

step "Leave Everlook south toward the Ice Thistle road." when quest 4861 is active or quest 4863 is active or (quest 4864 is active and quest 4864 is not complete) or quest 979 is active or (quest 4842 is active and quest 4842 is not complete)
  label: south_lake
  goto "Winterspring" 61 38 radius=20
  note: Stay on the main road south. Keep Lake Kel'Theril on your right.

step "TURN IN [Enraged Wildkin] to the Damaged Crate." when quest 4861 is active
  label: book1745
  goto "Winterspring" 58.99 59.79 radius=20 optional
  turnin 4861

step "ACCEPT [Enraged Wildkin] from the Damaged Crate." when quest 4863 is not active and quest 4863 is not completed and quest 4861 is completed
  label: book1746
  goto "Winterspring" 58.99 59.79 radius=20 optional
  accept 4863

step "TURN IN [Enraged Wildkin] to Jaron's Wagon." when quest 4863 is active
  label: book1747
  goto "Winterspring" 61.44 60.68 radius=20 optional
  turnin 4863

step "ACCEPT [Enraged Wildkin] from Jaron's Wagon." when quest 4864 is not active and quest 4864 is not completed and quest 4863 is completed
  label: book1748
  goto "Winterspring" 61.44 60.68 radius=20 optional
  accept 4864

step "Search beside Jaron's Wagon." when quest 4864 is active and quest 4864 is not complete
  label: grouped_book1749
  goto "Winterspring" 61.4 60.73 radius=20 optional
  complete 4864 objective=1
  > Loot Jaron's Supplies.

step "Hunt owlbeasts east of the wagon." when quest 4864 is active and quest 4864 is not complete
  label: book1750
  goto "Winterspring" 63.7 60.5 radius=20 optional
  complete 4864 objective=2
  > Loot the Blue-feathered Amulet.

step "TURN IN [Find Ranshalla] to Ranshalla." when quest 979 is active
  label: ranshalla
  goto "Winterspring" 63.1 59.5 radius=20 optional
  turnin 979
  note: SKIP [Guardians of the Altar]. It is a long escort with multiple stops.

step "Follow the road south to Darkwhisper Gorge." when quest 4842 is active and quest 4842 is not complete
  label: gorge
  goto "Winterspring" 60.96 71.68 radius=20
  note: Watch for elite patrols. Save the shrouding potion for Hyjal.

step "Approach the mouth of Darkwhisper Gorge." when quest 4842 is active and quest 4842 is not complete
  label: book1704
  goto "Winterspring" 59.81 74.15 radius=20 optional
  complete 4842
  > Discover Darkwhisper Gorge.
  note: Turn back as soon as you get credit. Stay clear of the demons.

step "Retrace the road north past the wagon." when quest 4842 is complete and zone is "Winterspring"
  label: gorge_back
  goto "Winterspring" 61.44 60.68 radius=20

step "Go to Maethrya in Everlook." when (quest 5163 is active and quest 5163 is not complete) or (softcore and quest 3912 is active)
  label: book1741a_fp
  goto "Winterspring" 62.33 36.61 radius=20

step "FLY to Gadgetzan."
  label: book1741a
  requires: book1741a_fp
  fly "Gadgetzan" when zone is not "Tanaris"
  enter "Tanaris"
  note: Use a connecting flight through southern Kalimdor if needed.

step "Target Sprinkle and use Umi's Mechanical Yeti." when quest 5163 is active and quest 5163 is not complete
  label: book1742
  goto "Tanaris" 51.1 26.9 radius=20 optional
  use 12928
  complete 5163 objective=2
  > Scare Sprinkle.
  note: Keep the yeti until you return to Umi.

step "Reach the graveyard southeast of Gadgetzan." when softcore and quest 3912 is active
  label: elixir_use
  goto "Tanaris" 53.9 29 radius=20
  note: The Videre Elixir can kill you. Use it only at the graveyard if you chose this quest.

step "Use the Videre Elixir at the graveyard, then travel north." when softcore and quest 3912 is active
  label: ghost_walk
  goto "Tanaris" 53.9 23.3 radius=20
  use 11243 when item 11243 >= 1
  note: Release if you die. Stay in spirit form until you speak with Gaeriyan north of town.

step "TURN IN [Meet at the Grave] to Gaeriyan." when quest 3912 is active and softcore
  label: meet
  goto "Tanaris" 53.9 23.3 radius=20 optional
  turnin 3912
  note: Look north of Gadgetzan. If the elixir made you a ghost, stay in spirit form until you accept the follow-up.

step "ACCEPT [A Grave Situation] from Gaeriyan." when quest 3913 is not active and quest 3913 is not completed and softcore and quest 3912 is completed
  label: situation
  goto "Tanaris" 53.9 23.3 radius=20 optional
  accept 3913

step "TURN IN [A Grave Situation] to the Conspicuous Gravestone." when quest 3913 is active and softcore
  label: stone
  goto "Tanaris" 53.9 29 radius=20 optional
  turnin 3913
  note: Return to your body and resurrect before using the stone.

step "ACCEPT [Linken's Sword] from the Conspicuous Gravestone." when quest 3914 is not active and quest 3914 is not completed and quest 3913 is completed
  label: sword
  goto "Tanaris" 53.9 29 radius=20 optional
  accept 3914

step "Go to Bera Stonehammer in Gadgetzan." when (quest 5163 is active and quest 5163 is not complete) or quest 3914 is active
  label: book1742a_fp
  goto "Tanaris" 51 29.3 radius=20

step "FLY to Marshal's Refuge."
  label: book1742a
  requires: book1742a_fp
  fly "Marshal's Refuge" when zone is not "Un'Goro Crater"
  enter "Un'Goro Crater"
  note: If the flight is missing, use the southwest pass from Tanaris and descend the ramp at Un'Goro 71.6, 76. Follow the crater rim north.

step "ACCEPT [Hol'anyee's Big Book of Big Lizards] from Hol'anyee Marshal." when zone is "Un'Goro Crater" and game is forever and quest 92020 is not active and quest 92020 is not completed and level >= 55
  label: a33_hyjal_book_first
  optional
  goto "Un'Goro Crater" 43.89 7.24 radius=20 optional
  accept 92020
  note: Optional. Deliver the book to Tiala Whitemane on Hyjal Summit during Chapter 36a.

step "Target Quixxil and use Umi's Mechanical Yeti." when quest 5163 is active and quest 5163 is not complete
  label: book1743
  goto "Un'Goro Crater" 43.7 9.6 radius=20 optional
  use 12928
  complete 5163 objective=3
  > Scare Quixxil.
  note: Keep the yeti until you return to Umi.

step "TURN IN [Linken's Sword] to Linken." when quest 3914 is active
  label: sword_end
  goto "Un'Goro Crater" 44.7 8.1 radius=20 optional
  turnin 3914

step "ACCEPT [A Gnome's Assistance] from Linken." when quest 3941 is not active and quest 3941 is not completed and quest 3914 is completed
  label: gnome
  goto "Un'Goro Crater" 44.7 8.1 radius=20 optional
  accept 3941

step "Enter the cave behind Marshal's Refuge." when quest 3941 is active
  label: jd_in
  goto "Un'Goro Crater" 43.7 7.2 radius=20
  note: Follow the passage north to J.D. Collie.

step "TURN IN [A Gnome's Assistance] to J.D. Collie." when quest 3941 is active
  label: gnome_end
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  turnin 3941

step "ACCEPT [Linken's Memory] from J.D. Collie." when quest 3942 is not active and quest 3942 is not completed and quest 3941 is completed
  label: memory
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  accept 3942

step "Retrace the passage south to the camp." when quest 3942 is active
  label: jd_out
  goto "Un'Goro Crater" 43.7 7.2 radius=20

step "Go to Gryfe at Marshal's Refuge." when quest 3942 is active
  label: ash_fp
  goto "Un'Goro Crater" 45.2 5.8 radius=20

step "FLY to Astranaar."
  label: ash
  requires: ash_fp
  fly "Astranaar" when zone is not "Ashenvale"
  enter "Ashenvale"

step "Follow the road east and turn north for Felwood." when quest 3942 is active
  label: ash_road
  goto "Ashenvale" 55.8 31.2 radius=20

step "TURN IN [Linken's Memory] to Eridan Bluewind." when quest 3942 is active
  label: memory_end
  goto "Felwood" 51.3 81.5 radius=20 optional
  turnin 3942

step "ACCEPT [Silver Heart] from Eridan Bluewind." when quest 4084 is not active and quest 4084 is not completed and quest 3942 is completed
  label: silver
  goto "Felwood" 51.3 81.5 radius=20 optional
  accept 4084

step "Hunt bears and wolves along the Felwood road." when quest 4084 is active and quest 4084 is not complete
  label: claws
  goto "Felwood" 49 80 radius=20 optional
  complete 4084 objective=1
  > Loot 11 Silvery Claws.

step "Stay on the main road north past Emerald Sanctuary." when quest 4084 is active and quest 4084 is not complete
  label: north_road
  goto "Felwood" 51.5 48 radius=20

step "Hunt Irontree Wanderers and Stompers." when quest 4084 is active and quest 4084 is not complete
  label: heart
  goto "Felwood" 48 23 radius=20 optional
  complete 4084 objective=2
  > Loot an Irontree Heart.
  note: Return south on the road.

step "TURN IN [Silver Heart] to Eridan Bluewind." when quest 4084 is active and quest 4084 is complete
  label: silver_end
  goto "Felwood" 51.3 81.5 radius=20 optional
  turnin 4084

step "ACCEPT [Aquementas] from Eridan Bluewind." when quest 4005 is not active and quest 4005 is not completed and quest 4084 is completed
  label: aqua
  goto "Felwood" 51.3 81.5 radius=20 optional
  accept 4005

step "Ride south into Ashenvale and west to Astranaar." when quest 4005 is active and quest 4005 is not complete
  label: tanaris_fp
  goto "Ashenvale" 34.4 48 radius=20

step "FLY to Gadgetzan."
  label: tanaris
  requires: tanaris_fp
  fly "Gadgetzan" when zone is not "Tanaris"
  enter "Tanaris"

step "Take the tunnel through the ridge into Lost Rigger Cove." when quest 4005 is active and quest 4005 is not complete
  label: rigger
  goto "Tanaris" 68.5 41.4 radius=20
  note: Open Eridan's Supplies and keep all three contents together.

step "Use the Book of Aquor inside the stone circle." when quest 4005 is active and quest 4005 is not complete
  label: circle
  goto "Tanaris" 70 50 radius=20 optional
  use 11169
  complete 4005
  > Obtain the Silver Totem of Aquementas.
  note: Stay in the circle until the totem appears. You can leave once you have it.

step "Go north and take the same tunnel back to the desert." when quest 4005 is complete and zone is "Tanaris"
  label: rigger_out
  goto "Tanaris" 68.5 41.4 radius=20

step "Go to Bera Stonehammer in Gadgetzan." when quest 4005 is complete and zone is "Tanaris"
  label: refuge_again_fp
  goto "Tanaris" 51 29.3 radius=20

step "FLY to Marshal's Refuge."
  label: refuge_again
  requires: refuge_again_fp
  fly "Marshal's Refuge" when zone is not "Un'Goro Crater"
  enter "Un'Goro Crater"
  note: If the flight is missing, use the southwest pass from Tanaris and descend the ramp at Un'Goro 71.6, 76. Follow the crater rim north.

step "ACCEPT [Hol'anyee's Big Book of Big Lizards] from Hol'anyee Marshal." when zone is "Un'Goro Crater" and game is forever and quest 92020 is not active and quest 92020 is not completed and level >= 55
  label: a33_hyjal_book_return
  optional
  goto "Un'Goro Crater" 43.89 7.24 radius=20 optional
  accept 92020
  note: Optional. Deliver the book to Tiala Whitemane on Hyjal Summit during Chapter 36a.

step "Enter the cave behind Marshal's Refuge." when quest 4005 is complete
  label: jd_again
  goto "Un'Goro Crater" 43.7 7.2 radius=20
  note: Follow the passage north to J.D. Collie.

step "TURN IN [Aquementas] to J.D. Collie." when quest 4005 is active and quest 4005 is complete
  label: aqua_end
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  turnin 4005

step "ACCEPT [Linken's Adventure] from J.D. Collie." when quest 3961 is not active and quest 3961 is not completed and quest 4005 is completed
  label: adventure
  goto "Un'Goro Crater" 41.9 2.7 radius=20 optional
  accept 3961

step "Follow the tunnel south to Marshal's Refuge." when quest 3961 is active
  label: jd_exit
  goto "Un'Goro Crater" 43.7 7.2 radius=20

step "TURN IN [Linken's Adventure] to Linken." when quest 3961 is active
  label: adventure_end
  goto "Un'Goro Crater" 44.7 8.1 radius=20 optional
  turnin 3961
  note: SKIP [It's Dangerous to Go Alone]. Blazerunner is elite.

step "Hearth to Everlook." when zone is "Un'Goro Crater"
  label: book1743a
  enter "Winterspring"
  use 6948
  note: If bound elsewhere or on cooldown, fly from Gryfe to Everlook. This step completes when you arrive in Winterspring, whether you hearth or fly.

step "TURN IN [Are We There, Yeti?] to Umi Rumplesnicker." when quest 5163 is active and quest 5163 is complete
  label: book1744
  goto "Winterspring" 60.88 37.62 radius=20 optional
  turnin 5163

step "TURN IN [Enraged Wildkin] to Jaron Stoneshaper." when quest 4864 is active and quest 4864 is complete
  label: book1751
  goto "Winterspring" 52.14 30.43 radius=20 optional
  turnin 4864

step "TURN IN [Remorseful Highborne] to Wynd Nightchaser." when quest 5252 is active
  label: remorse_end
  goto "Winterspring" 51.97 30.39 radius=20 optional
  turnin 5252

step "ACCEPT [The Crystal of Zin-Malor] from Wynd Nightchaser." when quest 5253 is not active and quest 5253 is not completed and quest 5252 is completed
  label: crystal
  goto "Winterspring" 51.97 30.39 radius=20 optional
  accept 5253
  note: Keep the crystal in your bags. Do not equip it. Chapter 36 visits Fandral on the way through Auberdine.

step "TURN IN [Winterfall Runners] to Donova Snowden." when quest 5087 is active and quest 5087 is complete
  label: book1758
  goto "Winterspring" 31.27 45.16 radius=20 optional
  turnin 5087
  note: Be ready for an ambush. SKIP [High Chief Winterfall] because the chief is elite.

step "TURN IN [Strange Sources] to Donova Snowden." when quest 4842 is active and quest 4842 is complete
  label: book1709
  goto "Winterspring" 31.27 45.16 radius=20 optional
  turnin 4842

step "Hunt western Winterfall furbolgs until level 54." when level < 54
  label: level54
  goto "Winterspring" 31 35.6 radius=20 optional
  grind 54
  note: Rabine offers Wasteland at 54. Ride west once you qualify.

step "Gather five more beads for Timbermaw reputation." when quest 8471 is active and rep 576 < neutral
  label: rep_reminder
  optional
  goto "Winterspring" 31 35.6 radius=20 optional
  collect 21383 count=5
  note: Hunt Winterfall furbolgs. Turn in five beads at a time with Salfa until Neutral. If you cannot turn them in, continue hunting for reputation.

step "Visit Salfa to trade your beads." when quest 8471 is active and rep 576 < neutral
  label: rep_salfa
  goto "Winterspring" 27.73 34.5 radius=20
  note: Repeat Beads for Salfa until Neutral. If still short, keep the totem and return later.

step "Enter Timbermaw Hold at Salfa."
  label: moon_west
  goto "Winterspring" 27.73 34.5 radius=20

step "Follow the tunnel to Kernda at the central fork."
  label: moon_fork
  goto "Felwood" 65.4 2.6 radius=20
  note: Stay on the main passage. Leave the Timbermaw alone.

step "TURN IN [Winterfall Ritual Totem] to Kernda." when quest 8471 is active and rep 576 >= neutral
  label: kernda_last
  goto "Felwood" 65.4 2.6 radius=20 optional
  turnin 8471

step "Take the lower branch to Moonglade and ride to Nighthaven."
  label: book1760
  goto "Moonglade" 51 45 radius=20
  note: Follow the road around Lake Elune'ara to the north shore.

step "TURN IN [Rabine Saturna] to Rabine Saturna." when zone is "Moonglade" and quest 6762 is active
  label: a33_rabine
  goto "Moonglade" 51.69 45.09 radius=20 optional
  turnin 6762

step "ACCEPT [A Reliquary of Purity] from Rabine Saturna." when zone is "Moonglade" and level >= 56 and quest 5527 is not active and quest 5527 is not completed
  label: spf16_a5527
  goto "Moonglade" 51.69 45.09 radius=20 optional
  accept 5527
  note: Keep this for Southwind Village in Silithus.

step "ACCEPT [Wasteland] from Rabine Saturna." when (quest 1124 is not active and quest 1124 is not completed and level >= 54) and (quest 1123 is completed or quest 6762 is completed)
  label: book1761
  goto "Moonglade" 51.7 45.1 radius=20 optional
  accept 1124
  note: Keep Wasteland for Silithus in Chapter 37.

step "Reach Sindrayl at the Alliance flight point."
  label: book1762
  goto "Moonglade" 48.1 67.3 radius=20
  taxi "Moonglade" when taxi "Moonglade" is not known
  note: Follow the road around the lake to the southwest. Use the Alliance flight master outside Nighthaven.

step "FLY to Auberdine."
  label: book1763
  requires: book1762
  fly "Auberdine" when zone is not "Darkshore"
  enter "Darkshore"
  note: Chapter 34 continues at the dock for Menethil Harbor.
]])
