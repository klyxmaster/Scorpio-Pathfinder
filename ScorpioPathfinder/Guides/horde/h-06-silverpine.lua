ScorpioPathfinder.LoadBundled([[
format 2
names
  zone 1413 "The Barrens"
  zone 1454 "Orgrimmar"
  zone 1411 "Durotar"
  zone 1420 "Tirisfal Glades"
  zone 1421 "Silverpine Forest"
  zone 1447 "Azshara"
  zone 1458 "Undercity"
  quest 264 "Until Death Do Us Part"
  quest 421 "Prove Your Worth"
  quest 422 "Arugal's Folly"
  quest 423 "Arugal's Folly"
  quest 424 "Arugal's Folly"
  quest 425 "Ivar the Foul"
  quest 428 "Lost Deathstalkers"
  quest 429 "Wild Hearts"
  quest 430 "Return to Quinn"
  quest 435 "Escorting Erland"
  quest 437 "The Dead Fields"
  quest 438 "The Decrepit Ferry"
  quest 439 "Rot Hide Clues"
  quest 440 "The Engraved Ring"
  quest 443 "Rot Hide Ichor"
  quest 444 "Rot Hide Origins"
  quest 445 "Delivery to Silverpine Forest"
  quest 447 "A Recipe For Death"
  quest 449 "The Deathstalkers' Report"
  quest 460 "Resting in Pieces"
  quest 461 "The Hidden Niche"
  quest 477 "Border Crossings"
  quest 478 "Maps and Runes"
  quest 479 "Ambermill Investigations"
  quest 481 "Dalar's Analysis"
  quest 482 "Dalaran's Intentions"
  quest 491 "Wand to Bethor"
  quest 493 "Journey to Hillsbrad Foothills"
  quest 3301 "Mura Runetotem"
  quest 1359 "Zinge's Delivery"
  quest 3221 "Speak with Renferrel"
  quest 3923 "Rilli Greasygob"
  quest 91920 "Wild Eyes"
  quest 91921 "Return to Quinn (Again)"
  quest 95981 "Watching the Roads"
  quest 99 "Arugal's Folly"
  quest 98298 "Arugal's Folly"
  quest 98299 "Stop the Spread"

guide h-06-silverpine
title: Chapter 06: Undercity to Silverpine Forest (16-20)
group: Scorpio Leveling
games: classic, forever
faction: horde
levels: 16-20
version: 11
next: h-07-silverpine-hillsbrad

step "FLY from the Crossroads to Orgrimmar; if already in Orgrimmar, continue to Rilli." when zone is "The Barrens"
  label: orgfly
  goto "The Barrens" 51.5 30.3 radius=20 optional
  fly "Orgrimmar"

step "TURN IN [Rilli Greasygob] to Rilli Greasygob" when quest 3923 is active
  label: book0001
  goto "Orgrimmar" 76.5 24.4 radius=20 optional
  turnin 3923
  note: SKIP [Samophlange Manual] for now. The mine is in the northern Barrens and the zeppelin leaves for Tirisfal.

step "BOARD the Undercity zeppelin at the Durotar tower outside the Orgrimmar gate; verify destination with the guard"
  label: book0002
  goto "Durotar" 50.8 13.6 radius=20

step "Stay aboard until Tirisfal Glades."
  label: zeppelin06
  enter "Tirisfal Glades"

step "GO TO Enter the Undercity from the Ruins of Lordaeron (Tirisfal Glades 61.9, 65.0)."
  label: book0003
  goto "Tirisfal Glades" 61.9 65 radius=20

step "Take the lift down into the Undercity."
  label: uc06
  enter "Undercity"

step "TAKE FP Michael Garrett, Undercity (Undercity 63.3, 48.6)."
  label: book0004
  goto "Undercity" 63.3 48.6 radius=20 optional
  taxi "Undercity"

step "GO TO South through the Tirisfal/Silverpine road to the Sepulcher (43.0, 41.0)."
  label: book0006
  goto "Silverpine Forest" 43 41 radius=20

step "TAKE FP Karos Razok, the Sepulcher (45.6, 42.6)."
  label: book0007
  goto "Silverpine Forest" 45.6 42.6 radius=20 optional
  taxi "Sepulcher"

step "TURN IN [Mura Runetotem] to Mura Runetotem" when quest 3301 is active
  label: book0008
  goto "Silverpine Forest" 42.9 42.0 radius=20 optional
  turnin 3301

step "TURN IN [Until Death Do Us Part] to Yuriv's Tombstone" when quest 264 is active
  label: book0009
  goto "Silverpine Forest" 44.2 42.7 radius=20 optional
  turnin 264

step "TURN IN [Delivery to Silverpine Forest] to Apothecary Renferrel" when quest 445 is active
  label: delivery
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  turnin 445

step "ACCEPT [A Recipe For Death] from Apothecary Renferrel" when quest 447 is not completed and quest 447 is not active
  label: book0005
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 447

step "ACCEPT [Prove Your Worth] from Dalar Dawnweaver." when quest 421 is not completed and quest 421 is not active
  label: book0010
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  accept 421

step "ACCEPT [Lost Deathstalkers] from High Executor Hadrec" when quest 428 is not completed and quest 428 is not active
  label: book0011
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  accept 428

step "ACCEPT [The Dead Fields] from High Executor Hadrec." when quest 437 is not completed and quest 437 is not active
  label: book0012
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  accept 437

step "ACCEPT [Border Crossings] from Shadow Priest Allister." when quest 477 is not completed and quest 477 is not active
  label: book0013
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  accept 477

step "KILL 5 Moonrage Whitescalp around (51.0, 40.0) for [Prove Your Worth]." when quest 421 is active
  label: book0017
  goto "Silverpine Forest" 51 40 radius=20 optional
  complete 421
  > KILL 5 Moonrage Whitescalp

step "TURN IN [Prove Your Worth] to Dalar Dawnweaver." when (quest 421 is active) and quest 421 is complete
  label: book0018
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 421

step "ACCEPT [Arugal's Folly] from Dalar Dawnweaver" when quest 422 is not completed and quest 422 is not active
  label: book0019
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  accept 422

step "TURN IN [Lost Deathstalkers] to Rane Yorick" when quest 428 is active
  label: book0016
  goto "Silverpine Forest" 53.5 13.4 radius=20 optional
  turnin 428

step "ACCEPT [Wild Hearts] from Rane Yorick. [Quinn Yorick/Deathstalker camp north  -  pick up on the way]" when quest 429 is not completed and quest 429 is not active
  label: book0014
  goto "Silverpine Forest" 53.5 13.4 radius=20 optional
  accept 429

step "SKIP [Escorting Erland] on the solo route. Escort through hostile territory." when quest 435 is not completed and quest 435 is not active
  label: book0015
  optional
  goto "Silverpine Forest" 56.2 9.2 radius=20 optional
  note: Accept manually only if you choose this detour.

step "ESCORT Erland to Rane Yorick before leaving the area" when quest 435 is active
  label: escorting
  optional
  goto "Silverpine Forest" 56.2 9.2 radius=20 optional
  complete 435

step "TURN IN [Escorting Erland] to Rane Yorick." when (quest 435 is active and quest 435 is complete) and quest 435 is complete
  label: book0020
  goto "Silverpine Forest" 53.5 13.4 radius=20 optional
  turnin 435

step "ACCEPT [The Deathstalkers' Report] from Rane Yorick." when quest 435 is completed and quest 449 is not completed and quest 449 is not active
  label: book0021
  goto "Silverpine Forest" 53.5 13.4 radius=20 optional
  accept 449

step "KILL Mottled Worgs for Discolored Worg Hearts (3 on Forever; follow the quest counter on Classic)" when quest 429 is active
  label: book0022
  goto "Silverpine Forest" 57.6 11.8 radius=20 optional
  complete 429

step "Arugal's Folly and nearby quests" when (quest 422 is active) or (quest 437 is active)
  label: grouped_book0029
  goto "Silverpine Forest" 52.8 28.6 radius=20 optional when quest 422 is active
  complete 422 when quest 422 is active
  > LOOT 1 Remedy of Arugal from Dusty Spellbooks
  goto "Silverpine Forest" 46.5 22.7 radius=20 optional when quest 437 is active
  complete 437 when quest 437 is active
  > KILL Rot Hide gnolls in the Dead Fields until Nightlash appears; kill her and loot the Essence of Nightlash

step "COLLECT 6 Skittering Blood samples from spiders at Skittering Dark and 6 Grizzled Bear Hearts while in northern Silverpine; confirm exact quest counters" when quest 447 is active
  label: recipespider
  goto "Silverpine Forest" 35 14 radius=20 optional
  collect 3253 count=6 for=447
  collect 3254 count=6 for=447

step "FINISH collecting 6 Grizzled Bear Hearts and 6 Skittering Blood samples; carry to Master Apothecary Faranell in Undercity on the next city visit." when quest 447 is active
  label: recipeturn
  complete 447 objective=1
  complete 447 objective=2

step "TURN IN [The Deathstalkers' Report] to High Executor Hadrec." when quest 449 is active
  label: book0030
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  turnin 449

step "TURN IN [The Dead Fields] to High Executor Hadrec." when (quest 437 is active) and quest 437 is complete
  label: book0039
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  turnin 437

step "ACCEPT [Speak with Renferrel] from High Executor Hadrec." when quest 3221 is not completed and quest 3221 is not active
  label: book0031
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  accept 3221

step "ACCEPT [The Decrepit Ferry] from High Executor Hadrec." when quest 438 is not completed and quest 438 is not active
  label: book0040
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  accept 438

step "TURN IN [Wild Hearts] to Apothecary Renferrel." when (quest 429 is active) and quest 429 is complete
  label: book0023
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  turnin 429

step "ACCEPT [Return to Quinn] from Apothecary Renferrel." when quest 430 is not completed and quest 430 is not active
  label: book0024
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 430

step "TURN IN [Speak with Renferrel] to Apothecary Renferrel." when quest 3221 is active
  label: book0032
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  turnin 3221

step "ACCEPT [Zinge's Delivery] to Undercity; carry for the next chapter's city visit." when quest 1359 is not completed and quest 1359 is not active
  label: book0033
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 1359

step "TURN IN [Arugal's Folly] to Dalar Dawnweaver" when (quest 422 is active) and quest 422 is complete
  label: book0034
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 422

step "ACCEPT [Arugal's Folly] from Dalar Dawnweaver" when quest 423 is not completed and quest 423 is not active
  label: book0035
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  accept 423

step "TURN IN [Return to Quinn] to Quinn Yorick." when quest 430 is active
  label: book0025
  goto "Silverpine Forest" 53.4 12.6 radius=20 optional
  turnin 430

step "ACCEPT [Wild Eyes] from Quinn Yorick" when game is forever and quest 430 is completed and quest 91920 is not completed and quest 91920 is not active
  label: wildeyes
  goto "Silverpine Forest" 53.4 12.6 radius=20 optional
  accept 91920

step "COLLECT 3 actual Murloc Eyes from northern coastal murlocs; verify bag count even if tracker says done" when game is forever and quest 91920 is active
  label: wildloot
  goto "Silverpine Forest" 62 10 radius=20 optional
  collect 730 count=3 for=91920
  complete 91920

step "TURN IN [The Decrepit Ferry] at Corpse Laden Boat." when quest 438 is active
  label: book0051
  goto "Silverpine Forest" 58.4 34.9 radius=20 optional
  turnin 438

step "ACCEPT [Rot Hide Clues] from Corpse Laden Boat." when quest 439 is not completed and quest 439 is not active
  label: book0052
  goto "Silverpine Forest" 58.4 34.9 radius=20 optional
  accept 439

step "Complete Arugal's Folly" when (quest 423 is active)
  label: grouped_book0041
  goto "Silverpine Forest" 42.9 28.6 radius=20 optional when quest 423 is active
  complete 423 objective=1 when quest 423 is active
  complete 423 objective=2 when quest 423 is active
  note: KILL Moonrage Glutton until you have 6 Glutton Shackle; KILL Moonrage Darksoul until you have 3 Darksoul Shackle.
  goto "Silverpine Forest" 40.9 28.3 radius=20 optional when quest 423 is active

step "TURN IN [Arugal's Folly] to Dalar Dawnweaver" when (quest 423 is active) and quest 423 is complete
  label: book0049
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 423

step "ACCEPT [Arugal's Folly] from Dalar Dawnweaver" when game is forever and quest 98298 is not completed and quest 98298 is not active and quest 99 is completed
  label: book0050
  optional
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  accept 98298
  note: Offered only after the group quest Arugal's Folly (99), the end of the Dalar Dawnweaver chain. Shown only to players who finished it.

step "ACCEPT [Arugal's Folly] from Dalar Dawnweaver" when game is classic and quest 424 is not completed and quest 424 is not active
  label: classicgrimson
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  optional
  accept 424

step "TURN IN [Wild Eyes] to Apothecary Renferrel" when (game is forever and quest 91920 is active) and quest 91920 is complete
  label: wildturn
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  turnin 91920

step "ACCEPT [Return to Quinn (Again)] from Apothecary Renferrel" when game is forever and quest 91920 is completed and quest 91921 is not completed and quest 91921 is not active
  label: quinnagain
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 91921

step "TURN IN [Rot Hide Clues] to High Executor Hadrec." when quest 439 is active
  label: book0053
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  turnin 439

step "ACCEPT [Rot Hide Ichor] from High Executor Hadrec" when quest 439 is completed and quest 443 is not completed and quest 443 is not active
  label: book0054
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  accept 443

step "ACCEPT [The Engraved Ring] from High Executor Hadrec" when quest 439 is completed and quest 440 is not completed and quest 440 is not active
  label: book0055
  goto "Silverpine Forest" 43.4 40.9 radius=20 optional
  accept 440

step "TURN IN [Return to Quinn (Again)] to Quinn Yorick" when game is forever and quest 91921 is active
  label: quinnagainturn
  goto "Silverpine Forest" 53.4 12.6 radius=20 optional
  turnin 91921

step "ACCEPT [Ivar the Foul] from Rane Yorick." when (game is classic or quest 91921 is completed) and quest 425 is not completed and quest 425 is not active
  label: book0026
  goto "Silverpine Forest" 53.5 13.4 radius=20 optional
  accept 425

step "KILL Ivar the Foul around (51.5, 13.9) until you have 1 Ivar's Head for [Ivar the Foul]." when quest 425 is active
  label: book0027
  goto "Silverpine Forest" 51.5 13.9 radius=20 optional
  complete 425
  > KILL Ivar the Foul until you have 1 Ivar's Head

step "TURN IN [Ivar the Foul] to Rane Yorick." when (quest 425 is active) and quest 425 is complete
  label: book0028
  goto "Silverpine Forest" 53.5 13.4 radius=20 optional
  turnin 425

step "KILL Rot Hide Brute / Rot Hide Savage / Rot Hide Plague Weaver around (66.8, 31.6) until you have 8 Rot Hide Ichor for [Rot Hide Ichor]." when quest 443 is active
  label: book0056
  goto "Silverpine Forest" 66.8 31.6 radius=20 optional
  complete 443
  > KILL Rot Hide Brute / Rot Hide Savage / Rot Hide Plague Weaver until you have 8 Rot Hide Ichor

step "KILL Rot Hide gnolls on Fenris Isle until A Talking Head drops; use it to ACCEPT Resting in Pieces" when quest 460 is not completed and quest 460 is not active
  label: talkinghead
  goto "Silverpine Forest" 66.8 31.6 radius=20 optional
  use 3317
  accept 460
  note: Use the Talking Head when it drops.

step "TURN IN [Resting in Pieces] to Shallow Grave" when quest 460 is active
  label: headturn
  goto "Silverpine Forest" 67.9 24.9 radius=20 optional
  turnin 460

step "ACCEPT [The Hidden Niche] from Shallow Grave" when quest 460 is completed and quest 461 is not completed and quest 461 is not active
  label: nicheaccept
  goto "Silverpine Forest" 67.9 24.9 radius=20 optional
  accept 461

step "TURN IN [The Hidden Niche] to Dusty Shelf inside Fenris Keep" when quest 461 is active
  label: nicheturn
  goto "Silverpine Forest" 65.4 24.8 radius=20 optional
  turnin 461

step "ACCEPT [Wand to Bethor]; carry the wand to Bethor Iceshard during the next Undercity visit." when quest 461 is completed and quest 491 is not completed and quest 491 is not active
  label: wandaccept
  goto "Silverpine Forest" 65.4 24.8 radius=20 optional
  accept 491

step "TURN IN [Rot Hide Ichor] to Apothecary Renferrel" when (quest 443 is active) and quest 443 is complete
  label: book0057
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  turnin 443

step "ACCEPT [Rot Hide Origins] from Apothecary Renferrel" when quest 443 is completed and quest 444 is not completed and quest 444 is not active
  label: book0058
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 444

step "KEEP [The Engraved Ring] for Magistrate Sevren in Brill and [Wand to Bethor], [A Recipe For Death], [Rot Hide Origins], and [Zinge's Delivery] for the next Undercity visit."
  label: ringcarry

step "TURN IN [Border Crossings] at Dalaran Crate." when quest 477 is active
  label: book0036
  goto "Silverpine Forest" 49.9 60.3 radius=20 optional
  turnin 477

step "ACCEPT [Maps and Runes] from Dalaran Crate." when quest 477 is completed and quest 478 is not completed and quest 478 is not active
  label: book0037
  goto "Silverpine Forest" 49.9 60.3 radius=20 optional
  accept 478

step "TURN IN [Maps and Runes] to Shadow Priest Allister." when quest 478 is active
  label: book0043
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  turnin 478

step "ACCEPT [Dalar's Analysis] from Shadow Priest Allister." when quest 478 is completed and quest 481 is not completed and quest 481 is not active
  label: book0044
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  accept 481

step "TURN IN [Dalar's Analysis] to Dalar Dawnweaver." when quest 481 is active
  label: book0045
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 481

step "ACCEPT [Dalaran's Intentions] from Dalar Dawnweaver." when quest 481 is completed and quest 482 is not completed and quest 482 is not active
  label: book0046
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  accept 482

step "TURN IN [Dalaran's Intentions] to Shadow Priest Allister." when quest 482 is active
  label: book0047
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  turnin 482

step "ACCEPT [Ambermill Investigations] from Shadow Priest Allister" when quest 482 is completed and quest 479 is not completed and quest 479 is not active
  label: book0048
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  accept 479

step "ACCEPT [Watching the Roads] from Shadow Priest Allister" when game is forever and quest 482 is completed and quest 95981 is not completed and quest 95981 is not active
  label: watchroads
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  accept 95981

step "KILL Dalaran Mage / Dalaran Protector / Dalaran Conjuror around (60.3, 65.4) until you have 8 Dalaran Pendant for [Ambermill Investigations]." when quest 479 is active
  label: book0059
  goto "Silverpine Forest" 60.3 65.4 radius=20 optional
  complete 479
  > KILL Dalaran Mage / Dalaran Protector / Dalaran Conjuror until you have 8 Dalaran Pendant

step "KILL 8 Dalaran Mages and 8 Dalaran Watchers along the Ambermill roads" when game is forever and quest 95981 is active
  label: watchroadskill
  goto "Silverpine Forest" 60.3 65.4 radius=20 optional
  note: Avoid level 30 High Order Mages on the roads.
  complete 95981 objective=1
  complete 95981 objective=2

step "COLLECT 6 Worgen Bits from ordinary worgen east of the Sepulcher; approach via the path at 57.58, 41.62" when game is forever and quest 98298 is active
  label: book0060
  goto "Silverpine Forest" 57.58 41.62 radius=20 optional
  complete 98298

step "OPTIONAL: if safely soloable, defeat Grimson the Pale and loot his head" when game is classic and quest 424 is active
  label: classicgrimsonkill
  optional
  goto "Silverpine Forest" 58.6 44.9 radius=20 optional
  complete 424

step "TURN IN [Ambermill Investigations] to Shadow Priest Allister" when (quest 479 is active) and quest 479 is complete
  label: book0061
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  turnin 479

step "TURN IN [Watching the Roads] to Shadow Priest Allister" when (game is forever and quest 95981 is active) and quest 95981 is complete
  label: watchroadsturn
  goto "Silverpine Forest" 44 40.9 radius=20 optional
  turnin 95981

step "TURN IN [Arugal's Folly] to Dalar Dawnweaver" when (game is forever and quest 98298 is active) and quest 98298 is complete
  label: book0062
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 98298

step "TURN IN [Arugal's Folly] to Dalar Dawnweaver" when game is classic and quest 424 is active and quest 424 is complete
  label: classicgrimsonturn
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 424

step "ACCEPT [Stop the Spread] from Dalar Dawnweaver" when game is forever and quest 98299 is not completed and quest 98299 is not active and quest 99 is completed
  label: stopspread
  optional
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  accept 98299
  note: Offered only after the group quest Arugal's Folly (99), the end of the Dalar Dawnweaver chain. Shown only to players who finished it.

step "KILL 5 Haggard Refugees and 5 Sickly Refugees near the Greymane Wall; avoid elite patrols" when game is forever and quest 98299 is active
  label: stopspreadkill
  goto "Silverpine Forest" 47 82 radius=45 optional
  complete 98299 objective="Sickly Refugee"
  > Kill 5 Sickly Refugees
  complete 98299 objective="Haggard Refugee"
  > Kill 5 Haggard Refugees

step "TURN IN [Stop the Spread] to Dalar Dawnweaver" when (game is forever and quest 98299 is active) and quest 98299 is complete
  label: stopspreadturn
  goto "Silverpine Forest" 44.2 39.8 radius=20 optional
  turnin 98299

step "ACCEPT [Journey to Hillsbrad Foothills] from Apothecary Renferrel. Carry to Hillsbrad (Chapter 7)." when level >= 19 and quest 493 is not completed and quest 493 is not active
  label: book0063
  goto "Silverpine Forest" 42.8 40.9 radius=20 optional
  accept 493
]])
