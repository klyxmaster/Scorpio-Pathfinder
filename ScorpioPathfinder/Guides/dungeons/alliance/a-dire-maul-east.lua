ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 5518 "The Gordok Ogre Suit"
  quest 5528 "The Gordok Taste Test"
  quest 7441 "Pusillin and the Elder Azj'Tordin"
  quest 7461 "The Madness Within"
  quest 7462 "The Treasure of the Shen'dralar"
  quest 7463 "Arcane Refreshment"
  quest 7488 "Lethtendris's Web"
  quest 7494 "Feathermoon Stronghold"
  quest 7498 "Garona: A Study on Stealth and Treachery"
  quest 7499 "Codex of Defense"
  quest 7500 "The Arcanist's Cookbook"
  quest 7501 "The Light and How To Swing It"
  quest 7502 "Harnessing Shadows"
  quest 7503 "The Greatest Race of Hunters"
  quest 7504 "Holy Bologna: What the Light Won't Tell You"
  quest 7505 "Frost Shock and You"
  quest 7506 "The Emerald Dream..."
  quest 7507 "Foror's Compendium"
  quest 7508 "The Forging of Quel'Serrar"
  quest 7581 "The Prison's Bindings"
  quest 7647 "Judgment and Redemption"
  quest 7703 "Unfinished Gordok Business"
  npc 7877 "Latronicus Moonspear"
  npc 14322 "Stomper Kreeg"
  npc 14325 "Captain Kromcrush"
  npc 14338 "Knot Thimblejack"
  npc 14355 "Azj'Tordin"
  npc 14358 "Shen'dralar Ancient"
  npc 14368 "Lorekeeper Lydros"
  npc 14381 "Lorekeeper Javon"
  npc 14382 "Lorekeeper Mykos"
  npc 14383 "Lorekeeper Kildrath"
  npc 14463 "Daio the Decrepit"
  npc 14568 "Darkreaver's Fallen Charger"
  item 18401 "Foror's Compendium of Dragon Slaying"
  item 18513 "A Dull and Flat Elven Blade"

guide a-dire-maul-east
title: Dire Maul East (58-60)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 58-60
version: 2

step "About this guide"
  label: dq001
  > Dire Maul, levels 58-60. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Lethtendris's Web], [Pusillin and the Elder Azj'Tordin], [The Gordok Ogre Suit], [The Gordok Taste Test], [The Treasure of the Shen'dralar], [Arcane Refreshment] (class quest), [Garona: A Study on Stealth and Treachery] (class quest), [Codex of Defense] (class quest), [The Arcanist's Cookbook] (class quest), [The Light and How To Swing It] (class quest), [Harnessing Shadows] (class quest), [The Greatest Race of Hunters] (class quest), [Holy Bologna: What the Light Won't Tell You] (class quest), [Frost Shock and You] (class quest), [The Emerald Dream...] (class quest), [Foror's Compendium], [The Forging of Quel'Serrar], [The Prison's Bindings] (class quest), [Judgment and Redemption] (class quest), [Unfinished Gordok Business].
  > Boss steps need a click after the kill.

step "ACCEPT [Lethtendris's Web] from Latronicus Moonspear" when quest 7488 is not active and quest 7488 is not completed and level >= 54 and quest 7494 is completed
  label: dq002
  accept 7488
  goto "Feralas" 30.38 46.17
  > Needs the earlier quest [Feathermoon Stronghold] done first. This step stays hidden until then.
  > Bring Lethtendris' Web to Latronicus Moonspear at the Feathermoon Stronghold in Feralas.

step "ACCEPT [Pusillin and the Elder Azj'Tordin] from Azj'Tordin" when quest 7441 is not active and quest 7441 is not completed and level >= 54
  label: dq003
  accept 7441
  goto "Feralas" 76.91 37.35
  > Travel to Dire Maul and locate the Imp, Pusillin. Convince Pusillin to give you Azj'Tordin's Book of Incantations through any means necessary.

step "GET Bolt of Runecloth for [The Gordok Ogre Suit]" when quest 5518 is active
  label: dq004
  complete 5518 objective=1
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Rugged Leather for [The Gordok Ogre Suit]" when quest 5518 is active
  label: dq005
  complete 5518 objective=2
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Rune Thread for [The Gordok Ogre Suit]" when quest 5518 is active
  label: dq006
  complete 5518 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "Enter the Dire Maul - East Dungeon with Your Group"
  label: s0001
  enter "Dire Maul"
  > Quest items and kills you collect while clearing:
  > [Judgment and Redemption] Blessed Arcanite Barding
  > [The Gordok Ogre Suit] Ogre Tannin
  > [The Prison's Bindings] Satyr Blood
  > [Unfinished Gordok Business] Gauntlet of Gordok Might

step "ACCEPT [The Gordok Ogre Suit] from Knot Thimblejack" when quest 5518 is not active and quest 5518 is not completed and level >= 56
  label: dq007
  accept 5518
  > Bring 4 Bolts of Runecloth, 8 Rugged Leather, 2 Rune Threads, and Ogre Tannin to Knot Thimblejack. He is currently chained inside the Gordok wing of Dire Maul.

step "ACCEPT [The Gordok Taste Test] from Stomper Kreeg" when quest 5528 is not active and quest 5528 is not completed and level >= 57
  label: dq008
  accept 5528

step "TURN IN [The Gordok Taste Test] to Stomper Kreeg" when quest 5528 is active
  label: dq009
  turnin 5528

step "ACCEPT [The Treasure of the Shen'dralar] from Shen'dralar Ancient" when quest 7462 is not active and quest 7462 is not completed and level >= 56 and quest 7461 is completed
  label: dq010
  accept 7462
  > Needs the earlier quest [The Madness Within] done first. This step stays hidden until then.
  > Return to the Athenaeum and find the Treasure of the Shen'dralar. Claim your reward!

step "TURN IN [The Treasure of the Shen'dralar] to Treasure of the Shen'dralar" when quest 7462 is active
  label: dq011
  turnin 7462

step "TURN IN [Garona: A Study on Stealth and Treachery] to Lorekeeper Kildrath" when quest 7498 is active
  label: dq012
  turnin 7498

step "TURN IN [Codex of Defense] to Lorekeeper Kildrath" when quest 7499 is active
  label: dq013
  turnin 7499

step "TURN IN [The Arcanist's Cookbook] to Lorekeeper Kildrath" when quest 7500 is active
  label: dq014
  turnin 7500

step "TURN IN [The Light and How To Swing It] to Lorekeeper Mykos" when quest 7501 is active
  label: dq015
  turnin 7501

step "TURN IN [Harnessing Shadows] to Lorekeeper Mykos" when quest 7502 is active
  label: dq016
  turnin 7502

step "TURN IN [The Greatest Race of Hunters] to Lorekeeper Mykos" when quest 7503 is active
  label: dq017
  turnin 7503

step "TURN IN [Holy Bologna: What the Light Won't Tell You] to Lorekeeper Javon" when quest 7504 is active
  label: dq018
  turnin 7504

step "TURN IN [Frost Shock and You] to Lorekeeper Javon" when quest 7505 is active
  label: dq019
  turnin 7505

step "TURN IN [The Emerald Dream...] to Lorekeeper Javon" when quest 7506 is active
  label: dq020
  turnin 7506

step "TURN IN [Foror's Compendium] to Lorekeeper Lydros" when quest 7507 is active
  label: dq021
  turnin 7507

step "TURN IN [The Forging of Quel'Serrar] to Lorekeeper Lydros" when quest 7508 is active
  label: dq022
  turnin 7508

step "ACCEPT [Unfinished Gordok Business] from Captain Kromcrush" when quest 7703 is not active and quest 7703 is not completed and level >= 56
  label: dq023
  accept 7703
  > Find the Gauntlet of Gordok Might and return it to Captain Kromcrush in Dire Maul.

step "KILL Pusillin"
  label: s0002
  > He drops the "Crescent Key" which is needed for progression in the dungeon.
  > To start, engaging him will cause 4 Wildspawn Imps to spawn.
  > AoE them down as quickly as possible.
  > Interrupt his "Fireball" ability when possible.
  > When he has the "Spirit of Runn Tum" buff, he has a 50% chance to reflect spells back to casters.

step "LOOT Book of Incantations from Pusillin for [Pusillin and the Elder Azj'Tordin]" when quest 7441 is active
  label: dq024
  complete 7441

step "KILL Lethtendris"
  label: s0004
  > Interrupt her "Void Bolt" when possible.
  > Mages and Druids should dispel "Curse of Tongues" and "Curse of Thorns" when group members are afflicted.
  > Kill her imp, Pimgib, then her after.

step "LOOT Lethtendris's Web from Lethtendris for [Lethtendris's Web]" when quest 7488 is active
  label: dq025
  complete 7488

step "KILL Hydrospawn"
  label: s0006
  > Kill the Hydrolings that spawn before focusing on the boss.

step "LOOT Hydrospawn Essence from Hydrospawn for [Arcane Refreshment]" when quest 7463 is active
  label: dq026
  complete 7463

step "TURN IN [Arcane Refreshment] to Lorekeeper Lydros" when quest 7463 is active and quest 7463 is complete
  label: dq027
  turnin 7463

step "KILL Zevrim Thornhoof"
  label: s0008
  > During the encounter, he will teleport random group members to his ritual and cast "Sacrifice" on them.
  > The target will need big heals to survive.
  > He will also use an AoE ability "Shadow Word: Pain" which should be dispelled as quickly as possible.

step "KILL Alzzin the Wildshaper"
  label: s0010
  > Clear all mobs as you go down the ramp, or they will aggro as adds when you begin the encounter.
  > During the encounter, Alzzin will shapeshift, dropping all established aggro.
  > Give the tank time to establish aggro before resuming DPS.
  > Cleanse the "Wither" spell he casts when possible.
  > When he casts "Wither" it can also be interrupted.

step "FINISH quest kills and loot from the trash" when quest 5518 is active or quest 7581 is active or quest 7647 is active or quest 7703 is active
  label: dq028
  complete 5518 objective=4 when quest 5518 is active
  complete 7581 when quest 7581 is active
  complete 7647 objective=2 when quest 7647 is active
  complete 7703 when quest 7703 is active
  > LOOT Ogre Tannin [The Gordok Ogre Suit]
  > LOOT Satyr Blood [The Prison's Bindings]
  > LOOT Blessed Arcanite Barding [Judgment and Redemption]
  > LOOT Gauntlet of Gordok Might [Unfinished Gordok Business]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "TURN IN [The Gordok Ogre Suit] to Knot Thimblejack" when quest 5518 is active and quest 5518 is complete
  label: dq029
  turnin 5518

step "ACCEPT [Foror's Compendium] from Foror's Compendium of Dragon Slaying" when quest 7507 is not active and quest 7507 is not completed and level >= 60 and item 18401 >= 1
  label: dq030
  accept 7507
  > Use the Foror's Compendium of Dragon Slaying from your bags to start this quest.
  > Return Foror's Compendium of Dragon Slaying to the Athenaeum.

step "ACCEPT [The Forging of Quel'Serrar] from A Dull and Flat Elven Blade" when quest 7508 is not active and quest 7508 is not completed and level >= 60 and quest 7507 is completed and item 18513 >= 1
  label: dq031
  accept 7508
  > Use the A Dull and Flat Elven Blade from your bags to start this quest.
  > Give the Dull and Flat Elven Blade to Lorekeeper Lydros.

step "TURN IN [Unfinished Gordok Business] to Captain Kromcrush" when quest 7703 is active and quest 7703 is complete
  label: dq032
  turnin 7703

step "Leave Dire Maul" when zone is "Dire Maul"
  label: dq033
  leave "Dire Maul"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Lethtendris's Web] to Latronicus Moonspear" when quest 7488 is active and quest 7488 is complete
  label: dq034
  turnin 7488
  goto "Feralas" 30.38 46.17

step "TURN IN [Pusillin and the Elder Azj'Tordin] to Azj'Tordin" when quest 7441 is active and quest 7441 is complete
  label: dq035
  turnin 7441
  goto "Feralas" 76.91 37.35

step "TURN IN [The Prison's Bindings] to Daio the Decrepit" when quest 7581 is active and quest 7581 is complete
  label: dq036
  turnin 7581
  goto "Blasted Lands" 34.13 50.14

step "TURN IN [Judgment and Redemption] to Darkreaver's Fallen Charger" when quest 7647 is active and quest 7647 is complete
  label: dq037
  turnin 7647
]])
