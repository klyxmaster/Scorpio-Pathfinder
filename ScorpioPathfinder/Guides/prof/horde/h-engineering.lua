ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 98285 "Camping 101: Engineering"
  quest 97902 "Camping 101: Engineering"
  quest 97954 "Camping 101: Engineering"

guide h-engineering
title: Engineering (1-300)
group: Scorpio Professions
games: forever
faction: horde
levels: 1-300
version: 2

step "Engineering • Horde • 1 to 300"
  label: prof_start
  note: Skill targets hide when met. Advance trainer and advice steps manually. Camp benefit • A camp vendor. Select this guide independently from leveling. Use your current skill; completed skill targets are skipped. A new rank must be trained before crossing its cap. Keep intermediate crafting components for later recipes. If starting mid-route, make or buy missing components and required tools or rods.

step "Look for the Strange Hermit in Shadowgale Forest for Engineering." when race is skyborne and zone is "Zephras Isle" and skill "Engineering" < 21
  label: prof_skyeng
  goto "Zephras Isle" 53.9 39 radius=20 optional
  note: The Hermit handles Camping 101 directly. Check for an offer after training.

step "ACCEPT [Camping 101: Engineering] from the Strange Hermit." when race is skyborne and zone is "Zephras Isle" and level >= 4 and skill "Engineering" >= 1 and quest 98285 is not active and quest 98285 is not completed
  label: prof_accept98285
  optional
  goto "Zephras Isle" 53.97 38.92 radius=20 optional
  accept 98285

step "Raise Engineering to 20 using blasting powder." when quest 98285 is active and quest 98285 is not complete
  label: prof_finish98285
  complete 98285

step "TURN IN [Camping 101: Engineering] to the Strange Hermit in Shadowgale Forest." when quest 98285 is active and quest 98285 is complete
  label: prof_turnin98285
  goto "Zephras Isle" 53.97 38.92 radius=20 optional
  turnin 98285

step "Learn Apprentice Engineering from a local trainer." when skill "Engineering" < 1 and zone is not "Zephras Isle"
  label: prof_learnengineering
  note: Ask a city guard for the trainer. In your starting town, check for Camping 101 after The Great Outdoors.

step "ACCEPT [Camping 101: Engineering] from Brakk." when zone is "Durotar" and race is not skyborne and quest 96604 is completed and level >= 4 and skill "Engineering" >= 1 and quest 97902 is not active and quest 97902 is not completed
  label: prof_accept97902
  optional
  goto "Durotar" 52 47.3 radius=20 optional
  accept 97902
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Engineering to 20 for Camping 101." when quest 97902 is active and quest 97902 is not complete
  label: prof_finish97902
  complete 97902
  note: Make Rough Blasting Powder from Rough Stone.

step "TURN IN [Camping 101: Engineering] to Mukdrak." when quest 97902 is active and quest 97902 is complete
  label: prof_turnin97902
  goto "Durotar" 52.18 40.79 radius=20 optional
  turnin 97902
  note: Use the quest marker for the trainer.

step "ACCEPT [Camping 101: Engineering] from Eleanor Shackleton." when zone is "Tirisfal Glades" and race is not skyborne and quest 96607 is completed and level >= 4 and skill "Engineering" >= 1 and quest 97954 is not active and quest 97954 is not completed
  label: prof_accept97954
  optional
  goto "Tirisfal Glades" 57.3 55.5 radius=20 optional
  accept 97954
  note: Local introduction only. Skip if another camp already taught you the recipe.

step "Raise Engineering to 20 for Camping 101." when quest 97954 is active and quest 97954 is not complete
  label: prof_finish97954
  complete 97954
  note: Make Rough Blasting Powder from Rough Stone.

step "TURN IN [Camping 101: Engineering] to Graham Van Talen." when quest 97954 is active and quest 97954 is complete
  label: prof_turnin97954
  goto "Undercity" 75.35 73.14 radius=20 optional
  turnin 97954
  note: Use the quest marker for the trainer.

step "Make Rough Blasting Powder. Save the powder." when skill "Engineering" < 35
  label: prof_engineering35
  note: Per craft: 1 Rough Stone. Planning crafts: 56 for this band (estimate). Craft in small batches; stop at 35. Keep 56 powder. Keep about 56 Rough Blasting Powder for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Handful of Copper Bolts. Keep the bolts." when skill "Engineering" < 55
  label: prof_engineering55
  note: Per craft: 1 Copper Bar. Planning crafts: 28 for this band (estimate). Craft in small batches; stop at 55. Keep 28 bolts. Keep about 28 Handful of Copper Bolts for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Arclight Spanner. Keep this tool." when skill "Engineering" < 56
  label: prof_engineering56
  note: Per craft: 6 Copper Bar. Planning crafts: 1 for this band (estimate). Craft in small batches; stop at 56. Keep the spanner.

step "Train Journeyman Engineering with Nogg in Orgrimmar." when skill "Engineering" >= 56 and skill "Engineering" < 76
  label: prof_engineeringJourneyman
  goto "Orgrimmar" 75.99 25.39 radius=20 optional
  note: Requires skill 50 and character level 10. Confirm the new cap is 150 before advancing. If not eligible, pause here.

step "Make Rough Copper Bomb." when skill "Engineering" < 75
  label: prof_engineering75
  note: Per craft: 1 Copper Bar + 1 Handful of Copper Bolts + 2 Rough Blasting Powder + 1 Linen Cloth. Planning crafts: 28 for this band (estimate). Craft in small batches; stop at 75.

step "Make Coarse Blasting Powder." when skill "Engineering" < 93
  label: prof_engineering93
  note: Per craft: 1 Coarse Stone. Planning crafts: 27 for this band (estimate). Craft in small batches; stop at 93. Keep about 27 Coarse Blasting Powder for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Coarse Dynamite." when skill "Engineering" < 97
  label: prof_engineering97
  note: Per craft: 3 Coarse Blasting Powder + 1 Linen Cloth. Planning crafts: 9 for this band (estimate). Craft in small batches; stop at 97.

step "Make Silver Contact." when skill "Engineering" < 105
  label: prof_engineering105
  note: Per craft: 1 Silver Bar. Planning crafts: 10 for this band (estimate). Craft in small batches; stop at 105. Makes 5 Silver Contacts; retain at least 49. Keep about 49 Silver Contact for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Bronze Tube." when skill "Engineering" < 125
  label: prof_engineering125
  note: Per craft: 2 Bronze Bar + 1 Weak Flux. Planning crafts: 27 for this band (estimate). Craft in small batches; stop at 125.

step "Make Heavy Blasting Powder. Keep the powder." when skill "Engineering" < 145
  label: prof_engineering145
  note: Per craft: 1 Heavy Stone. Planning crafts: 98 for this band (estimate). Craft in small batches; stop at 145. Keep 98 Heavy Blasting Powder. Keep about 98 Heavy Blasting Powder for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Train Expert Engineering with Roxxik." when skill "Engineering" >= 145 and skill "Engineering" < 151
  label: prof_engineeringExpert
  goto "Orgrimmar" 76.17 25.17 radius=20 optional
  note: Requires skill 125 and character level 20. Confirm the new cap is 225 before advancing. If not eligible, pause here.

step "Make Big Bronze Bomb." when skill "Engineering" < 170
  label: prof_engineering170
  note: Per craft: 2 Heavy Blasting Powder + 3 Bronze Bar + 1 Silver Contact. Planning crafts: 49 for this band (estimate). Craft in small batches; stop at 170.

step "Make Gold Power Core, then Gyrochronatom if short." when skill "Engineering" < 175
  label: prof_engineering175
  note: Per craft: 1 Gold Bar. Planning crafts: 3 for this band (estimate). Craft in small batches; stop at 175. Gold Power Core yields 3. If short of skill, make Gyrochronatom: 1 Iron Bar + 1 Gold Power Core per craft. Three crafts make nine cores. Budget up to five Iron Bars for Gyrochronatom if the core crafts grant too few points.

step "Make Solid Blasting Powder. Save it for triggers and bombs." when skill "Engineering" < 193
  label: prof_engineering193
  note: Per craft: 2 Solid Stone. Planning crafts: 69 for this band (estimate). Craft in small batches; stop at 193. Keep enough for triggers and bombs. Keep about 61 Solid Blasting Powder for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Gyromatic Micro-Adjustor, then Gyrochronatom if short." when skill "Engineering" < 195
  label: prof_engineering195
  note: Per craft: 4 Steel Bar. Planning crafts: 1 for this band (estimate). Craft in small batches; stop at 195. Keep the Micro-Adjustor. If short of skill, Gyrochronatom: 1 Iron Bar + 1 Gold Power Core. Make only one Micro-Adjustor; use Gyrochronatom for any remaining points (reserve extra Iron Bar and Gold Power Core).

step "Buy Schematic: Thorium Widget from Sovik." when skill "Engineering" >= 195 and skill "Engineering" < 285
  label: prof_buy_engineering200
  optional
  goto "Orgrimmar" 75.49 25.35 radius=20 optional
  note: Learn at 260, keep for the later band. Skip if known. Buy in advance; if missing from stock, check the Auction House for the tradable schematic. Learn it at 260.

step "Make Mithril Tube. Get the Thorium Widget schematic from Gearcutter Cogspinner in Ironforge or Sovik in Orgrimmar." when skill "Engineering" < 200
  label: prof_engineering200
  note: Per craft: 3 Mithril Bar. Planning crafts: 6 for this band (estimate). Craft in small batches; stop at 200. Buy the widget schematic now or before reaching 260; keep it until learnable.

step "Train Artisan Engineering with Buzzek Bracketswing." when skill "Engineering" >= 200 and skill "Engineering" < 226
  label: prof_engineeringArtisan
  goto "Tanaris" 52.34 27.72 radius=20 optional
  note: Requires skill 200 and character level 35. Confirm the new cap is 300 before advancing. If not eligible, pause here.

step "Make Unstable Trigger." when skill "Engineering" < 215
  label: prof_engineering215
  note: Per craft: 1 Mithril Bar + 1 Mageweave Cloth + 1 Solid Blasting Powder. Planning crafts: 21 for this band (estimate). Craft in small batches; stop at 215. Keep about 20 Unstable Trigger for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Mithril Casing." when skill "Engineering" < 238
  label: prof_engineering238
  note: Per craft: 3 Mithril Bar. Planning crafts: 40 for this band (estimate). Craft in small batches; stop at 238. Keep the casings. Keep about 40 Mithril Casing for later steps in a full 1–300 route; make or buy any shortfall even after this target is met.

step "Make Hi-Explosive Bomb." when skill "Engineering" < 250
  label: prof_engineering250
  note: Per craft: 2 Mithril Casing + 1 Unstable Trigger + 2 Solid Blasting Powder. Planning crafts: 20 for this band (estimate). Craft in small batches; stop at 250.

step "Make Dense Blasting Powder, then Mithril Gyro-Shot if needed." when skill "Engineering" < 260
  label: prof_engineering260
  note: Per craft: 2 Dense Stone. Planning crafts: 15 for this band (estimate). Craft in small batches; stop at 260. Keep Dense Blasting Powder for shells. If short of skill, make Mithril Gyro-Shot: 2 Mithril Bar + 2 Solid Blasting Powder.

step "Optional: buy Thorium Tube schematic from Kor'gar." when zone is "Riverglades" and skill "Engineering" >= 260 and skill "Engineering" < 300
  label: prof_alt_engineeringtube
  optional
  goto "Riverglades" 77.66 50.79 radius=20 optional
  note: Buy on your engineer; bind on pickup. Learn at 275. If known, skip.

step "Buy Schematic: Thorium Tube from Xizzer Fizzbolt." when skill "Engineering" >= 260 and skill "Engineering" < 300
  label: prof_buy_engineering300
  optional
  goto "Winterspring" 60.77 38.60 radius=20 optional
  note: Bind on pickup; learn at 275. Buy in advance on your engineer if convenient, or skip if Thorium Shells is known. Kor'gar also sells it.

step "Make Thorium Widget." when skill "Engineering" < 285
  label: prof_engineering285
  note: Per craft: 3 Thorium Bar + 1 Runecloth. Planning crafts: 27 for this band (estimate). Craft in small batches; stop at 285. Learn the vendor schematic; use 3 Thorium Bars and 1 Runecloth per widget. If the Widget schematic cannot be obtained, use Mithril Gyro-Shot to 275 (2 Mithril Bar + 2 Solid Blasting Powder), then Thorium Tube.

step "Make Thorium Tube or Thorium Shells if you have the schematic." when skill "Engineering" < 300
  label: prof_engineering300
  note: Per craft: 6 Thorium Bar. Planning crafts: 16 for this band (estimate). Craft in small batches; stop at 300. Thorium Tube requires vendor schematic; alternatively about 15 Thorium Shells crafts at 2 Thorium Bar + 1 Dense Blasting Powder, if schematic learned. Thorium Shells require a dropped schematic. If unavailable, get Schematic: Thorium Tube from Xizzer Fizzbolt in Everlook or Kor'gar in Riverglades; the tube schematic is bind on pickup.

step "Engineering is at 300." when skill "Engineering" >= 300
  label: prof_end
  note: Profession progression completed. Resume your Horde leveling guide from the guide list.
]])
