ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 92415 "Remember That I Love You"
  quest 95189 "Crest of Lordaeron"
  quest 95195 "Bloodied Insignia"
  npc 466 "General Marcus Jonathan"
  npc 14450 "Orphan Matron Nightingale"
  npc 15991 "Lady Dena Kennedy"
  item 251270 "Blood-Stained Parchment"
  item 268535 "Bloodied Insignia"
  item 268579 "Crest of Lordaeron"

guide a-ruins-of-lordaeron
title: Ruins of Lordaeron (15-20)
group: Scorpio Dungeons
games: forever
faction: alliance
levels: 15-20
version: 2

step "About this guide"
  label: dq001
  > Ruins of Lordaeron, levels 15-20. Rebuilt for WoW Forever (guide version 2).
  > Quest steps come first. Accept what you want, then click past the rest. Steps for quests you do not have stay hidden.
  > Quests in this guide: [Remember That I Love You], [Crest of Lordaeron], [Bloodied Insignia].
  > Boss steps need a click after the kill.
  > This is a WoW Forever dungeon. Quest data comes from the Forever quest database; please report anything that is off.

step "Go to the Ruins of Lordaeron Dungeon entrance"
  label: dq002
  goto "Undercity" 72.31 11.40

step "Enter the Ruins of Lordaeron Dungeon with Your Group"
  label: s0001
  enter "Ruins of Lordaeron"
  > Our recommended route:
  > Head straight (East) after you zone.
  > Then down, (South).

step "KILL Witherfang"
  label: s0002
  > Witherfang patrols in the area East and slightly South of where you first zone in.
  > Kill adds before focusing on the boss.
  > Remove Leech Poison from the tank as it appears.

step "KILL The Baron"
  label: s0004
  > At the end of the first area (Straight South from the entrance).
  > He performs an AoE Cleave ability that is 360 degrees. Stay out of melee unless you need to be.
  > Also he will Knock the tank up into the air, if the tank does not have their back to a wall they will likely drop threat.

step "KILL The Abandoned"
  label: s0006
  > This boss is summoned from a statue in the Southwest corner of the map (West from The Baron).
  > First 3 waves of enemies will spawn and then The Abandoned will follow.
  > Kick or stun him when he casts Drain Life.

step "KILL Viktor the Vile"
  label: s0008
  > Near the south-western edge of the map there will be a fireplace that summons Viktor.
  > You will need to defeat 3 waves of enemies and then Viktor will spawn.
  > Let the tank get AoE threat and play smart. This can be a hard gauntlet to get through.
  > Remove Leech Poison from the tank as it appears.

step "KILL Bjork"
  label: s0010
  > Found on the Western side of the dungeon, to the North
  > Simple tank and spank with a knockback on the tank, place your back to a wall if you are tanking him.

step "KILL Rath'mael"
  label: s0012
  > Back towards the center of the dungeon, still on the Western side.
  > Kick or stun him to prevent his Flamestrike from going off.
  > There will also be Pulsing AoE damage coming from him affecting all players in melee range for the entire fight.

step "ACCEPT [Remember That I Love You] from Blood-Stained Parchment" when quest 92415 is not active and quest 92415 is not completed and level >= 15 and item 251270 >= 1
  label: dq003
  accept 92415
  > Use the Blood-Stained Parchment from your bags to start this quest.
  > Bring the Blood-Stained Letter to Orphan Matron Nightingale in Stormwind City.

step "ACCEPT [Crest of Lordaeron] from Crest of Lordaeron" when quest 95189 is not active and quest 95189 is not completed and level >= 15 and item 268579 >= 1
  label: dq004
  accept 95189
  > Use the Crest of Lordaeron from your bags to start this quest.
  > Return the Crest of Lordaeron to Lady Dena Kennedy in Stormwind City.

step "ACCEPT [Bloodied Insignia] from Bloodied Insignia" when quest 95195 is not active and quest 95195 is not completed and level >= 15 and item 268535 >= 1
  label: dq005
  accept 95195
  > Use the Bloodied Insignia from your bags to start this quest.
  > Collect 10 Bloodied Insignias and take them to General Marcus Jonathan in Stormwind City.

step "Leave Ruins of Lordaeron" when zone is "Ruins of Lordaeron"
  label: dq006
  leave "Ruins of Lordaeron"
  > Hearth or run out, then hand in your quests.

step "TURN IN [Crest of Lordaeron] to Lady Dena Kennedy" when quest 95189 is active
  label: dq007
  turnin 95189
  goto "Stormwind City" 68.00 28.90

step "TURN IN [Remember That I Love You] to Orphan Matron Nightingale" when quest 92415 is active
  label: dq008
  turnin 92415
  goto "Stormwind City" 56.31 53.99

step "TURN IN [Bloodied Insignia] to General Marcus Jonathan" when quest 95195 is active
  label: dq009
  turnin 95195
  goto "Stormwind City" 69.17 82.72
]])
