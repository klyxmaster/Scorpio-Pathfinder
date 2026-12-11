ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 93925 "Beads for Brerufa"
  quest 96666 "Burrow Bonding"
  quest 94504 "Barkskin Beginnings"
  quest 92020 "Hol'anyee's Big Book of Big Lizards"
  quest 91952 "The Source of the Corruption"
  quest 95316 "The Experimental Method"
  quest 91696 "Open Season"
  quest 91698 "Barkskin Breakout"
  quest 96131 "An Oldstone But An Old Friend"
  quest 92171 "Taking to New Heights"
  zone 2482 "Mount Hyjal"
  zone 1452 "Winterspring"
  zone 1450 "Moonglade"
  quest 92612 "Aid from Moonglade"
  quest 96209 "The Ancient, Orokai"
  quest 95006 "Stolen Power"
  quest 93773 "The Pact"
  quest 96930 "The Capricious Corvid"
  quest 96931 "Heading Up the Mountain"
  quest 96939 "The Balance of Life and Death"
  quest 96964 "A Clever Creature"
  quest 96978 "Violent Venison"
  quest 93617 "Prey and Predator"
  quest 96957 "Bone Sweet Bone"
  quest 90647 "The Staff of the Mountain"
  quest 96321 "The Dying God"
  quest 92328 "Siegecraft"
  zone 1429 "Elwynn Forest"
  quest 90487 "Ancient Allies"
  quest 90702 "Disturbed Grave"
  quest 90750 "More Work?"
  quest 90865 "Eyes of the Watchers"
  quest 91688 "To the Summit of Eternity"
  quest 91697 "Meet the Elders"
  quest 91754 "Rub Some Dirt In It"
  quest 91755 "Leaves to Ligatures"
  quest 91770 "Bark Bite"
  quest 91881 "The Western Post"
  quest 91883 "Spear of the Skylord"
  quest 92008 "Premiere Parts"
  quest 92009 "Crate Expectations"
  quest 92011 "Rubble Rummage"
  quest 92017 "Cleansing Winds"
  quest 92064 "Tree Free"
  quest 92100 "Anywhere But Here"
  quest 92111 "Of Friend and Fur"
  quest 92317 "Stolen Life"
  quest 92335 "Ashes of the Legion Ascent"
  quest 92449 "Blight No More"
  quest 92500 "A Bit of the Sky"
  quest 92533 "Twisted Tools"
  quest 92591 "Final Death"
  quest 92594 "Kindling, Kinda"
  quest 92702 "Branch Out"
  quest 92842 "A Cousin Abroad"
  quest 92859 "Shroud of the Winter Wilds"
  quest 92960 "Siphoned Ephemeral Essence"
  quest 93127 "Summit Sentries"
  quest 93197 "Mending Communications"
  quest 93269 "Top of the Post"
  quest 93383 "Contents Under Pressure"
  quest 93406 "Unfrozen Deliveries"
  quest 93407 "A Thorn in the Paw"
  quest 93521 "Challenger of the Gods"
  quest 93547 "A Thorny Solution"
  quest 93615 "Kits and Cats"
  quest 93747 "Violence Into Verdure"
  quest 93759 "The Bounty of Nature"
  quest 93825 "Barkbound Blessings"
  quest 93826 "Deal Dread to Deadwood"
  quest 93827 "Windswept Wards"
  quest 93830 "Water of Hyjal"
  quest 93831 "Sweetpaw Jam"
  quest 93832 "Shatter the Stonewatchers"
  quest 93833 "Wicked Wisdom"
  quest 93834 "Burrow Beetles"
  quest 93952 "Balance Through Strength"
  quest 94479 "One Person's Trash"
  quest 94832 "Belle's Ring"
  quest 95107 "Deeproar Down"
  quest 95218 "More of the Same"
  quest 95317 "Notation, Notation, Notation"
  quest 95318 "Taste of Ash"
  quest 95319 "Crystalline Collection"
  quest 95320 "A Curious Question"
  quest 95378 "The Hydra's Head"
  quest 95379 "A Revenge So Sweet"
  quest 95380 "A Prolific Source"
  quest 95568 "Seeds for a New Season"
  quest 95569 "Hope for Hatchlings"
  quest 95611 "Rites of Respect"
  quest 95766 "Fine Feathered Friend"
  quest 95793 "Stemming the Demon Tide"
  quest 96077 "Belle's Ring"
  quest 96145 "Past Wing and Claw"
  quest 96262 "Prickly Pinecones"
  quest 96296 "Fetid Corruption"
  quest 96302 "Arch Absolution"
  quest 96559 "Supply Drop"
  quest 96796 "Woods Workshop"
  quest 96833 "Venom Maws"
  quest 96959 "Blademaster's Bonfires"
  quest 96971 "To Outfox a Demon"
  quest 96979 "Sacred Refreshment"
  quest 96991 "Trail Assist"
  item 247889 "Untainted Soil"
  item 247892 "Verdant Leaves"
  item 274617 "Sturdy Tree Branch"
  item 268573 "Reanimator's Amulet"
  item 281234 "Potion of Winterspring Shrouding"
  item 247963 "Poultice"
  item 269998 "Sacred Stag Bundle"
  item 263029 "Waterskin"
  quest 96983 "Yashiro's Windwalk"
  item 275957 "Tuft of Fox Fur"
  item 275991 "Drinking Gourd"
  item 273801 "Incense"
  item 259268 "Thorn Seeds"
  item 270301 "Ve'han's Research Notes"

guide a-36a-hyjal
title: Chapter 36a: Mount Hyjal (57-60)
group: Scorpio Leveling
games: forever
faction: alliance
levels: 57-60
version: 24
next: a-37-silithus

step "Travel to Everlook in Winterspring." when zone is not "Mount Hyjal" and zone is not "Winterspring"
  label: hj_fly_in
  goto "Winterspring" 62.30 36.60 radius=20 optional
  enter "Winterspring"
  note: Use a known flight path to Everlook.

step "SET HEARTH with Innkeeper Vizzie in Everlook." when zone is "Winterspring"
  label: hj_hearth_everlook
  optional
  goto "Winterspring" 61.30 38.80 radius=20 optional
  hearth set="Everlook"
  note: Use Everlook for the return trips in this chapter. If you prefer to keep an Eastern Kingdoms binding for the final journey, click Next.

step "ACCEPT [Shroud of the Winter Wilds] from Evie Whirlbrew." when quest 92859 is not completed and quest 92859 is not active and level >= 55 and zone is "Winterspring"
  label: hj_92859_accept
  optional
  goto "Winterspring" 60.80 37.80 radius=20 optional
  accept 92859
  note: For a safer ride through Darkwhisper Gorge.

step "Collect 5 Chillwind Chimaera Fur and 5 Winterspring Owl Feathers." when quest 92859 is active and quest 92859 is not complete
  label: hj_92859_obj
  goto "Winterspring" 62.20 31.60 radius=20 optional
  complete 92859 objective=1 when quest 92859 is active
  > KILL Chillwind Chimaeras and LOOT 5 Chillwind Chimaera Fur.
  complete 92859 objective=2 when quest 92859 is active
  > KILL Winterspring Owls and LOOT 5 Winterspring Owl Feathers.
  note: Hunt owls and chimaeras north of Everlook. Chimaeras also roam near the Hidden Grove.

step "TURN IN [Shroud of the Winter Wilds] to Evie Whirlbrew." when quest 92859 is active
  label: hj_92859_turnin
  goto "Winterspring" 60.80 37.80 radius=20 optional
  turnin 92859

step "Follow the road south to the entrance of Darkwhisper Gorge." when zone is not "Mount Hyjal" and item 281234 >= 1
  label: hj_shroud_approach
  goto "Winterspring" 60.96 71.68 radius=20

step "USE Potion of Winterspring Shrouding before entering the gorge." when zone is not "Mount Hyjal" and item 281234 >= 1
  label: hj_shroud
  optional
  goto "Winterspring" 60.96 71.68 radius=20 optional
  use 281234
  note: Stay on the road and avoid elite demons.

step "Follow the road south into Darkwhisper Gorge." when zone is not "Mount Hyjal"
  label: hj_entry01
  goto "Winterspring" 60.96 71.68 radius=20

step "Enter Darkwhisper Gorge." when zone is not "Mount Hyjal"
  label: hj_entry02
  goto "Winterspring" 59.81 74.15 radius=10

step "Follow the brick path through the gorge." when zone is not "Mount Hyjal"
  label: hj_entry03
  goto "Winterspring" 61.11 79.84 radius=10

step "Follow the brick path through the gorge." when zone is not "Mount Hyjal"
  label: hj_entry04
  goto "Winterspring" 61.19 81.99 radius=10

step "Follow the brick path through the gorge." when zone is not "Mount Hyjal"
  label: hj_entry05
  goto "Winterspring" 58.46 82.67 radius=10

step "Follow the brick path through the gorge." when zone is not "Mount Hyjal"
  label: hj_entry06
  goto "Winterspring" 57.95 80.54 radius=10

step "Follow the brick path through the gorge." when zone is not "Mount Hyjal"
  label: hj_entry07
  goto "Winterspring" 55.73 80.91 radius=10

step "Follow the brick path through the gorge." when zone is not "Mount Hyjal"
  label: hj_entry08
  goto "Winterspring" 55.76 82.97 radius=10

step "Follow the brick path through the gorge." when zone is not "Mount Hyjal"
  label: hj_entry09
  goto "Winterspring" 55.25 84.14 radius=10

step "Follow the brick path through the gorge." when zone is not "Mount Hyjal"
  label: hj_entry10
  goto "Winterspring" 53.89 84.76 radius=10

step "Follow the brick path through the gorge." when zone is not "Mount Hyjal"
  label: hj_entry11
  goto "Winterspring" 51.62 84.31 radius=10

step "Approach the Hyjal gate." when zone is not "Mount Hyjal"
  label: hj_entry12
  goto "Winterspring" 50.45 83.25 radius=10

step "RIGHT-CLICK the gate to open it and enter Mount Hyjal." when zone is not "Mount Hyjal"
  label: hj_entry13
  goto "Winterspring" 50.80 83.76 radius=10 optional
  enter "Mount Hyjal"

step "TURN IN [A Cousin Abroad] to Quintus Wainworth." when quest 92842 is active
  label: hj_92842_turnin
  goto "Mount Hyjal" 79.80 70.70 radius=20 optional
  turnin 92842

step "ACCEPT [Venom Maws] from Quintus Wainworth." when quest 96833 is not completed and quest 96833 is not active
  label: hj_96833_accept
  optional
  goto "Mount Hyjal" 79.80 70.70 radius=20 optional
  accept 96833

step "ACCEPT [One Person's Trash] from Loose Cog." when quest 94479 is not completed and quest 94479 is not active
  label: hj_94479_accept
  optional
  goto "Mount Hyjal" 75.40 77.40 radius=20 optional
  accept 94479
  note: Inspect the loose cog off the road near the hermit.

step "TURN IN [The Source of the Corruption] to Ketharas." when game is forever and quest 91952 is active and quest 91952 is complete
  label: qc_return_91952
  goto "Mount Hyjal" 73.3 81.9 radius=20 optional
  turnin 91952

step "TURN IN [Venom Maws] to Ketharas." when quest 96833 is active
  label: hj_96833_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 96833

step "TURN IN [One Person's Trash] to Ketharas." when quest 94479 is active
  label: hj_94479_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 94479

step "ACCEPT [Woods Workshop] from Ketharas." when quest 96796 is not completed and quest 96796 is not active and quest 94479 is completed
  label: hj_96796_accept
  optional
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  accept 96796

step "ACCEPT [Seeds for a New Season] from Ketharas." when quest 95568 is not completed and quest 95568 is not active
  label: hj_95568_accept
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  accept 95568

step "ACCEPT [Hope for Hatchlings] from Ketharas." when quest 95569 is not completed and quest 95569 is not active
  label: hj_95569_accept
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  accept 95569

step "ACCEPT [Taking to New Heights] from Ketharas." when quest 92171 is not completed and quest 92171 is not active and quest 93773 is completed
  label: hj_92171_accept
  goto "Mount Hyjal" 73.3 81.9 radius=20 optional
  accept 92171
  note: Carry to Skylord Omnuron (central Hyjal); it is turned in on the way past.

step "Collect seeds and rescue owl eggs near the entrance." when (quest 95568 is active and quest 95568 is not complete) or (quest 95569 is active and quest 95569 is not complete)
  label: hj_ketharas_objectives
  goto "Mount Hyjal" 77.30 73.40 radius=20 optional
  complete 95568 when quest 95568 is active
  > LOOT 10 Untainted Seeds from red or yellow flowers.
  complete 95569 when quest 95569 is active
  > LOOT 12 Hyjal Owl Eggs from nests at the base of trees.
  note: Search the slopes north and east of the hermit.

step "TURN IN [Seeds for a New Season] to Ketharas." when quest 95568 is active
  label: hj_95568_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 95568

step "TURN IN [Hope for Hatchlings] to Ketharas." when quest 95569 is active
  label: hj_95569_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 95569

step "ACCEPT [The Bounty of Nature] from Ketharas." when quest 93759 is not completed and quest 93759 is not active and quest 95568 is completed
  label: hj_93759_accept
  optional
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  accept 93759

step "ACCEPT [Ancient Allies] from Ketharas." when quest 90487 is not completed and quest 90487 is not active
  label: hj_90487_accept
  optional
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  accept 90487

step "ACCEPT [Violence Into Verdure] from Ketharas." when quest 93747 is not completed and quest 93747 is not active and quest 95568 is completed
  label: hj_93747_accept
  optional
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  accept 93747

step "Plant enchanted seeds beside the ruined war machines." when quest 93747 is active and quest 93747 is not complete
  label: hj_93747_obj
  goto "Mount Hyjal" 76.20 74.90 radius=20 optional
  complete 93747
  note: Use the Bag of Enchanted Seeds beside the ruined catapult, flying machine and ballista. Follow the quest markers to each wreck.

step "TURN IN [Violence Into Verdure] to Ketharas." when quest 93747 is active
  label: hj_93747_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 93747

step "Follow the brick road to the Tainted Foothills intersection." when taxi "Tainted Foothills" is not known
  label: hj_road01
  goto "Mount Hyjal" 54.70 87.06 radius=20
  note: Stay on the main brick road, then turn north at the intersection.

step "TAKE FP Tainted Foothills from Bluebell."
  label: hj_fp_foothills
  goto "Mount Hyjal" 54.95 82.78 radius=20 optional
  taxi "Tainted Foothills"

step "ACCEPT [Rub Some Dirt In It] from Hyacinth." when quest 91754 is not completed and quest 91754 is not active
  label: hj_91754_accept
  goto "Mount Hyjal" 54.10 84.40 radius=20 optional
  accept 91754

step "ACCEPT [Leaves to Ligatures] from Hyacinth." when quest 91755 is not completed and quest 91755 is not active
  label: hj_91755_accept
  goto "Mount Hyjal" 54.10 84.40 radius=20 optional
  accept 91755

step "ACCEPT [Bark Bite] from Hyacinth." when quest 91770 is not completed and quest 91770 is not active
  label: hj_91770_accept
  goto "Mount Hyjal" 54.10 84.40 radius=20 optional
  accept 91770

step "USE the Herbal Soil Poultice on Fraxinus." when quest 91770 is active and quest 91770 is not complete
  label: hj_91770_obj
  goto "Mount Hyjal" 53.50 84.70 radius=20 optional
  use 247963
  complete 91770

step "TURN IN [Bark Bite] to Fraxinus." when quest 91770 is active
  label: hj_91770_turnin
  goto "Mount Hyjal" 53.50 84.70 radius=20 optional
  turnin 91770

step "TURN IN [Ancient Allies] to Fraxinus." when quest 90487 is active
  label: hj_90487_turnin
  goto "Mount Hyjal" 53.50 84.70 radius=20 optional
  turnin 90487

step "ACCEPT [Fine Feathered Friend] from Fraxinus." when quest 95766 is not completed and quest 95766 is not active
  label: hj_95766_accept
  goto "Mount Hyjal" 53.50 84.70 radius=20 optional
  accept 95766

step "SKIP [Celastrus the Bitter] from Thylaen."
  label: hj_celastrus_skip
  goto "Mount Hyjal" 54.80 84.10 radius=20 optional
  note: This is an elite quest excluded from our solo route. Accept it if you wish to complete it with a group.

step "Follow the lower path toward the workshop." when (quest 96796 is active) or (quest 92594 is not completed) or (quest 92008 is not completed and quest 92008 is not active)
  label: hj_workshop_path01
  goto "Mount Hyjal" 62.72 66.37 radius=20

step "Follow the path uphill to the Y-intersection." when (quest 96796 is active) or (quest 92594 is not completed) or (quest 92008 is not completed and quest 92008 is not active)
  label: hj_workshop_path02
  goto "Mount Hyjal" 65.57 63.68 radius=10

step "Turn west and follow the path to the workshop." when (quest 96796 is active) or (quest 92594 is not completed) or (quest 92008 is not completed and quest 92008 is not active)
  label: hj_workshop_path03
  goto "Mount Hyjal" 60.47 62.38 radius=10

step "TURN IN [Woods Workshop] to Kaylaena Springwhisper." when quest 96796 is active
  label: hj_96796_turnin
  goto "Mount Hyjal" 60.11 61.45 radius=20 optional
  turnin 96796

step "ACCEPT [Kindling, Kinda] from Kaylaena Springwhisper." when quest 92594 is not completed and quest 92594 is not active
  label: hj_92594_accept
  optional
  goto "Mount Hyjal" 60.11 61.45 radius=20 optional
  accept 92594
  note: Walk up the stone ramp to Kaylaena beside the machinery.

step "ACCEPT [Premiere Parts] from Kaylaena Springwhisper." when quest 92008 is not completed and quest 92008 is not active
  label: hj_92008_accept
  optional
  goto "Mount Hyjal" 60.11 61.45 radius=20 optional
  accept 92008

step "Gather soil and leaves around the Tainted Foothills." when (quest 91754 is active and quest 91754 is not complete) or (quest 91755 is active and quest 91755 is not complete) or (quest 92594 is active and quest 92594 is not complete)
  label: hj_foothills_gather
  goto "Mount Hyjal" 51.6 88.5 radius=20 optional
  complete 91754 when quest 91754 is active
  > LOOT 6 Untainted Soil (also near 53.0, 85.9).
  goto "Mount Hyjal" 55.0 76.0 radius=20 optional
  complete 91755 when quest 91755 is active
  > KILL Tainted Shrubbery and LOOT 12 Verdant Leaves in the shrub field just north of the Foothills.
  goto "Mount Hyjal" 62.00 66.00 radius=20 optional when quest 92594 is active
  complete 92594 when quest 92594 is active
  > KILL 15 Tainted Shrubbery for Kindling, Kinda.
  note: Avoid the elite Celastrus and Sunderbark.

step "Follow the lower path toward the workshop." when quest 92594 is active
  label: hj_workshop_return01
  goto "Mount Hyjal" 62.72 66.37 radius=20

step "Follow the path uphill to the Y-intersection." when quest 92594 is active
  label: hj_workshop_return02
  goto "Mount Hyjal" 65.57 63.68 radius=10

step "Turn west and follow the path to the workshop." when quest 92594 is active
  label: hj_workshop_return03
  goto "Mount Hyjal" 60.47 62.38 radius=10

step "TURN IN [Kindling, Kinda] to Kaylaena Springwhisper." when quest 92594 is active
  label: hj_92594_turnin
  goto "Mount Hyjal" 60.11 61.45 radius=20 optional
  turnin 92594

step "TURN IN [Rub Some Dirt In It] to Hyacinth." when quest 91754 is active
  label: hj_91754_turnin
  goto "Mount Hyjal" 54.10 84.40 radius=20 optional
  turnin 91754

step "TURN IN [Leaves to Ligatures] to Hyacinth." when quest 91755 is active
  label: hj_91755_turnin
  goto "Mount Hyjal" 54.10 84.40 radius=20 optional
  turnin 91755

step "ACCEPT [The Dying God] from Velician." when quest 96321 is not completed and quest 96321 is not active and quest 96131 is not active and quest 96131 is not completed and quest 92612 is not active and quest 92612 is not completed
  label: hj_96321_accept
  goto "Mount Hyjal" 36.70 78.20 radius=20 optional
  accept 96321
  note: Follow the lower trails to Velician. Do not cut across cliffs.

step "TURN IN [The Dying God] to Curious Crow." when quest 96321 is active
  label: hj_96321_turnin
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  turnin 96321

step "TURN IN [Fine Feathered Friend] to Curious Crow." when quest 95766 is active
  label: hj_95766_turnin
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  turnin 95766

step "ACCEPT [Notation, Notation, Notation] from Curious Crow." when quest 95317 is not completed and quest 95317 is not active
  label: hj_95317_accept
  optional
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  accept 95317

step "ACCEPT [A Curious Question] from Curious Crow." when quest 95320 is not completed and quest 95320 is not active
  label: hj_95320_accept
  optional
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  accept 95320

step "ACCEPT [A Prolific Source] from Curious Crow." when quest 95380 is not completed and quest 95380 is not active
  label: hj_95380_accept
  optional
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  accept 95380

step "ACCEPT [Prickly Pinecones] from Curious Crow." when quest 96262 is not completed and quest 96262 is not active
  label: hj_96262_accept
  optional
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  accept 96262

step "ACCEPT [An Oldstone But An Old Friend] from Curious Crow." when quest 96131 is not completed and quest 96131 is not active and quest 96321 is completed
  label: hj_96131_accept
  goto "Mount Hyjal" 48.3 85.7 radius=20 optional
  accept 96131
  note: Carry the branch to Ketharas for the Moonglade follow-up.

step "TURN IN [A Curious Question] to Felflick." when quest 95320 is active
  label: hj_95320_turnin
  goto "Mount Hyjal" 49.00 77.10 radius=20 optional
  turnin 95320

step "ACCEPT [Taste of Ash] from Felflick." when quest 95318 is not completed and quest 95318 is not active
  label: hj_95318_accept
  optional
  goto "Mount Hyjal" 49.00 77.10 radius=20 optional
  accept 95318

step "ACCEPT [Crystalline Collection] from Felflick." when quest 95319 is not completed and quest 95319 is not active
  label: hj_95319_accept
  optional
  goto "Mount Hyjal" 49.00 77.10 radius=20 optional
  accept 95319
  note: Felflick offers this together with [Taste of Ash], so take all four at once.

step "ACCEPT [The Hydra's Head] from Felflick." when quest 95378 is not completed and quest 95378 is not active
  label: hj_95378_accept
  optional
  goto "Mount Hyjal" 49.00 77.10 radius=20 optional
  accept 95378

step "ACCEPT [A Revenge So Sweet] from Felflick." when quest 95379 is not completed and quest 95379 is not active
  label: hj_95379_accept
  optional
  goto "Mount Hyjal" 49.00 77.10 radius=20 optional
  accept 95379

step "Felblood Scar: kill and loot everything for Felflick and the Crow." when (quest 95317 is active and quest 95317 is not complete) or (quest 95318 is active and quest 95318 is not complete) or (quest 95378 is active and quest 95378 is not complete) or (quest 95379 is active and quest 95379 is not complete) or (quest 95319 is active and quest 95319 is not complete) or (quest 95380 is active and quest 95380 is not complete) or (quest 96262 is active and quest 96262 is not complete)
  label: hj_ash_cult
  goto "Mount Hyjal" 43.45 70.82 radius=20 optional
  complete 95318 when quest 95318 is active
  > KILL 12 Ashen Acolytes.
  complete 95317 when quest 95317 is active
  > LOOT 12 Fel Ash Experimentation Notes from the acolytes.
  goto "Mount Hyjal" 45.20 70.70 radius=20 optional
  complete 95378 objective=1 when quest 95378 is active
  > LOOT the Bones of Tyaeha Darkoath.
  goto "Mount Hyjal" 44.20 68.70 radius=20 optional
  complete 95378 objective=2 when quest 95378 is active
  > LOOT the Bones of Dazka Shadowsleep.
  goto "Mount Hyjal" 42.30 72.30 radius=20 optional
  complete 95378 objective=3 when quest 95378 is active
  > LOOT the Bones of Frezzlie Popwhiz.
  goto "Mount Hyjal" 49.39 69.36 radius=20 optional
  complete 95379 when quest 95379 is active
  > KILL Brashann Grimdark and LOOT his soulstone.
  goto "Mount Hyjal" 47.00 77.30 radius=20 optional
  complete 95319 objective=1 when quest 95319 is active
  > LOOT 8 Crystallized Fel-Slime.
  goto "Mount Hyjal" 47.90 82.90 radius=20 optional
  complete 95319 objective=2 when quest 95319 is active
  > LOOT the Pristine Crystallized Fel-Slime (only one spawns here).
  goto "Mount Hyjal" 48.54 82.34 radius=20 optional
  complete 95380 when quest 95380 is active
  > KILL fel-slimes in the pools behind the Curious Crow and LOOT 8 Fel-Slime Ooze.
  complete 96262 when quest 96262 is active
  > LOOT 10 Prickly Pinecones beneath the healthy trees there.
  note: One pass through the camp and the pools, then hand in to Felflick and the Crow.

step "TURN IN [Taste of Ash] to Felflick." when quest 95318 is active
  label: hj_95318_turnin
  goto "Mount Hyjal" 49.00 77.10 radius=20 optional
  turnin 95318

step "TURN IN [Crystalline Collection] to Felflick." when quest 95319 is active
  label: hj_95319_turnin
  goto "Mount Hyjal" 49.00 77.10 radius=20 optional
  turnin 95319

step "TURN IN [The Hydra's Head] to Felflick." when quest 95378 is active
  label: hj_95378_turnin
  goto "Mount Hyjal" 49.00 77.10 radius=20 optional
  turnin 95378

step "TURN IN [A Revenge So Sweet] to Felflick." when quest 95379 is active
  label: hj_95379_turnin
  goto "Mount Hyjal" 49.00 77.10 radius=20 optional
  turnin 95379

step "TURN IN [Notation, Notation, Notation] to Curious Crow." when quest 95317 is active
  label: hj_95317_turnin
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  turnin 95317

step "TURN IN [A Prolific Source] to Curious Crow." when quest 95380 is active
  label: hj_95380_turnin
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  turnin 95380

step "TURN IN [Prickly Pinecones] to Curious Crow." when quest 96262 is active
  label: hj_96262_turnin
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  turnin 96262

step "ACCEPT [The Experimental Method] from Curious Crow." when quest 95316 is not completed and quest 95316 is not active and quest 95380 is completed and quest 96262 is completed
  label: hj_95316_accept
  optional
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  accept 95316
  note: Unlocks after A Prolific Source and Prickly Pinecones are handed in. Follow-up: The Western Post.

step "USE the pinecones on the Ashen Reign workstations in Felblood Scar." when quest 95316 is active and quest 95316 is not complete
  label: hj_95316_obj
  goto "Mount Hyjal" 43.45 70.82 radius=20 optional
  complete 95316
  note: The workstations are in the Ashen Reign camp. Follow the quest marker.

step "TURN IN [The Experimental Method] to Curious Crow." when quest 95316 is active
  label: hj_95316_turnin
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  turnin 95316

step "ACCEPT [The Western Post] from Curious Crow." when quest 91881 is not completed and quest 91881 is not active and quest 95316 is completed
  label: hj_91881_accept
  optional
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  accept 91881

step "ACCEPT [Branch Out] from Fenwick Togglespring." when quest 92702 is not completed and quest 92702 is not active
  label: hj_92702_accept
  optional
  goto "Mount Hyjal" 25.3 75.9 radius=20 optional
  accept 92702

step "LOOT a Sturdy Tree Branch for [Branch Out]." when quest 92702 is active and item 274617 < 1
  label: hj_92702_obj
  goto "Mount Hyjal" 24.8 77.7 radius=20 optional
  collect 274617 count=1 for=92702

step "TURN IN [Branch Out] to Fenwick Togglespring." when quest 92702 is active
  label: hj_92702_turnin
  goto "Mount Hyjal" 25.3 75.9 radius=20 optional
  turnin 92702

step "ACCEPT [Tree Free] from Fenwick Togglespring." when quest 92702 is completed and quest 92064 is not completed and quest 92064 is not active
  label: hj_92064_accept
  optional
  goto "Mount Hyjal" 25.3 75.9 radius=20 optional
  accept 92064

step "USE: chop the Tree Branch for [Tree Free]." when quest 92064 is active and quest 92064 is not complete
  label: hj_92064_obj
  goto "Mount Hyjal" 25.3 76.3 radius=20 optional
  complete 92064

step "TURN IN [Tree Free] to Fenwick Togglespring." when quest 92064 is active
  label: hj_92064_turnin
  goto "Mount Hyjal" 25.3 75.9 radius=20 optional
  turnin 92064

step "ACCEPT [Supply Drop] from Fenwick Togglespring." when quest 92064 is completed and quest 96559 is not completed and quest 96559 is not active
  label: hj_96559_accept
  optional
  goto "Mount Hyjal" 25.3 75.9 radius=20 optional
  accept 96559

step "TURN IN [Supply Drop] to the Personal Survival Pack." when quest 96559 is active
  label: hj_96559_turnin
  goto "Mount Hyjal" 25.5 74.6 radius=20 optional
  turnin 96559

step "ACCEPT [Contents Under Pressure] from the Personal Survival Pack." when quest 96559 is completed and quest 93383 is not completed and quest 93383 is not active
  label: hj_93383_accept
  optional
  goto "Mount Hyjal" 25.5 74.6 radius=20 optional
  accept 93383

step "WAIT at the Personal Survival Pack, then open it for [Contents Under Pressure]." when quest 93383 is active and quest 93383 is not complete
  label: hj_93383_obj
  goto "Mount Hyjal" 25.5 74.6 radius=20 optional
  complete 93383

step "TURN IN [Contents Under Pressure] to the Personal Survival Pack." when quest 93383 is active
  label: hj_93383_turnin
  goto "Mount Hyjal" 25.5 74.6 radius=20 optional
  turnin 93383

step "Follow the uphill path toward Barkskin Burrow."
  label: hj_burrow_approach_first
  goto "Mount Hyjal" 20.96 69.84 radius=20
  note: Follow the uphill path. Do not approach from the lower road.

step "ACCEPT [Balance Through Strength] from Brerufa." when quest 93952 is not completed and quest 93952 is not active
  label: hj_93952_accept
  optional
  goto "Mount Hyjal" 20.60 71.70 radius=20 optional
  accept 93952

step "KILL 9 Deadwood Den Guardians." when quest 93952 is active and quest 93952 is not complete
  label: hj_93952_obj
  goto "Mount Hyjal" 26.42 74.03 radius=20 optional
  complete 93952

step "TURN IN [Balance Through Strength] to Brerufa." when quest 93952 is active
  label: hj_93952_turnin
  goto "Mount Hyjal" 20.60 71.70 radius=20 optional
  turnin 93952

step "Follow the uphill path toward Barkskin Burrow."
  label: hj_burrow_approach_after_balance
  goto "Mount Hyjal" 20.96 69.84 radius=10
  note: Follow the uphill path. Do not approach from the lower road.

step "GO TO the entrance of Barkskin Burrow."
  label: hj_burrow_entrance_first
  goto "Mount Hyjal" 20.99 73.96 radius=10
  note: Enter the cave and follow the tunnels into the settlement.

step "ACCEPT [Barkbound Blessings] from Suma Mossmane." when quest 93825 is not completed and quest 93825 is not active
  label: hj_93825_accept
  optional
  goto "Mount Hyjal" 20.80 79.80 radius=20 optional
  accept 93825

step "ACCEPT [Burrow Beetles] from Dala Fairmaw." when quest 93834 is not completed and quest 93834 is not active
  label: hj_93834_accept
  optional
  goto "Mount Hyjal" 21.00 78.60 radius=20 optional
  accept 93834

step "ACCEPT [Deal Dread to Deadwood] from Elder Mistpaw." when quest 93826 is not completed and quest 93826 is not active
  label: hj_93826_accept
  optional
  goto "Mount Hyjal" 21.80 79.00 radius=20 optional
  accept 93826

step "ACCEPT [Shatter the Stonewatchers] from Elder Mistpaw." when quest 93832 is not completed and quest 93832 is not active
  label: hj_93832_accept
  optional
  goto "Mount Hyjal" 21.80 79.00 radius=20 optional
  accept 93832

step "ACCEPT [Deeproar Down] from Elder Mistpaw." when quest 95107 is not completed and quest 95107 is not active
  label: hj_95107_accept
  optional
  goto "Mount Hyjal" 21.80 79.00 radius=20 optional
  accept 95107

step "ACCEPT [Wicked Wisdom] from Elder Pinespeaker." when quest 93833 is not completed and quest 93833 is not active
  label: hj_93833_accept
  optional
  goto "Mount Hyjal" 21.80 79.40 radius=20 optional
  accept 93833

step "ACCEPT [Water of Hyjal] from Fennar Mossmane." when quest 93830 is not completed and quest 93830 is not active
  label: hj_93830_accept
  optional
  goto "Mount Hyjal" 20.46 78.22 radius=20 optional
  accept 93830

step "Collect moss and beetle bits for Barkskin Burrow." when (quest 93825 is active and quest 93825 is not complete) or (quest 93834 is active and quest 93834 is not complete)
  label: hj_burrow_collect
  goto "Mount Hyjal" 27.90 74.74 radius=20 optional
  complete 93825 when quest 93825 is active
  > LOOT 12 Moonveil Moss from tree bark.
  complete 93834 when quest 93834 is active
  > KILL Burrow Beetles and LOOT 10 Beetle Bits.
  note: Beetles are inside the burrow near 21.06, 78.63.

step "Collect owl bodies, kill Deadwood furbolgs and fill the waterskin." when (quest 93833 is active and quest 93833 is not complete) or (quest 93826 is active and quest 93826 is not complete) or (quest 93830 is active and quest 93830 is not complete)
  label: hj_burrow_loop
  goto "Mount Hyjal" 31.7 74.7 radius=20 optional
  complete 93833 when quest 93833 is active
  > KILL Hyjal Owls and LOOT 5 owl bodies on the way.
  goto "Mount Hyjal" 30.1 68.9 radius=20 optional
  complete 93826 when quest 93826 is active
  > KILL 8 Deadwood Totemics and 8 Deadwood Fel-Tenders.
  use 263029 when quest 93830 is active and quest 93830 is not complete
  complete 93830 when quest 93830 is active
  > Fill Fennar's waterskin at the pond outside Deadwood Den (follow the quest marker).
  note: Work the outdoor Deadwood grounds before entering the cave.

step "GO TO the entrance of Deadwood Den." when (quest 93952 is completed and quest 91698 is not completed and quest 91696 is not active and quest 91696 is not completed) or (quest 91698 is completed and quest 91696 is not completed and quest 91696 is not active)
  label: hj_barkskin_cave_in
  goto "Mount Hyjal" 23.80 64.00 radius=10
  note: Enter the cave from Malorne's Retreat.

step "Enter Deadwood Den." when (quest 93952 is completed and quest 91698 is not completed and quest 91696 is not active and quest 91696 is not completed) or (quest 91698 is completed and quest 91696 is not completed and quest 91696 is not active)
  label: hj_barkskin_cave_mouth
  goto "Mount Hyjal" 24.00 63.47 radius=10
  note: Follow the tunnel into the cave.

step "Follow the tunnel to the Y-intersection." when (quest 93952 is completed and quest 91698 is not completed and quest 91696 is not active and quest 91696 is not completed) or (quest 91698 is completed and quest 91696 is not completed and quest 91696 is not active)
  label: hj_barkskin_cave_y
  goto "Mount Hyjal" 27.54 61.81 radius=10

step "Follow the tunnel to the bridge." when (quest 93952 is completed and quest 91698 is not completed and quest 91696 is not active and quest 91696 is not completed) or (quest 91698 is completed and quest 91696 is not completed and quest 91696 is not active)
  label: hj_barkskin_cave_bridge01
  goto "Mount Hyjal" 28.86 62.34 radius=10

step "Cross the bridge." when (quest 93952 is completed and quest 91698 is not completed and quest 91696 is not active and quest 91696 is not completed) or (quest 91698 is completed and quest 91696 is not completed and quest 91696 is not active)
  label: hj_barkskin_cave_bridge02
  goto "Mount Hyjal" 30.40 58.43 radius=10

step "Approach the Barkskin Matriarch's cage." when (quest 93952 is completed and quest 91698 is not completed and quest 91696 is not active and quest 91696 is not completed) or (quest 91698 is completed and quest 91696 is not completed and quest 91696 is not active)
  label: hj_barkskin_cave_cage
  goto "Mount Hyjal" 31.40 58.30 radius=10

step "ACCEPT [Barkskin Breakout] from the Barkskin Matriarch." when quest 91698 is not completed and quest 91698 is not active and quest 93952 is completed and level >= 54
  label: hj_91698_accept
  goto "Mount Hyjal" 31.50 58.60 radius=20 optional
  accept 91698
  note: If the matriarch is absent, wait for the previous escort to finish and for her to respawn.

step "Recover the Deadwood Key." when quest 91698 is active and quest 91698 is not complete
  label: hj_91698_obj
  goto "Mount Hyjal" 30.00 58.00 radius=20 optional
  complete 91698
  > KILL the Deadwood Warden and LOOT the key.

step "TURN IN [Barkskin Breakout] to the Barkskin Cage." when quest 91698 is active
  label: hj_91698_turnin
  goto "Mount Hyjal" 31.50 58.60 radius=20 optional
  turnin 91698

step "ACCEPT [Open Season] from the Barkskin Matriarch." when quest 91696 is not completed and quest 91696 is not active and quest 91698 is completed
  label: hj_91696_accept
  goto "Mount Hyjal" 31.50 58.60 radius=20 optional
  accept 91696
  note: Clear nearby hostile furbolgs before accepting the escort.

step "Escort the Barkskin Matriarch out of Deadwood Den." when quest 91696 is active and quest 91696 is not complete
  label: hj_91696_obj
  complete 91696
  note: Follow the matriarch and protect her and her cub. Do not run ahead.

step "Follow the path to the bridge." when zone is "Mount Hyjal" and (subzone is "Deadwood Den" or subzone is "")
  label: hj_barkskin_cave_out_bridge01
  requires: hj_barkskin_cave_in
  goto "Mount Hyjal" 30.40 58.43 radius=10

step "Cross the bridge toward the exit." when zone is "Mount Hyjal" and (subzone is "Deadwood Den" or subzone is "")
  label: hj_barkskin_cave_out_bridge02
  requires: hj_barkskin_cave_in
  goto "Mount Hyjal" 28.86 62.34 radius=10

step "Follow the tunnel to the Y-intersection." when zone is "Mount Hyjal" and (subzone is "Deadwood Den" or subzone is "")
  label: hj_barkskin_cave_out_y
  requires: hj_barkskin_cave_in
  goto "Mount Hyjal" 27.54 61.81 radius=10

step "Follow the tunnel to the cave mouth." when zone is "Mount Hyjal" and (subzone is "Deadwood Den" or subzone is "")
  label: hj_barkskin_cave_out_mouth
  requires: hj_barkskin_cave_in
  goto "Mount Hyjal" 24.00 63.47 radius=10

step "Exit Deadwood Den into Malorne's Retreat." when zone is "Mount Hyjal" and (subzone is "Deadwood Den" or subzone is "")
  label: hj_barkskin_cave_out
  requires: hj_barkskin_cave_in
  goto "Mount Hyjal" 23.80 64.00 radius=10
  enter "Malorne's Retreat" subzone
  note: Follow the tunnel back outside.

step "Exit Deadwood Den into Malorne's Retreat if still inside." when quest 91696 is active and zone is "Mount Hyjal" and (subzone is "Deadwood Den" or subzone is "")
  label: hj_barkskin_cave_exit_recovery
  goto "Mount Hyjal" 23.80 64.00 radius=10
  enter "Malorne's Retreat" subzone
  note: If still underground, follow the bridge and the Y-intersection back to the entrance.

step "GO TO the entrance of Deadwood Den for Chieftain Deeproar." when quest 95107 is active and quest 95107 is not complete
  label: hj_deeproar_in
  goto "Mount Hyjal" 23.80 64.00 radius=10
  note: Enter the cave from Malorne's Retreat.

step "Enter Deadwood Den for Chieftain Deeproar." when quest 95107 is active and quest 95107 is not complete
  label: hj_deeproar_mouth
  goto "Mount Hyjal" 24.00 63.47 radius=10
  note: Follow the tunnels. Do not approach the objective from the surface.

step "KILL Chieftain Deeproar and LOOT his staff." when quest 95107 is active and quest 95107 is not complete
  label: hj_deeproar
  goto "Mount Hyjal" 26.61 59.12 radius=20 optional
  complete 95107 objective=1
  > KILL Chieftain Deeproar.
  complete 95107 objective=2
  > LOOT his staff.
  note: Search the tunnels for the chieftain. The precise interior branch still needs field testing.

step "Follow the tunnels back to the cave mouth." when zone is "Mount Hyjal" and (subzone is "Deadwood Den" or subzone is "")
  label: hj_deeproar_out_mouth
  requires: hj_deeproar_in
  goto "Mount Hyjal" 24.00 63.47 radius=10

step "Exit Deadwood Den into Malorne's Retreat." when zone is "Mount Hyjal" and (subzone is "Deadwood Den" or subzone is "")
  label: hj_deeproar_out
  requires: hj_deeproar_in
  goto "Mount Hyjal" 23.80 64.00 radius=10
  enter "Malorne's Retreat" subzone

step "Exit Deadwood Den if still inside." when quest 95107 is active and quest 95107 is complete and zone is "Mount Hyjal" and (subzone is "Deadwood Den" or subzone is "")
  label: hj_deeproar_exit_recovery
  goto "Mount Hyjal" 23.80 64.00 radius=10
  enter "Malorne's Retreat" subzone
  note: Follow the tunnels back outside.

step "KILL 6 Eternal Sentries." when quest 93832 is active and quest 93832 is not complete
  label: hj_burrow_sentries
  goto "Mount Hyjal" 24.20 53.30 radius=20 optional
  complete 93832

step "Follow the uphill path toward Barkskin Burrow."
  label: hj_burrow_approach_return
  goto "Mount Hyjal" 20.96 69.84 radius=20
  note: Follow the uphill path. Do not approach from the lower road.

step "TURN IN [Open Season] to Brerufa." when quest 91696 is active
  label: hj_91696_turnin
  goto "Mount Hyjal" 20.6 71.7 radius=20 optional
  turnin 91696

step "ACCEPT [Of Friend and Fur] from Brerufa." when quest 92111 is not completed and quest 92111 is not active and quest 93952 is completed
  label: hj_92111_accept
  optional
  goto "Mount Hyjal" 20.60 71.70 radius=20 optional
  accept 92111

step "GO TO the entrance of Barkskin Burrow."
  label: hj_burrow_entrance_return
  goto "Mount Hyjal" 20.99 73.96 radius=10
  note: Enter the cave and follow the tunnels into the settlement.

step "TURN IN [Of Friend and Fur] to Osi Mistpaw." when quest 92111 is active
  label: hj_92111_turnin
  goto "Mount Hyjal" 21.26 80.05 radius=20 optional
  turnin 92111

step "ACCEPT [Sweetpaw Jam] from Osi Mistpaw." when quest 93831 is not completed and quest 93831 is not active and quest 92111 is completed
  label: hj_93831_accept
  optional
  goto "Mount Hyjal" 21.26 80.05 radius=20 optional
  accept 93831

step "TURN IN [Barkbound Blessings] to Suma Mossmane." when quest 93825 is active
  label: hj_93825_turnin
  goto "Mount Hyjal" 20.80 79.80 radius=20 optional
  turnin 93825

step "TURN IN [Burrow Beetles] to Dala Fairmaw." when quest 93834 is active
  label: hj_93834_turnin
  goto "Mount Hyjal" 21.00 78.60 radius=20 optional
  turnin 93834

step "TURN IN [Deal Dread to Deadwood] to Elder Pinespeaker." when quest 93826 is active
  label: hj_93826_turnin
  goto "Mount Hyjal" 21.80 79.40 radius=20 optional
  turnin 93826

step "TURN IN [Wicked Wisdom] to Elder Pinespeaker." when quest 93833 is active
  label: hj_93833_turnin
  goto "Mount Hyjal" 21.80 79.40 radius=20 optional
  turnin 93833

step "TURN IN [Deeproar Down] to Elder Pinespeaker." when quest 95107 is active
  label: hj_95107_turnin
  goto "Mount Hyjal" 21.80 79.40 radius=20 optional
  turnin 95107

step "TURN IN [Water of Hyjal] to Fennar Mossmane." when quest 93830 is active
  label: hj_93830_turnin
  goto "Mount Hyjal" 20.46 78.22 radius=20 optional
  turnin 93830

step "TURN IN [Shatter the Stonewatchers] to Elder Mistpaw." when quest 93832 is active
  label: hj_93832_turnin
  goto "Mount Hyjal" 21.1 79.5 radius=20 optional
  turnin 93832

step "LOOT 30 Bear Berries beside the burrow for [Sweetpaw Jam]." when quest 93831 is active and quest 93831 is not complete
  label: hj_93831_obj
  goto "Mount Hyjal" 23.9 73.3 radius=20 optional
  complete 93831
  note: Berries grow in the shade of the trees just north of the burrow.

step "Follow the uphill path toward Barkskin Burrow." when quest 93831 is active
  label: hj_burrow_approach_jam
  goto "Mount Hyjal" 20.96 69.84 radius=20
  note: Follow the uphill path. Do not approach from the lower road.

step "GO TO the entrance of Barkskin Burrow." when quest 93831 is active
  label: hj_burrow_entrance_jam
  goto "Mount Hyjal" 20.99 73.96 radius=10
  note: Enter the cave and follow the tunnels into the settlement.

step "TURN IN [Sweetpaw Jam] to Osi Mistpaw." when quest 93831 is active
  label: hj_93831_turnin
  goto "Mount Hyjal" 21.26 80.05 radius=20 optional
  turnin 93831

step "ACCEPT [Meet the Elders] from Osi Mistpaw." when quest 91697 is not completed and quest 91697 is not active and quest 93831 is completed
  label: hj_91697_accept
  optional
  goto "Mount Hyjal" 21.26 80.05 radius=20 optional
  accept 91697

step "SPEAK with Elder Pinespeaker." when quest 91697 is active and quest 91697 is not complete
  label: hj_91697_objective1
  goto "Mount Hyjal" 21.80 79.40 radius=20 optional
  complete 91697 objective=1

step "SPEAK with Elder Mistpaw." when quest 91697 is active and quest 91697 is not complete
  label: hj_91697_objective2
  goto "Mount Hyjal" 21.80 79.00 radius=20 optional
  complete 91697 objective=2

step "TURN IN [Meet the Elders] to Elder Mistpaw." when quest 91697 is active
  label: hj_91697_turnin
  goto "Mount Hyjal" 21.80 79.00 radius=20 optional
  turnin 91697

step "ACCEPT [Barkskin Beginnings] from Elder Mistpaw." when quest 94504 is not completed and quest 94504 is not active and quest 92111 is completed
  label: qca_94504_accept
  optional
  goto "Mount Hyjal" 21.80 79.00 radius=20 optional
  accept 94504
  note: Completes once Barkskin Burrow reputation reaches Neutral. If it is already complete, hand it in right away.

step "TURN IN [Barkskin Beginnings] to Elder Mistpaw." when quest 94504 is active and quest 94504 is complete
  label: qca_94504_turnin
  goto "Mount Hyjal" 21.80 79.00 radius=20 optional
  turnin 94504

step "ACCEPT [Burrow Bonding] from Elder Pinespeaker." when quest 96666 is not completed and quest 96666 is not active and quest 94504 is completed
  label: qca_96666_accept
  optional
  goto "Mount Hyjal" 21.80 79.40 radius=20 optional
  accept 96666
  note: Completes when Barkskin Burrow reaches Friendly. Every burrow quest so far has added reputation, so it is often ready now.

step "TURN IN [Burrow Bonding] to Elder Pinespeaker." when quest 96666 is active and quest 96666 is complete
  label: qca_96666_turnin
  goto "Mount Hyjal" 21.80 79.40 radius=20 optional
  turnin 96666

step "ACCEPT [Windswept Wards] from Thobon Sapclaw." when quest 93827 is not completed and quest 93827 is not active
  label: qca_93827_accept
  optional
  goto "Mount Hyjal" 18.50 78.60 radius=20 optional
  accept 93827
  note: Carry this quest to the Wormwing harpy nests near the Shrine of Aviana. You hand it in on the last visit to the burrow.

step "ACCEPT [Eyes of the Watchers] from Eluneth." when quest 90865 is not completed and quest 90865 is not active
  label: hj_90865_accept
  optional
  goto "Mount Hyjal" 18.80 61.80 radius=20 optional
  accept 90865

step "ACCEPT [Anywhere But Here] from Veteran of the Third War." when quest 92100 is not completed and quest 92100 is not active
  label: hj_92100_accept
  optional
  goto "Mount Hyjal" 18.68 60.05 radius=20 optional
  accept 92100

step "Follow the road to the western outpost."
  label: hj_arrive
  goto "Mount Hyjal" 15.70 54.70 radius=20

step "TURN IN [The Western Post] to Sefira Everbright." when quest 91881 is active
  label: hj_91881_turnin
  goto "Mount Hyjal" 15.70 54.70 radius=20 optional
  turnin 91881

step "ACCEPT [Blight No More] from Sefira Everbright." when quest 92449 is not completed and quest 92449 is not active
  label: hj_92449_accept
  optional
  goto "Mount Hyjal" 15.7 54.7 radius=20 optional
  accept 92449

step "ACCEPT [Final Death] from Sefira Everbright." when level >= 57 and quest 92591 is not completed and quest 92591 is not active
  label: hj_92591_accept
  goto "Mount Hyjal" 15.7 54.7 radius=20 optional
  accept 92591

step "ACCEPT [More Work?] from Sefira Everbright." when quest 92449 is completed and quest 90750 is not completed and quest 90750 is not active
  label: hj_90750_accept
  optional
  goto "Mount Hyjal" 15.7 54.7 radius=20 optional
  accept 90750

step "TURN IN [More Work?] to Daythor Brellan." when quest 90750 is active
  label: hj_90750_turnin
  goto "Mount Hyjal" 15.6 52.1 radius=20 optional
  turnin 90750

step "ACCEPT [More of the Same] from Daythor Brellan." when quest 90750 is completed and quest 95218 is not completed and quest 95218 is not active
  label: hj_95218_accept
  optional
  goto "Mount Hyjal" 15.6 52.1 radius=20 optional
  accept 95218

step "TURN IN [More of the Same] to Sefira Everbright." when quest 95218 is active
  label: hj_95218_turnin
  goto "Mount Hyjal" 15.7 54.7 radius=20 optional
  turnin 95218

step "ACCEPT [Belle's Ring] from Sefira Everbright." when quest 95218 is completed and quest 94832 is not completed and quest 94832 is not active
  label: hj_94832_accept
  optional
  goto "Mount Hyjal" 15.7 54.7 radius=20 optional
  accept 94832

step "TURN IN [Belle's Ring] to Daythor Brellan." when quest 94832 is active
  label: hj_94832_turnin
  goto "Mount Hyjal" 15.6 52.1 radius=20 optional
  turnin 94832

step "ACCEPT [Belle's Ring] from Daythor Brellan." when quest 94832 is completed and quest 96077 is not completed and quest 96077 is not active
  label: hj_96077_accept
  optional
  goto "Mount Hyjal" 15.6 52.1 radius=20 optional
  note: Carry to Michelle Belle at the Lion's Pride Inn, Goldshire. It is turned in at the end of this chapter, on the way to Ironforge for Chapter 37.
  accept 96077

step "TURN IN [Anywhere But Here] to Embroidered Scabbard." when quest 92100 is active
  label: hj_92100_turnin
  goto "Mount Hyjal" 8.91 45.88 radius=20 optional
  turnin 92100

step "Leave Elderwild through the southern gate."
  label: hj_elderwild_exit
  goto "Mount Hyjal" 15.70 58.10 radius=10
  note: Follow the path through the wooden gate.

step "ACCEPT [Disturbed Grave] from Unmarked Grave." when quest 90702 is not completed and quest 90702 is not active
  label: hj_90702_accept
  optional
  goto "Mount Hyjal" 22.50 48.60 radius=10 optional
  accept 90702

step "Follow the path to the base of the hill."
  label: hj_marrosis_approach
  goto "Mount Hyjal" 26.84 54.63 radius=10
  note: Follow the path uphill toward Marrosis.

step "ACCEPT [Stolen Life] from Marrosis." when quest 92317 is not completed and quest 92317 is not active and quest 96939 is completed
  label: hj_92317_accept
  optional
  goto "Mount Hyjal" 27.10 50.10 radius=20 optional
  accept 92317

step "Western ruins: kill and loot everything for the outpost and Marrosis." when (quest 92449 is active and quest 92449 is not complete) or (quest 90865 is active and quest 90865 is not complete) or (quest 90702 is active and quest 90702 is not complete) or (quest 92317 is active and quest 92317 is not complete) or (quest 92591 is active and item 268573 < 1)
  label: hj_western_undead
  goto "Mount Hyjal" 26.84 54.63 radius=10
  goto "Mount Hyjal" 23.60 52.90 radius=20 optional
  complete 92449 when quest 92449 is active
  > KILL 3 Forgotten Soldiers and 12 Fleshflay Raveners.
  complete 90865 when quest 90865 is active
  > KILL Eternal Sentries and LOOT 8 Watcher's Eyes.
  goto "Mount Hyjal" 23.90 55.20 radius=35 optional when quest 90702 is active
  complete 90702 when quest 90702 is active
  > KILL Fleshflay Raveners and LOOT the Ring of the Fallen Soldier.
  note: Hunt inside the western ruins in a rough circle around this point. Confirmed spawn at 23.59, 56.60. Check the nearby ruins and slopes while waiting for respawns.
  goto "Mount Hyjal" 21.1 47.4 radius=20 optional
  goto "Mount Hyjal" 22.6 47.5 radius=20 optional
  goto "Mount Hyjal" 22.8 56.7 radius=20 optional
  collect 268573 count=1 for=92591 when quest 92591 is active
  > USE the Survivor's Torch on Bone Piles and LOOT the Reanimator's Amulet.
  goto "Mount Hyjal" 20.55 58.89 radius=20 optional
  complete 92317 when quest 92317 is active
  > KILL Forgotten Soldiers and LOOT a Drop of Stolen Life.
  note: One pass through the ruins, then hand in at the outpost.
  
step "TURN IN [Eyes of the Watchers] to Eluneth." when quest 90865 is active
  label: hjh_90865_turnin
  goto "Mount Hyjal" 18.80 61.80 radius=10
  turnin 90865
  note: Speak to Eluneth before continuing to the western outpost.

step "TURN IN [Final Death] to Sefira Everbright." when quest 92591 is active
  label: hj_92591_turnin
  goto "Mount Hyjal" 15.7 54.7 radius=20 optional
  turnin 92591

step "TURN IN [Disturbed Grave] to Sefira Everbright." when quest 90702 is active
  label: hj_90702_turnin
  goto "Mount Hyjal" 15.70 54.70 radius=20 optional
  turnin 90702

step "TURN IN [Blight No More] to Sefira Everbright." when quest 92449 is active
  label: hj_92449_turnin
  goto "Mount Hyjal" 15.70 54.70 radius=20 optional
  turnin 92449

step "ACCEPT [To the Summit of Eternity] from Sefira Everbright." when quest 92449 is completed and quest 92591 is completed and quest 91688 is not completed and quest 91688 is not active
  label: hj_91688_accept
  optional
  goto "Mount Hyjal" 15.7 54.7 radius=20 optional
  note: Carry to Thisalee Crow at the Summit of Eternity; it is turned in at the end of this chapter.
  accept 91688

step "ACCEPT [Kits and Cats] from Shalla'kal." when quest 93615 is not completed and quest 93615 is not active
  label: hj_93615_accept
  optional
  goto "Mount Hyjal" 31.50 49.59 radius=20 optional
  accept 93615

step "Find and speak to Solstice." when quest 93615 is active and quest 93615 is not complete
  label: hj_93615_objective1
  goto "Mount Hyjal" 38.50 47.30 radius=10 optional
  complete 93615 objective=1
  note: Look for the stealthed kitten on the rock at the bottom of the waterfall.

step "Find and speak to Whisperfur." when quest 93615 is active and quest 93615 is not complete
  label: hj_93615_objective2
  goto "Mount Hyjal" 27.10 62.00 radius=10 optional
  complete 93615 objective=2
  note: Look on top of the broken wall beside the tallest pillar.

step "Find and speak to Brie." when quest 93615 is active and quest 93615 is not complete
  label: hj_93615_objective3
  goto "Mount Hyjal" 41.70 36.60 radius=20 optional
  complete 93615 objective=3
  note: Look for the kitten chasing butterflies.

step "TURN IN [Kits and Cats] to Shalla'kal." when quest 93615 is active
  label: hj_93615_turnin
  goto "Mount Hyjal" 31.50 49.59 radius=20 optional
  turnin 93615

step "ACCEPT [Sacred Refreshment] from Galvinquam Leafsyre." when quest 96979 is not completed and quest 96979 is not active
  label: hj_96979_accept
  optional
  goto "Mount Hyjal" 32.70 53.84 radius=20 optional
  accept 96979

step "Refill the drinking gourd at the waterfall ahead." when quest 96979 is active and quest 96979 is not complete
  label: hj_96979_obj
  goto "Mount Hyjal" 41.60 45.40 radius=10 optional
  use 275991
  complete 96979
  note: Use the gourd at the beginning of the wooden bridge or on the rocks behind it. Do not jump down to the bottom of the waterfall. There may be no visible casting animation.

step "TURN IN [Sacred Refreshment] to Galvinquam Leafsyre." when quest 96979 is active
  label: hj_96979_turnin
  goto "Mount Hyjal" 32.70 53.84 radius=20 optional
  turnin 96979

step "ACCEPT [Trail Assist] from Galvinquam Leafsyre." when quest 96991 is not completed and quest 96991 is not active and quest 96979 is completed
  label: hj_96991_accept
  optional
  goto "Mount Hyjal" 32.70 53.84 radius=20 optional
  accept 96991

step "ACCEPT [Past Wing and Claw] from Lisbael Highfeather." when quest 96145 is not completed and quest 96145 is not active
  label: hj_96145_accept
  optional
  goto "Mount Hyjal" 42.25 51.82 radius=20 optional
  accept 96145

step "ACCEPT [Fetid Corruption] from Corrupted Growth." when quest 96296 is not completed and quest 96296 is not active
  label: hj_96296_accept
  optional
  goto "Mount Hyjal" 48.40 55.90 radius=20 optional
  accept 96296

step "Remove 6 Corrupted Knots from nearby trees." when quest 96296 is active and quest 96296 is not complete
  label: hj_96296_obj
  goto "Mount Hyjal" 48.60 56.00 radius=20 optional
  complete 96296

step "TURN IN [Taking to New Heights] to Skylord Omnuron." when quest 92171 is active
  label: hj_92171_turnin
  goto "Mount Hyjal" 54.1 63.9 radius=20 optional
  turnin 92171

step "ACCEPT [Spear of the Skylord] from Skylord Omnuron." when quest 91883 is not completed and quest 91883 is not active
  label: hj_91883_accept
  optional
  goto "Mount Hyjal" 54.30 63.80 radius=20 optional
  accept 91883

step "ACCEPT [A Bit of the Sky] from Skylord Omnuron." when quest 92500 is not completed and quest 92500 is not active and quest 92171 is completed
  label: hj_92500_accept
  optional
  goto "Mount Hyjal" 54.30 63.80 radius=20 optional
  accept 92500

step "TURN IN [Past Wing and Claw] to Phoebe Highfeather." when quest 96145 is active
  label: hj_96145_turnin
  goto "Mount Hyjal" 54.30 63.80 radius=20 optional
  turnin 96145

step "TURN IN [Fetid Corruption] to Phoebe Highfeather." when quest 96296 is active
  label: hj_96296_turnin
  goto "Mount Hyjal" 54.30 63.80 radius=20 optional
  turnin 96296

step "Work through the Wormwing harpy nests." when (quest 93827 is active and quest 93827 is not complete) or (quest 91883 is active and quest 91883 is not complete) or (quest 92500 is active and quest 92500 is not complete)
  label: hj_harpy_objectives
  complete 93827 when quest 93827 is active and quest 93827 is not complete
  > Loot 16 Enchanted Harpy Amulets from Wormwing harpies.
  goto "Mount Hyjal" 52.61 57.06 radius=20 optional
  complete 91883 when quest 91883 is active
  > Find and KILL Zarrat Wormwing and recover Omnuron's Spear.
  goto "Mount Hyjal" 47.80 59.50 radius=20 optional when quest 92500 is active
  complete 92500 when quest 92500 is active
  > LOOT the Jewel of the Horizon from the nests.
  note: Zarrat is stealthy. Search the harpy grounds around the Shrine of Aviana.

step "TURN IN [Spear of the Skylord] to Skylord Omnuron." when quest 91883 is active
  label: hj_91883_turnin
  goto "Mount Hyjal" 54.30 63.80 radius=20 optional
  turnin 91883

step "ACCEPT [Stemming the Demon Tide] from Witherbeard." when quest 95793 is not completed and quest 95793 is not active
  label: hj_95793_accept
  optional
  goto "Mount Hyjal" 43.70 32.30 radius=20 optional
  accept 95793

step "ACCEPT [Siphoned Ephemeral Essence] from Elaena Moonwhisper." when quest 92960 is not completed and quest 92960 is not active
  label: hj_92960_accept
  optional
  goto "Mount Hyjal" 43.70 32.30 radius=20 optional
  accept 92960

step "ACCEPT [Blademaster's Bonfires] from Yashiro." when quest 96959 is not completed and quest 96959 is not active
  label: hj_96959_accept
  optional
  goto "Mount Hyjal" 49.30 32.70 radius=20 optional
  accept 96959

step "ACCEPT [To Outfox a Demon] from Renalard." when quest 96971 is not completed and quest 96971 is not active
  label: hj_96971_accept
  optional
  goto "Mount Hyjal" 60.00 49.00 radius=20 optional
  accept 96971

step "ACCEPT [Ashes of the Legion Ascent] from Renalard." when quest 92335 is not completed and quest 92335 is not active and quest 96964 is completed
  label: hj_92335_accept
  optional
  goto "Mount Hyjal" 60.00 49.00 radius=20 optional
  accept 92335

step "Fight demons and gather supplies in Dae'gun." when (quest 95793 is active and quest 95793 is not complete) or (quest 92960 is active and quest 92960 is not complete) or (quest 96971 is active and quest 96971 is not complete) or (quest 92335 is active and quest 92335 is not complete) or (quest 96959 is active and quest 96959 is not complete)
  label: hj_daegun_objectives
  goto "Mount Hyjal" 48.63 32.81 radius=20 optional
  goto "Mount Hyjal" 50.90 36.40 radius=20 optional when quest 95793 is active
  complete 95793 when quest 95793 is active
  > KILL 12 Felguard Sentinels.
  goto "Mount Hyjal" 57.20 36.20 radius=20 optional when quest 92960 is active
  complete 92960 when quest 92960 is active
  > KILL Defiling Hounds and LOOT 6 Ephemeral Essences.
  use 275957 when quest 96971 is active and quest 96971 is not complete
  complete 96971 when quest 96971 is active
  > LOOT 8 Abandoned Supplies; use Renalard's tuft of fur to distract demons.
  goto "Mount Hyjal" 49.50 34.20 radius=10 optional when quest 92335 is active
  complete 92335 when quest 92335 is active
  > LOOT Azgalor's Remains to recover a pinch of Azgalor's Ashes.
  goto "Mount Hyjal" 49.20 35.36 radius=10 optional when quest 96959 is active
  complete 96959 objective=1 when quest 96959 is active
  > LIGHT the South Bonfire.
  goto "Mount Hyjal" 54.78 39.20 radius=10 optional when quest 96959 is active
  complete 96959 objective=2 when quest 96959 is active
  > LIGHT the Southeast Bonfire.
  note: Complete all objectives while exploring Dae'gun. Avoid elite demons.

step "TURN IN [Blademaster's Bonfires] to Yashiro." when quest 96959 is active
  label: hj_96959_turnin
  goto "Mount Hyjal" 49.30 32.70 radius=20 optional
  turnin 96959

step "SKIP [Yashiro's Windwalk] from Yashiro." when quest 96959 is completed and quest 96983 is not completed
  label: hj_96983_skip
  optional
  note: Elite escort excluded from the solo route.

step "TURN IN [Stemming the Demon Tide] to Witherbeard." when quest 95793 is active
  label: hj_95793_turnin
  goto "Mount Hyjal" 43.70 32.30 radius=20 optional
  turnin 95793

step "TURN IN [Siphoned Ephemeral Essence] to Elaena Moonwhisper." when quest 92960 is active
  label: hj_92960_turnin
  goto "Mount Hyjal" 43.70 32.30 radius=20 optional
  turnin 92960

step "TURN IN [To Outfox a Demon] to Renalard." when quest 96971 is active
  label: hj_96971_turnin
  goto "Mount Hyjal" 60.00 49.00 radius=20 optional
  turnin 96971

step "Follow the road toward the Summit of Eternity."
  label: hj_fly_summit
  goto "Mount Hyjal" 68.60 44.10 radius=20
  note: Follow the road uphill; do not cut across mountain cliffs.

step "TAKE FP Summit of Eternity."
  label: hj_fp_summit
  goto "Mount Hyjal" 68.60 44.10 radius=20 optional
  taxi "Summit of Eternity"

step "TURN IN [Trail Assist] to Marn Euhorn." when quest 96991 is active
  label: hj_96991_turnin
  goto "Mount Hyjal" 68.40 46.70 radius=10
  turnin 96991

step "ACCEPT [Cleansing Winds] from Marn Euhorn." when quest 92017 is not completed and quest 92017 is not active
  label: hj_92017_accept
  optional
  goto "Mount Hyjal" 68.40 46.70 radius=20 optional
  accept 92017

step "ACCEPT [Twisted Tools] from Toron Rockhoof." when quest 92533 is not completed and quest 92533 is not active
  label: hj_92533_accept
  optional
  goto "Mount Hyjal" 68.94 46.76 radius=20 optional
  accept 92533

step "TURN IN [To the Summit of Eternity] to Thisalee Crow." when quest 91688 is active
  label: hj_91688_turnin
  goto "Mount Hyjal" 69.0 50.0 radius=20 optional
  turnin 91688

step "TURN IN [Hol'anyee's Big Book of Big Lizards] to Tiala Whitemane." when game is forever and quest 92020 is active and quest 92020 is complete
  label: qc_return_92020
  goto "Mount Hyjal" 68.8 50.6 radius=20 optional
  turnin 92020

step "ACCEPT [Summit Sentries] from Tiala Whitemane." when quest 93127 is not completed and quest 93127 is not active
  label: hj_93127_accept
  optional
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  accept 93127

step "ACCEPT [A Thorn in the Paw] from Tiala Whitemane." when quest 93407 is not completed and quest 93407 is not active and level >= 57
  label: hj_93407_accept
  optional
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  accept 93407

step "ACCEPT [Mending Communications] from Sebelia." when quest 93197 is not completed and quest 93197 is not active and level >= 56
  label: hj_93197_accept
  optional
  goto "Mount Hyjal" 70.73 51.01 radius=20 optional
  accept 93197

step "Summit: kill and loot everything for the Summit quests." when (quest 92017 is active and quest 92017 is not complete) or (quest 92533 is active and quest 92533 is not complete) or (quest 93407 is active and quest 93407 is not complete) or (quest 93759 is active and quest 93759 is not complete)
  label: hj_summit_collect
  goto "Mount Hyjal" 76.00 40.00 radius=20 optional
  goto "Mount Hyjal" 74.60 44.00 radius=20 optional when quest 92017 is active
  complete 92017 objective=1 when quest 92017 is active
  > LOOT 5 Grand Hippogryph Feathers.
  goto "Mount Hyjal" 78.30 36.70 radius=20 optional when quest 92017 is active
  complete 92017 objective=2 when quest 92017 is active
  > LOOT 3 Oily Chimaera Hair.
  complete 92533 objective=1 when quest 92533 is active
  > KILL Blackthorne Cultists and LOOT a Wicked Ritualist's Kris.
  complete 92533 objective=2 when quest 92533 is active
  > KILL Blackthorne Cultists and LOOT a Recoiling Gnarlybark Staff.
  complete 93407 when quest 93407 is active
  > LOOT 18 Thorn Seeds in the summit forests.
  goto "Mount Hyjal" 80.00 35.00 radius=20 optional
  complete 93759 objective=1 when quest 93759 is active
  > KILL Hyjal Stags and LOOT 2 Hyjal Venison Cuts.
  complete 93759 objective=2 when quest 93759 is active
  > LOOT 6 Scarlet Dart Tubers.
  note: One pass over the summit, then hand in at the Summit. [The Bounty of Nature] is handed in to Ketharas at the end of the chapter.

step "Empower the Northern Sentinel Stone." when quest 93127 is active and quest 93127 is not complete
  label: hj_93127_objective1
  goto "Mount Hyjal" 82.80 25.84 radius=20 optional
  complete 93127 objective=1

step "Empower the Western Sentinel Stone." when quest 93127 is active and quest 93127 is not complete
  label: hj_93127_objective2
  goto "Mount Hyjal" 68.44 26.65 radius=20 optional
  complete 93127 objective=2

step "Empower the Southern Sentinel Stone." when quest 93127 is active and quest 93127 is not complete
  label: hj_93127_objective3
  goto "Mount Hyjal" 84.69 35.66 radius=20 optional
  complete 93127 objective=3

step "TURN IN [Cleansing Winds] to Marn Euhorn." when quest 92017 is active
  label: hj_92017_turnin
  goto "Mount Hyjal" 68.40 46.70 radius=20 optional
  turnin 92017

step "ACCEPT [Arch Absolution] from Marn Euhorn." when quest 96302 is not completed and quest 96302 is not active and quest 92017 is completed
  label: hj_96302_accept
  optional
  goto "Mount Hyjal" 68.40 46.70 radius=20 optional
  accept 96302

step "Use the incense before Archimonde's remains." when quest 96302 is active and quest 96302 is not complete
  label: hj_96302_obj
  goto "Mount Hyjal" 70.60 40.70 radius=10 optional
  use 273801
  complete 96302
  note: Follow the quest marker to the remains.

step "TURN IN [Arch Absolution] to Marn Euhorn." when quest 96302 is active
  label: hj_96302_turnin
  goto "Mount Hyjal" 68.40 46.70 radius=20 optional
  turnin 96302

step "TURN IN [Twisted Tools] to Toron Rockhoof." when quest 92533 is active
  label: hj_92533_turnin
  goto "Mount Hyjal" 68.94 46.76 radius=20 optional
  turnin 92533

step "TURN IN [Summit Sentries] to Tiala Whitemane." when quest 93127 is active
  label: hj_93127_turnin
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  turnin 93127

step "TURN IN [A Thorn in the Paw] to Tiala Whitemane." when quest 93407 is active
  label: hj_93407_turnin
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  turnin 93407

step "ACCEPT [A Thorny Solution] from Tiala Whitemane." when quest 93547 is not completed and quest 93547 is not active and quest 93407 is completed and level >= 57
  label: hj_93547_accept
  optional
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  accept 93547

step "Plant thorn seeds near the inn." when quest 93547 is active and quest 93547 is not complete
  label: hj_93547_objective1
  goto "Mount Hyjal" 70.93 48.31 radius=20 optional
  use 259268
  complete 93547 objective=1

step "Plant thorn seeds near the storage tower." when quest 93547 is active and quest 93547 is not complete
  label: hj_93547_objective2
  goto "Mount Hyjal" 69.34 45.27 radius=20 optional
  use 259268
  complete 93547 objective=2

step "Plant thorn seeds near the trees." when quest 93547 is active and quest 93547 is not complete
  label: hj_93547_objective3
  goto "Mount Hyjal" 69.93 48.01 radius=20 optional
  use 259268
  complete 93547 objective=3

step "TURN IN [A Thorny Solution] to Tiala Whitemane." when quest 93547 is active
  label: hj_93547_turnin
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  turnin 93547

step "USE Ve'han's Research Notes to accept [Challenger of the Gods]." when item 270301 >= 1 and quest 93521 is not active and quest 93521 is not completed
  label: hj_93521_accept
  use 270301
  accept 93521

step "TURN IN [Challenger of the Gods] to Tiala Whitemane." when quest 93521 is active
  label: hj_93521_turnin
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  turnin 93521

step "GO TO Fayran Elthas, the flight master."
  label: hj_final_fp_approach
  goto "Mount Hyjal" 68.70 44.00 radius=10

step "FLY to Tainted Foothills."
  label: hj_final_fly
  fly "Tainted Foothills"

step "Arrive at Tainted Foothills."
  label: hj_final_fp_arrival
  goto "Mount Hyjal" 54.95 82.78 radius=20

step "Follow the brick road south to the T-intersection."
  label: hj_final_road01
  goto "Mount Hyjal" 54.92 87.06 radius=20
  note: As you pass Thylaen, SKIP [Celastrus the Bitter]. Elite quest.

step "Turn east at the T-intersection and follow the road to Ketharas."
  label: hj_final_ketharas
  goto "Mount Hyjal" 73.30 81.90 radius=20
  note: Follow the road east toward the hermit.

step "TURN IN [Stolen Life] to Ketharas." when quest 92317 is active
  label: hj_92317_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 92317

step "TURN IN [Ashes of the Legion Ascent] to Ketharas." when quest 92335 is active
  label: hj_92335_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 92335

step "TURN IN [A Bit of the Sky] to Ketharas." when quest 92500 is active
  label: hj_92500_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 92500

step "TURN IN [An Oldstone But An Old Friend] to Ketharas." when quest 96131 is active
  label: hj_96131_turnin
  goto "Mount Hyjal" 73.3 81.9 radius=20 optional
  turnin 96131

step "ACCEPT [Aid from Moonglade] from Ketharas." when quest 96131 is completed and quest 92612 is not active and quest 92612 is not completed
  label: hj_92612_accept
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  accept 92612

step "TURN IN [The Bounty of Nature] to Ketharas." when quest 93759 is active
  label: hj_93759_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 93759

step "ACCEPT [Rites of Respect] from Ketharas." when quest 95611 is not completed and quest 95611 is not active and quest 93759 is completed
  label: hj_95611_accept
  optional
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  accept 95611

step "USE the bundle of remains at the shrine west of Ketharas." when quest 95611 is active and quest 95611 is not complete
  label: hj_95611_obj
  goto "Mount Hyjal" 66.60 84.10 radius=10 optional
  use 269998
  complete 95611
  note: Look for two standing stones west of the hermit.

step "TURN IN [Rites of Respect] to Ketharas." when quest 95611 is active
  label: hj_95611_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 95611

step "HEARTH to Everlook if available." when zone is "Mount Hyjal"
  label: hj_hearth_everlook_early
  optional
  hearth
  enter "Winterspring"
  note: Use your hearthstone if ready and bound to Everlook. Otherwise click Next and ride to Bluebell.

step "Follow the road west to the T-intersection." when zone is "Mount Hyjal"
  label: hj_everlook_road01
  goto "Mount Hyjal" 54.92 87.06 radius=20

step "GO TO Bluebell at Tainted Foothills." when zone is "Mount Hyjal"
  label: hj_everlook_fp_approach
  goto "Mount Hyjal" 54.95 82.78 radius=20

step "FLY Tainted Foothills to Everlook." when zone is "Mount Hyjal"
  label: hj_fly_out
  fly "Everlook"

step "Arrive at Everlook."
  label: hj_everlook_arrival
  requires: hj_fly_out
  goto "Winterspring" 62.30 36.60 radius=20

step "TURN IN [Premiere Parts] to Nami." when quest 92008 is active
  label: hj_92008_turnin
  goto "Winterspring" 61.30 37.00 radius=20 optional
  turnin 92008
  note: If traveling to Moonglade, accept [Crate Expectations] on your return to Everlook. The crate has a time limit.

step "TURN IN [Mending Communications] to Innkeeper Vizzie." when quest 93197 is active
  label: hj_93197_turnin
  goto "Winterspring" 61.30 38.80 radius=20 optional
  turnin 93197
  note: Find Innkeeper Vizzie in Everlook.

step "ACCEPT [Unfrozen Deliveries] from Innkeeper Vizzie." when quest 93406 is not completed and quest 93406 is not active and quest 93197 is completed
  label: hj_93406_accept
  optional
  goto "Winterspring" 61.30 38.80 radius=20 optional
  accept 93406

step "KILL Ice Thistle Yetis and LOOT 4 pieces of Missing Mail." when quest 93406 is active and quest 93406 is not complete
  label: hj_93406_obj
  goto "Winterspring" 64.00 39.80 radius=20 optional
  complete 93406
  note: Search the Ice Thistle Hills east and southeast of Everlook.

step "TURN IN [Unfrozen Deliveries] to Innkeeper Vizzie." when quest 93406 is active
  label: hj_93406_turnin
  goto "Winterspring" 61.30 38.80 radius=20 optional
  turnin 93406

step "ACCEPT [Top of the Post] from Innkeeper Vizzie." when quest 93269 is not completed and quest 93269 is not active and quest 93406 is completed
  label: hj_93269_accept
  goto "Winterspring" 61.30 38.80 radius=20 optional
  accept 93269

step "GO TO Maethrya, the Everlook flight master." when (quest 92612 is active or quest 96209 is active or quest 95006 is active or (quest 92612 is completed and quest 93773 is not completed and quest 93773 is not active)) and zone is "Winterspring"
  label: hj_moon_depart
  goto "Winterspring" 62.30 36.60 radius=20

step "FLY Everlook to Moonglade." when (quest 92612 is active or quest 96209 is active or quest 95006 is active or (quest 92612 is completed and quest 93773 is not completed and quest 93773 is not active)) and zone is "Winterspring"
  label: hj_moon_fly
  fly "Moonglade" when taxi "Moonglade" is known
  enter "Moonglade"
  note: Open the flight map and fly if available. Otherwise follow the road west to Timbermaw Hold and take the tunnel north to Moonglade.

step "Arrive at the Alliance flight master in Moonglade." when (quest 92612 is active or quest 96209 is active or quest 95006 is active or (quest 92612 is completed and quest 93773 is not completed and quest 93773 is not active)) and zone is not "Mount Hyjal"
  label: hj_moon_arrive
  goto "Moonglade" 48.10 67.30 radius=20
  note: Wait until you land before continuing.

step "TAKE FP Moonglade from Sindrayl." when (quest 92612 is active or quest 96209 is active or quest 95006 is active or (quest 92612 is completed and quest 93773 is not completed and quest 93773 is not active)) and taxi "Moonglade" is not known
  label: hj_moon_fp
  goto "Moonglade" 48.10 67.30 radius=20 optional
  taxi "Moonglade"

step "GO TO the bridge in Nighthaven." when quest 92612 is active
  label: hj_moon_aid_in_bridge
  goto "Moonglade" 50.52 33.45 radius=20
  note: Follow the road to the bridge.

step "Follow the road to Dendrite's building." when quest 92612 is active
  label: hj_moon_aid_in_building
  goto "Moonglade" 54.34 31.10 radius=20
  note: Follow the road toward Dendrite's building.

step "TURN IN [Aid from Moonglade] to Dendrite Starblaze." when quest 92612 is active
  label: hj_92612_turnin
  goto "Moonglade" 56.20 30.60 radius=20 optional
  turnin 92612
  note: Follow the road around Lake Elune'ara to Nighthaven.

step "ACCEPT [The Ancient, Orokai] from Dendrite Starblaze." when quest 96209 is not completed and quest 96209 is not active and quest 92612 is completed
  label: hj_96209_accept
  goto "Moonglade" 56.20 30.60 radius=20 optional
  accept 96209

step "Leave Dendrite's building and follow the road." when quest 96209 is active
  label: hj_moon_orokai_out_building
  goto "Moonglade" 54.34 31.10 radius=20
  note: Exit the building and follow the road.

step "Return to the bridge in Nighthaven." when quest 96209 is active
  label: hj_moon_orokai_out_bridge
  goto "Moonglade" 50.52 33.45 radius=20
  note: Follow the road to the bridge.

step "TURN IN [The Ancient, Orokai] to Orokai." when quest 96209 is active
  label: hj_96209_turnin
  goto "Moonglade" 41.45 43.63 radius=20 optional
  turnin 96209
  note: Follow the lakeside road southwest from Nighthaven.

step "ACCEPT [Stolen Power] from Orokai." when quest 95006 is not completed and quest 95006 is not active and quest 96209 is completed
  label: hj_95006_accept
  goto "Moonglade" 41.45 43.63 radius=20 optional
  accept 95006

step "SPEAK to Orokai again and watch the vision." when quest 95006 is active and quest 95006 is not complete
  label: hj_95006_obj
  goto "Moonglade" 41.45 43.63 radius=20 optional
  complete 95006
  > Observe the events until the quest completes.

step "GO TO the bridge in Nighthaven." when quest 95006 is active
  label: hj_moon_power_in_bridge
  goto "Moonglade" 50.52 33.45 radius=20
  note: Follow the road to the bridge.

step "Follow the road to Dendrite's building." when quest 95006 is active
  label: hj_moon_power_in_building
  goto "Moonglade" 54.34 31.10 radius=20
  note: Follow the road toward Dendrite's building.

step "TURN IN [Stolen Power] to Dendrite Starblaze." when quest 95006 is active
  label: hj_95006_turnin
  goto "Moonglade" 56.20 30.60 radius=20 optional
  turnin 95006

step "ACCEPT [The Pact] from Dendrite Starblaze." when quest 93773 is not completed and quest 93773 is not active and quest 95006 is completed
  label: hj_93773_accept
  goto "Moonglade" 56.20 30.60 radius=20 optional
  accept 93773

step "HEARTH to Everlook if available." when zone is "Moonglade" and quest 93773 is active
  label: hj_hearth_everlook_moon
  optional
  hearth
  enter "Winterspring"
  note: Use your hearthstone if ready and bound to Everlook. Otherwise click Next and follow the road to Sindrayl.

step "Leave Dendrite's building and follow the road." when quest 93773 is active and zone is "Moonglade"
  label: hj_moon_fp_out_building
  goto "Moonglade" 54.34 31.10 radius=20
  note: Exit the building and follow the road.

step "Return to the bridge in Nighthaven." when quest 93773 is active and zone is "Moonglade"
  label: hj_moon_fp_out_bridge
  goto "Moonglade" 50.52 33.45 radius=20
  note: Follow the road to the bridge.

step "Return to Sindrayl on the south side of the lake." when zone is "Moonglade"
  label: hj_moon_return_fp
  goto "Moonglade" 48.10 67.30 radius=20
  note: Follow the road around the lake. Do not cross the water.

step "FLY Moonglade to Everlook." when zone is "Moonglade"
  label: hj_moon_return_fly
  goto "Moonglade" 48.10 67.30 radius=20 optional
  fly "Everlook"
  note: Follow the road around the lake to Sindrayl. Do not cross the water.

step "Arrive at Everlook." when zone in (Moonglade, Winterspring)
  label: hj_moon_return_arrival
  requires: hj_moon_return_fly
  goto "Winterspring" 62.30 36.60 radius=20

step "ACCEPT [Crate Expectations] from Nami." when quest 92009 is not completed and quest 92009 is not active and quest 92008 is completed
  label: hj_92009_accept
  goto "Winterspring" 61.30 37.00 radius=20 optional
  accept 92009
  note: The crate is timed. Fly back to Hyjal and deliver it promptly; avoid fast mounted travel.

step "GO TO Maethrya." when (quest 93773 is active or quest 92009 is active or quest 93269 is active) and zone is "Winterspring"
  label: hj_return_hyjal_fp
  goto "Winterspring" 62.30 36.60 radius=20

step "FLY Everlook to Tainted Foothills." when (quest 93773 is active or quest 92009 is active or quest 93269 is active) and zone is "Winterspring"
  label: hj_return_hyjal_fly
  fly "Tainted Foothills"

step "Arrive at Tainted Foothills." when (quest 93773 is active or quest 92009 is active or quest 93269 is active)
  label: hj_return_hyjal_arrival
  goto "Mount Hyjal" 54.95 82.78 radius=20

step "Follow the brick road to the T-intersection." when quest 93773 is active
  label: hj_pact_road01
  goto "Mount Hyjal" 54.92 87.06 radius=20

step "TURN IN [The Pact] to Ketharas." when quest 93773 is active
  label: hj_93773_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 93773
  note: Turn east at the T-intersection and follow the road to his cave.

step "ACCEPT [The Capricious Corvid] from Ketharas." when quest 96930 is not completed and quest 96930 is not active and quest 93773 is completed
  label: hj_96930_accept
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  accept 96930

step "ACCEPT [Taking to New Heights] from Ketharas." when quest 92171 is not completed and quest 92171 is not active and quest 93773 is completed
  label: hj_return_92171_accept
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  accept 92171

step "Follow the lower road to the workshop." when quest 92009 is active
  label: hj_crate_path01
  goto "Mount Hyjal" 62.72 66.37 radius=20

step "Follow the path uphill to the Y-intersection." when quest 92009 is active
  label: hj_crate_path02
  goto "Mount Hyjal" 65.57 63.68 radius=10

step "Turn west toward the workshop." when quest 92009 is active
  label: hj_crate_path03
  goto "Mount Hyjal" 60.47 62.38 radius=10

step "TURN IN [Crate Expectations] to Kaylaena Springwhisper." when quest 92009 is active
  label: hj_92009_turnin
  goto "Mount Hyjal" 60.11 61.45 radius=20 optional
  turnin 92009

step "ACCEPT [Rubble Rummage] from Kaylaena Springwhisper." when quest 92011 is not completed and quest 92011 is not active and quest 92009 is completed
  label: hj_92011_accept
  goto "Mount Hyjal" 60.11 61.45 radius=20 optional
  accept 92011

step "TURN IN [The Capricious Corvid] to Curious Crow." when quest 96930 is active
  label: hj_96930_turnin
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  turnin 96930
  note: Return by the lower roads; do not descend cliffs.

step "ACCEPT [Heading Up the Mountain] from Curious Crow." when quest 96931 is not completed and quest 96931 is not active and quest 96930 is completed
  label: hj_96931_accept
  goto "Mount Hyjal" 48.30 85.70 radius=20 optional
  accept 96931

step "TURN IN [Heading Up the Mountain] to Jereman." when quest 96931 is active
  label: hj_96931_turnin
  goto "Mount Hyjal" 41.10 45.20 radius=20 optional
  turnin 96931
  note: Click the Crow Effigy on the left bridge railing when walking uphill. Wait for Jereman to appear.

step "ACCEPT [The Balance of Life and Death] from Jereman." when quest 96939 is not completed and quest 96939 is not active and quest 96931 is completed
  label: hj_96939_accept
  goto "Mount Hyjal" 41.10 45.20 radius=20 optional
  accept 96939

step "ACCEPT [Violent Venison] from Jereman." when quest 96978 is not completed and quest 96978 is not active and quest 96931 is completed
  label: hj_96978_accept
  goto "Mount Hyjal" 41.10 45.20 radius=20 optional
  accept 96978

step "ACCEPT [A Clever Creature] from Jereman." when quest 96964 is not completed and quest 96964 is not active and quest 96931 is completed
  label: hj_96964_accept
  goto "Mount Hyjal" 41.10 45.20 radius=20 optional
  accept 96964

step "TURN IN [Violent Venison] to Kala'th." when quest 96978 is active
  label: hj_96978_turnin
  goto "Mount Hyjal" 28.70 43.00 radius=20 optional
  turnin 96978

step "ACCEPT [Prey and Predator] from Kala'th." when quest 93617 is not completed and quest 93617 is not active and quest 96978 is completed
  label: hj_93617_accept
  goto "Mount Hyjal" 28.70 43.00 radius=20 optional
  accept 93617

step "KILL 6 Predatory Hyjal Stags." when quest 93617 is active and quest 93617 is not complete
  label: hj_93617_obj
  goto "Mount Hyjal" 35.00 42.00 radius=20 optional
  complete 93617

step "TURN IN [Prey and Predator] to Kala'th." when quest 93617 is active
  label: hj_93617_turnin
  goto "Mount Hyjal" 28.70 43.00 radius=20 optional
  turnin 93617

step "Finish gathering 16 Enchanted Harpy Amulets at the Wormwing nests." when quest 93827 is active and quest 93827 is not complete
  label: qc_harpy_retry
  goto "Mount Hyjal" 52.61 57.06 radius=20 optional
  complete 93827

step "Follow the path to the base of Marrosis' hill." when (quest 96939 is active or quest 96957 is active or quest 92317 is active)
  label: hj_return_marrosis_approach
  goto "Mount Hyjal" 26.84 54.63 radius=10

step "TURN IN [The Balance of Life and Death] to Marrosis." when quest 96939 is active
  label: hj_96939_turnin
  goto "Mount Hyjal" 27.10 50.10 radius=20 optional
  turnin 96939

step "ACCEPT [Bone Sweet Bone] from Marrosis." when quest 96957 is not completed and quest 96957 is not active and quest 96939 is completed
  label: hj_96957_accept
  goto "Mount Hyjal" 27.10 50.10 radius=20 optional
  accept 96957

step "ACCEPT [Stolen Life] from Marrosis." when quest 92317 is not completed and quest 92317 is not active and quest 96939 is completed
  label: hj_return_92317_accept
  goto "Mount Hyjal" 27.10 50.10 radius=20 optional
  accept 92317

step "Collect bones and the Drop of Stolen Life in the western ruins." when ((quest 96957 is active and quest 96957 is not complete) or (quest 92317 is active and quest 92317 is not complete))
  label: hj_return_western_ruins
  goto "Mount Hyjal" 24.00 52.00 radius=20 optional when quest 96957 is active
  complete 96957 when quest 96957 is active
  > LOOT 20 Sun-Bleached Bones.
  goto "Mount Hyjal" 20.55 58.89 radius=20 optional when quest 92317 is active
  complete 92317 when quest 92317 is active
  > KILL undead and LOOT a Drop of Stolen Life.

step "TURN IN [Bone Sweet Bone] to Marrosis." when quest 96957 is active
  label: hj_96957_turnin
  goto "Mount Hyjal" 27.10 50.10 radius=20 optional
  turnin 96957

step "Take the uphill trail to Barkskin Burrow." when quest 93827 is active or quest 94504 is active or quest 96666 is active
  label: qc_hill
  goto "Mount Hyjal" 20.96 69.84 radius=20

step "Enter the cave and follow the tunnel into the burrow." when quest 93827 is active or quest 94504 is active or quest 96666 is active
  label: qc_in
  goto "Mount Hyjal" 20.99 73.96 radius=20

step "TURN IN [Windswept Wards] to Thobon Sapclaw." when (quest 93827 is active) and quest 93827 is complete
  label: qca_93827_turnin
  goto "Mount Hyjal" 18.50 78.60 radius=20 optional
  turnin 93827

step "TURN IN [Barkskin Beginnings] to Elder Mistpaw." when quest 94504 is active and quest 94504 is complete
  label: qca_94504_turnin_late
  goto "Mount Hyjal" 21.80 79.00 radius=20 optional
  turnin 94504

step "ACCEPT [Burrow Bonding] from Elder Pinespeaker." when quest 96666 is not completed and quest 96666 is not active and quest 94504 is completed
  label: qca_96666_late
  requires: qc_in
  optional
  goto "Mount Hyjal" 21.80 79.40 radius=20 optional
  accept 96666
  note: Completes when Barkskin Burrow reaches Friendly. Every burrow quest so far has added reputation, so it is often ready now.

step "TURN IN [Burrow Bonding] to Elder Pinespeaker." when quest 96666 is active and quest 96666 is complete
  label: qca_96666_late_end
  goto "Mount Hyjal" 21.80 79.40 radius=20 optional
  turnin 96666

step "Return through the tunnel to Brerufa." when quest 96666 is active and quest 96666 is not complete
  label: qc_beadexit
  goto "Mount Hyjal" 20.99 73.96 radius=20

step "NOT FRIENDLY YET: ACCEPT [Beads for Brerufa] from Brerufa." when quest 96666 is active and quest 96666 is not complete and quest 93925 is not active
  label: qca_93925_accept
  goto "Mount Hyjal" 20.60 71.70 radius=20 optional
  accept 93925
  note: Only if [Burrow Bonding] is not complete. Leave the burrow the way you came in; Brerufa is below the path. This is the reputation grind for Barkskin Burrow.

step "KILL Deadwood furbolgs and LOOT 8 Deadwood Beads." when quest 93925 is active and quest 93925 is not complete
  label: qca_93925_obj
  goto "Mount Hyjal" 33.36 68.01 radius=20 optional
  complete 93925
  note: Guardians, totemics, fel-tenders and death mystics all drop the beads.

step "TURN IN [Beads for Brerufa] to Brerufa." when quest 93925 is active and quest 93925 is complete
  label: qca_93925_turnin
  goto "Mount Hyjal" 20.60 71.70 radius=20 optional
  turnin 93925
  note: If Brerufa offers the beads again and you are still short of Friendly, repeat the last two steps, then return to Elder Pinespeaker in the burrow for [Burrow Bonding].

step "Return through the cave to the elders." when quest 96666 is active and quest 96666 is complete
  label: qc_beadreturn
  goto "Mount Hyjal" 20.99 73.96 radius=20

step "TURN IN [Burrow Bonding] to Elder Pinespeaker." when quest 96666 is active and quest 96666 is complete
  label: qca_96666_turnin_beads
  goto "Mount Hyjal" 21.80 79.40 radius=20 optional
  turnin 96666
  note: Go back up the path and through the cave to Elder Pinespeaker.

step "Retrace the tunnel to the cave mouth."
  label: qc_burrow_exit
  requires: qc_in
  goto "Mount Hyjal" 20.99 73.96 radius=20

step "Head down the path, then follow the road east to the shrine."
  label: qc_burrow_road
  requires: qc_in
  goto "Mount Hyjal" 20.96 69.84 radius=20

step "TURN IN [Taking to New Heights] to Skylord Omnuron." when quest 92171 is active
  label: hj_return_92171_turnin
  goto "Mount Hyjal" 54.30 63.80 radius=20 optional
  turnin 92171

step "ACCEPT [A Bit of the Sky] from Skylord Omnuron." when quest 92500 is not completed and quest 92500 is not active and quest 92171 is completed
  label: hj_return_92500_accept
  goto "Mount Hyjal" 54.30 63.80 radius=20 optional
  accept 92500

step "LOOT the Jewel of the Horizon from the harpy nests." when quest 92500 is active and quest 92500 is not complete
  label: hj_return_92500_obj
  goto "Mount Hyjal" 47.80 59.50 radius=20 optional
  complete 92500

step "TURN IN [A Clever Creature] to Renalard." when quest 96964 is active
  label: hj_96964_turnin
  goto "Mount Hyjal" 60.00 49.00 radius=20 optional
  turnin 96964

step "ACCEPT [Ashes of the Legion Ascent] from Renalard." when quest 92335 is not completed and quest 92335 is not active and quest 96964 is completed
  label: hj_return_92335_accept
  goto "Mount Hyjal" 60.00 49.00 radius=20 optional
  accept 92335

step "Gather the workshop materials and Azgalor's Ashes in Dae'gun." when ((quest 92011 is active and quest 92011 is not complete) or (quest 92335 is active and quest 92335 is not complete))
  label: hj_return_daegun
  goto "Mount Hyjal" 54.00 34.00 radius=20 optional when quest 92011 is active
  complete 92011 objective="Frayed Wire" when quest 92011 is active
  > LOOT 5 Frayed Wire.
  goto "Mount Hyjal" 54.00 38.00 radius=20 optional when quest 92011 is active
  complete 92011 objective="Metal" when quest 92011 is active
  > LOOT 5 Scrap Metal.
  goto "Mount Hyjal" 61.00 40.00 radius=20 optional when quest 92011 is active
  complete 92011 objective="Calcified Excrement" when quest 92011 is active
  > LOOT 5 Calcified Excrement.
  goto "Mount Hyjal" 49.50 34.20 radius=10 optional when quest 92335 is active
  complete 92335 when quest 92335 is active
  > LOOT Azgalor's Remains.
  note: Avoid elite demons and follow the road between objectives.

step "Return by the lower road to the workshop." when quest 92011 is active
  label: hj_rubble_path01
  goto "Mount Hyjal" 62.72 66.37 radius=20

step "Follow the path uphill to the Y-intersection." when quest 92011 is active
  label: hj_rubble_path02
  goto "Mount Hyjal" 65.57 63.68 radius=10

step "Turn west toward Kaylaena." when quest 92011 is active
  label: hj_rubble_path03
  goto "Mount Hyjal" 60.47 62.38 radius=10

step "TURN IN [Rubble Rummage] to Kaylaena Springwhisper." when quest 92011 is active
  label: hj_92011_turnin
  goto "Mount Hyjal" 60.11 61.45 radius=20 optional
  turnin 92011

step "ACCEPT [Siegecraft] from Kaylaena Springwhisper." when quest 92328 is not completed and quest 92328 is not active and quest 92011 is completed
  label: hj_92328_accept
  goto "Mount Hyjal" 60.11 61.45 radius=20 optional
  accept 92328

step "Repair the Glaive Thrower." when quest 92328 is active and quest 92328 is not complete
  label: hj_92328_obj
  goto "Mount Hyjal" 60.11 61.45 radius=20 optional
  complete 92328 objective="gears"
  > Turn both gears.
  complete 92328 objective="Battery"
  > Connect both battery terminals.
  note: Pull the lever to raise the machine. On each side, turn the gear before connecting its battery.

step "TURN IN [Siegecraft] to Kaylaena Springwhisper." when quest 92328 is active
  label: hj_92328_turnin
  goto "Mount Hyjal" 60.11 61.45 radius=20 optional
  turnin 92328
  note: SKIP [Drum Up Trouble]. Elite quest; [Bait the Beast] and [Power Wash] require the elite chain.

step "TURN IN [Stolen Life] to Ketharas." when quest 92317 is active
  label: hj_return_92317_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 92317
  note: Use the lower road to Ketharas; avoid cliffs.

step "TURN IN [A Bit of the Sky] to Ketharas." when quest 92500 is active
  label: hj_return_92500_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 92500

step "TURN IN [Ashes of the Legion Ascent] to Ketharas." when quest 92335 is active
  label: hj_return_92335_turnin
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  turnin 92335

step "ACCEPT [The Staff of the Mountain] from Ketharas." when quest 90647 is not completed and quest 90647 is not active and quest 93773 is completed and quest 96931 is completed and quest 96939 is completed and quest 96964 is completed and quest 96978 is completed and quest 93617 is completed and quest 96957 is completed and quest 92317 is completed and quest 92500 is completed and quest 92335 is completed
  label: hj_90647_accept
  goto "Mount Hyjal" 73.30 81.90 radius=20 optional
  accept 90647

step "Follow the road west to the T-intersection." when (quest 90647 is active or quest 93269 is active)
  label: hj_return_summit_road
  goto "Mount Hyjal" 54.92 87.06 radius=20

step "GO TO Bluebell at Tainted Foothills." when (quest 90647 is active or quest 93269 is active)
  label: hj_return_summit_approach
  goto "Mount Hyjal" 54.95 82.78 radius=20

step "FLY to Summit of Eternity." when (quest 90647 is active or quest 93269 is active)
  label: hj_return_summit_fly
  fly "Summit of Eternity"

step "Arrive at Summit of Eternity." when (quest 90647 is active or quest 93269 is active)
  label: hj_return_summit_arrival
  goto "Mount Hyjal" 68.60 44.10 radius=20

step "TURN IN [The Staff of the Mountain] to Tiala Whitemane." when quest 90647 is active
  label: hj_90647_turnin
  goto "Mount Hyjal" 68.80 50.60 radius=20 optional
  turnin 90647
  note: SKIP [Paying Back the Pact] and [Ve'han's Fall]. Elite quests; [Work Well Done] and [Challenger of the Gods] depend on the elite chain.

step "TURN IN [Top of the Post] to Sebelia." when quest 93269 is active
  label: hj_93269_turnin
  goto "Mount Hyjal" 70.73 51.01 radius=20 optional
  turnin 93269

step "HEARTH to Everlook if available before leaving Hyjal." when zone is "Mount Hyjal"
  label: hj_hearth_everlook_exit
  optional
  hearth
  enter "Winterspring"
  note: Hearth to Everlook if ready and bound there. Otherwise click Next and use the flight paths. If you kept an Eastern Kingdoms binding, you may use it instead and skip this step.

step "Return to Fayran Elthas at the Summit flight master." when zone is "Mount Hyjal" and (quest 90647 is completed or quest 93269 is completed)
  label: hj_exit_summit_fp
  goto "Mount Hyjal" 68.60 44.10 radius=20

step "FLY from Fayran Elthas to Tainted Foothills." when zone is "Mount Hyjal" and (quest 90647 is completed or quest 93269 is completed)
  label: hj_exit_summit_fly
  goto "Mount Hyjal" 68.60 44.10 radius=20 optional
  fly "Tainted Foothills"

step "Arrive at Tainted Foothills."
  label: hj_exit_summit_arrival
  requires: hj_exit_summit_fly
  goto "Mount Hyjal" 54.95 82.78 radius=20

step "GO TO Bluebell at Tainted Foothills." when zone is "Mount Hyjal"
  label: hj_exit_bluebell
  goto "Mount Hyjal" 54.95 82.78 radius=20

step "FLY from Bluebell to Everlook." when zone is "Mount Hyjal"
  label: hj_exit_bluebell_fly
  goto "Mount Hyjal" 54.95 82.78 radius=20 optional
  fly "Everlook"

step "Arrive at Everlook."
  label: hj_exit_bluebell_arrival
  requires: hj_exit_bluebell_fly
  goto "Winterspring" 62.30 36.60 radius=20

step "GO TO Maethrya, the Everlook flight master." when zone is "Winterspring"
  label: hj_to_ironforge
  goto "Winterspring" 62.30 36.60 radius=20
  note: Leave Everlook through the gate and follow the road around the hillside to the flight master.

step "FLY from Maethrya to Talonbranch Glade." when zone is "Winterspring"
  label: hj_exit_everlook_fly
  goto "Winterspring" 62.30 36.60 radius=20 optional
  fly "Talonbranch Glade"

step "Arrive at Talonbranch Glade in Felwood."
  label: hj_exit_felwood_arrival
  requires: hj_exit_everlook_fly
  goto "Felwood" 62.50 24.20 radius=20

step "FLY from Mishellena to Auberdine." when zone is "Felwood"
  label: hj_exit_felwood_fly
  goto "Felwood" 62.50 24.20 radius=20 optional
  fly "Auberdine"

step "Arrive at Auberdine in Darkshore."
  label: hj_exit_auberdine_arrival
  requires: hj_exit_felwood_fly
  goto "Darkshore" 36.30 45.60 radius=20

step "GO TO the Stormwind boat dock in Auberdine." when zone is "Darkshore"
  label: hj_exit_auberdine_dock
  goto "Darkshore" 30.50 40.90 radius=10
  note: Follow the wooden pier to the Stormwind boat dock.

step "TAKE the boat to Stormwind Harbor."
  label: hj_exit_stormwind_boat
  requires: hj_exit_auberdine_dock
  goto "Darkshore" 30.50 40.90 radius=10 optional
  enter "Stormwind City"
  note: Board the ship to Stormwind. Wait until it docks before disembarking.

step "Travel to Goldshire to deliver [Belle's Ring]." when quest 96077 is active
  label: hj_exit
  enter "Elwynn Forest"
  note: From Stormwind, follow the road south to Goldshire. If you kept an Eastern Kingdoms hearth binding, travel to Goldshire from there.

step "TURN IN [Belle's Ring] to Michelle Belle in the Lion's Pride Inn, Goldshire." when quest 96077 is active
  label: hj_96077_turnin
  goto "Elwynn Forest" 43.4 65.6 radius=20 optional
  turnin 96077

step "Return to Stormwind City from Goldshire." when zone is "Elwynn Forest"
  label: hj_exit_goldshire_stormwind
  enter "Stormwind City"
  note: Follow the road north to Stormwind, or take a known flight path if available.

step "GO TO the Deeprun Tram entrance in the Dwarven District." when zone is "Stormwind City"
  label: hj_exit_tram_approach
   goto "Stormwind City" 67.60 27.50 radius=10

step "TAKE the Deeprun Tram to Ironforge." when zone in ("Stormwind City", "Deeprun Tram")
  label: hj_exit_tram
    goto "Stormwind City" 67.60 27.50 radius=10 optional when zone is "Stormwind City"
  tram "Ironforge"
  note: Board the tram and ride to Ironforge. Exit through the portal.

step "Arrive in Ironforge for the next chapter."
  label: hj_exit_complete
  enter "Ironforge"

]])
