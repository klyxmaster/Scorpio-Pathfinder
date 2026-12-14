ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 94792 "Taming the Beast"
  quest 94774 "Divine Grace"
  quest 1860 "Speak with Jennea"
  quest 1685 "Gakin's Summons"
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
  item 1307 "Gold Pickup Schedule"
  quest 123 "The Collector"

guide a-02-elwynn
title: Chapter 02: Elwynn Forest (5-10)
group: Scorpio Leveling
games: classic, forever
faction: alliance
races: human
levels: 5-10
version: 16
next: a-03-dun-morogh

step "ACCEPT [Kobold Candles] from William Pestle." when quest 60 is not completed and quest 60 is not active
  label: book0036
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  note: Circuit 1 | Goldshire pickups, then the Stonefield and Maclure farms and Fargodeep Mine. You already carry [The Fargodeep Mine] from Marshal Dughan.
  accept 60

step "ACCEPT [Gold Dust Exchange] from Remy \"Two Times\"." when quest 47 is not completed and quest 47 is not active
  label: book0037
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  note: Classic: follow the road south-west to Stonefield Farm. Forever: complete the fishing dock circuit first. From here on, loot every Chunk of Boar Meat you get.
  accept 47

step "ACCEPT [A Net Disaster] from Jason Mathers." when game is forever and level >= 4 and quest 99127 is not completed and quest 99127 is not active
  label: forever99127accept
  goto "Elwynn Forest" 47.5 62.2 radius=20 optional
  accept 99127
  note: On the fishing dock, behind the house.

step "ACCEPT [Bottles and Baubles] from Lee Brown." when game is forever and level >= 4 and quest 99143 is not completed and quest 99143 is not active
  label: forever99143accept
  goto "Elwynn Forest" 47.6 62.3 radius=20 optional
  accept 99143

step "COLLECT 7 Half-Eaten Fish from the Fishing Nets for [A Net Disaster]." when game is forever and quest 99127 is active and quest 99127 is not complete
  label: forever99127objective
  goto "Elwynn Forest" 48.18 64.41 radius=20 optional
  complete 99127 objective=1
  > CLICK the Fishing Nets (wicker baskets) along the water's edge and just under the surface

step "TURN IN [A Net Disaster] to Jason Mathers." when game is forever and quest 99127 is active and quest 99127 is complete
  label: forever99127turnin
  goto "Elwynn Forest" 47.5 62.2 radius=20 optional
  turnin 99127

step "ACCEPT [Slimy Menace] from Jason Mathers." when (game is forever and quest 99128 is not completed and quest 99128 is not active) and quest 99127 is completed
  label: forever99128accept
  goto "Elwynn Forest" 47.5 62.2 radius=20 optional
  accept 99128

step "Crystal Lake east shore: Slimy Menace and Bottles and Baubles" when game is forever and ((quest 99128 is active and quest 99128 is not complete) or (quest 99143 is active and quest 99143 is not complete))
  label: spf02_dock_group
  goto "Elwynn Forest" 54.14 65.60 radius=20 optional when game is forever and quest 99128 is active
  complete 99128 objective=1 when game is forever and quest 99128 is active
  > KILL 4 Murloc Streamrunner
  complete 99128 objective=2 when game is forever and quest 99128 is active
  > KILL 7 Murloc
  goto "Elwynn Forest" 56.13 66.60 radius=20 optional when game is forever and quest 99143 is active
  complete 99143 objective=1 when game is forever and quest 99143 is active
  > CLICK Junk Piles on the eastern shore until you have 6 Shiny Junk
  note: Finish every counter before leaving the lake. Classic: when the kelp is done, keep following the road east to Guard Thomas at Eastvale. Forever: back to the dock first, then east.
  note: Finish both quests, then return to the fishing dock.

step "TURN IN [Bottles and Baubles] to Lee Brown." when game is forever and quest 99143 is active and quest 99143 is complete
  label: forever99143turnin
  goto "Elwynn Forest" 47.6 62.3 radius=20 optional
  turnin 99143

step "TURN IN [Slimy Menace] to Jason Mathers." when game is forever and quest 99128 is active and quest 99128 is complete
  label: forever99128turnin
  goto "Elwynn Forest" 47.5 62.2 radius=20 optional
  turnin 99128

step "ACCEPT [A Man About a Murloc] from Jason Mathers." when game is forever and quest 99128 is completed and quest 99129 is not completed and quest 99129 is not active
  label: forever99129accept
  goto "Elwynn Forest" 47.5 62.2 radius=20 optional
  accept 99129
  note: Keep it: Remy takes it on your next Goldshire visit. Now follow the road east toward Eastvale.

step "TURN IN [A Man About a Murloc] to Remy \"Two Times\"." when game is forever and quest 99129 is active and quest 99129 is complete
  label: forever99129turnin
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  turnin 99129

step "ACCEPT [An Enticing Offer] from Remy \"Two Times\"." when game is forever and quest 99129 is completed and quest 99130 is not completed and quest 99130 is not active
  label: forever99130accept
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  accept 99130
  note: Continue south to the farms. Collect duskweed and boar blood during the existing farm circuit.

step "ACCEPT [Lost Necklace] from \"Auntie\" Bernice Stonefield." when quest 85 is not completed and quest 85 is not active
  label: book0043
  goto "Elwynn Forest" 34.5 84.3 radius=20 optional
  note: She sits beside the Stonefield house.
  accept 85

step "ACCEPT [Princess Must Die!] from Ma Stonefield." when quest 88 is not completed and quest 88 is not active
  label: book0044
  goto "Elwynn Forest" 34.7 84.5 radius=20 optional
  accept 88
  note: Take it now. You kill Princess at Brackwell Pumpkin Patch on eastern pass 2, at level 9 or higher.

step "TURN IN [Lost Necklace] to Billy Maclure." when quest 85 is active
  label: book0045
  goto "Elwynn Forest" 43.1 85.7 radius=20 optional
  note: Walk east along the fields to the Maclure Vineyards.
  turnin 85

step "ACCEPT [Pie for Billy] from Billy Maclure." when (quest 86 is not completed and quest 86 is not active) and quest 85 is completed
  label: book0046
  goto "Elwynn Forest" 43.1 85.7 radius=20 optional
  accept 86

step "ACCEPT [Young Lovers] from Maybell Maclure." when quest 106 is not completed and quest 106 is not active
  label: book0038
  goto "Elwynn Forest" 43.2 89.6 radius=20 optional
  note: She is just south of Billy, behind the Maclure house.
  accept 106

step "KILL Stonetusk Boars around the Maclure Vineyards until you have 4 Chunk of Boar Meat for [Pie for Billy]." when quest 86 is active and quest 86 is not complete
  label: book0047
  goto "Elwynn Forest" 41.9 87.1 radius=20 optional
  complete 86 objective=1 count=4
  note: Kill the boars here, then go west to Tommy Joe Stonefield.

step "COMPLETE [An Enticing Offer]: 6 Vial of Animal Blood and 18 Duskweed Petal." when game is forever and quest 99130 is active and quest 99130 is not complete
  label: forever99130complete
  goto "Elwynn Forest" 41.7 86.8 radius=20 optional
  complete 99130 objective=1
  > CLICK Overgrown Duskweed in the Maclure fields until you have 18 Duskweed Petal
  complete 99130 objective=2
  > KILL Stonetusk Boars until you have 6 Vial of Animal Blood
  note: If the Maclure fields run short, more duskweed and boars are just west at the Stonefield Farm (33.4, 85.4). Continue the farm circuit; hand this in when returning to Goldshire after Fargodeep Mine.

step "TURN IN [Young Lovers] to Tommy Joe Stonefield." when quest 106 is active
  label: book0039
  goto "Elwynn Forest" 29.8 86.0 radius=20 optional
  note: He stands by the river, west of the Stonefield house.
  turnin 106

step "ACCEPT [Speak with Gramma] from Tommy Joe Stonefield." when (quest 111 is not completed and quest 111 is not active) and quest 106 is completed
  label: book0040
  goto "Elwynn Forest" 29.8 86.0 radius=20 optional
  accept 111

step "TURN IN [Pie for Billy] to \"Auntie\" Bernice Stonefield." when (quest 86 is active) and quest 86 is complete
  label: book0048
  goto "Elwynn Forest" 34.5 84.3 radius=20 optional
  turnin 86

step "ACCEPT [Back to Billy] from \"Auntie\" Bernice Stonefield." when (quest 84 is not completed and quest 84 is not active) and quest 86 is completed
  label: book0049
  goto "Elwynn Forest" 34.5 84.3 radius=20 optional
  accept 84

step "TURN IN [Speak with Gramma] to Gramma Stonefield." when quest 111 is active
  label: book0041
  goto "Elwynn Forest" 34.9 83.9 radius=20 optional
  note: She is inside the Stonefield house.
  turnin 111

step "ACCEPT [Note to William] from Gramma Stonefield." when (quest 107 is not completed and quest 107 is not active) and quest 111 is completed
  label: book0042
  goto "Elwynn Forest" 34.9 83.9 radius=20 optional
  accept 107

step "TURN IN [Back to Billy] to Billy Maclure." when quest 84 is active
  label: book0050
  goto "Elwynn Forest" 43.1 85.7 radius=20 optional
  turnin 84

step "ACCEPT [Goldtooth] from Billy Maclure." when (quest 87 is not completed and quest 87 is not active) and quest 84 is completed
  label: book0051
  goto "Elwynn Forest" 43.1 85.7 radius=20 optional
  accept 87
  note: Fargodeep Mine is the hill just north-west of the vineyard.

step "GO TO the lower entrance of Fargodeep Mine." when (quest 62 is active and quest 62 is not complete) or (quest 87 is active and quest 87 is not complete) or (quest 60 is active and quest 60 is not complete) or (quest 47 is active and quest 47 is not complete)
  label: spf62_path01
  goto "Elwynn Forest" 38.97 82.33 radius=20
  note: The lower (south) entrance faces the farm side of the hill. Kill Kobold Tunnelers and Miners all the way through: they drop the Large Candles and Gold Dust.

step "EXPLORE Fargodeep Mine for [The Fargodeep Mine]." when quest 62 is active and quest 62 is not complete
  label: book0052
  goto "Elwynn Forest" 39.61 80.21 radius=20 optional
  note: The credit triggers a short way inside.
  complete 62

step "KILL Goldtooth for Bernice's Necklace for [Goldtooth]." when quest 87 is active and quest 87 is not complete
  label: book0055
  goto "Elwynn Forest" 39.76 79.21 radius=20 optional
  goto "Elwynn Forest" 41.71 78.04 radius=20 optional
  complete 87 objective=1 count=1
  note: Follow the tunnel inside and bear left. Goldtooth walks around the inner chamber.

step "KILL Kobold Tunnelers and Kobold Miners until you have 8 Large Candle and 10 Gold Dust." when (quest 60 is active and quest 60 is not complete) or (quest 47 is active and quest 47 is not complete)
  label: grouped_book0053
  goto "Elwynn Forest" 39.4 81.4 radius=20 optional
  complete 60 objective=1 count=8 when quest 60 is active
  > Large Candle for [Kobold Candles]
  complete 47 objective=1 count=10 when quest 47 is active
  > Gold Dust for [Gold Dust Exchange]
  note: Finish both on your way back out of the mine.

step "LEAVE Fargodeep Mine by the lower entrance." when subzone is "Fargodeep Mine"
  label: spf62_exit01
  goto "Elwynn Forest" 38.97 82.33 radius=20
  note: Then walk west to Bernice at the Stonefield house.

step "TURN IN [Goldtooth] to \"Auntie\" Bernice Stonefield. Return to Bernice, not Billy." when (quest 87 is active) and quest 87 is complete
  label: book0056
  goto "Elwynn Forest" 34.5 84.3 radius=20 optional
  turnin 87
  note: Circuit 1 done. Follow the road north-east back to Goldshire. Remy is the first NPC you reach.

step "TURN IN [Gold Dust Exchange] to Remy \"Two Times\"." when (quest 47 is active) and quest 47 is complete
  label: book0062
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  note: Circuit 2 | Goldshire turn-ins: Remy, then Marshal Dughan, then William Pestle.
  turnin 47

step "TURN IN [An Enticing Offer] to Remy \"Two Times\"." when game is forever and quest 99130 is active and quest 99130 is complete
  label: forever99130turnin
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  turnin 99130

step "ACCEPT [Baited for Success] from Remy \"Two Times\"." when game is forever and quest 99130 is completed and quest 99131 is not completed and quest 99131 is not active
  label: forever99131accept
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  accept 99131
  note: Jason is on the dock, on your way east.

step "ACCEPT [A Fishy Peril] from Remy \"Two Times\"." when (quest 40 is not completed and quest 40 is not active) and quest 47 is completed
  label: book0063
  goto "Elwynn Forest" 42.1 67.3 radius=20 optional
  accept 40

step "TURN IN [A Fishy Peril] to Marshal Dughan." when quest 40 is active
  label: book0066
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 40

step "ACCEPT [Further Concerns] from Marshal Dughan." when (quest 35 is not completed and quest 35 is not active) and quest 40 is completed
  label: book0067
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  accept 35

step "TURN IN [The Fargodeep Mine] to Marshal Dughan." when quest 62 is active and quest 62 is complete
  label: book0064
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 62

step "ACCEPT [The Jasperlode Mine] from Marshal Dughan." when (quest 76 is not completed and quest 76 is not active) and quest 62 is completed
  label: book0065
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  accept 76
  note: You do Jasperlode Mine on the eastern circuit, after Rolf's camp.

step "TURN IN [Book Return] to Marshal Dughan." when game is forever and quest 91775 is active and quest 91775 is complete
  label: forever91775turnin
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  note: Only if you finished it on your own. Book Return needs the elite Nimsy, so Pathfinder skips it.
  turnin 91775

step "TURN IN [Kobold Candles] to William Pestle." when (quest 60 is active) and quest 60 is complete
  label: book0058
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  turnin 60

step "ACCEPT [Shipment to Stormwind] from William Pestle." when (quest 61 is not completed and quest 61 is not active) and quest 60 is completed
  label: book0059
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  note: Carry this to Morgan Pestle in Stormwind (next chapter).
  accept 61

step "TURN IN [Note to William] to William Pestle." when quest 107 is active
  label: book0060
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  turnin 107

step "ACCEPT [Collecting Kelp] from William Pestle." when (quest 112 is not completed and quest 112 is not active) and quest 107 is completed
  label: book0061
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  accept 112
  note: Circuit 3 | Walk east to Crystal Lake. The kelp drops from the murlocs on its east shore.

step "ACCEPT [Rough Wolf Pelts] from Helene Peltskinner." when game is forever and level >= 5 and quest 91751 is not active and quest 91751 is not completed
  label: get91751
  goto "Elwynn Forest" 46.2 62.2 radius=20 optional
  accept 91751
  note: Pelts drop from Prowlers and Gray Forest Wolves in the east (no Skinning needed). SKIP [Elmpaw's Head]: Elmpaw is elite.

step "TURN IN [Baited for Success] to Jason Mathers." when game is forever and quest 99131 is active and quest 99131 is complete
  label: forever99131turnin
  goto "Elwynn Forest" 47.5 62.2 radius=20 optional
  turnin 99131
  note: Dock chain done. Continue along Crystal Lake toward the Tower of Azora.

step "COLLECT 4 Crystal Kelp Frond for [Collecting Kelp]." when quest 112 is active and quest 112 is not complete
  label: grouped_book0068
  goto "Elwynn Forest" 54.14 65.60 radius=20 optional when quest 112 is active
  complete 112 objective=1 count=4 when quest 112 is active
  > KILL Murloc / Murloc Streamrunner until you have 4 Crystal Kelp Frond
  note: Continue east toward the Tower of Azora.

step "ACCEPT [Stolen Enchanting Supplies] from Blixie Fitzwink." when game is forever and level >= 7 and quest 91725 is not completed and quest 91725 is not active
  label: forever91725accept
  goto "Elwynn Forest" 63.2 72.6 radius=20 optional
  note: Circuit 4 | Eastern circuit. A general retrieval quest, not an Enchanting profession quest.
  accept 91725

step "ACCEPT [Delicate Instruments] (Part 1) from Hamish Bergwort." when game is forever and level >= 6 and quest 91723 is not completed and quest 91723 is not active
  label: forever91723accept
  goto "Elwynn Forest" 65.1 69.8 radius=20 optional
  accept 91723

step "TURN IN [Further Concerns] to Guard Thomas." when quest 35 is active
  label: book0070
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  note: Circuit 4 | Eastern pass 1. Thomas guards the bridge into Eastvale. Take all his quests, then the Eastvale camp quests, then go north to Stone Cairn Lake.
  turnin 35

step "ACCEPT [Find the Lost Guards] from Guard Thomas." when (quest 37 is not completed and quest 37 is not active) and quest 35 is completed
  label: book0071
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  accept 37

step "ACCEPT [Protect the Frontier] from Guard Thomas." when quest 52 is not completed and quest 52 is not active
  label: book0072
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  accept 52

step "ACCEPT [Bounty on Murlocs] from Guard Thomas." when level >= 7 and quest 46 is not completed and quest 46 is not active
  label: book0073
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  accept 46
  note: No prerequisite quest (it needs level 7). The fins come from the murlocs at Rolf's camp, which you visit anyway.

step "ACCEPT [Downstream] from Ormin Pelford." when game is forever and level >= 7 and quest 91733 is not completed and quest 91733 is not active
  label: forever91733accept
  goto "Elwynn Forest" 76.5 71.9 radius=20 optional
  accept 91733
  note: Collect the river items on this first southern loop before Eastvale; a later conditional recovery remains.

step "AS YOU GO: KILL Prowlers and Young Forest Bears for [Protect the Frontier]." when (quest 52 is active and quest 52 is not complete) or (game is forever and quest 91751 is active and quest 91751 is not complete)
  label: ayg_frontier
  sticky
  complete 52 objective=1 count=8 when quest 52 is active
  > KILL 8 Prowler
  complete 52 objective=2 count=5 when quest 52 is active
  > KILL 5 Young Forest Bear
  complete 91751 when game is forever and quest 91751 is active
  > Forever: loot 7 Rough Wolf Pelt from Prowlers and Gray Forest Wolves
  note: Kill these whenever they are near your path for the rest of the eastern circuit. The guide sends you to finish any that are left before you hand in.

step "RECOVER the Waterlogged Saw for [Downstream]." when game is forever and quest 91733 is active and quest 91733 is not complete
  label: spf04_early_forever91733complete2
  goto "Elwynn Forest" 74.3 76.3 radius=20 optional
  complete 91733 objective=2
  note: Follow the river south from Ormin.

step "KILL Princess for the Brass Collar for [Princess Must Die!]." when level >= 9 and quest 88 is active and quest 88 is not complete
  label: spf04_early_book0083
  goto "Elwynn Forest" 69.7 79.6 radius=20 optional
  complete 88

step "RECOVER the Waterlogged Toolbox for [Downstream]." when game is forever and quest 91733 is active and quest 91733 is not complete
  label: spf04_early_forever91733complete3
  goto "Elwynn Forest" 77.26 86.80 radius=20 optional
  complete 91733 objective=3
  note: Underwater near the sunken boat. SKIP [Croaky's Head]: elite drop.

step "RECOVER the Waterlogged Axe for [Downstream]." when game is forever and quest 91733 is active and quest 91733 is not complete
  label: spf04_early_forever91733complete1
  goto "Elwynn Forest" 76.8 82.4 radius=20 optional
  complete 91733 objective=1

step "TURN IN [Downstream] to Ormin Pelford." when game is forever and quest 91733 is active and quest 91733 is complete
  label: spf04_early_forever91733turnin
  goto "Elwynn Forest" 76.5 71.9 radius=20 optional
  turnin 91733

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
  note: Mining Tools are in Jasperlode Mine. No Mining profession needed.
  accept 91732

step "COLLECT 8 Bundle of Wood for [A Bundle of Trouble]." when quest 5545 is active and quest 5545 is not complete
  label: grouped_book0078
  goto "Elwynn Forest" 80.3 60.6 radius=20 optional
  complete 5545 objective=1 count=8
  > LOOT the Bundles of Wood at the base of the trees north of the camp
  note: Return to Supervisor Raelen before heading west to the half-eaten body.

step "TURN IN [A Bundle of Trouble] to Supervisor Raelen." when (quest 5545 is active) and quest 5545 is complete
  label: spf04_early_wood_turnin
  goto "Elwynn Forest" 81.4 66.1 radius=20 optional
  turnin 5545

step "TURN IN [Find the Lost Guards] at A half-eaten body." when quest 37 is active
  label: book0084
  goto "Elwynn Forest" 72.65 60.33 radius=20 optional
  note: Click the half-eaten body on the ground by the south shore of Stone Cairn Lake.
  turnin 37

step "ACCEPT [Discover Rolf's Fate] from A half-eaten body." when quest 37 is completed and quest 45 is not completed and quest 45 is not active
  label: book0085
  goto "Elwynn Forest" 72.7 60.3 radius=20 optional
  accept 45

step "KILL Defias Rogue Wizards at Stone Cairn Lake until you have 6 Red Linen Bandana for [Red Linen Goods]." when quest 83 is active and quest 83 is not complete
  label: spf04_early_linen
  goto "Elwynn Forest" 74.13 51.34 radius=20 optional
  complete 83 objective=1 count=6
  note: Pull the wizards singly; continue to Rolf's corpse.

step "TURN IN [Discover Rolf's Fate] at Rolf's corpse inside the murloc camp." when quest 45 is active
  label: book0087
  goto "Elwynn Forest" 79.80 55.52 radius=20 optional
  turnin 45
  > Pull the murlocs one at a time from the camp edge, then click Rolf's corpse.

step "ACCEPT [Report to Thomas] from Rolf's corpse." when quest 45 is completed and quest 71 is not completed and quest 71 is not active
  label: book0088
  goto "Elwynn Forest" 79.80 55.52 radius=20 optional
  accept 71

step "KILL Murloc Lurkers and Murloc Foragers until you have 8 Torn Murloc Fin for [Bounty on Murlocs]." when quest 46 is active and quest 46 is not complete
  label: book0086
  goto "Elwynn Forest" 78.6 56.9 radius=20 optional
  complete 46 objective=1 count=8
  note: The same camp as Rolf. Pull singly. Any fins still missing are finished at the river on eastern pass 2. Next, go west to Jasperlode Mine.

step "COLLECT 5 Stolen Enchanting Supplies north-west of Stone Cairn Lake." when game is forever and quest 91725 is active and quest 91725 is not complete
  label: spf02_supplies_early
  goto "Elwynn Forest" 67.56 41.42 radius=20 optional
  complete 91725 objective=1
  > CLICK the wooden crates by the trees and gnoll camps
  note: Avoid large pulls. Then head toward Jasperlode Mine.

step "GO TO the Jasperlode Mine entrance. Follow the path around the east side of the hill." when (quest 76 is active and quest 76 is not complete) or (game is forever and quest 91723 is active and quest 91723 is not complete) or (game is forever and quest 91732 is active and quest 91732 is not complete)
  label: classic0069path
  goto "Elwynn Forest" 61.71 53.87 radius=20

step "EXPLORE Jasperlode Mine for [The Jasperlode Mine]." when quest 76 is active and quest 76 is not complete
  label: book0069
  goto "Elwynn Forest" 60.38 49.68 radius=20 optional
  complete 76
  > Walk into the mine until the exploration credit appears

step "Jasperlode Mine: Delicate Instruments and Good Steel" when (game is forever and quest 91723 is active and quest 91723 is not complete) or (game is forever and quest 91732 is active and quest 91732 is not complete)
  label: grouped_forever91723complete
  goto "Elwynn Forest" 61.4 53.2 radius=20 optional when game is forever and quest 91723 is active
  complete 91723 objective=1 when game is forever and quest 91723 is active
  > KILL 8 Kobold Geomancer in and around the mine
  goto "Elwynn Forest" 60.8 52.7 radius=20 optional when game is forever and quest 91732 is active
  complete 91732 objective=1 when game is forever and quest 91732 is active
  > CLICK Mining Tools (metal buckets) inside the mine until you have 4
  note: SKIP [Rare Books]: Geosculptor Yip is elite. Avoid Mother Fang and other named elites deeper in the mine.

step "LEAVE Jasperlode Mine the way you came in." when subzone is "Jasperlode Mine"
  label: classic0069exit
  goto "Elwynn Forest" 61.74 53.88 radius=20
  note: Then head south. Forever: past the wolves to Hamish and Blixie. Classic: straight on to Guard Thomas at the Eastvale bridge.

step "LOOT 7 Rough Wolf Pelt from Gray Forest Wolves and Prowlers." when game is forever and quest 91751 is active and quest 91751 is not complete
  label: do91751
  goto "Elwynn Forest" 64.8 63.4 radius=20 optional
  complete 91751
  note: The wolves roam the slopes between Jasperlode and Hamish.

step "TURN IN [Delicate Instruments] (Part 1) to Hamish Bergwort." when game is forever and quest 91723 is active and quest 91723 is complete
  label: forever91723turnin
  goto "Elwynn Forest" 65.1 69.8 radius=20 optional
  turnin 91723

step "ACCEPT [Delicate Instruments] (Part 2) from Hamish Bergwort." when game is forever and quest 91723 is completed and quest 91724 is not completed and quest 91724 is not active
  label: forever91724accept
  goto "Elwynn Forest" 65.1 69.8 radius=20 optional
  accept 91724
  note: The Defias Rogue Wizards are at Stone Cairn Lake. You kill them at the end of eastern pass 2. Now walk east along the road to Guard Thomas at the bridge.

step "TURN IN [Stolen Enchanting Supplies] to Blixie Fitzwink." when game is forever and quest 91725 is active and quest 91725 is complete
  label: spf02_supplies_turnin_early
  goto "Elwynn Forest" 63.2 72.6 radius=20 optional
  turnin 91725
  note: Continue east to Guard Thomas.

step "TURN IN [Report to Thomas] to Guard Thomas." when quest 71 is active
  label: book0091
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  note: End of eastern pass 1. Hand in everything Thomas can take now.
  turnin 71

step "ACCEPT [Deliver Thomas' Report] from Guard Thomas." when quest 71 is completed and quest 39 is not completed and quest 39 is not active
  label: book0092
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  accept 39
  note: Marshal Dughan in Goldshire takes this. His follow-up sends you back here for eastern pass 2.

step "TURN IN [Protect the Frontier] to Guard Thomas." when (quest 52 is active) and quest 52 is complete
  label: book0089
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  turnin 52

step "TURN IN [Bounty on Murlocs] to Guard Thomas." when (quest 46 is active) and quest 46 is complete
  label: book0090
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  turnin 46

step "ACCEPT [Bounty on Murlocs] from Guard Thomas, if you were below level 7 on your first visit." when level >= 7 and quest 46 is not completed and quest 46 is not active
  label: book0073b
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  accept 46
  note: The fins then come from the river murlocs on eastern pass 2. Then follow the road west to Goldshire (your hearthstone works too if it is ready).

step "TURN IN [Rough Wolf Pelts] to Helene Peltskinner." when game is forever and quest 91751 is active and quest 91751 is complete
  label: give91751
  goto "Elwynn Forest" 46.2 62.2 radius=20 optional
  turnin 91751
  note: Circuit 5 | Goldshire visit between the two eastern passes. Helene is beside the road at Crystal Lake.

step "TURN IN [Collecting Kelp] to William Pestle." when (quest 112 is active) and quest 112 is complete
  label: book0094
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  note: William Pestle, then Marshal Dughan and Smith Argus, then Remy.
  turnin 112

step "ACCEPT [The Escape] from William Pestle." when (quest 114 is not completed and quest 114 is not active) and quest 112 is completed
  label: book0095
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  accept 114
  note: Classic: Maybell is on the final circuit. Forever: you take it to her right after Remy.

step "ACCEPT [Divine Grace] from Priestess Josetta." when game is forever and class is priest and quest 94774 is not completed and quest 94774 is not active and level >= 10
  label: spf_class_94774
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  accept 94774
  note: Class quest pickup only. Complete it in the separate class guide.

step "ACCEPT [Speak with Jennea] from Zaldimar Wefhellt." when class is mage and quest 1860 is not completed and quest 1860 is not active and level >= 10
  label: spf_class_1860
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  accept 1860
  note: Class quest pickup only. Complete it in the separate class guide.

step "ACCEPT [Gakin's Summons] from Remen Marcot." when class is warlock and quest 1685 is not completed and quest 1685 is not active and level >= 10
  label: spf_class_1685
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  accept 1685
  note: Class quest pickup only. Complete it in the separate class guide.

step "ACCEPT [Taming the Beast] from Josephine Carson." when game is forever and class is hunter and level >= 10 and quest 94792 is not completed and quest 94792 is not active
  label: spf_class_94792
  note: Find Josephine Carson with the Goldshire trainers. Pickup only; use the separate class guide to complete it.
  accept 94792

step "TURN IN [The Jasperlode Mine] to Marshal Dughan." when quest 76 is active and quest 76 is complete
  label: book0096
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 76

step "TURN IN [Deliver Thomas' Report] to Marshal Dughan." when quest 39 is active
  label: book0098
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 39

step "ACCEPT [Cloth and Leather Armor] from Marshal Dughan." when quest 39 is completed and quest 59 is not completed and quest 59 is not active
  label: book0059armoraccept
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  accept 59
  note: Deliver it to Sara Timberlain in Eastvale on eastern pass 2.

step "ACCEPT [Westbrook Garrison Needs Help!] from Marshal Dughan." when (quest 239 is not completed and quest 239 is not active) and quest 76 is completed
  label: book0097
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  accept 239

step "TURN IN [Book Return] to Marshal Dughan." when game is forever and quest 91775 is active and quest 91775 is complete
  label: forever91775turnin2
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  note: Only if you finished it on your own.
  turnin 91775

step "ACCEPT [Elmore's Task] from Smith Argus, inside the Goldshire smithy." when quest 1097 is not completed and quest 1097 is not active
  label: spf1097_accept
  goto "Elwynn Forest" 41.71 65.55 radius=20 optional
  accept 1097
  > Deliver this to Grimand Elmore in Stormwind's Dwarven District in Chapter 3.

step "ACCEPT [Stolen Enchanting Supplies] from Blixie Fitzwink, if you were below level 7 on eastern pass 1." when game is forever and level >= 7 and quest 91725 is not completed and quest 91725 is not active
  label: forever91725accept2
  goto "Elwynn Forest" 63.2 72.6 radius=20 optional
  accept 91725
  note: She stands beside the road. Then go south-east to Brackwell Pumpkin Patch.

step "KILL Defias Bandits and Defias Rogue Wizards at Brackwell Pumpkin Patch until you have 6 Red Linen Bandana for [Red Linen Goods]." when quest 83 is active and quest 83 is not complete
  label: book0079
  goto "Elwynn Forest" 69.49 79.29 radius=20 optional
  complete 83 objective=1 count=6
  note: Circuit 6 | Eastern pass 2, starting at Brackwell Pumpkin Patch south of the road. Stay outside the farmhouse: the named mobs inside are dangerous solo.

step "KILL Defias Bandits and Defias Rogue Wizards at Brackwell until a Westfall Deed drops." when quest 184 is not completed and quest 184 is not active and item 1972 < 1
  label: book0080
  goto "Elwynn Forest" 69.49 79.29 radius=20 optional
  collect 1972 count=1 for=184
  note: About 3% per Defias, so expect around 30 kills. Do not skip it: the deed starts [Furlbrow's Deed] (590 XP) and the kills are XP too.

step "USE the Westfall Deed to accept [Furlbrow's Deed]." when quest 184 is not completed and quest 184 is not active and item 1972 >= 1
  label: spf184_accept
  use 1972
  accept 184
  > Click the Quest Item Button. You hand this in to Farmer Furlbrow at the Westfall entrance later.

step "KILL Princess for the Brass Collar for [Princess Must Die!]." when level >= 9 and quest 88 is active and quest 88 is not complete
  label: book0083
  goto "Elwynn Forest" 69.7 79.6 radius=20 optional
  complete 88
  note: She patrols the pumpkin patch with two level 7 Porcine Entourage. Pull the guards first. Ma Stonefield takes the collar on the final circuit.

step "ACCEPT [Downstream] from Ormin Pelford, if you were below level 7 on eastern pass 1." when game is forever and level >= 7 and quest 91733 is not completed and quest 91733 is not active
  label: forever91733accept2
  goto "Elwynn Forest" 76.5 71.9 radius=20 optional
  accept 91733
  note: From Brackwell go east across the bridge to Ormin, then follow the river south for the items.

step "RECOVER the Waterlogged Saw for [Downstream]." when game is forever and quest 91733 is active and quest 91733 is not complete
  label: forever91733complete2
  goto "Elwynn Forest" 74.3 76.3 radius=20 optional
  note: Walk east to the river and follow it south. Click the item on the riverbank.
  complete 91733 objective=2

step "RECOVER the Waterlogged Axe for [Downstream]." when game is forever and quest 91733 is active and quest 91733 is not complete
  label: forever91733complete1
  goto "Elwynn Forest" 76.8 82.4 radius=20 optional
  note: Further south on the riverbank. Avoid Croaky (elite murloc) and dense murloc packs.
  complete 91733 objective=1

step "RECOVER the Waterlogged Toolbox for [Downstream]." when game is forever and quest 91733 is active and quest 91733 is not complete
  label: forever91733complete3
  goto "Elwynn Forest" 77.26 86.80 radius=20 optional
  note: Underwater by the sunken boat. Croaky (level 11 elite) patrols nearby; wait for him to move away. SKIP [Croaky's Head]: it drops from Croaky.
  complete 91733 objective=3

step "FINISH [Bounty on Murlocs]: KILL Murloc Lurkers and Foragers along the river." when quest 46 is active and quest 46 is not complete
  label: book0086b
  goto "Elwynn Forest" 76.6 83.0 radius=20 optional
  complete 46 objective=1 count=8
  note: Only if Rolf's camp did not give all 8 fins.

step "FINISH [Protect the Frontier]: KILL the remaining Prowlers and Young Forest Bears." when quest 52 is active and quest 52 is not complete
  label: book0089b
  goto "Elwynn Forest" 78.2 79.6 radius=20 optional
  complete 52 objective=1 count=8
  > KILL 8 Prowler
  complete 52 objective=2 count=5
  > KILL 5 Young Forest Bear
  note: Prowlers and bears roam both sides of the river south of Eastvale. Then walk north to Guard Thomas.

step "TURN IN [Protect the Frontier] to Guard Thomas." when (quest 52 is active) and quest 52 is complete
  label: book0089c
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  turnin 52
  note: Eastvale turn-ins, west to east: Thomas, Ormin, Sara, Raelen, Hagar.

step "TURN IN [Bounty on Murlocs] to Guard Thomas." when (quest 46 is active) and quest 46 is complete
  label: book0090b
  goto "Elwynn Forest" 74.0 72.2 radius=20 optional
  turnin 46

step "TURN IN [Downstream] to Ormin Pelford." when game is forever and quest 91733 is active and quest 91733 is complete
  label: forever91733turnin
  goto "Elwynn Forest" 76.5 71.9 radius=20 optional
  turnin 91733

step "TURN IN [Cloth and Leather Armor] to Sara Timberlain." when quest 59 is active
  label: book0059armorturnin
  goto "Elwynn Forest" 79.5 68.8 radius=20 optional
  turnin 59

step "TURN IN [Red Linen Goods] to Sara Timberlain." when (quest 83 is active) and quest 83 is complete
  label: book0082
  goto "Elwynn Forest" 79.5 68.8 radius=20 optional
  turnin 83

step "TURN IN [A Bundle of Trouble] to Supervisor Raelen." when (quest 5545 is active) and quest 5545 is complete
  label: book0081
  goto "Elwynn Forest" 81.4 66.1 radius=20 optional
  turnin 5545
  note: Classic: Eastvale is done. Head south-west to Maybell at the Maclure Vineyards (hearth to Goldshire first if it is ready, then walk south).

step "TURN IN [Good Steel] to Hagar Lowe." when game is forever and quest 91732 is active and quest 91732 is complete
  label: forever91732turnin
  goto "Elwynn Forest" 82.5 63.8 radius=20 optional
  turnin 91732

step "Return south along the road to Three Corners." when zone is "Redridge Mountains"
  label: spf02_redridge_return
  goto "Redridge Mountains" 15.3 71.5 radius=20 when game is classic
  goto "Redridge Mountains" 10.37 71.26 radius=20 when game is forever
  note: Recovery only for characters already in Redridge from the earlier guide version. Lakeshire flight path and Encroaching Gnolls are scheduled for Chapter 06.

step "Follow the westbound road back into Elwynn Forest." when zone is "Redridge Mountains"
  label: spf02_elwynn_return
  enter "Elwynn Forest"

step "KILL 6 Defias Rogue Wizards at Stone Cairn Lake for [Delicate Instruments] (Part 2)." when game is forever and quest 91724 is active and quest 91724 is not complete
  label: forever91724complete
  goto "Elwynn Forest" 74.13 51.34 radius=20 optional
  complete 91724 objective=1
  note: North of Eastvale, on the lake's west side. Pull the casters singly, then go north-west to the crates for Blixie.

step "COLLECT 5 Stolen Enchanting Supplies north-west of Stone Cairn Lake." when game is forever and quest 91725 is active and quest 91725 is not complete
  label: forever91725complete
  goto "Elwynn Forest" 67.56 41.42 radius=20 optional
  complete 91725 objective=1
  > CLICK the wooden crates by the trees and gnoll camps
  note: Avoid large pulls. Then go south to Hamish and Blixie.

step "TURN IN [Delicate Instruments] (Part 2) to Hamish Bergwort." when game is forever and quest 91724 is active and quest 91724 is complete
  label: forever91724turnin
  goto "Elwynn Forest" 65.1 69.8 radius=20 optional
  turnin 91724
  note: Blixie stands just south-west of Hamish.

step "TURN IN [Stolen Enchanting Supplies] to Blixie Fitzwink." when game is forever and quest 91725 is active and quest 91725 is complete
  label: forever91725turnin
  goto "Elwynn Forest" 63.2 72.6 radius=20 optional
  turnin 91725
  note: Continue to the final farm circuit.

step "TURN IN [The Escape] to Maybell Maclure." when game is forever and quest 114 is active
  label: forever114turnin
  goto "Elwynn Forest" 43.2 89.6 radius=20 optional
  turnin 114

step "TURN IN [The Escape] to Maybell Maclure." when quest 114 is active
  label: book0099
  goto "Elwynn Forest" 43.2 89.6 radius=20 optional
  turnin 114
  note: Circuit 7 | Final circuit: Maybell, the Stonefield Farm, then Westbrook Garrison.

step "TURN IN [Princess Must Die!] to Ma Stonefield." when game is classic and quest 88 is active and quest 88 is complete
  label: book0100
  goto "Elwynn Forest" 34.7 84.5 radius=20 optional
  turnin 88

step "TURN IN [Princess Must Die!] to Ma Stonefield." when game is forever and quest 88 is active and quest 88 is complete
  label: forever0100
  goto "Elwynn Forest" 34.7 84.5 radius=20 optional
  turnin 88
  note: The Stonefield Farm is just east of the gnoll camps.

step "BUY 4 Shiny Red Apples from Homer Stonefield for the Applejack Still." when game is forever and quest 91736 is not completed and quest 91738 is not completed and item 247824 < 1 and item 4536 < 4
  label: forever91736apples
  goto "Elwynn Forest" 34.7 84.5 radius=20 optional
  collect 4536 count=4
  note: Homer is at the Stonefield Farm. Apples already looted count toward the four.

step "GO TO the uphill path to the Applejack Still." when game is forever and quest 91736 is not completed and quest 91738 is not completed and item 247824 < 1
  label: forever91736path
  goto "Elwynn Forest" 28.0 59.0 radius=20
  note: Circuit 7 | Final circuit. The still is in the house at Thunder Falls. Follow the path uphill; do not jump off the cliffs.

step "TURN IN [Applejack Still] at the Applejack Still for Thunder Applejack." when game is forever and quest 91736 is active and quest 91736 is complete
  label: forever91736still
  goto "Elwynn Forest" 24.5 58.1 radius=20 optional
  turnin 91736
  note: Recovery only if the server exposes an active quest. Otherwise the next step tracks the reward item.

step "CLICK the Applejack Still to exchange 4 Shiny Red Apples for Thunder Applejack." when game is forever and quest 91738 is not completed and item 247824 < 1 and item 4536 >= 4
  label: forever91736accept
  goto "Elwynn Forest" 24.5 58.1 radius=20 optional
  collect 247824 count=1
  note: Click the still inside the house. The exchange is direct, so do not wait for a quest to appear in the log. Keep the drink for Sergeant De Vries.

step "TURN IN [Westbrook Garrison Needs Help!] to Deputy Rainer." when quest 239 is active
  label: book0101
  goto "Elwynn Forest" 24.2 74.4 radius=20 optional
  turnin 239

step "ACCEPT [Riverpaw Gnoll Bounty] from Deputy Rainer." when quest 11 is not completed and quest 11 is not active
  label: book0102
  goto "Elwynn Forest" 24.2 74.4 radius=20 optional
  accept 11

step "ACCEPT [Report to Gryan Stoutmantle] from Deputy Rainer." when quest 109 is not completed and quest 109 is not active
  label: book0106
  goto "Elwynn Forest" 24.2 74.4 radius=20 optional
  accept 109
  note: Carry this into Westfall.

step "TURN IN [An Apple Treat] directly to Sergeant De Vries." when game is forever and item 247824 >= 1 and quest 91738 is not completed and quest 91738 is not active
  label: forever91738accept
  goto "Elwynn Forest" 24.1 73.2 radius=20 optional
  turnin 91738
  note: Speak to the sergeant inside the barracks and hand over the drink. If the server offers an accept dialog first, accept it and immediately hand it in. Confirm the quest is rewarded before advancing manually if needed.

step "TURN IN [An Apple Treat] to Sergeant De Vries." when game is forever and quest 91738 is active and quest 91738 is complete
  label: forever91738turnin
  goto "Elwynn Forest" 24.1 73.2 radius=20 optional
  turnin 91738

step "KILL Riverpaw Outrunners and Riverpaw Runts until you have 8 Painted Gnoll Armband for [Riverpaw Gnoll Bounty]." when quest 11 is active and quest 11 is not complete
  label: book0103
  goto "Elwynn Forest" 26.4 89.3 radius=20 optional
  complete 11 objective=1 count=8
  note: South of Westbrook, along the river.

step "KILL Riverpaw gnolls until a Gold Pickup Schedule drops." when quest 123 is not completed and quest 123 is not active and item 1307 < 1
  label: book0104
  goto "Elwynn Forest" 26.4 89.3 radius=20 optional
  collect 1307 count=1 for=123
  note: About 3% from Riverpaw Runts and Outrunners; Gruff Swiftbite (rare, roams these camps) drops it 86% of the time. Do not skip it: keep the schedule in your bags, Chapter 6 starts [The Collector] and [Manhunt] from it.

step "TURN IN [Riverpaw Gnoll Bounty] to Deputy Rainer." when (quest 11 is active) and quest 11 is complete
  label: book0105
  goto "Elwynn Forest" 24.2 74.4 radius=20 optional
  turnin 11

step "Elwynn Forest is done. The next chapter takes you north along the road to Stormwind."
  label: spf02_end
  goto "Elwynn Forest" 24.2 74.4 radius=40
  note: This step ticks off at Westbrook Garrison and loads Chapter 03. Rare Books, if completed independently, is handled on the onward trip. Lakeshire flight path and Encroaching Gnolls are scheduled for Chapter 06.
]])
