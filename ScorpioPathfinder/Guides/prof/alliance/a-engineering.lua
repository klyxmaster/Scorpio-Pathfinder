ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 98285 "Camping 101: Engineering"
  quest 96058 "Camping 101: Engineering"
  quest 97918 "Camping 101: Engineering"
  quest 97941 "Camping 101: Engineering"
  quest 92910 "Harvesting the Harvesters"
  quest 92911 "Harvesting the Harvesters"

guide a-engineering
title: Engineering (1-300)
group: Scorpio Professions
games: forever
faction: alliance
levels: 1-300
version: 2

step "Engineering • Alliance • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • A camp vendor.

step "Look for the Strange Hermit in Shadowgale Forest for Engineering." when race is skyborne and zone is "Zephras Isle" and skill "Engineering" < 21
  label: prof_skyeng
  goto "Zephras Isle" 53.9 39 radius=20 optional
  note: The Hermit handles Camping 101 directly. Check for an offer after training.

step "ACCEPT [Camping 101: Engineering] from the Strange Hermit." when race is skyborne and zone is "Zephras Isle" and level >= 4 and skill "Engineering" >= 1 and quest 98285 is not active and quest 98285 is not completed
  label: prof_accept98285
  optional
  goto "Zephras Isle" 53.9 39 radius=20 optional
  accept 98285

step "Raise Engineering to 20 using blasting powder." when quest 98285 is active and quest 98285 is not complete
  label: prof_finish98285
  complete 98285

step "TURN IN [Camping 101: Engineering] to the Strange Hermit in Shadowgale Forest." when quest 98285 is active and quest 98285 is complete
  label: prof_turnin98285
  goto "Zephras Isle" 53.9 39 radius=20 optional
  turnin 98285

step "Learn Apprentice Engineering from a local trainer." when skill "Engineering" < 1 and zone is not "Zephras Isle"
  label: prof_learnengineering
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Engineering] from Eric Brighthammer." when zone is "Dun Morogh" and race is not skyborne and quest 96608 is completed and level >= 4 and skill "Engineering" >= 1 and quest 96058 is not active and quest 96058 is not completed
  label: prof_accept96058
  optional
  goto "Dun Morogh" 46.7 53.9 radius=20 optional
  accept 96058
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Engineering to 20 for Camping 101." when quest 96058 is active and quest 96058 is not complete
  label: prof_finish96058
  complete 96058
  note: Make Rough Blasting Powder from Rough Stone.

step "TURN IN [Camping 101: Engineering] to Bronk Guzzlegear." when quest 96058 is active and quest 96058 is complete
  label: prof_turnin96058
  turnin 96058
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Engineering] from Sam Sarsaparilla." when zone is "Elwynn Forest" and race is not skyborne and quest 95998 is completed and level >= 4 and skill "Engineering" >= 1 and quest 97918 is not active and quest 97918 is not completed
  label: prof_accept97918
  optional
  goto "Elwynn Forest" 44.9 63.4 radius=20 optional
  accept 97918
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Engineering to 20 for Camping 101." when quest 97918 is active and quest 97918 is not complete
  label: prof_finish97918
  complete 97918
  note: Make Rough Blasting Powder from Rough Stone.

step "TURN IN [Camping 101: Engineering] to Sprite Jumpsprocket." when quest 97918 is active and quest 97918 is complete
  label: prof_turnin97918
  turnin 97918
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Engineering] from Lyreena Duskblade." when zone is "Teldrassil" and race is not skyborne and quest 96606 is completed and level >= 4 and skill "Engineering" >= 1 and quest 97941 is not active and quest 97941 is not completed
  label: prof_accept97941
  optional
  goto "Teldrassil" 57.6 56.6 radius=20 optional
  accept 97941
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Engineering to 20 for Camping 101." when quest 97941 is active and quest 97941 is not complete
  label: prof_finish97941
  complete 97941
  note: Make Rough Blasting Powder from Rough Stone.

step "TURN IN [Camping 101: Engineering] to Jenna Lemkenilli." when quest 97941 is active and quest 97941 is complete
  label: prof_turnin97941
  turnin 97941
  note: Use the quest marker for the trainer.

step "Hunt Harvest Golems around Saldean’s Farm for a Precessive Autocognition Assembly." when zone is "Westfall" and skill "Engineering" >= 1 and quest 92909 is not completed and quest 92909 is not active and quest 92910 is not completed and quest 92910 is not active and item 255155 < 1
  label: prof_ozwin
  optional
  collect 255155 count=1
  note: Engineering branch only. Skip if Ozwin offers the standard version instead.

step "ACCEPT [Harvesting the Harvesters] from the Precessive Autocognition Assembly." when item 255155 > 0 and quest 92909 is not active and quest 92909 is not completed and quest 92910 is not active and quest 92910 is not completed
  label: prof_accept92910
  accept 92910

step "TURN IN [Harvesting the Harvesters] to Ozwin Ironsprocket." when quest 92910 is active and quest 92910 is complete
  label: prof_turnin92910
  goto "Westfall" 51.52 32.31 radius=20 optional
  turnin 92910

step "ACCEPT [Harvesting the Harvesters] from Ozwin Ironsprocket." when quest 92910 is completed and quest 92909 is not active and quest 92909 is not completed and quest 92911 is not active and quest 92911 is not completed
  label: prof_accept92911
  optional
  goto "Westfall" 51.52 32.31 radius=20 optional
  accept 92911

step "Collect 8 Golem Isosprings." when quest 92911 is active and quest 92911 is not complete and item 255007 < 8
  label: prof_item255007
  collect 255007 count=8
  note: Loot harvesters first. Craft or buy missing parts.

step "Collect 4 Copper Modulators." when quest 92911 is active and quest 92911 is not complete and item 4363 < 4
  label: prof_item4363
  collect 4363 count=4
  note: Loot harvesters first. Craft or buy missing parts.

step "Collect 1 Crude Scope." when quest 92911 is active and quest 92911 is not complete and item 4405 < 1
  label: prof_item4405
  collect 4405 count=1
  note: Loot harvesters first. Craft or buy missing parts.

step "Check the parts for Ozwin." when quest 92911 is active and quest 92911 is not complete
  label: prof_finish92911
  complete 92911

step "TURN IN [Harvesting the Harvesters] to Ozwin Ironsprocket." when quest 92911 is active and quest 92911 is complete
  label: prof_turnin92911
  goto "Westfall" 51.52 32.31 radius=20 optional
  turnin 92911

step "Make Rough Blasting Powder. Save the powder." when skill "Engineering" < 35
  label: prof_engineering35
  note: Engineering target 35. Craft in small batches and stop at the target.

step "Make Handful of Copper Bolts. Keep the bolts." when skill "Engineering" < 55
  label: prof_engineering55
  note: Engineering target 55. Craft in small batches and stop at the target.

step "Make Arclight Spanner. Keep this tool." when skill "Engineering" < 56
  label: prof_engineering56
  note: Engineering target 56. Craft in small batches and stop at the target.

step "Train Journeyman Engineering with Trixie Quikswitch in Ironforge." when skill "Engineering" >= 56 and skill "Engineering" < 76
  label: prof_engineeringJourneyman
  note: Plan for character level 10. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Rough Copper Bomb." when skill "Engineering" < 75
  label: prof_engineering75
  note: Engineering target 75. Craft in small batches and stop at the target.

step "Make Coarse Blasting Powder." when skill "Engineering" < 93
  label: prof_engineering93
  note: Engineering target 93. Craft in small batches and stop at the target.

step "Make Coarse Dynamite." when skill "Engineering" < 97
  label: prof_engineering97
  note: Engineering target 97. Craft in small batches and stop at the target.

step "Make Silver Contact." when skill "Engineering" < 105
  label: prof_engineering105
  note: Engineering target 105. Craft in small batches and stop at the target.

step "Make Bronze Tube." when skill "Engineering" < 125
  label: prof_engineering125
  note: Engineering target 125. Craft in small batches and stop at the target.

step "Make Heavy Blasting Powder. Keep the powder." when skill "Engineering" < 145
  label: prof_engineering145
  note: Engineering target 145. Craft in small batches and stop at the target.

step "Train Expert Engineering with Springspindle Fizzlegear." when skill "Engineering" >= 150 and skill "Engineering" < 151
  label: prof_engineeringExpert
  goto "Ironforge" 68.46 43.56 radius=20 optional
  note: Plan for character level 20. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Big Bronze Bomb." when skill "Engineering" < 170
  label: prof_engineering170
  note: Engineering target 170. Craft in small batches and stop at the target.

step "Make Gold Power Core, then Gyrochronatom if short." when skill "Engineering" < 175
  label: prof_engineering175
  note: Engineering target 175. Craft in small batches and stop at the target.

step "Make Solid Blasting Powder. Save it for triggers and bombs." when skill "Engineering" < 193
  label: prof_engineering193
  note: Engineering target 193. Craft in small batches and stop at the target.

step "Make Gyromatic Micro-Adjustor, then Gyrochronatom if short." when skill "Engineering" < 195
  label: prof_engineering195
  note: Engineering target 195. Craft in small batches and stop at the target.

step "Make Mithril Tube. Get the Thorium Widget schematic from Gearcutter Cogspinner in Ironforge or Sovik in Orgrimmar." when skill "Engineering" < 200
  label: prof_engineering200
  note: Engineering target 200. Craft in small batches and stop at the target.

step "Train Artisan Engineering with Buzzek Bracketswing." when skill "Engineering" >= 200 and skill "Engineering" < 226
  label: prof_engineeringArtisan
  goto "Tanaris" 52.34 27.72 radius=20 optional
  note: Plan for character level 35. Check the skill cap before buying more materials. Advance manually if trained.

step "Make Unstable Trigger." when skill "Engineering" < 215
  label: prof_engineering215
  note: Engineering target 215. Craft in small batches and stop at the target.

step "Make Mithril Casing." when skill "Engineering" < 238
  label: prof_engineering238
  note: Engineering target 238. Craft in small batches and stop at the target.

step "Make Hi-Explosive Bomb." when skill "Engineering" < 250
  label: prof_engineering250
  note: Engineering target 250. Craft in small batches and stop at the target.

step "Make Dense Blasting Powder, then Mithril Gyro-Shot if needed." when skill "Engineering" < 260
  label: prof_engineering260
  note: Engineering target 260. Craft in small batches and stop at the target.

step "Make Thorium Widget." when skill "Engineering" < 285
  label: prof_engineering285
  note: Engineering target 285. Craft in small batches and stop at the target.

step "Make Thorium Tube or Thorium Shells if you have the schematic." when skill "Engineering" < 300
  label: prof_engineering300
  note: Engineering target 300. Craft in small batches and stop at the target.

step "Check Engineering in your skill list."
  label: prof_end
  note: Confirm 300 for each skill. Return to the relevant tier if short. Resume your Alliance leveling guide from the guide list.
]])
