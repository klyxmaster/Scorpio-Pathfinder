ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1411 "Durotar"
  zone 1454 "Orgrimmar"
  quest 784 "Vanquish the Betrayers"
  quest 786 "Thwarting Kolkar Aggression"
  quest 791 "Carry Your Weight"
  quest 805 "Report to Sen'jin Village"
  quest 806 "Dark Storms"
  quest 808 "Minshina's Skull"
  quest 809 "Ak'Zeloth"
  quest 812 "Need for a Cure"
  quest 813 "Finding the Antidote"
  quest 815 "Break a Few Eggs"
  quest 816 "Lost But Not Forgotten"
  quest 817 "Practical Prey"
  quest 818 "A Solvent Spirit"
  quest 823 "Report to Orgnil"
  quest 825 "From The Wreckage...."
  quest 826 "Zalazane"
  quest 827 "Skull Rock"
  quest 828 "Margoz"
  quest 829 "Neeru Fireblade"
  quest 830 "The Admiral's Orders"
  quest 831 "The Admiral's Orders"
  quest 832 "Burning Shadows"
  quest 834 "Winds in the Desert"
  quest 835 "Securing the Lines"
  quest 837 "Encroachment"
  quest 840 "Conscript of the Horde"
  quest 2161 "A Peon's Burden"
  quest 5726 "Hidden Enemies"
  quest 5727 "Hidden Enemies"
  item 14544 "Lieutenant's Insignia"
  quest 96604 "The Great Outdoors"
  quest 96652 "The Adventurer"
  quest 96821 "Legging It"
  quest 96822 "For Honor"
  quest 96825 "This Fruit Could Bite Back"
  quest 96876 "Ukor's Lost Pack"
  quest 96877 "Halikor's Hoof"
  quest 97223 "Bloodtalon Matriarch"
  quest 97225 "Forgotten Loa Idols"
  quest 97281 "A Simmering Storm"
  quest 97282 "Stormy Potential"
  quest 99048 "A Missing Hand"
  quest 99049 "Threat from Below"
  quest 99051 "Threat from Below"
  quest 99052 "Threat from Below"
  quest 99123 "Lost in the Shadows"
  quest 97242 "Yelmak's Medley"
  quest 97246 "Meal Appeal"
  quest 97249 "Favorite Food"
  quest 97275 "Whuut's the Rush"
  quest 97326 "Rocks to Rests"
  item 4881 "Aged Envelope"
  item 4903 "Eye of Burning Shadow"
  item 275722 "Ukor's Lost Pack"
  item 275723 "Halikor's Hoof"
  item 277661 "Dull Storm Orb"

guide h-02-durotar
title: Chapter 02: Durotar (6-12)
group: Scorpio Leveling
games: classic, forever
faction: horde
races: orc, troll
levels: 6-12
version: 23
next: h-03-barrens

step "TURN IN [Report to Sen'jin Village] to Master Gadrin" when quest 805 is active
  label: book0002
  goto "Durotar" 55.9 74.7 radius=20 optional
  turnin 805

step "LEVEL CHECK: reach level 5 after reporting to Master Gadrin, only if still short before the local pickups." when level < 5
  label: cp46_level5
  goto "Durotar" 54.2 73.3 radius=20 optional
  grind 5
  note: Finish any remaining eligible Valley quests before deliberate grinding; retain this safeguard for the level-5 Sen'jin quests.

step "ACCEPT [Report to Orgnil] from Master Gadrin" when quest 823 is not completed and quest 823 is not active
  label: book0003
  goto "Durotar" 55.9 74.7 radius=20 optional
  accept 823

step "ACCEPT [Minshina's Skull] from Master Gadrin" when quest 808 is not completed and quest 808 is not active
  label: book0007
  goto "Durotar" 55.9 74.7 radius=20 optional
  accept 808

step "ACCEPT [Zalazane] from Master Gadrin" when quest 826 is not completed and quest 826 is not active
  label: zalazane_accept
  goto "Durotar" 55.9 74.7 radius=20 optional
  accept 826

step "ACCEPT [A Solvent Spirit] from Master Vornal" when quest 818 is not completed and quest 818 is not active
  label: book0004
  goto "Durotar" 55.9 74.4 radius=20 optional
  accept 818

step "ACCEPT [Forgotten Loa Idols] from Master Vornal" when game is forever and quest 97225 is not completed and quest 97225 is not active
  label: forever97225accept
  goto "Durotar" 55.9 74.4 radius=20 optional
  accept 97225

step "ACCEPT [Practical Prey] from Vel'rin Fang" when quest 817 is not completed and quest 817 is not active
  label: book0005
  goto "Durotar" 56 73.9 radius=20 optional
  accept 817

step "ACCEPT [Legging It] from Vel'rin Fang" when game is forever and quest 96821 is not completed and quest 96821 is not active
  label: forever96821accept
  goto "Durotar" 56 73.9 radius=20 optional
  accept 96821

step "ACCEPT [Bloodtalon Matriarch] from Xar'Ti" when game is forever and quest 97223 is not completed and quest 97223 is not active
  label: matriarch_accept
  goto "Durotar" 55.3 75.5 radius=20 optional
  accept 97223

step "ACCEPT [Thwarting Kolkar Aggression] from Lar Prowltusk" when quest 786 is not completed and quest 786 is not active
  label: book0006
  goto "Durotar" 54.2 73.3 radius=20 optional
  accept 786
  note: Lar patrols between (54.2, 73.3) and (54.08, 76.37). Check both locations.

step "Destroy the Kolkar attack plans" when (quest 786 is active)
  label: kolkar_plans
  goto "Durotar" 49.8 81.3 radius=45 optional when quest 786 is active and quest 786 is not complete
  complete 786 objective="Valley of Trials" when quest 786 is active
  > Destroy the Valley of Trials attack plan
  goto "Durotar" 47.7 77.3 radius=45 optional when quest 786 is active and quest 786 is not complete
  complete 786 objective="Sen'jin Village" when quest 786 is active
  > Destroy the Sen'jin Village attack plan
  goto "Durotar" 46.2 78.9 radius=45 optional when quest 786 is active and quest 786 is not complete
  complete 786 objective="Orgrimmar" when quest 786 is active
  > Destroy the Orgrimmar attack plan
  note: Search the three tents in Kolkar Crag.

step "ACCEPT [Lost in the Shadows] from Pal'juh" when game is forever and quest 99123 is not completed and quest 99123 is not active
  label: paljuh_accept
  optional
  goto "Durotar" 46.3 78.7 radius=20 optional
  accept 99123

step "ESCORT Pal'juh out of Kolkar Crag" when game is forever and quest 99123 is active
  label: paljuh_escort
  optional
  complete 99123
  note: Stay with her until the escort is finished. If she is unavailable or the escort fails, continue without it.

step "TURN IN [Thwarting Kolkar Aggression] to Lar Prowltusk" when (quest 786 is active) and quest 786 is complete
  label: book0032
  goto "Durotar" 54.2 73.3 radius=20 optional
  turnin 786
  note: Lar patrols between (54.2, 73.3) and (54.08, 76.37). Check both locations. Finish local turn-ins, then proceed to Razor Hill before visiting the Echo Isles.

step "TURN IN [Lost in the Shadows] to Master Vornal" when game is forever and quest 99123 is active and quest 99123 is complete
  label: paljuh_turnin
  optional
  goto "Durotar" 55.9 74.4 radius=20 optional
  turnin 99123

step "KILL Ridgeshade spiders along the road to Razor Hill" when (game is forever and quest 96821 is active)
  label: forever96821complete
  goto "Durotar" 52 64 radius=45 optional when game is forever and quest 96821 is active and quest 96821 is not complete
  complete 96821 objective="Ridgeshade Creeper" when game is forever and quest 96821 is active
  > Kill 6 Ridgeshade Creepers
  goto "Durotar" 52.5 61.5 radius=45 optional when game is forever and quest 96821 is active and quest 96821 is not complete
  complete 96821 objective="Ridgeshade Lurker" when game is forever and quest 96821 is active
  > Kill 6 Ridgeshade Lurkers
  note: Kill both spider types as you travel north. Complete the Kolkar Crag and escort turn-ins before leaving. Save the coastal and Echo Isles quests until Cook Torka gives you Break a Few Eggs in Razor Hill.

step "OPTIONAL: Recover Ukor's pack from Ukorsbane" when game is forever and grouped and level >= 5 and quest 96876 is not active and quest 96876 is not completed and item 275722 < 1
  label: ukorsbane_optional
  optional
  goto "Durotar" 49.8 56.6 radius=45 optional
  collect 275722
  note: Elite; fight only with help. Also check (49.2, 56.9) and (50.7, 56.3). Skip if unavailable.

step "USE Ukor's Lost Pack to accept [Ukor's Lost Pack]" when game is forever and quest 96876 is not completed and quest 96876 is not active and item 275722 >= 1
  label: ukor_pack_accept
  use 275722
  accept 96876

step "TURN IN [The Adventurer] to Brakk" when game is forever and quest 96652 is active
  label: adventurer_turnin
  goto "Durotar" 52 47.3 radius=20 optional
  turnin 96652

step "ACCEPT [The Great Outdoors] from Brakk" when game is forever and quest 96604 is not completed and quest 96604 is not active and quest 96652 is completed
  label: outdoors_accept
  optional
  goto "Durotar" 52 47.3 radius=20 optional
  accept 96604

step "REST at the campfire until Boosted Rest appears" when game is forever and quest 96604 is active
  label: outdoors_complete
  optional
  goto "Durotar" 52 47.3 radius=20 optional
  complete 96604
  > Sit near the campfire and gain Boosted Rest
  note: Sit by the campfire until Boosted Rest appears. If sitting does not register, type /sit again while seated.

step "TURN IN [The Great Outdoors] to Brakk" when game is forever and quest 96604 is active and quest 96604 is complete
  label: outdoors_turnin
  optional
  goto "Durotar" 52 47.3 radius=20 optional
  turnin 96604

step "TURN IN [Report to Orgnil] to Orgnil Soulscar" when quest 823 is active
  label: book0011
  goto "Durotar" 52.2 43.2 radius=20 optional
  turnin 823

step "TURN IN [A Peon's Burden] to Innkeeper Grosk" when quest 2161 is active
  label: book0009
  goto "Durotar" 51.5 41.6 radius=20 optional
  turnin 2161

step "TURN IN [Legging It] to Gar'Thok" when (game is forever and quest 96821 is active) and quest 96821 is complete
  label: forever96821turnin
  goto "Durotar" 52 43.5 radius=20 optional
  turnin 96821

step "ACCEPT [Vanquish the Betrayers] from Gar'Thok" when quest 784 is not completed and quest 784 is not active and (game is not forever or quest 96821 is completed)
  label: book0013
  goto "Durotar" 51.9 43.5 radius=20 optional
  accept 784
  note: SKIP Encroachment on this visit; minimum level 6. Pick it up after the Tiragarde Keep rewards before the western circuit.

step "SET your hearthstone to Razor Hill"
  label: book0010
  goto "Durotar" 51.5 41.6 radius=20 optional
  hearth set="Razor Hill"

step "ACCEPT [Carry Your Weight] from Furl Scornbrow" when quest 791 is not completed and quest 791 is not active
  label: book0015
  goto "Durotar" 49.9 40.4 radius=20 optional
  accept 791
  note: SKIP Break a Few Eggs on the first Razor Hill pass; pick it up after returning from Tiragarde Keep, before the island circuit.

step "ACCEPT [This Fruit Could Bite Back] from Cook Torka" when game is forever and quest 96825 is not completed and quest 96825 is not active
  label: forever96825accept
  goto "Durotar" 51.1 42.5 radius=20 optional
  accept 96825

step "ACCEPT [For Honor] from Turroc" when game is forever and quest 96822 is not completed and quest 96822 is not active
  label: for_honor_accept
  goto "Durotar" 54 42.6 radius=20 optional
  accept 96822

step "Complete the objectives OUTSIDE Tiragarde Keep" when (quest 784 is active) or (quest 791 is active) or (game is forever and quest 96822 is active)
  label: tiragarde_farm
  
  goto "Durotar" 57.7 56 radius=45 optional when quest 784 is active and quest 784 is not complete
  complete 784 objective="Kul Tiras Sailor" when quest 784 is active
  > Kill 10 Kul Tiras Sailors
  goto "Durotar" 59.1 56.4 radius=45 optional when quest 784 is active and quest 784 is not complete
  complete 784 objective="Kul Tiras Marine" when quest 784 is active
  > Kill 8 Kul Tiras Marines
  note: Finish all of these objectives outside the main keep before going inside. If doing For Honor, save the bow for the next step.
  goto "Durotar" 57.7 56 radius=45 optional when quest 791 is active and quest 791 is not complete
  complete 791 when quest 791 is active
  > Collect 8 Canvas Scraps from Kul Tiras Sailors or Kul Tiras Marines
  goto "Durotar" 57.3 56.4 radius=45 optional when game is forever and quest 96822 is active and quest 96822 is not complete
  complete 96822 objective="Raider's Battleaxe" when game is forever and quest 96822 is active
  > Collect the Raider's Battleaxe in the house
  goto "Durotar" 56.5 53 radius=45 optional when game is forever and quest 96822 is active and quest 96822 is not complete
  complete 96822 objective="Raider's Shield" when game is forever and quest 96822 is active
  > Collect the Raider's Shield in the watchtower
  goto "Durotar" 59.4 56.4 radius=45 optional when game is forever and quest 96822 is active and quest 96822 is not complete
  complete 96822 objective="Raider's Bow" when game is forever and quest 96822 is active
  > Collect the Raider's Bow in the house

step "ENTER Tiragarde Keep and KILL Lieutenant Benedict" when quest 784 is active
  label: tiragarde_benedict
  goto "Durotar" 59.7 58.3 radius=45 optional when quest 784 is active and quest 784 is not complete
  complete 784 objective="Lieutenant Benedict" when quest 784 is active
  > Kill Lieutenant Benedict
  note: Enter the main keep only after finishing the outside objectives. Clear enemies carefully as you advance. Loot Benedict's Key from his corpse; the chest is upstairs. Do not leave before collecting the Aged Envelope.

step "LOOT the Aged Envelope from Benedict's chest" when quest 830 is not active and quest 830 is not completed and item 4881 < 1 and quest 784 is active
  label: admiral_envelope
  optional
  goto "Durotar" 59.7 58.3 radius=45 optional
  collect 4881
  note: Use Benedict's Key to open the chest upstairs.

step "USE Aged Envelope to accept [The Admiral's Orders]" when quest 830 is not completed and quest 830 is not active and item 4881 >= 1
  label: book0022
  use 4881
  accept 830

step "TURN IN [Vanquish the Betrayers] to Gar'Thok" when (quest 784 is active) and quest 784 is complete
  label: book0034
  goto "Durotar" 51.9 43.5 radius=20 optional
  turnin 784

step "ACCEPT [From The Wreckage....] from Gar'Thok" when quest 825 is not completed and quest 825 is not active and quest 784 is completed
  label: book0035
  goto "Durotar" 51.9 43.5 radius=20 optional
  accept 825

step "TURN IN [The Admiral's Orders] to Gar'Thok" when quest 830 is active
  label: book0038
  goto "Durotar" 51.9 43.5 radius=20 optional
  turnin 830

step "ACCEPT [The Admiral's Orders] from Gar'Thok" when quest 831 is not completed and quest 831 is not active and quest 830 is completed
  label: book0039
  goto "Durotar" 51.9 43.5 radius=20 optional
  accept 831

step "TURN IN [For Honor] to Turroc" when (game is forever and quest 96822 is active) and quest 96822 is complete
  label: for_honor_turnin
  goto "Durotar" 54 42.6 radius=20 optional
  turnin 96822

step "TURN IN [Carry Your Weight] to Furl Scornbrow" when (quest 791 is active) and quest 791 is complete
  label: book0036
  goto "Durotar" 49.9 40.4 radius=20 optional
  turnin 791

step "LEVEL CHECK: reach level 6 after the Tiragarde Keep rewards, only if still short before Encroachment and Break a Few Eggs." when level < 6
  label: cp46_level6
  goto "Durotar" 48.5 48.8 radius=20 optional
  grind 6
  note: If still short, complete safe unfinished local quest objectives first.

step "ACCEPT [Encroachment] from Gar'Thok" when quest 837 is not completed and quest 837 is not active and (game is not forever or quest 96821 is completed)
  label: book0014
  goto "Durotar" 51.9 43.5 radius=20 optional
  accept 837

step "ACCEPT [Break a Few Eggs] from Cook Torka" when quest 815 is not completed and quest 815 is not active
  label: book0016
  goto "Durotar" 51.1 42.4 radius=20 optional
  accept 815

step "ACCEPT [A Missing Hand] from Orgnil Soulscar" when game is forever and quest 99048 is not completed and quest 99048 is not active and level >= 9 and quest 823 is completed
  label: missing_hand_accept
  goto "Durotar" 52.3 43.2 radius=20 optional
  accept 99048

step "TURN IN [A Missing Hand] to Heglan Shadeeye" when game is forever and quest 99048 is active
  label: missing_hand_turnin
  goto "Durotar" 58.6 45.6 radius=20 optional
  turnin 99048

step "ACCEPT [Threat from Below] from Heglan Shadeeye" when game is forever and quest 99049 is not completed and quest 99049 is not active and quest 99048 is completed and level >= 9
  label: threat_evidence_accept
  goto "Durotar" 58.6 45.6 radius=20 optional
  accept 99049

step "Collect the evidence along the eastern coast" when game is forever and quest 99049 is active and quest 99049 is not complete
  label: threat_evidence_farm
  goto "Durotar" 58.9 44.4 radius=15 optional when game is forever and quest 99049 is active and quest 99049 is not complete
  complete 99049 objective="Orcish Dagger" when game is forever and quest 99049 is active
  > Recover the Orcish Dagger from the Abandoned Dagger
  goto "Durotar" 60.1 44.8 radius=15 optional when game is forever and quest 99049 is active and quest 99049 is not complete
  complete 99049 objective="Broken Bone Trident" when game is forever and quest 99049 is active
  > Recover the Broken Bone Trident from the Weapon Piece
  goto "Durotar" 60.1 42.5 radius=15 optional when game is forever and quest 99049 is active and quest 99049 is not complete
  complete 99049 objective="Banner Scrap" when game is forever and quest 99049 is active
  > Recover the Banner Scrap from the Strange Debris
  optional
  note: Earlier guide recorded reports of unlootable objects. If an object is unavailable, use the later recovery circuit; live server status is unverified.

step "Collect the coastal wreckage supplies" when quest 825 is active
  label: coast_wreckage
  goto "Durotar" 61.9 42.3 radius=45 optional when quest 825 is active and quest 825 is not complete
  complete 825 when quest 825 is active
  > Collect 3 Gnomish Tools from submerged toolboxes
  note: Starting from Razor Hill, search the shipwrecks from north to south: (61.9, 42.3), (62.1, 41.7), (62.2, 42.5), (61.8, 45.8), (62.4, 46.0), (62.0, 46.3), (64.6, 50.0), (64.4, 50.3), (63.9, 50.3), (63.8, 53.0), (64.2, 53.5), (64.7, 53.6), (61.9, 55.5), (61.4, 56.1), (62.3, 56.3), (63.6, 56.3), (63.3, 57.3), (63.2, 58.1), (62.4, 59.9), (62.5, 60.6), (62.1, 60.7). Click locations as needed. Watch your breath.

step "Collect makrura eyes and crawler mucus along the southern coast" when quest 818 is active
  label: senjin_seafood
  goto "Durotar" 60.3 70.7 radius=45 optional when quest 818 is active and quest 818 is not complete
  complete 818 objective="Intact Makrura Eye" when quest 818 is active
  > Collect 4 Intact Makrura Eyes from Makrura Clackers or Makrura Shellhides
  goto "Durotar" 66.6 68.8 radius=45 optional when quest 818 is active and quest 818 is not complete
  complete 818 objective="Crawler Mucus" when quest 818 is active
  > Collect 8 Crawler Mucus from Pygmy Surf Crawlers or Surf Crawlers
  note: Kill coastal makrura and crawlers while heading south from the wreckage to the Echo Isles.

step "Island Quests" when (quest 815 is active) or (quest 817 is active) or (game is forever and quest 97223 is active) or (game is forever and quest 97225 is active) or (quest 808 is active) or (quest 826 is active)
  label: taillasher_eggs
  goto "Durotar" 68.7 72 radius=45 optional when quest 815 is active and quest 815 is not complete
  complete 815 when quest 815 is active
  > Collect 3 Taillasher Eggs
  goto "Durotar" 68.8 72 radius=45 optional when quest 817 is active and quest 817 is not complete
  complete 817 when quest 817 is active
  > Collect 4 Durotar Tiger Furs
  goto "Durotar" 68.8 71.8 radius=45 optional when game is forever and quest 97223 is active and quest 97223 is not complete
  complete 97223 when game is forever and quest 97223 is active
  > Kill the Bloodtalon Matriarch and loot her eggs
  goto "Durotar" 66 85 radius=45 optional when game is forever and quest 97225 is active and quest 97225 is not complete
  complete 97225 when game is forever and quest 97225 is active
  > Collect 8 Forgotten Loa Idols
  goto "Durotar" 67.5 84.7 radius=45 optional when quest 826 is active and quest 826 is not complete
  complete 826 objective="Hexed Troll" when quest 826 is active
  > Kill 8 Hexed Trolls
  goto "Durotar" 67.4 84.8 radius=45 optional when quest 826 is active and quest 826 is not complete
  complete 826 objective="Voodoo Troll" when quest 826 is active
  > Kill 8 Voodoo Trolls
  goto "Durotar" 67.6 87.8 radius=45 optional when quest 826 is active and quest 826 is not complete
  complete 826 objective="Zalazane's Head" when quest 826 is active
  > Kill Zalazane and collect his head
  goto "Durotar" 67.4 87.8 radius=45 optional when quest 808 is active and quest 808 is not complete
  complete 808 when quest 808 is active
  > Loot Minshina's Skull
  note: Work on all objectives together, starting on the northern isle and heading south. Kill tigers along the way; more are near (60.7, 80.5). Fight the Matriarch only when safe. Clear nearby trolls before fighting Zalazane.

step "TURN IN [Bloodtalon Matriarch] to Xar'Ti" when (game is forever and quest 97223 is active) and quest 97223 is complete
  label: matriarch_turnin
  goto "Durotar" 55.3 75.5 radius=20 optional
  turnin 97223

step "TURN IN [A Solvent Spirit] to Master Vornal" when (quest 818 is active) and quest 818 is complete
  label: book0030
  goto "Durotar" 55.9 74.4 radius=20 optional
  turnin 818

step "TURN IN [Lost in the Shadows] to Master Vornal" when game is forever and quest 99123 is active and quest 99123 is complete
  label: paljuh_final_turnin
  goto "Durotar" 55.9 74.4 radius=20 optional
  turnin 99123

step "TURN IN [Forgotten Loa Idols] to Master Gadrin" when (game is forever and quest 97225 is active) and quest 97225 is complete
  label: forever97225turnin
  goto "Durotar" 56 74.7 radius=20 optional
  turnin 97225

step "TURN IN [Minshina's Skull] to Master Gadrin" when (quest 808 is active) and quest 808 is complete
  label: book0045
  goto "Durotar" 55.9 74.7 radius=20 optional
  turnin 808

step "TURN IN [Zalazane] to Master Gadrin" when (quest 826 is active) and quest 826 is complete
  label: book0047
  goto "Durotar" 55.9 74.7 radius=20 optional
  turnin 826

step "TURN IN [Practical Prey] to Vel'rin Fang" when (quest 817 is active) and quest 817 is complete
  label: book0031
  goto "Durotar" 56 73.9 radius=20 optional
  turnin 817

step "TURN IN [Ukor's Lost Pack] to Ukor" when game is forever and quest 96876 is active
  label: ukor_pack_turnin
  goto "Durotar" 52.1 68.3 radius=20 optional
  turnin 96876
  note: Only if you obtained the pack. Turn in to Ukor on the road north before using your hearthstone.

step "HEARTH to Razor Hill"
  label: hearth_razor_hill
  optional
  hearth
  note: If your Hearthstone is on cooldown, skip this step and travel north by road.

step "RETURN to Razor Hill"
  label: book0033
  goto "Durotar" 51.9 43.5 radius=75

step "TURN IN [From The Wreckage....] to Gar'Thok" when (quest 825 is active) and quest 825 is complete
  label: book0048
  goto "Durotar" 51.9 43.5 radius=20 optional
  turnin 825

step "TURN IN [Break a Few Eggs] to Cook Torka" when (quest 815 is active) and quest 815 is complete
  label: book0037
  goto "Durotar" 51.1 42.4 radius=20 optional
  turnin 815

step "ACCEPT [A Missing Hand] from Orgnil Soulscar" when game is forever and quest 99048 is not completed and quest 99048 is not active and level >= 9 and quest 823 is completed
  label: cp24_mid_missing_hand_accept
  goto "Durotar" 52.3 43.2 radius=20 optional
  accept 99048

step "TURN IN [A Missing Hand] to Heglan Shadeeye" when game is forever and quest 99048 is active
  label: cp24_mid_missing_hand_turnin
  goto "Durotar" 58.6 45.6 radius=20 optional
  turnin 99048

step "ACCEPT [Threat from Below] from Heglan Shadeeye" when game is forever and quest 99049 is not completed and quest 99049 is not active and quest 99048 is completed and level >= 9
  label: cp24_mid_threat_evidence_accept
  goto "Durotar" 58.6 45.6 radius=20 optional
  accept 99049

step "Collect the evidence along the eastern coast" when game is forever and quest 99049 is active and quest 99049 is not complete
  label: cp24_mid_threat_evidence_farm
  goto "Durotar" 58.9 44.4 radius=15 optional when game is forever and quest 99049 is active and quest 99049 is not complete
  complete 99049 objective="Orcish Dagger" when game is forever and quest 99049 is active
  > Recover the Orcish Dagger from the Abandoned Dagger
  goto "Durotar" 60.1 44.8 radius=15 optional when game is forever and quest 99049 is active and quest 99049 is not complete
  complete 99049 objective="Broken Bone Trident" when game is forever and quest 99049 is active
  > Recover the Broken Bone Trident from the Weapon Piece
  goto "Durotar" 60.1 42.5 radius=15 optional when game is forever and quest 99049 is active and quest 99049 is not complete
  complete 99049 objective="Banner Scrap" when game is forever and quest 99049 is active
  > Recover the Banner Scrap from the Strange Debris
  optional
  note: Earlier guide recorded reports of unlootable objects. If an object is unavailable, use the later recovery circuit; live server status is unverified.

step "TURN IN [Threat from Below] to Orgnil Soulscar" when game is forever and quest 99049 is active and quest 99049 is complete
  label: threat_evidence_turnin
  goto "Durotar" 52.3 43.2 radius=20 optional
  turnin 99049

step "ACCEPT [Threat from Below] from Orgnil Soulscar" when game is forever and quest 99051 is not completed and quest 99051 is not active and quest 99049 is completed
  label: threat_naga_accept
  goto "Durotar" 52.3 43.2 radius=20 optional
  accept 99051

step "REACH level 8 before the northern quest circuit" when level < 8
  label: level8
  goto "Durotar" 48.5 48.8 radius=45 optional
  grind 8
  note: Finish nearby normal mobs or outstanding objectives.

step "ACCEPT [Dark Storms] from Orgnil Soulscar" when quest 806 is not completed and quest 806 is not active and quest 823 is completed
  label: book0012
  goto "Durotar" 52.2 43.2 radius=20 optional
  accept 806

step "Complete the western Razormane and cactus objectives" when (quest 837 is active) or (game is forever and quest 96825 is active)
  label: razormane_farm
  goto "Durotar" 48.5 48.8 radius=45 optional when quest 837 is active and quest 837 is not complete
  complete 837 objective="Razormane Quilboar" when quest 837 is active
  > Kill 4 Razormane Quilboars
  goto "Durotar" 46.8 49.4 radius=45 optional when quest 837 is active and quest 837 is not complete
  complete 837 objective="Razormane Scout" when quest 837 is active
  > Kill 4 Razormane Scouts
  goto "Durotar" 47 49 radius=45 optional when game is forever and quest 96825 is active and quest 96825 is not complete
  complete 96825 when game is forever and quest 96825 is active
  > Collect 8 Prickly Pear Fruits
  goto "Durotar" 43.1 38.8 radius=45 optional when quest 837 is active and quest 837 is not complete
  complete 837 objective="Razormane Dustrunner" when quest 837 is active
  > Kill 4 Razormane Dustrunners
  goto "Durotar" 43.2 39.2 radius=45 optional when quest 837 is active and quest 837 is not complete
  complete 837 objective="Razormane Battleguard" when quest 837 is active
  > Kill 4 Razormane Battleguards

step "ACCEPT [Lost But Not Forgotten] from Misha Tor'kren" when quest 816 is not completed and quest 816 is not active
  label: lost_not_forgotten_accept
  goto "Durotar" 43.1 30.3 radius=20 optional
  accept 816

step "Find Kron's amulet along the Southfury River" when (quest 816 is active)
  label: kron_amulet
  goto "Durotar" 33.5 35.3 radius=20 optional when quest 816 is active and quest 816 is not complete
  note: Search north and south along the Southfury River for Durotar Crocolisks.
  complete 816 when quest 816 is active
  > Kill Durotar crocolisks until Kron's Amulet drops

step "TURN IN [Lost But Not Forgotten] to Misha Tor'kren" when (quest 816 is active) and quest 816 is complete
  label: lost_not_forgotten_turnin
  goto "Durotar" 43.1 30.3 radius=20 optional
  turnin 816

step "ACCEPT [Winds in the Desert] from Rezlak" when quest 834 is not completed and quest 834 is not active
  label: book0054
  goto "Durotar" 46.4 22.9 radius=20 optional
  accept 834

step "Recover the stolen supplies" when quest 834 is active
  label: northern_supplies
  goto "Durotar" 49.4 28.3 radius=45 optional when quest 834 is active and quest 834 is not complete
  complete 834 when quest 834 is active
  > Collect 5 Stolen Supply Sacks

step "TURN IN [Winds in the Desert] to Rezlak" when (quest 834 is active) and quest 834 is complete
  label: book0057
  goto "Durotar" 46.4 22.9 radius=20 optional
  turnin 834

step "ACCEPT [Securing the Lines] from Rezlak" when quest 835 is not completed and quest 835 is not active and quest 834 is completed
  label: book0058
  goto "Durotar" 46.4 22.9 radius=20 optional
  accept 835

step "Clear the Dustwind harpies" when (quest 835 is active)
  label: harpy_farm
  goto "Durotar" 53.2 23.9 radius=45 optional when quest 835 is active and quest 835 is not complete
  complete 835 objective="Dustwind Savage" when quest 835 is active
  > Kill 12 Dustwind Savages
  goto "Durotar" 52 21.9 radius=45 optional when quest 835 is active and quest 835 is not complete
  complete 835 objective="Dustwind Storm Witch" when quest 835 is active
  > Kill 8 Dustwind Storm Witches
  note: Forever: watch for the Dull Storm Orb from the harpies.

step "KILL Dustwind Storm Witches until the Dull Storm Orb drops." when game is forever and level >= 7 and quest 97281 is not active and quest 97281 is not completed and item 277661 < 1
  label: storm_orb_optional
  goto "Durotar" 53.10 24.08 radius=20 optional
  collect 277661
  > KILL Dustwind Storm Witch at Thunder Ridge until 1 Dull Storm Orb drops
  note: Required drop. Keep killing harpies until it drops; the kills are good XP.

step "USE Dull Storm Orb to accept [A Simmering Storm]" when game is forever and quest 97281 is not completed and quest 97281 is not active and item 277661 >= 1
  label: storm_orb_accept
  use 277661
  accept 97281
  > Click the Quest Item Button.

step "Collect naga spinefins along the eastern coast" when game is forever and quest 99051 is active and quest 99051 is not complete
  label: naga_spinefins
  goto "Durotar" 53.2 31.4 radius=45 optional when game is forever and quest 99051 is active and quest 99051 is not complete
  complete 99051 when game is forever and quest 99051 is active
  > Collect 9 Naga Spinefins

step "TURN IN [Securing the Lines] to Rezlak" when (quest 835 is active) and quest 835 is complete
  label: book0062
  goto "Durotar" 46.4 22.9 radius=20 optional
  turnin 835

step "TURN IN [A Simmering Storm] to Rezlak" when game is forever and quest 97281 is active
  label: storm_orb_turnin
  goto "Durotar" 46.4 22.9 radius=20 optional
  turnin 97281

step "ACCEPT [Stormy Potential] from Rezlak" when game is forever and quest 97282 is not completed and quest 97282 is not active and quest 97281 is completed
  label: storm_potential_accept
  goto "Durotar" 46.4 22.9 radius=20 optional
  accept 97282

step "Complete the Thunder Ridge objectives" when (quest 806 is active) or (game is forever and quest 97282 is active)
  label: thunder_ridge_farm
  goto "Durotar" 42.1 26.7 radius=45 optional when quest 806 is active and quest 806 is not complete
  complete 806 when quest 806 is active
  > Kill Fizzle Darkstorm and loot Fizzle's Claw
  goto "Durotar" 40 28 radius=45 optional when game is forever and quest 97282 is active and quest 97282 is not complete
  complete 97282 when game is forever and quest 97282 is active
  > Collect 5 Charged Thunder Lizard Organs
  note: Clear the nearby mobs before fighting Fizzle.

step "OPTIONAL: Recover Halikor's Hoof" when game is forever and grouped and quest 96877 is not active and quest 96877 is not completed and item 275723 < 1
  label: halikor_optional
  optional
  goto "Durotar" 37.9 27.2 radius=45 optional
  collect 275723
  note: Elite; fight only with help. Also check (40.7, 30.1) or (42.0, 24.2). Skip if unavailable.

step "USE Halikor's Hoof to accept [Halikor's Hoof]" when game is forever and quest 96877 is not completed and quest 96877 is not active and item 275723 >= 1
  label: halikor_accept
  use 275723
  accept 96877

step "TURN IN [Stormy Potential] to Rezlak" when (game is forever and quest 97282 is active) and quest 97282 is complete
  label: storm_potential_turnin
  goto "Durotar" 46.4 22.9 radius=20 optional
  turnin 97282

step "TURN IN [Dark Storms] to Orgnil Soulscar" when (quest 806 is active) and quest 806 is complete
  label: book0063
  goto "Durotar" 52.2 43.2 radius=20 optional
  turnin 806
  note: Use your Razor Hill hearthstone if ready; otherwise follow the road south.

step "TURN IN [Threat from Below] to Orgnil Soulscar" when (game is forever and quest 99051 is active) and quest 99051 is complete
  label: threat_naga_turnin
  goto "Durotar" 52.3 43.2 radius=20 optional
  turnin 99051
  note: SKIP [Threat from Below] against Aggor on the solo route. Group fight.

step "ACCEPT [Threat from Below] from Orgnil Soulscar" when game is forever and quest 99052 is not completed and quest 99052 is not active and grouped and quest 99051 is completed
  label: threat_aggor_accept
  optional
  goto "Durotar" 52.3 43.2 radius=20 optional
  accept 99052

step "ACCEPT [Margoz] from Orgnil Soulscar" when quest 828 is not completed and quest 828 is not active and quest 806 is completed
  label: book0064
  goto "Durotar" 52.2 43.2 radius=20 optional
  accept 828

step "TURN IN [Encroachment] to Gar'Thok" when (quest 837 is active) and quest 837 is complete
  label: book0082
  goto "Durotar" 51.9 43.5 radius=20 optional
  turnin 837

step "TURN IN [This Fruit Could Bite Back] to Cook Torka" when (game is forever and quest 96825 is active) and quest 96825 is complete
  label: forever96825turnin
  goto "Durotar" 51.1 42.5 radius=20 optional
  turnin 96825

step "ACCEPT [Conscript of the Horde] from Takrin Pathseeker" when quest 840 is not completed and quest 840 is not active and level >= 10
  label: book0049
  goto "Durotar" 50.8 43.6 radius=20 optional
  accept 840
  note: Carry this quest to Kargal Battlescar at Far Watch Post.

step "OPTIONAL: Defeat Aggor the Young with a group" when game is forever and quest 99052 is active and grouped
  label: aggor_fight
  optional
  goto "Durotar" 59 18 radius=45 optional
  complete 99052
  note: Loot Aggor's Belt. Do not attempt this elite alone.

step "TURN IN [Margoz] to Margoz" when quest 828 is active
  label: book0065
  goto "Durotar" 56.4 20 radius=20 optional
  turnin 828

step "ACCEPT [Skull Rock] from Margoz" when quest 827 is not completed and quest 827 is not active and quest 828 is completed
  label: book0066
  goto "Durotar" 56.4 20 radius=20 optional
  accept 827

step "ENTER Orgrimmar to accept Hidden Enemies before Skull Rock" when quest 827 is active and quest 827 is not complete and quest 5726 is not active and quest 5726 is not completed and level >= 9
  label: early_skull_city
  enter "Orgrimmar"
  goto "Orgrimmar" 49 93 radius=20 optional

step "ACCEPT [Hidden Enemies] from Thrall in Grommash Hold" when quest 827 is active and quest 827 is not complete and quest 5726 is not active and quest 5726 is not completed and level >= 9
  label: early_skull_thrall
  goto "Orgrimmar" 31.7 37.8 radius=20 optional
  accept 5726
  note: Collect the Lieutenant's Insignia with the Searing Collars in Skull Rock.

step "TURN IN [The Admiral's Orders] to Nazgrel" when zone is "Orgrimmar" and quest 831 is active
  label: early_skull_nazgrel
  goto "Orgrimmar" 32.3 35.8 radius=20 optional
  turnin 831

step "LEAVE Orgrimmar for Skull Rock" when zone is "Orgrimmar"
  label: early_skull_leave
  leave "Orgrimmar"

step "Enter Skull Rock from the coast." when (quest 827 is active and quest 827 is not complete) or (quest 5726 is active and quest 5726 is not complete)
  label: skullMouth02
  goto "Durotar" 55.1 9.91 radius=20

step "Collect Burning Blade collars inside Skull Rock" when (quest 827 is active and quest 827 is not complete) or (quest 5726 is active and quest 5726 is not complete)
  label: book0067
  goto "Durotar" 54.06 8.86 radius=20 optional when (quest 827 is active and quest 827 is not complete) or (quest 5726 is active and quest 5726 is not complete)
  complete 827 when quest 827 is active
  > Collect 6 Searing Collars from Burning Blade cultists
  complete 5726 when quest 5726 is active
  > Collect 1 Lieutenant's Insignia from Burning Blade cultists
  note: If Gazz'uz is safely available, recover the Eye of Burning Shadow.

step "Hunt Gazz'uz for the Eye of Burning Shadow." when quest 832 is not active and quest 832 is not completed and item 4903 < 1
  label: eye02
  optional
  goto "Durotar" 52.6 8.8 radius=20 optional
  collect 4903 count=1
  note: Clear cultists first. Check the side passages near 51.81, 10.05. If unsafe, skip; do not return solely for this optional encounter.
  note: Gazz'uz is level 14 with a voidwalker; skip if unsafe.

step "USE Eye of Burning Shadow to accept [Burning Shadows]" when quest 832 is not completed and quest 832 is not active and item 4903 >= 1
  label: burning_shadows_accept
  use 4903
  accept 832

step "Retrace the passage past the cultists." when zone is "Durotar"
  label: skullBend02
  goto "Durotar" 54.06 8.86 radius=20
  requires: skullMouth02

step "Leave Skull Rock and follow the coast to Margoz."
  label: skullExit02
  goto "Durotar" 55.1 9.91 radius=20
  requires: skullBend02

step "TURN IN [Skull Rock] to Margoz" when (quest 827 is active) and quest 827 is complete
  label: book0068
  goto "Durotar" 56.4 20 radius=20 optional
  turnin 827

step "ACCEPT [Neeru Fireblade] from Margoz" when quest 829 is not completed and quest 829 is not active and quest 827 is completed
  label: book0069
  goto "Durotar" 56.4 20 radius=20 optional
  accept 829

step "ACCEPT [Need for a Cure] from Rhinag" when quest 812 is not completed and quest 812 is not active
  label: book0055
  goto "Durotar" 41.5 18.6 radius=20 optional
  accept 812
  note: This quest has a 45-minute timer. Accept it just before entering Orgrimmar; prioritize the antidote chain. If it expires, abandon and reaccept it from Rhinag.

step "ENTER Orgrimmar"
  label: book0070
  enter "Orgrimmar"
  goto "Orgrimmar" 49 93 radius=20 optional

step "ACCEPT [Meal Appeal] from Thatog" when game is forever and quest 97246 is not completed and quest 97246 is not active
  label: forever97246accept
  goto "Orgrimmar" 55.6 72.0 radius=20 optional
  accept 97246
  note: Top floor of the building. Take the ramp up.

step "LEARN the Orgrimmar flight path from Doras"
  label: book0071
  goto "Orgrimmar" 45.1 63.9 radius=20 optional
  taxi "Orgrimmar"

step "TURN IN [Meal Appeal] to Borstan" when game is forever and quest 97246 is active
  label: forever97246turnin
  goto "Orgrimmar" 57.2 53.2 radius=20 optional
  turnin 97246

step "ACCEPT [Favorite Food] from Borstan" when game is forever and quest 97249 is not completed and quest 97249 is not active and quest 97246 is completed
  label: forever97249accept
  goto "Orgrimmar" 57.2 53.2 radius=20 optional
  accept 97249

step "TURN IN [Neeru Fireblade] to Neeru Fireblade" when quest 829 is active
  label: book0072
  goto "Orgrimmar" 49.5 50.6 radius=20 optional
  turnin 829

step "TURN IN [Burning Shadows] to Neeru Fireblade" when quest 832 is active
  label: burning_shadows_turnin
  goto "Orgrimmar" 49.5 50.6 radius=20 optional
  turnin 832

step "ACCEPT [Ak'Zeloth] from Neeru Fireblade" when quest 809 is not completed and quest 809 is not active and quest 829 is completed
  label: book0073
  goto "Orgrimmar" 49.5 50.6 radius=20 optional
  accept 809
  note: Carry this quest to the Barrens.

step "ACCEPT [Finding the Antidote] from Kor'ghan" when quest 813 is not completed and quest 813 is not active and quest 812 is active
  label: book0074
  goto "Orgrimmar" 47.2 53.6 radius=20 optional
  accept 813
  note: Enter the underground Cleft of Shadow through the tunnel. Find Kor'ghan outside Rekkul's Poisons on the lower level. Once accepted, collect the four poison sacs before continuing the remaining city quests.

step "ACCEPT [Hidden Enemies] from Thrall in Grommash Hold" when quest 5726 is not completed and quest 5726 is not active and level >= 9
  label: book0076
  goto "Orgrimmar" 31.7 37.8 radius=20 optional
  accept 5726
  note: Recovery pickup if not accepted earlier; finish Skull Rock after delivering the antidote.

step "TURN IN [The Admiral's Orders] to Nazgrel" when quest 831 is active
  label: book0075
  goto "Orgrimmar" 32.3 35.8 radius=20 optional
  turnin 831

step "LEAVE Orgrimmar for the venomtail scorpids" when quest 813 is active and quest 813 is not complete
  label: book0078
  leave "Orgrimmar"
  note: Leave through the main gate immediately after accepting the quest.

step "Collect the antidote ingredients" when quest 813 is active and quest 813 is not complete
  label: book0079
  goto "Durotar" 42.6 20.4 radius=20 optional when quest 813 is active and quest 813 is not complete
  complete 813 when quest 813 is active
  > Collect 4 Venomtail Poison Sacs
  note: Kill Venomtail Scorpids and Corrupted Scorpids outside Orgrimmar until all four sacs are in your bags.

step "RETURN to Orgrimmar with the venomtail poison sacs" when quest 813 is active and quest 813 is complete
  label: antidote_return_city
  enter "Orgrimmar"
  goto "Orgrimmar" 49 93 radius=20 optional

step "TURN IN [Finding the Antidote] to Kor'ghan" when quest 813 is active and quest 813 is complete
  label: book0080
  goto "Orgrimmar" 47.2 53.6 radius=20 optional
  turnin 813
  note: Enter the underground Cleft of Shadow through the tunnel. Find Kor'ghan outside Rekkul's Poisons on the lower level. Keep the Venomtail Antidote for Rhinag. Check the remaining timer for Need for a Cure; if short on time, deliver it before any optional city errands.

step "LEAVE Orgrimmar to deliver the antidote" when quest 812 is active and quest 812 is complete
  label: antidote_leave_city
  leave "Orgrimmar"
  note: Return to Rhinag before the timer expires.

step "TURN IN [Need for a Cure] to Rhinag" when quest 812 is active and quest 812 is complete
  label: book0081
  goto "Durotar" 41.5 18.6 radius=20 optional
  turnin 812

step "GO TO Skull Rock, just east of the Orgrimmar gate." when quest 5726 is active and quest 5726 is not complete
  label: spf5726_path01
  goto "Durotar" 55.1 9.91 radius=20
  note: Follow the cliffs east from the Orgrimmar gate to the cave you cleared for [Skull Rock].

step "KILL Burning Blade cultists in Skull Rock until the Lieutenant's Insignia drops for [Hidden Enemies]." when quest 5726 is active and quest 5726 is not complete
  label: spf5726_complete
  goto "Durotar" 54.06 8.86 radius=20 optional
  complete 5726
  > KILL Burning Blade Apprentices inside Skull Rock until 1 Lieutenant's Insignia drops
  note: Required drop. Keep killing cultists until it drops.

step "Finish Gazz'uz and loot the Eye of Burning Shadow." when quest 5726 is active and quest 5726 is not complete and quest 832 is not active and quest 832 is not completed and item 4903 < 1
  label: skullRetry02
  optional
  goto "Durotar" 52.6 8.8 radius=20 optional
  collect 4903 count=1
  note: Gazz'uz is level 14 with a voidwalker; skip if unsafe.

step "USE Eye of Burning Shadow to accept [Burning Shadows]" when quest 832 is not completed and quest 832 is not active and item 4903 >= 1
  label: eyeAccept02
  use 4903
  accept 832

step "Retrace the tunnel to the coastal entrance." when quest 5726 is active and quest 5726 is complete
  label: skullExitAgain02
  requires: spf5726_path01
  goto "Durotar" 55.1 9.91 radius=20

step "LEAVE Skull Rock and return to Orgrimmar." when quest 5726 is active and quest 5726 is complete
  label: spf5726_return
  requires: spf5726_path01
  enter "Orgrimmar"
  goto "Orgrimmar" 49 93 radius=20 optional

step "Return through the south gate for the remaining city errands." when zone is "Durotar"
  label: cityBack02
  enter "Orgrimmar"

step "TURN IN [Favorite Food] to Migi" when game is forever and quest 97249 is active
  label: forever97249turnin
  goto "Orgrimmar" 36.5 29.0 radius=20 optional
  turnin 97249
  note: Find Migi with the children behind Grommash Hold. i.e. go around the bulding, dont' go it.

step "ACCEPT [Rocks to Rests] from Thra" when game is forever and quest 97326 is not completed and quest 97326 is not active and quest 97249 is completed
  label: forever97326accept
  goto "Orgrimmar" 36.8 29.0 radius=20 optional
  accept 97326

step "Collect 8 Smooth Boulders around the city" when game is forever and quest 97326 is active
  label: forever97326complete
  goto "Orgrimmar" 43.4 33.3 radius=45 optional
  complete 97326
  > Collect 8 Smooth Boulders
  note: Search near and behind Grommash Hold.

step "TURN IN [Rocks to Rests] to Thra" when game is forever and quest 97326 is active and quest 97326 is complete
  label: forever97326turnin
  goto "Orgrimmar" 36.8 29.0 radius=20 optional
  turnin 97326

step "ACCEPT [Yelmak's Medley] from Kor'geld" when game is forever and quest 97242 is not completed and quest 97242 is not active
  label: forever97242accept
  goto "Orgrimmar" 56.1 34.0 radius=20 optional
  accept 97242
  note: A gathering errand, no profession training required.

step "Gather cattail and speargrass cuttings in the Valley of Honor" when game is forever and quest 97242 is active
  label: forever97242complete
  goto "Orgrimmar" 68.0 29.1 radius=45 optional
  complete 97242 objective=1
  > Collect 2 Cattail Cuttings
  complete 97242 objective=2
  > Collect 4 Speargrass Cuttings
  note: Search along the water flows in the Valley of Honor.

step "TURN IN [Yelmak's Medley] to Kor'geld" when game is forever and quest 97242 is active and quest 97242 is complete
  label: forever97242turnin
  goto "Orgrimmar" 56.1 34.0 radius=20 optional
  turnin 97242

step "ACCEPT [Whuut's the Rush] from Yelmak" when game is forever and quest 97275 is not completed and quest 97275 is not active and quest 97242 is completed
  label: forever97275accept
  goto "Orgrimmar" 56.1 34.0 radius=20 optional
  accept 97275

step "TURN IN [Whuut's the Rush] to Whuut" when game is forever and quest 97275 is active
  label: forever97275turnin
  goto "Orgrimmar" 55.8 32.8 radius=20 optional
  turnin 97275

step "TURN IN [Halikor's Hoof] to Kamari" when game is forever and quest 96877 is active
  label: halikor_turnin
  goto "Orgrimmar" 63.3 44.8 radius=20 optional
  turnin 96877
  note: SKIP [Beasts of Thunder Ridge] without two Cured Light Hides. The hunt is outside the city.

step "TURN IN [Hidden Enemies] to Thrall" when quest 5726 is active and quest 5726 is complete
  label: hidden_enemies_ready_turnin
  goto "Orgrimmar" 31.7 37.8 radius=20 optional
  turnin 5726

step "ACCEPT [Hidden Enemies] (Part 2) from Thrall" when quest 5726 is completed and quest 5727 is not completed and quest 5727 is not active
  label: spf5727_accept
  goto "Orgrimmar" 31.7 37.8 radius=20 optional
  accept 5727

step "TALK to Neeru Fireblade in the Cleft of Shadow for [Hidden Enemies]." when quest 5727 is active and quest 5727 is not complete
  label: spf5727_complete
  goto "Orgrimmar" 49.5 50.6 radius=20 optional
  complete 5727
  > Enter the Cleft of Shadow tunnel and speak with Neeru Fireblade

step "TURN IN [Burning Shadows] to Neeru Fireblade" when quest 832 is active
  label: eyeGive02
  goto "Orgrimmar" 49.5 50.6 radius=20 optional
  turnin 832

step "TURN IN [Hidden Enemies] (Part 2) to Thrall" when quest 5727 is active and quest 5727 is complete
  label: spf5727_turnin
  goto "Orgrimmar" 31.7 37.8 radius=20 optional
  turnin 5727
  note: Hidden Enemies (Part 3) sends you into Ragefire Chasm, a dungeon. Pathfinder skips it.

step "LEAVE Orgrimmar through the main gate." when zone is "Orgrimmar"
  label: spf5727_leave
  leave "Orgrimmar"

step "TURN IN [Threat from Below] to Orgnil Soulscar" when game is forever and quest 99052 is active and quest 99052 is complete
  label: aggor_turnin
  goto "Durotar" 52.3 43.2 radius=20 optional
  turnin 99052

step "REACH level 10 only if still needed for the Barrens delivery" when level < 10
  label: level10
  goto "Durotar" 43 38 radius=45 optional
  grind 10
  note: Fallback only after the remaining Durotar and Orgrimmar quest rewards. XP shortfall remains subject to simulation.

step "ACCEPT [Conscript of the Horde] from Takrin Pathseeker" when quest 840 is not completed and quest 840 is not active and level >= 10
  label: cp24_final_book0049
  goto "Durotar" 50.8 43.6 radius=20 optional
  accept 840
  note: Carry this quest to Kargal Battlescar at Far Watch Post.

step "ACCEPT [A Missing Hand] from Orgnil Soulscar" when game is forever and quest 99048 is not completed and quest 99048 is not active and level >= 9 and quest 823 is completed
  label: cp24_final_missing_hand_accept
  goto "Durotar" 52.3 43.2 radius=20 optional
  accept 99048

step "TURN IN [A Missing Hand] to Heglan Shadeeye" when game is forever and quest 99048 is active
  label: cp24_final_missing_hand_turnin
  goto "Durotar" 58.6 45.6 radius=20 optional
  turnin 99048

step "ACCEPT [Threat from Below] from Heglan Shadeeye" when game is forever and quest 99049 is not completed and quest 99049 is not active and quest 99048 is completed and level >= 9
  label: cp24_final_threat_evidence_accept
  goto "Durotar" 58.6 45.6 radius=20 optional
  accept 99049

step "Collect the evidence along the eastern coast" when game is forever and quest 99049 is active and quest 99049 is not complete
  label: cp24_final_threat_evidence_farm
  goto "Durotar" 58.9 44.4 radius=15 optional when game is forever and quest 99049 is active and quest 99049 is not complete
  complete 99049 objective="Orcish Dagger" when game is forever and quest 99049 is active
  > Recover the Orcish Dagger from the Abandoned Dagger
  goto "Durotar" 60.1 44.8 radius=15 optional when game is forever and quest 99049 is active and quest 99049 is not complete
  complete 99049 objective="Broken Bone Trident" when game is forever and quest 99049 is active
  > Recover the Broken Bone Trident from the Weapon Piece
  goto "Durotar" 60.1 42.5 radius=15 optional when game is forever and quest 99049 is active and quest 99049 is not complete
  complete 99049 objective="Banner Scrap" when game is forever and quest 99049 is active
  > Recover the Banner Scrap from the Strange Debris
  optional
  note: Earlier guide recorded reports of unlootable objects. If an object is unavailable, use the later recovery circuit; live server status is unverified.

step "TURN IN [Threat from Below] to Orgnil Soulscar" when game is forever and quest 99049 is active and quest 99049 is complete
  label: cp24_final_threat_evidence_turnin
  goto "Durotar" 52.3 43.2 radius=20 optional
  turnin 99049

step "ACCEPT [Threat from Below] from Orgnil Soulscar" when game is forever and quest 99051 is not completed and quest 99051 is not active and quest 99049 is completed
  label: cp24_final_threat_naga_accept
  goto "Durotar" 52.3 43.2 radius=20 optional
  accept 99051

step "Collect naga spinefins along the eastern coast" when game is forever and quest 99051 is active and quest 99051 is not complete
  label: cp24_final_naga_spinefins
  goto "Durotar" 53.2 31.4 radius=45 optional when game is forever and quest 99051 is active and quest 99051 is not complete
  complete 99051 when game is forever and quest 99051 is active
  > Collect 9 Naga Spinefins

step "TURN IN [Threat from Below] to Orgnil Soulscar" when (game is forever and quest 99051 is active) and quest 99051 is complete
  label: cp24_final_threat_naga_turnin
  goto "Durotar" 52.3 43.2 radius=20 optional
  turnin 99051
  note: SKIP [Threat from Below] against Aggor on the solo route. Group fight.

step "TRAVEL toward Far Watch Post"
  label: durotar_exit
  goto "Durotar" 34.5 42.6 radius=75
  note: Hearth to Razor Hill if available, then take the western road. Continue with Guide 03. Carry Conscript of the Horde and Ak'Zeloth.
]])
