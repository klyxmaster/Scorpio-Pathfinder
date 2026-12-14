ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 3100 "Simple Letter"
  quest 3101 "Consecrated Letter"
  quest 3102 "Encrypted Letter"
  quest 3103 "Hallowed Letter"
  quest 3104 "Glyphic Letter"
  quest 3105 "Tainted Letter"
  quest 92479 "A Scribbled Letter"
  zone 1429 "Elwynn Forest"
  quest 6 "Bounty on Garrick Padfoot"
  quest 7 "Kobold Camp Cleanup"
  quest 15 "Investigate Echo Ridge"
  quest 18 "Brotherhood of Thieves"
  quest 21 "Skirmish at Echo Ridge"
  quest 33 "Wolves Across the Border"
  quest 54 "Report to Goldshire"
  quest 62 "The Fargodeep Mine"
  quest 783 "A Threat Within"
  quest 2158 "Rest and Relaxation"
  quest 3903 "Milly Osworth"
  quest 3904 "Milly's Harvest"
  quest 3905 "Grape Manifest"
  quest 5261 "Eagan Peltskinner"
  quest 91741 "Nibbled-On Book"
  quest 91743 "Rascally Rodents"
  quest 91745 "Mining Consultant"
  quest 91752 "The Big Picture"
  quest 91758 "Follow That Kobold!"
  quest 91772 "Shhh! We're Hunting Kobolds"
  quest 91775 "Book Return"
  quest 92124 "Book Inventory"
  quest 92479 "A Scribbled Letter"
  quest 95998 "The Great Outdoors"
  quest 96627 "The Adventurer"

  item 247834 "Nibbled-On Book"
  item 247839 "Stolen Book"
  item 247970 "Kobold Tracking Kit"

guide a-01-northshire
title: Chapter 01: Northshire Abbey (1-5)
group: Scorpio Starting
games: classic, forever
faction: alliance
races: human
levels: 1-5
version: 9
next: a-02-elwynn

step "ACCEPT [A Threat Within] from Deputy Willem." when quest 783 is not completed and quest 783 is not active
  label: book0001
  goto "Elwynn Forest" 48.2 42.9 radius=20 optional

  accept 783

step "TURN IN [A Threat Within] to Marshal McBride." when quest 783 is active
  label: book0002
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  turnin 783

step "ACCEPT [Kobold Camp Cleanup] from Marshal McBride." when (quest 7 is not completed and quest 7 is not active) and quest 783 is completed
  label: book0003
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 7

step "ACCEPT [Eagan Peltskinner] from Deputy Willem." when (quest 5261 is not completed and quest 5261 is not active) and quest 783 is completed
  label: book0004
  goto "Elwynn Forest" 48.2 42.9 radius=20 optional
  accept 5261

step "TURN IN [Eagan Peltskinner] to Eagan Peltskinner." when quest 5261 is active
  label: book0005
  goto "Elwynn Forest" 48.9 40.2 radius=20 optional
  turnin 5261

step "ACCEPT [Wolves Across the Border] from Eagan Peltskinner." when (quest 33 is not completed and quest 33 is not active) and quest 5261 is completed
  label: book0006
  goto "Elwynn Forest" 48.9 40.2 radius=20 optional
  accept 33

step "Wolves Across the Border and Kobold Camp Cleanup" when (quest 7 is active) or (quest 33 is active)
  label: grouped_book0007
  goto "Elwynn Forest" 49.5 39.0 radius=20 optional when quest 33 is active
  complete 33 objective=1 count=8 when quest 33 is active
  > KILL Timber Wolf / Young Wolf until you have 8 Tough Wolf Meat
  goto "Elwynn Forest" 49.2 36.3 radius=20 optional when quest 7 is active
  complete 7 objective=1 count=10 when quest 7 is active
  > KILL 10 Kobold Vermin
  note: Forever: if you find the Nibbled-On Book, use it to start its quest before returning to the abbey.

step "KILL Kobold Vermin until the Nibbled-On Book drops." when game is forever and quest 91741 is not active and quest 91741 is not completed and item 247834 < 1
  label: spf91741_drop
  goto "Elwynn Forest" 49.3 36.1 radius=20 optional
  collect 247834
  > KILL Kobold Vermin around the kobold camp until 1 Nibbled-On Book drops
  note: Required drop. Keep hunting Kobold Vermin until the book drops; the extra kills are worthwhile XP.

step "USE Nibbled-On Book to accept [Nibbled-On Book]" when game is forever and quest 91741 is not active and quest 91741 is not completed and item 247834 >= 1
  label: spf91741_accept
  use 247834
  accept 91741
  > Click the Quest Item Button (or the book) right where you are; it can be used anywhere.

step "TURN IN [Nibbled-On Book] to Brother Paxton." when game is forever and quest 91741 is active and quest 91741 is complete
  label: forever91741turnin
  goto "Elwynn Forest" 49.6 40.4 radius=20 optional
  turnin 91741

step "ACCEPT [Book Inventory] from Brother Paxton." when game is forever and quest 91741 is completed and quest 92124 is not completed and quest 92124 is not active
  label: forever92124accept
  goto "Elwynn Forest" 49.6 40.4 radius=20 optional
  accept 92124

step "TURN IN [Book Inventory] to Daniel." when game is forever and quest 92124 is active and quest 92124 is complete
  label: forever92124turnin
  goto "Elwynn Forest" 49.5 40.7 radius=20 optional
  turnin 92124

step "ACCEPT [Rascally Rodents] from Brother Paxton." when (game is forever and quest 92124 is completed and quest 91743 is not completed and quest 91743 is not active) and quest 91741 is completed
  label: forever91743accept
  goto "Elwynn Forest" 49.6 40.4 radius=20 optional
  accept 91743

step "TURN IN [Kobold Camp Cleanup] to Marshal McBride." when (quest 7 is active) and quest 7 is complete
  label: book0010
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  turnin 7

step "ACCEPT [Investigate Echo Ridge] from Marshal McBride." when (quest 15 is not completed and quest 15 is not active) and quest 7 is completed
  label: book0011
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 15

step "ACCEPT [Simple Letter] from Marshal McBride." when class is warrior and quest 3100 is not completed and quest 3100 is not active and quest 7 is completed
  label: spf_class_3100
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 3100
  note: Class quest pickup only. Complete it in the separate class guide.

step "ACCEPT [Consecrated Letter] from Marshal McBride." when class is paladin and quest 3101 is not completed and quest 3101 is not active and quest 7 is completed
  label: spf_class_3101
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 3101
  note: Class quest pickup only. Complete it in the separate class guide.

step "ACCEPT [Encrypted Letter] from Marshal McBride." when class is rogue and quest 3102 is not completed and quest 3102 is not active and quest 7 is completed
  label: spf_class_3102
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 3102
  note: Class quest pickup only. Complete it in the separate class guide.

step "ACCEPT [Hallowed Letter] from Marshal McBride." when class is priest and quest 3103 is not completed and quest 3103 is not active and quest 7 is completed
  label: spf_class_3103
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 3103
  note: Class quest pickup only. Complete it in the separate class guide.

step "ACCEPT [Glyphic Letter] from Marshal McBride." when class is mage and quest 3104 is not completed and quest 3104 is not active and quest 7 is completed
  label: spf_class_3104
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 3104
  note: Class quest pickup only. Complete it in the separate class guide.

step "ACCEPT [Tainted Letter] from Marshal McBride." when class is warlock and quest 3105 is not completed and quest 3105 is not active and quest 7 is completed
  label: spf_class_3105
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 3105
  note: Class quest pickup only. Complete it in the separate class guide.

step "ACCEPT [A Scribbled Letter] from Marshal McBride." when game is forever and class is hunter and quest 92479 is not completed and quest 92479 is not active and quest 7 is completed
  label: spf_class_92479
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 92479
  note: Class quest pickup only. Complete it in the separate class guide.

step "TURN IN [Wolves Across the Border] to Eagan Peltskinner." when (quest 33 is active) and quest 33 is complete
  label: book0009
  goto "Elwynn Forest" 48.9 40.2 radius=20 optional
  turnin 33

step "ACCEPT [Brotherhood of Thieves] from Deputy Willem." when (quest 18 is not completed and quest 18 is not active) and quest 783 is completed
  label: book0012
  goto "Elwynn Forest" 48.2 42.9 radius=20 optional
  accept 18

step "Investigate Echo Ridge and nearby quests" when (quest 15 is active) or (game is forever and quest 91743 is active)
  label: grouped_book0013
  goto "Elwynn Forest" 48.8 34.5 radius=20 optional when quest 15 is active
  complete 15 objective=1 count=10 when quest 15 is active
  > KILL 10 Kobold Worker
  goto "Elwynn Forest" 48 34 radius=20 optional when game is forever and quest 91743 is active
  complete 91743 when game is forever and quest 91743 is active
  > LOOT 8 Stolen Books from Northshire kobolds
  note: Forever: the books drop from Kobold Vermin, Kobold Workers and Kobold Laborers. Drop rate is low; keep killing kobolds until all 8 are collected.

step "TURN IN [Investigate Echo Ridge] to Marshal McBride." when (quest 15 is active) and quest 15 is complete
  label: book0025
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  turnin 15

step "ACCEPT [Skirmish at Echo Ridge] from Marshal McBride." when quest 15 is completed and quest 21 is not active and quest 21 is not completed
  label: book0026
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 21

step "TURN IN [Rascally Rodents] to Brother Paxton." when game is forever and quest 91743 is active and quest 91743 is complete
  label: forever91743turnin
  goto "Elwynn Forest" 49.6 40.4 radius=20 optional
  turnin 91743

step "ACCEPT [Mining Consultant] from Brother Paxton." when game is forever and quest 91743 is completed and quest 91745 is not completed and quest 91745 is not active
  label: forever91745accept
  goto "Elwynn Forest" 49.6 40.4 radius=20 optional
  accept 91745

step "KILL Defias Thug around (54.2, 47.4) until you have 12 Red Burlap Bandana for [Brotherhood of Thieves]." when quest 18 is active
  label: book0014
  goto "Elwynn Forest" 54.2 47.4 radius=20 optional
  complete 18 objective=1 count=12

step "TURN IN [Brotherhood of Thieves] to Deputy Willem. This unlocks the Milly delivery." when (quest 18 is active) and quest 18 is complete
  label: book0015
  goto "Elwynn Forest" 48.2 42.9 radius=20 optional
  turnin 18

step "ACCEPT [Bounty on Garrick Padfoot] from Deputy Willem." when (quest 6 is not completed and quest 6 is not active) and quest 18 is completed
  label: book0017
  goto "Elwynn Forest" 48.2 42.9 radius=20 optional
  accept 6

step "ACCEPT [Milly Osworth] from Deputy Willem." when quest 3903 is not completed and quest 3903 is not active and quest 18 is completed
  label: book0016
  goto "Elwynn Forest" 48.2 42.9 radius=20 optional
  accept 3903

step "TURN IN [Milly Osworth] to Milly Osworth." when quest 3903 is active
  label: book0018
  goto "Elwynn Forest" 50.7 39.3 radius=20 optional
  turnin 3903

step "ACCEPT [Milly's Harvest] from Milly Osworth." when (quest 3904 is not completed and quest 3904 is not active) and quest 3903 is completed
  label: book0019
  goto "Elwynn Forest" 50.7 39.3 radius=20 optional
  accept 3904

step "Milly's Harvest and nearby quests" when (quest 3904 is active) or (quest 6 is active)
  label: grouped_book0020
  goto "Elwynn Forest" 54.0 48.9 radius=20 optional when quest 3904 is active
  complete 3904 objective=1 count=8 when quest 3904 is active
  > COLLECT 8 Milly's Harvest by clicking the wooden buckets in the vineyard
  goto "Elwynn Forest" 57.5 48.3 radius=20 optional when quest 6 is active
  complete 6 objective=1 count=1 when quest 6 is active
  > KILL Garrick Padfoot until you have 1 Garrick's Head

step "TURN IN [Milly's Harvest] to Milly Osworth." when (quest 3904 is active) and quest 3904 is complete
  label: book0022
  goto "Elwynn Forest" 50.7 39.3 radius=20 optional
  turnin 3904

step "ACCEPT [Grape Manifest] from Milly Osworth." when (quest 3905 is not completed and quest 3905 is not active) and quest 3904 is completed
  label: book0023
  goto "Elwynn Forest" 50.7 39.3 radius=20 optional
  accept 3905

step "GO TO Echo Ridge Mine. Follow the road north from the abbey to the mine entrance." when (quest 21 is active and quest 21 is not complete) or (game is forever and quest 91745 is active)
  label: spf21_path01
  goto "Elwynn Forest" 47.68 31.81 radius=20
  note: Kelsey Fargo stands just outside the mine entrance (47.2, 32.2) - SKIP [The Big Picture]: elite quest.

step "TURN IN [Mining Consultant] to Kelsey Fargo at the Echo Ridge Mine entrance." when game is forever and quest 91745 is active and quest 91745 is complete
  label: forever91745turnin
  goto "Elwynn Forest" 47.2 32.2 radius=20 optional
  turnin 91745
  note: SKIP [The Big Picture]. Shinyfinder Narf is an elite encounter. Continue with the laborers.

step "KILL 12 Kobold Laborer inside Echo Ridge Mine for [Skirmish at Echo Ridge]." when quest 21 is active and quest 21 is not complete
  label: book0028
  goto "Elwynn Forest" 48.8 28.5 radius=20 optional
  complete 21 objective=1 count=12

step "LEAVE Echo Ridge Mine. Walk back out the way you came to the entrance." when (quest 21 is active and quest 21 is complete) and subzone is "Echo Ridge Mine"
  label: spf21_exit01
  goto "Elwynn Forest" 47.66 31.89 radius=20
  note: Head back south down the road to the abbey for your turn-ins.

step "TURN IN [Bounty on Garrick Padfoot] to Deputy Willem." when (quest 6 is active) and quest 6 is complete
  label: book0024
  goto "Elwynn Forest" 48.2 42.9 radius=20 optional
  turnin 6

step "TURN IN [Skirmish at Echo Ridge] to Marshal McBride." when (quest 21 is active) and quest 21 is complete
  label: book0029
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  turnin 21

step "ACCEPT [The Adventurer] from Marshal McBride." when game is forever and quest 21 is completed and quest 96627 is not completed and quest 96627 is not active
  label: forever96627accept
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 96627

step "TURN IN [The Big Picture] to Marshal McBride." when game is forever and quest 91752 is active and quest 91752 is complete
  label: forever91752turnin
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  turnin 91752

step "ACCEPT [Report to Goldshire] from Marshal McBride." when (quest 54 is not completed and quest 54 is not active) and quest 21 is completed
  label: book0030
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 54

step "ACCEPT [Follow That Kobold!] from Marshal McBride." when game is forever and quest 91752 is completed and quest 91758 is not completed and quest 91758 is not active
  label: forever91758accept
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 91758

step "TURN IN [Grape Manifest] to Brother Neals on the top floor of the abbey." when quest 3905 is active
  label: book0027
  goto "Elwynn Forest" 49.5 41.6 radius=20 optional
  turnin 3905
  > Enter Northshire Abbey and take the stairs to the top floor to reach Brother Neals. Do this during your final abbey visit before leaving for Goldshire.

step "TURN IN [Follow That Kobold!] to Tordrin Sternblade." when game is forever and quest 91758 is active and quest 91758 is complete
  label: forever91758turnin
  goto "Elwynn Forest" 51.2 40.8 radius=20 optional
  turnin 91758

step "ACCEPT [Shhh! We're Hunting Kobolds] from Tordrin Sternblade." when game is forever and quest 91758 is completed and quest 91772 is not completed and quest 91772 is not active
  label: forever91772accept
  goto "Elwynn Forest" 51.2 40.8 radius=20 optional
  accept 91772

step "ACCEPT [Rest and Relaxation] from Falkhaan Isenstrider at the Northshire gate." when quest 2158 is not completed and quest 2158 is not active
  label: book0031
  goto "Elwynn Forest" 45.6 47.7 radius=20 optional
  accept 2158

step "USE the Kobold Tracking Kit and follow the Kobold Tracks south toward Goldshire for [Shhh! We're Hunting Kobolds]." when game is forever and quest 91772 is active and quest 91772 is not complete
  label: forever91772complete
  goto "Elwynn Forest" 45.10 55.64 radius=20 optional
  use 247970
  complete 91772
  > Leave Northshire through the gate and follow the road south. Use the Kobold Tracking Kit from the Quest Item Button, then click 6 Kobold Tracks between the gate and Goldshire.
  note: The tracks are muddy footprints with a green glow and also show on your minimap. If the tracking buff wears off, use the kit again.

step "TURN IN [The Adventurer] to Sam Sarsaparilla." when game is forever and quest 96627 is active and quest 96627 is complete
  label: forever96627turnin
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  turnin 96627

step "ACCEPT [The Great Outdoors] from Sam Sarsaparilla." when game is forever and level >= 4 and quest 95998 is not completed and quest 95998 is not active
  label: forever95998accept
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 95998

step "Sit beside Sam's campfire until Boosted Rest is granted." when game is forever and quest 95998 is active
  label: forever95998complete
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  note: You will have to listen to Sam's story. 
  complete 95998 objective=1
  > Sit beside the campfire.
  complete 95998 objective=2
  > Stay seated through the story to gain Boosted Rest.

step "TURN IN [The Great Outdoors] to Sam Sarsaparilla." when game is forever and quest 95998 is active and quest 95998 is complete
  label: forever95998turnin
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  turnin 95998
  note: SKIP any offered [Camping 101] profession quest: profession-specific, outside the main route.

step "TURN IN [Report to Goldshire] to Marshal Dughan." when quest 54 is active
  label: book0032
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 54

step "TURN IN [Shhh! We're Hunting Kobolds] to Marshal Dughan." when game is forever and quest 91772 is active and quest 91772 is complete
  label: forever91772turnin
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  turnin 91772
  note: SKIP [Book Return] and [Rare Books]. Both carry elite flags.

step "SKIP [Book Return] on the solo route. Elite quest." when game is forever and quest 91772 is completed and quest 91775 is not completed and quest 91775 is not active
  label: forever91775accept
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  note: Accept manually only if you choose this detour.

step "ACCEPT [The Fargodeep Mine] from Marshal Dughan." when quest 62 is not completed and quest 62 is not active
  label: book0033
  goto "Elwynn Forest" 42.1 65.9 radius=20 optional
  accept 62

step "TURN IN [Rest and Relaxation] to Innkeeper Farley." when quest 2158 is active
  label: book0034
  goto "Elwynn Forest" 43.8 65.8 radius=20 optional
  turnin 2158

step "SET HEARTH Make Goldshire your home with Innkeeper Farley (43.8, 65.8)."
  label: book0035
  goto "Elwynn Forest" 43.8 65.8 radius=20 optional
  hearth set=Goldshire
]])
