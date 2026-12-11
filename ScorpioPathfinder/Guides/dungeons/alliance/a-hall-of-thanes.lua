ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 96391 "Underground Map"
  quest 96393 "Old Ironforge Incursion"
  quest 96394 "The Restless Dead"
  quest 96395 "An Ancient Grudge"
  quest 96403 "Important Heirlooms"
  npc 2784 "King Magni Bronzebeard"
  npc 264936 "Earthseer Farsen"
  npc 264943 "Afadra Dunwall"
  npc 265002 "Ghostly Attendant"
  npc 265003 "Thom Filch"

guide a-hall-of-thanes
title: Hall of Thanes (15-25)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 15-25
version: 2

step "About this guide"
  label: dq001
  > The Hall of Thanes, levels 15-25. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [An Ancient Grudge], [The Restless Dead], [Important Heirlooms], [Old Ironforge Incursion].
  > Boss steps need a click after the kill.
  > This is a WoW Forever dungeon. Quest data comes from the Forever quest database; please report anything that is off.

step "ACCEPT [Old Ironforge Incursion] from Earthseer Farsen" when quest 96393 is not active and quest 96393 is not completed and level >= 9 and quest 96391 is completed
  label: dq002
  accept 96393
  goto "Dun Morogh" 64.87 58.47
  > Needs the earlier quest [Underground Map] done first. This step stays hidden until then.
  > Enter the Hall of Thanes beneath Old Ironforge and claim the Head of Durgen Dirgehammer.

step "ACCEPT [The Restless Dead] from Afadra Dunwall" when quest 96394 is not active and quest 96394 is not completed and level >= 10
  label: dq003
  accept 96394
  goto "Ironforge" 33.01 48.23
  > Kill 15 Enraged Apparitions, 10 Tormented Souls and put the spirit of Anvilmar to rest.

step "ACCEPT [Important Heirlooms] from Thom Filch" when quest 96403 is not active and quest 96403 is not completed and level >= 10
  label: dq004
  accept 96403
  goto "Ironforge" 31.40 45.40
  > Collect 8 Dwarven Heirlooms from the Hall of Thanes.

step "Go to the Hall of Thanes Dungeon entrance"
  label: dq005
  goto "Ironforge" 27.98 47.78

step "Enter the Hall of Thanes Dungeon with Your Group"
  label: s0001
  enter "The Hall of Thanes"
  > Quest items and kills you collect while clearing:
  > [Important Heirlooms] Dwarven Heirloom
  > [The Restless Dead] Enraged Apparition
  > [The Restless Dead] Tormented Soul

step "ACCEPT [An Ancient Grudge] from Ghostly Attendant" when quest 96395 is not active and quest 96395 is not completed and level >= 10
  label: dq006
  accept 96395

step "KILL Faldrim Anvilmar"
  label: s0002
  > He patrols around the middle of Anvilmar's Rest.
  > Clear trash around the boss before engaging.
  > Anvilmar's Curse will slow the tank's attacks, generating threat slower than normal.

step "KILL Faldrim Anvilmar for [An Ancient Grudge]" when quest 96395 is active
  label: dq007
  complete 96395

step "TURN IN [An Ancient Grudge] to Ghostly Attendant" when quest 96395 is active and quest 96395 is complete
  label: dq008
  turnin 96395

step "KILL Magmatus"
  label: s0004

step "KILL Dark Iron Summoner"
  label: s0005
  > Pull Magmatus away from the Summoner and the rest of the group can handle the Summoner.
  > Focus down the Dark Iron Summoner first.
  > Magmatus will cast Combust on random party members dealing heavy damage.
  > Magmatus also has a Fire Nova ability he uses periodically.

step "KILL Plunder"
  label: s0007
  > Knockback is the only mechanic in this fight, the tank should put their back to a wall.
  > Pull Plunder to a safe area so you don't get knocked into other enemies.
  > Decide a wall to gather at and stick to it for the fight.

step "KILL Dark Iron Looter"
  label: s0008
  > Clear the Dark Iron Looters around the room before engaging the boss.

step "KILL Lesser Stone Golem"
  label: s0009
  > Focus down the golems one by one.

step "KILL Durgen Dirgehammer"
  label: s0010
  > He will use an area of effect version of Fear.
  > Use stuns to manage fear.
  > The tank will be taking additional damage from Rend.

step "LOOT Durgen Dirgehammer's Head from Durgen Dirgehammer for [Old Ironforge Incursion]" when quest 96393 is active
  label: dq009
  complete 96393

step "FINISH quest kills and loot from the trash" when quest 96394 is active or quest 96403 is active
  label: dq010
  complete 96394 objective=1 when quest 96394 is active
  complete 96394 objective=2 when quest 96394 is active
  complete 96403 when quest 96403 is active
  > KILL Enraged Apparition [The Restless Dead]
  > KILL Tormented Soul [The Restless Dead]
  > LOOT Dwarven Heirloom [Important Heirlooms]
  > These drop from or are found among the regular mobs. Clears itself once every quest you have is done.

step "Leave The Hall of Thanes" when zone is "The Hall of Thanes"
  label: dq011
  leave "The Hall of Thanes"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Important Heirlooms] to Thom Filch" when quest 96403 is active and quest 96403 is complete
  label: dq012
  turnin 96403
  goto "Ironforge" 31.40 45.40

step "TURN IN [The Restless Dead] to Afadra Dunwall" when quest 96394 is active and quest 96394 is complete
  label: dq013
  turnin 96394
  goto "Ironforge" 33.01 48.23

step "TURN IN [Old Ironforge Incursion] to King Magni Bronzebeard" when quest 96393 is active and quest 96393 is complete
  label: dq014
  turnin 96393
  goto "Ironforge" 39.09 56.20
]])
