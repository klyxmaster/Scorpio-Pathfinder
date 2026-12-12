ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 99128 "Slimy Menace"
  quest 99129 "A Man About a Murloc"
  quest 99130 "An Enticing Offer"
  quest 99131 "Baited for Success"
  quest 39 "Deliver Thomas' Report"
  quest 45 "Discover Rolf's Fate"
  quest 46 "Bounty on Murlocs"
  quest 71 "Report to Thomas"
  quest 88 "Princess Must Die!"
  quest 99127 "A Net Disaster"
  quest 99143 "Bottles and Baubles"
  zone 1429 "Elwynn Forest"
  quest 11 "Riverpaw Gnoll Bounty"
  quest 35 "Further Concerns"
  quest 37 "Find the Lost Guards"
  quest 40 "A Fishy Peril"
  quest 47 "Gold Dust Exchange"
  quest 52 "Protect the Frontier"
  quest 60 "Kobold Candles"
  quest 61 "Shipment to Stormwind"
  quest 62 "The Fargodeep Mine"
  quest 76 "The Jasperlode Mine"
  quest 83 "Red Linen Goods"
  quest 84 "Back to Billy"
  quest 85 "Lost Necklace"
  quest 86 "Pie for Billy"
  quest 87 "Goldtooth"
  quest 106 "Young Lovers"
  quest 107 "Note to William"
  quest 109 "Report to Gryan Stoutmantle"
  quest 111 "Speak with Gramma"
  quest 112 "Collecting Kelp"
  quest 114 "The Escape"
  quest 239 "Westbrook Garrison Needs Help!"
  quest 5545 "A Bundle of Trouble"
  quest 91775 "Book Return"
  quest 91777 "Rare Books"
  quest 59 "Cloth and Leather Armor"
  quest 91723 "Delicate Instruments"
  quest 91724 "Delicate Instruments"
  quest 91725 "Stolen Enchanting Supplies"
  quest 91732 "Good Steel"
  quest 91733 "Downstream"
  quest 91736 "Applejack Still"
  quest 91738 "An Apple Treat"
  item 4536 "Shiny Red Apple"
  item 247824 "Thunder Applejack"
  quest 184 "Furlbrow's Deed"
  quest 1097 "Elmore's Task"
  item 1972 "Westfall Deed"
  item 286205 "Half-Eaten Fish"
  item 286214 "Duskweed Petal"
  item 286215 "Vial of Animal Blood"
  item 247816 "Mining Tools"
  item 247813 "Waterlogged Saw"
  item 247817 "Waterlogged Axe"
  item 247818 "Waterlogged Toolbox"
  quest 244 "Encroaching Gnolls"
  quest 91751 "Rough Wolf Pelts"

guide a-02-elwynn
title: Chapter 02: Elwynn Forest (5-10)
group: Scorpio Leveling
games: classic, forever
faction: alliance
races: human
levels: 5-10
version: 9
next: a-03-dun-morogh

step "ACCEPT [Kobold Candles] from William Pestle." when quest 60 is not completed and quest 60 is not active
  label: book0036
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  note: Circuit 1 | Goldshire pickups, then Maclure and Stonefield farms.
  accept 60

step "ACCEPT [Gold Dust Exchange] from Remy \"Two Times\" (42.1, 67.3)." when quest 47 is not completed and quest 47 is not active
  label: book0037
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  accept 47

step "ACCEPT [Young Lovers] from Maybell Maclure." when quest 106 is not completed and quest 106 is not active
  label: book0038
  goto "Elwynn Forest" 43.2 89.6 radius=20 optional
  note: Loot and save 4 Chunk of Boar Meat on the farm circuit for Pie for Billy.
  accept 106

step "TURN IN [Young Lovers] to Tommy Joe Stonefield." when quest 106 is active
  label: book0039
  goto "Elwynn Forest" 29.8 86.0 radius=20 optional
  turnin 106

step "ACCEPT [Speak with Gramma] from Tommy Joe Stonefield." when (quest 111 is not completed and quest 111 is not active) and quest 106 is completed
  label: book0040
  goto "Elwynn Forest" 29.8 86.0 radius=20 optional
  accept 111

step "TURN IN [Speak with Gramma] to Gramma Stonefield." when quest 111 is active
  label: book0041
  goto "Elwynn Forest" 34.9 83.9 radius=20 optional
  turnin 111

step "ACCEPT [Note to William] from Gramma Stonefield." when (quest 107 is not completed and quest 107 is not active) and quest 111 is completed
  label: book0042
  goto "Elwynn Forest" 34.9 83.9 radius=20 optional
  accept 107

step "ACCEPT [Lost Necklace] from \"Auntie\" Bernice Stonefield (34.5, 84.3)." when quest 85 is not completed and quest 85 is not active
  label: book0043
  goto "Elwynn Forest" 34.5 84.3 radius=20 optional
  accept 85

step "ACCEPT [Princess Must Die!] from Ma Stonefield. " when quest 88 is not completed and quest 88 is not active
  label: book0044
  optional
  goto "Elwynn Forest" 34.7 84.5 radius=20 optional
  accept 88
  note: Get this now. We'll do it later at a higher level.

step "TURN IN [Lost Necklace] to Billy Maclure." when quest 85 is active
  label: book0045
  goto "Elwynn Forest" 43.1 85.7 radius=20 optional
  turnin 85

step "ACCEPT [Pie for Billy] from Billy Maclure." when (quest 86 is not completed and quest 86 is not active) and quest 85 is completed
  label: book0046
  goto "Elwynn Forest" 43.1 85.7 radius=20 optional
  accept 86

step "KILL Stonetusk Boar / Rockhide Boar / Longsnout around (36.1, 86.6) until you have 4 Chunk of Boar Meat for [Pie for Billy]." when quest 86 is active
  label: book0047
  goto "Elwynn Forest" 36.1 86.6 radius=20 optional
  complete 86 objective=1 count=4

step "TURN IN [Pie for Billy] to \"Auntie\" Bernice Stonefield (34.5, 84.3)." when (quest 86 is active) and quest 86 is complete
  label: book0048
  goto "Elwynn Forest" 34.5 84.3 radius=20 optional
  turnin 86

step "ACCEPT [Back to Billy] from \"Auntie\" Bernice Stonefield (34.5, 84.3)." when (quest 84 is not completed and quest 84 is not active) and quest 86 is completed
  label: book0049
  goto "Elwynn Forest" 34.5 84.3 radius=20 optional
  accept 84

step "TURN IN [Back to Billy] to Billy Maclure." when quest 84 is active
  label: book0050
  goto "Elwynn Forest" 43.1 85.7 radius=20 optional
  turnin 84

step "ACCEPT [Goldtooth] from Billy Maclure." when (quest 87 is not completed and quest 87 is not active) and quest 84 is completed
  label: book0051
  goto "Elwynn Forest" 43.1 85.7 radius=20 optional
  accept 87

step "GO TO the lower entrance of Fargodeep Mine." when (quest 62 is active and quest 62 is not complete) or (quest 87 is active and quest 87 is not complete)
  label: spf62_path01
  goto "Elwynn Forest" 38.97 82.33 radius=20
  note: The lower (south) entrance faces the Stonefield Farm side of the hill.

step "EXPLORE Fargodeep Mine for [The Fargodeep Mine]." when quest 62 is active
  label: book0052
  goto "Elwynn Forest" 39.61 80.21 radius=20 optional
  note: Walk in from the lower entrance; credit triggers a short way inside.
  complete 62

step "Gold Dust Exchange and nearby quests" when (quest 47 is active) or (quest 60 is active) or (quest 87 is active)
  label: grouped_book0053
  goto "Elwynn Forest" 39.4 81.4 radius=20 optional when quest 47 is active
  complete 47 objective=1 count=10 when quest 47 is active
  > KILL Kobold Tunneler / Kobold Miner / Goldtooth until you have 10 Gold Dust
  goto "Elwynn Forest" 39.4 81.4 radius=20 optional when quest 60 is active
  complete 60 objective=1 count=8 when quest 60 is active
  > KILL Kobold Tunneler / Kobold Miner / Goldtooth until you have 8 Large Candle
  goto "Elwynn Forest" 39.76 79.21 radius=20 optional when quest 87 is active
  goto "Elwynn Forest" 41.71 78.04 radius=20 optional when quest 87 is active
  complete 87 objective=1 count=1 when quest 87 is active
  > KILL Goldtooth until you have 1 Bernice's Necklace
  note: From the lower entrance follow the tunnel inside (39.76, 79.21) and bear left. Goldtooth walks around the inner chamber.

step "LEAVE Fargodeep Mine by the lower entrance." when subzone is "Fargodeep Mine"
  label: spf62_exit01
  goto "Elwynn Forest" 38.97 82.33 radius=20
  note: Head west to the Stonefield Farm for Goldtooth.

step "TURN IN [Goldtooth] to \"Auntie\" Bernice Stonefield (34.5, 84.3). Return to Bernice, not Billy." when (quest 87 is active) and quest 87 is complete
  label: book0056
  goto "Elwynn Forest" 34.5 84.3 radius=20 optional
  turnin 87

step "HEARTH Hearth to Goldshire if ready, otherwise run north-east. [IF READY]"
  label: book0057
  optional
  hearth
  use 6948
  note: Use only if your Hearthstone tooltip shows Goldshire and it is ready; otherwise follow the road and advance manually.

step "TURN IN [Kobold Candles] to William Pestle." when (quest 60 is active) and quest 60 is complete
  label: book0058
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  turnin 60

step "TURN IN [Note to William] to William Pestle." when quest 107 is active
  label: book0060
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  turnin 107

step "ACCEPT [Collecting Kelp] from William Pestle." when (quest 112 is not completed and quest 112 is not active) and quest 107 is completed
  label: book0061
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  accept 112

step "ACCEPT [Shipment to Stormwind] from William Pestle. Carry to Stormwind." when (quest 61 is not completed and quest 61 is not active) and quest 60 is completed
  label: book0059
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  accept 61

step "TURN IN [Gold Dust Exchange] to Remy \"Two Times\" (42.1, 67.3)." when (quest 47 is active) and quest 47 is complete
  label: book0062
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  turnin 47

step "ACCEPT [A Fishy Peril] from Remy \"Two Times\" (42.1, 67.3)." when (quest 40 is not completed and quest 40 is not active) and quest 47 is completed
  label: book0063
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  accept 40

step "TURN IN [The Fargodeep Mine] to Marshal Dughan." when quest 62 is active
  label: book0064
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 62

step "TURN IN [Book Return] to Marshal Dughan." when game is forever and quest 91775 is complete and quest 91775 is active
  label: forever91775turnin
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  note: Only turn in if you already completed this quest independently. Book Return needs the elite Nimsy, so Pathfinder skips it.
  turnin 91775

step "ACCEPT [The Jasperlode Mine] from Marshal Dughan." when (quest 76 is not completed and quest 76 is not active) and quest 62 is completed
  label: book0065
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  accept 76

step "TURN IN [A Fishy Peril] to Marshal Dughan." when quest 40 is active
  label: book0066
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 40

step "ACCEPT [Further Concerns] from Marshal Dughan." when (quest 35 is not completed and quest 35 is not active) and quest 40 is completed
  label: book0067
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  accept 35

step "ACCEPT [Rough Wolf Pelts] from Helene Peltskinner." when game is forever and level >= 5 and quest 91751 is not active and quest 91751 is not completed
  label: get91751
  goto "Elwynn Forest" 46.2 62.2 radius=20 optional
  accept 91751
  note: Loot Prowlers and Gray Forest Wolves as you travel east. SKIP [Elmpaw's Head]. Elmpaw is elite.

step "ACCEPT [A Net Disaster] from Jason Mathers." when game is forever and level >= 4 and quest 99127 is not completed and quest 99127 is not active
  label: forever99127accept
  goto "Elwynn Forest" 47.5 62.2 radius=20 optional  
  accept 99127
  note: Behind the house on the fishing dock.

step "ACCEPT [Bottles and Baubles] from Lee Brown." when game is forever and level >= 4 and quest 99143 is not completed and quest 99143 is not active
  label: forever99143accept
  goto "Elwynn Forest" 47.6 62.3 radius=20 optional
  accept 99143

step "COLLECT 7 Half-Eaten Fish from the Fishing Nets for [A Net Disaster]." when game is forever and quest 99127 is active and quest 99127 is not complete
  label: forever99127objective
  goto "Elwynn Forest" 48.18 64.41 radius=20 optional
  complete 99127 objective=1
  > CLICK the Fishing Nets (wicker baskets) along the water's edge and just under the surface

step "TURN IN [A Net Disaster] to Jason Mathers." when game is forever and level >= 4 and quest 99127 is active and quest 99127 is complete
  label: forever99127turnin
  goto "Elwynn Forest" 47.5 62.2 radius=20 optional
  turnin 99127

step "ACCEPT [Slimy Menace] from Jason Mathers." when (game is forever and quest 99128 is not completed and quest 99128 is not active) and quest 99127 is completed
  label: forever99128accept
  goto "Elwynn Forest" 47.5 62.2 radius=20 optional
  accept 99128
  note: Standing on the dock

step "Collecting Kelp and nearby quests" when (quest 112 is active and quest 112 is not complete) or (game is forever and quest 99128 is active and quest 99128 is not complete) or (game is forever and quest 99143 is active and quest 99143 is not complete)
  label: grouped_book0068
  goto "Elwynn Forest" 54.14 65.60 radius=20 optional when quest 112 is active
  complete 112 objective=1 count=4 when quest 112 is active
  > KILL Murloc / Murloc Streamrunner until you have 4 Crystal Kelp Frond
  goto "Elwynn Forest" 54.14 65.60 radius=20 optional when game is forever and quest 99128 is active
  complete 99128 objective=1 when game is forever and quest 99128 is active
  > KILL 4 Murloc Streamrunner
  complete 99128 objective=2 when game is forever and quest 99128 is active
  > KILL 7 Murloc
  goto "Elwynn Forest" 56.13 66.60 radius=20 optional when game is forever and quest 99143 is active
  complete 99143 objective=1 when game is forever and quest 99143 is active
  > CLICK Junk Piles on the eastern shore until you have 6 Shiny Junk
  note: All three quests share the east shore of Crystal Lake. Finish every counter before leaving the lake.

step "TURN IN [Slimy Menace] to Jason Mathers." when game is forever and quest 99128 is active and quest 99128 is complete
  label: forever99128turnin
  goto "Elwynn Forest" 47.5 62.2 radius=20 optional
  turnin 99128

step "ACCEPT [A Man About a Murloc] from Jason Mathers." when game is forever and quest 99128 is completed and quest 99129 is not completed and quest 99129 is not active
  label: forever99129accept
  goto "Elwynn Forest" 47.5 62.2 radius=20 optional
  accept 99129
  note: Pick this up before leaving Jason or turning in Bottles and Baubles to Lee Brown.

step "TURN IN [Bottles and Baubles] to Lee Brown." when game is forever and level >= 4 and quest 99143 is active and quest 99143 is complete
  label: forever99143turnin
  goto "Elwynn Forest" 47.6 62.3 radius=20 optional
  turnin 99143

step "TURN IN [A Man About a Murloc] to Remy \"Two Times\" in Goldshire." when game is forever and quest 99129 is active and quest 99129 is complete
  label: forever99129turnin
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  turnin 99129

step "ACCEPT [An Enticing Offer] from Remy \"Two Times\"." when game is forever and quest 99129 is completed and quest 99130 is not completed and quest 99130 is not active
  label: forever99130accept
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  note: Loot animal blood from boars and young forest bears as you travel. We will collect the duskweed during the final farm circuit.
  accept 99130

step "TURN IN [Collecting Kelp] to William Pestle." when game is forever and quest 112 is active and quest 112 is complete
  label: forever112earlyturnin
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  note: Turn in the Crystal Lake quest while already in Goldshire.
  turnin 112

step "ACCEPT [The Escape] from William Pestle." when game is forever and quest 112 is completed and quest 114 is not completed and quest 114 is not active
  label: forever114earlyaccept
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  note: Save this delivery to Maybell for the final farm circuit.
  accept 114

step "GO TO the Jasperlode Mine entrance. Follow the path around the east side of the hill." when game is classic and quest 76 is active and quest 76 is not complete
  label: classic0069path
  goto "Elwynn Forest" 61.71 53.87 radius=20

step "EXPLORE Jasperlode Mine for [The Jasperlode Mine]." when (game is classic) and quest 76 is active and quest 76 is not complete
  label: classic0069mine
  goto "Elwynn Forest" 60.38 49.68 radius=20 optional
  complete 76
  > Walk into the mine until the exploration credit appears

step "ACCEPT [Stolen Enchanting Supplies] from Blixie Fitzwink." when game is forever and level >= 7 and quest 91725 is not completed and quest 91725 is not active
  label: forever91725accept
  goto "Elwynn Forest" 63.2 72.6 radius=20 optional
  note: This is a general retrieval quest, not an Enchanting profession quest.
  accept 91725

step "ACCEPT [Delicate Instruments] (Part 1) from Hamish Bergwort." when game is forever and level >= 6 and quest 91723 is not completed and quest 91723 is not active
  label: forever91723accept
  goto "Elwynn Forest" 65.1 69.8 radius=20 optional
  note: Pick it up before visiting Jasperlode Mine.
  accept 91723

step "TURN IN [Further Concerns] to Guard Thomas." when quest 35 is active
  label: book0070
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  turnin 35

step "ACCEPT [Find the Lost Guards] from Guard Thomas." when (quest 37 is not completed and quest 37 is not active) and quest 35 is completed
  label: book0071
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  accept 37

step "ACCEPT [Protect the Frontier] from Guard Thomas." when quest 52 is not completed and quest 52 is not active
  label: book0072
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  accept 52

step "ACCEPT [Downstream] from Ormin Pelford." when game is forever and level >= 7 and quest 91733 is not completed and quest 91733 is not active
  label: forever91733accept
  goto "Elwynn Forest" 76.5 71.9 radius=20 optional
  note: Save the river retrieval for the southern loop.
  accept 91733

step "ACCEPT [Red Linen Goods] from Sara Timberlain." when quest 83 is not completed and quest 83 is not active
  label: book0077
  goto "Elwynn Forest" 79.5 68.8 radius=20 optional
  accept 83

step "ACCEPT [A Bundle of Trouble] from Supervisor Raelen." when quest 5545 is not completed and quest 5545 is not active
  label: book0076
  goto "Elwynn Forest" 81.4 66.1 radius=20 optional
  accept 5545

step "ACCEPT [Good Steel] from Hagar Lowe." when game is forever and level >= 6 and quest 91732 is not completed and quest 91732 is not active
  label: forever91732accept
  goto "Elwynn Forest" 82.5 63.8 radius=20 optional
  note: Pick up the mining-tool retrieval quest before Jasperlode Mine; no Mining profession needed.
  accept 91732

step "A Bundle of Trouble and nearby quests" when (quest 5545 is active) or (quest 52 is active)
  label: grouped_book0078
  goto "Elwynn Forest" 80.3 60.6 radius=20 optional when quest 5545 is active
  complete 5545 objective=1 count=8 when quest 5545 is active
  > LOOT 8 Bundle of Wood from Bundle of Wood
  goto "Elwynn Forest" 79.2 61.8 radius=20 optional when quest 52 is active
  complete 52 objective=1 count=8 when quest 52 is active
  > KILL 8 Prowler
  note: Kill nearby prowlers while gathering wood north of Eastvale; finish any remaining kills near (75.5, 76.5). Kill bears near the wood and road to Thomas (74.4, 68.2), or at (78.2, 79.6). On Forever, loot Animal Blood for An Enticing Offer if active.
  goto "Elwynn Forest" 78.8 60.4 radius=20 optional when quest 52 is active
  complete 52 objective=2 count=5 when quest 52 is active
  > KILL 5 Young Forest Bear

step "TURN IN [A Bundle of Trouble] to Supervisor Raelen." when (quest 5545 is active) and quest 5545 is complete
  label: book0081
  goto "Elwynn Forest" 81.4 66.1 radius=20 optional
  turnin 5545

step "TURN IN [Find the Lost Guards] at A half-eaten body." when quest 37 is active
  label: book0084
  goto "Elwynn Forest" 72.65 60.33 radius=20 optional
  note: Search north of the bridge. Click the half-eaten body on the ground. Pull cautiously near the murloc camp.
  turnin 37

step "ACCEPT [Discover Rolf's Fate] from A half-eaten body." when quest 37 is completed and quest 45 is not completed and quest 45 is not active
  label: book0085
  goto "Elwynn Forest" 72.7 60.3 radius=20 optional
  accept 45

step "TURN IN [Discover Rolf's Fate] at Rolf's corpse inside the murloc camp." when quest 45 is active
  label: book0087
  goto "Elwynn Forest" 79.80 55.52 radius=20 optional
  turnin 45
  > Pull the murlocs one at a time from the camp edge, then click Rolf's corpse.

step "ACCEPT [Report to Thomas] from Rolf's corpse." when quest 45 is completed and quest 71 is not completed and quest 71 is not active
  label: book0088
  goto "Elwynn Forest" 79.80 55.52 radius=20 optional
  accept 71

step "TURN IN [Report to Thomas] to Guard Thomas." when quest 71 is active
  label: book0091
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  turnin 71

step "ACCEPT [Deliver Thomas' Report] from Guard Thomas." when quest 71 is completed and quest 39 is not completed and quest 39 is not active
  label: book0092
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  accept 39

step "GO TO the Jasperlode Mine entrance. Follow the path around the east side of the hill." when game is forever and ((quest 76 is active and quest 76 is not complete) or (quest 91723 is active and quest 91723 is not complete) or (quest 91732 is active and quest 91732 is not complete))
  label: forever0069path
  goto "Elwynn Forest" 61.71 53.87 radius=20

step "EXPLORE Jasperlode Mine for [The Jasperlode Mine]." when (game is forever) and quest 76 is active and quest 76 is not complete
  label: book0069
  goto "Elwynn Forest" 60.38 49.68 radius=20 optional
  complete 76
  > Walk into the mine until the exploration credit appears

step "Delicate Instruments and nearby quests" when (game is forever and quest 91723 is active and quest 91723 is not complete) or (game is forever and quest 91732 is active and quest 91732 is not complete)
  label: grouped_forever91723complete
  goto "Elwynn Forest" 61.71 53.87 radius=20 optional when game is forever and quest 91723 is active
  complete 91723 objective=1 when game is forever and quest 91723 is active
  > KILL 8 Kobold Geomancer in and around Jasperlode Mine
  goto "Elwynn Forest" 60.8 52.7 radius=20 optional when game is forever and quest 91732 is active
  complete 91732 objective=1 when game is forever and quest 91732 is active
  > CLICK Mining Tools (metal buckets) inside the mine until you have 4
  note: Do not fight the named elites in the mine (Geosculptor Yip).

step "LEAVE Jasperlode Mine the way you came in." when game is forever and subzone is "Jasperlode Mine"
  label: forever0069exit
  goto "Elwynn Forest" 61.74 53.88 radius=20

step "TURN IN [Delicate Instruments] (Part 1) to Hamish Bergwort." when game is forever and quest 91723 is active and quest 91723 is complete
  label: forever91723turnin
  goto "Elwynn Forest" 65.1 69.8 radius=20 optional
  turnin 91723

step "ACCEPT [Delicate Instruments] (Part 2) from Hamish Bergwort." when game is forever and quest 91723 is completed and quest 91724 is not completed and quest 91724 is not active
  label: forever91724accept
  goto "Elwynn Forest" 65.1 69.8 radius=20 optional
  note: The follow-up takes you to Stone Cairn Lake.
  accept 91724

step "Loot 7 Rough Wolf Pelts from Gray Forest Wolves or Prowlers." when game is forever and quest 91751 is active and quest 91751 is not complete
  label: do91751
  goto "Elwynn Forest" 64 62 radius=20 optional
  complete 91751
  note: Hunt south of the Jasperlode road. Normal loot can provide pelts without Skinning.

step "HEARTH to Goldshire if ready; otherwise return along the road to deliver Thomas' report." when quest 39 is active
  label: early39hearth
  optional
  hearth
  use 6948
  note: Use only if your Hearthstone tooltip shows Goldshire and it is ready; otherwise follow the road and advance manually.

step "TURN IN [Collecting Kelp] to William Pestle." when (quest 39 is active and quest 112 is active) and quest 112 is complete
  label: early39kelp
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  note: Turn in the lake quests at Goldshire before the final farm and Westbrook circuit.
  turnin 112

step "ACCEPT [The Escape] from William Pestle." when quest 39 is active and quest 112 is completed and quest 114 is not completed and quest 114 is not active
  label: early39escape
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  accept 114

step "TURN IN [Rough Wolf Pelts] to Helene Peltskinner." when game is forever and quest 91751 is active and quest 91751 is complete
  label: give91751
  goto "Elwynn Forest" 46.2 62.2 radius=20 optional
  turnin 91751

step "TURN IN [The Jasperlode Mine] to Marshal Dughan." when quest 39 is active and quest 76 is active
  label: early39jasper
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 76

step "ACCEPT [Westbrook Garrison Needs Help!] from Marshal Dughan." when quest 39 is active and quest 76 is completed and quest 239 is not completed and quest 239 is not active
  label: early39westbrook
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  accept 239

step "TURN IN [Deliver Thomas' Report] to Marshal Dughan." when quest 39 is active
  label: early39report
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 39

step "ACCEPT [Cloth and Leather Armor] from Marshal Dughan." when quest 39 is completed and quest 59 is not completed and quest 59 is not active
  label: book0059armoraccept
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  note: Pick this up before returning to Sara in Eastvale.
  accept 59

step "ACCEPT [Bounty on Murlocs] from Guard Thomas." when quest 39 is completed and quest 46 is not completed and quest 46 is not active
  label: book0073
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  accept 46
  note: This bounty unlocks after Deliver Thomas' Report. Pick it up before the Stone Cairn Lake circuit.

step "COLLECT 5 Stolen Enchanting Supplies around Stone Cairn Lake." when game is forever and quest 91725 is active
  label: forever91725complete
  goto "Elwynn Forest" 67.56 41.42 radius=20 optional
  complete 91725 objective=1
  > CLICK the wooden crates until you have 5 Stolen Enchanting Supplies
  note: The crates sit by the trees and camps around the lake shore; avoid large pulls.

step "KILL 6 Defias Rogue Wizard near Stone Cairn Lake for [Delicate Instruments] (Part 2)." when game is forever and quest 91724 is active and quest 91724 is not complete
  label: forever91724complete
  goto "Elwynn Forest" 74.13 51.34 radius=20 optional
  complete 91724 objective=1
  note: Pull the casters singly.

step "KILL Murloc Lurker / Murloc Forager around (78.6, 56.9) until you have 8 Torn Murloc Fin for [Bounty on Murlocs]." when quest 39 is completed and quest 46 is active and quest 46 is not complete
  label: book0086
  goto "Elwynn Forest" 78.6 56.9 radius=20 optional
  note: Pull normal murlocs singly near the northern shore. Avoid elites and dense camps.
  complete 46 objective=1 count=8

step "TURN IN [Cloth and Leather Armor] to Sara Timberlain." when quest 59 is active
  label: book0059armorturnin
  goto "Elwynn Forest" 79.5 68.8 radius=20 optional
  turnin 59

step "TURN IN [Good Steel] to Hagar Lowe." when game is forever and quest 91732 is active and quest 91732 is complete
  label: forever91732turnin
  goto "Elwynn Forest" 82.5 63.8 radius=20 optional
  turnin 91732

step "RECOVER the Waterlogged Saw for [Downstream]." when game is forever and quest 91733 is active
  label: forever91733complete2
  goto "Elwynn Forest" 74.3 76.3 radius=20 optional
  note: Follow the river south. Click the item on the riverbank. Avoid Croaky (elite murloc) and dense murloc packs.
  complete 91733 objective=2

step "RECOVER the Waterlogged Axe for [Downstream]." when game is forever and quest 91733 is active
  label: forever91733complete1
  goto "Elwynn Forest" 76.8 82.4 radius=20 optional
  note: Follow the river south. Click the item on the riverbank. Avoid Croaky (elite murloc) and dense murloc packs.
  complete 91733 objective=1

step "RECOVER the Waterlogged Toolbox for [Downstream]." when game is forever and quest 91733 is active
  label: forever91733complete3
  goto "Elwynn Forest" 77.26 86.80 radius=20 optional
  note: The toolbox is underwater by the submerged boat. Click it from the water. Croaky (level 11 elite) patrols nearby; wait for him to move away before you go in. SKIP [Croaky's Head]: the quest item drops from Croaky, an elite murloc.
  complete 91733 objective=3

step "TURN IN [Downstream] to Ormin Pelford." when game is forever and quest 91733 is complete and quest 91733 is active
  label: forever91733turnin
  goto "Elwynn Forest" 76.5 71.9 radius=20 optional
  turnin 91733

step "KILL Defias Bandit / Defias Rogue Wizard around (69.5, 79.3) until you have 6 Red Linen Bandana for [Red Linen Goods]." when quest 83 is active
  label: book0079
  goto "Elwynn Forest" 69.49 79.29 radius=20 optional
  note: Stay outside the farmhouse; the named mobs inside are dangerous solo.
  complete 83 objective=1 count=6

step "KEEP any Westfall Deed (Defias, 3-4%)  -  it starts Furlbrow's Deed (590 XP) at the Westfall entrance in Chapter 5 (71.0, 78.0). [IF DROPPED]"
  label: book0080
  optional
  goto "Elwynn Forest" 71.0 78.0 radius=20

step "USE the Westfall Deed to accept [Furlbrow's Deed]." when quest 184 is not completed and quest 184 is not active and item 1972 >= 1
  label: spf184_accept
  use 1972
  accept 184
  > Click the Quest Item Button. You turn this in to Farmer Furlbrow at the Westfall entrance in Chapter 5.

step "KILL Princess around (69.7, 79.6) until you have 1 Brass Collar for [Princess Must Die!]. [IF LEVEL 9+]" when level >= 9 and quest 88 is active
  label: book0083
  optional
  goto "Elwynn Forest" 69.7 79.6 radius=20 optional
  complete 88

step "TURN IN [Red Linen Goods] to Sara Timberlain." when (quest 83 is active) and quest 83 is complete
  label: book0082
  goto "Elwynn Forest" 79.5 68.8 radius=20 optional
  turnin 83

step "TURN IN [Protect the Frontier] to Guard Thomas." when (quest 52 is active) and quest 52 is complete
  label: book0089
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  turnin 52

step "TURN IN [Bounty on Murlocs] to Guard Thomas." when (quest 39 is completed and quest 46 is active) and quest 46 is complete
  label: book0090
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  turnin 46

step "Follow the eastbound road toward Redridge Mountains." when level >= 11 and taxi "Lakeshire" is not known
  label: spf02_redridge_road
  goto "Elwynn Forest" 90.0 72.0 radius=20
  note: Stay on the main road and avoid higher-level enemies.

step "ACCEPT [Encroaching Gnolls] from Guard Parker." when level >= 11 and taxi "Lakeshire" is not known and quest 244 is not completed and quest 244 is not active
  label: spf02_redridge_accept
  goto "Redridge Mountains" 15.3 71.5 radius=20 optional when game is classic
  goto "Redridge Mountains" 10.37 71.26 radius=20 optional when game is forever
  accept 244

step "Follow the road north toward Lakeshire." when level >= 11 and taxi "Lakeshire" is not known
  label: spf02_lakeshire_road
  goto "Redridge Mountains" 30.6 59.4 radius=20 when game is classic
  goto "Redridge Mountains" 25.5 59.41 radius=20 when game is forever

step "TURN IN [Encroaching Gnolls] to Deputy Feldon." when quest 244 is active
  label: spf02_redridge_turnin
  goto "Redridge Mountains" 30.7 60.0 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.65 60.0 radius=20 optional when game is forever
  turnin 244

step "TAKE FP Lakeshire from Ariena Stormfeather." when level >= 11 and taxi "Lakeshire" is not known
  label: spf02_lakeshire_fp
  goto "Redridge Mountains" 30.6 59.4 radius=20 optional when game is classic
  goto "Redridge Mountains" 25.5 59.41 radius=20 optional when game is forever
  taxi "Lakeshire"

step "Return south along the road to Three Corners." when zone is "Redridge Mountains"
  label: spf02_redridge_return
  goto "Redridge Mountains" 15.3 71.5 radius=20 when game is classic
  goto "Redridge Mountains" 10.37 71.26 radius=20 when game is forever

step "Follow the westbound road back into Elwynn Forest." when zone is "Redridge Mountains"
  label: spf02_elwynn_return
  enter "Elwynn Forest"

step "TURN IN [Delicate Instruments] (Part 2) to Hamish Bergwort." when game is forever and quest 91724 is active and quest 91724 is complete
  label: forever91724turnin
  goto "Elwynn Forest" 65.1 69.8 radius=20 optional
  turnin 91724

step "TURN IN [Stolen Enchanting Supplies] to Blixie Fitzwink." when game is forever and quest 91725 is active and quest 91725 is complete
  label: forever91725turnin
  goto "Elwynn Forest" 63.2 72.6 radius=20 optional
  turnin 91725

step "HEARTH Hearth to Goldshire if ready; otherwise follow the road west. [IF READY]" when quest 76 is active or quest 112 is active or quest 39 is active or quest 239 is available
  label: book0093
  optional
  hearth
  use 6948
  note: Use only if your Hearthstone tooltip shows Goldshire and it is ready; otherwise follow the road and advance manually.

step "TURN IN [Collecting Kelp] to William Pestle." when (quest 112 is active) and quest 112 is complete
  label: book0094
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  note: Turn in the lake quests at Goldshire before the final farm and Westbrook circuit.
  turnin 112

step "ACCEPT [The Escape] from William Pestle." when (quest 114 is not completed and quest 114 is not active) and quest 112 is completed
  label: book0095
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  accept 114

step "TURN IN [The Jasperlode Mine] to Marshal Dughan." when quest 76 is active
  label: book0096
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 76

step "ACCEPT [Westbrook Garrison Needs Help!] from Marshal Dughan." when (quest 239 is not completed and quest 239 is not active) and quest 76 is completed
  label: book0097
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  accept 239

step "TURN IN [Deliver Thomas' Report] to Marshal Dughan." when quest 39 is active
  label: book0098
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 39

step "ACCEPT [Cloth and Leather Armor] from Marshal Dughan." when quest 39 is completed and quest 59 is not completed and quest 59 is not active
  label: late59accept
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  note: Pick this up before returning to Sara in Eastvale.
  accept 59

step "ACCEPT [Elmore's Task] from Smith Argus, inside the Goldshire smithy." when quest 1097 is not completed and quest 1097 is not active
  label: spf1097_accept
  goto "Elwynn Forest" 41.71 65.55 radius=20 optional
  accept 1097
  > Deliver this to Grimand Elmore in Stormwind's Dwarven District in Chapter 3.

step "ACCEPT [Bounty on Murlocs] from Guard Thomas." when quest 39 is completed and quest 46 is not completed and quest 46 is not active
  label: late46accept
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  accept 46
  note: Only return east if this bounty was not finished earlier. Avoid elite mobs and large packs.

step "KILL Murloc Lurker / Murloc Forager around (78.6, 56.9) until you have 8 Torn Murloc Fin for [Bounty on Murlocs]." when quest 39 is completed and quest 46 is active
  label: late46objective
  goto "Elwynn Forest" 78.6 56.9 radius=20 optional
  complete 46 objective=1 count=8

step "TURN IN [Bounty on Murlocs] to Guard Thomas." when (quest 39 is completed and quest 46 is active) and quest 46 is complete
  label: late46turnin
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  turnin 46

step "TURN IN [Cloth and Leather Armor] to Sara Timberlain." when quest 59 is active
  label: late59turnin
  goto "Elwynn Forest" 79.5 68.8 radius=20 optional
  turnin 59

step "BUY or retain 4 Shiny Red Apples for the Applejack Still." when game is forever and level >= 7 and quest 91738 is not completed and item 247824 < 1
  label: forever91736apples
  goto "Elwynn Forest" 41.8 67.0 radius=20 optional
  note: Buy from the Goldshire food vendor, or use apples already in your bags.
  collect 4536 count=4 for=91738

step "TURN IN [The Escape] to Maybell Maclure." when quest 114 is active
  label: book0099
  goto "Elwynn Forest" 43.2 89.6 radius=20 optional
  turnin 114

step "TURN IN [Princess Must Die!] to Ma Stonefield. [IF COMPLETED]" when quest 88 is complete and quest 88 is active
  label: book0100
  optional
  goto "Elwynn Forest" 34.7 84.5 radius=20 optional
  turnin 88

step "COMPLETE [An Enticing Offer]: Collect 6 Vials of Animal Blood and 18 Duskweed Petals." when game is forever and quest 99130 is active
  label: forever99130complete
  goto "Elwynn Forest" 33.4 85.4 radius=20 optional
  note: Gather Overgrown Duskweed around Stonefield Farm and Maclure Vineyards (41.7, 85.4). Kill nearby Stonetusk Boars for any remaining blood while collecting flowers. Finish both counters before leaving the farms.
  complete 99130 objective=1
  complete 99130 objective=2

step "TRADE 4 Shiny Red Apples at the Applejack Still for Thunder Applejack." when game is forever and level >= 7 and quest 91738 is not completed
  label: forever91736still
  goto "Elwynn Forest" 24.5 58.1 radius=20 optional
  note: Follow the uphill path near (28, 59) to the house at Thunder Falls. Click the still and exchange the apples; avoid jumping off cliffs.
  collect 247824 count=1 for=91738

step "TURN IN [Westbrook Garrison Needs Help!] to Deputy Rainer." when quest 239 is active
  label: book0101
  goto "Elwynn Forest" 24.2 74.4 radius=20 optional
  turnin 239

step "ACCEPT [Riverpaw Gnoll Bounty] from Deputy Rainer." when quest 11 is not completed and quest 11 is not active
  label: book0102
  goto "Elwynn Forest" 24.2 74.4 radius=20 optional
  accept 11

step "ACCEPT [An Apple Treat] from Sergeant De Vries at Westbrook Garrison." when game is forever and level >= 7 and item 247824 >= 1 and quest 91738 is not completed and quest 91738 is not active
  label: forever91738accept
  goto "Elwynn Forest" 24.1 73.2 radius=20 optional
  note: The quest appears when you have Thunder Applejack in your bags.
  accept 91738

step "TURN IN [An Apple Treat] to Sergeant De Vries." when game is forever and quest 91738 is active and quest 91738 is complete
  label: forever91738turnin
  goto "Elwynn Forest" 24.1 73.2 radius=20 optional
  turnin 91738

step "KILL Riverpaw Outrunner / Riverpaw Runt around (26.4, 89.3) until you have 8 Painted Gnoll Armband for [Riverpaw Gnoll Bounty]." when quest 11 is active
  label: book0103
  goto "Elwynn Forest" 26.4 89.3 radius=20 optional
  complete 11 objective=1 count=8

step "KEEP the Gold Pickup Schedule if it drops (Gruff Swiftbite 86%, Riverpaw gnolls 3%)  -  The Collector and Manhunt are scheduled for Chapter 6, when Morgan the Collector is safe (27.0, 87.0). [IF DROPPED]"
  label: book0104
  optional
  goto "Elwynn Forest" 27.0 87.0 radius=20

step "TURN IN [Riverpaw Gnoll Bounty] to Deputy Rainer." when (quest 11 is active) and quest 11 is complete
  label: book0105
  goto "Elwynn Forest" 24.2 74.4 radius=20 optional
  turnin 11

step "ACCEPT [Report to Gryan Stoutmantle] from Deputy Rainer. Report to Gryan Stoutmantle  -  carry into Westfall." when quest 109 is not completed and quest 109 is not active
  label: book0106
  goto "Elwynn Forest" 24.2 74.4 radius=20 optional
  accept 109

step "HEARTH to Goldshire if ready; otherwise follow the road back to Remy." when game is forever and quest 99130 is active
  label: forever99130hearth
  optional
  hearth
  use 6948
  note: Use only if your Hearthstone tooltip shows Goldshire and it is ready; otherwise follow the road and advance manually.

step "TURN IN [An Enticing Offer] to Remy \"Two Times\"." when game is forever and quest 99130 is active and quest 99130 is complete
  label: forever99130turnin
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  turnin 99130

step "ACCEPT [Baited for Success] from Remy \"Two Times\"." when game is forever and quest 99130 is completed and quest 99131 is not completed and quest 99131 is not active
  label: forever99131accept
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  accept 99131

step "TURN IN [Baited for Success] to Jason Mathers." when game is forever and quest 99131 is active and quest 99131 is complete
  label: forever99131turnin
  goto "Elwynn Forest" 47.5 62.2 radius=20 optional
  turnin 99131
  note: This completes the fishing dock quest chain. Head to Stormwind after finishing the dock chain.

step "TURN IN [Rare Books] to Brother Paxton." when game is forever and quest 91777 is complete and quest 91777 is active
  label: forever91777turnin
  goto "Elwynn Forest" 49.6 40.4 radius=20 optional
  note: Turn in only if already completed independently. Pathfinder skips Rare Books because it needs the elite Geosculptor Yip; continue to Stormwind.
  turnin 91777
]])
