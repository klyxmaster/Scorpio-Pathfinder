ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 2641 "Sprinkle's Secret Ingredient"
  quest 86616 "Repurposed Totems"
  quest 4493 "March of the Silithid"
  quest 162 "Rise of the Silithid"
  item 11912 "Package of Empty Ooze Containers"
  zone 1439 "Darkshore"
  zone 1455 "Ironforge"
  zone 1437 "Wetlands"
  item 235509 "Satyrweed Tincture"
  item 235510 "Panacea"
  quest 5882 "Salve via Hunting"
  quest 98096 "Sisters In Duty"
  quest 92345 "Beneath Nordrassil"
  quest 3461 "Return to Tymor"
  quest 3449 "Arcane Runes"
  quest 6031 "Runecloth"
  quest 3661 "Favored of Elune?"
  quest 978 "Moontouched Wildkin"
  quest 939 "Flute of Xavaric"
  quest 3381 "A Meeting with the Master"
  quest 3601 "Kim'jael Indeed!"
  quest 4101 "Cleansing Felwood"
  quest 4421 "The Corruption of the Jadefire"
  quest 4441 "Felbound Ancients"
  quest 4442 "Purified!"
  quest 3022 "Handle With Care"
  quest 4512 "A Little Slime Goes a Long Way"
  quest 4906 "Further Corruption"
  quest 5155 "Forces of Jaedenar"
  quest 5157 "Collection of the Corrupt Water"
  quest 5158 "Seeking Spiritual Aid"
  quest 5159 "Cleansed Water Returns to Felwood"
  quest 5165 "Dousing the Flames of Protection"
  quest 5202 "A Strange Red Key"
  quest 5203 "Rescue From Jaedenar"
  quest 5204 "Retribution of the Light"
  quest 5242 "A Final Blow"
  quest 5249 "To Winterspring!"
  quest 5385 "The Remains of Trey Lightforge"
  quest 5534 "Kim'jael's \"Missing\" Equipment"
  quest 5535 "Spiritual Unrest"
  quest 5536 "A Land Filled with Hatred"
  quest 4103 "Salve via Hunting"
  quest 8460 "Timbermaw Ally"
  quest 8461 "Deadwood of the North"
  quest 8462 "Speak to Nafien"
  quest 8464 "Winterfall Activity"
  quest 8465 "Speak to Salfa"
  quest 8466 "Feathers for Grazle"
  quest 8467 "Feathers for Nafien"
  quest 8470 "Deadwood Ritual Totem"
  quest 86577 "A Sampling of Putrescence"
  quest 86746 "The Legashi Threat"
  quest 86747 "Legashi Horns"
  quest 86752 "Report to Rageroar"
  quest 86777 "Master Feardred"
  quest 86791 "Missing Blackmaw Scouts"
  quest 86792 "Thinning Their Forces"
  quest 86797 "Return to Rageroar"
  quest 86798 "Timbermaw Reinforcements"
  quest 86799 "Encroaching Corruption"
  quest 86804 "An Unlikely Source"
  quest 86812 "Transmuted Tincture"
  quest 86813 "Potential Panacea"
  quest 86925 "Toil and Trouble"
  quest 86926 "Felfire Burn, Cauldron Bubble"
  quest 86927 "Running Firewater"
  quest 88807 "Slay the Spitelash"
  quest 88809 "Preserving Eldarath"
  quest 88812 "Reclaiming Ravencrest"
  quest 88813 "The Head of the Serpent"
  quest 88821 "Making Contact"
  quest 88884 "Highborne Tablets"
  quest 88917 "Slithering Looters"
  quest 89001 "Home on the Range"
  quest 89013 "Gettin' Buzzed"
  quest 89037 "Murloc Thieves"
  quest 89038 "A Monumental Task"
  quest 89053 "Your Final Reward"
  quest 89470 "Ill Tidings"
  quest 90813 "Pay Dirt!"
  quest 91952 "The Source of the Corruption"
  zone 1413 "The Barrens"
  zone 1438 "Teldrassil"
  zone 1457 "Darnassus"
  zone 1446 "Tanaris"
  zone 1440 "Ashenvale"
  zone 1447 "Azshara"
  zone 1448 "Felwood"
  zone 1449 "Un'Goro Crater"
  zone 1452 "Winterspring"

guide a-32-felwood
title: Chapter 32: Felwood (50-53)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 50-53
version: 23
next: a-33-winterspring

step "Go to Bera Stonehammer in Gadgetzan." when zone is "Tanaris"
  label: book1616_fp
  goto "Tanaris" 51 29.3 radius=20

step "FLY to Astranaar."
  label: book1616
  requires: book1616_fp
  fly "Astranaar" when zone is not "Ashenvale"
  enter "Ashenvale"
  note: Connect through Theramore if needed. Keep the ooze jars from Ironforge.

step "Ride east from Astranaar along the main road." when (zone is "Ashenvale") and (game is classic or quest 5535 is not completed or quest 5536 is not completed or quest 88809 is not completed or quest 89013 is not completed or quest 86746 is not completed or quest 86813 is not completed or quest 89037 is not completed or quest 5534 is not completed or quest 3449 is active or quest 98096 is active or quest 86752 is active or quest 88812 is active or quest 89038 is active or quest 88813 is active or quest 89053 is active or quest 89470 is active)
  label: east_road
  goto "Ashenvale" 56.38 49.23 radius=20
  note: Stay on the Ashenvale road toward Forest Song. Save the turn north into Felwood for the return.

step "Continue northeast past the Horde outpost toward Forest Song." when (zone is "Ashenvale") and (game is classic or quest 5535 is not completed or quest 5536 is not completed or quest 88809 is not completed or quest 89013 is not completed or quest 86746 is not completed or quest 86813 is not completed or quest 89037 is not completed or quest 5534 is not completed or quest 3449 is active or quest 98096 is active or quest 86752 is active or quest 88812 is active or quest 89038 is active or quest 88813 is active or quest 89053 is active or quest 89470 is active)
  label: forest_road
  goto "Ashenvale" 81.6 48.58 radius=20
  note: Stay on the road and keep your distance from the guards.

step "Cross the eastern pass to Talrendis Point." when (zone is "Ashenvale" or zone is "Azshara") and (game is classic or quest 5535 is not completed or quest 5536 is not completed or quest 88809 is not completed or quest 89013 is not completed or quest 86746 is not completed or quest 86813 is not completed or quest 89037 is not completed or quest 5534 is not completed or quest 3449 is active or quest 98096 is active or quest 86752 is active or quest 88812 is active or quest 89038 is active or quest 88813 is active or quest 89053 is active or quest 89470 is active)
  label: book1617
  goto "Azshara" 11.9 77.6 radius=20
  note: Stay clear of the Horde camp at Splintertree Post.

step "Learn the Talrendis Point flight path from Jarrodenus." when zone is "Azshara" and (taxi "Talrendis Point" is not known)
  label: book1618
  goto "Azshara" 11.9 77.6 radius=20 optional
  taxi "Talrendis Point"

step "ACCEPT [Spiritual Unrest] from Loh'atu." when zone is "Azshara" and (quest 5535 is not active and quest 5535 is not completed)
  label: book1619
  goto "Azshara" 11.37 78.18 radius=20 optional
  accept 5535

step "ACCEPT [A Land Filled with Hatred] from Loh'atu." when zone is "Azshara" and (quest 5536 is not active and quest 5536 is not completed)
  label: book1620
  goto "Azshara" 11.37 78.18 radius=20 optional
  accept 5536

step "TURN IN [Sisters In Duty] to Commander Truesong." when zone is "Azshara" and (game is forever and quest 98096 is active)
  label: spf16_t98096
  goto "Azshara" 11.81 78.36 radius=20 optional
  turnin 98096

step "ACCEPT [Beneath Nordrassil] from Commander Truesong." when zone is "Azshara" and (game is forever and level >= 45 and quest 92345 is not active and quest 92345 is not completed)
  label: spf16_a92345
  goto "Azshara" 11.81 78.36 radius=20 optional
  accept 92345

step "ACCEPT [Slay the Spitelash] from Commander Truesong." when zone is "Azshara" and (game is forever and quest 88807 is not active and quest 88807 is not completed and level >= 45)
  label: spite
  goto "Azshara" 11.8 78.4 radius=20 optional
  accept 88807

step "ACCEPT [Home on the Range] from Berdun Cliffbrew." when zone is "Azshara" and (game is forever and quest 89001 is not active and quest 89001 is not completed and level >= 45)
  label: forever89001accept
  goto "Azshara" 12.6 77.4 radius=20 optional
  accept 89001
  note: SKIP [Winter Frontier Fishery]. It requires fishing.

step "Clear the haunted ruins above Talrendis Point." when zone is "Azshara" and (quest 5535 is active and quest 5535 is not complete)
  label: grouped_book1622
  goto "Azshara" 16.4 70.1 radius=20 optional
  complete 5535 objective=1
  > Kill 6 Highborne Apparitions.
  complete 5535 objective=2
  > Kill 6 Highborne Lichlings.
  note: Loot Mosshoof Runners on the way north if you need hides.

step "Continue north into the Haldarr Encampment." when zone is "Azshara" and (quest 5536 is active and quest 5536 is not complete)
  label: book1624
  goto "Azshara" 20.1 61.8 radius=20 optional
  complete 5536 objective=1
  > Kill 6 Haldarr Satyrs.
  complete 5536 objective=2
  > Kill 2 Haldarr Tricksters.
  complete 5536 objective=3
  > Kill 2 Haldarr Felsworn.
  note: SKIP [Saving a Sentinel] on Forever. It is an escort through the camp.

step "Hunt Mosshoof Runners near the Haldarr camp." when zone is "Azshara" and (game is forever and quest 89001 is active and quest 89001 is not complete)
  label: forever89001objective
  goto "Azshara" 20.4 59.1 radius=20 optional
  complete 89001
  > Loot 5 Mosshoof Hides.

step "Follow the slope east to the western ruins." when zone is "Azshara" and (game is forever and quest 88807 is active and quest 88807 is not complete)
  label: spite_hunt
  goto "Azshara" 30.8 55 radius=20 optional
  complete 88807 objective=1
  > Kill 8 Spitelash Warriors.
  complete 88807 objective=2
  > Kill 8 Spitelash Screamers.
  note: Return west for the follow-ups before crossing Eldarath.

step "TURN IN [Spiritual Unrest] to Loh'atu." when zone is "Azshara" and (quest 5535 is active and game is forever and quest 5535 is complete)
  label: book1635
  goto "Azshara" 11.37 78.18 radius=20 optional
  turnin 5535

step "TURN IN [A Land Filled with Hatred] to Loh'atu." when zone is "Azshara" and (quest 5536 is active and game is forever and quest 5536 is complete)
  label: book1636
  goto "Azshara" 11.37 78.18 radius=20 optional
  turnin 5536

step "TURN IN [Home on the Range] to Berdun Cliffbrew." when zone is "Azshara" and (game is forever and quest 89001 is active and quest 89001 is complete)
  label: forever89001turnin
  goto "Azshara" 12.6 77.4 radius=20 optional
  turnin 89001

step "ACCEPT [Gettin' Buzzed] from Berdun Cliffbrew." when zone is "Azshara" and (game is forever and quest 89013 is not active and quest 89013 is not completed and quest 89001 is completed)
  label: a89013
  goto "Azshara" 12.6 77.4 radius=20 optional
  accept 89013

step "TURN IN [Slay the Spitelash] to Commander Truesong." when zone is "Azshara" and (game is forever and quest 88807 is active and quest 88807 is complete)
  label: t88807
  goto "Azshara" 11.8 78.4 radius=20 optional
  turnin 88807

step "ACCEPT [Preserving Eldarath] from Commander Truesong." when zone is "Azshara" and (game is forever and quest 88809 is not active and quest 88809 is not completed and quest 88807 is completed)
  label: a88809
  goto "Azshara" 11.8 78.4 radius=20 optional
  accept 88809

step "ACCEPT [Reclaiming Ravencrest] from Commander Truesong." when zone is "Azshara" and (game is forever and quest 88812 is not active and quest 88812 is not completed and quest 88807 is completed and level >= 47)
  label: a88812
  optional
  goto "Azshara" 11.8 78.4 radius=20 optional
  accept 88812
  note: Optional southern loop against level 53 to 55 naga. Take the Nullifying Ward.

step "ACCEPT [Making Contact] from Commander Truesong." when zone is "Azshara" and (game is forever and quest 88821 is not active and quest 88821 is not completed and quest 88807 is completed and level >= 47)
  label: a88821
  goto "Azshara" 11.8 78.4 radius=20 optional
  accept 88821
  note: Meet Saria on the Shattered Strand.

step "Use the Pellet Gun on wasp nests in the trees." when zone is "Azshara" and (game is forever and quest 89013 is active and quest 89013 is not complete)
  label: honey
  goto "Azshara" 16.8 54.8 radius=20 optional
  use 238501
  complete 89013
  > Kill Honey Wasps and loot 5 Wild Honey.
  note: Look up into the branches. Pull one nest at a time.

step "ACCEPT [A Meeting with the Master] from Sanath Lim-yo." when zone is "Azshara" and (quest 3381 is not active and quest 3381 is not completed)
  label: book1621
  optional
  goto "Azshara" 28.11 50.1 radius=20 optional
  accept 3381
  note: Optional. If Sanath offers direct transport only, choose Next. Stay on the ground for Kim's camp.

step "Hunt Thunderhead hippogryphs near Sanath." when zone is "Azshara" and (quest 3381 is active and quest 3381 is not complete)
  label: book1627
  goto "Azshara" 30 55 radius=20 optional
  complete 3381
  > Loot 2 Undamaged Hippogryph Feathers.

step "TURN IN [A Meeting with the Master] to Sanath Lim-yo." when zone is "Azshara" and (quest 3381 is active and quest 3381 is complete)
  label: book1628
  goto "Azshara" 28.11 50.1 radius=20 optional
  turnin 3381

step "Look for Lord Sarthiss along the western ruins." when zone is "Azshara" and (game is forever and quest 88809 is active and quest 88809 is not complete)
  label: sarthiss
  goto "Azshara" 36.73 57.17 radius=20 optional
  complete 88809 objective=2
  > Loot Lord Sarthiss' Head.
  note: Save Eldarath Relics from the naga on your way to Saria.

step "ACCEPT [The Legashi Threat] from Ekkal." when zone is "Azshara" and (game is forever and quest 86746 is not active and quest 86746 is not completed and level >= 47)
  label: legashi
  goto "Azshara" 42 38.9 radius=20 optional
  accept 86746
  note: Keep Severed Legashi Horns. Prefer level 51 normal satyrs and rogues; save Hellcallers for level 48 or later. SKIP [Blackmaw Pouches]. The Blackmaw Hold detour is outside this route.

step "TURN IN [Making Contact] to Saria Fairmoon." when zone is "Azshara" and (game is forever and quest 88821 is active)
  label: contact
  goto "Azshara" 50.6 42.7 radius=20 optional
  turnin 88821
  note: Look near the shoreline. If Saria is away from the marker, check the knapsack at 49.4, 41.8.

step "ACCEPT [Slithering Looters] from Saria Fairmoon." when zone is "Azshara" and (game is forever and quest 88917 is not active and quest 88917 is not completed and quest 88821 is completed)
  label: a88917
  goto "Azshara" 50.6 42.7 radius=20 optional
  accept 88917

step "Search the ruins west of the strand." when zone is "Azshara" and (game is forever and quest 88917 is active and quest 88917 is not complete)
  label: staff
  goto "Azshara" 41 51 radius=20 optional
  complete 88917
  > Recover the Staff of Archmage Selwyn.
  note: Hunt naga along the ruins and loot them as you go.

step "Make a rubbing of the Rune of Beth’Amara." when zone is "Azshara" and (quest 3449 is active and quest 3449 is not complete)
  label: spf16_rune1
  goto "Azshara" 36.94 53.12 radius=20 optional
  use 10445
  complete 3449 objective=1
  > Use Tymor’s Drawing Kit beside the rune.

step "Make a rubbing of the Rune of Jin’yael." when zone is "Azshara" and (quest 3449 is active and quest 3449 is not complete)
  label: spf16_rune2
  goto "Azshara" 39.59 50.22 radius=20 optional
  use 10445
  complete 3449 objective=2
  > Use Tymor’s Drawing Kit beside the rune.

step "Make a rubbing of the Rune of Markri." when zone is "Azshara" and (quest 3449 is active and quest 3449 is not complete)
  label: spf16_rune3
  goto "Azshara" 39.32 55.51 radius=20 optional
  use 10445
  complete 3449 objective=3
  > Use Tymor’s Drawing Kit beside the rune.

step "Finish the Eldarath relic hunt." when zone is "Azshara" and (game is forever and quest 88809 is active and quest 88809 is not complete)
  label: relics
  goto "Azshara" 45 54 radius=20 optional
  complete 88809 objective=1
  > Loot 12 Eldarath Relics from Serpent Guards, Sirens and Myrmidons.

step "TURN IN [Slithering Looters] to Saria Fairmoon." when zone is "Azshara" and (game is forever and quest 88917 is active and quest 88917 is complete)
  label: t88917
  goto "Azshara" 50.6 42.7 radius=20 optional
  turnin 88917

step "ACCEPT [Highborne Tablets] from Saria Fairmoon." when zone is "Azshara" and (game is forever and quest 88884 is not active and quest 88884 is not completed and quest 88917 is completed)
  label: a88884
  goto "Azshara" 50.6 42.7 radius=20 optional
  accept 88884

step "Search the beach shrine for the Tablet of Creation." when zone is "Azshara" and (game is forever and quest 88884 is active and quest 88884 is not complete)
  label: tablet1
  goto "Azshara" 49.2 49.7 radius=20 optional
  complete 88884 objective=1
  > Loot the Tablet of Creation.
  note: Follow the waterline. Look for fire on the shrine roof.

step "Search the beach shrine for the Tablet of Manipulation." when zone is "Azshara" and (game is forever and quest 88884 is active and quest 88884 is not complete)
  label: tablet2
  goto "Azshara" 48.9 55.2 radius=20 optional
  complete 88884 objective=2
  > Loot the Tablet of Manipulation.
  note: Follow the waterline. Look for fire on the shrine roof.

step "Search the beach shrine for the Tablet of Power." when zone is "Azshara" and (game is forever and quest 88884 is active and quest 88884 is not complete)
  label: tablet3
  goto "Azshara" 50 63.8 radius=20 optional
  complete 88884 objective=3
  > Loot the Tablet of Power.
  note: Follow the waterline. Look for fire on the shrine roof.

step "Make a rubbing of the Rune of Sael’hai." when zone is "Azshara" and (quest 3449 is active and quest 3449 is not complete)
  label: spf16_rune4
  goto "Azshara" 42.34 64.13 radius=20 optional
  use 10445
  complete 3449 objective=4
  > Use Tymor’s Drawing Kit beside the rune.

step "TURN IN [Highborne Tablets] to Saria Fairmoon." when zone is "Azshara" and (game is forever and quest 88884 is active and quest 88884 is complete)
  label: t88884
  goto "Azshara" 50.6 42.7 radius=20 optional
  turnin 88884

step "ACCEPT [Murloc Thieves] from Saria Fairmoon." when zone is "Azshara" and (game is forever and quest 89037 is not active and quest 89037 is not completed and quest 88884 is completed)
  label: a89037
  goto "Azshara" 50.6 42.7 radius=20 optional
  accept 89037

step "ACCEPT [Encroaching Corruption] from Furze." when zone is "Azshara" and (game is forever and quest 86799 is not active and quest 86799 is not completed and level >= 47)
  label: furze
  goto "Azshara" 45.3 22.3 radius=20 optional
  accept 86799
  note: Take the ramp west of the strand and follow the upper path toward Ursolan.

step "TURN IN [Encroaching Corruption] to Elder Bramblesnap." when zone is "Azshara" and (game is forever and quest 86799 is active)
  label: elder
  goto "Azshara" 41.7 19.5 radius=20 optional
  turnin 86799

step "ACCEPT [An Unlikely Source] from Elder Bramblesnap." when zone is "Azshara" and (game is forever and quest 86804 is not active and quest 86804 is not completed and quest 86799 is completed)
  label: a86804
  goto "Azshara" 41.7 19.5 radius=20 optional
  accept 86804

step "ACCEPT [Kim'jael Indeed!] from Kim'jael." when zone is "Azshara" and (quest 3601 is not active and quest 3601 is not completed)
  label: book1629
  goto "Azshara" 53.45 21.83 radius=20 optional
  accept 3601
  note: Approach the hill from the side facing the camp. Avoid the cliff edge.

step "TURN IN [An Unlikely Source] to the Legashi Cauldron." when zone is "Azshara" and (game is forever and quest 86804 is active)
  label: vat
  goto "Azshara" 57.7 21 radius=20 optional
  turnin 86804

step "ACCEPT [Toil and Trouble] from the Legashi Cauldron." when zone is "Azshara" and (game is forever and quest 86925 is not active and quest 86925 is not completed and quest 86804 is completed)
  label: a86925
  goto "Azshara" 57.7 21 radius=20 optional
  accept 86925

step "Hunt Legashi satyrs east of the cauldron." when zone is "Azshara" and (game is forever and quest 86925 is active and quest 86925 is not complete)
  label: recipe
  goto "Azshara" 61 23 radius=20 optional
  complete 86925
  > Loot the Legashi Firewater Recipe.
  note: Prefer level 51 normal satyrs. Save horns and count these kills for Ekkal; finish Hellcallers when level 48.

step "TURN IN [Toil and Trouble] to the Legashi Cauldron." when zone is "Azshara" and (game is forever and quest 86925 is active and quest 86925 is complete)
  label: t86925
  goto "Azshara" 57.7 21 radius=20 optional
  turnin 86925

step "ACCEPT [Felfire Burn, Cauldron Bubble] from the Legashi Cauldron." when zone is "Azshara" and (game is forever and quest 86926 is not active and quest 86926 is not completed and quest 86925 is completed)
  label: a86926
  goto "Azshara" 57.7 21 radius=20 optional
  accept 86926

step "Search the Satyrweed Brambles by the cauldron." when zone is "Azshara" and (game is forever and quest 86926 is active and quest 86926 is not complete)
  label: weed
  goto "Azshara" 57.9 22.1 radius=20 optional
  complete 86926 objective=1
  > Gather 5 Satyrweed.

step "Search the southern Legashi camp for a Fel Mote." when zone is "Azshara" and (game is forever and quest 86926 is active and quest 86926 is not complete)
  label: mote
  goto "Azshara" 61 25 radius=20 optional
  complete 86926 objective=2
  > Collect 1 Fel Mote.

step "Finish the lower-level Legashi satyrs and rogues." when zone is "Azshara" and (game is forever and quest 86746 is active and quest 86746 is not complete)
  label: legashi_hunt
  goto "Azshara" 61 23 radius=20 optional
  complete 86746 objective=2
  > Kill 5 Legashi Rogues.
  complete 86746 objective=3
  > Kill 5 Legashi Satyrs.
  note: Keep 5 Severed Legashi Horns for Ekkal.

step "TURN IN [Felfire Burn, Cauldron Bubble] to the Legashi Cauldron." when zone is "Azshara" and (game is forever and quest 86926 is active and quest 86926 is complete)
  label: t86926
  goto "Azshara" 57.7 21 radius=20 optional
  turnin 86926

step "ACCEPT [Running Firewater] from the Legashi Cauldron." when zone is "Azshara" and (game is forever and quest 86927 is not active and quest 86927 is not completed and quest 86926 is completed)
  label: a86927
  goto "Azshara" 57.7 21 radius=20 optional
  accept 86927
  note: Keep the firewater for Elder Bramblesnap.

step "Open Kim'jael's Equipment boxes in the blood elf camp." when zone is "Azshara" and (quest 3601 is active and quest 3601 is not complete)
  label: grouped_book1630
  goto "Azshara" 57.6 29 radius=20 optional
  complete 3601 objective=1
  > Find the Compass.
  complete 3601 objective=2
  > Find the Scope.
  complete 3601 objective=3
  > Find the Stuffed Chicken.
  complete 3601 objective=4
  > Find the Wizzlegoober.
  note: Work down the paths between tents. Check more boxes if you find duplicates.

step "Follow the upper cliffs east toward the Tower of Eldara." when zone is "Azshara" and (game is forever and quest 89037 is active and quest 89037 is not complete)
  label: eldara
  goto "Azshara" 61 25 radius=20
  note: Stay above the shoreline until the descent by the tower.

step "Find Razorgill on the beach by the Tower of Eldara." when zone is "Azshara" and (game is forever and quest 89037 is active and quest 89037 is not complete)
  label: razor
  goto "Azshara" 89 32 radius=20 optional
  complete 89037
  > Loot the Memory Crystal.
  note: Look for a large orange murloc with a spiked club. Retrace the cliff road west.

step "TURN IN [Kim'jael Indeed!] to Kim'jael." when zone is "Azshara" and (quest 3601 is active and quest 3601 is complete)
  label: book1634
  goto "Azshara" 53.45 21.83 radius=20 optional
  turnin 3601

step "ACCEPT [Kim'jael's \"Missing\" Equipment] from Kim'jael." when zone is "Azshara" and (quest 5534 is not active and quest 5534 is not completed and quest 3601 is completed)
  label: a5534
  goto "Azshara" 53.45 21.83 radius=20 optional
  accept 5534

step "TURN IN [Running Firewater] to Elder Bramblesnap." when zone is "Azshara" and (game is forever and quest 86927 is active)
  label: water
  goto "Azshara" 41.7 19.5 radius=20 optional
  turnin 86927

step "ACCEPT [Transmuted Tincture] from Elder Bramblesnap." when zone is "Azshara" and (game is forever and quest 86812 is not active and quest 86812 is not completed and quest 86927 is completed)
  label: a86812
  goto "Azshara" 41.7 19.5 radius=20 optional
  accept 86812

step "Weaken Mosshoof Coursers or Thunderhead Skystormers." when zone is "Azshara" and (game is forever and quest 86812 is active and quest 86812 is not complete)
  label: tincture
  goto "Azshara" 47.4 22.9 radius=20 optional
  use 235509
  complete 86812
  > Use Satyrweed Tincture on 3 weakened animals.
  note: Stop attacking before using the tincture.

step "TURN IN [Transmuted Tincture] to Elder Bramblesnap." when zone is "Azshara" and (game is forever and quest 86812 is active and quest 86812 is complete)
  label: t86812
  goto "Azshara" 41.7 19.5 radius=20 optional
  turnin 86812

step "ACCEPT [Potential Panacea] from Elder Bramblesnap." when zone is "Azshara" and (game is forever and quest 86813 is not active and quest 86813 is not completed and quest 86812 is completed)
  label: a86813
  goto "Azshara" 41.7 19.5 radius=20 optional
  accept 86813

step "Give the panacea to Furze." when zone is "Azshara" and (game is forever and quest 86813 is active and quest 86813 is not complete)
  label: panacea
  goto "Azshara" 45.3 22.3 radius=20 optional
  use 235510
  complete 86813
  > Administer Bramblesnap's Panacea.

step "TURN IN [Potential Panacea] to Elder Bramblesnap." when zone is "Azshara" and (game is forever and quest 86813 is active and quest 86813 is complete)
  label: t86813
  goto "Azshara" 41.7 19.5 radius=20 optional
  turnin 86813

step "Finish the five Legashi Hellcallers once level 48." when zone is "Azshara" and (zone is "Azshara" and game is forever and quest 86746 is active and quest 86746 is not complete and level >= 48)
  label: cp133_legashi_hell
  goto "Azshara" 61 23 radius=20 optional
  complete 86746 objective=1
  > Kill 5 Legashi Hellcallers.
  note: Select level 52 normal targets; pull individually and interrupt spellcasters.

step "TURN IN [The Legashi Threat] to Ekkal." when zone is "Azshara" and (game is forever and quest 86746 is active and quest 86746 is complete)
  label: t86746
  goto "Azshara" 42 38.9 radius=20 optional
  turnin 86746
  note: If below Neutral, save [Report to Rageroar] for a return visit. Trade horns to raise reputation.

step "ACCEPT [Legashi Horns] from Ekkal." when zone is "Azshara" and (game is forever and quest 86747 is not active and quest 86747 is not completed and quest 86746 is completed and item 235256 >= 5)
  label: a86747
  optional
  goto "Azshara" 42 38.9 radius=20 optional
  accept 86747
  note: Trade five horns for reputation. SKIP additional batches once Neutral.

step "TURN IN [Legashi Horns] to Ekkal." when zone is "Azshara" and (game is forever and quest 86747 is active and item 235256 >= 5)
  label: horn_trade
  goto "Azshara" 42 38.9 radius=20 optional
  turnin 86747

step "ACCEPT [Report to Rageroar] from Ekkal." when zone is "Azshara" and (game is forever and quest 86752 is not active and quest 86752 is not completed and quest 86746 is completed and rep 576 >= neutral)
  label: a86752
  optional
  goto "Azshara" 42 38.9 radius=20 optional
  accept 86752
  note: If Ekkal has no report, finish Timbermaw reputation in Felwood and revisit later.

step "Hunt Spitelash naga among the Eldarath ruins." when zone is "Azshara" and (quest 5534 is active and quest 5534 is not complete)
  label: rune
  goto "Azshara" 47.2 42.6 radius=20 optional
  complete 5534
  > Loot Some Rune.
  note: Check nearby naga along the shoreline if this stretch is clear.

step "TURN IN [Murloc Thieves] to Saria Fairmoon." when zone is "Azshara" and (game is forever and quest 89037 is active and quest 89037 is complete)
  label: t89037
  goto "Azshara" 50.6 42.7 radius=20 optional
  turnin 89037

step "ACCEPT [A Monumental Task] from Saria Fairmoon." when zone is "Azshara" and (game is forever and quest 89038 is not active and quest 89038 is not completed and quest 89037 is completed)
  label: a89038
  optional
  goto "Azshara" 50.6 42.7 radius=20 optional
  accept 89038
  note: Combine this with Reclaiming Ravencrest. Choose Next if you are postponing the southern peninsula.

step "TURN IN [Kim'jael's \"Missing\" Equipment] to Kim'jael." when zone is "Azshara" and (quest 5534 is active and quest 5534 is complete)
  label: t5534
  goto "Azshara" 53.45 21.83 radius=20 optional
  turnin 5534

step "TURN IN [Report to Rageroar] to Gatekeeper Rageroar." when zone is "Azshara" and (game is forever and quest 86752 is active)
  label: report
  goto "Azshara" 42.3 20.1 radius=20 optional
  turnin 86752

step "ACCEPT [Missing Blackmaw Scouts] from Gatekeeper Rageroar." when zone is "Azshara" and (game is forever and quest 86791 is not active and quest 86791 is not completed and quest 86752 is completed)
  label: a86791
  goto "Azshara" 42.3 20.1 radius=20 optional
  accept 86791

step "TURN IN [Missing Blackmaw Scouts] to Korsa." when zone is "Azshara" and (game is forever and quest 86791 is active)
  label: scouts
  goto "Azshara" 63 21.4 radius=20 optional
  turnin 86791

step "ACCEPT [Master Feardred] from Korsa." when zone is "Azshara" and (game is forever and quest 86777 is not active and quest 86777 is not completed and quest 86791 is completed)
  label: a86777
  goto "Azshara" 63 21.4 radius=20 optional
  accept 86777

step "ACCEPT [Thinning Their Forces] from Korsa." when zone is "Azshara" and (game is forever and quest 86792 is not active and quest 86792 is not completed and quest 86791 is completed)
  label: a86792
  goto "Azshara" 63 21.4 radius=20 optional
  accept 86792
  note: Stay on the edge of the stronghold. SKIP [Later, Satyr] at Graal because it is a breakout escort.

step "Pull single Legashi out of the stronghold." when zone is "Azshara" and (game is forever and quest 86792 is active and quest 86792 is not complete)
  label: thin
  goto "Azshara" 65 18 radius=20 optional
  complete 86792 objective=1
  > Kill 6 Legashi Hellraisers.
  complete 86792 objective=2
  > Kill 4 Legashi Soulstealers.
  complete 86792 objective=3
  > Kill 2 Legashi Blackguards.
  note: Avoid packed groups. Return to Korsa by the entrance.

step "TURN IN [Thinning Their Forces] to Korsa." when zone is "Azshara" and (game is forever and quest 86792 is active and quest 86792 is complete)
  label: t86792
  goto "Azshara" 63 21.4 radius=20 optional
  turnin 86792

step "Find Master Feardred south of Korsa." when zone is "Azshara" and (game is forever and quest 86777 is active and quest 86777 is not complete)
  label: feardred
  goto "Azshara" 61.7 25.4 radius=20 optional
  complete 86777
  > Loot Feardred's Amulet.

step "TURN IN [Master Feardred] to Korsa." when zone is "Azshara" and (game is forever and quest 86777 is active and quest 86777 is complete)
  label: t86777
  goto "Azshara" 63 21.4 radius=20 optional
  turnin 86777

step "ACCEPT [Return to Rageroar] from Korsa." when zone is "Azshara" and (game is forever and quest 86797 is not active and quest 86797 is not completed and quest 86777 is completed and quest 86792 is completed)
  label: a86797
  optional
  goto "Azshara" 63 21.4 radius=20 optional
  accept 86797
  note: If Korsa also requires the breakout, leave this follow-up for a group.

step "TURN IN [Return to Rageroar] to Gatekeeper Rageroar." when zone is "Azshara" and (game is forever and quest 86797 is active)
  label: report_back
  goto "Azshara" 42.3 20.1 radius=20 optional
  turnin 86797

step "ACCEPT [Timbermaw Reinforcements] from Gatekeeper Rageroar." when zone is "Azshara" and (game is forever and quest 86798 is not active and quest 86798 is not completed and quest 86797 is completed)
  label: a86798
  goto "Azshara" 42.3 20.1 radius=20 optional
  accept 86798
  note: Deliver the request to Gorn One Eye on the way to Winterspring.

step "Follow the western side of the ruins to the southern peninsula." when zone is "Azshara" and ((game is forever and quest 88812 is active and quest 88812 is not complete) or (game is forever and quest 89038 is active and quest 89038 is not complete))
  label: ridge
  goto "Azshara" 36.73 57.17 radius=20
  note: Stay inland above the beach. Use the land route around the bay.

step "Head east along the southern high ground." when zone is "Azshara" and ((game is forever and quest 88812 is active and quest 88812 is not complete) or (game is forever and quest 89038 is active and quest 89038 is not complete))
  label: southpass
  goto "Azshara" 52.8 75.5 radius=20
  note: SKIP [Pay Dirt!] if you lack the crystal. Its sources are elite cliff giants. Keep any crystal already looted for Berdun.

step "Use the Nullifying Ward at power stone 1." when zone is "Azshara" and (game is forever and quest 88812 is active and quest 88812 is not complete)
  label: stone1
  goto "Azshara" 66.1 77.2 radius=20 optional
  use 238449
  complete 88812 objective=3
  > Nullify power stone 1.
  note: Turn left before crossing the bridge.

step "Use the Nullifying Ward at power stone 2." when zone is "Azshara" and (game is forever and quest 88812 is active and quest 88812 is not complete)
  label: stone2
  goto "Azshara" 70.6 81.4 radius=20 optional
  use 238449
  complete 88812 objective=4
  > Nullify power stone 2.
  note: Kill Battlemasters and Enchantresses as you go.

step "Use the Nullifying Ward at power stone 3." when zone is "Azshara" and (game is forever and quest 88812 is active and quest 88812 is not complete)
  label: stone3
  goto "Azshara" 66 91 radius=20 optional
  use 238449
  complete 88812 objective=5
  > Nullify power stone 3.
  note: Kill Battlemasters and Enchantresses as you go.

step "Finish the Ravencrest naga hunt." when zone is "Azshara" and (game is forever and quest 88812 is active and quest 88812 is not complete)
  label: monument
  goto "Azshara" 71 86 radius=20 optional
  complete 88812 objective=1
  > Kill 5 Spitelash Battlemasters.
  complete 88812 objective=2
  > Kill 5 Spitelash Enchantresses.

step "Search the ruins at Ravencrest Monument." when zone is "Azshara" and (game is forever and quest 89038 is active and quest 89038 is not complete)
  label: queen
  goto "Azshara" 71 90 radius=20 optional
  complete 89038
  > Recover the Mark of the Queen.
  note: Retrace the bridge and return around the bay to the Shattered Strand.

step "Follow the shoreline to the small island southeast of Ravencrest Monument." when zone is "Azshara" and (quest 3449 is active and quest 3449 is complete and quest 3451 is completed)
  label: spf16_flare_shore
  goto "Azshara" 77.81 91.41 radius=20
  note: Retrace the Ravencrest bridge to the mainland if you are on the high ruins. Use the sandy inlet on the north side of the peninsula to descend to the bay. Swim along the coast to the wooden helipad.

step "TURN IN [Arcane Runes] to Pilot Xiggs Fuselighter." when zone is "Azshara" and (quest 3451 is completed and quest 3449 is active and quest 3449 is complete)
  label: spf16_t3449
  goto "Azshara" 77.81 91.41 radius=20 optional
  turnin 3449
  note: If Xiggs is absent, stand on the central disk of the wooden helipad and fire the Standard Issue Flare Gun. Wait for him to land.

step "ACCEPT [Return to Tymor] from Pilot Xiggs Fuselighter." when zone is "Azshara" and (level >= 45 and quest 3449 is completed and quest 3461 is not active and quest 3461 is not completed)
  label: spf16_a3461
  goto "Azshara" 77.81 91.41 radius=20 optional
  accept 3461
  note: Turn in to Tymor on the next Ironforge visit, including jar recovery.

step "Swim back to the same shore and rejoin the Shattered Strand." when zone is "Azshara" and (quest 3461 is active)
  label: spf16_flare_back
  requires: spf16_flare_shore
  goto "Azshara" 50.6 42.7 radius=20
  note: Stay in coastal water around the north side of the bay. Rejoin the beach at Saria’s camp.

step "TURN IN [A Monumental Task] to Saria Fairmoon." when zone is "Azshara" and (game is forever and quest 89038 is active and quest 89038 is complete)
  label: t89038
  goto "Azshara" 50.6 42.7 radius=20 optional
  turnin 89038

step "ACCEPT [Your Final Reward] from Saria Fairmoon." when zone is "Azshara" and (game is forever and quest 89053 is not active and quest 89053 is not completed and quest 89038 is completed)
  label: a89053
  goto "Azshara" 50.6 42.7 radius=20 optional
  accept 89053

step "Stay with Saria until the encounter ends." when zone is "Azshara" and (game is forever and quest 89053 is active and quest 89053 is not complete)
  label: reward
  goto "Azshara" 50.6 42.7 radius=20 optional
  complete 89053
  > See what Saria has to show you.

step "TURN IN [Your Final Reward] to Saria's Knapsack." when zone is "Azshara" and (game is forever and quest 89053 is active)
  label: pack
  goto "Azshara" 49.4 41.8 radius=20 optional
  turnin 89053

step "ACCEPT [Ill Tidings] from Saria's Knapsack." when zone is "Azshara" and (game is forever and quest 89470 is not active and quest 89470 is not completed and quest 89053 is completed)
  label: a89470
  goto "Azshara" 49.4 41.8 radius=20 optional
  accept 89470

step "ACCEPT [Pay Dirt!] from the Humongous Crystal." when zone is "Azshara" and (game is forever and quest 90813 is not active and quest 90813 is not completed and level >= 50 and item 243203 >= 1)
  label: crystal
  use 243203
  accept 90813

step "TURN IN [Spiritual Unrest] to Loh'atu." when zone is "Azshara" and (quest 5535 is active and game is classic and quest 5535 is complete)
  label: classic_back5535
  goto "Azshara" 11.37 78.18 radius=20 optional
  turnin 5535

step "TURN IN [A Land Filled with Hatred] to Loh'atu." when zone is "Azshara" and (quest 5536 is active and game is classic and quest 5536 is complete)
  label: classic_back5536
  goto "Azshara" 11.37 78.18 radius=20 optional
  turnin 5536

step "TURN IN [Gettin' Buzzed] to Berdun Cliffbrew." when zone is "Azshara" and (game is forever and quest 89013 is active and quest 89013 is complete)
  label: t89013
  goto "Azshara" 12.6 77.4 radius=20 optional
  turnin 89013

step "TURN IN [Pay Dirt!] to Berdun Cliffbrew." when zone is "Azshara" and (game is forever and quest 90813 is active)
  label: dirt
  goto "Azshara" 12.6 77.4 radius=20 optional
  turnin 90813
  note: SKIP [Deadliest Catch] if Berdun offers it. Its fishing encounter is elite.

step "TURN IN [Ill Tidings] to Commander Truesong." when zone is "Azshara" and (game is forever and quest 89470 is active)
  label: t89470
  goto "Azshara" 11.8 78.4 radius=20 optional
  turnin 89470

step "TURN IN [Preserving Eldarath] to Commander Truesong." when zone is "Azshara" and (game is forever and quest 88809 is active and quest 88809 is complete)
  label: t88809
  goto "Azshara" 11.8 78.4 radius=20 optional
  turnin 88809

step "Finish the five Legashi Hellcallers once level 48." when zone is "Azshara" and (zone is "Azshara" and game is forever and quest 86746 is active and quest 86746 is not complete and level >= 48)
  label: cp133_legashi_hell_late
  goto "Azshara" 61 23 radius=20 optional
  complete 86746 objective=1
  > Kill 5 Legashi Hellcallers.
  note: Select level 52 normal targets; pull individually and interrupt spellcasters.

step "TURN IN [The Legashi Threat] to Ekkal." when zone is "Azshara" and ((game is forever and quest 86746 is active and quest 86746 is complete) and (zone is "Azshara"))
  label: cp133_legashi_turn_late
  goto "Azshara" 42 38.9 radius=20 optional
  turnin 86746
  note: If below Neutral, save [Report to Rageroar] for a return visit. Trade horns to raise reputation.


step "ACCEPT [Legashi Horns] from Ekkal." when zone is "Azshara" and ((game is forever and quest 86747 is not active and quest 86747 is not completed and quest 86746 is completed and item 235256 >= 5) and (zone is "Azshara"))
  label: cp133_legashi_horns_late
  optional
  goto "Azshara" 42 38.9 radius=20 optional
  accept 86747
  note: Trade five horns for reputation. SKIP additional batches once Neutral.


step "TURN IN [Legashi Horns] to Ekkal." when zone is "Azshara" and ((game is forever and quest 86747 is active and item 235256 >= 5) and (zone is "Azshara"))
  label: cp133_legashi_horns_turn_late
  goto "Azshara" 42 38.9 radius=20 optional
  turnin 86747


step "TURN IN [Reclaiming Ravencrest] to Commander Truesong." when zone is "Azshara" and (game is forever and quest 88812 is active and quest 88812 is complete)
  label: t88812
  goto "Azshara" 11.8 78.4 radius=20 optional
  turnin 88812

step "ACCEPT [The Head of the Serpent] from Commander Truesong." when zone is "Azshara" and (game is forever and quest 88813 is not active and quest 88813 is not completed and quest 88809 is completed and quest 88812 is completed)
  label: a88813
  optional
  goto "Azshara" 11.8 78.4 radius=20 optional
  accept 88813
  note: One final return to the ruins for Warlord Krellian.

step "Find Warlord Krellian inside the ruins." when zone is "Azshara" and (game is forever and quest 88813 is active and quest 88813 is not complete)
  label: warlord
  goto "Azshara" 41.02 53.06 radius=20 optional
  complete 88813
  > Loot Krellian's Head.

step "TURN IN [The Head of the Serpent] to Commander Truesong." when zone is "Azshara" and (game is forever and quest 88813 is active and quest 88813 is complete)
  label: t88813
  goto "Azshara" 11.8 78.4 radius=20 optional
  turnin 88813

step "Return to Jarrodenus at Talrendis Point." when zone is "Azshara" and (zone is "Azshara")
  label: book1637_fp
  goto "Azshara" 11.9 77.6 radius=20

step "FLY to Astranaar."
  label: book1637
  requires: book1637_fp
  fly "Astranaar" when zone is not "Ashenvale"
  enter "Ashenvale"

step "Return to Daelyshia for the missed Ironforge jar quest." when zone is "Ashenvale" and level >= 48 and quest 4512 is not active and quest 4512 is not completed
  label: cp130_jar_depart
  goto "Ashenvale" 34.4 48 radius=20

step "FLY to Auberdine."
  label: cp130_jar_auberdine
  requires: cp130_jar_depart
  fly "Auberdine" when zone is not "Darkshore"
  enter "Darkshore"

step "Walk out on the southern pier for Menethil Harbor."
  label: cp130_jar_dock
  requires: cp130_jar_auberdine
  goto "Darkshore" 32.3 44.1 radius=20
  note: Confirm the Menethil destination with the dock crew. Stay aboard until Wetlands.

step "BOAT Sail to Menethil Harbor and disembark."
  label: cp130_jar_boat
  requires: cp130_jar_dock
  enter "Wetlands"

step "Go to Shellei Brondir."
  label: cp130_jar_menethil
  requires: cp130_jar_boat
  goto "Wetlands" 9.6 59.6 radius=20

step "FLY to Ironforge."
  label: cp130_jar_ironforge
  requires: cp130_jar_menethil
  fly "Ironforge" when zone is not "Ironforge"
  enter "Ironforge"

step "ACCEPT [A Little Slime Goes a Long Way] from Laris Geardawdle." when zone is "Ironforge" and level >= 48 and quest 4512 is not active and quest 4512 is not completed
  label: cp130_jar_accept
  requires: cp130_jar_ironforge
  goto "Ironforge" 75.8 23.4 radius=20 optional
  accept 4512

step "TURN IN [Return to Tymor] to Tymor." when zone is "Ironforge" and quest 3461 is active
  label: cp130_jar_tymor
  requires: cp130_jar_ironforge
  goto "Ironforge" 30.98 4.79 radius=20 optional
  turnin 3461

step "Go to Gryth Thurden for the Hinterlands collection." when game is forever and zone is "Ironforge" and ((quest 2641 is active and quest 2641 is not complete) or (level >= 45 and quest 86616 is not completed))
  label: cp130_jar_hinter_depart
  requires: cp130_jar_ironforge
  goto "Ironforge" 55.5 47.7 radius=20
  note: Collect Sprinkle's ingredient and finish the ordinary totem assignment while already in the Eastern Kingdoms.

step "FLY to Aerie Peak."
  label: cp130_jar_hinter_fly
  requires: cp130_jar_hinter_depart
  fly "Aerie Peak" when zone is not "The Hinterlands"
  enter "The Hinterlands"

step "TURN IN [Repurposed Totems] to Farseer Maret Firetend." when zone is "The Hinterlands" and game is forever and quest 86616 is active and quest 86616 is complete
  label: cp130_jar_hinter_a37_totems_ready
  requires: cp130_jar_hinter_depart
  goto "The Hinterlands" 14.4 42.6 radius=20 optional
  turnin 86616

step "ACCEPT [Repurposed Totems] from Farseer Maret Firetend." when zone is "The Hinterlands" and game is forever and quest 86616 is not active and quest 86616 is not completed and level >= 45
  label: cp130_jar_hinter_a37_totems_pick
  requires: cp130_jar_hinter_depart
  goto "The Hinterlands" 14.4 42.6 radius=20 optional
  accept 86616
  note: Loot the wards and Vilebranch Soothsayers around the base of the altar. Avoid elite guards.

step "LOOT Violet Tragan underwater in Valorwind Lake." when (zone is "The Hinterlands") and (quest 2641 is active and quest 2641 is not complete)
  label: cp130_jar_hinter_book1937b
  requires: cp130_jar_hinter_depart
  goto "The Hinterlands" 40.6 59.7 radius=20 optional
  complete 2641
  note: From Aerie Peak, follow the main road east and turn south toward Valorwind Lake.

step "Circle the lower altar for Vilebranch Soothsayers." when zone is "The Hinterlands" and game is forever and quest 86616 is active and quest 86616 is not complete
  label: cp130_jar_hinter_a37_totems_hunt
  requires: cp130_jar_hinter_depart
  goto "The Hinterlands" 47.6 66.5 radius=20 optional
  complete 86616
  > Loot 12 Vilebranch Totems.
  note: Check 45.3, 66.7 and 49.6, 62.9. Keep away from the elite camp. More Soothsayers patrol near 53.1, 39.2.

step "TURN IN [Repurposed Totems] to Farseer Maret Firetend." when zone is "The Hinterlands" and game is forever and quest 86616 is active and quest 86616 is complete
  label: cp130_jar_hinter_a37_totems_turn
  requires: cp130_jar_hinter_depart
  goto "The Hinterlands" 14.4 42.6 radius=20 optional
  turnin 86616

step "RETURN to Guthrum Thunderfist at Aerie Peak." when zone is "The Hinterlands"
  label: cp130_jar_hinter_book1937c
  requires: cp130_jar_hinter_depart
  goto "The Hinterlands" 11.1 46.1 radius=20

step "FLY to Ironforge."
  label: cp130_jar_hinter_spf37_aerie_to_ironforge
  requires: cp130_jar_hinter_book1937c
  fly "Ironforge" when zone is not "Ironforge"
  enter "Ironforge"

step "Go to Gryth Thurden for the return flight."
  label: cp130_jar_ifreturn
  requires: cp130_jar_ironforge
  goto "Ironforge" 55.5 47.7 radius=20

step "FLY to Menethil Harbor."
  label: cp130_jar_wetreturn
  requires: cp130_jar_ifreturn
  fly "Menethil Harbor" when zone is not "Wetlands"
  enter "Wetlands"

step "Follow the northern pier to the Auberdine ship."
  label: cp130_jar_northdock
  requires: cp130_jar_wetreturn
  goto "Wetlands" 4.5 56.7 radius=20
  note: Forever: stay aboard through Southshore until Darkshore. Classic: direct ship. Do not board the Theramore ship.

step "BOAT Sail to Auberdine and disembark."
  label: cp130_jar_returnboat
  requires: cp130_jar_northdock
  enter "Darkshore"

step "Follow the pier to the Auberdine flight master."
  label: cp130_jar_returnfp
  requires: cp130_jar_returnboat
  goto "Darkshore" 36.3 45.6 radius=20

step "FLY to Astranaar."
  label: cp130_jar_astranaar
  requires: cp130_jar_returnfp
  fly "Astranaar" when zone is not "Ashenvale"
  enter "Ashenvale"

step "Ride east from Astranaar and take the north road." when zone is "Ashenvale"
  label: felfork
  goto "Ashenvale" 55.8 31.2 radius=20
  note: Follow the Felwood signs. Stay west of Splintertree Post.

step "Cross into Felwood and stop at Grazle."
  label: book1638
  goto "Felwood" 50.93 85.01 radius=20
  note: Save Deadwood Headdress Feathers. Leave the Timbermaw alive.

step "ACCEPT [Timbermaw Ally] from Grazle." when quest 8460 is not active and quest 8460 is not completed
  label: book1639
  goto "Felwood" 50.93 85.01 radius=20 optional
  accept 8460

step "Clear Deadwood Village southwest of Grazle." when quest 8460 is active and quest 8460 is not complete and zone is "Felwood" and level < 48
  label: cp132_early_deadwood
  goto "Felwood" 47.8 88.7 radius=20 optional
  complete 8460 objective=1
  > Kill 6 Deadwood Warriors.
  complete 8460 objective=2
  > Kill 6 Deadwood Pathfinders.
  complete 8460 objective=3
  > Kill 6 Deadwood Gardeners.
  note: Look farther south at 48.1, 90.2 for Gardeners. Keep any ritual totem.


step "TURN IN [Timbermaw Ally] to Grazle." when quest 8460 is active and quest 8460 is complete and zone is "Felwood"
  label: cp132_early_deadwood_turn
  goto "Felwood" 50.93 85.01 radius=20 optional
  turnin 8460


step "ACCEPT [Speak to Nafien] from Grazle." when quest 8462 is not active and quest 8462 is not completed and quest 8460 is completed and zone is "Felwood"
  label: cp132_early_deadwood_follow
  goto "Felwood" 50.93 85.01 radius=20 optional
  accept 8462
  note: Keep this for the northern tunnel entrance.


step "Reach the actual level-48 eligibility for the next Felwood assignments." when zone is "Felwood" and level < 48 and quest 4101 is not active and quest 4101 is not completed
  label: cp133_felwood_min
  goto "Felwood" 47.8 88.7 radius=20 optional
  grind 48
  note: Unresolved fallback for unusually short XP routes; ordinary nearby Deadwood creatures only.

step "ACCEPT [Cleansing Felwood] from Arathandris Silversky." when (quest 4101 is not active and quest 4101 is not completed) and (level >= 48)
  label: book1642
  goto "Felwood" 54.15 86.83 radius=20 optional
  accept 4101
  note: After you return the Blood Amber, ask for a Cenarion Beacon.


step "ACCEPT [A Sampling of Putrescence] from Kelek Skykeeper." when game is forever and quest 86577 is not active and quest 86577 is not completed and level >= 48
  label: foreverSamplingAccept
  goto "Felwood" 51.14 81.75 radius=20 optional
  accept 86577
  note: Loot bears and wolves throughout the circuit.

step "ACCEPT [Forces of Jaedenar] from Greta Mosshoof." when (quest 5155 is not active and quest 5155 is not completed) and (level >= 48)
  label: book1640
  goto "Felwood" 51.21 82.11 radius=20 optional
  accept 5155
  note: SKIP [Verifying the Corruption] at Taronn. It is marked elite.


step "ACCEPT [The Corruption of the Jadefire] from Eridan Bluewind." when (quest 4421 is not active and quest 4421 is not completed) and (level >= 49)
  label: book1641
  goto "Felwood" 51.35 81.51 radius=20 optional
  accept 4421
  note: Ivy's [To Winterspring!] is scheduled for the last visit if eligible; Wynd offers the main chain at level 53.


step "Clear Deadwood Village southwest of Grazle." when quest 8460 is active and quest 8460 is not complete
  label: grouped_book1644
  goto "Felwood" 47.8 88.7 radius=20 optional
  complete 8460 objective=1
  > Kill 6 Deadwood Warriors.
  complete 8460 objective=2
  > Kill 6 Deadwood Pathfinders.
  complete 8460 objective=3
  > Kill 6 Deadwood Gardeners.
  note: Look farther south at 48.1, 90.2 for Gardeners. Keep any ritual totem.

step "TURN IN [Timbermaw Ally] to Grazle." when quest 8460 is active and quest 8460 is complete
  label: book1666
  goto "Felwood" 50.93 85.01 radius=20 optional
  turnin 8460

step "ACCEPT [Speak to Nafien] from Grazle." when quest 8462 is not active and quest 8462 is not completed and quest 8460 is completed
  label: book1667
  goto "Felwood" 50.93 85.01 radius=20 optional
  accept 8462
  note: Keep this for the northern tunnel entrance.

step "ACCEPT [Feathers for Grazle] from Grazle." when quest 8466 is not active and quest 8466 is not completed and quest 8460 is completed and item 21377 >= 5
  label: a8466
  optional
  goto "Felwood" 50.93 85.01 radius=20 optional
  accept 8466
  note: Optional reputation. Keep any extra feathers for Nafien.

step "TURN IN [Feathers for Grazle] to Grazle." when quest 8466 is active and item 21377 >= 5
  label: t8466
  goto "Felwood" 50.93 85.01 radius=20 optional
  turnin 8466

step "Sweep west through the southern Jadefire camp." when quest 4421 is active and quest 4421 is not complete
  label: book1647
  goto "Felwood" 41.3 85.4 radius=20 optional
  complete 4421 objective=1
  > Kill 11 Jadefire Felsworn.
  note: Loot Angerclaw Bears on the way. Ride back to the road before heading north.

step "Hunt bears and wolves on the way north." when game is forever and quest 86577 is active and quest 86577 is not complete
  label: sample_hint
  goto "Felwood" 45.2 70.4 radius=20 optional
  complete 86577 objective=1
  > Loot 8 Putrescent Bear Organs.
  complete 86577 objective=2
  > Loot 10 Putrescent Wolf Organs.
  note: Prefer ordinary Angerclaw Bears and Felpaw Wolves near the southern road. If still short, continue with Angerclaw Maulers or Felpaw Scavengers.

step "USE the Package of Empty Ooze Containers from Laris." when quest 4512 is active and quest 4512 is not complete and item 11912 >= 1
  label: cp130_jar_unpack
  use 11912
  note: Open the package before hunting the Cursed Oozes.

step "Use Empty Cursed Ooze Jars on dead Cursed Oozes." when quest 4512 is active and quest 4512 is not complete
  label: book1662a
  goto "Felwood" 40.4 69.6 radius=20 optional
  use 11914
  complete 4512 objective=1
  > Fill 6 Cursed Ooze Jars.
  note: Use one jar on each fresh corpse.

step "Clear the western Jadefire camp." when quest 4421 is active and quest 4421 is not complete
  label: book1663
  goto "Felwood" 35.9 67.5 radius=20 optional
  complete 4421 objective=2
  > Kill 9 Jadefire Shadowstalkers.
  complete 4421 objective=3
  > Kill 9 Jadefire Rogues.
  note: Follow the camp west toward Xavathras.

step "Defeat Xavathras at the west end of the camp." when quest 4421 is active and quest 4421 is not complete
  label: book1664
  goto "Felwood" 32.23 67.11 radius=20 optional
  complete 4421 objective=4
  > Kill Xavathras.
  note: Retrace the camp path east to the road. Head north to Jaedenar.

step "Clear the outdoor camps of Jaedenar." when quest 5155 is active and quest 5155 is not complete
  label: grouped_book1648
  goto "Felwood" 37.2 60.8 radius=20 optional
  complete 5155 objective=1
  > Kill 4 Jaedenar Hounds.
  complete 5155 objective=2
  > Kill 4 Jaedenar Guardians.
  complete 5155 objective=3
  > Kill 6 Jaedenar Adepts.
  complete 5155 objective=4
  > Kill 6 Jaedenar Cultists.
  note: Clear the tents on both sides of the path. Wait for the canteen before using the moonwell.

step "Use Empty Tainted Ooze Jars on dead Tainted Oozes." when quest 4512 is active and quest 4512 is not complete
  label: book1662
  goto "Felwood" 40.5 51.7 radius=20 optional
  use 11948
  complete 4512 objective=2
  > Fill 6 Tainted Ooze Jars.
  note: Follow the pools north. Keep both sets for Laris Geardawdle in Ironforge on your next visit.

step "TURN IN [Forces of Jaedenar] to Greta Mosshoof." when quest 5155 is active and quest 5155 is complete
  label: book1668
  goto "Felwood" 51.21 82.11 radius=20 optional
  turnin 5155

step "ACCEPT [Collection of the Corrupt Water] from Greta Mosshoof." when quest 5157 is not active and quest 5157 is not completed and quest 5155 is completed
  label: book1669
  goto "Felwood" 51.21 82.11 radius=20 optional
  accept 5157
  note: Take the Empty Canteen back to the Jaedenar moonwell.

step "TURN IN [The Corruption of the Jadefire] to Eridan Bluewind." when quest 4421 is active and quest 4421 is complete
  label: book1670
  goto "Felwood" 51.35 81.51 radius=20 optional
  turnin 4421

step "ACCEPT [Further Corruption] from Eridan Bluewind." when (quest 4906 is not active and quest 4906 is not completed and quest 4421 is completed) and (level >= 49)
  label: book1671
  goto "Felwood" 51.35 81.51 radius=20 optional
  accept 4906


step "TURN IN [A Sampling of Putrescence] to Kelek Skykeeper." when game is forever and quest 86577 is active and quest 86577 is complete
  label: early_sample
  goto "Felwood" 51.14 81.75 radius=20 optional
  turnin 86577

step "ACCEPT [The Corruption of the Jadefire] from Eridan Bluewind." when ((quest 4421 is not active and quest 4421 is not completed) and (level >= 49)) and (zone is "Felwood")
  label: cp133_jade_mid_book1641
  goto "Felwood" 51.35 81.51 radius=20 optional
  accept 4421
  note: Ivy's [To Winterspring!] is scheduled for the last visit if eligible; Wynd offers the main chain at level 53.



step "Sweep west through the southern Jadefire camp." when (quest 4421 is active and quest 4421 is not complete) and (zone is "Felwood")
  label: cp133_jade_mid_book1647
  goto "Felwood" 41.3 85.4 radius=20 optional
  complete 4421 objective=1
  > Kill 11 Jadefire Felsworn.
  note: Loot Angerclaw Bears on the way. Ride back to the road before heading north.


step "Clear the western Jadefire camp." when (quest 4421 is active and quest 4421 is not complete) and (zone is "Felwood")
  label: cp133_jade_mid_book1663
  goto "Felwood" 35.9 67.5 radius=20 optional
  complete 4421 objective=2
  > Kill 9 Jadefire Shadowstalkers.
  complete 4421 objective=3
  > Kill 9 Jadefire Rogues.
  note: Follow the camp west toward Xavathras.


step "Defeat Xavathras at the west end of the camp." when (quest 4421 is active and quest 4421 is not complete) and (zone is "Felwood")
  label: cp133_jade_mid_book1664
  goto "Felwood" 32.23 67.11 radius=20 optional
  complete 4421 objective=4
  > Kill Xavathras.
  note: Retrace the camp path east to the road. Head north to Jaedenar.


step "TURN IN [The Corruption of the Jadefire] to Eridan Bluewind." when (quest 4421 is active and quest 4421 is complete) and (zone is "Felwood")
  label: cp133_jade_mid_book1670
  goto "Felwood" 51.35 81.51 radius=20 optional
  turnin 4421


step "ACCEPT [Further Corruption] from Eridan Bluewind." when ((quest 4906 is not active and quest 4906 is not completed and quest 4421 is completed) and (level >= 49)) and (zone is "Felwood")
  label: cp133_jade_mid_book1671
  goto "Felwood" 51.35 81.51 radius=20 optional
  accept 4906



step "Stand in the Jaedenar moonwell and use the Empty Canteen." when quest 5157 is active and quest 5157 is not complete
  label: book1669a
  goto "Felwood" 35.11 59.76 radius=20 optional
  use 12922
  complete 5157
  > Collect Corrupt Moon Well Water.
  note: Check for the filled canteen before leaving.

step "Follow the path behind the moonwell into Shadow Hold." when ((quest 5202 is not active and quest 5202 is not completed) or quest 5202 is active) and (quest 5202 is active or item 13140 >= 1)
  label: key_in
  goto "Felwood" 35.4 57.8 radius=20
  note: Clear the entrance one pull at a time.


step "Keep the Blood Red Key if it drops during regular Shadow Hold objectives." when level >= 49 and quest 5202 is not active and quest 5202 is not completed and item 13140 < 1
  label: book1652
  optional
  note: Do not hunt solely for this random item. 

step "ACCEPT [A Strange Red Key] from the Blood Red Key." when (quest 5202 is not active and quest 5202 is not completed and item 13140 >= 1) and (level >= 49)
  label: book1653
  use 13140
  accept 5202


step "TURN IN [A Strange Red Key] to Captured Arko'narin." when quest 5202 is active
  label: book1654
  goto "Felwood" 36.21 55.47 radius=20 optional
  turnin 5202
  note: SKIP [Rescue From Jaedenar]. The escort goes deeper into the hold and ends with an ambush.

step "Return through the entrance to the moonwell." when zone is "Felwood"
  label: key_out
  requires: key_in
  goto "Felwood" 35.4 57.8 radius=20
  note: Ride south to Emerald Sanctuary.

step "TURN IN [Rescue From Jaedenar] to Jessir Moonbow." when quest 5203 is active and quest 5203 is complete
  label: book1656
  goto "Felwood" 51.35 82.01 radius=20 optional
  turnin 5203

step "ACCEPT [Retribution of the Light] from Jessir Moonbow." when quest 5204 is not active and quest 5204 is not completed and quest 5203 is completed
  label: book1657
  goto "Felwood" 51.35 82.01 radius=20 optional
  accept 5204
  note: Only for players who finished the escort independently.

step "TURN IN [Collection of the Corrupt Water] to Greta Mosshoof." when quest 5157 is active and quest 5157 is complete
  label: book1669b
  goto "Felwood" 51.21 82.11 radius=20 optional
  turnin 5157

step "ACCEPT [Seeking Spiritual Aid] from Greta Mosshoof." when quest 5158 is not active and quest 5158 is not completed and quest 5157 is completed
  label: aid
  goto "Felwood" 51.21 82.11 radius=20 optional
  accept 5158
  note: Travel to Ratchet. This unlocks the four braziers in Shadow Hold.

step "Follow the south road out of Felwood." when quest 5158 is active
  label: aidlane
  goto "Ashenvale" 55.8 31.2 radius=20
  note: At the junction turn west toward Astranaar.

step "Go to Daelyshia in Astranaar." when quest 5158 is active
  label: ratchet_fp
  goto "Ashenvale" 34.4 48 radius=20

step "FLY to Ratchet."
  label: ratchet
  requires: ratchet_fp
  fly "Ratchet" when zone is not "The Barrens"
  enter "The Barrens"
  note: If Ratchet is unknown, fly to Theramore and take the road north through the Barrens. Give Horde guards a wide berth.

step "TURN IN [Seeking Spiritual Aid] to Islen Waterseer." when quest 5158 is active
  label: islen
  goto "The Barrens" 65.8 43.8 radius=20 optional
  turnin 5158
  note: Follow the coast south from Ratchet to the small camp by the water.

step "ACCEPT [Cleansed Water Returns to Felwood] from Islen Waterseer." when quest 5159 is not active and quest 5159 is not completed and quest 5158 is completed
  label: a5159
  goto "The Barrens" 65.8 43.8 radius=20 optional
  accept 5159

step "Follow the shore north to Bragok in Ratchet." when zone is "The Barrens" and quest 5159 is active
  label: rat_return_fp
  goto "The Barrens" 63.1 37.2 radius=20

step "FLY to Astranaar."
  label: rat_return
  requires: rat_return_fp
  fly "Astranaar" when zone is not "Ashenvale"
  enter "Ashenvale"

step "Ride east from Astranaar and take the north road." when zone is "Ashenvale" and quest 5159 is active
  label: aid_backfork
  goto "Ashenvale" 55.8 31.2 radius=20
  note: Follow the Felwood signs. Stay west of Splintertree Post.

step "TURN IN [Cleansed Water Returns to Felwood] to Greta Mosshoof." when quest 5159 is active
  label: clean_return
  goto "Felwood" 51.21 82.11 radius=20 optional
  turnin 5159

step "ACCEPT [Dousing the Flames of Protection] from Greta Mosshoof." when quest 5165 is not active and quest 5165 is not completed and quest 5159 is completed
  label: a5165
  goto "Felwood" 51.21 82.11 radius=20 optional
  accept 5165
  note: Keep the Purified Moon Well Water for all four braziers.

step "Return to Shadow Hold through the moonwell entrance." when (quest 5165 is active and quest 5165 is not complete) or quest 5204 is active or quest 5385 is active
  label: hold_in
  goto "Felwood" 35.4 57.8 radius=20

step "Douse the Brazier of Pain." when quest 5165 is active and quest 5165 is not complete
  label: brazier1
  goto "Felwood" 36.27 56.3 radius=20 optional
  use 12906
  complete 5165 objective=1
  > Extinguish the Brazier of Pain.
  note: Clear nearby guards before using the water.

step "Douse the Brazier of Hatred." when quest 5165 is active and quest 5165 is not complete
  label: brazier4
  goto "Felwood" 36.48 55.19 radius=20 optional
  use 12906
  complete 5165 objective=4
  > Extinguish the Brazier of Hatred.
  note: Clear nearby guards before using the water.

step "Douse the Brazier of Suffering." when quest 5165 is active and quest 5165 is not complete
  label: brazier3
  goto "Felwood" 36.73 53.27 radius=20 optional
  use 12906
  complete 5165 objective=3
  > Extinguish the Brazier of Suffering.
  note: Clear nearby guards before using the water.

step "Douse the Brazier of Malice." when quest 5165 is active and quest 5165 is not complete
  label: brazier2
  goto "Felwood" 37.68 52.69 radius=20 optional
  use 12906
  complete 5165 objective=2
  > Extinguish the Brazier of Malice.
  note: Clear nearby guards before using the water.

step "Continue down the passage to Rakaiah." when quest 5204 is active and quest 5204 is not complete
  label: book1658
  goto "Felwood" 38.37 50.46 radius=20 optional
  complete 5204
  > Kill Rakaiah.
  note: Check beside her for the remains of Trey Lightforge.

step "TURN IN [Retribution of the Light] to the Remains of Trey Lightforge." when quest 5204 is active and quest 5204 is complete
  label: book1659
  goto "Felwood" 38.5 50.41 radius=20 optional
  turnin 5204

step "ACCEPT [The Remains of Trey Lightforge] from the Remains of Trey Lightforge." when quest 5385 is not active and quest 5385 is not completed and quest 5204 is completed
  label: book1660
  goto "Felwood" 38.5 50.41 radius=20 optional
  accept 5385

step "Retrace the tunnel past the Brazier of Suffering." when quest 5165 is complete or quest 5385 is active
  label: first_bend
  goto "Felwood" 36.73 53.27 radius=20

step "ACCEPT [A Strange Red Key] from the Blood Red Key." when ((quest 5202 is not active and quest 5202 is not completed and item 13140 >= 1) and (level >= 49)) and (zone is "Felwood")
  label: cp133_key_brazier_pick
  use 13140
  accept 5202



step "Follow the slope back to the prisoner's cage." when quest 5165 is complete or quest 5385 is active
  label: first_cage
  goto "Felwood" 36.21 55.47 radius=20

step "TURN IN [A Strange Red Key] to Captured Arko'narin." when (quest 5202 is active) and (zone is "Felwood")
  label: cp133_key_brazier_turn
  goto "Felwood" 36.21 55.47 radius=20 optional
  turnin 5202
  note: SKIP [Rescue From Jaedenar]. The escort goes deeper into the hold and ends with an ambush.


step "Leave Shadow Hold by the moonwell entrance." when quest 5165 is complete or quest 5385 is active
  label: first_out
  goto "Felwood" 35.4 57.8 radius=20

step "TURN IN [The Remains of Trey Lightforge] to Jessir Moonbow." when quest 5385 is active
  label: book1661
  goto "Felwood" 51.35 82.01 radius=20 optional
  turnin 5385

step "TURN IN [Dousing the Flames of Protection] to Greta Mosshoof." when quest 5165 is active and quest 5165 is complete
  label: t5165
  goto "Felwood" 51.21 82.11 radius=20 optional
  turnin 5165
  note: SKIP [A Final Blow] below 53. The three enemies fight together in the lower hall.

step "ACCEPT [A Final Blow] from Greta Mosshoof." when quest 5242 is not active and quest 5242 is not completed and quest 5165 is completed and level >= 53
  label: a5242
  optional
  goto "Felwood" 51.21 82.11 radius=20 optional
  accept 5242
  note: Optional deep return. Three enemies fight together. Pass if you cannot separate or control them.

step "Enter Shadow Hold." when quest 5242 is active and quest 5242 is not complete
  label: deep0
  goto "Felwood" 35.4 57.8 radius=20

step "Follow the ramp past the cage." when quest 5242 is active and quest 5242 is not complete
  label: deep1
  goto "Felwood" 36.21 55.47 radius=20

step "Pass the Brazier of Suffering." when quest 5242 is active and quest 5242 is not complete
  label: deep2
  goto "Felwood" 36.73 53.27 radius=20

step "Pass the Brazier of Malice." when quest 5242 is active and quest 5242 is not complete
  label: deep3
  goto "Felwood" 37.68 52.69 radius=20

step "Continue past Rakaiah's chamber." when quest 5242 is active and quest 5242 is not complete
  label: deep4
  goto "Felwood" 38.5 50.41 radius=20

step "Take the descending passage." when quest 5242 is active and quest 5242 is not complete
  label: deep5
  goto "Felwood" 39.5 49.5 radius=20

step "Follow the lower hall toward Fel'dan." when quest 5242 is active and quest 5242 is not complete
  label: deep6
  goto "Felwood" 40.01 49.15 radius=20

step "Clear the side guards before engaging Fel'dan." when quest 5242 is active and quest 5242 is not complete
  label: trio
  goto "Felwood" 38.82 46.78 radius=20 optional
  complete 5242 objective=1
  > Kill Moora.
  complete 5242 objective=2
  > Kill Salia.
  complete 5242 objective=3
  > Loot Shadow Lord Fel'dan's Head.
  note: Stay clear of Lord Banehollow and the back of the cavern.

step "Climb back to the chamber above the lower hall." when quest 5242 is complete
  label: last_upper
  goto "Felwood" 39.5 49.5 radius=20

step "Follow the upper passage back past the remains." when quest 5242 is complete
  label: last_remains
  goto "Felwood" 38.5 50.41 radius=20

step "Retrace the tunnel past the Brazier of Suffering." when quest 5242 is complete
  label: last_bend
  goto "Felwood" 36.73 53.27 radius=20

step "Follow the slope back to the prisoner's cage." when quest 5242 is complete
  label: last_cage
  goto "Felwood" 36.21 55.47 radius=20

step "Leave Shadow Hold by the moonwell entrance." when quest 5242 is complete
  label: last_out
  goto "Felwood" 35.4 57.8 radius=20

step "TURN IN [A Final Blow] to Greta Mosshoof." when quest 5242 is active and quest 5242 is complete
  label: t5242
  goto "Felwood" 51.21 82.11 radius=20 optional
  turnin 5242

step "Follow the main road north past Jaedenar."
  label: north_road
  goto "Felwood" 40.5 51.7 radius=20
  note: Stay on the road past Shatter Scar Vale. Avoid the elite elementals.

step "ACCEPT [Stag Lord’s Bauble] from the Statue of Malorne." when game is forever and zone is "Felwood" and level >= 48 and quest 86611 is not active and quest 86611 is not completed
  label: cp154_stag_pick
  goto "Felwood" 42.1 47.3 radius=20 optional
  accept 86611
  note: Approach the pool from its bank. Interact with the submerged statue, then return to the main road north. Do not jump from the ridge.

step "Approach Jadefire Run from the road to the east." when zone is "Felwood" and ((quest 4906 is active and quest 4906 is not complete) or (quest 939 is active and quest 939 is not complete))
  label: jade_turn
  goto "Felwood" 42.5 17.5 radius=20
  note: Clear toward Xavaric first. Save the other satyrs for his flute.


step "Find Xavaric at the back of Jadefire Run." when quest 4906 is active and quest 4906 is not complete and level >= 50
  label: xavaric
  goto "Felwood" 39.05 22.28 radius=20 optional
  complete 4906 objective=4
  > Kill Xavaric.
  collect 11668 count=1 when game is forever and quest 939 is not active and quest 939 is not completed
  > Loot the Flute of Xavaric before leaving.
  note: Loot his flute before leaving.


step "Keep the Flute of Xavaric if it drops while completing Further Corruption." when level >= 49 and quest 939 is not active and quest 939 is not completed and item 11668 < 1
  label: flute_drop
  optional
  note: Do not camp this random drop. If it drops, use it before clearing the remaining satyrs.

step "ACCEPT [Flute of Xavaric] from the Flute of Xavaric." when (quest 939 is not active and quest 939 is not completed and item 11668 >= 1) and (level >= 49)
  label: book1665
  use 11668
  accept 939


step "Clear Jadefire Run and gather Felbind." when (quest 4906 is active and quest 4906 is not complete) or (quest 939 is active and quest 939 is not complete)
  label: grouped_book1672
  goto "Felwood" 42.4 17.5 radius=20 optional
  complete 4906 objective=1 when quest 4906 is active
  > Kill 8 Jadefire Hellcallers.
  complete 4906 objective=2 when quest 4906 is active
  > Kill 8 Jadefire Betrayers.
  complete 4906 objective=3 when quest 4906 is active
  > Kill 8 Jadefire Tricksters.
  collect 11674 count=5 for=939 when quest 939 is active
  > Loot 5 Jadefire Felbind from Jadefire satyrs.
  complete 939 when game is forever and quest 939 is active
  note: Keep the Flute of Xavaric for Eridan.

step "Finish Kelek's samples along the northern road." when game is forever and quest 86577 is active and quest 86577 is not complete
  label: foreverSamplingObjective
  goto "Felwood" 49.7 16.3 radius=20 optional
  complete 86577 objective=1
  > Loot 8 Putrescent Bear Organs.
  complete 86577 objective=2
  > Loot 10 Putrescent Wolf Organs.
  note: Hunt Angerclaw Maulers and Grizzlies. For wolves, look for Felpaw Scavengers along the road.

step "Hunt Warpwood treants outside Irontree Cavern." when quest 4101 is active and quest 4101 is not complete
  label: book1676
  goto "Felwood" 58 22.4 radius=20 optional
  complete 4101
  > Loot 15 Blood Amber from Moss Flayers and Shredders.
  note: Use the outer spawns near the entrance. Avoid Dessecus and stay out of the deep tunnels.

step "Learn the Talonbranch Glade flight path from Mishellena." when taxi "Talonbranch Glade" is not known
  label: book1677
  goto "Felwood" 62.49 24.24 radius=20 optional
  taxi "Talonbranch Glade"

step "TURN IN [Stag Lord’s Bauble] to Golhine the Hooded." when game is forever and zone is "Felwood" and quest 86611 is active
  label: cp154_stag_turn
  goto "Felwood" 61.9 24.5 radius=20 optional
  turnin 86611

step "Go to Mishellena for the southern turn-ins." when zone is "Felwood"
  label: book1688_fp
  goto "Felwood" 62.49 24.24 radius=20

step "FLY to Astranaar."
  label: book1688
  requires: book1688_fp
  fly "Astranaar" when zone is not "Ashenvale"
  enter "Ashenvale"
  note: Ride south on the Felwood road if there is no connecting flight.

step "Ride east from Astranaar and take the north road." when zone is "Ashenvale"
  label: south_returnfork
  goto "Ashenvale" 55.8 31.2 radius=20
  note: Follow the Felwood signs. Stay west of Splintertree Post.

step "TURN IN [Further Corruption] to Eridan Bluewind." when quest 4906 is active and quest 4906 is complete
  label: book1689
  goto "Felwood" 51.35 81.51 radius=20 optional
  turnin 4906

step "TURN IN [Flute of Xavaric] to Eridan Bluewind." when quest 939 is active and quest 939 is complete
  label: book1694
  goto "Felwood" 51.35 81.51 radius=20 optional
  turnin 939

step "ACCEPT [Felbound Ancients] from Eridan Bluewind." when quest 4441 is not active and quest 4441 is not completed and quest 939 is completed
  label: a4441
  goto "Felwood" 51.35 81.51 radius=20 optional
  accept 4441
  note: Deliver during the planned Darnassus trip. Take Eridan's Vial to the Temple of the Moon.

step "TURN IN [A Sampling of Putrescence] to Kelek Skykeeper." when game is forever and quest 86577 is active and quest 86577 is complete
  label: foreverSamplingTurn
  goto "Felwood" 51.14 81.75 radius=20 optional
  turnin 86577

step "TURN IN [Cleansing Felwood] to Arathandris Silversky." when quest 4101 is active and quest 4101 is complete
  label: book1690
  goto "Felwood" 54.15 86.83 radius=20 optional
  turnin 4101
  note: Ask for a Cenarion Beacon before hunting. SKIP [Salve via Mining], [Salve via Gathering], [Salve via Skinning] and [Salve via Disenchanting]. They require professions.

step "ACCEPT [The Corruption of the Jadefire] from Eridan Bluewind." when ((quest 4421 is not active and quest 4421 is not completed) and (level >= 49)) and (zone is "Felwood")
  label: cp133_jade_late_book1641
  goto "Felwood" 51.35 81.51 radius=20 optional
  accept 4421
  note: Ivy's [To Winterspring!] is scheduled for the last visit if eligible; Wynd offers the main chain at level 53.



step "Sweep west through the southern Jadefire camp." when (quest 4421 is active and quest 4421 is not complete) and (zone is "Felwood")
  label: cp133_jade_late_book1647
  goto "Felwood" 41.3 85.4 radius=20 optional
  complete 4421 objective=1
  > Kill 11 Jadefire Felsworn.
  note: Loot Angerclaw Bears on the way. Ride back to the road before heading north.


step "Clear the western Jadefire camp." when (quest 4421 is active and quest 4421 is not complete) and (zone is "Felwood")
  label: cp133_jade_late_book1663
  goto "Felwood" 35.9 67.5 radius=20 optional
  complete 4421 objective=2
  > Kill 9 Jadefire Shadowstalkers.
  complete 4421 objective=3
  > Kill 9 Jadefire Rogues.
  note: Follow the camp west toward Xavathras.


step "Defeat Xavathras at the west end of the camp." when (quest 4421 is active and quest 4421 is not complete) and (zone is "Felwood")
  label: cp133_jade_late_book1664
  goto "Felwood" 32.23 67.11 radius=20 optional
  complete 4421 objective=4
  > Kill Xavathras.
  note: Retrace the camp path east to the road. Head north to Jaedenar.


step "TURN IN [The Corruption of the Jadefire] to Eridan Bluewind." when (quest 4421 is active and quest 4421 is complete) and (zone is "Felwood")
  label: cp133_jade_late_book1670
  goto "Felwood" 51.35 81.51 radius=20 optional
  turnin 4421


step "ACCEPT [Further Corruption] from Eridan Bluewind." when ((quest 4906 is not active and quest 4906 is not completed and quest 4421 is completed) and (level >= 49)) and (zone is "Felwood")
  label: cp133_jade_late_book1671
  goto "Felwood" 51.35 81.51 radius=20 optional
  accept 4906



step "Approach Jadefire Run from the road to the east." when zone is "Felwood" and ((quest 4906 is active and quest 4906 is not complete) or (quest 939 is active and quest 939 is not complete))
  label: cp133_jade_late_jade_turn
  goto "Felwood" 42.5 17.5 radius=20
  note: Clear toward Xavaric first. Save the other satyrs for his flute.



step "Find Xavaric at the back of Jadefire Run." when (quest 4906 is active and quest 4906 is not complete) and (zone is "Felwood" and level >= 49) and level >= 50
  label: cp133_jade_late_xavaric
  goto "Felwood" 39.05 22.28 radius=20 optional
  complete 4906 objective=4
  > Kill Xavaric.
  collect 11668 count=1 when game is forever and quest 939 is not active and quest 939 is not completed
  > Loot the Flute of Xavaric before leaving.
  note: Loot his flute before leaving.



step "Keep the Flute of Xavaric if it drops while completing Further Corruption." when (level >= 49 and quest 939 is not active and quest 939 is not completed and item 11668 < 1) and (zone is "Felwood" and level >= 49)
  label: cp133_jade_late_flute_drop
  optional
  note: Do not camp this random drop. If it drops, use it before clearing the remaining satyrs.


step "ACCEPT [Flute of Xavaric] from the Flute of Xavaric." when ((quest 939 is not active and quest 939 is not completed and item 11668 >= 1) and (level >= 49)) and (zone is "Felwood" and level >= 49)
  label: cp133_jade_late_book1665
  use 11668
  accept 939



step "Clear Jadefire Run and gather Felbind." when ((quest 4906 is active and quest 4906 is not complete) or (quest 939 is active and quest 939 is not complete)) and (zone is "Felwood" and level >= 49)
  label: cp133_jade_late_grouped_book1672
  goto "Felwood" 42.4 17.5 radius=20 optional
  complete 4906 objective=1 when quest 4906 is active
  > Kill 8 Jadefire Hellcallers.
  complete 4906 objective=2 when quest 4906 is active
  > Kill 8 Jadefire Betrayers.
  complete 4906 objective=3 when quest 4906 is active
  > Kill 8 Jadefire Tricksters.
  collect 11674 count=5 for=939 when quest 939 is active
  > Loot 5 Jadefire Felbind from Jadefire satyrs.
  complete 939 when game is forever and quest 939 is active
  note: Keep the Flute of Xavaric for Eridan.


step "TURN IN [Further Corruption] to Eridan Bluewind." when (quest 4906 is active and quest 4906 is complete) and (zone is "Felwood" and level >= 49)
  label: cp133_jade_late_book1689
  goto "Felwood" 51.35 81.51 radius=20 optional
  turnin 4906


step "TURN IN [Flute of Xavaric] to Eridan Bluewind." when (quest 939 is active and quest 939 is complete) and (zone is "Felwood" and level >= 49)
  label: cp133_jade_late_book1694
  goto "Felwood" 51.35 81.51 radius=20 optional
  turnin 939


step "ACCEPT [Felbound Ancients] from Eridan Bluewind." when (quest 4441 is not active and quest 4441 is not completed and quest 939 is completed) and (zone is "Felwood")
  label: cp133_jade_late_vial
  goto "Felwood" 51.35 81.51 radius=20 optional
  accept 4441
  note: Deliver during the planned Darnassus trip. Take Eridan's Vial to the Temple of the Moon.


step "Hunt nearby wildlife with a Cenarion Beacon in your bags." when quest 4101 is completed and quest 4103 is not active and quest 4103 is not completed and item 11515 < 6
  label: shards
  optional
  goto "Felwood" 45.1 84.9 radius=20 optional
  collect 11515 count=6
  note: Loot Corrupted Soul Shards from nearby Felwood creatures. If no Beacon is available, pass this reputation trade.

step "ACCEPT the first [Salve via Hunting] from Arathandris Silversky if offered." when quest 4101 is completed and quest 5882 is not completed and quest 5882 is not active and item 11515 >= 6
  label: cp74_salve_accept
  optional
  goto "Felwood" 54.15 86.83 radius=20 optional
  accept 5882

step "TURN IN the first [Salve via Hunting] to Arathandris Silversky." when quest 5882 is active and quest 5882 is complete
  label: cp64_salve_first
  goto "Felwood" 54.15 86.83 radius=20 optional
  turnin 5882
  note: SKIP the repeatable trade unless already carrying enough shards.

step "ACCEPT [Salve via Hunting] from Arathandris Silversky." when quest 4103 is not active and quest 4103 is not completed and quest 5882 is completed and item 11515 >= 6
  label: book1691
  optional
  goto "Felwood" 54.15 86.83 radius=20 optional
  accept 4103
  note: Trade the shards for Cenarion Plant Salve.

step "Finish gathering Corrupted Soul Shards." when quest 4103 is active and quest 4103 is not complete
  label: book1692
  goto "Felwood" 45.1 84.9 radius=20 optional
  complete 4103
  > Loot 6 Corrupted Soul Shards with a Cenarion Beacon in your bags.

step "TURN IN [Salve via Hunting] to Arathandris Silversky." when quest 4103 is active and quest 4103 is complete
  label: book1693
  goto "Felwood" 54.15 86.83 radius=20 optional
  turnin 4103
  note: SKIP repeat Salve via Hunting unless you want more plant salve.

step "Follow the south road out of Felwood." when zone is "Felwood" and ((quest 4441 is active and quest 4441 is not complete) or (game is forever and quest 92345 is active))
  label: viallane
  goto "Ashenvale" 55.8 31.2 radius=20
  note: At the junction turn west toward Astranaar.

step "Go to Daelyshia in Astranaar." when ((quest 4441 is active and quest 4441 is not complete) or zone is "Ashenvale" and quest 92345 is active)
  label: vial_fp
  goto "Ashenvale" 34.4 48 radius=20

step "FLY to Rut'theran Village."
  label: vial
  requires: vial_fp
  fly "Rut'theran Village" when zone is not "Teldrassil"
  enter "Teldrassil"
  note: Connect through Auberdine. Take the pink portal from the village to Darnassus.

step "TURN IN [Handle With Care] to Erelas Ambersky." when zone is "Teldrassil" and quest 3022 is active and quest 3022 is complete
  label: cp17_crate_felwood
  goto "Teldrassil" 55.5 92.05 radius=20 optional
  turnin 3022

step "TURN IN [Favored of Elune?] to Erelas Ambersky." when zone is "Teldrassil" and quest 3661 is complete and quest 3661 is active
  label: a32_feathers
  goto "Teldrassil" 55.5 92.04 radius=20 optional
  turnin 3661

step "ACCEPT [Moontouched Wildkin] from Erelas Ambersky." when zone is "Teldrassil" and level >= 52 and quest 3661 is completed and quest 978 is not active and quest 978 is not completed
  label: a32_snow
  goto "Teldrassil" 55.5 92.04 radius=20 optional
  accept 978

step "Take the pink portal from Rut’theran into Darnassus." when zone is "Teldrassil" and ((quest 4441 is active and quest 4441 is not complete) or (game is forever and quest 92345 is active))
  label: spf16_math_portal
  goto "Teldrassil" 55.9 89.6 radius=20
  enter "Darnassus"

step "ACCEPT [March of the Silithid] from Gracina Spiritmight." when zone is "Darnassus" and (level >= 50 and quest 162 is completed and quest 4493 is not active and quest 4493 is not completed)
  label: cp131_march_a32
  goto "Darnassus" 41.8 85.6 radius=20 optional
  accept 4493
  note: If the first crater visit is finished, deliver in Gadgetzan and finish the follow-up during the scheduled Silithus journey in Chapter 37.

step "Fill Eridan's Vial in the Temple of the Moon." when quest 4441 is active and quest 4441 is not complete
  label: temple
  goto "Darnassus" 39.2 85.6 radius=20 optional
  use 11682
  complete 4441
  > Collect a Vial of Blessed Water.
  note: Enter the temple and stand in the moonwell.

step "TURN IN [Beneath Nordrassil] to Mathrengyl Bearwalker." when game is forever and zone is "Darnassus" and quest 92345 is active
  label: spf16_t92345
  goto "Darnassus" 35.37 8.4 radius=20 optional
  turnin 92345
  note: SKIP [Get to the Roots of It] on this solo route. The root caps are inside the Blackmaw Hold dungeon.

step "Take the pink portal back to Rut'theran Village." when ((zone is "Darnassus" and quest 4441 is complete) or zone is "Darnassus" and quest 92345 is completed)
  label: pink
  goto "Darnassus" 30 41 radius=20
  enter "Teldrassil"

step "Go to Vesprystus by the docks." when ((quest 4441 is complete and (zone is "Teldrassil" or zone is "Darnassus")) or (zone is "Teldrassil" or zone is "Darnassus") and quest 92345 is completed)
  label: vial_back_fp
  goto "Teldrassil" 58.4 94 radius=20

step "FLY to Astranaar."
  label: vial_back
  requires: vial_back_fp
  fly "Astranaar" when zone is not "Ashenvale"
  enter "Ashenvale"

step "Ride east from Astranaar and take the north road." when zone is "Ashenvale" and (quest 4441 is complete or (game is forever and quest 92345 is completed))
  label: temple_backfork
  goto "Ashenvale" 55.8 31.2 radius=20
  note: Follow the Felwood signs. Stay west of Splintertree Post.

step "TURN IN [Felbound Ancients] to Eridan Bluewind." when quest 4441 is active and quest 4441 is complete
  label: t4441
  goto "Felwood" 51.35 81.51 radius=20 optional
  turnin 4441

step "ACCEPT [Purified!] from Eridan Bluewind." when quest 4442 is not active and quest 4442 is not completed and quest 4441 is completed
  label: a4442
  goto "Felwood" 51.35 81.51 radius=20 optional
  accept 4442

step "TURN IN [Purified!] to Eridan Bluewind." when quest 4442 is active
  label: purified
  goto "Felwood" 51.35 81.51 radius=20 optional
  turnin 4442
  note: SKIP [Ancient Spirit]. It is an escort through Felwood.

step "Reach level 53 before leaving southern Felwood." when game is classic and level < 53
  label: level53
  goto "Felwood" 37.2 60.8 radius=20 optional
  grind 53
  note: Clear the outdoor Jaedenar camps or finish nearby solo quests. Ivy's introduction requires level 53.

step "ACCEPT [To Winterspring!] from Ivy Leafrunner." when quest 5249 is not active and quest 5249 is not completed and level >= 53 and quest 5250 is not active and quest 5250 is not completed and quest 5244 is not active and quest 5244 is not completed
  label: book1643
  optional
  goto "Felwood" 50.96 81.58 radius=20 optional
  accept 5249
  note: Carry this to Wynd Nightchaser in Chapter 33.

step "ACCEPT [The Source of the Corruption] from Greta Mosshoof." when game is forever and quest 91952 is not active and quest 91952 is not completed and level >= 55
  label: hyjal
  goto "Felwood" 51.21 82.11 radius=20 optional
  accept 91952
  note: Deliver this to Ketharas in Hyjal at 73.3, 81.9 during Chapter 36a.

step "Follow the south road out of Felwood." when zone is "Felwood"
  label: finallane
  goto "Ashenvale" 55.8 31.2 radius=20
  note: At the junction turn west toward Astranaar.

step "Go to Daelyshia for the flight north." when zone is "Ashenvale"
  label: final_flight_fp
  goto "Ashenvale" 34.4 48 radius=20

step "FLY to Talonbranch Glade."
  label: final_flight
  requires: final_flight_fp
  fly "Talonbranch Glade" when zone is not "Felwood"
  enter "Felwood"
  note: If the flight is missing, ride north through Felwood on the main road.

step "Follow the road northwest to Nafien outside Timbermaw Hold."
  label: book1694a
  goto "Felwood" 64.77 8.13 radius=20

step "TURN IN [Speak to Nafien] to Nafien." when quest 8462 is active
  label: book1678
  goto "Felwood" 64.77 8.13 radius=20 optional
  turnin 8462

step "ACCEPT [Deadwood of the North] from Nafien." when quest 8461 is not active and quest 8461 is not completed
  label: book1679
  goto "Felwood" 64.77 8.13 radius=20 optional
  accept 8461

step "Clear the Deadwood camp west of Nafien." when quest 8461 is active and quest 8461 is not complete
  label: grouped_book1680
  goto "Felwood" 62.1 8.9 radius=20 optional
  complete 8461 objective=1
  > Kill 6 Deadwood Den Watchers.
  complete 8461 objective=2
  > Kill 6 Deadwood Avengers.
  complete 8461 objective=3
  > Kill 6 Deadwood Shamans.
  note: Loot the Deadwood Ritual Totem and save Headdress Feathers.

step "Hunt for the Deadwood Ritual Totem." when quest 8470 is not active and quest 8470 is not completed and item 20741 < 1
  label: book1683
  goto "Felwood" 62.2 8.9 radius=20 optional
  collect 20741 count=1
  note: Keep killing northern Deadwood furbolgs until you have the totem. Never attack Timbermaw.

step "ACCEPT [Deadwood Ritual Totem] from the Deadwood Ritual Totem." when quest 8470 is not active and quest 8470 is not completed and item 20741 >= 1
  label: book1684
  use 20741
  accept 8470

step "TURN IN [Deadwood of the North] to Nafien." when quest 8461 is active and quest 8461 is complete
  label: book1686
  goto "Felwood" 64.77 8.13 radius=20 optional
  turnin 8461

step "ACCEPT [Speak to Salfa] from Nafien." when quest 8465 is not active and quest 8465 is not completed and quest 8461 is completed
  label: a8465
  goto "Felwood" 64.77 8.13 radius=20 optional
  accept 8465

step "Return to Mishellena for the newly eligible Jadefire assignments." when zone is "Felwood" and level >= 49 and quest 4421 is not completed
  label: cp133_jade_north_depart
  goto "Felwood" 62.49 24.24 radius=20
  note: This is needed only when the earlier southern circuit was below the real Jadefire minimum.

step "FLY to Astranaar."
  label: cp133_jade_north_south
  requires: cp133_jade_north_depart
  fly "Astranaar" when zone is not "Ashenvale"
  enter "Ashenvale"

step "Take the north road back into Felwood."
  label: cp133_jade_north_fork
  requires: cp133_jade_north_depart
  goto "Ashenvale" 55.8 31.2 radius=20

step "ACCEPT [The Corruption of the Jadefire] from Eridan Bluewind." when ((quest 4421 is not active and quest 4421 is not completed) and (level >= 49)) and (zone is "Felwood")
  label: cp133_jade_north_book1641
  requires: cp133_jade_north_depart
  goto "Felwood" 51.35 81.51 radius=20 optional
  accept 4421
  note: Ivy's [To Winterspring!] is scheduled for the last visit if eligible; Wynd offers the main chain at level 53.



step "Sweep west through the southern Jadefire camp." when (quest 4421 is active and quest 4421 is not complete) and (zone is "Felwood")
  label: cp133_jade_north_book1647
  requires: cp133_jade_north_depart
  goto "Felwood" 41.3 85.4 radius=20 optional
  complete 4421 objective=1
  > Kill 11 Jadefire Felsworn.
  note: Loot Angerclaw Bears on the way. Ride back to the road before heading north.


step "Clear the western Jadefire camp." when (quest 4421 is active and quest 4421 is not complete) and (zone is "Felwood")
  label: cp133_jade_north_book1663
  requires: cp133_jade_north_depart
  goto "Felwood" 35.9 67.5 radius=20 optional
  complete 4421 objective=2
  > Kill 9 Jadefire Shadowstalkers.
  complete 4421 objective=3
  > Kill 9 Jadefire Rogues.
  note: Follow the camp west toward Xavathras.


step "Defeat Xavathras at the west end of the camp." when (quest 4421 is active and quest 4421 is not complete) and (zone is "Felwood")
  label: cp133_jade_north_book1664
  requires: cp133_jade_north_depart
  goto "Felwood" 32.23 67.11 radius=20 optional
  complete 4421 objective=4
  > Kill Xavathras.
  note: Retrace the camp path east to the road. Head north to Jaedenar.


step "TURN IN [The Corruption of the Jadefire] to Eridan Bluewind." when (quest 4421 is active and quest 4421 is complete) and (zone is "Felwood")
  label: cp133_jade_north_book1670
  requires: cp133_jade_north_depart
  goto "Felwood" 51.35 81.51 radius=20 optional
  turnin 4421


step "ACCEPT [Further Corruption] from Eridan Bluewind." when ((quest 4906 is not active and quest 4906 is not completed and quest 4421 is completed) and (level >= 49)) and (zone is "Felwood")
  label: cp133_jade_north_book1671
  requires: cp133_jade_north_depart
  goto "Felwood" 51.35 81.51 radius=20 optional
  accept 4906



step "Ride south to Astranaar for the northbound flight."
  label: cp133_jade_north_backroad
  requires: cp133_jade_north_depart
  goto "Ashenvale" 34.4 48 radius=20

step "FLY to Talonbranch Glade."
  label: cp133_jade_north_back
  requires: cp133_jade_north_backroad
  fly "Talonbranch Glade" when zone is not "Felwood"
  enter "Felwood"

step "Approach Jadefire Run from the road to the east." when (zone is "Felwood" and ((quest 4906 is active and quest 4906 is not complete) or (quest 939 is active and quest 939 is not complete))) and (zone is "Felwood" and (level >= 50 or (game is forever and level >= 49)))
  label: cp133_jade_north_jade_turn
  requires: cp133_jade_north_depart
  goto "Felwood" 42.5 17.5 radius=20
  note: At 49 clear the ordinary outer satyrs. At 50 or higher, first defeat Xavaric for the flute.



step "Find Xavaric at the back of Jadefire Run." when (quest 4906 is active and quest 4906 is not complete and level >= 50) and (zone is "Felwood" and level >= 50)
  label: cp133_jade_north_xavaric
  requires: cp133_jade_north_depart
  goto "Felwood" 39.05 22.28 radius=20 optional
  complete 4906 objective=4
  > Kill Xavaric.
  collect 11668 count=1 when game is forever and quest 939 is not active and quest 939 is not completed
  > Loot the Flute of Xavaric before leaving.
  note: Loot his flute before leaving.



step "ACCEPT [Flute of Xavaric] from the Flute of Xavaric." when ((quest 939 is not active and quest 939 is not completed and item 11668 >= 1) and (level >= 49)) and (zone is "Felwood" and level >= 50)
  label: cp133_jade_north_book1665
  requires: cp133_jade_north_depart
  use 11668
  accept 939



step "Clear Jadefire Run and gather Felbind." when ((quest 4906 is active and quest 4906 is not complete) or (quest 939 is active and quest 939 is not complete)) and (zone is "Felwood" and (level >= 50 or (game is forever and level >= 49)))
  label: cp133_jade_north_grouped_book1672
  requires: cp133_jade_north_depart
  goto "Felwood" 42.4 17.5 radius=20 optional
  complete 4906 objective=1 when quest 4906 is active
  > Kill 8 Jadefire Hellcallers.
  complete 4906 objective=2 when quest 4906 is active
  > Kill 8 Jadefire Betrayers.
  complete 4906 objective=3 when quest 4906 is active
  > Kill 8 Jadefire Tricksters.
  collect 11674 count=5 for=939 when quest 939 is active
  > Loot 5 Jadefire Felbind from Jadefire satyrs.
  complete 939 when game is forever and quest 939 is active
  note: Keep the Flute of Xavaric for Eridan.


step "Continue to Nafien at the tunnel entrance."
  label: cp133_jade_north_nafi
  requires: cp133_jade_north_depart
  goto "Felwood" 64.77 8.13 radius=20
  note: Keep Further Corruption and any Flute objectives for the scheduled Felwood return during Chapter 33.

step "ACCEPT [Feathers for Nafien] from Nafien." when quest 8467 is not active and quest 8467 is not completed and quest 8461 is completed and item 21377 >= 5
  label: a8467
  optional
  goto "Felwood" 64.77 8.13 radius=20 optional
  accept 8467
  note: Trade feathers for Timbermaw reputation.

step "TURN IN [Feathers for Nafien] to Nafien." when quest 8467 is active and item 21377 >= 5
  label: t8467
  goto "Felwood" 64.77 8.13 radius=20 optional
  turnin 8467

step "Raise Timbermaw Hold to Unfriendly before entering." when rep 576 >= hated and rep 576 < unfriendly
  label: hold_rep
  goto "Felwood" 62.1 8.9 radius=20 optional
  note: Trade five feathers at a time with Nafien. At Unfriendly, choose Next if needed. Keep hunting to Neutral for Kernda.

step "Reach Neutral with Timbermaw Hold for Kernda." when quest 8470 is active and rep 576 >= hated and rep 576 < neutral
  label: totem_rep
  goto "Felwood" 62.2 8.9 radius=20 optional
  note: Hunt Deadwood and repeat Feathers for Nafien in batches of five. At Neutral, choose Next if the guide has not advanced.

step "Check your reputation at the entrance to Timbermaw Hold."
  label: hold_gate
  goto "Felwood" 64.77 8.13 radius=20
  note: If reputation is hidden, check Timbermaw Hold in your reputation panel. Stay outside until Unfriendly or better.

step "ACCEPT [Runecloth] from Meilosh." when rep 576 >= friendly and item 14047 >= 30 and level >= 50 and quest 6031 is not active and quest 6031 is not completed
  label: spf15_meilosh
  complete-with: hold_fork
  goto "Felwood" 65.67 2.87 radius=20 optional
  accept 6031
  note: If your 30 Runecloth are in your bags and you want this trade, speak to Meilosh in the tunnel.

step "TURN IN [Runecloth] to Meilosh." when quest 6031 is active and quest 6031 is complete
  label: spf15_cloth_trade
  complete-with: hold_fork
  goto "Felwood" 65.67 2.87 radius=20 optional
  turnin 6031

step "Follow the main tunnel to Kernda at the central fork."
  label: hold_fork
  goto "Felwood" 65.4 2.65 radius=20
  note: Stay on the upper path for Winterspring. The lower branch goes to Moonglade.

step "TURN IN [Deadwood Ritual Totem] to Kernda." when quest 8470 is active and rep 576 >= neutral
  label: book1685
  goto "Felwood" 65.5 3.5 radius=20 optional
  turnin 8470
  note: Kernda requires Neutral. Check Timbermaw Hold reputation if she has no turn-in. Return to Nafien for feather trades if needed.

step "TURN IN [Timbermaw Reinforcements] to Gorn One Eye." when game is forever and quest 86798 is active and rep 576 >= unfriendly
  label: gorn
  goto "Felwood" 65.18 2.68 radius=20 optional
  turnin 86798
  note: [Chieftain Bloodmaw] is scheduled for the Deadwood Cauldron trip in Chapter 33.

step "Follow the east tunnel to Salfa in Winterspring."
  label: salfa_exit
  goto "Winterspring" 27.73 34.5 radius=20
  note: Leave by the eastern passage. Salfa is just outside the tunnel.

step "TURN IN [Speak to Salfa] to Salfa." when quest 8465 is active and zone is "Winterspring"
  label: salfa_intro
  goto "Winterspring" 27.73 34.5 radius=20 optional
  turnin 8465

step "ACCEPT [Winterfall Activity] from Salfa." when quest 8464 is not active and quest 8464 is not completed and zone is "Winterspring"
  label: book1687
  goto "Winterspring" 27.73 34.5 radius=20 optional
  accept 8464
  note: Chapter 33 starts here. Save the Den Watchers for Donova's hunt.
]])
