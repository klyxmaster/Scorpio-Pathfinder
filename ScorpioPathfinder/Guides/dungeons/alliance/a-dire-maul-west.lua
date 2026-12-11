ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 5518 "The Gordok Ogre Suit"
  quest 5528 "The Gordok Taste Test"
  quest 7461 "The Madness Within"
  quest 7462 "The Treasure of the Shen'dralar"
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
  npc 14322 "Stomper Kreeg"
  npc 14325 "Captain Kromcrush"
  npc 14338 "Knot Thimblejack"
  npc 14358 "Shen'dralar Ancient"
  npc 14368 "Lorekeeper Lydros"
  npc 14381 "Lorekeeper Javon"
  npc 14382 "Lorekeeper Mykos"
  npc 14383 "Lorekeeper Kildrath"
  npc 14463 "Daio the Decrepit"
  npc 14568 "Darkreaver's Fallen Charger"
  item 18401 "Foror's Compendium of Dragon Slaying"
  item 18513 "A Dull and Flat Elven Blade"

guide a-dire-maul-west
title: Dire Maul West (58-60)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 58-60
version: 2

step "About this guide"
  label: dq001
  > Dire Maul, levels 58-60. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [The Gordok Ogre Suit], [The Gordok Taste Test], [The Madness Within], [The Treasure of the Shen'dralar], [Garona: A Study on Stealth and Treachery] (class quest), [Codex of Defense] (class quest), [The Arcanist's Cookbook] (class quest), [The Light and How To Swing It] (class quest), [Harnessing Shadows] (class quest), [The Greatest Race of Hunters] (class quest), [Holy Bologna: What the Light Won't Tell You] (class quest), [Frost Shock and You] (class quest), [The Emerald Dream...] (class quest), [Foror's Compendium], [The Forging of Quel'Serrar], [The Prison's Bindings] (class quest), [Judgment and Redemption] (class quest), [Unfinished Gordok Business].
  > Boss steps need a click after the kill.

step "GET Bolt of Runecloth for [The Gordok Ogre Suit]" when quest 5518 is active
  label: dq002
  complete 5518 objective=1
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Rugged Leather for [The Gordok Ogre Suit]" when quest 5518 is active
  label: dq003
  complete 5518 objective=2
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "GET Rune Thread for [The Gordok Ogre Suit]" when quest 5518 is active
  label: dq004
  complete 5518 objective=3
  > Bring this with you. It comes from outside the dungeon (gathered, crafted, bought or from the Auction House).

step "click Door"
  label: s0001
  goto "Feralas" 60.32 30.16 radius=10
  > You need a Crescent Key to unlock this door.
  > This drops from Pusillin in the "Dire Maul - East" dungeon.

step "Enter the Dire Maul - West Dungeon with Your Group"
  label: s0002
  enter "Dire Maul"
  > Quest items and kills you collect while clearing:
  > [Judgment and Redemption] Blessed Arcanite Barding
  > [The Gordok Ogre Suit] Ogre Tannin
  > [The Prison's Bindings] Satyr Blood
  > [Unfinished Gordok Business] Gauntlet of Gordok Might

step "ACCEPT [The Gordok Ogre Suit] from Knot Thimblejack" when quest 5518 is not active and quest 5518 is not completed and level >= 56
  label: dq005
  accept 5518
  > Bring 4 Bolts of Runecloth, 8 Rugged Leather, 2 Rune Threads, and Ogre Tannin to Knot Thimblejack. He is currently chained inside the Gordok wing of Dire Maul.

step "ACCEPT [The Gordok Taste Test] from Stomper Kreeg" when quest 5528 is not active and quest 5528 is not completed and level >= 57
  label: dq006
  accept 5528

step "TURN IN [The Gordok Taste Test] to Stomper Kreeg" when quest 5528 is active
  label: dq007
  turnin 5528

step "ACCEPT [The Madness Within] from Shen'dralar Ancient" when quest 7461 is not active and quest 7461 is not completed and level >= 56
  label: dq008
  accept 7461
  > You must destroy the guardians surrounding the 5 Pylons that power the Prison of Immol'thar. Once the Pylons have powered down, the force field surrounding Immol'thar will have dissipated.

step "ACCEPT [The Treasure of the Shen'dralar] from Shen'dralar Ancient" when quest 7462 is not active and quest 7462 is not completed and level >= 56 and quest 7461 is completed
  label: dq009
  accept 7462
  > Return to the Athenaeum and find the Treasure of the Shen'dralar. Claim your reward!

step "TURN IN [The Treasure of the Shen'dralar] to Treasure of the Shen'dralar" when quest 7462 is active
  label: dq010
  turnin 7462

step "TURN IN [Garona: A Study on Stealth and Treachery] to Lorekeeper Kildrath" when quest 7498 is active
  label: dq011
  turnin 7498

step "TURN IN [Codex of Defense] to Lorekeeper Kildrath" when quest 7499 is active
  label: dq012
  turnin 7499

step "TURN IN [The Arcanist's Cookbook] to Lorekeeper Kildrath" when quest 7500 is active
  label: dq013
  turnin 7500

step "TURN IN [The Light and How To Swing It] to Lorekeeper Mykos" when quest 7501 is active
  label: dq014
  turnin 7501

step "TURN IN [Harnessing Shadows] to Lorekeeper Mykos" when quest 7502 is active
  label: dq015
  turnin 7502

step "TURN IN [The Greatest Race of Hunters] to Lorekeeper Mykos" when quest 7503 is active
  label: dq016
  turnin 7503

step "TURN IN [Holy Bologna: What the Light Won't Tell You] to Lorekeeper Javon" when quest 7504 is active
  label: dq017
  turnin 7504

step "TURN IN [Frost Shock and You] to Lorekeeper Javon" when quest 7505 is active
  label: dq018
  turnin 7505

step "TURN IN [The Emerald Dream...] to Lorekeeper Javon" when quest 7506 is active
  label: dq019
  turnin 7506

step "TURN IN [Foror's Compendium] to Lorekeeper Lydros" when quest 7507 is active
  label: dq020
  turnin 7507

step "TURN IN [The Forging of Quel'Serrar] to Lorekeeper Lydros" when quest 7508 is active
  label: dq021
  turnin 7508

step "ACCEPT [Unfinished Gordok Business] from Captain Kromcrush" when quest 7703 is not active and quest 7703 is not completed and level >= 56
  label: dq022
  accept 7703
  > Find the Gauntlet of Gordok Might and return it to Captain Kromcrush in Dire Maul.

step "KILL Tendris Warpwood"
  label: s0003
  > Clear all ancients in the area before engaging Tendris.
  > Melee should move away when it uses the "Trample" ability.
  > Range stand at max distance to avoid being hit with "Entangle".

step "KILL Magister Kalendris"
  label: s0005
  > Dispel "Shadow Word: Pain" when an ally is afflicted by it.
  > Interrupt his "Mind Blast" and "Mind Flay" spells when possible.
  > Use CC abilities on group members who are afflicted by "Dominate Mind".

step "KILL Tsu'zee"
  label: s0007
  > This will be a healing intensive encounter.
  > Dispel her "Blind" ability on allies when afflicted.

step "KILL Illyanna Ravenoak"
  label: s0009
  > The group should stand in melee range to avoid her abilities.
  > Kill Illyanna, then Ferra after.

step "KILL Immol'thar"
  label: s0011
  > He will use the "Eye of Immol'thar" ability during the encounter, spawning eye enemies around the room.
  > Designate a ranged attack to deal with them.
  > At 50% health, he will enrage, increasing his attack speed by 60%.
  > At this point, it will become a healing intensive encounter.

step "KILL Immol'thar for [The Madness Within]" when quest 7461 is active
  label: dq023
  complete 7461 objective=1

step "KILL Prince Tortheldrin"
  label: s0013
  > This is a healing intensive fight.
  > The tank should face their back to the wall to avoid being knocked back by his "Arcane Blast" ability.
  > When Arcane Blast is used, his aggro will reset, so it's best to stop DPS until the tank can establish aggro once more.

step "TALK to Prince Tortheldrin for [The Madness Within]" when quest 7461 is active
  label: dq024
  complete 7461 objective=2

step "TURN IN [The Madness Within] to Shen'dralar Ancient" when quest 7461 is active and quest 7461 is complete
  label: dq025
  turnin 7461

step "FINISH quest kills and loot from the trash" when quest 5518 is active or quest 7581 is active or quest 7647 is active or quest 7703 is active
  label: dq026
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
  label: dq027
  turnin 5518

step "ACCEPT [Foror's Compendium] from Foror's Compendium of Dragon Slaying" when quest 7507 is not active and quest 7507 is not completed and level >= 60 and item 18401 >= 1
  label: dq028
  accept 7507
  > Use the Foror's Compendium of Dragon Slaying from your bags to start this quest.
  > Return Foror's Compendium of Dragon Slaying to the Athenaeum.

step "ACCEPT [The Forging of Quel'Serrar] from A Dull and Flat Elven Blade" when quest 7508 is not active and quest 7508 is not completed and level >= 60 and quest 7507 is completed and item 18513 >= 1
  label: dq029
  accept 7508
  > Use the A Dull and Flat Elven Blade from your bags to start this quest.
  > Give the Dull and Flat Elven Blade to Lorekeeper Lydros.

step "TURN IN [Unfinished Gordok Business] to Captain Kromcrush" when quest 7703 is active and quest 7703 is complete
  label: dq030
  turnin 7703

step "Leave Dire Maul" when zone is "Dire Maul"
  label: dq031
  leave "Dire Maul"
  > Hearth or run out, then hand in your quests.

step "TURN IN [The Prison's Bindings] to Daio the Decrepit" when quest 7581 is active and quest 7581 is complete
  label: dq032
  turnin 7581
  goto "Blasted Lands" 34.13 50.14

step "TURN IN [Judgment and Redemption] to Darkreaver's Fallen Charger" when quest 7647 is active and quest 7647 is complete
  label: dq033
  turnin 7647
]])
