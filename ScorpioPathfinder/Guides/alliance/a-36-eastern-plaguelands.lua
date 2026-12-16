ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 5097 "All Along the Watchtowers"
  quest 3661 "Favored of Elune?"
  quest 978 "Moontouched Wildkin"
  quest 979 "Find Ranshalla"
  item 14619 "Skeletal Fragments"
  quest 92842 "A Cousin Abroad"
  quest 5537 "Skeletal Fragments"
  quest 5533 "Scholomance"
  quest 4986 "Glyphed Oaken Branch"
  quest 5253 "The Crystal of Zin-Malor"
  quest 98156 "Packaged Pristine Pelts"
  quest 1469 "Rhapsody's Tale"
  zone 1422 "Western Plaguelands"
  zone 1423 "Eastern Plaguelands"
  zone 1453 "Stormwind City"
  zone 1439 "Darkshore"
  zone 1452 "Winterspring"
  quest 5142 "Little Pamela"
  quest 5149 "Pamela's Doll"
  quest 5152 "Auntie Marlene"
  quest 5153 "A Strange Historian"
  quest 5154 "The Annals of Darrowshire"
  quest 5168 "Heroes of Darrowshire"
  quest 5181 "Villains of Darrowshire"
  quest 5206 "Marauders of Darrowshire"
  quest 5210 "Brother Carlin"
  quest 5211 "Defenders of Darrowshire"
  quest 5241 "Uncle Carlin"
  quest 5245 "Troubled Spirits of Kel'Theril"
  quest 5246 "Fragments of the Past"
  quest 5281 "The Restless Souls"
  quest 5503 "Argent Dawn Commission"
  quest 5542 "Demon Dogs"
  quest 5543 "Blood Tinged Skies"
  quest 5544 "Carrion Grubbage"
  quest 5601 "Sister Pamela"
  quest 5742 "Redemption"
  quest 5781 "Of Forgotten Memories"
  quest 5845 "Of Lost Honor"
  quest 5846 "Of Love and Family"
  quest 5941 "Return to Chromie"
  quest 6021 "Zaeldarr the Outcast"
  quest 6024 "Hameya's Plea"
  quest 6026 "That's Asking A Lot"
  quest 6030 "Duke Nicholas Zverenhoff"
  quest 6164 "Augustus' Receipt Book"
  quest 7790 "River Ends"
  quest 8152 "Rapid Escape"
  quest 9124 "Cryptstalker Armor Doesn't Make Itself..."
  quest 9126 "Bonescythe Digs"
  quest 9128 "The Elemental Equation"
  quest 9131 "Binding the Dreadnaught"
  quest 9136 "Savage Flora"
  quest 9141 "They Call Me \"The Rooster\""
  quest 97986 "Argent Arbiter"
  quest 97987 "Stormwind's High Order"
  quest 98109 "Bleeding Edge"
  item 12886 "Pamela's Doll's Head"
  item 12887 "Pamela's Doll's Left Side"
  item 12888 "Pamela's Doll's Right Side"
  item 13156 "Mystic Crystal"

guide a-36-eastern-plaguelands
title: Chapter 36: Eastern Plaguelands (56-59)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 56-59
version: 13
next: a-36a-hyjal
next-classic: a-37-silithus
next-forever: a-36a-hyjal

step "Ride northeast from Chillwind toward the Thondroril bridge." when zone is "Western Plaguelands"
  label: east_road
  goto "Western Plaguelands" 69.2 49.6 radius=20
  note: Follow the main road east past the farms. Turn north at the river before crossing to the eastern road.

step "ACCEPT [River Ends] from Fallen Skyborne." when game is forever and level >= 53 and quest 7790 is not active and quest 7790 is not completed
  label: river_start
  goto "Western Plaguelands" 70.09 44.07 radius=20 optional
  accept 7790
  note: Search the riverbank just north of the bridge. The same slope reads about 7.8, 55.5 on the Eastern Plaguelands map.

step "Follow the river north to Tirion Fordring's cottage." when (quest 5542 is not active and quest 5542 is not completed) or (quest 5543 is not active and quest 5543 is not completed) or (quest 5544 is not active and quest 5544 is not completed)
  label: book1897
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 when game is classic
  note: Stay on the eastern bank. Look for the cottage above the river.

step "ACCEPT [Demon Dogs] from Tirion Fordring." when quest 5542 is not active and quest 5542 is not completed
  label: book1898
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  accept 5542
  note: Take all three hunts before you leave.

step "ACCEPT [Blood Tinged Skies] from Tirion Fordring." when quest 5543 is not active and quest 5543 is not completed
  label: book1899
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  accept 5543

step "ACCEPT [Carrion Grubbage] from Tirion Fordring." when quest 5544 is not active and quest 5544 is not completed
  label: book1900
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  accept 5544

step "TURN IN [River Ends] to the Argent Wayfinder." when game is forever and level >= 53 and quest 7790 is active
  label: river_end
  goto "Eastern Plaguelands" 4.03 33.03 radius=20 optional
  turnin 7790
  note: Search the river below the falls north of the cottage for the quest object.

step "ACCEPT [Rapid Escape] from the Argent Wayfinder." when game is forever and level >= 53 and quest 8152 is not active and quest 8152 is not completed and quest 7790 is completed
  label: rapid_start
  goto "Eastern Plaguelands" 4.03 33.03 radius=20 optional
  accept 8152
  note: Carry the clues to Light's Hope Chapel.

step "Hunt south along the river, then east toward Darrowshire." when (quest 5542 is active and quest 5542 is not complete) or (quest 5543 is active and quest 5543 is not complete)
  label: book1918
  goto "Eastern Plaguelands" 14.1 66.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 17.5 78.2 radius=20 optional when game is classic
  complete 5542 objective=1 when quest 5542 is active
  > KILL 20 Plaguehound Runts.
  complete 5543 when quest 5543 is active
  > KILL 30 Plaguebats.
  note: Continue east across the southern fields for more spawns. Loot Carrion Grubs along the way. Avoid the Horde camp at the Marris Stead.

step "TURN IN [Little Pamela] to Pamela Redpath." when quest 5142 is active
  label: book1913
  goto "Eastern Plaguelands" 31.13 77.98 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.4 90.8 radius=20 optional when game is classic
  turnin 5142
  note: Look inside the southwestern house in Darrowshire.

step "TURN IN [Sister Pamela] to Pamela Redpath." when quest 5601 is active
  label: sister
  goto "Eastern Plaguelands" 31.13 77.98 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.4 90.8 radius=20 optional when game is classic
  turnin 5601

step "ACCEPT [Pamela's Doll] from Pamela Redpath." when quest 5149 is not active and quest 5149 is not completed and (quest 5142 is completed or quest 5601 is completed)
  label: book1914
  goto "Eastern Plaguelands" 31.13 77.98 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.4 90.8 radius=20 optional when game is classic
  accept 5149
  note: Search the three houses east of Pamela. The pieces can swap houses. Clear each ghost before the next pickup.

step "Search the houses east of Pamela for all three pieces." when quest 5149 is active and quest 5149 is not complete and item 12885 < 1
  label: doll_parts
  goto "Eastern Plaguelands" 32.6 79.4 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 38.1 92.4 radius=20 optional when game is classic
  collect 12886 count=1 for=5149
  > LOOT the doll's head.
  collect 12887 count=1 for=5149
  > LOOT the left side.
  collect 12888 count=1 for=5149
  > LOOT the right side.
  note: Check the floor and upper landing, then the next house east and the house north of it. Search beside furniture.

step "Combine the three pieces in your bags." when quest 5149 is active and quest 5149 is not complete
  label: book1915
  goto "Eastern Plaguelands" 31.13 77.98 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.4 90.8 radius=20 optional when game is classic
  use 12886
  complete 5149
  > USE the head to assemble Pamela's Doll.

step "TURN IN [Pamela's Doll] to Pamela Redpath." when quest 5149 is active
  label: book1916
  goto "Eastern Plaguelands" 31.13 77.98 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.4 90.8 radius=20 optional when game is classic
  turnin 5149

step "ACCEPT [Uncle Carlin] from Pamela Redpath." when quest 5241 is not active and quest 5241 is not completed and quest 5149 is completed
  label: book1917
  goto "Eastern Plaguelands" 31.13 77.98 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.4 90.8 radius=20 optional when game is classic
  accept 5241

step "ACCEPT [Auntie Marlene] from Pamela Redpath." when quest 5152 is not active and quest 5152 is not completed and quest 5149 is completed
  label: book1917a
  goto "Eastern Plaguelands" 31.13 77.98 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 36.4 90.8 radius=20 optional when game is classic
  accept 5152
  note: Keep this for the return through Sorrow Hill.

step "Hunt northeast toward the road to the chapel." when (quest 5542 is active and quest 5542 is not complete) or (quest 5544 is active and quest 5544 is not complete)
  label: book1910
  goto "Eastern Plaguelands" 49.8 49.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 57.2 59.3 radius=20 optional when game is classic
  complete 5542 objective=2 when quest 5542 is active
  > KILL 5 Plaguehounds.
  complete 5544 when quest 5544 is active
  collect 13853 count=15 for=5544 when quest 5544 is active
  > LOOT 15 Slabs of Carrion Worm Meat from Carrion Grubs.
  note: Skirt the scar and the ruins of Corin's Crossing. Save the Frenzied Plaguehounds for the northern loop.

step "Follow the road east into Light's Hope Chapel." when zone is "Eastern Plaguelands"
  label: book1901
  goto "Eastern Plaguelands" 70.89 48.21 radius=20 when game is forever
  goto "Eastern Plaguelands" 80.6 57.8 radius=20 when game is classic
  note: SKIP [Establishing New Outposts]. It requires tower PvP. Keep any Argent Dawn materials you loot.

step "TURN IN [Rapid Escape] to the Argent Medic." when game is forever and level >= 53 and quest 8152 is active
  label: rapid_end
  goto "Eastern Plaguelands" 70.89 48.21 radius=20 optional
  turnin 8152

step "ACCEPT [Argent Arbiter] from the Argent Medic." when game is forever and level >= 53 and quest 97986 is not active and quest 97986 is not completed and quest 8152 is completed
  label: arbiter_start
  goto "Eastern Plaguelands" 70.89 48.21 radius=20 optional
  accept 97986
  note: The second medic is northwest of Blackwood Lake. You will visit the camp after the northern hunts.

step "ACCEPT [That's Asking A Lot] from Smokey LaRue." when quest 6026 is not active and quest 6026 is not completed and item 12359 >= 2 and item 11128 >= 1 and item 10562 >= 8 and item 10560 >= 8
  label: smokey
  optional
  goto "Eastern Plaguelands" 70.88 48.43 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 80.6 58 radius=20 optional when game is classic
  accept 6026
  note: Optional. Spend the crafted materials only if you want the reward.

step "TURN IN [That's Asking A Lot] to Smokey LaRue." when quest 6026 is active and quest 6026 is complete
  label: smokey_end
  goto "Eastern Plaguelands" 70.88 48.43 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 80.6 58 radius=20 optional when game is classic
  turnin 6026
  note: SKIP [When Smokey Sings, I Get Violent]. Elite quest.

step "LEARN the Light's Hope Chapel flight path from Khaelyn Steelwing."
  label: book1902
  goto "Eastern Plaguelands" 71.81 49.6 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.6 59.3 radius=20 optional when game is classic
  taxi "Light's Hope Chapel"
  note: Look for the gryphon master on the Alliance side. SKIP [That's Asking A Lot] if you lack Smokey's crafted supplies.

step "TURN IN [Duke Nicholas Zverenhoff] to Duke Nicholas Zverenhoff." when quest 6030 is active
  label: book1903
  goto "Eastern Plaguelands" 71.63 50.09 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.4 59.8 radius=20 optional when game is classic
  turnin 6030

step "ACCEPT [Argent Dawn Commission] from Duke Nicholas Zverenhoff." when quest 5503 is not active and quest 5503 is not completed and quest 5401 is not active and quest 5401 is not completed and quest 5405 is not active and quest 5405 is not completed and item 12846 < 1
  label: commission
  optional
  goto "Eastern Plaguelands" 71.63 50.09 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.4 59.8 radius=20 optional when game is classic
  accept 5503
  note: Equip the trinket to collect Scourgestones. If you already have another commission, continue.

step "TURN IN [Argent Dawn Commission] to Duke Nicholas Zverenhoff." when quest 5503 is active
  label: commission_end
  goto "Eastern Plaguelands" 71.63 50.09 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.4 59.8 radius=20 optional when game is classic
  turnin 5503
  note: Equip the Argent Dawn Commission before hunting undead. SKIP the repeatable Scourgestone exchanges unless you want reputation.

step "TURN IN [Uncle Carlin] to Carlin Redpath." when quest 5241 is active
  label: book1921
  goto "Eastern Plaguelands" 71.7 50.04 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  turnin 5241

step "ACCEPT [Defenders of Darrowshire] from Carlin Redpath." when quest 5211 is not active and quest 5211 is not completed and quest 5241 is completed
  label: book1922
  goto "Eastern Plaguelands" 71.7 50.04 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  accept 5211
  note: Speak to each spirit immediately. Save Bone Fragments, Crypt Fiend Parts, Cores of Elements, Dark Iron Scraps and Savage Fronds for your return.

step "ACCEPT [Zaeldarr the Outcast] from Caretaker Alen." when quest 6021 is not active and quest 6021 is not completed and level >= 50
  label: book1905
  goto "Eastern Plaguelands" 69.93 53.72 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 79.6 63.9 radius=20 optional when game is classic
  accept 6021
  note: Take the first [The Restless Souls] delivery below; only the follow-up requires Stratholme. Save the Undercroft for the return from Tirion.

step "ACCEPT [The Restless Souls] from Caretaker Alen." when level >= 55 and quest 5281 is not active and quest 5281 is not completed and quest 5282 is not active and quest 5282 is not completed
  label: cp19_restless_accept
  goto "Eastern Plaguelands" 69.93 53.72 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 79.6 63.9 radius=20 optional when game is classic
  accept 5281
  note: Find Egan in Terrordale on the existing western circuit. No dungeon entry is needed.

step "Free Darrowshire Spirits northwest of the chapel." when quest 5211 is active and quest 5211 is not complete
  label: book1926
  goto "Eastern Plaguelands" 67.8 43.3 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 77.2 52.3 radius=20 optional when game is classic
  complete 5211
  > TALK to 15 freed Darrowshire Spirits.
  note: Kill Diseased Flayers one at a time. Speak to each spirit before it vanishes. More Flayers patrol north toward the mill.

step "Hunt Frenzied Plaguehounds north of Blackwood Lake." when quest 5542 is active and quest 5542 is not complete
  label: book1925
  goto "Eastern Plaguelands" 49.6 28.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 57 35.9 radius=20 optional when game is classic
  complete 5542 objective=3
  > KILL 5 Frenzied Plaguehounds.
  note: These are the large northern hounds. Check all three counters before leaving.

step "TURN IN [Argent Arbiter] to the second Argent Medic." when game is forever and level >= 53 and quest 97986 is active
  label: arbiter_end
  goto "Eastern Plaguelands" 40.5 35.35 radius=20 optional
  turnin 97986
  note: Look in the field camp northwest of the lake.

step "ACCEPT [Bleeding Edge] from the Argent Medic." when game is forever and level >= 53 and quest 98109 is not active and quest 98109 is not completed and quest 97986 is completed
  label: bleed_start
  goto "Eastern Plaguelands" 40.5 35.35 radius=20 optional
  accept 98109
  note: Visit Adon on the later trip to Northdale.

step "TURN IN [The Restless Souls] to Egan." when quest 5281 is active
  label: egan
  goto "Eastern Plaguelands" 11.36 26.60 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 14.4 33.7 radius=20 optional when game is classic
  turnin 5281
  note: SKIP the second [The Restless Souls]. It requires Stratholme.

step "ACCEPT [Augustus' Receipt Book] from Augustus the Touched." when quest 6164 is not active and quest 6164 is not completed and level >= 50
  label: augustus
  goto "Eastern Plaguelands" 11.32 26.37 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 14.4 33.5 radius=20 optional when game is classic
  accept 6164
  note: Follow the west side of Plaguewood to Terrordale. Find Augustus inside the house with Egan. SKIP Egan's [The Restless Souls]. Dungeon quest.

step "Search upstairs in the ruined inn to the east." when quest 6164 is active and quest 6164 is not complete
  label: augustus_loot
  goto "Eastern Plaguelands" 14 24.2 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 17.4 31.1 radius=20 optional when game is classic
  complete 6164
  > LOOT Augustus' Receipt Book.
  note: Use the stairs and check the upper floor. Return by the same stairs.

step "TURN IN [Augustus' Receipt Book] to Augustus the Touched." when quest 6164 is active
  label: augustus_end
  goto "Eastern Plaguelands" 11.32 26.37 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 14.4 33.5 radius=20 optional when game is classic
  turnin 6164

step "Ride south to the cottage above the river." when quest 5542 is complete or quest 5543 is complete or quest 5544 is complete
  label: book1931
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 when game is classic

step "TURN IN [Demon Dogs] to Tirion Fordring." when quest 5542 is active
  label: book1932
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  turnin 5542

step "TURN IN [Blood Tinged Skies] to Tirion Fordring." when quest 5543 is active
  label: book1933
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  turnin 5543

step "TURN IN [Carrion Grubbage] to Tirion Fordring." when quest 5544 is active and quest 5544 is complete
  label: book1934
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  turnin 5544

step "ACCEPT [Redemption] from Tirion Fordring." when quest 5742 is not active and quest 5742 is not completed and quest 5542 is completed and quest 5543 is completed and quest 5544 is completed
  label: book1935
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  accept 5742

step "Sit beside Tirion Fordring and listen to his story." when quest 5742 is active and quest 5742 is not complete
  label: a36_tirion_story
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  complete 5742
  note: Dismount and type /sit beside Tirion. Speak to him and follow his dialogue until the quest is ready to turn in.

step "TURN IN [Redemption] to Tirion Fordring." when quest 5742 is active and quest 5742 is complete
  label: book1936
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  turnin 5742

step "ACCEPT [Of Forgotten Memories] from Tirion Fordring." when quest 5781 is not active and quest 5781 is not completed and quest 5742 is completed
  label: book1936a
  optional
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  accept 5781
  note: Optional ambush. If you cannot handle several dwarves, leave this chain for later and press Next.

step "Ride south to the Undercroft. Enter the mausoleum." when (quest 6021 is active and quest 6021 is not complete) or (quest 6024 is not active and quest 6024 is not completed and (game is classic or level >= 54))
  label: crypt_in
  goto "Eastern Plaguelands" 23.1 73.4 radius=20 when game is forever
  goto "Eastern Plaguelands" 27.5 85.7 radius=20 when game is classic
  note: Find the descending stairs inside. Leave the dirt mounds outside untouched.

step "Go down the stairs and follow the passage to the lower chamber." when (quest 6021 is active and quest 6021 is not complete) or (quest 6024 is not active and quest 6024 is not completed and (game is classic or level >= 54))
  label: crypt_stairs
  goto "Eastern Plaguelands" 23.1 73.8 radius=20 when game is forever
  goto "Eastern Plaguelands" 27.5 86.2 radius=20 when game is classic
  note: The arrow cannot distinguish floors. Stay inside and descend to the trolls.

step "ACCEPT [Hameya's Plea] from the Torn Scroll." when quest 6024 is not active and quest 6024 is not completed and level >= 54
  label: book1912a
  goto "Eastern Plaguelands" 22.9 73 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 27.3 85.3 radius=20 optional when game is classic
  accept 6024
  note: Look on the floor in the bottom room. The key drops far to the north.

step "Clear the lower chamber and kill Zaeldarr the Outcast." when quest 6021 is active and quest 6021 is not complete
  label: book1912
  goto "Eastern Plaguelands" 23.04 72.64 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 27.5 84.9 radius=20 optional when game is classic
  complete 6021
  > LOOT Zaeldarr's Head.
  note: Pull the other undead into the passage first. Check the floor for the Torn Scroll before leaving.

step "Retrace the passage and climb the stairs to daylight."
  label: crypt_out
  requires: crypt_in
  goto "Eastern Plaguelands" 23.1 73.4 radius=20 when game is forever
  goto "Eastern Plaguelands" 27.5 85.7 radius=20 when game is classic
  note: Go behind the mausoleum to find the two mounds.

step "Open the Loose Dirt Mound behind the mausoleum." when quest 5781 is active and quest 5781 is not complete
  label: book1936c
  goto "Eastern Plaguelands" 23.8 74.5 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 28.3 87 radius=20 optional when game is classic
  complete 5781
  > KILL Mercutio Filthgorger and LOOT Taelan's Hammer.
  note: The other mound is for Hameya. Clear the area first. If overwhelmed, retreat and press Next to defer the chain.

step "TURN IN [Of Forgotten Memories] to Tirion Fordring." when quest 5781 is active and quest 5781 is complete
  label: book1936d
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  turnin 5781

step "ACCEPT [Of Lost Honor] from Tirion Fordring." when quest 5845 is not active and quest 5845 is not completed and quest 5781 is completed
  label: book1936e
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  accept 5845

step "Take the northern road around Plaguewood toward Northpass Tower." when ((quest 5845 is active and quest 5845 is not complete) or (quest 6024 is active and quest 6024 is not complete) or (quest 98109 is active and game is forever) or quest 5245 is complete or quest 5246 is complete) and zone is "Eastern Plaguelands"
  label: north_road
  goto "Eastern Plaguelands" 40.5 35.35 radius=20 when game is forever
  goto "Eastern Plaguelands" 46.9 43.5 radius=20 when game is classic
  note: Pass the Argent field camp northwest of Blackwood Lake. Avoid the Stratholme gate.

step "TURN IN [Troubled Spirits of Kel'Theril] to Aurora Skycaller." when quest 5245 is active and quest 5245 is complete
  label: book1904
  goto "Eastern Plaguelands" 46.48 16.03 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 53.5 22 radius=20 optional when game is classic
  turnin 5245
  note: SKIP [Fragments of the Past] on this circuit. The writings require a separate Azshara trip to the Temple of Zin-Malor.

step "TURN IN [Fragments of the Past] to Aurora Skycaller." when quest 5246 is active and quest 5246 is complete
  label: aurora_back
  goto "Eastern Plaguelands" 46.48 16.03 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 53.5 22 radius=20 optional when game is classic
  turnin 5246
  note: SKIP the next [Fragments of the Past]. Elite quest.

step "TURN IN [Bleeding Edge] to Adon." when game is forever and level >= 53 and quest 98109 is active
  label: bleed_end
  goto "Eastern Plaguelands" 50.9 11.5 radius=20 optional
  turnin 98109
  note: Stay on the road to Quel'Thalas northwest of Northdale. Stop at Adon before the lodge.

step "ACCEPT [Stormwind's High Order] from Adon." when game is forever and level >= 53 and quest 97987 is not active and quest 97987 is not completed and quest 98109 is completed
  label: order_start
  goto "Eastern Plaguelands" 50.9 11.5 radius=20 optional
  accept 97987
  note: Keep this until the Stormwind harbor trip.

step "Follow the trail into Zul'Mashar. Find Infiltrator Hameya." when quest 6024 is active and quest 6024 is not complete
  label: book1904a
  goto "Eastern Plaguelands" 61.82 10.96 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 70.5 16.4 radius=20 optional when game is classic
  complete 6024
  collect 15767 count=1 for=6024
  > KILL Hameya and LOOT Hameya's Key.
  note: Watch the graveyard patrol. Clear a retreat path and pull him away from the other trolls. Return down the trail.

step "Search the water at Northdale." when quest 5845 is active and quest 5845 is not complete
  label: book1936f
  goto "Eastern Plaguelands" 62.5 26.8 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 71.3 34 radius=20 optional when game is classic
  complete 5845
  > LOOT the Symbol of Lost Honor.
  note: Dive into the pool beside the ruins. Look for the banner below the surface.

step "TURN IN [Defenders of Darrowshire] to Carlin Redpath." when quest 5211 is active and quest 5211 is complete
  label: book1930
  goto "Eastern Plaguelands" 71.7 50.04 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  turnin 5211
  note: SKIP [Heroes of Darrowshire] if offered. It requires an elite area in Hearthglen.

step "ACCEPT [Bonescythe Digs] from Rohan the Assassin." when quest 9126 is not active and quest 9126 is not completed and level >= 55 and rep 529 >= friendly and item 22526 >= 30
  label: book1907
  optional
  goto "Eastern Plaguelands" 71.62 48.9 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.4 58.5 radius=20 optional when game is classic
  accept 9126
  note: Optional first turn-in. Bring 30 Bone Fragments in your bags. Press Next to keep them.

step "TURN IN [Bonescythe Digs] to Rohan the Assassin." when quest 9126 is active and quest 9126 is complete
  label: book1928
  goto "Eastern Plaguelands" 71.62 48.9 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.4 58.5 radius=20 optional when game is classic
  turnin 9126
  note: SKIP [Bone Fragments]. Repeatable material exchange.

step "ACCEPT [Cryptstalker Armor Doesn't Make Itself...] from Huntsman Leopold." when quest 9124 is not active and quest 9124 is not completed and level >= 55 and rep 529 >= friendly and item 22525 >= 30
  label: book1906
  optional
  goto "Eastern Plaguelands" 71.69 48.95 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 58.6 radius=20 optional when game is classic
  accept 9124
  note: Optional first turn-in. Bring 30 Crypt Fiend Parts in your bags. Press Next to keep them.

step "TURN IN [Cryptstalker Armor Doesn't Make Itself...] to Huntsman Leopold." when quest 9124 is active and quest 9124 is complete
  label: book1927
  goto "Eastern Plaguelands" 71.69 48.95 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 58.6 radius=20 optional when game is classic
  turnin 9124
  note: SKIP [Crypt Fiend Parts]. Repeatable material exchange.

step "ACCEPT [The Elemental Equation] from Archmage Angela Dosantos." when quest 9128 is not active and quest 9128 is not completed and level >= 55 and rep 529 >= friendly and item 22527 >= 30
  label: book1908
  optional
  goto "Eastern Plaguelands" 71.7 48.69 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 58.3 radius=20 optional when game is classic
  accept 9128
  note: Optional first turn-in. Bring 30 Core of Elements in your bags. Press Next to keep them.

step "TURN IN [The Elemental Equation] to Archmage Angela Dosantos." when quest 9128 is active and quest 9128 is complete
  label: book1929
  goto "Eastern Plaguelands" 71.7 48.69 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 58.3 radius=20 optional when game is classic
  turnin 9128
  note: SKIP [Core of Elements]. Repeatable material exchange.

step "ACCEPT [Binding the Dreadnaught] from Korfax, Champion of the Light." when quest 9131 is not active and quest 9131 is not completed and level >= 55 and rep 529 >= friendly and item 22528 >= 30
  label: scraps
  optional
  goto "Eastern Plaguelands" 71.95 48.51 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.8 58.1 radius=20 optional when game is classic
  accept 9131
  note: Optional first turn-in. Bring 30 Dark Iron Scraps in your bags. Press Next to keep them.

step "TURN IN [Binding the Dreadnaught] to Korfax, Champion of the Light." when quest 9131 is active and quest 9131 is complete
  label: scraps_end
  goto "Eastern Plaguelands" 71.95 48.51 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.8 58.1 radius=20 optional when game is classic
  turnin 9131
  note: SKIP [Dark Iron Scraps]. Repeatable material exchange.

step "ACCEPT [Savage Flora] from Rayne." when quest 9136 is not active and quest 9136 is not completed and level >= 55 and rep 529 >= friendly and item 22529 >= 30
  label: flora
  optional
  goto "Eastern Plaguelands" 71.42 49.34 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.2 59 radius=20 optional when game is classic
  accept 9136
  note: Optional first turn-in. Bring 30 Savage Fronds in your bags. Press Next to keep them.

step "TURN IN [Savage Flora] to Rayne." when quest 9136 is active and quest 9136 is complete
  label: flora_end
  goto "Eastern Plaguelands" 71.42 49.34 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.2 59 radius=20 optional when game is classic
  turnin 9136
  note: SKIP [Savage Fronds]. Repeatable material exchange.

step "ACCEPT [They Call Me \"The Rooster\"] from Dispatch Commander Metz." when quest 9141 is not active and quest 9141 is not completed and level >= 55 and item 12844 >= 1
  label: metz
  optional
  goto "Eastern Plaguelands" 71.3 48 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.1 57.5 radius=20 optional when game is classic
  accept 9141
  note: Optional. Only trade a spare Argent Dawn Valor Token. Press Next to keep it.

step "TURN IN [They Call Me \"The Rooster\"] to Dispatch Commander Metz." when quest 9141 is active and quest 9141 is complete
  label: metz_end
  goto "Eastern Plaguelands" 71.3 48 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.1 57.5 radius=20 optional when game is classic
  turnin 9141
  note: SKIP [Craftsman's Writ]. Profession work orders.

step "TURN IN [Zaeldarr the Outcast] to Caretaker Alen." when quest 6021 is active and quest 6021 is complete
  label: book1920
  goto "Eastern Plaguelands" 69.93 53.72 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 79.6 63.9 radius=20 optional when game is classic
  turnin 6021
  note: SKIP [The Dread Citadel - Naxxramas] and [Echoes of War]. Both require raid progression.

step "ACCEPT [The Restless Souls] from Caretaker Alen." when level >= 55 and quest 5281 is not active and quest 5281 is not completed and quest 5282 is not active and quest 5282 is not completed
  label: cp19_restless_retry
  goto "Eastern Plaguelands" 69.93 53.72 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 79.6 63.9 radius=20 optional when game is classic
  accept 5281
  note: Find Egan in Terrordale before leaving the region. No dungeon entry is needed.

step "TURN IN [The Restless Souls] to Egan." when quest 5281 is active
  label: cp19_restless_return
  goto "Eastern Plaguelands" 11.36 26.60 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 14.4 33.7 radius=20 optional when game is classic
  turnin 5281
  note: SKIP the second [The Restless Souls]. It requires Stratholme.

step "TURN IN [Hameya's Plea] to the Mound of Dirt." when quest 6024 is active and quest 6024 is complete
  label: book1936b
  goto "Eastern Plaguelands" 23.6 73.8 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 28.1 86.2 radius=20 optional when game is classic
  turnin 6024
  note: Use the mound by the broken cart behind the mausoleum. The nearby Loose Dirt Mound triggers Tirion's ambush.

step "TURN IN [Of Lost Honor] to Tirion Fordring." when quest 5845 is active and quest 5845 is complete
  label: book1936g
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  turnin 5845

step "ACCEPT [Of Love and Family] from Tirion Fordring." when quest 5846 is not active and quest 5846 is not completed and quest 5845 is completed
  label: book1936h
  goto "Eastern Plaguelands" 5.13 35.57 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 7.6 43.7 radius=20 optional when game is classic
  accept 5846
  note: Leave by the river and cross west into the Western Plaguelands.

step "TURN IN [Of Love and Family] to Artist Renfray." when quest 5846 is active
  label: book1936i
  goto "Western Plaguelands" 65.77 75.37 radius=20 optional
  turnin 5846
  note: Cross to the island of Caer Darrow and find the artist outside. SKIP the next [Of Love and Family]. It requires Stratholme.

step "TURN IN [Auntie Marlene] to Marlene Redpath." when quest 5152 is active
  label: book1936k
  goto "Western Plaguelands" 49.2 78.6 radius=20 optional
  turnin 5152
  note: Accept [A Strange Historian] below. Approach the graveyard carefully and avoid elite patrols.

step "ACCEPT [A Strange Historian] from Marlene Redpath." when quest 5152 is completed and level >= 50 and quest 5153 is not active and quest 5153 is not completed
  label: a36_marlene_ring
  goto "Western Plaguelands" 49.17 78.56 radius=20 optional
  accept 5153

step "Search Joseph Redpath's Monument in the graveyard." when quest 5153 is active and quest 5153 is not complete
  label: book1936m
  goto "Western Plaguelands" 49.7 76.8 radius=20 optional
  complete 5153
  > LOOT Joseph's Wedding Ring.
  note: Continue only if you already have this quest and can safely reach Chromie.

step "TURN IN [A Strange Historian] to Chromie upstairs in the Andorhal inn." when quest 5153 is active and quest 5153 is complete
  label: book1936n
  goto "Western Plaguelands" 39.45 66.76 radius=20 optional
  turnin 5153
  note: Approach along the western edge. Avoid the elite patrols near the center.

step "ACCEPT [The Annals of Darrowshire] from Chromie." when quest 5154 is not active and quest 5154 is not completed and quest 5153 is completed
  label: book1936o
  goto "Western Plaguelands" 39.45 66.76 radius=20 optional
  accept 5154

step "Inspect the Musty Tomes inside Andorhal town hall." when quest 5154 is active and quest 5154 is not complete
  label: book1936p
  goto "Western Plaguelands" 43.5 69.5 radius=20 optional
  complete 5154
  > LOOT the Annals of Darrowshire.
  note: Wrong books summon enemies. Clear a safe exit before opening one.

step "TURN IN [The Annals of Darrowshire] to Chromie upstairs in the inn." when quest 5154 is active and quest 5154 is complete
  label: book1936q
  goto "Western Plaguelands" 39.45 66.76 radius=20 optional
  turnin 5154

step "ACCEPT [Brother Carlin] from Chromie." when quest 5210 is not active and quest 5210 is not completed and quest 5154 is completed
  label: book1936r
  goto "Western Plaguelands" 39.45 66.76 radius=20 optional
  accept 5210

step "GO TO Bibilfaz Featherwhistle at Chillwind Camp." when (quest 5210 is active or quest 5181 is active or quest 5168 is complete or quest 5206 is active or (quest 5210 is completed and quest 5181 is not active and quest 5181 is not completed) or (quest 5168 is completed and quest 5181 is completed and quest 5206 is not active and quest 5206 is not completed) or (quest 5206 is completed and quest 5941 is not active and quest 5941 is not completed)) and zone is "Western Plaguelands"
  label: book1936s
  goto "Western Plaguelands" 42.93 85.06 radius=20

step "FLY to Light's Hope Chapel."
  label: carlin_flight
  requires: book1936s
  fly "Light's Hope Chapel" when zone is not "Eastern Plaguelands"
  enter "Eastern Plaguelands"

step "TURN IN [Brother Carlin] to Carlin Redpath." when quest 5210 is active
  label: book1936t
  goto "Eastern Plaguelands" 71.7 50.04 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  turnin 5210
  note: SKIP [Heroes of Darrowshire]. The libram requires elite Hearthglen.

step "TURN IN [Heroes of Darrowshire] to Carlin Redpath." when quest 5168 is active and quest 5168 is complete
  label: heroes_ready
  goto "Eastern Plaguelands" 71.7 50.04 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  turnin 5168

step "ACCEPT [Villains of Darrowshire] from Carlin Redpath." when quest 5181 is not active and quest 5181 is not completed and quest 5210 is completed
  label: villains
  goto "Eastern Plaguelands" 71.7 50.04 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  accept 5181

step "Approach the Infectis Scar from the road." when quest 5181 is active and quest 5181 is not complete
  label: sword
  goto "Eastern Plaguelands" 46.9 55.4 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 54 65.7 radius=20 optional when game is classic
  complete 5181 objective=2
  > LOOT the Shattered Sword of Marduk.
  note: Descend by the sloping edge and retrace your path after looting.

step "Dive into Blackwood Lake." when quest 5181 is active and quest 5181 is not complete
  label: skull
  goto "Eastern Plaguelands" 44.3 41.2 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 51.1 50 radius=20 optional when game is classic
  complete 5181 objective=1
  > LOOT Horgus' Skull.
  note: Clear the shore before diving. Surface between pulls.

step "TURN IN [Villains of Darrowshire] to Carlin Redpath." when quest 5181 is active and quest 5181 is complete
  label: villains_end
  goto "Eastern Plaguelands" 71.7 50.04 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  turnin 5181
  note: SKIP [Marauders of Darrowshire] if [Heroes of Darrowshire] is unfinished. It requires both relic quests. The remaining steps are for players who have completed both.

step "ACCEPT [Marauders of Darrowshire] from Carlin Redpath." when quest 5206 is not active and quest 5206 is not completed and quest 5168 is completed and quest 5181 is completed
  label: marauders
  goto "Eastern Plaguelands" 71.7 50.04 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  accept 5206

step "Hunt Scourge Champions north of the chapel." when quest 5206 is active and quest 5206 is not complete
  label: marauders_hunt
  goto "Eastern Plaguelands" 72.4 35.3 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 82.3 43.4 radius=20 optional when game is classic
  use 13156
  complete 5206 objective=1 count=5
  collect 13155 count=5 for=5206
  > USE the Mystic Crystal on Fetid Skulls for 5 Resonating Skulls.
  collect 13156 count=1 for=5206
  > KEEP the Mystic Crystal for Carlin.

step "TURN IN [Marauders of Darrowshire] to Carlin Redpath." when quest 5206 is active and quest 5206 is complete
  label: marauders_end
  goto "Eastern Plaguelands" 71.7 50.04 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  turnin 5206

step "ACCEPT [Return to Chromie] from Carlin Redpath." when quest 5941 is not active and quest 5941 is not completed and quest 5206 is completed
  label: return_chromie
  goto "Eastern Plaguelands" 71.7 50.04 radius=20 optional when game is forever
  goto "Eastern Plaguelands" 81.5 59.8 radius=20 optional when game is classic
  accept 5941

step "GO TO Khaelyn Steelwing on the Alliance side of the chapel." when zone is "Eastern Plaguelands" and (quest 5941 is active or game is classic)
  label: book1936u
  goto "Eastern Plaguelands" 71.81 49.6 radius=20 when game is forever
  goto "Eastern Plaguelands" 81.6 59.3 radius=20 when game is classic

step "FLY to Chillwind Camp."
  label: chillwind_return
  requires: book1936u
  fly "Chillwind Camp" when zone is not "Western Plaguelands"
  enter "Western Plaguelands"

step "TURN IN [Return to Chromie] to Chromie upstairs in the Andorhal inn." when quest 5941 is active
  label: return_chromie_end
  goto "Western Plaguelands" 39.45 66.76 radius=20 optional
  turnin 5941
  note: SKIP [The Battle of Darrowshire]. Raid event.

step "Return to the Chillwind Camp flight master for Chapter 37." when game is classic
  label: book1936j
  goto "Western Plaguelands" 42.93 85.06 radius=20


step "Return to Chillwind for the newly eligible outdoor assignments." when game is forever and level >= 55 and zone is "Eastern Plaguelands" and ((quest 5097 is completed and quest 5533 is not completed) or (quest 5533 is completed and quest 5537 is not completed) or (quest 92842 is not active and quest 92842 is not completed))
  label: cp144_chillwind_depart
  goto "Eastern Plaguelands" 71.81 49.6 radius=20

step "FLY to Chillwind Camp." when game is forever
  label: cp144_chillwind_fly
  requires: cp144_chillwind_depart
  fly "Chillwind Camp" when zone is not "Western Plaguelands"
  enter "Western Plaguelands"

step "ACCEPT [Scholomance] from Commander Ashlam Valorfist." when game is forever and level >= 55 and (quest 5533 is not active and quest 5533 is not completed and quest 5097 is completed and (game is classic or level >= 55)) and zone is "Western Plaguelands"
  label: cp144_east_scholo
  goto "Western Plaguelands" 42.7 84 radius=20 optional
  accept 5533

step "TURN IN [Scholomance] to Alchemist Arbington." when game is forever and level >= 55 and (quest 5533 is active) and zone is "Western Plaguelands"
  label: cp144_east_arbington
  goto "Western Plaguelands" 42.7 83.8 radius=20 optional
  turnin 5533

step "ACCEPT [Skeletal Fragments] from Alchemist Arbington." when game is forever and level >= 55 and (quest 5537 is not active and quest 5537 is not completed and quest 5533 is completed and (game is classic or level >= 55)) and zone is "Western Plaguelands"
  label: cp144_east_fragments
  goto "Western Plaguelands" 42.7 83.8 radius=20 optional
  accept 5537
  note: Loot skeletal undead at the farms as you go.

step "Finish collecting Skeletal Fragments on Sorrow Hill." when game is forever and level >= 55 and (quest 5537 is active and quest 5537 is not complete) and zone is "Western Plaguelands"
  label: cp144_bone_loot
  goto "Western Plaguelands" 50.3 79.1 radius=20 optional
  collect 14619 count=15 for=5537
  > LOOT 15 Skeletal Fragments from skeletons.

step "TURN IN [Skeletal Fragments] to Alchemist Arbington." when game is forever and level >= 55 and (quest 5537 is active) and zone is "Western Plaguelands" and quest 5537 is complete
  label: cp144_bone_end
  goto "Western Plaguelands" 42.7 83.8 radius=20 optional
  turnin 5537
  note: SKIP [Mold Rhymes With...]. The dungeon key chain requires materials, gold and an elite kill.

step "ACCEPT [A Cousin Abroad] from Argent Officer Pureheart." when game is forever and level >= 55 and (quest 92842 is not active and quest 92842 is not completed and game is forever and level >= 55) and zone is "Western Plaguelands"
  label: cp144_cousin_finish
  goto "Western Plaguelands" 43 83.5 radius=20 optional
  accept 92842
  note: Carry this to Quintus Wainworth in Mount Hyjal, Chapter 36a.

step "GO TO Bibilfaz Featherwhistle at Chillwind Camp." when game is forever and zone is "Western Plaguelands"
  label: forever_chillwind
  goto "Western Plaguelands" 42.93 85.06 radius=20

step "FLY to Stormwind City."
  label: chillwind_sw
  requires: forever_chillwind
  fly "Stormwind City" when zone is not "Stormwind City"
  enter "Stormwind City"
  note: Change flights at Ironforge if needed.

step "GO TO Khaelyn Steelwing at the chapel." when game is forever and zone is "Eastern Plaguelands"
  label: forever_chapel
  goto "Eastern Plaguelands" 71.81 49.6 radius=20 when game is forever
  goto "Eastern Plaguelands" 81.6 59.3 radius=20 when game is classic

step "FLY to Stormwind City."
  label: chapel_sw
  requires: forever_chapel
  fly "Stormwind City" when zone is not "Stormwind City"
  enter "Stormwind City"
  note: Change flights at Ironforge if needed.

step "TURN IN [Stormwind's High Order] to Saera Wirraway." when game is forever and level >= 53 and quest 97987 is active
  label: order_end
  goto "Stormwind City" 78.2 47.4 radius=20 optional
  turnin 97987
  note: Use /target Saera Wirraway. If absent, check The Park near 38, 74 on the way to the harbor.

step "TURN IN [Rhapsody's Tale] to Brohann Caskbelly." when game is forever and quest 1469 is active and quest 1469 is complete
  label: qc_return_1469
  goto "Stormwind City" 69.5 40.6 radius=20 optional
  turnin 1469
  note: SKIP [Into The Temple of Atal'Hakkar] because it requires a dungeon.

step "TURN IN [Packaged Pristine Pelts] to Kimberly Grant." when game is forever and quest 98156 is active
  label: qc_return_98156
  goto "Stormwind City" 37.8 64.8 radius=20 optional
  turnin 98156
  note: Check the quest marker for the exact doorway.

step "Follow the harbor ramps down to the Auberdine boat." when game is forever and zone is "Stormwind City"
  label: sw_pier
  goto "Stormwind City" 21.8 56.9 radius=20
  note: Confirm Auberdine with the dock crew. Board when it arrives.

step "BOAT Sail to Auberdine. Leave the ship in Darkshore." when game is forever
  label: sail
  requires: sw_pier
  enter "Darkshore"

step "Take the north pier for Rut’theran Village." when game is forever and zone is "Darkshore" and (quest 4986 is active or quest 5253 is active or (level >= 52 and quest 3661 is completed and quest 978 is not completed))
  label: qc_darn_dock
  goto "Darkshore" 33.2 40.2 radius=20

step "Sail to Rut’theran and leave the boat."
  label: qc_darn_boat
  requires: qc_darn_dock
  enter "Teldrassil"

step "ACCEPT [Moontouched Wildkin] from Erelas Ambersky." when game is forever and level >= 52 and zone is "Teldrassil" and quest 3661 is completed and quest 978 is not active and quest 978 is not completed
  label: cp144_wild_accept
  goto "Teldrassil" 55.5 92.04 radius=20 optional
  accept 978

step "TURN IN [Moontouched Wildkin] to Erelas Ambersky." when game is forever and zone is "Teldrassil" and quest 978 is active and quest 978 is complete
  label: cp144_wild_early_end
  goto "Teldrassil" 55.5 92.04 radius=20 optional
  turnin 978

step "ACCEPT [Find Ranshalla] from Erelas Ambersky." when game is forever and level >= 52 and zone is "Teldrassil" and quest 978 is completed and quest 979 is not active and quest 979 is not completed
  label: cp144_wild_early_next
  goto "Teldrassil" 55.5 92.04 radius=20 optional
  accept 979

step "Take the pink portal into Darnassus." when game is forever and zone is "Teldrassil" and (quest 4986 is active or quest 5253 is active)
  label: qc_darn_in
  goto "Teldrassil" 55.9 89.6 radius=20 optional
  enter "Darnassus"

step "TURN IN [Glyphed Oaken Branch] to Mathrengyl Bearwalker." when game is forever and quest 4986 is active and quest 4986 is complete
  label: qc_return_4986
  goto "Darnassus" 35.2 8.7 radius=20 optional
  turnin 4986
  note: Head north to the Cenarion Enclave and check inside the tree.

step "TURN IN [The Crystal of Zin-Malor] to Arch Druid Fandral Staghelm." when game is forever and quest 5253 is active and quest 5253 is complete
  label: qc_return_5253
  goto "Darnassus" 34.7 9.1 radius=20 optional
  turnin 5253
  note: Climb to the upper level. Keep the crystal unequipped.

step "Return through the pink portal to Rut’theran." when game is forever and zone is "Darnassus"
  label: qc_darn_out
  goto "Darnassus" 30 41 radius=20 optional
  enter "Teldrassil"

step "Meet Vesprystus for the return to Auberdine." when game is forever and zone is "Teldrassil" and taxi "Auberdine" is known
  label: qc_darn_fp
  goto "Teldrassil" 58.4 94 radius=20

step "Fly back to Auberdine."
  label: qc_darn_fly
  requires: qc_darn_fp
  fly "Auberdine"

step "Return to Darkshore. If the flight is unavailable, take the boat." when game is forever and (zone is "Teldrassil" or zone is "Darnassus")
  label: qc_darn_land
  enter "Darkshore"

step "GO TO Caylais Moonfeather on the south side of Auberdine." when game is forever and zone is "Darkshore"
  label: auberdine_fp
  goto "Darkshore" 36.3 45.6 radius=20

step "FLY to Everlook."
  label: everlook_flight
  requires: auberdine_fp
  fly "Everlook" when zone is not "Winterspring"
  enter "Winterspring"
  note: If Everlook is missing, fly to Talonbranch Glade and take the Winterspring passage through Timbermaw Hold.

step "Arrive at the Alliance flight point in Everlook for Chapter 36a." when game is forever and zone is "Winterspring"
  label: everlook_land
  goto "Winterspring" 62.3 36.6 radius=20
  note: The next chapter begins with the innkeeper. Keep your hearth available.

step "Gather feathers around the snowy owlbeast grounds." when game is forever and quest 978 is active and quest 978 is not complete
  label: cp144_wild_feathers
  goto "Winterspring" 35.23 43.45 radius=20 optional
  complete 978
  > Collect 10 Moontouched Feathers from the ground.
  note: Keep clear of clustered owlbeasts. Collect the loose feathers individually.

step "Return to the Everlook flight point with the feathers." when game is forever and quest 978 is active and quest 978 is complete and taxi "Rut'theran Village" is known
  label: cp144_wild_depart
  goto "Winterspring" 62.3 36.6 radius=20

step "FLY to Rut’theran Village." when game is forever
  label: cp144_wild_fly
  requires: cp144_wild_depart
  fly "Rut'theran Village" when zone is not "Teldrassil"
  enter "Teldrassil"
  note: Connect through Auberdine if necessary.

step "TURN IN [Moontouched Wildkin] to Erelas Ambersky." when game is forever and quest 978 is active and quest 978 is complete
  label: cp144_wild_end
  requires: cp144_wild_depart
  goto "Teldrassil" 55.5 92.04 radius=20 optional
  turnin 978

step "ACCEPT [Find Ranshalla] from Erelas Ambersky." when game is forever and level >= 52 and quest 978 is completed and quest 979 is not active and quest 979 is not completed
  label: cp144_wild_next
  requires: cp144_wild_depart
  goto "Teldrassil" 55.5 92.04 radius=20 optional
  accept 979

step "Return to Vesprystus at the village flight point." when game is forever
  label: cp144_wild_back_fp
  requires: cp144_wild_depart
  goto "Teldrassil" 58.4 94 radius=20

step "FLY to Everlook." when game is forever
  label: cp144_wild_back
  requires: cp144_wild_depart
  fly "Everlook" when zone is not "Winterspring"
  enter "Winterspring"

step "TURN IN [Find Ranshalla] to Ranshalla." when game is forever and quest 979 is active
  label: cp144_wild_ranshalla
  goto "Winterspring" 63.1 59.5 radius=20 optional
  turnin 979
  note: Follow the road south of Everlook toward the owlbeast area. SKIP the long Guardians of the Altar escort.

step "Return north to Everlook for the Hyjal trip." when game is forever
  label: cp144_wild_home
  requires: cp144_wild_ranshalla
  goto "Winterspring" 62.3 36.6 radius=20

step "Reach level 54 before accepting the first Hyjal assignments." when game is forever and level < 54
  label: level_check
  goto "Winterspring" 64.8 40.5 radius=20 optional
  grind 54
  note: Fallback only after the eligible Plaguelands and capital deliveries. The earlier route still needs more quest XP if this appears.


]])
