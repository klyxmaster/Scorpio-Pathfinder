local _, C = ...
C.quests = {
[26]={id=26,class="druid",name="A Lesson to Learn",level=16,races=" nightelf ",prev=0,live=false,group=false,others={},links={29},zone="Darnassus",npc="Mathrengyl Bearwalker",source=[=[format 2
names
  quest 26 "A Lesson to Learn"
guide spf-class-26
title: Class / A Lesson to Learn (#26)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Lesson to Learn"
  label: cq26a
  goto "Darnassus" 35.2 8.0 radius=20 optional
  accept 26
  note: Accept from Mathrengyl Bearwalker in Darnassus (35.2, 8.0). Confirm the offer before accepting.

step "COMPLETE A Lesson to Learn"
  label: cq26c
  complete 26
  note: Speak with Dendrite Starblaze in the village of Nighthaven, Moonglade.

step "TURN IN A Lesson to Learn"
  label: cq26t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 26
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[27]={id=27,class="druid",name="A Lesson to Learn",level=16,races=" tauren ",prev=0,live=false,group=false,others={},links={28},zone="Thunder Bluff",npc="Turak Runetotem",source=[=[format 2
names
  quest 27 "A Lesson to Learn"
guide spf-class-27
title: Class / A Lesson to Learn (#27)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Lesson to Learn"
  label: cq27a
  goto "Thunder Bluff" 76.4 27.6 radius=20 optional
  accept 27
  note: Accept from Turak Runetotem in Thunder Bluff (76.4, 27.6). Confirm the offer before accepting.

step "COMPLETE A Lesson to Learn"
  label: cq27c
  complete 27
  note: Speak with Dendrite Starblaze in the village of Nighthaven, Moonglade.

step "TURN IN A Lesson to Learn"
  label: cq27t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 27
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[28]={id=28,class="druid",name="Trial of the Lake",level=16,races=" tauren ",prev=27,live=false,group=false,others={},links={30},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 28 "Trial of the Lake"
guide spf-class-28
title: Class / Trial of the Lake (#28)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Trial of the Lake"
  label: cq28a
  goto "Moonglade" 56.2 30.4 radius=20 optional
  accept 28
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.4). Confirm the offer before accepting.

step "COMPLETE Trial of the Lake"
  label: cq28c
  goto "Moonglade" 36.22 41.35 radius=20 optional
  complete 28
  note: Find a Shrine Bauble in Lake Elune'ara, and take it to the Shrine of Remulos in northwestern Moonglade. Once there, use the Shrine Bauble. You must speak with Tajarri at the shrine afterwards in order to complete the trial.

step "TURN IN Trial of the Lake"
  label: cq28t
  goto "Moonglade" 36.5 40.1 radius=20 optional
  turnin 28
  note: Tajarri in Moonglade (36.5, 40.1). Check for a follow-up.
]=]},
[29]={id=29,class="druid",name="Trial of the Lake",level=16,races=" nightelf ",prev=26,live=false,group=false,others={},links={272},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 29 "Trial of the Lake"
guide spf-class-29
title: Class / Trial of the Lake (#29)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Trial of the Lake"
  label: cq29a
  goto "Moonglade" 56.2 30.4 radius=20 optional
  accept 29
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.4). Confirm the offer before accepting.

step "COMPLETE Trial of the Lake"
  label: cq29c
  goto "Moonglade" 36.22 41.35 radius=20 optional
  complete 29
  note: Find a Shrine Bauble in Lake Elune'ara, and take it to the Shrine of Remulos in northwestern Moonglade. Once there, use the Shrine Bauble. You must speak with Tajarri at the shrine afterwards in order to complete the trial.

step "TURN IN Trial of the Lake"
  label: cq29t
  goto "Moonglade" 36.5 40.1 radius=20 optional
  turnin 29
  note: Tajarri in Moonglade (36.5, 40.1). Check for a follow-up.
]=]},
[30]={id=30,class="druid",name="Trial of the Sea Lion",level=16,races=" nightelf tauren ",prev=28,live=false,group=false,others={},links={31},zone="Moonglade",npc="Tajarri",source=[=[format 2
names
  quest 30 "Trial of the Sea Lion"
guide spf-class-30
title: Class / Trial of the Sea Lion (#30)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Trial of the Sea Lion"
  label: cq30a
  goto "Moonglade" 36.4 40.2 radius=20 optional
  accept 30
  note: Accept from Tajarri in Moonglade (36.4, 40.2). Confirm the offer before accepting.

step "COMPLETE Trial of the Sea Lion"
  label: cq30c
  goto "Moonglade" 36.25 41.24 radius=20 optional
  collect 15885 count=1 for=30
  complete 30
  note: Find the Half Pendant of Aquatic Agility and the Half Pendant of Aquatic Endurance. Speak with the residents of Moonglade to learn clues as to where these items may be located. Form the Pendant of the Sea Lion from the two pendant halves. You need to be in proximity of the Shrine of Remulos to do this. Bring the joined pendant to Dendrite Starblaze in the village of Nighthaven, Moonglade.

step "TURN IN Trial of the Sea Lion"
  label: cq30t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 30
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[31]={id=31,class="druid",name="Aquatic Form",level=16,races=" tauren ",prev=30,live=false,group=false,others={},links={},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 31 "Aquatic Form"
guide spf-class-31
title: Class / Aquatic Form (#31)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Aquatic Form"
  label: cq31a
  goto "Moonglade" 56.2 30.4 radius=20 optional
  accept 31
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.4). Confirm the offer before accepting.

step "COMPLETE Aquatic Form"
  label: cq31c
  complete 31
  note: Return to Thunder Bluff and show Turak Runetotem the Pendant of the Sea Lion.  Quest item #15885.

step "TURN IN Aquatic Form"
  label: cq31t
  goto "Thunder Bluff" 76.5 27.2 radius=20 optional
  turnin 31
  note: Turak Runetotem in Thunder Bluff (76.5, 27.2). Check for a follow-up.
]=]},
[63]={id=63,class="shaman",name="Call of Water",level=20,races=" orc skyborneH tauren troll ",prev=220,live=false,group=false,others={},links={100,1103},zone="The Barrens",npc="Islen Waterseer",source=[=[format 2
names
  quest 63 "Call of Water"
guide spf-class-63
title: Class / Call of Water (#63)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq63a
  goto "The Barrens" 65.8 43.8 radius=20 optional
  accept 63
  note: Accept from Islen Waterseer in The Barrens (65.8, 43.8). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq63c
  collect 7812 count=1 for=63
  complete 63
  note: Defeat the Corrupt Manifestation of Water and place the Corrupted Manifestation's Bracers along with the Remaining Drops of Purest Water on the Brazier of Everfount in Silverpine Forest.  Quest item #7811.

step "TURN IN Call of Water"
  label: cq63t
  goto "Silverpine Forest" 38.3 44.6 radius=20 optional
  turnin 63
  note: Brazier of Everfount in Silverpine Forest (38.3, 44.6). Check for a follow-up.
]=]},
[96]={id=96,class="shaman",name="Call of Water",level=20,races=" orc skyborneH tauren troll ",prev=100,live=false,group=false,others={},links={},zone="Silverpine Forest",npc="Minor Manifestation of Water",source=[=[format 2
names
  quest 96 "Call of Water"
guide spf-class-96
title: Class / Call of Water (#96)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq96a
  goto "Silverpine Forest" 38.6 44.6 radius=20 optional
  accept 96
  note: Accept from Minor Manifestation of Water in Silverpine Forest (38.6, 44.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq96c
  complete 96
  note: Bring the Shard of Water to Islen Waterseer in the Barrens.  Quest item #7813.

step "TURN IN Call of Water"
  label: cq96t
  goto "The Barrens" 65.8 43.8 radius=20 optional
  turnin 96
  note: Islen Waterseer in The Barrens (65.8, 43.8). Check for a follow-up.
]=]},
[100]={id=100,class="shaman",name="Call of Water",level=20,races="  ",prev=63,live=true,group=false,others={},links={96},zone="",npc="Brazier of Everfount",source=[=[format 2
names
  quest 100 "Call of Water"
guide spf-class-100
title: Class / Call of Water (#100)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq100a
  accept 100
  note: Accept from Brazier of Everfount. Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq100c
  complete 100
  note: Speak to the Minor Manifestation of Water in Silverpine Forest.

step "TURN IN Call of Water"
  label: cq100t
  turnin 100
  note: Minor Manifestation of Water. Check for a follow-up.
]=]},
[220]={id=220,class="shaman",name="Call of Water",level=20,races=" orc skyborneH tauren troll ",prev=1534,live=false,group=false,others={},links={63,972},zone="The Barrens",npc="Brine",source=[=[format 2
names
  quest 220 "Call of Water"
guide spf-class-220
title: Class / Call of Water (#220)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq220a
  goto "The Barrens" 43.4 77.4 radius=20 optional
  accept 220
  note: Accept from Brine in The Barrens (43.4, 77.4). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq220c
  complete 220
  note: Bring the Vial of Purest Water to Islen Waterseer in the Barrens.  Quest item #7810.

step "TURN IN Call of Water"
  label: cq220t
  goto "The Barrens" 65.8 43.8 radius=20 optional
  turnin 220
  note: Islen Waterseer in The Barrens (65.8, 43.8). Check for a follow-up.
]=]},
[272]={id=272,class="druid",name="Trial of the Sea Lion",level=16,races=" nightelf ",prev=29,live=false,group=false,others={},links={5061},zone="Moonglade",npc="Tajarri",source=[=[format 2
names
  quest 272 "Trial of the Sea Lion"
guide spf-class-272
title: Class / Trial of the Sea Lion (#272)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Trial of the Sea Lion"
  label: cq272a
  goto "Moonglade" 36.4 40.2 radius=20 optional
  accept 272
  note: Accept from Tajarri in Moonglade (36.4, 40.2). Confirm the offer before accepting.

step "COMPLETE Trial of the Sea Lion"
  label: cq272c
  goto "Moonglade" 36.25 41.24 radius=20 optional
  collect 15885 count=1 for=272
  complete 272
  note: Find the Half Pendant of Aquatic Agility and the Half Pendant of Aquatic Endurance. Speak with the residents of Moonglade to learn clues as to where these items may be located. Form the Pendant of the Sea Lion from the two pendant halves. You need to be in proximity of the Shrine of Remulos to do this. Bring the joined pendant to Dendrite Starblaze in the village of Nighthaven, Moonglade.

step "TURN IN Trial of the Sea Lion"
  label: cq272t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 272
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[397]={id=397,class="warlock",name="You Have Served Us Well",level=25,races=" gnome human ",prev=336,live=false,group=false,others={},links={},zone="Stormwind City",npc="Zardeth of the Black Claw",source=[=[format 2
names
  quest 397 "You Have Served Us Well"
guide spf-class-397
title: Class / You Have Served Us Well (#397)
group: Optional class quests
games: forever
version: 1

step "ACCEPT You Have Served Us Well"
  label: cq397a
  goto "Stormwind City" 40.1 85.3 radius=20 optional
  accept 397
  note: Accept from Zardeth of the Black Claw in Stormwind City (40.1, 85.3). Confirm the offer before accepting.

step "COMPLETE You Have Served Us Well"
  label: cq397c
  complete 397
  note: Speak with Zggi, the servant of Zardeth the Blackclaw, to claim your reward.

step "TURN IN You Have Served Us Well"
  label: cq397t
  goto "Stormwind City" 40.2 85.3 radius=20 optional
  turnin 397
  note: Zggi in Stormwind City (40.2, 85.3). Check for a follow-up.
]=]},
[972]={id=972,class="shaman",name="Water Sapta",level=20,races=" orc skyborneH tauren troll ",prev=220,live=true,group=false,others={},links={},zone="The Barrens",npc="Islen Waterseer",source=[=[format 2
names
  quest 972 "Water Sapta"
guide spf-class-972
title: Class / Water Sapta (#972)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Water Sapta"
  label: cq972a
  goto "The Barrens" 65.8 43.8 radius=20 optional
  accept 972
  note: Accept from Islen Waterseer in The Barrens (65.8, 43.8). Confirm the offer before accepting.

step "COMPLETE Water Sapta"
  label: cq972c
  complete 972
  note: Check the live quest text for instructions.

step "TURN IN Water Sapta"
  label: cq972t
  goto "The Barrens" 65.8 43.8 radius=20 optional
  turnin 972
  note: Islen Waterseer in The Barrens (65.8, 43.8). Check for a follow-up.
]=]},
[1103]={id=1103,class="shaman",name="Call of Water",level=20,races=" orc skyborneH tauren troll ",prev=63,live=false,group=false,others={},links={},zone="Silverpine Forest",npc="Tiev Mordune",source=[=[format 2
names
  quest 1103 "Call of Water"
guide spf-class-1103
title: Class / Call of Water (#1103)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq1103a
  goto "Silverpine Forest" 37.3 44.1 radius=20 optional
  accept 1103
  note: Accept from Tiev Mordune in Silverpine Forest (37.3, 44.1). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq1103c
  collect 6637 count=1 for=1103
  complete 1103
  note: Bring a Water Sapta to Tiev Mordune in Silverpine Forest if you failed to speak to the Minor Manifestation of Water.

step "TURN IN Call of Water"
  label: cq1103t
  goto "Silverpine Forest" 37.3 44.2 radius=20 optional
  turnin 1103
  note: Tiev Mordune in Silverpine Forest (37.3, 44.2). Check for a follow-up.
]=]},
[1442]={id=1442,class="paladin",name="Seeking the Kor Gem",level=20,races=" dwarf human ",prev=-1654,live=true,group=true,others={},links={},zone="Darkshore",npc="Thundris Windweaver",source=[=[format 2
names
  quest 1442 "Seeking the Kor Gem"
guide spf-class-1442
title: Class / Seeking the Kor Gem (#1442)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Seeking the Kor Gem"
  label: cq1442a
  goto "Darkshore" 37.4 40.2 radius=20 optional
  accept 1442
  note: Accept from Thundris Windweaver in Darkshore (37.4, 40.2). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Seeking the Kor Gem"
  label: cq1442c
  collect 6995 count=1 for=1442
  complete 1442
  note: Group, elite or instance quest. Bring a Kor Gem to Thundris Windweaver in Darkshore.

step "TURN IN Seeking the Kor Gem"
  label: cq1442t
  goto "Darkshore" 37.4 40.1 radius=20 optional
  turnin 1442
  note: Thundris Windweaver in Darkshore (37.4, 40.1). Check for a follow-up.
]=]},
[1462]={id=1462,class="shaman",name="Earth Sapta",level=4,races=" tauren ",prev=-1520,live=true,group=false,others={},links={},zone="Mulgore",npc="Seer Ravenfeather",source=[=[format 2
names
  quest 1462 "Earth Sapta"
guide spf-class-1462
title: Class / Earth Sapta (#1462)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Earth Sapta"
  label: cq1462a
  goto "Mulgore" 44.8 76.2 radius=20 optional
  accept 1462
  note: Accept from Seer Ravenfeather in Mulgore (44.8, 76.2). Confirm the offer before accepting.

step "COMPLETE Earth Sapta"
  label: cq1462c
  complete 1462
  note: Speak to Seer Ravenfeather for another Earth Sapta.

step "TURN IN Earth Sapta"
  label: cq1462t
  goto "Mulgore" 44.4 76.8 radius=20 optional
  turnin 1462
  note: Seer Ravenfeather in Mulgore (44.4, 76.8). Check for a follow-up.
]=]},
[1463]={id=1463,class="shaman",name="Earth Sapta",level=4,races=" orc troll ",prev=-1517,live=true,group=false,others={},links={},zone="Durotar",npc="Canaga Earthcaller",source=[=[format 2
names
  quest 1463 "Earth Sapta"
guide spf-class-1463
title: Class / Earth Sapta (#1463)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Earth Sapta"
  label: cq1463a
  goto "Durotar" 42.4 69.0 radius=20 optional
  accept 1463
  note: Accept from Canaga Earthcaller in Durotar (42.4, 69.0). Confirm the offer before accepting.

step "COMPLETE Earth Sapta"
  label: cq1463c
  complete 1463
  note: Speak to Canaga Earthcaller for another Earth Sapta.

step "TURN IN Earth Sapta"
  label: cq1463t
  goto "Durotar" 42.4 69.2 radius=20 optional
  turnin 1463
  note: Canaga Earthcaller in Durotar (42.4, 69.2). Check for a follow-up.
]=]},
[1464]={id=1464,class="shaman",name="Fire Sapta",level=10,races=" orc skyborneH tauren troll ",prev=-1526,live=true,group=false,others={},links={},zone="Durotar",npc="Telf Joolam",source=[=[format 2
names
  quest 1464 "Fire Sapta"
guide spf-class-1464
title: Class / Fire Sapta (#1464)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Fire Sapta"
  label: cq1464a
  goto "Durotar" 38.6 58.8 radius=20 optional
  accept 1464
  note: Accept from Telf Joolam in Durotar (38.6, 58.8). Confirm the offer before accepting.

step "COMPLETE Fire Sapta"
  label: cq1464c
  complete 1464
  note: Speak to Telf Joolam for another Fire Sapta.

step "TURN IN Fire Sapta"
  label: cq1464t
  goto "Durotar" 38.6 59.0 radius=20 optional
  turnin 1464
  note: Telf Joolam in Durotar (38.6, 59.0). Check for a follow-up.
]=]},
[1470]={id=1470,class="warlock",name="Piercing the Veil",level=1,races=" undead ",prev=0,live=false,group=false,others={},links={},zone="Tirisfal Glades",npc="Venya Marthand",source=[=[format 2
names
  quest 1470 "Piercing the Veil"
guide spf-class-1470
title: Class / Piercing the Veil (#1470)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Piercing the Veil"
  label: cq1470a
  goto "Tirisfal Glades" 31.0 66.4 radius=20 optional
  accept 1470
  note: Accept from Venya Marthand in Tirisfal Glades (31.0, 66.4). Confirm the offer before accepting.

step "COMPLETE Piercing the Veil"
  label: cq1470c
  goto "Tirisfal Glades" 32.89 61.61 radius=20 optional
  collect 6281 count=3 for=1470
  complete 1470
  note: Bring Venya Marthand 3 Rattlecage Skulls.

step "TURN IN Piercing the Veil"
  label: cq1470t
  goto "Tirisfal Glades" 31.0 66.4 radius=20 optional
  turnin 1470
  note: Venya Marthand in Tirisfal Glades (31.0, 66.4). Check for a follow-up.
]=]},
[1471]={id=1471,class="warlock",name="The Binding",level=0,races=" orc undead ",prev=1473,live=true,group=false,others={},links={},zone="Undercity",npc="Carendin Halgar",source=[=[format 2
names
  quest 1471 "The Binding"
guide spf-class-1471
title: Class / The Binding (#1471)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Binding"
  label: cq1471a
  goto "Undercity" 85.0 25.6 radius=20 optional
  accept 1471
  note: Accept from Carendin Halgar in Undercity (85.0, 25.6). Confirm the offer before accepting.

step "COMPLETE The Binding"
  label: cq1471c
  goto "Undercity" 86.64 26.97 radius=20 optional
  complete 1471
  note: Using the Runes of Summoning, summon and subdue a voidwalker, then return the Runes of Summoning to Carendin Halgar in the Magic Quarter of the Undercity.  Quest item #6284.

step "TURN IN The Binding"
  label: cq1471t
  goto "Undercity" 85.1 26.0 radius=20 optional
  turnin 1471
  note: Carendin Halgar in Undercity (85.1, 26.0). Check for a follow-up.
]=]},
[1472]={id=1472,class="warlock",name="Devourer of Souls",level=20,races=" orc undead ",prev=0,live=false,group=false,others={1507},links={1476,65593},zone="Undercity",npc="Carendin Halgar",source=[=[format 2
names
  quest 1472 "Devourer of Souls"
guide spf-class-1472
title: Class / Devourer of Souls (#1472)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Devourer of Souls"
  label: cq1472a
  goto "Undercity" 85.0 25.6 radius=20 optional
  accept 1472
  note: Accept from Carendin Halgar in Undercity (85.0, 25.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Devourer of Souls"
  label: cq1472c
  complete 1472
  note: Speak with Godrick Farsan in the Temple of the Damned.

step "TURN IN Devourer of Souls"
  label: cq1472t
  goto "Undercity" 84.8 14.8 radius=20 optional
  turnin 1472
  note: Godrick Farsan in Undercity (84.8, 14.8). Check for a follow-up.
]=]},
[1473]={id=1473,class="warlock",name="Creature of the Void",level=10,races=" orc undead ",prev=0,live=false,group=false,others={1501},links={1471},zone="Undercity",npc="Carendin Halgar",source=[=[format 2
names
  quest 1473 "Creature of the Void"
guide spf-class-1473
title: Class / Creature of the Void (#1473)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Creature of the Void"
  label: cq1473a
  goto "Undercity" 85.0 25.6 radius=20 optional
  accept 1473
  note: Accept from Carendin Halgar in Undercity (85.0, 25.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Creature of the Void"
  label: cq1473c
  goto "Tirisfal Glades" 51.10 67.57 radius=20 optional
  collect 6285 count=1 for=1473
  complete 1473
  note: Recover Egalin's Grimoire and bring it to Carendin Halgar in the Temple of the Damned.

step "TURN IN Creature of the Void"
  label: cq1473t
  goto "Undercity" 85.1 26.0 radius=20 optional
  turnin 1473
  note: Carendin Halgar in Undercity (85.1, 26.0). Check for a follow-up.
]=]},
[1474]={id=1474,class="warlock",name="The Binding",level=0,races=" orc undead ",prev=1476,live=true,group=false,others={},links={},zone="Undercity",npc="Carendin Halgar",source=[=[format 2
names
  quest 1474 "The Binding"
guide spf-class-1474
title: Class / The Binding (#1474)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Binding"
  label: cq1474a
  goto "Undercity" 85.0 25.6 radius=20 optional
  accept 1474
  note: Accept from Carendin Halgar in Undercity (85.0, 25.6). Confirm the offer before accepting.

step "COMPLETE The Binding"
  label: cq1474c
  complete 1474
  note: Using the Pure Hearts, summon and subdue a succubus, then return the Pure Hearts to Carendin Halgar in the Magic Quarter of the Undercity.  Quest item #6286.

step "TURN IN The Binding"
  label: cq1474t
  goto "Undercity" 85.1 26.0 radius=20 optional
  turnin 1474
  note: Carendin Halgar in Undercity (85.1, 26.0). Check for a follow-up.
]=]},
[1476]={id=1476,class="warlock",name="Hearts of the Pure",level=20,races=" orc undead ",prev=1472,live=false,group=false,others={},links={1474},zone="Undercity",npc="Godrick Farsan",source=[=[format 2
names
  quest 1476 "Hearts of the Pure"
guide spf-class-1476
title: Class / Hearts of the Pure (#1476)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hearts of the Pure"
  label: cq1476a
  goto "Undercity" 85.0 14.8 radius=20 optional
  accept 1476
  note: Accept from Godrick Farsan in Undercity (85.0, 14.8). Confirm the offer before accepting.

step "COMPLETE Hearts of the Pure"
  label: cq1476c
  collect 6312 count=1 for=1476
  collect 6313 count=1 for=1476
  complete 1476
  note: Bring the hearts of Dalin Forgewright and Corma Villard to Carendin Halgar in the Temple of the Damned.

step "TURN IN Hearts of the Pure"
  label: cq1476t
  goto "Undercity" 85.1 26.0 radius=20 optional
  turnin 1476
  note: Carendin Halgar in Undercity (85.1, 26.0). Check for a follow-up.
]=]},
[1478]={id=1478,class="warlock",name="Halgar's Summons",level=10,races=" orc undead ",prev=0,live=false,group=false,others={1506,10789},links={1473},zone="Tirisfal Glades",npc="Ageron Kargal",source=[=[format 2
names
  quest 1478 "Halgar's Summons"
guide spf-class-1478
title: Class / Halgar's Summons (#1478)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Halgar's Summons"
  label: cq1478a
  goto "Tirisfal Glades" 61.6 52.6 radius=20 optional
  accept 1478
  note: Accept from Ageron Kargal in Tirisfal Glades (61.6, 52.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Halgar's Summons"
  label: cq1478c
  complete 1478
  note: Speak with Carendin Halgar in the Undercity.

step "TURN IN Halgar's Summons"
  label: cq1478t
  goto "Undercity" 85.1 26.0 radius=20 optional
  turnin 1478
  note: Carendin Halgar in Undercity (85.1, 26.0). Check for a follow-up.
]=]},
[1498]={id=1498,class="warrior",name="Path of Defense",level=10,races=" orc skyborneH tauren troll undead ",prev=0,live=false,group=false,others={1819},links={1502},zone="The Barrens",npc="Uzzek",source=[=[format 2
names
  quest 1498 "Path of Defense"
guide spf-class-1498
title: Class / Path of Defense (#1498)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Path of Defense"
  label: cq1498a
  goto "The Barrens" 61.4 21.1 radius=20 optional
  accept 1498
  note: Accept from Uzzek in The Barrens (61.4, 21.1). Path of Defense can lock the heirloom weapon route. Confirm the offer before accepting.

step "COMPLETE Path of Defense"
  label: cq1498c
  collect 6486 count=5 for=1498
  complete 1498
  note: Bring 5 Singed Scales to Uzzek at Far Watch Post in the Barrens.

step "TURN IN Path of Defense"
  label: cq1498t
  goto "The Barrens" 61.4 21.1 radius=20 optional
  turnin 1498
  note: Uzzek in The Barrens (61.4, 21.1). Check for a follow-up.
]=]},
[1501]={id=1501,class="warlock",name="Creature of the Void",level=10,races=" orc undead ",prev=0,live=false,group=false,others={1473},links={1504},zone="Orgrimmar",npc="Gan'rul Bloodeye",source=[=[format 2
names
  quest 1501 "Creature of the Void"
guide spf-class-1501
title: Class / Creature of the Void (#1501)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Creature of the Void"
  label: cq1501a
  goto "Orgrimmar" 48.2 45.6 radius=20 optional
  accept 1501
  note: Accept from Gan'rul Bloodeye in Orgrimmar (48.2, 45.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Creature of the Void"
  label: cq1501c
  collect 6535 count=1 for=1501
  complete 1501
  note: Retrieve the Tablet of Verga for Gan'rul Bloodeye in Orgrimmar.

step "TURN IN Creature of the Void"
  label: cq1501t
  goto "Orgrimmar" 48.3 45.3 radius=20 optional
  turnin 1501
  note: Gan'rul Bloodeye in Orgrimmar (48.3, 45.3). Check for a follow-up.
]=]},
[1502]={id=1502,class="warrior",name="Thun'grim Firegaze",level=10,races=" orc skyborneH tauren troll undead ",prev=1498,live=false,group=false,others={},links={1503},zone="The Barrens",npc="Uzzek",source=[=[format 2
names
  quest 1502 "Thun'grim Firegaze"
guide spf-class-1502
title: Class / Thun'grim Firegaze (#1502)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Thun'grim Firegaze"
  label: cq1502a
  goto "The Barrens" 61.4 21.1 radius=20 optional
  accept 1502
  note: Accept from Uzzek in The Barrens (61.4, 21.1). Confirm the offer before accepting.

step "COMPLETE Thun'grim Firegaze"
  label: cq1502c
  complete 1502
  note: Speak with Thun'grim Firegaze in the Barrens.

step "TURN IN Thun'grim Firegaze"
  label: cq1502t
  goto "The Barrens" 57.2 30.3 radius=20 optional
  turnin 1502
  note: Thun'grim Firegaze in The Barrens (57.2, 30.3). Check for a follow-up.
]=]},
[1503]={id=1503,class="warrior",name="Forged Steel",level=10,races=" orc skyborneH tauren troll undead ",prev=1502,live=false,group=false,others={},links={},zone="The Barrens",npc="Thun'grim Firegaze",source=[=[format 2
names
  quest 1503 "Forged Steel"
guide spf-class-1503
title: Class / Forged Steel (#1503)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Forged Steel"
  label: cq1503a
  goto "The Barrens" 57.2 30.3 radius=20 optional
  accept 1503
  note: Accept from Thun'grim Firegaze in The Barrens (57.2, 30.3). Confirm the offer before accepting.

step "COMPLETE Forged Steel"
  label: cq1503c
  goto "The Barrens" 55.06 26.64 radius=20 optional
  collect 6534 count=1 for=1503
  complete 1503
  note: Bring the Forged Steel Bars to Thun'grim Firegaze in the Barrens.

step "TURN IN Forged Steel"
  label: cq1503t
  goto "The Barrens" 57.2 30.3 radius=20 optional
  turnin 1503
  note: Thun'grim Firegaze in The Barrens (57.2, 30.3). Check for a follow-up.
]=]},
[1504]={id=1504,class="warlock",name="The Binding",level=0,races=" orc undead ",prev=1501,live=true,group=false,others={},links={},zone="Orgrimmar",npc="Gan'rul Bloodeye",source=[=[format 2
names
  quest 1504 "The Binding"
guide spf-class-1504
title: Class / The Binding (#1504)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Binding"
  label: cq1504a
  goto "Orgrimmar" 48.2 45.6 radius=20 optional
  accept 1504
  note: Accept from Gan'rul Bloodeye in Orgrimmar (48.2, 45.6). Confirm the offer before accepting.

step "COMPLETE The Binding"
  label: cq1504c
  goto "Durotar" 45.60 0.07 radius=20 optional
  complete 1504
  note: Using the Glyphs of Summoning, summon and subdue a voidwalker, then return the Glyphs of Summoning to Gan'rul Bloodeye in Orgrimmar.  Quest item #7464.

step "TURN IN The Binding"
  label: cq1504t
  goto "Orgrimmar" 48.3 45.3 radius=20 optional
  turnin 1504
  note: Gan'rul Bloodeye in Orgrimmar (48.3, 45.3). Check for a follow-up.
]=]},
[1505]={id=1505,class="warrior",name="Veteran Uzzek",level=10,races="  ",prev=0,live=true,group=false,others={1818},links={1498},zone="Mulgore",npc="Krang Stonehoof",source=[=[format 2
names
  quest 1505 "Veteran Uzzek"
guide spf-class-1505
title: Class / Veteran Uzzek (#1505)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Veteran Uzzek"
  label: cq1505a
  goto "Mulgore" 48.4 63.6 radius=20 optional
  accept 1505
  note: Accept from Krang Stonehoof in Mulgore (48.4, 63.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Veteran Uzzek"
  label: cq1505c
  complete 1505
  note: Speak with Uzzek at Far Watch Post.

step "TURN IN Veteran Uzzek"
  label: cq1505t
  turnin 1505
  note: Uzzek. Check for a follow-up.
]=]},
[1506]={id=1506,class="warlock",name="Gan'rul's Summons",level=10,races=" orc undead ",prev=0,live=false,group=false,others={1478,10789},links={1501},zone="Durotar",npc="Ophek",source=[=[format 2
names
  quest 1506 "Gan'rul's Summons"
guide spf-class-1506
title: Class / Gan'rul's Summons (#1506)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Gan'rul's Summons"
  label: cq1506a
  goto "Durotar" 54.2 41.2 radius=20 optional
  accept 1506
  note: Accept from Ophek in Durotar (54.2, 41.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Gan'rul's Summons"
  label: cq1506c
  complete 1506
  note: Speak with Gan'rul Bloodeye in Orgrimmar.

step "TURN IN Gan'rul's Summons"
  label: cq1506t
  goto "Orgrimmar" 48.3 45.3 radius=20 optional
  turnin 1506
  note: Gan'rul Bloodeye in Orgrimmar (48.3, 45.3). Check for a follow-up.
]=]},
[1507]={id=1507,class="warlock",name="Devourer of Souls",level=20,races=" orc undead ",prev=0,live=false,group=false,others={1472},links={1508,65601},zone="Orgrimmar",npc="Gan'rul Bloodeye",source=[=[format 2
names
  quest 1507 "Devourer of Souls"
guide spf-class-1507
title: Class / Devourer of Souls (#1507)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Devourer of Souls"
  label: cq1507a
  goto "Orgrimmar" 48.2 45.4 radius=20 optional
  accept 1507
  note: Accept from Gan'rul Bloodeye in Orgrimmar (48.2, 45.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Devourer of Souls"
  label: cq1507c
  complete 1507
  note: Speak with Cazul in the Cleft of Shadow.

step "TURN IN Devourer of Souls"
  label: cq1507t
  goto "Orgrimmar" 47.1 46.4 radius=20 optional
  turnin 1507
  note: Cazul in Orgrimmar (47.1, 46.4). Check for a follow-up.
]=]},
[1508]={id=1508,class="warlock",name="Blind Cazul",level=20,races=" orc undead ",prev=1507,live=false,group=false,others={},links={1509},zone="Orgrimmar",npc="Cazul",source=[=[format 2
names
  quest 1508 "Blind Cazul"
guide spf-class-1508
title: Class / Blind Cazul (#1508)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Blind Cazul"
  label: cq1508a
  goto "Orgrimmar" 47.2 46.6 radius=20 optional
  accept 1508
  note: Accept from Cazul in Orgrimmar (47.2, 46.6). Confirm the offer before accepting.

step "COMPLETE Blind Cazul"
  label: cq1508c
  complete 1508
  note: Speak with Zankaja in Orgrimmar.

step "TURN IN Blind Cazul"
  label: cq1508t
  goto "Orgrimmar" 37.0 59.5 radius=20 optional
  turnin 1508
  note: Zankaja in Orgrimmar (37.0, 59.5). Check for a follow-up.
]=]},
[1509]={id=1509,class="warlock",name="News of Dogran",level=20,races=" orc undead ",prev=1508,live=false,group=false,others={},links={1510},zone="Orgrimmar",npc="Zankaja",source=[=[format 2
names
  quest 1509 "News of Dogran"
guide spf-class-1509
title: Class / News of Dogran (#1509)
group: Optional class quests
games: forever
version: 1

step "ACCEPT News of Dogran"
  label: cq1509a
  goto "Orgrimmar" 37.0 59.6 radius=20 optional
  accept 1509
  note: Accept from Zankaja in Orgrimmar (37.0, 59.6). Confirm the offer before accepting.

step "COMPLETE News of Dogran"
  label: cq1509c
  complete 1509
  note: Speak with Gazrog at the Crossroads.

step "TURN IN News of Dogran"
  label: cq1509t
  goto "The Barrens" 51.9 30.3 radius=20 optional
  turnin 1509
  note: Gazrog in The Barrens (51.9, 30.3). Check for a follow-up.
]=]},
[1510]={id=1510,class="warlock",name="News of Dogran",level=20,races=" orc undead ",prev=1509,live=false,group=false,others={},links={1511},zone="The Barrens",npc="Gazrog",source=[=[format 2
names
  quest 1510 "News of Dogran"
guide spf-class-1510
title: Class / News of Dogran (#1510)
group: Optional class quests
games: forever
version: 1

step "ACCEPT News of Dogran"
  label: cq1510a
  goto "The Barrens" 51.8 30.2 radius=20 optional
  accept 1510
  note: Accept from Gazrog in The Barrens (51.8, 30.2). Confirm the offer before accepting.

step "COMPLETE News of Dogran"
  label: cq1510c
  complete 1510
  note: Speak with Ken'zigla at the Malaka'jin.

step "TURN IN News of Dogran"
  label: cq1510t
  goto "Stonetalon Mountains" 73.3 95.1 radius=20 optional
  turnin 1510
  note: Ken'zigla in Stonetalon Mountains (73.3, 95.1). Check for a follow-up.
]=]},
[1511]={id=1511,class="warlock",name="Ken'zigla's Draught",level=20,races=" orc undead ",prev=1510,live=false,group=false,others={},links={1515},zone="Stonetalon Mountains",npc="Ken'zigla",source=[=[format 2
names
  quest 1511 "Ken'zigla's Draught"
guide spf-class-1511
title: Class / Ken'zigla's Draught (#1511)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Ken'zigla's Draught"
  label: cq1511a
  goto "Stonetalon Mountains" 73.2 95.0 radius=20 optional
  accept 1511
  note: Accept from Ken'zigla in Stonetalon Mountains (73.2, 95.0). Confirm the offer before accepting.

step "COMPLETE Ken'zigla's Draught"
  label: cq1511c
  complete 1511
  note: Bring Ken'zigla's Draught to Grunt Logmar at Camp Taurajo.  Quest item #6624.

step "TURN IN Ken'zigla's Draught"
  label: cq1511t
  goto "The Barrens" 44.6 59.3 radius=20 optional
  turnin 1511
  note: Grunt Logmar in The Barrens (44.6, 59.3). Check for a follow-up.
]=]},
[1512]={id=1512,class="warlock",name="Love's Gift",level=20,races=" orc undead ",prev=1515,live=false,group=false,others={},links={1513},zone="The Barrens",npc="Grunt Dogran",source=[=[format 2
names
  quest 1512 "Love's Gift"
guide spf-class-1512
title: Class / Love's Gift (#1512)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Love's Gift"
  label: cq1512a
  goto "The Barrens" 43.2 47.8 radius=20 optional
  accept 1512
  note: Accept from Grunt Dogran in The Barrens (43.2, 47.8). Confirm the offer before accepting.

step "COMPLETE Love's Gift"
  label: cq1512c
  complete 1512
  note: Bring the Dirt-caked Pendant to Gan'rul Bloodeye in Orgrimmar.  Quest item #6625.

step "TURN IN Love's Gift"
  label: cq1512t
  goto "Orgrimmar" 48.3 45.3 radius=20 optional
  turnin 1512
  note: Gan'rul Bloodeye in Orgrimmar (48.3, 45.3). Check for a follow-up.
]=]},
[1513]={id=1513,class="warlock",name="The Binding",level=0,races=" orc undead ",prev=1512,live=true,group=false,others={},links={},zone="Orgrimmar",npc="Gan'rul Bloodeye",source=[=[format 2
names
  quest 1513 "The Binding"
guide spf-class-1513
title: Class / The Binding (#1513)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Binding"
  label: cq1513a
  goto "Orgrimmar" 48.2 45.6 radius=20 optional
  accept 1513
  note: Accept from Gan'rul Bloodeye in Orgrimmar (48.2, 45.6). Confirm the offer before accepting.

step "COMPLETE The Binding"
  label: cq1513c
  complete 1513
  note: Using Dogran's Pendant, summon and subdue a succubus, then return Dogran's Pendant to Gan'rul Bloodeye in Orgrimmar.  Quest item #6626.

step "TURN IN The Binding"
  label: cq1513t
  goto "Orgrimmar" 48.3 45.3 radius=20 optional
  turnin 1513
  note: Gan'rul Bloodeye in Orgrimmar (48.3, 45.3). Check for a follow-up.
]=]},
[1515]={id=1515,class="warlock",name="Dogran's Captivity",level=20,races=" orc undead ",prev=1511,live=false,group=false,others={},links={1512},zone="The Barrens",npc="Grunt Logmar",source=[=[format 2
names
  quest 1515 "Dogran's Captivity"
guide spf-class-1515
title: Class / Dogran's Captivity (#1515)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Dogran's Captivity"
  label: cq1515a
  goto "The Barrens" 44.6 59.2 radius=20 optional
  accept 1515
  note: Accept from Grunt Logmar in The Barrens (44.6, 59.2). Confirm the offer before accepting.

step "COMPLETE Dogran's Captivity"
  label: cq1515c
  complete 1515
  note: Bring Ken'zigla's Draught to Dogran in the Barrens.  Quest item #6624.

step "TURN IN Dogran's Captivity"
  label: cq1515t
  goto "The Barrens" 43.3 47.9 radius=20 optional
  turnin 1515
  note: Grunt Dogran in The Barrens (43.3, 47.9). Check for a follow-up.
]=]},
[1516]={id=1516,class="shaman",name="Call of Earth",level=4,races=" orc troll ",prev=0,live=false,group=false,others={1519},links={1517},zone="Durotar",npc="Canaga Earthcaller",source=[=[format 2
names
  quest 1516 "Call of Earth"
guide spf-class-1516
title: Class / Call of Earth (#1516)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Earth"
  label: cq1516a
  goto "Durotar" 42.4 69.0 radius=20 optional
  accept 1516
  note: Accept from Canaga Earthcaller in Durotar (42.4, 69.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Earth"
  label: cq1516c
  goto "Durotar" 44.47 54.99 radius=20 optional
  collect 6640 count=2 for=1516
  complete 1516
  note: Bring 2 Felstalker Hooves to Canaga Earthcaller in the Valley of Trials.

step "TURN IN Call of Earth"
  label: cq1516t
  goto "Durotar" 42.4 69.2 radius=20 optional
  turnin 1516
  note: Canaga Earthcaller in Durotar (42.4, 69.2). Check for a follow-up.
]=]},
[1517]={id=1517,class="shaman",name="Call of Earth",level=4,races=" orc troll ",prev=1516,live=false,group=false,others={},links={1518},zone="Durotar",npc="Canaga Earthcaller",source=[=[format 2
names
  quest 1517 "Call of Earth"
guide spf-class-1517
title: Class / Call of Earth (#1517)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Earth"
  label: cq1517a
  goto "Durotar" 42.4 69.0 radius=20 optional
  accept 1517
  note: Accept from Canaga Earthcaller in Durotar (42.4, 69.0). Confirm the offer before accepting.

step "COMPLETE Call of Earth"
  label: cq1517c
  complete 1517
  note: Find Spirit Rock and drink the Earth Sapta.  Quest item #6635.

step "TURN IN Call of Earth"
  label: cq1517t
  goto "Durotar" 44.0 76.2 radius=20 optional
  turnin 1517
  note: Minor Manifestation of Earth in Durotar (44.0, 76.2). Check for a follow-up.
]=]},
[1518]={id=1518,class="shaman",name="Call of Earth",level=4,races=" orc troll ",prev=1517,live=false,group=false,others={},links={},zone="Durotar",npc="Minor Manifestation of Earth",source=[=[format 2
names
  quest 1518 "Call of Earth"
guide spf-class-1518
title: Class / Call of Earth (#1518)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Earth"
  label: cq1518a
  goto "Durotar" 44.0 76.0 radius=20 optional
  accept 1518
  note: Accept from Minor Manifestation of Earth in Durotar (44.0, 76.0). Confirm the offer before accepting.

step "COMPLETE Call of Earth"
  label: cq1518c
  complete 1518
  note: Bring the Rough Quartz to Canaga Earthcaller in the Valley of Trials.  Quest item #6656.

step "TURN IN Call of Earth"
  label: cq1518t
  goto "Durotar" 42.4 69.2 radius=20 optional
  turnin 1518
  note: Canaga Earthcaller in Durotar (42.4, 69.2). Check for a follow-up.
]=]},
[1519]={id=1519,class="shaman",name="Call of Earth",level=4,races=" tauren ",prev=0,live=false,group=false,others={1516},links={1520},zone="Mulgore",npc="Seer Ravenfeather",source=[=[format 2
names
  quest 1519 "Call of Earth"
guide spf-class-1519
title: Class / Call of Earth (#1519)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Earth"
  label: cq1519a
  goto "Mulgore" 44.8 76.2 radius=20 optional
  accept 1519
  note: Accept from Seer Ravenfeather in Mulgore (44.8, 76.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Earth"
  label: cq1519c
  goto "Mulgore" 63.77 77.79 radius=20 optional
  collect 6634 count=2 for=1519
  complete 1519
  note: Bring 2 applications of Ritual Salve to Seer Ravenfeather in Camp Narache.

step "TURN IN Call of Earth"
  label: cq1519t
  goto "Mulgore" 44.4 76.8 radius=20 optional
  turnin 1519
  note: Seer Ravenfeather in Mulgore (44.4, 76.8). Check for a follow-up.
]=]},
[1520]={id=1520,class="shaman",name="Call of Earth",level=4,races=" tauren ",prev=1519,live=false,group=false,others={},links={1521},zone="Mulgore",npc="Seer Ravenfeather",source=[=[format 2
names
  quest 1520 "Call of Earth"
guide spf-class-1520
title: Class / Call of Earth (#1520)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Earth"
  label: cq1520a
  goto "Mulgore" 44.8 76.2 radius=20 optional
  accept 1520
  note: Accept from Seer Ravenfeather in Mulgore (44.8, 76.2). Confirm the offer before accepting.

step "COMPLETE Call of Earth"
  label: cq1520c
  complete 1520
  note: Find Kodo Rock and drink the Earth Sapta.  Quest item #6635.

step "TURN IN Call of Earth"
  label: cq1520t
  goto "Mulgore" 52.0 80.4 radius=20 optional
  turnin 1520
  note: Minor Manifestation of Earth in Mulgore (52.0, 80.4). Check for a follow-up.
]=]},
[1521]={id=1521,class="shaman",name="Call of Earth",level=4,races=" tauren ",prev=1520,live=false,group=false,others={},links={},zone="Mulgore",npc="Minor Manifestation of Earth",source=[=[format 2
names
  quest 1521 "Call of Earth"
guide spf-class-1521
title: Class / Call of Earth (#1521)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Earth"
  label: cq1521a
  goto "Mulgore" 53.8 80.4 radius=20 optional
  accept 1521
  note: Accept from Minor Manifestation of Earth in Mulgore (53.8, 80.4). Confirm the offer before accepting.

step "COMPLETE Call of Earth"
  label: cq1521c
  complete 1521
  note: Bring the Rough Quartz to Seer Ravenfeather in Camp Narache.  Quest item #6656.

step "TURN IN Call of Earth"
  label: cq1521t
  goto "Mulgore" 44.4 76.8 radius=20 optional
  turnin 1521
  note: Seer Ravenfeather in Mulgore (44.4, 76.8). Check for a follow-up.
]=]},
[1522]={id=1522,class="shaman",name="Call of Fire",level=10,races=" orc skyborneH tauren troll ",prev=0,live=false,group=false,others={1523,2983,2984},links={1524},zone="Orgrimmar",npc="Searn Firewarder",source=[=[format 2
names
  quest 1522 "Call of Fire"
guide spf-class-1522
title: Class / Call of Fire (#1522)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq1522a
  goto "Orgrimmar" 37.8 37.4 radius=20 optional
  accept 1522
  note: Accept from Searn Firewarder in Orgrimmar (37.8, 37.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq1522c
  complete 1522
  note: Find Kranal Fiss in the Barrens.

step "TURN IN Call of Fire"
  label: cq1522t
  goto "The Barrens" 56.0 19.9 radius=20 optional
  turnin 1522
  note: Kranal Fiss in The Barrens (56.0, 19.9). Check for a follow-up.
]=]},
[1523]={id=1523,class="shaman",name="Call of Fire",level=10,races=" orc skyborneH tauren troll ",prev=0,live=false,group=false,others={1522,2983,2984},links={1524},zone="Thunder Bluff",npc="Xanis Flameweaver",source=[=[format 2
names
  quest 1523 "Call of Fire"
guide spf-class-1523
title: Class / Call of Fire (#1523)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq1523a
  goto "Thunder Bluff" 25.2 21.0 radius=20 optional
  accept 1523
  note: Accept from Xanis Flameweaver in Thunder Bluff (25.2, 21.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq1523c
  complete 1523
  note: Find Kranal Fiss in the Barrens.

step "TURN IN Call of Fire"
  label: cq1523t
  goto "The Barrens" 56.0 19.9 radius=20 optional
  turnin 1523
  note: Kranal Fiss in The Barrens (56.0, 19.9). Check for a follow-up.
]=]},
[1524]={id=1524,class="shaman",name="Call of Fire",level=10,races=" orc skyborneH tauren troll ",prev=0,live=false,group=false,others={97243},links={1525},zone="The Barrens",npc="Kranal Fiss",source=[=[format 2
names
  quest 1524 "Call of Fire"
guide spf-class-1524
title: Class / Call of Fire (#1524)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq1524a
  goto "The Barrens" 55.8 20.0 radius=20 optional
  accept 1524
  note: Accept from Kranal Fiss in The Barrens (55.8, 20.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq1524c
  complete 1524
  note: Bring the Torch of the Dormant Flame to Telf Joolam in Durotar.  Quest item #6653.

step "TURN IN Call of Fire"
  label: cq1524t
  goto "Durotar" 38.6 59.0 radius=20 optional
  turnin 1524
  note: Telf Joolam in Durotar (38.6, 59.0). Check for a follow-up.
]=]},
[1525]={id=1525,class="shaman",name="Call of Fire",level=10,races=" orc skyborneH tauren troll ",prev=1524,live=false,group=false,others={},links={1526},zone="Durotar",npc="Telf Joolam",source=[=[format 2
names
  quest 1525 "Call of Fire"
guide spf-class-1525
title: Class / Call of Fire (#1525)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq1525a
  goto "Durotar" 38.6 58.8 radius=20 optional
  accept 1525
  note: Accept from Telf Joolam in Durotar (38.6, 58.8). Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq1525c
  collect 5026 count=1 for=1525
  collect 6652 count=1 for=1525
  complete 1525
  note: Bring 1 Fire Tar and 1 Reagent Pouch to Telf Joolam in Durotar.

step "TURN IN Call of Fire"
  label: cq1525t
  goto "Durotar" 38.6 59.0 radius=20 optional
  turnin 1525
  note: Telf Joolam in Durotar (38.6, 59.0). Check for a follow-up.
]=]},
[1526]={id=1526,class="shaman",name="Call of Fire",level=10,races=" orc skyborneH tauren troll ",prev=1525,live=false,group=false,others={},links={1527},zone="Durotar",npc="Telf Joolam",source=[=[format 2
names
  quest 1526 "Call of Fire"
guide spf-class-1526
title: Class / Call of Fire (#1526)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq1526a
  goto "Durotar" 38.6 58.8 radius=20 optional
  accept 1526
  note: Accept from Telf Joolam in Durotar (38.6, 58.8). Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq1526c
  goto "Durotar" 38.67 58.32 radius=20 optional
  collect 6655 count=1 for=1526
  complete 1526
  note: Defeat the Minor Manifestation of Fire, and place the Glowing Ember in the brazier atop the Shrine of Eternal Flame.  Quest item #6653.

step "TURN IN Call of Fire"
  label: cq1526t
  goto "Durotar" 39.0 58.2 radius=20 optional
  turnin 1526
  note: Brazier of the Dormant Flame in Durotar (39.0, 58.2). Check for a follow-up.
]=]},
[1527]={id=1527,class="shaman",name="Call of Fire",level=10,races="  ",prev=1526,live=true,group=false,others={},links={},zone="",npc="Brazier of the Dormant Flame",source=[=[format 2
names
  quest 1527 "Call of Fire"
guide spf-class-1527
title: Class / Call of Fire (#1527)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq1527a
  accept 1527
  note: Accept from Brazier of the Dormant Flame. Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq1527c
  complete 1527
  note: Bring the Torch of Eternal Flame to Kranal Fiss in the Barrens.  Quest item #6654.

step "TURN IN Call of Fire"
  label: cq1527t
  turnin 1527
  note: Kranal Fiss. Check for a follow-up.
]=]},
[1528]={id=1528,class="shaman",name="Call of Water",level=20,races=" orc skyborneH tauren troll ",prev=0,live=false,group=false,others={1529,2985,2986},links={1530},zone="Orgrimmar",npc="Searn Firewarder",source=[=[format 2
names
  quest 1528 "Call of Water"
guide spf-class-1528
title: Class / Call of Water (#1528)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq1528a
  goto "Orgrimmar" 38.0 37.7 radius=20 optional
  accept 1528
  note: Accept from Searn Firewarder in Orgrimmar (38.0, 37.7). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq1528c
  complete 1528
  note: Find Islen Waterseer in the Barrens.

step "TURN IN Call of Water"
  label: cq1528t
  goto "The Barrens" 65.8 43.8 radius=20 optional
  turnin 1528
  note: Islen Waterseer in The Barrens (65.8, 43.8). Check for a follow-up.
]=]},
[1529]={id=1529,class="shaman",name="Call of Water",level=20,races=" orc skyborneH tauren troll ",prev=0,live=false,group=false,others={1528,2985,2986},links={1530},zone="Thunder Bluff",npc="Xanis Flameweaver",source=[=[format 2
names
  quest 1529 "Call of Water"
guide spf-class-1529
title: Class / Call of Water (#1529)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq1529a
  goto "Thunder Bluff" 25.2 20.5 radius=20 optional
  accept 1529
  note: Accept from Xanis Flameweaver in Thunder Bluff (25.2, 20.5). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq1529c
  complete 1529
  note: Find Islen Waterseer in the Barrens.

step "TURN IN Call of Water"
  label: cq1529t
  goto "The Barrens" 65.8 43.8 radius=20 optional
  turnin 1529
  note: Islen Waterseer in The Barrens (65.8, 43.8). Check for a follow-up.
]=]},
[1530]={id=1530,class="shaman",name="Call of Water",level=20,races=" orc skyborneH tauren troll ",prev=0,live=false,group=false,others={},links={1535},zone="The Barrens",npc="Islen Waterseer",source=[=[format 2
names
  quest 1530 "Call of Water"
guide spf-class-1530
title: Class / Call of Water (#1530)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq1530a
  goto "The Barrens" 65.8 43.8 radius=20 optional
  accept 1530
  note: Accept from Islen Waterseer in The Barrens (65.8, 43.8). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq1530c
  complete 1530
  note: Find Brine in Southern Barrens.

step "TURN IN Call of Water"
  label: cq1530t
  goto "The Barrens" 43.4 77.4 radius=20 optional
  turnin 1530
  note: Brine in The Barrens (43.4, 77.4). Check for a follow-up.
]=]},
[1531]={id=1531,class="shaman",name="Call of Air",level=30,races=" orc skyborneH tauren troll ",prev=0,live=false,group=false,others={1532},links={79360},zone="Orgrimmar",npc="Searn Firewarder",source=[=[format 2
names
  quest 1531 "Call of Air"
guide spf-class-1531
title: Class / Call of Air (#1531)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Air"
  label: cq1531a
  goto "Orgrimmar" 37.8 37.4 radius=20 optional
  accept 1531
  note: Accept from Searn Firewarder in Orgrimmar (37.8, 37.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Air"
  label: cq1531c
  complete 1531
  note: Find Prate Cloudseer in Thousand Needles.

step "TURN IN Call of Air"
  label: cq1531t
  goto "Thousand Needles" 53.5 42.7 radius=20 optional
  turnin 1531
  note: Prate Cloudseer in Thousand Needles (53.5, 42.7). Check for a follow-up.
]=]},
[1532]={id=1532,class="shaman",name="Call of Air",level=30,races=" orc skyborneH tauren troll ",prev=0,live=false,group=false,others={1531},links={79360},zone="Thunder Bluff",npc="Xanis Flameweaver",source=[=[format 2
names
  quest 1532 "Call of Air"
guide spf-class-1532
title: Class / Call of Air (#1532)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Air"
  label: cq1532a
  goto "Thunder Bluff" 25.2 21.0 radius=20 optional
  accept 1532
  note: Accept from Xanis Flameweaver in Thunder Bluff (25.2, 21.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Air"
  label: cq1532c
  complete 1532
  note: Find Prate Cloudseer in Thousand Needles.

step "TURN IN Call of Air"
  label: cq1532t
  goto "Thousand Needles" 53.5 42.7 radius=20 optional
  turnin 1532
  note: Prate Cloudseer in Thousand Needles (53.5, 42.7). Check for a follow-up.
]=]},
[1534]={id=1534,class="shaman",name="Call of Water",level=20,races=" orc skyborneH tauren troll ",prev=1536,live=false,group=false,others={},links={220},zone="The Barrens",npc="Brine",source=[=[format 2
names
  quest 1534 "Call of Water"
guide spf-class-1534
title: Class / Call of Water (#1534)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq1534a
  goto "The Barrens" 43.4 77.4 radius=20 optional
  accept 1534
  note: Accept from Brine in The Barrens (43.4, 77.4). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq1534c
  collect 7770 count=1 for=1534
  complete 1534
  note: Fill the Empty Blue Waterskin at the Ruins of Stardust in Ashenvale and return to Brine in the Barrens.  Quest item #7767.

step "TURN IN Call of Water"
  label: cq1534t
  goto "The Barrens" 43.4 77.4 radius=20 optional
  turnin 1534
  note: Brine in The Barrens (43.4, 77.4). Check for a follow-up.
]=]},
[1535]={id=1535,class="shaman",name="Call of Water",level=20,races=" orc skyborneH tauren troll ",prev=1530,live=false,group=false,others={},links={1536},zone="The Barrens",npc="Brine",source=[=[format 2
names
  quest 1535 "Call of Water"
guide spf-class-1535
title: Class / Call of Water (#1535)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq1535a
  goto "The Barrens" 43.4 77.4 radius=20 optional
  accept 1535
  note: Accept from Brine in The Barrens (43.4, 77.4). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq1535c
  collect 7769 count=1 for=1535
  complete 1535
  note: Fill the Empty Brown Waterskin at the watering hole below Brine's hut and return it to her in the Barrens.  Quest item #7766.

step "TURN IN Call of Water"
  label: cq1535t
  goto "The Barrens" 43.4 77.4 radius=20 optional
  turnin 1535
  note: Brine in The Barrens (43.4, 77.4). Check for a follow-up.
]=]},
[1536]={id=1536,class="shaman",name="Call of Water",level=20,races=" orc skyborneH tauren troll ",prev=1535,live=false,group=false,others={},links={1534},zone="The Barrens",npc="Brine",source=[=[format 2
names
  quest 1536 "Call of Water"
guide spf-class-1536
title: Class / Call of Water (#1536)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq1536a
  goto "The Barrens" 43.4 77.4 radius=20 optional
  accept 1536
  note: Accept from Brine in The Barrens (43.4, 77.4). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq1536c
  collect 7771 count=1 for=1536
  complete 1536
  note: Fill the Empty Red Waterskin at the well in Tarren Mill and return to Brine in the Barrens.  Quest item #7768.

step "TURN IN Call of Water"
  label: cq1536t
  goto "The Barrens" 43.4 77.4 radius=20 optional
  turnin 1536
  note: Brine in The Barrens (43.4, 77.4). Check for a follow-up.
]=]},
[1598]={id=1598,class="warlock",name="The Stolen Tome",level=1,races=" human ",prev=0,live=false,group=false,others={},links={},zone="Elwynn Forest",npc="Drusilla La Salle",source=[=[format 2
names
  quest 1598 "The Stolen Tome"
guide spf-class-1598
title: Class / The Stolen Tome (#1598)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Stolen Tome"
  label: cq1598a
  goto "Elwynn Forest" 49.9 42.6 radius=20 optional
  accept 1598
  note: Accept from Drusilla La Salle in Elwynn Forest (49.9, 42.6). Confirm the offer before accepting.

step "COMPLETE The Stolen Tome"
  label: cq1598c
  goto "Elwynn Forest" 56.70 44.01 radius=20 optional
  collect 6785 count=1 for=1598
  complete 1598
  note: Retrieve the Powers of the Void for Drusilla La Salle.

step "TURN IN The Stolen Tome"
  label: cq1598t
  goto "Elwynn Forest" 49.9 42.7 radius=20 optional
  turnin 1598
  note: Drusilla La Salle in Elwynn Forest (49.9, 42.7). Check for a follow-up.
]=]},
[1599]={id=1599,class="warlock",name="Beginnings",level=1,races=" gnome ",prev=0,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Alamar Grimm",source=[=[format 2
names
  quest 1599 "Beginnings"
guide spf-class-1599
title: Class / Beginnings (#1599)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Beginnings"
  label: cq1599a
  goto "Dun Morogh" 28.6 66.1 radius=20 optional
  accept 1599
  note: Accept from Alamar Grimm in Dun Morogh (28.6, 66.1). Confirm the offer before accepting.

step "COMPLETE Beginnings"
  label: cq1599c
  collect 6753 count=3 for=1599
  complete 1599
  note: Bring 3 Feather Charms to Alamar Grimm in Anvilmar.

step "TURN IN Beginnings"
  label: cq1599t
  goto "Dun Morogh" 28.7 66.1 radius=20 optional
  turnin 1599
  note: Alamar Grimm in Dun Morogh (28.7, 66.1). Check for a follow-up.
]=]},
[1638]={id=1638,class="warrior",name="A Warrior's Training",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={1679,1684},links={1639},zone="Elwynn Forest",npc="Lyria Du Lac",source=[=[format 2
names
  quest 1638 "A Warrior's Training"
guide spf-class-1638
title: Class / A Warrior's Training (#1638)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Warrior's Training"
  label: cq1638a
  goto "Elwynn Forest" 41.0 65.8 radius=20 optional
  accept 1638
  note: Accept from Lyria Du Lac in Elwynn Forest (41.0, 65.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE A Warrior's Training"
  label: cq1638c
  complete 1638
  note: Speak with Harry Burlguard.

step "TURN IN A Warrior's Training"
  label: cq1638t
  goto "Stormwind City" 77.1 53.3 radius=20 optional
  turnin 1638
  note: Harry Burlguard in Stormwind City (77.1, 53.3). Check for a follow-up.
]=]},
[1639]={id=1639,class="warrior",name="Bartleby the Drunk",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=1638,live=false,group=false,others={1678,1683},links={1640},zone="Stormwind City",npc="Harry Burlguard",source=[=[format 2
names
  quest 1639 "Bartleby the Drunk"
guide spf-class-1639
title: Class / Bartleby the Drunk (#1639)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Bartleby the Drunk"
  label: cq1639a
  goto "Stormwind City" 77.1 53.3 radius=20 optional
  accept 1639
  note: Accept from Harry Burlguard in Stormwind City (77.1, 53.3). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Bartleby the Drunk"
  label: cq1639c
  complete 1639
  note: Speak with Bartleby.

step "TURN IN Bartleby the Drunk"
  label: cq1639t
  goto "Stormwind City" 76.8 52.6 radius=20 optional
  turnin 1639
  note: Bartleby in Stormwind City (76.8, 52.6). Check for a follow-up.
]=]},
[1640]={id=1640,class="warrior",name="Beat Bartleby",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=1639,live=false,group=false,others={},links={1665},zone="Stormwind City",npc="Bartleby",source=[=[format 2
names
  quest 1640 "Beat Bartleby"
guide spf-class-1640
title: Class / Beat Bartleby (#1640)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Beat Bartleby"
  label: cq1640a
  goto "Stormwind City" 76.8 52.5 radius=20 optional
  accept 1640
  note: Accept from Bartleby in Stormwind City (76.8, 52.5). Confirm the offer before accepting.

step "COMPLETE Beat Bartleby"
  label: cq1640c
  goto "Stormwind City" 76.7 52.8 radius=20 optional
  complete 1640
  note: Beat Bartleby, then talk to him.

step "TURN IN Beat Bartleby"
  label: cq1640t
  goto "Stormwind City" 76.8 52.6 radius=20 optional
  turnin 1640
  note: Bartleby in Stormwind City (76.8, 52.6). Check for a follow-up.
]=]},
[1641]={id=1641,class="paladin",name="The Tome of Divinity",level=12,races=" human ",prev=0,live=true,group=false,others={},links={},zone="Stormwind City",npc="Duthorian Rall",source=[=[format 2
names
  quest 1641 "The Tome of Divinity"
guide spf-class-1641
title: Class / The Tome of Divinity (#1641)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1641a
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  accept 1641
  note: Accept from Duthorian Rall in Stormwind City (50.5, 47.5). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1641c
  complete 1641
  note: Check the live quest text for instructions.

step "TURN IN The Tome of Divinity"
  label: cq1641t
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  turnin 1641
  note: Duthorian Rall in Stormwind City (50.5, 47.5). Check for a follow-up.
]=]},
[1642]={id=1642,class="paladin",name="The Tome of Divinity",level=12,races=" human ",prev=0,live=true,group=false,others={},links={1643},zone="",npc="",source=[=[format 2
names
  quest 1642 "The Tome of Divinity"
guide spf-class-1642
title: Class / The Tome of Divinity (#1642)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1642a
  accept 1642
  note: Check your quest item or the live offer.. Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1642c
  complete 1642
  note: Speak to Duthorian Rall in Stormwind.

step "TURN IN The Tome of Divinity"
  label: cq1642t
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  turnin 1642
  note: Duthorian Rall in Stormwind City (50.5, 47.5). Check for a follow-up.
]=]},
[1643]={id=1643,class="paladin",name="The Tome of Divinity",level=12,races=" human ",prev=1642,live=false,group=false,others={},links={1644},zone="Stormwind City",npc="Duthorian Rall",source=[=[format 2
names
  quest 1643 "The Tome of Divinity"
guide spf-class-1643
title: Class / The Tome of Divinity (#1643)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1643a
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  accept 1643
  note: Accept from Duthorian Rall in Stormwind City (50.5, 47.5). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1643c
  complete 1643
  note: Search the Trade District of Stormwind for Stephanie Turner.

step "TURN IN The Tome of Divinity"
  label: cq1643t
  goto "Stormwind City" 63.8 72.2 radius=20 optional
  turnin 1643
  note: Stephanie Turner in Stormwind City (63.8, 72.2). Check for a follow-up.
]=]},
[1644]={id=1644,class="paladin",name="The Tome of Divinity",level=12,races=" human ",prev=1643,live=false,group=false,others={},links={1780},zone="Stormwind City",npc="Stephanie Turner",source=[=[format 2
names
  quest 1644 "The Tome of Divinity"
guide spf-class-1644
title: Class / The Tome of Divinity (#1644)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1644a
  goto "Stormwind City" 63.8 72.2 radius=20 optional
  accept 1644
  note: Accept from Stephanie Turner in Stormwind City (63.8, 72.2). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1644c
  collect 2589 count=10 for=1644
  complete 1644
  note: Bring 10 Linen Cloth to Stephanie Turner in Stormwind.

step "TURN IN The Tome of Divinity"
  label: cq1644t
  goto "Stormwind City" 63.8 72.2 radius=20 optional
  turnin 1644
  note: Stephanie Turner in Stormwind City (63.8, 72.2). Check for a follow-up.
]=]},
[1645]={id=1645,class="paladin",name="The Tome of Divinity",level=12,races=" dwarf ",prev=0,live=true,group=false,others={},links={},zone="Ironforge",npc="Tiza Battleforge",source=[=[format 2
names
  quest 1645 "The Tome of Divinity"
guide spf-class-1645
title: Class / The Tome of Divinity (#1645)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1645a
  goto "Ironforge" 27.4 12.0 radius=20 optional
  accept 1645
  note: Accept from Tiza Battleforge in Ironforge (27.4, 12.0). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1645c
  complete 1645
  note: Check the live quest text for instructions.

step "TURN IN The Tome of Divinity"
  label: cq1645t
  goto "Ironforge" 27.6 12.2 radius=20 optional
  turnin 1645
  note: Tiza Battleforge in Ironforge (27.6, 12.2). Check for a follow-up.
]=]},
[1646]={id=1646,class="paladin",name="The Tome of Divinity",level=12,races=" dwarf ",prev=0,live=false,group=false,others={},links={1647},zone="Ironforge",npc="Tiza Battleforge",source=[=[format 2
names
  quest 1646 "The Tome of Divinity"
guide spf-class-1646
title: Class / The Tome of Divinity (#1646)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1646a
  goto "Ironforge" 27.4 12.0 radius=20 optional
  accept 1646
  note: Accept from Tiza Battleforge in Ironforge (27.4, 12.0). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1646c
  complete 1646
  note: Speak to Tiza Battleforge in Ironforge.

step "TURN IN The Tome of Divinity"
  label: cq1646t
  goto "Ironforge" 27.6 12.2 radius=20 optional
  turnin 1646
  note: Tiza Battleforge in Ironforge (27.6, 12.2). Check for a follow-up.
]=]},
[1647]={id=1647,class="paladin",name="The Tome of Divinity",level=12,races=" dwarf ",prev=1646,live=false,group=false,others={},links={1648},zone="Ironforge",npc="Tiza Battleforge",source=[=[format 2
names
  quest 1647 "The Tome of Divinity"
guide spf-class-1647
title: Class / The Tome of Divinity (#1647)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1647a
  goto "Ironforge" 27.4 12.0 radius=20 optional
  accept 1647
  note: Accept from Tiza Battleforge in Ironforge (27.4, 12.0). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1647c
  complete 1647
  note: Search the outer ring of Ironforge for John Turner.

step "TURN IN The Tome of Divinity"
  label: cq1647t
  goto "Ironforge" 23.3 61.9 radius=20 optional
  turnin 1647
  note: John Turner in Ironforge (23.3, 61.9). Check for a follow-up.
]=]},
[1648]={id=1648,class="paladin",name="The Tome of Divinity",level=12,races=" dwarf ",prev=1647,live=false,group=false,others={},links={1778},zone="Ironforge",npc="John Turner",source=[=[format 2
names
  quest 1648 "The Tome of Divinity"
guide spf-class-1648
title: Class / The Tome of Divinity (#1648)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1648a
  goto "Ironforge" 27.6 70.6 radius=20 optional
  accept 1648
  note: Accept from John Turner in Ironforge (27.6, 70.6). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1648c
  goto "Ironforge" 23.35 62.64 radius=20 optional
  collect 2589 count=10 for=1648
  complete 1648
  note: Bring 10 Linen Cloth to John Turner in Ironforge.

step "TURN IN The Tome of Divinity"
  label: cq1648t
  goto "Ironforge" 23.3 61.9 radius=20 optional
  turnin 1648
  note: John Turner in Ironforge (23.3, 61.9). Check for a follow-up.
]=]},
[1649]={id=1649,class="paladin",name="The Tome of Valor",level=20,races=" dwarf human ",prev=0,live=true,group=false,others={},links={1650},zone="",npc="",source=[=[format 2
names
  quest 1649 "The Tome of Valor"
guide spf-class-1649
title: Class / The Tome of Valor (#1649)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Valor"
  label: cq1649a
  accept 1649
  note: Check your quest item or the live offer.. Confirm the offer before accepting.

step "COMPLETE The Tome of Valor"
  label: cq1649c
  complete 1649
  note: Speak to Duthorian Rall in Stormwind.

step "TURN IN The Tome of Valor"
  label: cq1649t
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  turnin 1649
  note: Duthorian Rall in Stormwind City (50.5, 47.5). Check for a follow-up.
]=]},
[1650]={id=1650,class="paladin",name="The Tome of Valor",level=20,races=" dwarf human ",prev=1649,live=false,group=false,others={},links={1651},zone="Stormwind City",npc="Duthorian Rall",source=[=[format 2
names
  quest 1650 "The Tome of Valor"
guide spf-class-1650
title: Class / The Tome of Valor (#1650)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Valor"
  label: cq1650a
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  accept 1650
  note: Accept from Duthorian Rall in Stormwind City (50.5, 47.5). Confirm the offer before accepting.

step "COMPLETE The Tome of Valor"
  label: cq1650c
  complete 1650
  note: Find Daphne Stilwell in Westfall.

step "TURN IN The Tome of Valor"
  label: cq1650t
  goto "Westfall" 41.7 89.2 radius=20 optional
  turnin 1650
  note: Daphne Stilwell in Westfall (41.7, 89.2). Check for a follow-up.
]=]},
[1651]={id=1651,class="paladin",name="The Tome of Valor",level=20,races=" dwarf human ",prev=1650,live=false,group=false,others={},links={1652},zone="Westfall",npc="Daphne Stilwell",source=[=[format 2
names
  quest 1651 "The Tome of Valor"
guide spf-class-1651
title: Class / The Tome of Valor (#1651)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Valor"
  label: cq1651a
  goto "Westfall" 42.4 88.4 radius=20 optional
  accept 1651
  note: Accept from Daphne Stilwell in Westfall (42.4, 88.4). Confirm the offer before accepting.

step "COMPLETE The Tome of Valor"
  label: cq1651c
  complete 1651
  note: Defend Daphne Stilwell from the Defias attack. Neither of your spirits must be released from their mortal coils if you wish to succeed. After you are successful, speak to Daphne Stilwell again.

step "TURN IN The Tome of Valor"
  label: cq1651t
  goto "Westfall" 41.7 89.2 radius=20 optional
  turnin 1651
  note: Daphne Stilwell in Westfall (41.7, 89.2). Check for a follow-up.
]=]},
[1652]={id=1652,class="paladin",name="The Tome of Valor",level=20,races="  ",prev=1651,live=true,group=false,others={},links={1653},zone="",npc="Daphne Stilwell",source=[=[format 2
names
  quest 1652 "The Tome of Valor"
guide spf-class-1652
title: Class / The Tome of Valor (#1652)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Valor"
  label: cq1652a
  accept 1652
  note: Accept from Daphne Stilwell. Confirm the offer before accepting.

step "COMPLETE The Tome of Valor"
  label: cq1652c
  complete 1652
  note: Speak to Duthorian Rall in Stormwind.

step "TURN IN The Tome of Valor"
  label: cq1652t
  turnin 1652
  note: Duthorian Rall. Check for a follow-up.
]=]},
[1653]={id=1653,class="paladin",name="The Test of Righteousness",level=20,races=" dwarf human ",prev=1652,live=true,group=true,others={},links={1654},zone="Stormwind City",npc="Duthorian Rall",source=[=[format 2
names
  quest 1653 "The Test of Righteousness"
guide spf-class-1653
title: Class / The Test of Righteousness (#1653)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Test of Righteousness"
  label: cq1653a
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  accept 1653
  note: Accept from Duthorian Rall in Stormwind City (50.5, 47.5). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Test of Righteousness"
  label: cq1653c
  complete 1653
  note: Group, elite or instance quest. Speak to Jordan Stilwell in Ironforge

step "TURN IN The Test of Righteousness"
  label: cq1653t
  goto "Dun Morogh" 52.5 36.9 radius=20 optional
  turnin 1653
  note: Jordan Stilwell in Dun Morogh (52.5, 36.9). Check for a follow-up.
]=]},
[1654]={id=1654,class="paladin",name="The Test of Righteousness",level=20,races=" dwarf human ",prev=1653,live=true,group=true,others={},links={1806},zone="Dun Morogh",npc="Jordan Stilwell",source=[=[format 2
names
  quest 1654 "The Test of Righteousness"
guide spf-class-1654
title: Class / The Test of Righteousness (#1654)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Test of Righteousness"
  label: cq1654a
  goto "Dun Morogh" 52.6 36.8 radius=20 optional
  accept 1654
  note: Accept from Jordan Stilwell in Dun Morogh (52.6, 36.8). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Test of Righteousness"
  label: cq1654c
  collect 6994 count=1 for=1654
  collect 6993 count=1 for=1654
  collect 6895 count=1 for=1654
  collect 7083 count=1 for=1654
  complete 1654
  note: Group, elite or instance quest. Using Jordan's Weapon Notes, find some Whitestone Oak Lumber, Bailor's Refined Ore Shipment, Jordan's Smithing Hammer, and a Kor Gem, and return them to Jordan Stilwell in Ironforge.  Quest item #6996.

step "TURN IN The Test of Righteousness"
  label: cq1654t
  goto "Dun Morogh" 52.5 36.9 radius=20 optional
  turnin 1654
  note: Jordan Stilwell in Dun Morogh (52.5, 36.9). Check for a follow-up.
]=]},
[1655]={id=1655,class="paladin",name="Bailor's Ore Shipment",level=20,races=" dwarf human ",prev=-1654,live=true,group=true,others={},links={},zone="Loch Modan",npc="Bailor Stonehand",source=[=[format 2
names
  quest 1655 "Bailor's Ore Shipment"
guide spf-class-1655
title: Class / Bailor's Ore Shipment (#1655)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Bailor's Ore Shipment"
  label: cq1655a
  goto "Loch Modan" 36.0 45.0 radius=20 optional
  accept 1655
  note: Accept from Bailor Stonehand in Loch Modan (36.0, 45.0). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Bailor's Ore Shipment"
  label: cq1655c
  collect 6992 count=1 for=1655
  complete 1655
  note: Group, elite or instance quest. Bring Jordan's Ore Shipment to Bailor Stonehand in Loch Modan.

step "TURN IN Bailor's Ore Shipment"
  label: cq1655t
  goto "Loch Modan" 36.0 44.9 radius=20 optional
  turnin 1655
  note: Bailor Stonehand in Loch Modan (36.0, 44.9). Check for a follow-up.
]=]},
[1661]={id=1661,class="paladin",name="The Tome of Nobility",level=40,races=" dwarf human ",prev=0,live=false,group=false,others={},links={},zone="Stormwind City",npc="Duthorian Rall",source=[=[format 2
names
  quest 1661 "The Tome of Nobility"
guide spf-class-1661
title: Class / The Tome of Nobility (#1661)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Nobility"
  label: cq1661a
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  accept 1661
  note: Accept from Duthorian Rall in Stormwind City (50.5, 47.5). Confirm the offer before accepting.

step "COMPLETE The Tome of Nobility"
  label: cq1661c
  complete 1661
  note: Speak to Duthorian Rall in Stormwind.

step "TURN IN The Tome of Nobility"
  label: cq1661t
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  turnin 1661
  note: Duthorian Rall in Stormwind City (50.5, 47.5). Check for a follow-up.
]=]},
[1665]={id=1665,class="warrior",name="Bartleby's Mug",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=1640,live=false,group=false,others={},links={1666},zone="Stormwind City",npc="Bartleby",source=[=[format 2
names
  quest 1665 "Bartleby's Mug"
guide spf-class-1665
title: Class / Bartleby's Mug (#1665)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Bartleby's Mug"
  label: cq1665a
  goto "Stormwind City" 76.8 52.5 radius=20 optional
  accept 1665
  note: Accept from Bartleby in Stormwind City (76.8, 52.5). Confirm the offer before accepting.

step "COMPLETE Bartleby's Mug"
  label: cq1665c
  complete 1665
  note: Bring Bartleby's Mug to Burlguard  Quest item #6781.

step "TURN IN Bartleby's Mug"
  label: cq1665t
  goto "Stormwind City" 77.1 53.3 radius=20 optional
  turnin 1665
  note: Harry Burlguard in Stormwind City (77.1, 53.3). Check for a follow-up.
]=]},
[1666]={id=1666,class="warrior",name="Marshal Haggard",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=1665,live=false,group=false,others={},links={1667},zone="Stormwind City",npc="Harry Burlguard",source=[=[format 2
names
  quest 1666 "Marshal Haggard"
guide spf-class-1666
title: Class / Marshal Haggard (#1666)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Marshal Haggard"
  label: cq1666a
  goto "Stormwind City" 77.1 53.3 radius=20 optional
  accept 1666
  note: Accept from Harry Burlguard in Stormwind City (77.1, 53.3). Confirm the offer before accepting.

step "COMPLETE Marshal Haggard"
  label: cq1666c
  complete 1666
  note: Speak with Marshal Haggard.

step "TURN IN Marshal Haggard"
  label: cq1666t
  goto "Elwynn Forest" 84.6 69.4 radius=20 optional
  turnin 1666
  note: Marshal Haggard in Elwynn Forest (84.6, 69.4). Check for a follow-up.
]=]},
[1667]={id=1667,class="warrior",name="Dead-tooth Jack",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=1666,live=false,group=false,others={},links={},zone="Elwynn Forest",npc="Marshal Haggard",source=[=[format 2
names
  quest 1667 "Dead-tooth Jack"
guide spf-class-1667
title: Class / Dead-tooth Jack (#1667)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Dead-tooth Jack"
  label: cq1667a
  goto "Elwynn Forest" 84.6 69.4 radius=20 optional
  accept 1667
  note: Accept from Marshal Haggard in Elwynn Forest (84.6, 69.4). Confirm the offer before accepting.

step "COMPLETE Dead-tooth Jack"
  label: cq1667c
  goto "Elwynn Forest" 89.36 78.85 radius=20 optional
  collect 6782 count=1 for=1667
  complete 1667
  note: Retrieve Haggard's Badge from Dead-tooth Jack's camp, and return to Marshal Haggard.

step "TURN IN Dead-tooth Jack"
  label: cq1667t
  goto "Elwynn Forest" 84.6 69.4 radius=20 optional
  turnin 1667
  note: Marshal Haggard in Elwynn Forest (84.6, 69.4). Check for a follow-up.
]=]},
[1678]={id=1678,class="warrior",name="Vejrek",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={1639,1683},links={1680},zone="Ironforge",npc="Muren Stormpike",source=[=[format 2
names
  quest 1678 "Vejrek"
guide spf-class-1678
title: Class / Vejrek (#1678)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Vejrek"
  label: cq1678a
  goto "Ironforge" 70.6 90.4 radius=20 optional
  accept 1678
  note: Accept from Muren Stormpike in Ironforge (70.6, 90.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Vejrek"
  label: cq1678c
  goto "Dun Morogh" 27.66 57.78 radius=20 optional
  collect 6799 count=1 for=1678
  complete 1678
  note: Bring Vejrek's Head to Muren Stormpike in Ironforge.

step "TURN IN Vejrek"
  label: cq1678t
  goto "Ironforge" 70.8 90.3 radius=20 optional
  turnin 1678
  note: Muren Stormpike in Ironforge (70.8, 90.3). Check for a follow-up.
]=]},
[1679]={id=1679,class="warrior",name="Muren Stormpike",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={1638,1684},links={1678},zone="Dun Morogh",npc="Granis Swiftaxe",source=[=[format 2
names
  quest 1679 "Muren Stormpike"
guide spf-class-1679
title: Class / Muren Stormpike (#1679)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Muren Stormpike"
  label: cq1679a
  goto "Dun Morogh" 47.2 52.6 radius=20 optional
  accept 1679
  note: Accept from Granis Swiftaxe in Dun Morogh (47.2, 52.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Muren Stormpike"
  label: cq1679c
  complete 1679
  note: Speak with Muren Stormpike.

step "TURN IN Muren Stormpike"
  label: cq1679t
  goto "Ironforge" 70.8 90.3 radius=20 optional
  turnin 1679
  note: Muren Stormpike in Ironforge (70.8, 90.3). Check for a follow-up.
]=]},
[1680]={id=1680,class="warrior",name="Tormus Deepforge",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=1678,live=false,group=false,others={},links={1681},zone="Ironforge",npc="Muren Stormpike",source=[=[format 2
names
  quest 1680 "Tormus Deepforge"
guide spf-class-1680
title: Class / Tormus Deepforge (#1680)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tormus Deepforge"
  label: cq1680a
  goto "Ironforge" 70.6 90.4 radius=20 optional
  accept 1680
  note: Accept from Muren Stormpike in Ironforge (70.6, 90.4). Confirm the offer before accepting.

step "COMPLETE Tormus Deepforge"
  label: cq1680c
  complete 1680
  note: Speak with Tormus Deepforge.

step "TURN IN Tormus Deepforge"
  label: cq1680t
  goto "Ironforge" 48.6 42.5 radius=20 optional
  turnin 1680
  note: Tormus Deepforge in Ironforge (48.6, 42.5). Check for a follow-up.
]=]},
[1681]={id=1681,class="warrior",name="Ironband's Compound",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=1680,live=false,group=false,others={},links={1682},zone="Ironforge",npc="Tormus Deepforge",source=[=[format 2
names
  quest 1681 "Ironband's Compound"
guide spf-class-1681
title: Class / Ironband's Compound (#1681)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Ironband's Compound"
  label: cq1681a
  goto "Ironforge" 49.0 42.6 radius=20 optional
  accept 1681
  note: Accept from Tormus Deepforge in Ironforge (49.0, 42.6). Confirm the offer before accepting.

step "COMPLETE Ironband's Compound"
  label: cq1681c
  goto "Dun Morogh" 77.95 62.21 radius=20 optional
  collect 6800 count=1 for=1681
  complete 1681
  note: Bring a load of Umbral Ore to Tormus Deepforge in Ironforge.

step "TURN IN Ironband's Compound"
  label: cq1681t
  goto "Ironforge" 48.6 42.5 radius=20 optional
  turnin 1681
  note: Tormus Deepforge in Ironforge (48.6, 42.5). Check for a follow-up.
]=]},
[1682]={id=1682,class="warrior",name="Grey Iron Weapons",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=1681,live=false,group=false,others={},links={},zone="Ironforge",npc="Tormus Deepforge",source=[=[format 2
names
  quest 1682 "Grey Iron Weapons"
guide spf-class-1682
title: Class / Grey Iron Weapons (#1682)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Grey Iron Weapons"
  label: cq1682a
  goto "Ironforge" 49.0 42.6 radius=20 optional
  accept 1682
  note: Accept from Tormus Deepforge in Ironforge (49.0, 42.6). Confirm the offer before accepting.

step "COMPLETE Grey Iron Weapons"
  label: cq1682c
  complete 1682
  note: Check the live quest text for instructions.

step "TURN IN Grey Iron Weapons"
  label: cq1682t
  goto "Ironforge" 48.6 42.5 radius=20 optional
  turnin 1682
  note: Tormus Deepforge in Ironforge (48.6, 42.5). Check for a follow-up.
]=]},
[1683]={id=1683,class="warrior",name="Vorlus Vilehoof",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={1639,1678},links={1686},zone="Darnassus",npc="Elanaria",source=[=[format 2
names
  quest 1683 "Vorlus Vilehoof"
guide spf-class-1683
title: Class / Vorlus Vilehoof (#1683)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Vorlus Vilehoof"
  label: cq1683a
  goto "Darnassus" 57.3 34.6 radius=20 optional
  accept 1683
  note: Accept from Elanaria in Darnassus (57.3, 34.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Vorlus Vilehoof"
  label: cq1683c
  collect 6805 count=1 for=1683
  complete 1683
  note: Bring the Horn of Vorlus to Elanaria in Darnassus.

step "TURN IN Vorlus Vilehoof"
  label: cq1683t
  goto "Darnassus" 57.3 34.6 radius=20 optional
  turnin 1683
  note: Elanaria in Darnassus (57.3, 34.6). Check for a follow-up.
]=]},
[1684]={id=1684,class="warrior",name="Elanaria",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={1638,1679},links={1683},zone="Darkshore",npc="Sentinel Elissa Starbreeze",source=[=[format 2
names
  quest 1684 "Elanaria"
guide spf-class-1684
title: Class / Elanaria (#1684)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Elanaria"
  label: cq1684a
  goto "Darkshore" 39.0 43.4 radius=20 optional
  accept 1684
  note: Accept from Sentinel Elissa Starbreeze in Darkshore (39.0, 43.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Elanaria"
  label: cq1684c
  complete 1684
  note: Speak with Elanaria.

step "TURN IN Elanaria"
  label: cq1684t
  goto "Darnassus" 57.3 34.6 radius=20 optional
  turnin 1684
  note: Elanaria in Darnassus (57.3, 34.6). Check for a follow-up.
]=]},
[1685]={id=1685,class="warlock",name="Gakin's Summons",level=10,races=" gnome human ",prev=0,live=false,group=false,others={1715},links={1688},zone="Elwynn Forest",npc="Remen Marcot",source=[=[format 2
names
  quest 1685 "Gakin's Summons"
guide spf-class-1685
title: Class / Gakin's Summons (#1685)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Gakin's Summons"
  label: cq1685a
  goto "Elwynn Forest" 44.4 66.2 radius=20 optional
  accept 1685
  note: Accept from Remen Marcot in Elwynn Forest (44.4, 66.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Gakin's Summons"
  label: cq1685c
  complete 1685
  note: Report to Gakin the Darkbinder in the Mage Quarter of Stormwind.

step "TURN IN Gakin's Summons"
  label: cq1685t
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  turnin 1685
  note: Gakin the Darkbinder in Stormwind City (39.2, 85.2). Check for a follow-up.
]=]},
[1686]={id=1686,class="warrior",name="The Shade of Elura",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=1683,live=false,group=false,others={},links={1692},zone="Darnassus",npc="Elanaria",source=[=[format 2
names
  quest 1686 "The Shade of Elura"
guide spf-class-1686
title: Class / The Shade of Elura (#1686)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Shade of Elura"
  label: cq1686a
  goto "Darnassus" 57.8 34.4 radius=20 optional
  accept 1686
  note: Accept from Elanaria in Darnassus (57.8, 34.4). Confirm the offer before accepting.

step "COMPLETE The Shade of Elura"
  label: cq1686c
  goto "Darkshore" 32.00 46.34 radius=20 optional
  collect 6808 count=8 for=1686
  collect 6809 count=1 for=1686
  complete 1686
  note: Bring 8 loads of Elunite Ore and the Medallion of Elura to Elanaria in Darnassus.

step "TURN IN The Shade of Elura"
  label: cq1686t
  goto "Darnassus" 57.3 34.6 radius=20 optional
  turnin 1686
  note: Elanaria in Darnassus (57.3, 34.6). Check for a follow-up.
]=]},
[1688]={id=1688,class="warlock",name="Surena Caledon",level=10,races=" gnome human ",prev=0,live=false,group=false,others={},links={1689},zone="Stormwind City",npc="Gakin the Darkbinder",source=[=[format 2
names
  quest 1688 "Surena Caledon"
guide spf-class-1688
title: Class / Surena Caledon (#1688)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Surena Caledon"
  label: cq1688a
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  accept 1688
  note: Accept from Gakin the Darkbinder in Stormwind City (39.2, 85.2). Confirm the offer before accepting.

step "COMPLETE Surena Caledon"
  label: cq1688c
  goto "Elwynn Forest" 71.02 80.76 radius=20 optional
  collect 6810 count=1 for=1688
  complete 1688
  note: Retrieve Surena's Choker for Gakin the Darkbinder in Stormwind.

step "TURN IN Surena Caledon"
  label: cq1688t
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  turnin 1688
  note: Gakin the Darkbinder in Stormwind City (39.2, 85.2). Check for a follow-up.
]=]},
[1689]={id=1689,class="warlock",name="The Binding",level=0,races=" gnome human ",prev=1688,live=true,group=false,others={},links={},zone="Stormwind City",npc="Gakin the Darkbinder",source=[=[format 2
names
  quest 1689 "The Binding"
guide spf-class-1689
title: Class / The Binding (#1689)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Binding"
  label: cq1689a
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  accept 1689
  note: Accept from Gakin the Darkbinder in Stormwind City (39.2, 85.2). Confirm the offer before accepting.

step "COMPLETE The Binding"
  label: cq1689c
  goto "Stormwind City" 39.2 84.6 radius=20 optional
  complete 1689
  note: Using the Bloodstone Choker, summon and subdue a voidwalker, then return the Bloodstone Choker to Gakin the Darkbinder in Stormwind.  Quest item #6928.

step "TURN IN The Binding"
  label: cq1689t
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  turnin 1689
  note: Gakin the Darkbinder in Stormwind City (39.2, 85.2). Check for a follow-up.
]=]},
[1692]={id=1692,class="warrior",name="Smith Mathiel",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=1686,live=false,group=false,others={},links={1693},zone="Darnassus",npc="Elanaria",source=[=[format 2
names
  quest 1692 "Smith Mathiel"
guide spf-class-1692
title: Class / Smith Mathiel (#1692)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Smith Mathiel"
  label: cq1692a
  goto "Darnassus" 57.4 34.8 radius=20 optional
  accept 1692
  note: Accept from Elanaria in Darnassus (57.4, 34.8). Confirm the offer before accepting.

step "COMPLETE Smith Mathiel"
  label: cq1692c
  complete 1692
  note: Bring the Case of Elunite to Smith Mathiel.  Quest item #6812.

step "TURN IN Smith Mathiel"
  label: cq1692t
  goto "Darnassus" 59.5 45.4 radius=20 optional
  turnin 1692
  note: Mathiel in Darnassus (59.5, 45.4). Check for a follow-up.
]=]},
[1693]={id=1693,class="warrior",name="Weapons of Elunite",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=1692,live=false,group=false,others={},links={},zone="Darnassus",npc="Mathiel",source=[=[format 2
names
  quest 1693 "Weapons of Elunite"
guide spf-class-1693
title: Class / Weapons of Elunite (#1693)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Weapons of Elunite"
  label: cq1693a
  goto "Darnassus" 59.2 45.4 radius=20 optional
  accept 1693
  note: Accept from Mathiel in Darnassus (59.2, 45.4). Confirm the offer before accepting.

step "COMPLETE Weapons of Elunite"
  label: cq1693c
  complete 1693
  note: Check the live quest text for instructions.

step "TURN IN Weapons of Elunite"
  label: cq1693t
  goto "Darnassus" 59.5 45.4 radius=20 optional
  turnin 1693
  note: Mathiel in Darnassus (59.5, 45.4). Check for a follow-up.
]=]},
[1698]={id=1698,class="warrior",name="Yorus Barleybrew",level=20,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={},links={1699},zone="Darnassus",npc="Wu Shen",source=[=[format 2
names
  quest 1698 "Yorus Barleybrew"
guide spf-class-1698
title: Class / Yorus Barleybrew (#1698)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Yorus Barleybrew"
  label: cq1698a
  goto "Darnassus" 48.6 35.6 radius=20 optional
  accept 1698
  note: Accept from Wu Shen in Darnassus (48.6, 35.6). Confirm the offer before accepting.

step "COMPLETE Yorus Barleybrew"
  label: cq1698c
  complete 1698
  note: Speak with Yorus Barleybrew.

step "TURN IN Yorus Barleybrew"
  label: cq1698t
  goto "Redridge Mountains" 21.5 44.7 radius=20 optional
  turnin 1698
  note: Yorus Barleybrew in Redridge Mountains (21.5, 44.7). Check for a follow-up.
]=]},
[1699]={id=1699,class="warrior",name="The Rethban Gauntlet",level=20,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={},links={1702},zone="Redridge Mountains",npc="Yorus Barleybrew",source=[=[format 2
names
  quest 1699 "The Rethban Gauntlet"
guide spf-class-1699
title: Class / The Rethban Gauntlet (#1699)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Rethban Gauntlet"
  label: cq1699a
  goto "Redridge Mountains" 21.5 44.7 radius=20 optional
  accept 1699
  note: Accept from Yorus Barleybrew in Redridge Mountains (21.5, 44.7). Confirm the offer before accepting.

step "COMPLETE The Rethban Gauntlet"
  label: cq1699c
  complete 1699
  note: Enter the Rethban Caverns, reach the first fork, and return to Yorus Barleybrew within the time allowed. You must not die and release your spirit.

step "TURN IN The Rethban Gauntlet"
  label: cq1699t
  goto "Redridge Mountains" 21.5 44.7 radius=20 optional
  turnin 1699
  note: Yorus Barleybrew in Redridge Mountains (21.5, 44.7). Check for a follow-up.
]=]},
[1700]={id=1700,class="warrior",name="Grimand Elmore",level=20,races=" human ",prev=1701,live=false,group=false,others={},links={},zone="Stormwind City",npc="Furen Longbeard",source=[=[format 2
names
  quest 1700 "Grimand Elmore"
guide spf-class-1700
title: Class / Grimand Elmore (#1700)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Grimand Elmore"
  label: cq1700a
  goto "Stormwind City" 64.6 37.2 radius=20 optional
  accept 1700
  note: Accept from Furen Longbeard in Stormwind City (64.6, 37.2). Confirm the offer before accepting.

step "COMPLETE Grimand Elmore"
  label: cq1700c
  complete 1700
  note: Bring Furen's Notes to Grimand Elmore.  Quest item #6926.

step "TURN IN Grimand Elmore"
  label: cq1700t
  goto "Stormwind City" 59.7 33.8 radius=20 optional
  turnin 1700
  note: Grimand Elmore in Stormwind City (59.7, 33.8). Check for a follow-up.
]=]},
[1701]={id=1701,class="warrior",name="Fire Hardened Mail",level=20,races=" dwarf gnome human nightelf skyborneA ",prev=1702,live=true,group=true,others={},links={1700,1703,1704,1782},zone="Stormwind City",npc="Furen Longbeard",source=[=[format 2
names
  quest 1701 "Fire Hardened Mail"
guide spf-class-1701
title: Class / Fire Hardened Mail (#1701)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Fire Hardened Mail"
  label: cq1701a
  goto "Stormwind City" 64.6 37.2 radius=20 optional
  accept 1701
  note: Accept from Furen Longbeard in Stormwind City (64.6, 37.2). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Fire Hardened Mail"
  label: cq1701c
  collect 6838 count=50 for=1701
  collect 6839 count=12 for=1701
  collect 6840 count=1 for=1701
  collect 6841 count=1 for=1701
  complete 1701
  note: Group, elite or instance quest. Gather the materials Furen Longbeard requires, and bring them to him in Stormwind.  Quest item #6842.

step "TURN IN Fire Hardened Mail"
  label: cq1701t
  goto "Stormwind City" 64.6 37.2 radius=20 optional
  turnin 1701
  note: Furen Longbeard in Stormwind City (64.6, 37.2). Check for a follow-up.
]=]},
[1702]={id=1702,class="warrior",name="The Shieldsmith",level=20,races=" dwarf gnome human nightelf skyborneA ",prev=1699,live=false,group=false,others={},links={1701},zone="Redridge Mountains",npc="Yorus Barleybrew",source=[=[format 2
names
  quest 1702 "The Shieldsmith"
guide spf-class-1702
title: Class / The Shieldsmith (#1702)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Shieldsmith"
  label: cq1702a
  goto "Redridge Mountains" 21.5 44.7 radius=20 optional
  accept 1702
  note: Accept from Yorus Barleybrew in Redridge Mountains (21.5, 44.7). Confirm the offer before accepting.

step "COMPLETE The Shieldsmith"
  label: cq1702c
  complete 1702
  note: Bring the Cask of Scalder to Furen Longbeard.  Quest item #6843.

step "TURN IN The Shieldsmith"
  label: cq1702t
  goto "Stormwind City" 64.6 37.2 radius=20 optional
  turnin 1702
  note: Furen Longbeard in Stormwind City (64.6, 37.2). Check for a follow-up.
]=]},
[1703]={id=1703,class="warrior",name="Mathiel",level=20,races=" nightelf ",prev=1701,live=false,group=false,others={},links={1710},zone="Stormwind City",npc="Furen Longbeard",source=[=[format 2
names
  quest 1703 "Mathiel"
guide spf-class-1703
title: Class / Mathiel (#1703)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Mathiel"
  label: cq1703a
  goto "Stormwind City" 64.6 37.2 radius=20 optional
  accept 1703
  note: Accept from Furen Longbeard in Stormwind City (64.6, 37.2). Confirm the offer before accepting.

step "COMPLETE Mathiel"
  label: cq1703c
  complete 1703
  note: Bring Furen's Notes to Mathiel.  Quest item #6926.

step "TURN IN Mathiel"
  label: cq1703t
  goto "Darnassus" 59.5 45.4 radius=20 optional
  turnin 1703
  note: Mathiel in Darnassus (59.5, 45.4). Check for a follow-up.
]=]},
[1704]={id=1704,class="warrior",name="Klockmort Spannerspan",level=20,races=" dwarf gnome ",prev=1701,live=false,group=false,others={},links={1708},zone="Stormwind City",npc="Furen Longbeard",source=[=[format 2
names
  quest 1704 "Klockmort Spannerspan"
guide spf-class-1704
title: Class / Klockmort Spannerspan (#1704)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Klockmort Spannerspan"
  label: cq1704a
  goto "Stormwind City" 64.6 37.2 radius=20 optional
  accept 1704
  note: Accept from Furen Longbeard in Stormwind City (64.6, 37.2). Confirm the offer before accepting.

step "COMPLETE Klockmort Spannerspan"
  label: cq1704c
  complete 1704
  note: Bring Furen's Notes to Klockmort Spannerspan.  Quest item #6926.

step "TURN IN Klockmort Spannerspan"
  label: cq1704t
  goto "Ironforge" 67.9 46.1 radius=20 optional
  turnin 1704
  note: Klockmort Spannerspan in Ironforge (67.9, 46.1). Check for a follow-up.
]=]},
[1705]={id=1705,class="warrior",name="Burning Blood",level=20,races=" dwarf gnome human nightelf skyborneA ",prev=1782,live=false,group=false,others={},links={1706},zone="Stormwind City",npc="Grimand Elmore",source=[=[format 2
names
  quest 1705 "Burning Blood"
guide spf-class-1705
title: Class / Burning Blood (#1705)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Burning Blood"
  label: cq1705a
  goto "Stormwind City" 59.7 33.8 radius=20 optional
  accept 1705
  note: Accept from Grimand Elmore in Stormwind City (59.7, 33.8). Confirm the offer before accepting.

step "COMPLETE Burning Blood"
  label: cq1705c
  collect 6844 count=20 for=1705
  collect 6845 count=1 for=1705
  complete 1705
  note: Bring 20 vials of Burning Blood and 1 Burning Rock to Grimand Elmore in Stormwind.

step "TURN IN Burning Blood"
  label: cq1705t
  goto "Stormwind City" 59.7 33.8 radius=20 optional
  turnin 1705
  note: Grimand Elmore in Stormwind City (59.7, 33.8). Check for a follow-up.
]=]},
[1706]={id=1706,class="warrior",name="Grimand's Armor",level=20,races=" dwarf gnome human nightelf skyborneA ",prev=1705,live=false,group=false,others={},links={},zone="Stormwind City",npc="Grimand Elmore",source=[=[format 2
names
  quest 1706 "Grimand's Armor"
guide spf-class-1706
title: Class / Grimand's Armor (#1706)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Grimand's Armor"
  label: cq1706a
  goto "Stormwind City" 59.7 33.8 radius=20 optional
  accept 1706
  note: Accept from Grimand Elmore in Stormwind City (59.7, 33.8). Confirm the offer before accepting.

step "COMPLETE Grimand's Armor"
  label: cq1706c
  complete 1706
  note: Check the live quest text for instructions.

step "TURN IN Grimand's Armor"
  label: cq1706t
  goto "Stormwind City" 59.7 33.8 radius=20 optional
  turnin 1706
  note: Grimand Elmore in Stormwind City (59.7, 33.8). Check for a follow-up.
]=]},
[1708]={id=1708,class="warrior",name="Iron Coral",level=20,races=" dwarf gnome ",prev=0,live=false,group=false,others={},links={1709},zone="Ironforge",npc="Klockmort Spannerspan",source=[=[format 2
names
  quest 1708 "Iron Coral"
guide spf-class-1708
title: Class / Iron Coral (#1708)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Iron Coral"
  label: cq1708a
  goto "Ironforge" 68.2 46.2 radius=20 optional
  accept 1708
  note: Accept from Klockmort Spannerspan in Ironforge (68.2, 46.2). Confirm the offer before accepting.

step "COMPLETE Iron Coral"
  label: cq1708c
  collect 6848 count=20 for=1708
  complete 1708
  note: Bring 20 loads of Searing Coral to Klockmort Spannerspan in Ironforge.

step "TURN IN Iron Coral"
  label: cq1708t
  goto "Ironforge" 67.9 46.1 radius=20 optional
  turnin 1708
  note: Klockmort Spannerspan in Ironforge (67.9, 46.1). Check for a follow-up.
]=]},
[1709]={id=1709,class="warrior",name="Klockmort's Creation",level=20,races=" dwarf gnome ",prev=1708,live=false,group=false,others={},links={},zone="Ironforge",npc="Klockmort Spannerspan",source=[=[format 2
names
  quest 1709 "Klockmort's Creation"
guide spf-class-1709
title: Class / Klockmort's Creation (#1709)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Klockmort's Creation"
  label: cq1709a
  goto "Ironforge" 68.2 46.2 radius=20 optional
  accept 1709
  note: Accept from Klockmort Spannerspan in Ironforge (68.2, 46.2). Confirm the offer before accepting.

step "COMPLETE Klockmort's Creation"
  label: cq1709c
  complete 1709
  note: Check the live quest text for instructions.

step "TURN IN Klockmort's Creation"
  label: cq1709t
  goto "Ironforge" 67.9 46.1 radius=20 optional
  turnin 1709
  note: Klockmort Spannerspan in Ironforge (67.9, 46.1). Check for a follow-up.
]=]},
[1710]={id=1710,class="warrior",name="Sunscorched Shells",level=20,races=" nightelf ",prev=0,live=false,group=false,others={},links={1711},zone="Darnassus",npc="Mathiel",source=[=[format 2
names
  quest 1710 "Sunscorched Shells"
guide spf-class-1710
title: Class / Sunscorched Shells (#1710)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Sunscorched Shells"
  label: cq1710a
  goto "Darnassus" 59.2 45.4 radius=20 optional
  accept 1710
  note: Accept from Mathiel in Darnassus (59.2, 45.4). Confirm the offer before accepting.

step "COMPLETE Sunscorched Shells"
  label: cq1710c
  collect 6849 count=20 for=1710
  complete 1710
  note: Bring 20 Sunscorched Shells to Mathiel in Darnassus.

step "TURN IN Sunscorched Shells"
  label: cq1710t
  goto "Darnassus" 59.5 45.4 radius=20 optional
  turnin 1710
  note: Mathiel in Darnassus (59.5, 45.4). Check for a follow-up.
]=]},
[1711]={id=1711,class="warrior",name="Mathiel's Armor",level=20,races=" nightelf ",prev=1710,live=false,group=false,others={},links={},zone="Darnassus",npc="Mathiel",source=[=[format 2
names
  quest 1711 "Mathiel's Armor"
guide spf-class-1711
title: Class / Mathiel's Armor (#1711)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Mathiel's Armor"
  label: cq1711a
  goto "Darnassus" 59.2 45.4 radius=20 optional
  accept 1711
  note: Accept from Mathiel in Darnassus (59.2, 45.4). Confirm the offer before accepting.

step "COMPLETE Mathiel's Armor"
  label: cq1711c
  complete 1711
  note: Check the live quest text for instructions.

step "TURN IN Mathiel's Armor"
  label: cq1711t
  goto "Darnassus" 59.5 45.4 radius=20 optional
  turnin 1711
  note: Mathiel in Darnassus (59.5, 45.4). Check for a follow-up.
]=]},
[1712]={id=1712,class="warrior",name="Cyclonian",level=30,races=" dwarf gnome human nightelf orc skyborneA skyborneH tauren troll undead ",prev=1791,live=false,group=false,others={},links={1713},zone="Alterac Mountains",npc="Bath'rah the Windwatcher",source=[=[format 2
names
  quest 1712 "Cyclonian"
guide spf-class-1712
title: Class / Cyclonian (#1712)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Cyclonian"
  label: cq1712a
  goto "Alterac Mountains" 80.4 66.8 radius=20 optional
  accept 1712
  note: Accept from Bath'rah the Windwatcher in Alterac Mountains (80.4, 66.8). Confirm the offer before accepting.

step "COMPLETE Cyclonian"
  label: cq1712c
  collect 3357 count=8 for=1712
  collect 3901 count=30 for=1712
  collect 6851 count=1 for=1712
  complete 1712
  note: Bring the items on Bath'rah's Parchment to Bath'rah the Windwatcher in Alterac.  Quest item #6929.

step "TURN IN Cyclonian"
  label: cq1712t
  goto "Alterac Mountains" 80.5 66.9 radius=20 optional
  turnin 1712
  note: Bath'rah the Windwatcher in Alterac Mountains (80.5, 66.9). Check for a follow-up.
]=]},
[1713]={id=1713,class="warrior",name="The Summoning",level=30,races=" dwarf gnome human nightelf orc skyborneA skyborneH tauren troll undead ",prev=1712,live=true,group=true,others={},links={1792},zone="Alterac Mountains",npc="Bath'rah the Windwatcher",source=[=[format 2
names
  quest 1713 "The Summoning"
guide spf-class-1713
title: Class / The Summoning (#1713)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Summoning"
  label: cq1713a
  goto "Alterac Mountains" 80.4 66.8 radius=20 optional
  accept 1713
  note: Accept from Bath'rah the Windwatcher in Alterac Mountains (80.4, 66.8). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Summoning"
  label: cq1713c
  collect 6894 count=1 for=1713
  complete 1713
  note: Group, elite or instance quest. Bring the Whirlwind Heart to Bath'rah Windwatcher.

step "TURN IN The Summoning"
  label: cq1713t
  goto "Alterac Mountains" 80.5 66.9 radius=20 optional
  turnin 1713
  note: Bath'rah the Windwatcher in Alterac Mountains (80.5, 66.9). Check for a follow-up.
]=]},
[1714]={id=1714,class="warrior",name="Essence of the Exile",level=30,races="  ",prev=-1712,live=true,group=false,others={},links={},zone="",npc="Bath'rah's Cauldron",source=[=[format 2
names
  quest 1714 "Essence of the Exile"
guide spf-class-1714
title: Class / Essence of the Exile (#1714)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Essence of the Exile"
  label: cq1714a
  accept 1714
  note: Accept from Bath'rah's Cauldron. Confirm the offer before accepting.

step "COMPLETE Essence of the Exile"
  label: cq1714c
  collect 4480 count=8 for=1714
  collect 4479 count=8 for=1714
  collect 4481 count=8 for=1714
  complete 1714
  note: Check the live quest text for instructions.

step "TURN IN Essence of the Exile"
  label: cq1714t
  turnin 1714
  note: Bath'rah's Cauldron. Check for a follow-up.
]=]},
[1715]={id=1715,class="warlock",name="The Slaughtered Lamb",level=10,races=" gnome human ",prev=0,live=false,group=false,others={1685},links={1688},zone="Ironforge",npc="Lago Blackwrench",source=[=[format 2
names
  quest 1715 "The Slaughtered Lamb"
guide spf-class-1715
title: Class / The Slaughtered Lamb (#1715)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Slaughtered Lamb"
  label: cq1715a
  goto "Ironforge" 47.6 9.6 radius=20 optional
  accept 1715
  note: Accept from Lago Blackwrench in Ironforge (47.6, 9.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Slaughtered Lamb"
  label: cq1715c
  complete 1715
  note: Report to Gakin the Darkbinder in the Mage Quarter of Stormwind.

step "TURN IN The Slaughtered Lamb"
  label: cq1715t
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  turnin 1715
  note: Gakin the Darkbinder in Stormwind City (39.2, 85.2). Check for a follow-up.
]=]},
[1716]={id=1716,class="warlock",name="Devourer of Souls",level=20,races=" gnome human ",prev=0,live=false,group=false,others={},links={1738,65602},zone="Stormwind City",npc="Gakin the Darkbinder",source=[=[format 2
names
  quest 1716 "Devourer of Souls"
guide spf-class-1716
title: Class / Devourer of Souls (#1716)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Devourer of Souls"
  label: cq1716a
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  accept 1716
  note: Accept from Gakin the Darkbinder in Stormwind City (39.2, 85.2). Confirm the offer before accepting.

step "COMPLETE Devourer of Souls"
  label: cq1716c
  complete 1716
  note: Speak with Takar the Seer in the Barrens.

step "TURN IN Devourer of Souls"
  label: cq1716t
  goto "The Barrens" 49.3 57.1 radius=20 optional
  turnin 1716
  note: Takar the Seer in The Barrens (49.3, 57.1). Check for a follow-up.
]=]},
[1717]={id=1717,class="warlock",name="Gakin's Summons",level=20,races=" gnome human ",prev=0,live=false,group=false,others={},links={1716},zone="Ironforge",npc="Lago Blackwrench",source=[=[format 2
names
  quest 1717 "Gakin's Summons"
guide spf-class-1717
title: Class / Gakin's Summons (#1717)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Gakin's Summons"
  label: cq1717a
  goto "Ironforge" 47.6 9.6 radius=20 optional
  accept 1717
  note: Accept from Lago Blackwrench in Ironforge (47.6, 9.6). Confirm the offer before accepting.

step "COMPLETE Gakin's Summons"
  label: cq1717c
  complete 1717
  note: Report to Gakin the Darkbinder in the Mage Quarter of Stormwind.

step "TURN IN Gakin's Summons"
  label: cq1717t
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  turnin 1717
  note: Gakin the Darkbinder in Stormwind City (39.2, 85.2). Check for a follow-up.
]=]},
[1718]={id=1718,class="warrior",alternate={faction="horde",npc="Sorek",zone="Orgrimmar",source=[=[format 2
names
  quest 1718 "The Islander"
guide spf-class-1718
title: Class / The Islander (#1718)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Islander"
  label: cq1718a
  goto "Orgrimmar" 80.2 32.4 radius=20 optional
  accept 1718
  note: Accept from Sorek in Orgrimmar (80.2, 32.4). Confirm the offer before accepting.

step "COMPLETE The Islander"
  label: cq1718c
  complete 1718
  note: Speak with Klannoc Macleod.

step "TURN IN The Islander"
  label: cq1718t
  goto "The Barrens" 68.6 49.2 radius=20 optional
  turnin 1718
  note: Klannoc Macleod in The Barrens (68.6, 49.2). Check for a follow-up.
]=]},name="The Islander",level=30,races=" dwarf gnome human nightelf orc skyborneA skyborneH tauren troll undead ",prev=0,live=false,group=false,others={},links={1719},zone="Ironforge",npc="Kelv Sternhammer",source=[=[format 2
names
  quest 1718 "The Islander"
guide spf-class-1718
title: Class / The Islander (#1718)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Islander"
  label: cq1718a
  goto "Ironforge" 70.6 90.6 radius=20 optional
  accept 1718
  note: Accept from Kelv Sternhammer in Ironforge (70.6, 90.6). Confirm the offer before accepting.

step "COMPLETE The Islander"
  label: cq1718c
  complete 1718
  note: Speak with Klannoc Macleod.

step "TURN IN The Islander"
  label: cq1718t
  goto "The Barrens" 68.6 49.2 radius=20 optional
  turnin 1718
  note: Klannoc Macleod in The Barrens (68.6, 49.2). Check for a follow-up.
]=]},
[1719]={id=1719,class="warrior",name="The Affray",level=30,races=" dwarf gnome human nightelf orc skyborneA skyborneH tauren troll undead ",prev=1718,live=false,group=false,others={},links={1791},zone="The Barrens",npc="Klannoc Macleod",source=[=[format 2
names
  quest 1719 "The Affray"
guide spf-class-1719
title: Class / The Affray (#1719)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Affray"
  label: cq1719a
  goto "The Barrens" 68.6 49.0 radius=20 optional
  accept 1719
  note: Accept from Klannoc Macleod in The Barrens (68.6, 49.0). Confirm the offer before accepting.

step "COMPLETE The Affray"
  label: cq1719c
  complete 1719
  note: Kill Big Will, then speak to Klannoc Macleod on Fray Island.

step "TURN IN The Affray"
  label: cq1719t
  goto "The Barrens" 68.6 49.2 radius=20 optional
  turnin 1719
  note: Klannoc Macleod in The Barrens (68.6, 49.2). Check for a follow-up.
]=]},
[1738]={id=1738,class="warlock",name="Heartswood",level=20,races=" gnome human ",prev=1716,live=false,group=false,others={},links={1739},zone="The Barrens",npc="Takar the Seer",source=[=[format 2
names
  quest 1738 "Heartswood"
guide spf-class-1738
title: Class / Heartswood (#1738)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Heartswood"
  label: cq1738a
  goto "The Barrens" 49.2 57.0 radius=20 optional
  accept 1738
  note: Accept from Takar the Seer in The Barrens (49.2, 57.0). Confirm the offer before accepting.

step "COMPLETE Heartswood"
  label: cq1738c
  collect 6912 count=1 for=1738
  complete 1738
  note: Retrieve the Heartswood from Ashenvale and bring it to Gakin the Darkbinder in the Mage Quarter of Stormwind.

step "TURN IN Heartswood"
  label: cq1738t
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  turnin 1738
  note: Gakin the Darkbinder in Stormwind City (39.2, 85.2). Check for a follow-up.
]=]},
[1739]={id=1739,class="warlock",name="The Binding",level=0,races=" gnome human ",prev=1738,live=true,group=false,others={},links={},zone="Stormwind City",npc="Gakin the Darkbinder",source=[=[format 2
names
  quest 1739 "The Binding"
guide spf-class-1739
title: Class / The Binding (#1739)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Binding"
  label: cq1739a
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  accept 1739
  note: Accept from Gakin the Darkbinder in Stormwind City (39.2, 85.2). Confirm the offer before accepting.

step "COMPLETE The Binding"
  label: cq1739c
  complete 1739
  note: Using the Heartswood Core, summon and subdue a succubus, then return the Heartswood Core to Gakin the Darkbinder in the Slaughtered Lamb.  Quest item #6913.

step "TURN IN The Binding"
  label: cq1739t
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  turnin 1739
  note: Gakin the Darkbinder in Stormwind City (39.2, 85.2). Check for a follow-up.
]=]},
[1740]={id=1740,class="warlock",name="The Orb of Soran'ruk",level=20,races=" gnome human orc undead ",prev=0,live=true,group=true,others={},links={},zone="The Barrens",npc="Doan Karhan",source=[=[format 2
names
  quest 1740 "The Orb of Soran'ruk"
guide spf-class-1740
title: Class / The Orb of Soran'ruk (#1740)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Orb of Soran'ruk"
  label: cq1740a
  goto "The Barrens" 49.2 57.2 radius=20 optional
  accept 1740
  note: Accept from Doan Karhan in The Barrens (49.2, 57.2). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Orb of Soran'ruk"
  label: cq1740c
  collect 6914 count=3 for=1740
  collect 6915 count=1 for=1740
  complete 1740
  note: Group, elite or instance quest. Find 3 Soran'ruk Fragments and 1 Large Soran'ruk Fragment and return them to Doan Karhan in the Barrens.

step "TURN IN The Orb of Soran'ruk"
  label: cq1740t
  goto "The Barrens" 49.3 57.2 radius=20 optional
  turnin 1740
  note: Doan Karhan in The Barrens (49.3, 57.2). Check for a follow-up.
]=]},
[1758]={id=1758,class="warlock",name="Tome of the Cabal",level=30,races=" gnome human ",prev=1798,live=false,group=false,others={},links={1802},zone="The Barrens",npc="Strahad Farsan",source=[=[format 2
names
  quest 1758 "Tome of the Cabal"
guide spf-class-1758
title: Class / Tome of the Cabal (#1758)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tome of the Cabal"
  label: cq1758a
  goto "The Barrens" 62.6 35.4 radius=20 optional
  accept 1758
  note: Accept from Strahad Farsan in The Barrens (62.6, 35.4). Confirm the offer before accepting.

step "COMPLETE Tome of the Cabal"
  label: cq1758c
  complete 1758
  note: Speak with Krom Stoutarm in Ironforge.

step "TURN IN Tome of the Cabal"
  label: cq1758t
  goto "Ironforge" 74.2 9.4 radius=20 optional
  turnin 1758
  note: Krom Stoutarm in Ironforge (74.2, 9.4). Check for a follow-up.
]=]},
[1778]={id=1778,class="paladin",name="The Tome of Divinity",level=12,races=" dwarf ",prev=1648,live=false,group=false,others={},links={1779},zone="Ironforge",npc="John Turner",source=[=[format 2
names
  quest 1778 "The Tome of Divinity"
guide spf-class-1778
title: Class / The Tome of Divinity (#1778)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1778a
  goto "Ironforge" 27.6 70.6 radius=20 optional
  accept 1778
  note: Accept from John Turner in Ironforge (27.6, 70.6). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1778c
  complete 1778
  note: Speak to Tiza Battleforge in Ironforge.

step "TURN IN The Tome of Divinity"
  label: cq1778t
  goto "Ironforge" 27.6 12.2 radius=20 optional
  turnin 1778
  note: Tiza Battleforge in Ironforge (27.6, 12.2). Check for a follow-up.
]=]},
[1779]={id=1779,class="paladin",name="The Tome of Divinity",level=12,races=" dwarf ",prev=1778,live=false,group=false,others={},links={1783},zone="Ironforge",npc="Tiza Battleforge",source=[=[format 2
names
  quest 1779 "The Tome of Divinity"
guide spf-class-1779
title: Class / The Tome of Divinity (#1779)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1779a
  goto "Ironforge" 27.4 12.0 radius=20 optional
  accept 1779
  note: Accept from Tiza Battleforge in Ironforge (27.4, 12.0). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1779c
  complete 1779
  note: Take the Symbol of Life and speak to Muiredon Battleforge in Ironforge.  Quest item #6866.

step "TURN IN The Tome of Divinity"
  label: cq1779t
  goto "Ironforge" 23.5 8.3 radius=20 optional
  turnin 1779
  note: Muiredon Battleforge in Ironforge (23.5, 8.3). Check for a follow-up.
]=]},
[1780]={id=1780,class="paladin",name="The Tome of Divinity",level=12,races=" human ",prev=1644,live=false,group=false,others={},links={1781},zone="Stormwind City",npc="Stephanie Turner",source=[=[format 2
names
  quest 1780 "The Tome of Divinity"
guide spf-class-1780
title: Class / The Tome of Divinity (#1780)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1780a
  goto "Stormwind City" 63.8 72.2 radius=20 optional
  accept 1780
  note: Accept from Stephanie Turner in Stormwind City (63.8, 72.2). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1780c
  complete 1780
  note: Speak to Duthorian Rall in Stormwind.

step "TURN IN The Tome of Divinity"
  label: cq1780t
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  turnin 1780
  note: Duthorian Rall in Stormwind City (50.5, 47.5). Check for a follow-up.
]=]},
[1781]={id=1781,class="paladin",name="The Tome of Divinity",level=12,races=" human ",prev=1780,live=false,group=false,others={},links={1786},zone="Stormwind City",npc="Duthorian Rall",source=[=[format 2
names
  quest 1781 "The Tome of Divinity"
guide spf-class-1781
title: Class / The Tome of Divinity (#1781)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1781a
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  accept 1781
  note: Accept from Duthorian Rall in Stormwind City (50.5, 47.5). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1781c
  complete 1781
  note: Take the Symbol of Life to Gazin Tenorm in Stormwind.  Quest item #6866.

step "TURN IN The Tome of Divinity"
  label: cq1781t
  goto "Stormwind City" 49.5 45.0 radius=20 optional
  turnin 1781
  note: Gazin Tenorm in Stormwind City (49.5, 45.0). Check for a follow-up.
]=]},
[1782]={id=1782,class="warrior",name="Furen's Armor",level=20,races=" dwarf gnome human nightelf skyborneA ",prev=1701,live=false,group=false,others={},links={1705},zone="Stormwind City",npc="Furen Longbeard",source=[=[format 2
names
  quest 1782 "Furen's Armor"
guide spf-class-1782
title: Class / Furen's Armor (#1782)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Furen's Armor"
  label: cq1782a
  goto "Stormwind City" 64.6 37.2 radius=20 optional
  accept 1782
  note: Accept from Furen Longbeard in Stormwind City (64.6, 37.2). Confirm the offer before accepting.

step "COMPLETE Furen's Armor"
  label: cq1782c
  complete 1782
  note: Check the live quest text for instructions.

step "TURN IN Furen's Armor"
  label: cq1782t
  goto "Stormwind City" 64.6 37.2 radius=20 optional
  turnin 1782
  note: Furen Longbeard in Stormwind City (64.6, 37.2). Check for a follow-up.
]=]},
[1783]={id=1783,class="paladin",name="The Tome of Divinity",level=12,races=" dwarf ",prev=1779,live=false,group=false,others={},links={1784},zone="Ironforge",npc="Muiredon Battleforge",source=[=[format 2
names
  quest 1783 "The Tome of Divinity"
guide spf-class-1783
title: Class / The Tome of Divinity (#1783)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1783a
  goto "Ironforge" 23.6 8.6 radius=20 optional
  accept 1783
  note: Accept from Muiredon Battleforge in Ironforge (23.6, 8.6). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1783c
  complete 1783
  note: Take the Symbol of Life and resurrect Narm Faulk in Dun Morogh.

step "TURN IN The Tome of Divinity"
  label: cq1783t
  goto "Dun Morogh" 78.3 58.1 radius=20 optional
  turnin 1783
  note: Narm Faulk in Dun Morogh (78.3, 58.1). Check for a follow-up.
]=]},
[1784]={id=1784,class="paladin",name="The Tome of Divinity",level=12,races=" dwarf ",prev=1783,live=false,group=false,others={},links={1785},zone="Dun Morogh",npc="Narm Faulk",source=[=[format 2
names
  quest 1784 "The Tome of Divinity"
guide spf-class-1784
title: Class / The Tome of Divinity (#1784)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1784a
  goto "Dun Morogh" 78.2 58.0 radius=20 optional
  accept 1784
  note: Accept from Narm Faulk in Dun Morogh (78.2, 58.0). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1784c
  goto "Dun Morogh" 78.10 59.98 radius=20 optional
  collect 6847 count=1 for=1784
  complete 1784
  note: Retrieve a Dark Iron Script from the Dark Iron dwarves near Helm's Bed, and return to Muiredon Battleforge in Ironforge.

step "TURN IN The Tome of Divinity"
  label: cq1784t
  goto "Ironforge" 23.5 8.3 radius=20 optional
  turnin 1784
  note: Muiredon Battleforge in Ironforge (23.5, 8.3). Check for a follow-up.
]=]},
[1785]={id=1785,class="paladin",name="The Tome of Divinity",level=12,races=" dwarf ",prev=1784,live=false,group=false,others={},links={},zone="Ironforge",npc="Muiredon Battleforge",source=[=[format 2
names
  quest 1785 "The Tome of Divinity"
guide spf-class-1785
title: Class / The Tome of Divinity (#1785)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1785a
  goto "Ironforge" 23.6 8.6 radius=20 optional
  accept 1785
  note: Accept from Muiredon Battleforge in Ironforge (23.6, 8.6). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1785c
  complete 1785
  note: Speak to Tiza Battleforge in Ironforge.

step "TURN IN The Tome of Divinity"
  label: cq1785t
  goto "Ironforge" 27.6 12.2 radius=20 optional
  turnin 1785
  note: Tiza Battleforge in Ironforge (27.6, 12.2). Check for a follow-up.
]=]},
[1786]={id=1786,class="paladin",name="The Tome of Divinity",level=12,races=" human ",prev=1781,live=false,group=false,others={},links={1787},zone="Stormwind City",npc="Gazin Tenorm",source=[=[format 2
names
  quest 1786 "The Tome of Divinity"
guide spf-class-1786
title: Class / The Tome of Divinity (#1786)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1786a
  goto "Stormwind City" 49.5 44.9 radius=20 optional
  accept 1786
  note: Accept from Gazin Tenorm in Stormwind City (49.5, 44.9). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1786c
  goto "Elwynn Forest" 72.53 51.40 radius=20 optional
  complete 1786
  note: Take the Symbol of Life and resurrect Henze Faulk in Elwynn.

step "TURN IN The Tome of Divinity"
  label: cq1786t
  goto "Elwynn Forest" 72.6 51.4 radius=20 optional
  turnin 1786
  note: Henze Faulk in Elwynn Forest (72.6, 51.4). Check for a follow-up.
]=]},
[1787]={id=1787,class="paladin",name="The Tome of Divinity",level=12,races=" human ",prev=1786,live=false,group=false,others={},links={1788},zone="Elwynn Forest",npc="Henze Faulk",source=[=[format 2
names
  quest 1787 "The Tome of Divinity"
guide spf-class-1787
title: Class / The Tome of Divinity (#1787)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1787a
  goto "Elwynn Forest" 72.6 51.6 radius=20 optional
  accept 1787
  note: Accept from Henze Faulk in Elwynn Forest (72.6, 51.6). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1787c
  goto "Elwynn Forest" 73.61 51.14 radius=20 optional
  collect 6846 count=1 for=1787
  complete 1787
  note: Retrieve a Defias Script from the Defias Rogue Wizards in Elwynn, and return to Gazin Tenorm in Stormwind.

step "TURN IN The Tome of Divinity"
  label: cq1787t
  goto "Stormwind City" 49.5 45.0 radius=20 optional
  turnin 1787
  note: Gazin Tenorm in Stormwind City (49.5, 45.0). Check for a follow-up.
]=]},
[1788]={id=1788,class="paladin",name="The Tome of Divinity",level=12,races=" human ",prev=1787,live=false,group=false,others={},links={},zone="Stormwind City",npc="Gazin Tenorm",source=[=[format 2
names
  quest 1788 "The Tome of Divinity"
guide spf-class-1788
title: Class / The Tome of Divinity (#1788)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Divinity"
  label: cq1788a
  goto "Stormwind City" 49.5 44.9 radius=20 optional
  accept 1788
  note: Accept from Gazin Tenorm in Stormwind City (49.5, 44.9). Confirm the offer before accepting.

step "COMPLETE The Tome of Divinity"
  label: cq1788c
  complete 1788
  note: Speak to Duthorian Rall in Stormwind.

step "TURN IN The Tome of Divinity"
  label: cq1788t
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  turnin 1788
  note: Duthorian Rall in Stormwind City (50.5, 47.5). Check for a follow-up.
]=]},
[1789]={id=1789,class="paladin",name="The Symbol of Life",level=12,races=" dwarf ",prev=-1783,live=true,group=false,others={},links={},zone="Ironforge",npc="Tiza Battleforge",source=[=[format 2
names
  quest 1789 "The Symbol of Life"
guide spf-class-1789
title: Class / The Symbol of Life (#1789)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Symbol of Life"
  label: cq1789a
  goto "Ironforge" 27.4 12.0 radius=20 optional
  accept 1789
  note: Accept from Tiza Battleforge in Ironforge (27.4, 12.0). Confirm the offer before accepting.

step "COMPLETE The Symbol of Life"
  label: cq1789c
  complete 1789
  note: Check the live quest text for instructions.

step "TURN IN The Symbol of Life"
  label: cq1789t
  goto "Ironforge" 27.6 12.2 radius=20 optional
  turnin 1789
  note: Tiza Battleforge in Ironforge (27.6, 12.2). Check for a follow-up.
]=]},
[1790]={id=1790,class="paladin",name="The Symbol of Life",level=12,races=" human ",prev=-1786,live=true,group=false,others={},links={},zone="Stormwind City",npc="Duthorian Rall",source=[=[format 2
names
  quest 1790 "The Symbol of Life"
guide spf-class-1790
title: Class / The Symbol of Life (#1790)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Symbol of Life"
  label: cq1790a
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  accept 1790
  note: Accept from Duthorian Rall in Stormwind City (50.5, 47.5). Confirm the offer before accepting.

step "COMPLETE The Symbol of Life"
  label: cq1790c
  complete 1790
  note: Check the live quest text for instructions.

step "TURN IN The Symbol of Life"
  label: cq1790t
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  turnin 1790
  note: Duthorian Rall in Stormwind City (50.5, 47.5). Check for a follow-up.
]=]},
[1791]={id=1791,class="warrior",name="The Windwatcher",level=30,races=" dwarf gnome human nightelf orc skyborneA skyborneH tauren troll undead ",prev=1719,live=false,group=false,others={},links={1712},zone="The Barrens",npc="Klannoc Macleod",source=[=[format 2
names
  quest 1791 "The Windwatcher"
guide spf-class-1791
title: Class / The Windwatcher (#1791)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Windwatcher"
  label: cq1791a
  goto "The Barrens" 68.6 49.0 radius=20 optional
  accept 1791
  note: Accept from Klannoc Macleod in The Barrens (68.6, 49.0). Confirm the offer before accepting.

step "COMPLETE The Windwatcher"
  label: cq1791c
  complete 1791
  note: Speak with Bath'rah the Windwatcher.

step "TURN IN The Windwatcher"
  label: cq1791t
  goto "Alterac Mountains" 80.5 66.9 radius=20 optional
  turnin 1791
  note: Bath'rah the Windwatcher in Alterac Mountains (80.5, 66.9). Check for a follow-up.
]=]},
[1792]={id=1792,class="warrior",name="Whirlwind Weapon",level=30,races=" dwarf gnome human nightelf orc skyborneA skyborneH tauren troll undead ",prev=1713,live=false,group=false,others={},links={},zone="Alterac Mountains",npc="Bath'rah the Windwatcher",source=[=[format 2
names
  quest 1792 "Whirlwind Weapon"
guide spf-class-1792
title: Class / Whirlwind Weapon (#1792)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Whirlwind Weapon"
  label: cq1792a
  goto "Alterac Mountains" 80.5 66.9 radius=20 optional
  accept 1792
  note: Accept from Bath'rah the Windwatcher in Alterac Mountains (80.5, 66.9). Confirm the offer before accepting.

step "COMPLETE Whirlwind Weapon"
  label: cq1792c
  complete 1792
  note: Check the live quest text for instructions.

step "TURN IN Whirlwind Weapon"
  label: cq1792t
  goto "Alterac Mountains" 80.5 66.9 radius=20 optional
  turnin 1792
  note: Bath'rah the Windwatcher in Alterac Mountains (80.5, 66.9). Check for a follow-up.
]=]},
[1793]={id=1793,class="paladin",name="The Tome of Valor",level=20,races=" dwarf human ",prev=0,live=false,group=false,others={1794},links={},zone="Stormwind City",npc="Duthorian Rall",source=[=[format 2
names
  quest 1793 "The Tome of Valor"
guide spf-class-1793
title: Class / The Tome of Valor (#1793)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Valor"
  label: cq1793a
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  accept 1793
  note: Accept from Duthorian Rall in Stormwind City (50.5, 47.5). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Tome of Valor"
  label: cq1793c
  complete 1793
  note: Check the live quest text for instructions.

step "TURN IN The Tome of Valor"
  label: cq1793t
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  turnin 1793
  note: Duthorian Rall in Stormwind City (50.5, 47.5). Check for a follow-up.
]=]},
[1794]={id=1794,class="paladin",name="The Tome of Valor",level=20,races="  ",prev=0,live=true,group=false,others={1793},links={},zone="",npc="Tiza Battleforge",source=[=[format 2
names
  quest 1794 "The Tome of Valor"
guide spf-class-1794
title: Class / The Tome of Valor (#1794)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Valor"
  label: cq1794a
  accept 1794
  note: Accept from Tiza Battleforge. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Tome of Valor"
  label: cq1794c
  complete 1794
  note: Check the live quest text for instructions.

step "TURN IN The Tome of Valor"
  label: cq1794t
  turnin 1794
  note: Tiza Battleforge. Check for a follow-up.
]=]},
[1795]={id=1795,class="warlock",name="The Binding",level=30,races=" gnome human orc undead ",prev=0,live=false,group=false,others={},links={},zone="The Barrens",npc="Strahad Farsan",source=[=[format 2
names
  quest 1795 "The Binding"
guide spf-class-1795
title: Class / The Binding (#1795)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Binding"
  label: cq1795a
  goto "The Barrens" 62.6 35.4 radius=20 optional
  accept 1795
  note: Accept from Strahad Farsan in The Barrens (62.6, 35.4). Confirm the offer before accepting.

step "COMPLETE The Binding"
  label: cq1795c
  complete 1795
  note: Using the Tome of the Cabal, summon and subdue a felhunter, then return the Tome of the Cabal to Strahad Farsan in Ratchet.  Quest item #6999.

step "TURN IN The Binding"
  label: cq1795t
  goto "The Barrens" 62.6 35.5 radius=20 optional
  turnin 1795
  note: Strahad Farsan in The Barrens (62.6, 35.5). Check for a follow-up.
]=]},
[1796]={id=1796,class="warlock",name="Components for the Enchanted Gold Bloodrobe",level=31,races=" gnome human orc undead ",prev=0,live=false,group=false,others={},links={4781},zone="The Barrens",npc="Menara Voidrender",source=[=[format 2
names
  quest 1796 "Components for the Enchanted Gold Bloodrobe"
guide spf-class-1796
title: Class / Components for the Enchanted Gold Bloodrobe (#1796)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Components for the Enchanted Gold Bloodrobe"
  label: cq1796a
  goto "The Barrens" 62.4 35.4 radius=20 optional
  accept 1796
  note: Accept from Menara Voidrender in The Barrens (62.4, 35.4). Confirm the offer before accepting.

step "COMPLETE Components for the Enchanted Gold Bloodrobe"
  label: cq1796c
  collect 5770 count=1 for=1796
  complete 1796
  note: Bring Robes of the Arcana to Menara Voidrender in the Barrens.

step "TURN IN Components for the Enchanted Gold Bloodrobe"
  label: cq1796t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 1796
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[1798]={id=1798,class="warlock",name="Seeking Strahad",level=30,races=" gnome human ",prev=0,live=false,group=false,others={},links={1758},zone="Stormwind City",npc="Gakin the Darkbinder",source=[=[format 2
names
  quest 1798 "Seeking Strahad"
guide spf-class-1798
title: Class / Seeking Strahad (#1798)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Seeking Strahad"
  label: cq1798a
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  accept 1798
  note: Accept from Gakin the Darkbinder in Stormwind City (39.2, 85.2). Confirm the offer before accepting.

step "COMPLETE Seeking Strahad"
  label: cq1798c
  complete 1798
  note: Speak with Strahad Farsan in the Barrens.

step "TURN IN Seeking Strahad"
  label: cq1798t
  goto "The Barrens" 62.6 35.5 radius=20 optional
  turnin 1798
  note: Strahad Farsan in The Barrens (62.6, 35.5). Check for a follow-up.
]=]},
[1799]={id=1799,class="warlock",name="Fragments of the Orb of Orahil",level=35,races=" gnome human orc undead ",prev=0,live=false,group=false,others={},links={4961},zone="The Barrens",npc="Menara Voidrender",source=[=[format 2
names
  quest 1799 "Fragments of the Orb of Orahil"
guide spf-class-1799
title: Class / Fragments of the Orb of Orahil (#1799)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Fragments of the Orb of Orahil"
  label: cq1799a
  goto "The Barrens" 62.4 35.4 radius=20 optional
  accept 1799
  note: Accept from Menara Voidrender in The Barrens (62.4, 35.4). Confirm the offer before accepting.

step "COMPLETE Fragments of the Orb of Orahil"
  label: cq1799c
  collect 7291 count=1 for=1799
  complete 1799
  note: Speak to Menara's acolytes inside the tower above Ratchet and choose one of their paths to follow. Afterwards, bring an Infernal Orb to Tabetha in Dustwallow Marsh.

step "TURN IN Fragments of the Orb of Orahil"
  label: cq1799t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 1799
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},
[1801]={id=1801,class="warlock",name="Tome of the Cabal",level=30,races=" orc undead ",prev=0,live=false,group=false,others={},links={1803},zone="The Barrens",npc="Strahad Farsan",source=[=[format 2
names
  quest 1801 "Tome of the Cabal"
guide spf-class-1801
title: Class / Tome of the Cabal (#1801)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tome of the Cabal"
  label: cq1801a
  goto "The Barrens" 62.6 35.4 radius=20 optional
  accept 1801
  note: Accept from Strahad Farsan in The Barrens (62.6, 35.4). Confirm the offer before accepting.

step "COMPLETE Tome of the Cabal"
  label: cq1801c
  complete 1801
  note: Speak with Jorah Annison in the Undercity.

step "TURN IN Tome of the Cabal"
  label: cq1801t
  goto "Undercity" 75.9 37.9 radius=20 optional
  turnin 1801
  note: Jorah Annison in Undercity (75.9, 37.9). Check for a follow-up.
]=]},
[1802]={id=1802,class="warlock",name="Tome of the Cabal",level=30,races=" gnome human ",prev=1758,live=false,group=false,others={},links={1804},zone="Ironforge",npc="Krom Stoutarm",source=[=[format 2
names
  quest 1802 "Tome of the Cabal"
guide spf-class-1802
title: Class / Tome of the Cabal (#1802)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tome of the Cabal"
  label: cq1802a
  goto "Ironforge" 74.4 9.4 radius=20 optional
  accept 1802
  note: Accept from Krom Stoutarm in Ironforge (74.4, 9.4). Confirm the offer before accepting.

step "COMPLETE Tome of the Cabal"
  label: cq1802c
  collect 6931 count=1 for=1802
  collect 6997 count=1 for=1802
  complete 1802
  note: Retrieve the Moldy Tome and Tattered Manuscript for Krom Stoutarm in Ironforge.

step "TURN IN Tome of the Cabal"
  label: cq1802t
  goto "Ironforge" 74.2 9.4 radius=20 optional
  turnin 1802
  note: Krom Stoutarm in Ironforge (74.2, 9.4). Check for a follow-up.
]=]},
[1803]={id=1803,class="warlock",name="Tome of the Cabal",level=30,races=" orc undead ",prev=1801,live=false,group=false,others={},links={1805},zone="Undercity",npc="Jorah Annison",source=[=[format 2
names
  quest 1803 "Tome of the Cabal"
guide spf-class-1803
title: Class / Tome of the Cabal (#1803)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tome of the Cabal"
  label: cq1803a
  goto "Undercity" 76.6 36.8 radius=20 optional
  accept 1803
  note: Accept from Jorah Annison in Undercity (76.6, 36.8). Confirm the offer before accepting.

step "COMPLETE Tome of the Cabal"
  label: cq1803c
  collect 6931 count=1 for=1803
  collect 6997 count=1 for=1803
  complete 1803
  note: Retrieve the Moldy Tome and Tattered Manuscript for Jorah Annison in the Undercity.

step "TURN IN Tome of the Cabal"
  label: cq1803t
  goto "Undercity" 75.9 37.9 radius=20 optional
  turnin 1803
  note: Jorah Annison in Undercity (75.9, 37.9). Check for a follow-up.
]=]},
[1804]={id=1804,class="warlock",name="Tome of the Cabal",level=30,races=" gnome human ",prev=1802,live=false,group=false,others={},links={1795},zone="Ironforge",npc="Krom Stoutarm",source=[=[format 2
names
  quest 1804 "Tome of the Cabal"
guide spf-class-1804
title: Class / Tome of the Cabal (#1804)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tome of the Cabal"
  label: cq1804a
  goto "Ironforge" 74.4 9.4 radius=20 optional
  accept 1804
  note: Accept from Krom Stoutarm in Ironforge (74.4, 9.4). Confirm the offer before accepting.

step "COMPLETE Tome of the Cabal"
  label: cq1804c
  collect 6930 count=3 for=1804
  complete 1804
  note: Bring the Reconstructed Tome and 3 Rods of Channeling to Strahad Farsan in Ratchet.  Quest item #7006.

step "TURN IN Tome of the Cabal"
  label: cq1804t
  goto "The Barrens" 62.6 35.5 radius=20 optional
  turnin 1804
  note: Strahad Farsan in The Barrens (62.6, 35.5). Check for a follow-up.
]=]},
[1805]={id=1805,class="warlock",name="Tome of the Cabal",level=30,races=" orc undead ",prev=1803,live=false,group=false,others={},links={1795},zone="Undercity",npc="Jorah Annison",source=[=[format 2
names
  quest 1805 "Tome of the Cabal"
guide spf-class-1805
title: Class / Tome of the Cabal (#1805)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tome of the Cabal"
  label: cq1805a
  goto "Undercity" 76.6 36.8 radius=20 optional
  accept 1805
  note: Accept from Jorah Annison in Undercity (76.6, 36.8). Confirm the offer before accepting.

step "COMPLETE Tome of the Cabal"
  label: cq1805c
  collect 6930 count=3 for=1805
  complete 1805
  note: Bring the Reconstructed Tome and 3 Rods of Channeling to Strahad Farsan in Ratchet.  Quest item #7006.

step "TURN IN Tome of the Cabal"
  label: cq1805t
  goto "The Barrens" 62.6 35.5 radius=20 optional
  turnin 1805
  note: Strahad Farsan in The Barrens (62.6, 35.5). Check for a follow-up.
]=]},
[1806]={id=1806,class="paladin",name="The Test of Righteousness",level=20,races=" dwarf human ",prev=1654,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Jordan Stilwell",source=[=[format 2
names
  quest 1806 "The Test of Righteousness"
guide spf-class-1806
title: Class / The Test of Righteousness (#1806)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Test of Righteousness"
  label: cq1806a
  goto "Dun Morogh" 52.6 36.8 radius=20 optional
  accept 1806
  note: Accept from Jordan Stilwell in Dun Morogh (52.6, 36.8). Confirm the offer before accepting.

step "COMPLETE The Test of Righteousness"
  label: cq1806c
  complete 1806
  note: Wait for Jordan Stilwell to finish forging a weapon for you.

step "TURN IN The Test of Righteousness"
  label: cq1806t
  goto "Dun Morogh" 52.5 36.9 radius=20 optional
  turnin 1806
  note: Jordan Stilwell in Dun Morogh (52.5, 36.9). Check for a follow-up.
]=]},
[1818]={id=1818,class="warrior",name="Speak with Dillinger",level=10,races=" orc skyborneH tauren troll undead ",prev=0,live=false,group=false,others={1505},links={1819},zone="Tirisfal Glades",npc="Austil de Mon",source=[=[format 2
names
  quest 1818 "Speak with Dillinger"
guide spf-class-1818
title: Class / Speak with Dillinger (#1818)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Speak with Dillinger"
  label: cq1818a
  goto "Tirisfal Glades" 61.8 52.5 radius=20 optional
  accept 1818
  note: Accept from Austil de Mon in Tirisfal Glades (61.8, 52.5). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Speak with Dillinger"
  label: cq1818c
  complete 1818
  note: Speak with Deathguard Dillinger in Brill.

step "TURN IN Speak with Dillinger"
  label: cq1818t
  goto "Tirisfal Glades" 58.2 51.5 radius=20 optional
  turnin 1818
  note: Deathguard Dillinger in Tirisfal Glades (58.2, 51.5). Check for a follow-up.
]=]},
[1819]={id=1819,class="warrior",name="Ulag the Cleaver",level=10,races=" orc skyborneH tauren troll undead ",prev=0,live=false,group=false,others={1498},links={1820},zone="Tirisfal Glades",npc="Deathguard Dillinger",source=[=[format 2
names
  quest 1819 "Ulag the Cleaver"
guide spf-class-1819
title: Class / Ulag the Cleaver (#1819)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Ulag the Cleaver"
  label: cq1819a
  goto "Tirisfal Glades" 58.2 51.5 radius=20 optional
  accept 1819
  note: Accept from Deathguard Dillinger in Tirisfal Glades (58.2, 51.5). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Ulag the Cleaver"
  label: cq1819c
  goto "Tirisfal Glades" 59.14 48.52 radius=20 optional
  complete 1819
  note: Kill Ulag the Cleaver, then speak with Deathguard Dillinger.

step "TURN IN Ulag the Cleaver"
  label: cq1819t
  goto "Tirisfal Glades" 58.2 51.5 radius=20 optional
  turnin 1819
  note: Deathguard Dillinger in Tirisfal Glades (58.2, 51.5). Check for a follow-up.
]=]},
[1820]={id=1820,class="warrior",name="Speak with Coleman",level=10,races=" orc skyborneH tauren troll undead ",prev=1819,live=false,group=false,others={},links={1821},zone="Tirisfal Glades",npc="Deathguard Dillinger",source=[=[format 2
names
  quest 1820 "Speak with Coleman"
guide spf-class-1820
title: Class / Speak with Coleman (#1820)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Speak with Coleman"
  label: cq1820a
  goto "Tirisfal Glades" 58.2 51.5 radius=20 optional
  accept 1820
  note: Accept from Deathguard Dillinger in Tirisfal Glades (58.2, 51.5). Confirm the offer before accepting.

step "COMPLETE Speak with Coleman"
  label: cq1820c
  complete 1820
  note: Speak with Coleman Farthing.

step "TURN IN Speak with Coleman"
  label: cq1820t
  goto "Tirisfal Glades" 61.7 52.3 radius=20 optional
  turnin 1820
  note: Coleman Farthing in Tirisfal Glades (61.7, 52.3). Check for a follow-up.
]=]},
[1821]={id=1821,class="warrior",name="Agamand Heirlooms",level=10,races=" orc skyborneH tauren troll undead ",prev=1820,live=false,group=false,others={},links={1822},zone="Tirisfal Glades",npc="Coleman Farthing",source=[=[format 2
names
  quest 1821 "Agamand Heirlooms"
guide spf-class-1821
title: Class / Agamand Heirlooms (#1821)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Agamand Heirlooms"
  label: cq1821a
  goto "Tirisfal Glades" 61.7 52.3 radius=20 optional
  accept 1821
  note: Accept from Coleman Farthing in Tirisfal Glades (61.7, 52.3). Confirm the offer before accepting.

step "COMPLETE Agamand Heirlooms"
  label: cq1821c
  collect 7567 count=1 for=1821
  collect 7568 count=1 for=1821
  collect 7569 count=1 for=1821
  collect 7566 count=1 for=1821
  complete 1821
  note: Bring Coleman Farthing the Agamand Family Axe, the Agamand Family Sword, the Agamand Family Mace and the Agamand Family dagger.

step "TURN IN Agamand Heirlooms"
  label: cq1821t
  goto "Tirisfal Glades" 61.7 52.3 radius=20 optional
  turnin 1821
  note: Coleman Farthing in Tirisfal Glades (61.7, 52.3). Check for a follow-up.
]=]},
[1822]={id=1822,class="warrior",name="Heirloom Weapon",level=10,races=" orc skyborneH tauren troll undead ",prev=1821,live=false,group=false,others={},links={},zone="Tirisfal Glades",npc="Coleman Farthing",source=[=[format 2
names
  quest 1822 "Heirloom Weapon"
guide spf-class-1822
title: Class / Heirloom Weapon (#1822)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Heirloom Weapon"
  label: cq1822a
  goto "Tirisfal Glades" 61.7 52.3 radius=20 optional
  accept 1822
  note: Accept from Coleman Farthing in Tirisfal Glades (61.7, 52.3). Confirm the offer before accepting.

step "COMPLETE Heirloom Weapon"
  label: cq1822c
  complete 1822
  note: Check the live quest text for instructions.

step "TURN IN Heirloom Weapon"
  label: cq1822t
  goto "Tirisfal Glades" 61.7 52.3 radius=20 optional
  turnin 1822
  note: Coleman Farthing in Tirisfal Glades (61.7, 52.3). Check for a follow-up.
]=]},
[1823]={id=1823,class="warrior",name="Speak with Ruga",level=20,races=" orc skyborneH tauren troll undead ",prev=0,live=false,group=false,others={},links={1824},zone="Orgrimmar",npc="Sorek",source=[=[format 2
names
  quest 1823 "Speak with Ruga"
guide spf-class-1823
title: Class / Speak with Ruga (#1823)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Speak with Ruga"
  label: cq1823a
  goto "Orgrimmar" 80.2 32.4 radius=20 optional
  accept 1823
  note: Accept from Sorek in Orgrimmar (80.2, 32.4). Confirm the offer before accepting.

step "COMPLETE Speak with Ruga"
  label: cq1823c
  complete 1823
  note: Speak with Ruga Ragetotem.

step "TURN IN Speak with Ruga"
  label: cq1823t
  goto "The Barrens" 44.7 59.4 radius=20 optional
  turnin 1823
  note: Ruga Ragetotem in The Barrens (44.7, 59.4). Check for a follow-up.
]=]},
[1824]={id=1824,class="warrior",name="Trial at the Field of Giants",level=20,races=" orc skyborneH tauren troll undead ",prev=0,live=false,group=false,others={},links={1825},zone="The Barrens",npc="Ruga Ragetotem",source=[=[format 2
names
  quest 1824 "Trial at the Field of Giants"
guide spf-class-1824
title: Class / Trial at the Field of Giants (#1824)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Trial at the Field of Giants"
  label: cq1824a
  goto "The Barrens" 44.7 59.4 radius=20 optional
  accept 1824
  note: Accept from Ruga Ragetotem in The Barrens (44.7, 59.4). Confirm the offer before accepting.

step "COMPLETE Trial at the Field of Giants"
  label: cq1824c
  collect 7119 count=5 for=1824
  complete 1824
  note: Bring 5 twitching antennae to Ruga Ragetotem at Camp Taurajo

step "TURN IN Trial at the Field of Giants"
  label: cq1824t
  goto "The Barrens" 44.7 59.4 radius=20 optional
  turnin 1824
  note: Ruga Ragetotem in The Barrens (44.7, 59.4). Check for a follow-up.
]=]},
[1825]={id=1825,class="warrior",name="Speak with Thun'grim",level=20,races=" orc skyborneH tauren troll undead ",prev=1824,live=false,group=false,others={},links={1838},zone="The Barrens",npc="Ruga Ragetotem",source=[=[format 2
names
  quest 1825 "Speak with Thun'grim"
guide spf-class-1825
title: Class / Speak with Thun'grim (#1825)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Speak with Thun'grim"
  label: cq1825a
  goto "The Barrens" 44.7 59.4 radius=20 optional
  accept 1825
  note: Accept from Ruga Ragetotem in The Barrens (44.7, 59.4). Confirm the offer before accepting.

step "COMPLETE Speak with Thun'grim"
  label: cq1825c
  complete 1825
  note: Speak with Thun'grim Firegaze in the Barrens.

step "TURN IN Speak with Thun'grim"
  label: cq1825t
  goto "The Barrens" 57.2 30.3 radius=20 optional
  turnin 1825
  note: Thun'grim Firegaze in The Barrens (57.2, 30.3). Check for a follow-up.
]=]},
[1838]={id=1838,class="warrior",name="Brutal Armor",level=20,races=" orc skyborneH tauren troll undead ",prev=1825,live=false,group=false,others={},links={1839,1840,1841,1848},zone="The Barrens",npc="Thun'grim Firegaze",source=[=[format 2
names
  quest 1838 "Brutal Armor"
guide spf-class-1838
title: Class / Brutal Armor (#1838)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Brutal Armor"
  label: cq1838a
  goto "The Barrens" 57.2 30.3 radius=20 optional
  accept 1838
  note: Accept from Thun'grim Firegaze in The Barrens (57.2, 30.3). Confirm the offer before accepting.

step "COMPLETE Brutal Armor"
  label: cq1838c
  collect 7126 count=15 for=1838
  collect 7127 count=10 for=1838
  collect 3575 count=10 for=1838
  collect 6841 count=1 for=1838
  complete 1838
  note: Bring to Thun'grim Firegaze 15 Smoky Iron Ingots, 10 Powdered Azurite, 10 Iron Bars and a Vial of Phlogiston.  Quest item #7587.

step "TURN IN Brutal Armor"
  label: cq1838t
  goto "The Barrens" 57.2 30.3 radius=20 optional
  turnin 1838
  note: Thun'grim Firegaze in The Barrens (57.2, 30.3). Check for a follow-up.
]=]},
[1839]={id=1839,class="warrior",name="Ula'elek and the Brutal Gauntlets",level=20,races=" orc skyborneH tauren troll undead ",prev=1838,live=false,group=false,others={},links={},zone="The Barrens",npc="Thun'grim Firegaze",source=[=[format 2
names
  quest 1839 "Ula'elek and the Brutal Gauntlets"
guide spf-class-1839
title: Class / Ula'elek and the Brutal Gauntlets (#1839)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Ula'elek and the Brutal Gauntlets"
  label: cq1839a
  goto "The Barrens" 57.2 30.2 radius=20 optional
  accept 1839
  note: Accept from Thun'grim Firegaze in The Barrens (57.2, 30.2). Confirm the offer before accepting.

step "COMPLETE Ula'elek and the Brutal Gauntlets"
  label: cq1839c
  complete 1839
  note: Speak with Ula'elek in Durotar.

step "TURN IN Ula'elek and the Brutal Gauntlets"
  label: cq1839t
  goto "Durotar" 56.3 74.3 radius=20 optional
  turnin 1839
  note: Ula'elek in Durotar (56.3, 74.3). Check for a follow-up.
]=]},
[1840]={id=1840,class="warrior",name="Orm Stonehoof and the Brutal Helm",level=20,races=" orc skyborneH tauren troll undead ",prev=1838,live=false,group=false,others={},links={1844},zone="The Barrens",npc="Thun'grim Firegaze",source=[=[format 2
names
  quest 1840 "Orm Stonehoof and the Brutal Helm"
guide spf-class-1840
title: Class / Orm Stonehoof and the Brutal Helm (#1840)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Orm Stonehoof and the Brutal Helm"
  label: cq1840a
  goto "The Barrens" 57.2 30.2 radius=20 optional
  accept 1840
  note: Accept from Thun'grim Firegaze in The Barrens (57.2, 30.2). Confirm the offer before accepting.

step "COMPLETE Orm Stonehoof and the Brutal Helm"
  label: cq1840c
  complete 1840
  note: Speak with Orm Stonehoof in Thunder Bluff.

step "TURN IN Orm Stonehoof and the Brutal Helm"
  label: cq1840t
  goto "Thunder Bluff" 39.0 56.0 radius=20 optional
  turnin 1840
  note: Orm Stonehoof in Thunder Bluff (39.0, 56.0). Check for a follow-up.
]=]},
[1841]={id=1841,class="warrior",name="Velora Nitely and the Brutal Legguards",level=20,races=" orc skyborneH tauren troll undead ",prev=1838,live=false,group=false,others={},links={1846},zone="The Barrens",npc="Thun'grim Firegaze",source=[=[format 2
names
  quest 1841 "Velora Nitely and the Brutal Legguards"
guide spf-class-1841
title: Class / Velora Nitely and the Brutal Legguards (#1841)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Velora Nitely and the Brutal Legguards"
  label: cq1841a
  goto "The Barrens" 57.2 30.2 radius=20 optional
  accept 1841
  note: Accept from Thun'grim Firegaze in The Barrens (57.2, 30.2). Confirm the offer before accepting.

step "COMPLETE Velora Nitely and the Brutal Legguards"
  label: cq1841c
  complete 1841
  note: Speak with Velora Nitely in the Undercity.

step "TURN IN Velora Nitely and the Brutal Legguards"
  label: cq1841t
  goto "Undercity" 62.1 39.1 radius=20 optional
  turnin 1841
  note: Velora Nitely in Undercity (62.1, 39.1). Check for a follow-up.
]=]},
[1842]={id=1842,class="warrior",name="Satyr Hooves",level=20,races=" orc skyborneH tauren troll undead ",prev=1848,live=false,group=false,others={},links={1843},zone="Durotar",npc="Ula'elek",source=[=[format 2
names
  quest 1842 "Satyr Hooves"
guide spf-class-1842
title: Class / Satyr Hooves (#1842)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Satyr Hooves"
  label: cq1842a
  goto "Durotar" 56.2 74.4 radius=20 optional
  accept 1842
  note: Accept from Ula'elek in Durotar (56.2, 74.4). Confirm the offer before accepting.

step "COMPLETE Satyr Hooves"
  label: cq1842c
  collect 7128 count=7 for=1842
  complete 1842
  note: Bring 7 Uncloven Satyr Hooves to Ula'elek at Sen'jin Village in Durotar

step "TURN IN Satyr Hooves"
  label: cq1842t
  goto "Durotar" 56.3 74.3 radius=20 optional
  turnin 1842
  note: Ula'elek in Durotar (56.3, 74.3). Check for a follow-up.
]=]},
[1843]={id=1843,class="warrior",name="Brutal Gauntlets",level=20,races=" orc skyborneH tauren troll undead ",prev=1842,live=false,group=false,others={},links={},zone="Durotar",npc="Ula'elek",source=[=[format 2
names
  quest 1843 "Brutal Gauntlets"
guide spf-class-1843
title: Class / Brutal Gauntlets (#1843)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Brutal Gauntlets"
  label: cq1843a
  goto "Durotar" 56.2 74.4 radius=20 optional
  accept 1843
  note: Accept from Ula'elek in Durotar (56.2, 74.4). Confirm the offer before accepting.

step "COMPLETE Brutal Gauntlets"
  label: cq1843c
  complete 1843
  note: Check the live quest text for instructions.

step "TURN IN Brutal Gauntlets"
  label: cq1843t
  goto "Durotar" 56.3 74.3 radius=20 optional
  turnin 1843
  note: Ula'elek in Durotar (56.3, 74.3). Check for a follow-up.
]=]},
[1844]={id=1844,class="warrior",name="Chimaeric Horn",level=20,races=" orc skyborneH tauren troll undead ",prev=0,live=false,group=false,others={},links={1845},zone="Thunder Bluff",npc="Orm Stonehoof",source=[=[format 2
names
  quest 1844 "Chimaeric Horn"
guide spf-class-1844
title: Class / Chimaeric Horn (#1844)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Chimaeric Horn"
  label: cq1844a
  goto "Thunder Bluff" 39.0 55.8 radius=20 optional
  accept 1844
  note: Accept from Orm Stonehoof in Thunder Bluff (39.0, 55.8). Confirm the offer before accepting.

step "COMPLETE Chimaeric Horn"
  label: cq1844c
  collect 6840 count=1 for=1844
  complete 1844
  note: Bring a Galvanized Horn to Orm Stonehoof in Thunder Bluff.

step "TURN IN Chimaeric Horn"
  label: cq1844t
  goto "Thunder Bluff" 39.0 56.0 radius=20 optional
  turnin 1844
  note: Orm Stonehoof in Thunder Bluff (39.0, 56.0). Check for a follow-up.
]=]},
[1845]={id=1845,class="warrior",name="Brutal Helm",level=20,races=" orc skyborneH tauren troll undead ",prev=1844,live=false,group=false,others={},links={},zone="Thunder Bluff",npc="Orm Stonehoof",source=[=[format 2
names
  quest 1845 "Brutal Helm"
guide spf-class-1845
title: Class / Brutal Helm (#1845)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Brutal Helm"
  label: cq1845a
  goto "Thunder Bluff" 39.0 55.8 radius=20 optional
  accept 1845
  note: Accept from Orm Stonehoof in Thunder Bluff (39.0, 55.8). Confirm the offer before accepting.

step "COMPLETE Brutal Helm"
  label: cq1845c
  complete 1845
  note: Check the live quest text for instructions.

step "TURN IN Brutal Helm"
  label: cq1845t
  goto "Thunder Bluff" 39.0 56.0 radius=20 optional
  turnin 1845
  note: Orm Stonehoof in Thunder Bluff (39.0, 56.0). Check for a follow-up.
]=]},
[1846]={id=1846,class="warrior",name="Dragonmaw Shinbones",level=20,races=" orc skyborneH tauren troll undead ",prev=0,live=false,group=false,others={},links={1847},zone="Undercity",npc="Velora Nitely",source=[=[format 2
names
  quest 1846 "Dragonmaw Shinbones"
guide spf-class-1846
title: Class / Dragonmaw Shinbones (#1846)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Dragonmaw Shinbones"
  label: cq1846a
  goto "Undercity" 62.4 39.2 radius=20 optional
  accept 1846
  note: Accept from Velora Nitely in Undercity (62.4, 39.2). Confirm the offer before accepting.

step "COMPLETE Dragonmaw Shinbones"
  label: cq1846c
  collect 7134 count=8 for=1846
  complete 1846
  note: Bring 8 Sturdy Dragonmaw Shinbones to Velora Nitely in the Undercity.

step "TURN IN Dragonmaw Shinbones"
  label: cq1846t
  goto "Undercity" 62.1 39.1 radius=20 optional
  turnin 1846
  note: Velora Nitely in Undercity (62.1, 39.1). Check for a follow-up.
]=]},
[1847]={id=1847,class="warrior",name="Brutal Legguards",level=20,races=" orc skyborneH tauren troll undead ",prev=1846,live=false,group=false,others={},links={},zone="Undercity",npc="Velora Nitely",source=[=[format 2
names
  quest 1847 "Brutal Legguards"
guide spf-class-1847
title: Class / Brutal Legguards (#1847)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Brutal Legguards"
  label: cq1847a
  goto "Undercity" 62.4 39.2 radius=20 optional
  accept 1847
  note: Accept from Velora Nitely in Undercity (62.4, 39.2). Confirm the offer before accepting.

step "COMPLETE Brutal Legguards"
  label: cq1847c
  complete 1847
  note: Check the live quest text for instructions.

step "TURN IN Brutal Legguards"
  label: cq1847t
  goto "Undercity" 62.1 39.1 radius=20 optional
  turnin 1847
  note: Velora Nitely in Undercity (62.1, 39.1). Check for a follow-up.
]=]},
[1848]={id=1848,class="warrior",name="Brutal Hauberk",level=20,races=" orc skyborneH tauren troll undead ",prev=1838,live=false,group=false,others={},links={1842},zone="The Barrens",npc="Thun'grim Firegaze",source=[=[format 2
names
  quest 1848 "Brutal Hauberk"
guide spf-class-1848
title: Class / Brutal Hauberk (#1848)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Brutal Hauberk"
  label: cq1848a
  goto "The Barrens" 57.2 30.3 radius=20 optional
  accept 1848
  note: Accept from Thun'grim Firegaze in The Barrens (57.2, 30.3). Confirm the offer before accepting.

step "COMPLETE Brutal Hauberk"
  label: cq1848c
  complete 1848
  note: Check the live quest text for instructions.

step "TURN IN Brutal Hauberk"
  label: cq1848t
  goto "The Barrens" 57.2 30.3 radius=20 optional
  turnin 1848
  note: Thun'grim Firegaze in The Barrens (57.2, 30.3). Check for a follow-up.
]=]},
[1858]={id=1858,class="rogue",name="The Shattered Hand",level=10,races=" orc troll ",prev=1963,live=false,group=false,others={},links={},zone="Orgrimmar",npc="Therzok",source=[=[format 2
names
  quest 1858 "The Shattered Hand"
guide spf-class-1858
title: Class / The Shattered Hand (#1858)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Shattered Hand"
  label: cq1858a
  goto "Orgrimmar" 42.7 53.5 radius=20 optional
  accept 1858
  note: Accept from Therzok in Orgrimmar (42.7, 53.5). Confirm the offer before accepting.

step "COMPLETE The Shattered Hand"
  label: cq1858c
  collect 7295 count=1 for=1858
  complete 1858
  note: Steal Tazan's key, then use it to open his Satchel and deliver its contents to Therzok in the Cleft of Shadow in Orgrimmar.  Quest item #7209.

step "TURN IN The Shattered Hand"
  label: cq1858t
  goto "Orgrimmar" 42.7 53.6 radius=20 optional
  turnin 1858
  note: Therzok in Orgrimmar (42.7, 53.6). Check for a follow-up.
]=]},
[1859]={id=1859,class="rogue",name="Therzok",level=10,races=" orc troll ",prev=0,live=false,group=false,others={},links={1963},zone="Durotar",npc="Kaplak",source=[=[format 2
names
  quest 1859 "Therzok"
guide spf-class-1859
title: Class / Therzok (#1859)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Therzok"
  label: cq1859a
  goto "Durotar" 52.0 43.7 radius=20 optional
  accept 1859
  note: Accept from Kaplak in Durotar (52.0, 43.7). Confirm the offer before accepting.

step "COMPLETE Therzok"
  label: cq1859c
  complete 1859
  note: Speak with Therzok in the Cleft of Shadow in Orgrimmar.

step "TURN IN Therzok"
  label: cq1859t
  goto "Orgrimmar" 42.7 53.6 radius=20 optional
  turnin 1859
  note: Therzok in Orgrimmar (42.7, 53.6). Check for a follow-up.
]=]},
[1860]={id=1860,class="mage",name="Speak with Jennea",level=10,races=" gnome human skyborneA ",prev=0,live=false,group=false,others={1879},links={1861},zone="Elwynn Forest",npc="Zaldimar Wefhellt",source=[=[format 2
names
  quest 1860 "Speak with Jennea"
guide spf-class-1860
title: Class / Speak with Jennea (#1860)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Speak with Jennea"
  label: cq1860a
  goto "Elwynn Forest" 43.3 66.2 radius=20 optional
  accept 1860
  note: Accept from Zaldimar Wefhellt in Elwynn Forest (43.3, 66.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Speak with Jennea"
  label: cq1860c
  complete 1860
  note: Speak with Jennea Cannon in Stormwind.

step "TURN IN Speak with Jennea"
  label: cq1860t
  goto "Stormwind City" 49.6 85.8 radius=20 optional
  turnin 1860
  note: Jennea Cannon in Stormwind City (49.6, 85.8). Check for a follow-up.
]=]},
[1861]={id=1861,class="mage",name="Mirror Lake",level=10,races=" gnome human skyborneA ",prev=0,live=false,group=false,others={1880,9595},links={},zone="Stormwind City",npc="Jennea Cannon",source=[=[format 2
names
  quest 1861 "Mirror Lake"
guide spf-class-1861
title: Class / Mirror Lake (#1861)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Mirror Lake"
  label: cq1861a
  goto "Stormwind City" 49.5 85.8 radius=20 optional
  accept 1861
  note: Accept from Jennea Cannon in Stormwind City (49.5, 85.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Mirror Lake"
  label: cq1861c
  goto "Elwynn Forest" 28.7 61.4 radius=20 optional
  collect 7206 count=1 for=1861
  complete 1861
  note: Bring a Mirror Lake sample to Jennea Cannon in Stormwind.  Quest item #7207.

step "TURN IN Mirror Lake"
  label: cq1861t
  goto "Stormwind City" 49.6 85.8 radius=20 optional
  turnin 1861
  note: Jennea Cannon in Stormwind City (49.6, 85.8). Check for a follow-up.
]=]},
[1879]={id=1879,class="mage",name="Speak with Bink",level=10,races=" gnome human skyborneA ",prev=0,live=false,group=false,others={1860},links={1880},zone="Dun Morogh",npc="Magis Sparkmantle",source=[=[format 2
names
  quest 1879 "Speak with Bink"
guide spf-class-1879
title: Class / Speak with Bink (#1879)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Speak with Bink"
  label: cq1879a
  goto "Dun Morogh" 47.4 52.0 radius=20 optional
  accept 1879
  note: Accept from Magis Sparkmantle in Dun Morogh (47.4, 52.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Speak with Bink"
  label: cq1879c
  complete 1879
  note: Speak with Bink in Ironforge.

step "TURN IN Speak with Bink"
  label: cq1879t
  goto "Ironforge" 27.3 8.3 radius=20 optional
  turnin 1879
  note: Bink in Ironforge (27.3, 8.3). Check for a follow-up.
]=]},
[1880]={id=1880,class="mage",name="Mage-tastic Gizmonitor",level=10,races=" gnome human skyborneA ",prev=0,live=false,group=false,others={1861,9595},links={},zone="Ironforge",npc="Bink",source=[=[format 2
names
  quest 1880 "Mage-tastic Gizmonitor"
guide spf-class-1880
title: Class / Mage-tastic Gizmonitor (#1880)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Mage-tastic Gizmonitor"
  label: cq1880a
  goto "Ironforge" 27.3 8.3 radius=20 optional
  accept 1880
  note: Accept from Bink in Ironforge (27.3, 8.3). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Mage-tastic Gizmonitor"
  label: cq1880c
  goto "Dun Morogh" 27.69 36.42 radius=20 optional
  collect 7226 count=1 for=1880
  complete 1880
  note: Bring Bink her Mage-tastic Gizmonitor.

step "TURN IN Mage-tastic Gizmonitor"
  label: cq1880t
  goto "Ironforge" 27.3 8.3 radius=20 optional
  turnin 1880
  note: Bink in Ironforge (27.3, 8.3). Check for a follow-up.
]=]},
[1881]={id=1881,class="mage",name="Speak with Anastasia",level=10,races=" troll undead ",prev=0,live=false,group=false,others={1883},links={1882},zone="Tirisfal Glades",npc="Cain Firesong",source=[=[format 2
names
  quest 1881 "Speak with Anastasia"
guide spf-class-1881
title: Class / Speak with Anastasia (#1881)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Speak with Anastasia"
  label: cq1881a
  goto "Tirisfal Glades" 61.8 52.4 radius=20 optional
  accept 1881
  note: Accept from Cain Firesong in Tirisfal Glades (61.8, 52.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Speak with Anastasia"
  label: cq1881c
  complete 1881
  note: Speak with Anastasia Hartwell.

step "TURN IN Speak with Anastasia"
  label: cq1881t
  goto "Undercity" 85.1 10.0 radius=20 optional
  turnin 1881
  note: Anastasia Hartwell in Undercity (85.1, 10.0). Check for a follow-up.
]=]},
[1882]={id=1882,class="mage",name="The Balnir Farmstead",level=10,races=" troll undead ",prev=0,live=false,group=false,others={1884,9402},links={},zone="Undercity",npc="Anastasia Hartwell",source=[=[format 2
names
  quest 1882 "The Balnir Farmstead"
guide spf-class-1882
title: Class / The Balnir Farmstead (#1882)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Balnir Farmstead"
  label: cq1882a
  goto "Undercity" 85.0 10.2 radius=20 optional
  accept 1882
  note: Accept from Anastasia Hartwell in Undercity (85.0, 10.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Balnir Farmstead"
  label: cq1882c
  goto "Tirisfal Glades" 77.52 61.71 radius=20 optional
  collect 7227 count=1 for=1882
  complete 1882
  note: Bring Balnir Snapdragons to Anastasia Hartwell in the Mage Quarter of the Undercity.

step "TURN IN The Balnir Farmstead"
  label: cq1882t
  goto "Undercity" 85.1 10.0 radius=20 optional
  turnin 1882
  note: Anastasia Hartwell in Undercity (85.1, 10.0). Check for a follow-up.
]=]},
[1883]={id=1883,class="mage",name="Speak with Un'thuwa",level=10,races=" troll undead ",prev=0,live=false,group=false,others={1881},links={1884},zone="Orgrimmar",npc="Thurston Xane",source=[=[format 2
names
  quest 1883 "Speak with Un'thuwa"
guide spf-class-1883
title: Class / Speak with Un'thuwa (#1883)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Speak with Un'thuwa"
  label: cq1883a
  goto "Orgrimmar" 39.0 86.0 radius=20 optional
  accept 1883
  note: Accept from Thurston Xane in Orgrimmar (39.0, 86.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Speak with Un'thuwa"
  label: cq1883c
  complete 1883
  note: Speak with Un'thuwa.

step "TURN IN Speak with Un'thuwa"
  label: cq1883t
  goto "Durotar" 56.3 75.1 radius=20 optional
  turnin 1883
  note: Un'Thuwa in Durotar (56.3, 75.1). Check for a follow-up.
]=]},
[1884]={id=1884,class="mage",name="Ju-Ju Heaps",level=10,races=" troll undead ",prev=0,live=false,group=false,others={1882,9402},links={},zone="Durotar",npc="Un'Thuwa",source=[=[format 2
names
  quest 1884 "Ju-Ju Heaps"
guide spf-class-1884
title: Class / Ju-Ju Heaps (#1884)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Ju-Ju Heaps"
  label: cq1884a
  goto "Durotar" 56.2 75.0 radius=20 optional
  accept 1884
  note: Accept from Un'Thuwa in Durotar (56.2, 75.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Ju-Ju Heaps"
  label: cq1884c
  complete 1884
  note: Destroy 4 Ju-Ju Heaps, then return to Un'thuwa in Sen'jin Village. Ju-Ju Heaps Destroyed x4.

step "TURN IN Ju-Ju Heaps"
  label: cq1884t
  goto "Durotar" 56.3 75.1 radius=20 optional
  turnin 1884
  note: Un'Thuwa in Durotar (56.3, 75.1). Check for a follow-up.
]=]},
[1885]={id=1885,class="rogue",name="Mennet Carkad",level=10,races=" undead ",prev=0,live=false,group=false,others={},links={1886},zone="Tirisfal Glades",npc="Marion Call",source=[=[format 2
names
  quest 1885 "Mennet Carkad"
guide spf-class-1885
title: Class / Mennet Carkad (#1885)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Mennet Carkad"
  label: cq1885a
  goto "Tirisfal Glades" 61.6 52.0 radius=20 optional
  accept 1885
  note: Accept from Marion Call in Tirisfal Glades (61.6, 52.0). Confirm the offer before accepting.

step "COMPLETE Mennet Carkad"
  label: cq1885c
  complete 1885
  note: Speak with Mennet Carkad in the Rogues' Quarter of the Undercity.

step "TURN IN Mennet Carkad"
  label: cq1885t
  goto "Undercity" 83.5 69.1 radius=20 optional
  turnin 1885
  note: Mennet Carkad in Undercity (83.5, 69.1). Check for a follow-up.
]=]},
[1886]={id=1886,class="rogue",name="The Deathstalkers",level=10,races=" undead ",prev=0,live=false,group=false,others={},links={1898},zone="Undercity",npc="Mennet Carkad",source=[=[format 2
names
  quest 1886 "The Deathstalkers"
guide spf-class-1886
title: Class / The Deathstalkers (#1886)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Deathstalkers"
  label: cq1886a
  goto "Undercity" 83.2 69.0 radius=20 optional
  accept 1886
  note: Accept from Mennet Carkad in Undercity (83.2, 69.0). Confirm the offer before accepting.

step "COMPLETE The Deathstalkers"
  label: cq1886c
  collect 7231 count=1 for=1886
  complete 1886
  note: Get Astor's Letter of Introduction and return it to Mennet Carkad in the Rogues' Quarter.

step "TURN IN The Deathstalkers"
  label: cq1886t
  goto "Undercity" 83.5 69.1 radius=20 optional
  turnin 1886
  note: Mennet Carkad in Undercity (83.5, 69.1). Check for a follow-up.
]=]},
[1898]={id=1898,class="rogue",name="The Deathstalkers",level=10,races=" undead ",prev=1886,live=false,group=false,others={},links={1899},zone="Undercity",npc="Mennet Carkad",source=[=[format 2
names
  quest 1898 "The Deathstalkers"
guide spf-class-1898
title: Class / The Deathstalkers (#1898)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Deathstalkers"
  label: cq1898a
  goto "Undercity" 83.2 69.0 radius=20 optional
  accept 1898
  note: Accept from Mennet Carkad in Undercity (83.2, 69.0). Confirm the offer before accepting.

step "COMPLETE The Deathstalkers"
  label: cq1898c
  complete 1898
  note: Speak with Andron Gant in the Undercity.  Quest item #7231.

step "TURN IN The Deathstalkers"
  label: cq1898t
  goto "Undercity" 54.8 76.3 radius=20 optional
  turnin 1898
  note: Andron Gant in Undercity (54.8, 76.3). Check for a follow-up.
]=]},
[1899]={id=1899,class="rogue",name="The Deathstalkers",level=10,races=" undead ",prev=1898,live=false,group=false,others={},links={1978},zone="Undercity",npc="Andron Gant",source=[=[format 2
names
  quest 1899 "The Deathstalkers"
guide spf-class-1899
title: Class / The Deathstalkers (#1899)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Deathstalkers"
  label: cq1899a
  goto "Undercity" 54.6 75.6 radius=20 optional
  accept 1899
  note: Accept from Andron Gant in Undercity (54.6, 75.6). Confirm the offer before accepting.

step "COMPLETE The Deathstalkers"
  label: cq1899c
  goto "Undercity" 55.47 76.73 radius=20 optional
  collect 7294 count=1 for=1899
  complete 1899
  note: Bring Astor's Ledger to Mennet Carkad in the Rogues' Quarter of Undercity.

step "TURN IN The Deathstalkers"
  label: cq1899t
  goto "Undercity" 83.5 69.1 radius=20 optional
  turnin 1899
  note: Mennet Carkad in Undercity (83.5, 69.1). Check for a follow-up.
]=]},
[1919]={id=1919,class="mage",name="Report to Jennea",level=15,races=" gnome human ",prev=0,live=false,group=false,others={},links={1920},zone="Ironforge",npc="Dink",source=[=[format 2
names
  quest 1919 "Report to Jennea"
guide spf-class-1919
title: Class / Report to Jennea (#1919)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Report to Jennea"
  label: cq1919a
  goto "Ironforge" 26.8 8.6 radius=20 optional
  accept 1919
  note: Accept from Dink in Ironforge (26.8, 8.6). Confirm the offer before accepting.

step "COMPLETE Report to Jennea"
  label: cq1919c
  complete 1919
  note: Speak with Jennea Cannon in Stormwind.

step "TURN IN Report to Jennea"
  label: cq1919t
  goto "Stormwind City" 49.6 85.8 radius=20 optional
  turnin 1919
  note: Jennea Cannon in Stormwind City (49.6, 85.8). Check for a follow-up.
]=]},
[1920]={id=1920,class="mage",name="Investigate the Blue Recluse",level=15,races=" gnome human ",prev=0,live=false,group=false,others={},links={1921},zone="Stormwind City",npc="Jennea Cannon",source=[=[format 2
names
  quest 1920 "Investigate the Blue Recluse"
guide spf-class-1920
title: Class / Investigate the Blue Recluse (#1920)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Investigate the Blue Recluse"
  label: cq1920a
  goto "Stormwind City" 49.5 85.8 radius=20 optional
  accept 1920
  note: Accept from Jennea Cannon in Stormwind City (49.5, 85.8). Confirm the offer before accepting.

step "COMPLETE Investigate the Blue Recluse"
  label: cq1920c
  collect 7292 count=3 for=1920
  collect 7247 count=1 for=1920
  collect 7308 count=1 for=1920
  complete 1920
  note: Obtain a Cantation of Manifestation and a Chest of Containment coffers from behind Jennea Cannon. Bring 3 Filled Containment Coffers to Jennea at the Wizard's Sanctum.

step "TURN IN Investigate the Blue Recluse"
  label: cq1920t
  goto "Stormwind City" 49.6 85.8 radius=20 optional
  turnin 1920
  note: Jennea Cannon in Stormwind City (49.6, 85.8). Check for a follow-up.
]=]},
[1921]={id=1921,class="mage",name="Gathering Materials",level=15,races=" gnome human ",prev=1920,live=false,group=false,others={},links={1941},zone="Stormwind City",npc="Jennea Cannon",source=[=[format 2
names
  quest 1921 "Gathering Materials"
guide spf-class-1921
title: Class / Gathering Materials (#1921)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Gathering Materials"
  label: cq1921a
  goto "Stormwind City" 49.5 85.8 radius=20 optional
  accept 1921
  note: Accept from Jennea Cannon in Stormwind City (49.5, 85.8). Confirm the offer before accepting.

step "COMPLETE Gathering Materials"
  label: cq1921c
  collect 2589 count=10 for=1921
  collect 7249 count=6 for=1921
  complete 1921
  note: Bring 10 Linen and the 6 Charged Rift Gems to Wynne Larson in Stormwind.

step "TURN IN Gathering Materials"
  label: cq1921t
  goto "Stormwind City" 51.8 83.5 radius=20 optional
  turnin 1921
  note: Wynne Larson in Stormwind City (51.8, 83.5). Check for a follow-up.
]=]},
[1938]={id=1938,class="mage",name="Ur's Treatise on Shadow Magic",level=26,races=" gnome human ",prev=0,live=false,group=false,others={},links={1940},zone="Stormwind City",npc="High Sorcerer Andromath",source=[=[format 2
names
  quest 1938 "Ur's Treatise on Shadow Magic"
guide spf-class-1938
title: Class / Ur's Treatise on Shadow Magic (#1938)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Ur's Treatise on Shadow Magic"
  label: cq1938a
  goto "Stormwind City" 48.7 87.6 radius=20 optional
  accept 1938
  note: Accept from High Sorcerer Andromath in Stormwind City (48.7, 87.6). Confirm the offer before accepting.

step "COMPLETE Ur's Treatise on Shadow Magic"
  label: cq1938c
  collect 7266 count=1 for=1938
  complete 1938
  note: Bring Ur's Treatise on Shadow Magic to High Sorcerer Andromath in Stormwind.

step "TURN IN Ur's Treatise on Shadow Magic"
  label: cq1938t
  goto "Stormwind City" 48.7 87.6 radius=20 optional
  turnin 1938
  note: High Sorcerer Andromath in Stormwind City (48.7, 87.6). Check for a follow-up.
]=]},
[1939]={id=1939,class="mage",name="High Sorcerer Andromath",level=26,races=" gnome human ",prev=0,live=false,group=false,others={},links={1938},zone="Ironforge",npc="Bink",source=[=[format 2
names
  quest 1939 "High Sorcerer Andromath"
guide spf-class-1939
title: Class / High Sorcerer Andromath (#1939)
group: Optional class quests
games: forever
version: 1

step "ACCEPT High Sorcerer Andromath"
  label: cq1939a
  goto "Ironforge" 27.0 8.2 radius=20 optional
  accept 1939
  note: Accept from Bink in Ironforge (27.0, 8.2). Confirm the offer before accepting.

step "COMPLETE High Sorcerer Andromath"
  label: cq1939c
  complete 1939
  note: Speak with High Sorcerer Andromath.

step "TURN IN High Sorcerer Andromath"
  label: cq1939t
  goto "Stormwind City" 48.7 87.6 radius=20 optional
  turnin 1939
  note: High Sorcerer Andromath in Stormwind City (48.7, 87.6). Check for a follow-up.
]=]},
[1940]={id=1940,class="mage",name="Pristine Spider Silk",level=26,races=" gnome human ",prev=1938,live=false,group=false,others={},links={1942},zone="Stormwind City",npc="High Sorcerer Andromath",source=[=[format 2
names
  quest 1940 "Pristine Spider Silk"
guide spf-class-1940
title: Class / Pristine Spider Silk (#1940)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Pristine Spider Silk"
  label: cq1940a
  goto "Stormwind City" 48.7 87.6 radius=20 optional
  accept 1940
  note: Accept from High Sorcerer Andromath in Stormwind City (48.7, 87.6). Confirm the offer before accepting.

step "COMPLETE Pristine Spider Silk"
  label: cq1940c
  collect 7267 count=8 for=1940
  complete 1940
  note: Bring 8 Pristine Spider Silk to Wynne Larson in Stormwind.

step "TURN IN Pristine Spider Silk"
  label: cq1940t
  goto "Stormwind City" 51.8 83.5 radius=20 optional
  turnin 1940
  note: Wynne Larson in Stormwind City (51.8, 83.5). Check for a follow-up.
]=]},
[1941]={id=1941,class="mage",name="Manaweave Robe",level=15,races=" gnome human ",prev=1921,live=false,group=false,others={},links={},zone="Stormwind City",npc="Wynne Larson",source=[=[format 2
names
  quest 1941 "Manaweave Robe"
guide spf-class-1941
title: Class / Manaweave Robe (#1941)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Manaweave Robe"
  label: cq1941a
  goto "Stormwind City" 52.0 83.6 radius=20 optional
  accept 1941
  note: Accept from Wynne Larson in Stormwind City (52.0, 83.6). Confirm the offer before accepting.

step "COMPLETE Manaweave Robe"
  label: cq1941c
  complete 1941
  note: Check the live quest text for instructions.

step "TURN IN Manaweave Robe"
  label: cq1941t
  goto "Stormwind City" 51.8 83.5 radius=20 optional
  turnin 1941
  note: Wynne Larson in Stormwind City (51.8, 83.5). Check for a follow-up.
]=]},
[1942]={id=1942,class="mage",name="Astral Knot Garment",level=26,races=" gnome human ",prev=1940,live=false,group=false,others={},links={},zone="Stormwind City",npc="Wynne Larson",source=[=[format 2
names
  quest 1942 "Astral Knot Garment"
guide spf-class-1942
title: Class / Astral Knot Garment (#1942)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Astral Knot Garment"
  label: cq1942a
  goto "Stormwind City" 52.0 83.6 radius=20 optional
  accept 1942
  note: Accept from Wynne Larson in Stormwind City (52.0, 83.6). Confirm the offer before accepting.

step "COMPLETE Astral Knot Garment"
  label: cq1942c
  complete 1942
  note: Check the live quest text for instructions.

step "TURN IN Astral Knot Garment"
  label: cq1942t
  goto "Stormwind City" 51.8 83.5 radius=20 optional
  turnin 1942
  note: Wynne Larson in Stormwind City (51.8, 83.5). Check for a follow-up.
]=]},
[1943]={id=1943,class="mage",name="Speak with Deino",level=26,races=" troll undead ",prev=0,live=false,group=false,others={},links={1944},zone="Undercity",npc="Anastasia Hartwell",source=[=[format 2
names
  quest 1943 "Speak with Deino"
guide spf-class-1943
title: Class / Speak with Deino (#1943)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Speak with Deino"
  label: cq1943a
  goto "Undercity" 85.0 10.2 radius=20 optional
  accept 1943
  note: Accept from Anastasia Hartwell in Undercity (85.0, 10.2). Confirm the offer before accepting.

step "COMPLETE Speak with Deino"
  label: cq1943c
  complete 1943
  note: Speak with Deino.

step "TURN IN Speak with Deino"
  label: cq1943t
  goto "Orgrimmar" 38.5 86.1 radius=20 optional
  turnin 1943
  note: Deino in Orgrimmar (38.5, 86.1). Check for a follow-up.
]=]},
[1944]={id=1944,class="mage",name="Waters of Xavian",level=26,races=" troll undead ",prev=0,live=false,group=false,others={},links={1945},zone="Orgrimmar",npc="Deino",source=[=[format 2
names
  quest 1944 "Waters of Xavian"
guide spf-class-1944
title: Class / Waters of Xavian (#1944)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Waters of Xavian"
  label: cq1944a
  goto "Orgrimmar" 38.6 86.0 radius=20 optional
  accept 1944
  note: Accept from Deino in Orgrimmar (38.6, 86.0). Confirm the offer before accepting.

step "COMPLETE Waters of Xavian"
  label: cq1944c
  collect 7268 count=1 for=1944
  complete 1944
  note: Bring the Xavian Water Sample to Deino in Orgrimmar.  Quest item #7269.

step "TURN IN Waters of Xavian"
  label: cq1944t
  goto "Orgrimmar" 38.5 86.1 radius=20 optional
  turnin 1944
  note: Deino in Orgrimmar (38.5, 86.1). Check for a follow-up.
]=]},
[1945]={id=1945,class="mage",name="Laughing Sisters",level=26,races=" troll undead ",prev=1944,live=false,group=false,others={},links={1946},zone="Orgrimmar",npc="Deino",source=[=[format 2
names
  quest 1945 "Laughing Sisters"
guide spf-class-1945
title: Class / Laughing Sisters (#1945)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Laughing Sisters"
  label: cq1945a
  goto "Orgrimmar" 38.6 86.0 radius=20 optional
  accept 1945
  note: Accept from Deino in Orgrimmar (38.6, 86.0). Confirm the offer before accepting.

step "COMPLETE Laughing Sisters"
  label: cq1945c
  collect 7270 count=12 for=1945
  complete 1945
  note: Bring 12 Laughing Sister's Hairs to Kil'hala at the Crossroads.

step "TURN IN Laughing Sisters"
  label: cq1945t
  goto "The Barrens" 52.2 31.7 radius=20 optional
  turnin 1945
  note: Kil'hala in The Barrens (52.2, 31.7). Check for a follow-up.
]=]},
[1946]={id=1946,class="mage",name="Nether-lace Garment",level=26,races=" troll undead ",prev=1945,live=false,group=false,others={},links={},zone="The Barrens",npc="Kil'hala",source=[=[format 2
names
  quest 1946 "Nether-lace Garment"
guide spf-class-1946
title: Class / Nether-lace Garment (#1946)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Nether-lace Garment"
  label: cq1946a
  goto "The Barrens" 52.2 31.6 radius=20 optional
  accept 1946
  note: Accept from Kil'hala in The Barrens (52.2, 31.6). Confirm the offer before accepting.

step "COMPLETE Nether-lace Garment"
  label: cq1946c
  complete 1946
  note: Check the live quest text for instructions.

step "TURN IN Nether-lace Garment"
  label: cq1946t
  goto "The Barrens" 52.2 31.7 radius=20 optional
  turnin 1946
  note: Kil'hala in The Barrens (52.2, 31.7). Check for a follow-up.
]=]},
[1947]={id=1947,class="mage",alternate={faction="alliance",npc="Jennea Cannon",zone="Stormwind City",source=[=[format 2
names
  quest 1947 "Journey to the Marsh"
guide spf-class-1947
title: Class / Journey to the Marsh (#1947)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Journey to the Marsh"
  label: cq1947a
  goto "Stormwind City" 49.6 85.8 radius=20 optional
  accept 1947
  note: Accept from Jennea Cannon in Stormwind City (49.6, 85.8). Confirm the offer before accepting.

step "COMPLETE Journey to the Marsh"
  label: cq1947c
  complete 1947
  note: Speak with Tabetha.

step "TURN IN Journey to the Marsh"
  label: cq1947t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 1947
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},name="Journey to the Marsh",level=30,races=" gnome human orc skyborneA troll undead ",prev=0,live=false,group=false,others={},links={1948,1949},zone="Orgrimmar",npc="Deino",source=[=[format 2
names
  quest 1947 "Journey to the Marsh"
guide spf-class-1947
title: Class / Journey to the Marsh (#1947)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Journey to the Marsh"
  label: cq1947a
  goto "Orgrimmar" 38.4 86.0 radius=20 optional
  accept 1947
  note: Accept from Deino in Orgrimmar (38.4, 86.0). Confirm the offer before accepting.

step "COMPLETE Journey to the Marsh"
  label: cq1947c
  complete 1947
  note: Speak with Tabetha.

step "TURN IN Journey to the Marsh"
  label: cq1947t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 1947
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},
[1948]={id=1948,class="mage",name="Items of Power",level=30,races=" gnome human orc skyborneA troll undead ",prev=1947,live=false,group=false,others={},links={},zone="Dustwallow Marsh",npc="Tabetha",source=[=[format 2
names
  quest 1948 "Items of Power"
guide spf-class-1948
title: Class / Items of Power (#1948)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Items of Power"
  label: cq1948a
  goto "Dustwallow Marsh" 46.0 57.0 radius=20 optional
  accept 1948
  note: Accept from Tabetha in Dustwallow Marsh (46.0, 57.0). Confirm the offer before accepting.

step "COMPLETE Items of Power"
  label: cq1948c
  collect 1529 count=1 for=1948
  collect 7272 count=1 for=1948
  complete 1948
  note: Bring 1 Jade and the Bolt Charged Bramble to Tabetha in Dustwallow Marsh.  Quest item #7516.

step "TURN IN Items of Power"
  label: cq1948t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 1948
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},
[1949]={id=1949,class="mage",name="Hidden Secrets",level=30,races=" gnome human orc skyborneA troll undead ",prev=1947,live=false,group=false,others={},links={1950},zone="Dustwallow Marsh",npc="Tabetha",source=[=[format 2
names
  quest 1949 "Hidden Secrets"
guide spf-class-1949
title: Class / Hidden Secrets (#1949)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hidden Secrets"
  label: cq1949a
  goto "Dustwallow Marsh" 46.0 57.0 radius=20 optional
  accept 1949
  note: Accept from Tabetha in Dustwallow Marsh (46.0, 57.0). Confirm the offer before accepting.

step "COMPLETE Hidden Secrets"
  label: cq1949c
  complete 1949
  note: Speak with Magus Tirth in the Shimmering Flats.

step "TURN IN Hidden Secrets"
  label: cq1949t
  goto "Thousand Needles" 78.3 75.7 radius=20 optional
  turnin 1949
  note: Magus Tirth in Thousand Needles (78.3, 75.7). Check for a follow-up.
]=]},
[1950]={id=1950,class="mage",name="Get the Scoop",level=30,races=" gnome human orc skyborneA troll undead ",prev=1949,live=false,group=false,others={},links={1951},zone="Thousand Needles",npc="Magus Tirth",source=[=[format 2
names
  quest 1950 "Get the Scoop"
guide spf-class-1950
title: Class / Get the Scoop (#1950)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Get the Scoop"
  label: cq1950a
  goto "Thousand Needles" 78.2 75.8 radius=20 optional
  accept 1950
  note: Accept from Magus Tirth in Thousand Needles (78.2, 75.8). Confirm the offer before accepting.

step "COMPLETE Get the Scoop"
  label: cq1950c
  complete 1950
  note: Find the phrase to Tirth's strongbox, then return to Tirth.

step "TURN IN Get the Scoop"
  label: cq1950t
  goto "Thousand Needles" 78.3 75.7 radius=20 optional
  turnin 1950
  note: Magus Tirth in Thousand Needles (78.3, 75.7). Check for a follow-up.
]=]},
[1951]={id=1951,class="mage",name="Rituals of Power",level=30,races=" gnome human orc skyborneA troll undead ",prev=1950,live=true,group=true,others={},links={1952},zone="Thousand Needles",npc="Magus Tirth",source=[=[format 2
names
  quest 1951 "Rituals of Power"
guide spf-class-1951
title: Class / Rituals of Power (#1951)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Rituals of Power"
  label: cq1951a
  goto "Thousand Needles" 47.8 75.8 radius=20 optional
  accept 1951
  note: Accept from Magus Tirth in Thousand Needles (47.8, 75.8). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Rituals of Power"
  label: cq1951c
  collect 7274 count=1 for=1951
  complete 1951
  note: Group, elite or instance quest. Bring the book Rituals of Power to Tabetha in Dustwallow Marsh.

step "TURN IN Rituals of Power"
  label: cq1951t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 1951
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},
[1952]={id=1952,class="mage",name="Mage's Wand",level=30,races=" gnome human orc skyborneA troll undead ",prev=1951,live=true,group=false,others={},links={},zone="Dustwallow Marsh",npc="Tabetha",source=[=[format 2
names
  quest 1952 "Mage's Wand"
guide spf-class-1952
title: Class / Mage's Wand (#1952)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Mage's Wand"
  label: cq1952a
  goto "Dustwallow Marsh" 46.0 57.0 radius=20 optional
  accept 1952
  note: Accept from Tabetha in Dustwallow Marsh (46.0, 57.0). Confirm the offer before accepting.

step "COMPLETE Mage's Wand"
  label: cq1952c
  complete 1952
  note: Speak with Tabetha after her ritual.

step "TURN IN Mage's Wand"
  label: cq1952t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 1952
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},
[1953]={id=1953,class="mage",alternate={faction="alliance",npc="Jennea Cannon",zone="Stormwind City",source=[=[format 2
names
  quest 1953 "Return to the Marsh"
guide spf-class-1953
title: Class / Return to the Marsh (#1953)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Return to the Marsh"
  label: cq1953a
  goto "Stormwind City" 49.6 85.8 radius=20 optional
  accept 1953
  note: Accept from Jennea Cannon in Stormwind City (49.6, 85.8). Confirm the offer before accepting.

step "COMPLETE Return to the Marsh"
  label: cq1953c
  complete 1953
  note: Speak with Tabetha.

step "TURN IN Return to the Marsh"
  label: cq1953t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 1953
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},name="Return to the Marsh",level=35,races=" gnome human orc skyborneA troll undead ",prev=0,live=false,group=false,others={},links={1954},zone="Orgrimmar",npc="Deino",source=[=[format 2
names
  quest 1953 "Return to the Marsh"
guide spf-class-1953
title: Class / Return to the Marsh (#1953)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Return to the Marsh"
  label: cq1953a
  goto "Orgrimmar" 38.4 86.0 radius=20 optional
  accept 1953
  note: Accept from Deino in Orgrimmar (38.4, 86.0). Confirm the offer before accepting.

step "COMPLETE Return to the Marsh"
  label: cq1953c
  complete 1953
  note: Speak with Tabetha.

step "TURN IN Return to the Marsh"
  label: cq1953t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 1953
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},
[1954]={id=1954,class="mage",name="The Infernal Orb",level=35,races=" gnome human orc skyborneA troll undead ",prev=1953,live=false,group=false,others={},links={1955},zone="Dustwallow Marsh",npc="Tabetha",source=[=[format 2
names
  quest 1954 "The Infernal Orb"
guide spf-class-1954
title: Class / The Infernal Orb (#1954)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Infernal Orb"
  label: cq1954a
  goto "Dustwallow Marsh" 46.0 57.0 radius=20 optional
  accept 1954
  note: Accept from Tabetha in Dustwallow Marsh (46.0, 57.0). Confirm the offer before accepting.

step "COMPLETE The Infernal Orb"
  label: cq1954c
  collect 7291 count=1 for=1954
  complete 1954
  note: Bring an Infernal Orb to Tabetha in Dustwallow Marsh.

step "TURN IN The Infernal Orb"
  label: cq1954t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 1954
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},
[1955]={id=1955,class="mage",name="The Exorcism",level=35,races=" gnome human orc skyborneA troll undead ",prev=1954,live=true,group=true,others={},links={1956},zone="Dustwallow Marsh",npc="Tabetha",source=[=[format 2
names
  quest 1955 "The Exorcism"
guide spf-class-1955
title: Class / The Exorcism (#1955)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Exorcism"
  label: cq1955a
  goto "Dustwallow Marsh" 46.0 57.0 radius=20 optional
  accept 1955
  note: Accept from Tabetha in Dustwallow Marsh (46.0, 57.0). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Exorcism"
  label: cq1955c
  complete 1955
  note: Group, elite or instance quest. Kill the Demon of the Orb, then speak with Tabetha.

step "TURN IN The Exorcism"
  label: cq1955t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 1955
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},
[1956]={id=1956,class="mage",name="Power in Uldaman",level=35,races=" gnome human orc skyborneA troll undead ",prev=1955,live=true,group=true,others={},links={1957},zone="Dustwallow Marsh",npc="Tabetha",source=[=[format 2
names
  quest 1956 "Power in Uldaman"
guide spf-class-1956
title: Class / Power in Uldaman (#1956)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Power in Uldaman"
  label: cq1956a
  goto "Dustwallow Marsh" 46.0 57.0 radius=20 optional
  accept 1956
  note: Accept from Tabetha in Dustwallow Marsh (46.0, 57.0). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Power in Uldaman"
  label: cq1956c
  collect 8053 count=1 for=1956
  complete 1956
  note: Group, elite or instance quest. Retrieve an Obsidian Power Source and bring it to Tabetha in Dustwallow Marsh.

step "TURN IN Power in Uldaman"
  label: cq1956t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 1956
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},
[1957]={id=1957,class="mage",name="Mana Surges",level=35,races=" gnome human orc skyborneA troll undead ",prev=1956,live=false,group=false,others={},links={1958},zone="Dustwallow Marsh",npc="Tabetha",source=[=[format 2
names
  quest 1957 "Mana Surges"
guide spf-class-1957
title: Class / Mana Surges (#1957)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Mana Surges"
  label: cq1957a
  goto "Dustwallow Marsh" 46.0 57.0 radius=20 optional
  accept 1957
  note: Accept from Tabetha in Dustwallow Marsh (46.0, 57.0). Confirm the offer before accepting.

step "COMPLETE Mana Surges"
  label: cq1957c
  complete 1957
  note: Kill 12 Mana Surges in the allowed time limit.

step "TURN IN Mana Surges"
  label: cq1957t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 1957
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},
[1958]={id=1958,class="mage",name="Celestial Power",level=35,races=" gnome human orc skyborneA troll undead ",prev=1957,live=false,group=false,others={},links={},zone="Dustwallow Marsh",npc="Tabetha",source=[=[format 2
names
  quest 1958 "Celestial Power"
guide spf-class-1958
title: Class / Celestial Power (#1958)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Celestial Power"
  label: cq1958a
  goto "Dustwallow Marsh" 46.0 57.0 radius=20 optional
  accept 1958
  note: Accept from Tabetha in Dustwallow Marsh (46.0, 57.0). Confirm the offer before accepting.

step "COMPLETE Celestial Power"
  label: cq1958c
  complete 1958
  note: Check the live quest text for instructions.

step "TURN IN Celestial Power"
  label: cq1958t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 1958
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},
[1959]={id=1959,class="mage",name="Report to Anastasia",level=15,races=" orc troll undead ",prev=0,live=false,group=false,others={},links={1960},zone="Orgrimmar",npc="Uthel'nay",source=[=[format 2
names
  quest 1959 "Report to Anastasia"
guide spf-class-1959
title: Class / Report to Anastasia (#1959)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Report to Anastasia"
  label: cq1959a
  goto "Orgrimmar" 39.0 86.0 radius=20 optional
  accept 1959
  note: Accept from Uthel'nay in Orgrimmar (39.0, 86.0). Confirm the offer before accepting.

step "COMPLETE Report to Anastasia"
  label: cq1959c
  complete 1959
  note: Speak with Anastasia Hartwell.

step "TURN IN Report to Anastasia"
  label: cq1959t
  goto "Undercity" 85.1 10.0 radius=20 optional
  turnin 1959
  note: Anastasia Hartwell in Undercity (85.1, 10.0). Check for a follow-up.
]=]},
[1960]={id=1960,class="mage",name="Investigate the Alchemist Shop",level=15,races=" orc troll undead ",prev=0,live=false,group=false,others={},links={1961},zone="Undercity",npc="Anastasia Hartwell",source=[=[format 2
names
  quest 1960 "Investigate the Alchemist Shop"
guide spf-class-1960
title: Class / Investigate the Alchemist Shop (#1960)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Investigate the Alchemist Shop"
  label: cq1960a
  goto "Undercity" 85.0 10.2 radius=20 optional
  accept 1960
  note: Accept from Anastasia Hartwell in Undercity (85.0, 10.2). Confirm the offer before accepting.

step "COMPLETE Investigate the Alchemist Shop"
  label: cq1960c
  collect 7292 count=3 for=1960
  collect 7247 count=1 for=1960
  collect 7308 count=1 for=1960
  complete 1960
  note: Obtain a Cantation of Manifestation and a Chest of Containment Coffers from behind Anastasia Hartwell. Bring 3 Filled Containment Coffers, the Chest of Containment Coffers and the Cantation of Manifestation to Anastasia in the Undercity.

step "TURN IN Investigate the Alchemist Shop"
  label: cq1960t
  goto "Undercity" 85.1 10.0 radius=20 optional
  turnin 1960
  note: Anastasia Hartwell in Undercity (85.1, 10.0). Check for a follow-up.
]=]},
[1961]={id=1961,class="mage",name="Gathering Materials",level=15,races=" orc troll undead ",prev=1960,live=false,group=false,others={},links={1962},zone="Undercity",npc="Anastasia Hartwell",source=[=[format 2
names
  quest 1961 "Gathering Materials"
guide spf-class-1961
title: Class / Gathering Materials (#1961)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Gathering Materials"
  label: cq1961a
  goto "Undercity" 85.0 10.2 radius=20 optional
  accept 1961
  note: Accept from Anastasia Hartwell in Undercity (85.0, 10.2). Confirm the offer before accepting.

step "COMPLETE Gathering Materials"
  label: cq1961c
  collect 2589 count=10 for=1961
  collect 7293 count=6 for=1961
  complete 1961
  note: Bring 10 Linen and 6 Dalaran Mana Gems to Josef Gregorian.

step "TURN IN Gathering Materials"
  label: cq1961t
  goto "Undercity" 70.8 30.7 radius=20 optional
  turnin 1961
  note: Josef Gregorian in Undercity (70.8, 30.7). Check for a follow-up.
]=]},
[1962]={id=1962,class="mage",name="Spellfire Robes",level=15,races="  ",prev=1961,live=true,group=false,others={},links={},zone="",npc="Josef Gregorian",source=[=[format 2
names
  quest 1962 "Spellfire Robes"
guide spf-class-1962
title: Class / Spellfire Robes (#1962)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Spellfire Robes"
  label: cq1962a
  accept 1962
  note: Accept from Josef Gregorian. Confirm the offer before accepting.

step "COMPLETE Spellfire Robes"
  label: cq1962c
  complete 1962
  note: Check the live quest text for instructions.

step "TURN IN Spellfire Robes"
  label: cq1962t
  turnin 1962
  note: Josef Gregorian. Check for a follow-up.
]=]},
[1963]={id=1963,class="rogue",name="The Shattered Hand",level=10,races=" orc troll ",prev=0,live=false,group=false,others={},links={1858},zone="Orgrimmar",npc="Therzok",source=[=[format 2
names
  quest 1963 "The Shattered Hand"
guide spf-class-1963
title: Class / The Shattered Hand (#1963)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Shattered Hand"
  label: cq1963a
  goto "Orgrimmar" 42.7 53.5 radius=20 optional
  accept 1963
  note: Accept from Therzok in Orgrimmar (42.7, 53.5). Confirm the offer before accepting.

step "COMPLETE The Shattered Hand"
  label: cq1963c
  collect 7209 count=1 for=1963
  complete 1963
  note: Kill Tazan and bring his Satchel to Therzok in the Cleft of Shadow in Orgrimmar.

step "TURN IN The Shattered Hand"
  label: cq1963t
  goto "Orgrimmar" 42.7 53.6 radius=20 optional
  turnin 1963
  note: Therzok in Orgrimmar (42.7, 53.6). Check for a follow-up.
]=]},
[1978]={id=1978,class="rogue",name="The Deathstalkers",level=10,races=" undead ",prev=1899,live=false,group=false,others={},links={},zone="Undercity",npc="Mennet Carkad",source=[=[format 2
names
  quest 1978 "The Deathstalkers"
guide spf-class-1978
title: Class / The Deathstalkers (#1978)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Deathstalkers"
  label: cq1978a
  goto "Undercity" 83.2 69.0 radius=20 optional
  accept 1978
  note: Accept from Mennet Carkad in Undercity (83.2, 69.0). Confirm the offer before accepting.

step "COMPLETE The Deathstalkers"
  label: cq1978c
  complete 1978
  note: Deliver Andron's Ledger to Varimathras in the Hall of the Dark Lady in the Undercity.  Quest item #7294.

step "TURN IN The Deathstalkers"
  label: cq1978t
  goto "Undercity" 56.3 92.2 radius=20 optional
  turnin 1978
  note: Varimathras in Undercity (56.3, 92.2). Check for a follow-up.
]=]},
[1998]={id=1998,class="rogue",name="Fenwick Thatros",level=16,races=" undead ",prev=0,live=false,group=false,others={},links={1999},zone="Undercity",npc="Mennet Carkad",source=[=[format 2
names
  quest 1998 "Fenwick Thatros"
guide spf-class-1998
title: Class / Fenwick Thatros (#1998)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Fenwick Thatros"
  label: cq1998a
  goto "Undercity" 83.6 67.6 radius=20 optional
  accept 1998
  note: Accept from Mennet Carkad in Undercity (83.6, 67.6). Confirm the offer before accepting.

step "COMPLETE Fenwick Thatros"
  label: cq1998c
  collect 7306 count=1 for=1998
  complete 1998
  note: Kill Fenwick Thatros and bring his head back to Mennet Carkad in the Rogues' Quarter of the Undercity.

step "TURN IN Fenwick Thatros"
  label: cq1998t
  goto "Undercity" 83.5 69.1 radius=20 optional
  turnin 1998
  note: Mennet Carkad in Undercity (83.5, 69.1). Check for a follow-up.
]=]},
[1999]={id=1999,class="rogue",name="Tools of the Trade",level=16,races=" undead ",prev=1998,live=false,group=false,others={},links={},zone="Undercity",npc="Mennet Carkad",source=[=[format 2
names
  quest 1999 "Tools of the Trade"
guide spf-class-1999
title: Class / Tools of the Trade (#1999)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tools of the Trade"
  label: cq1999a
  goto "Undercity" 83.2 69.0 radius=20 optional
  accept 1999
  note: Accept from Mennet Carkad in Undercity (83.2, 69.0). Confirm the offer before accepting.

step "COMPLETE Tools of the Trade"
  label: cq1999c
  collect 7309 count=1 for=1999
  complete 1999
  note: Find the Dalaran Status Report and return it to Mennet Carkad in the Rogues' Quarter of the Undercity.

step "TURN IN Tools of the Trade"
  label: cq1999t
  goto "Undercity" 83.5 69.1 radius=20 optional
  turnin 1999
  note: Mennet Carkad in Undercity (83.5, 69.1). Check for a follow-up.
]=]},
[2205]={id=2205,class="rogue",name="Seek out SI: 7",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={},links={2206},zone="Elwynn Forest",npc="Keryn Sylvius",source=[=[format 2
names
  quest 2205 "Seek out SI: 7"
guide spf-class-2205
title: Class / Seek out SI: 7 (#2205)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Seek out SI: 7"
  label: cq2205a
  goto "Elwynn Forest" 43.9 65.9 radius=20 optional
  accept 2205
  note: Accept from Keryn Sylvius in Elwynn Forest (43.9, 65.9). Confirm the offer before accepting.

step "COMPLETE Seek out SI: 7"
  label: cq2205c
  complete 2205
  note: Deliver Keryn Sylvius's package to Master Mathias Shaw at the Stormwind Barracks.  Quest item #7674.

step "TURN IN Seek out SI: 7"
  label: cq2205t
  goto "Stormwind City" 78.3 70.7 radius=20 optional
  turnin 2205
  note: Master Mathias Shaw in Stormwind City (78.3, 70.7). Check for a follow-up.
]=]},
[2206]={id=2206,class="rogue",name="Snatch and Grab",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=2205,live=false,group=false,others={},links={},zone="Stormwind City",npc="Master Mathias Shaw",source=[=[format 2
names
  quest 2206 "Snatch and Grab"
guide spf-class-2206
title: Class / Snatch and Grab (#2206)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Snatch and Grab"
  label: cq2206a
  goto "Stormwind City" 78.3 70.7 radius=20 optional
  accept 2206
  note: Accept from Master Mathias Shaw in Stormwind City (78.3, 70.7). Confirm the offer before accepting.

step "COMPLETE Snatch and Grab"
  label: cq2206c
  goto "Elwynn Forest" 48.08 87.30 radius=20 optional
  collect 7675 count=1 for=2206
  complete 2206
  note: Find the Defias Dockmaster and recover the Shipping Schedule for Master Mathias Shaw.

step "TURN IN Snatch and Grab"
  label: cq2206t
  goto "Stormwind City" 78.3 70.7 radius=20 optional
  turnin 2206
  note: Master Mathias Shaw in Stormwind City (78.3, 70.7). Check for a follow-up.
]=]},
[2218]={id=2218,class="rogue",name="Road to Salvation",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={},links={2238},zone="Dun Morogh",npc="Hogral Bakkan",source=[=[format 2
names
  quest 2218 "Road to Salvation"
guide spf-class-2218
title: Class / Road to Salvation (#2218)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Road to Salvation"
  label: cq2218a
  goto "Dun Morogh" 47.6 52.6 radius=20 optional
  accept 2218
  note: Accept from Hogral Bakkan in Dun Morogh (47.6, 52.6). Confirm the offer before accepting.

step "COMPLETE Road to Salvation"
  label: cq2218c
  complete 2218
  note: Speak with Hulfdan Blackbeard in Ironforge.

step "TURN IN Road to Salvation"
  label: cq2218t
  goto "Ironforge" 52.0 14.8 radius=20 optional
  turnin 2218
  note: Hulfdan Blackbeard in Ironforge (52.0, 14.8). Check for a follow-up.
]=]},
[2238]={id=2238,class="rogue",name="Simple Subterfugin'",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={},links={2239},zone="Ironforge",npc="Hulfdan Blackbeard",source=[=[format 2
names
  quest 2238 "Simple Subterfugin'"
guide spf-class-2238
title: Class / Simple Subterfugin' (#2238)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Simple Subterfugin'"
  label: cq2238a
  goto "Ironforge" 51.6 14.8 radius=20 optional
  accept 2238
  note: Accept from Hulfdan Blackbeard in Ironforge (51.6, 14.8). Confirm the offer before accepting.

step "COMPLETE Simple Subterfugin'"
  label: cq2238c
  complete 2238
  note: Find Onin MacHammar by Gnomeregan.

step "TURN IN Simple Subterfugin'"
  label: cq2238t
  goto "Dun Morogh" 25.2 44.5 radius=20 optional
  turnin 2238
  note: Onin MacHammar in Dun Morogh (25.2, 44.5). Check for a follow-up.
]=]},
[2239]={id=2239,class="rogue",name="Onin's Report",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=2238,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Onin MacHammar",source=[=[format 2
names
  quest 2239 "Onin's Report"
guide spf-class-2239
title: Class / Onin's Report (#2239)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Onin's Report"
  label: cq2239a
  goto "Dun Morogh" 25.2 44.4 radius=20 optional
  accept 2239
  note: Accept from Onin MacHammar in Dun Morogh (25.2, 44.4). Confirm the offer before accepting.

step "COMPLETE Onin's Report"
  label: cq2239c
  complete 2239
  note: Take Onin's Report back to Hulfdan in Ironforge.  Quest item #7715.

step "TURN IN Onin's Report"
  label: cq2239t
  goto "Ironforge" 52.0 14.8 radius=20 optional
  turnin 2239
  note: Hulfdan Blackbeard in Ironforge (52.0, 14.8). Check for a follow-up.
]=]},
[2241]={id=2241,class="rogue",name="The Apple Falls",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={},links={2242},zone="Teldrassil",npc="Jannok Breezesong",source=[=[format 2
names
  quest 2241 "The Apple Falls"
guide spf-class-2241
title: Class / The Apple Falls (#2241)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Apple Falls"
  label: cq2241a
  goto "Teldrassil" 56.4 60.1 radius=20 optional
  accept 2241
  note: Accept from Jannok Breezesong in Teldrassil (56.4, 60.1). Confirm the offer before accepting.

step "COMPLETE The Apple Falls"
  label: cq2241c
  complete 2241
  note: Take Jannok's Rose to Syurna in Darnassus.  Quest item #7735.

step "TURN IN The Apple Falls"
  label: cq2241t
  goto "Darnassus" 37.0 21.9 radius=20 optional
  turnin 2241
  note: Syurna in Darnassus (37.0, 21.9). Check for a follow-up.
]=]},
[2242]={id=2242,class="rogue",name="Destiny Calls",level=10,races=" dwarf gnome human nightelf skyborneA ",prev=2241,live=false,group=false,others={},links={},zone="Darnassus",npc="Syurna",source=[=[format 2
names
  quest 2242 "Destiny Calls"
guide spf-class-2242
title: Class / Destiny Calls (#2242)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Destiny Calls"
  label: cq2242a
  goto "Darnassus" 37.0 21.9 radius=20 optional
  accept 2242
  note: Accept from Syurna in Darnassus (37.0, 21.9). Confirm the offer before accepting.

step "COMPLETE Destiny Calls"
  label: cq2242c
  goto "Teldrassil" 37.21 23.24 radius=20 optional
  collect 7737 count=1 for=2242
  complete 2242
  note: Find Sethir the Ancient and bring back any clues that you may discover to Syurna.

step "TURN IN Destiny Calls"
  label: cq2242t
  goto "Darnassus" 37.0 21.9 radius=20 optional
  turnin 2242
  note: Syurna in Darnassus (37.0, 21.9). Check for a follow-up.
]=]},
[2259]={id=2259,class="rogue",name="Erion Shadewhisper",level=16,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={2299},links={2260},zone="Teldrassil",npc="Jannok Breezesong",source=[=[format 2
names
  quest 2259 "Erion Shadewhisper"
guide spf-class-2259
title: Class / Erion Shadewhisper (#2259)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Erion Shadewhisper"
  label: cq2259a
  goto "Teldrassil" 56.4 60.1 radius=20 optional
  accept 2259
  note: Accept from Jannok Breezesong in Teldrassil (56.4, 60.1). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Erion Shadewhisper"
  label: cq2259c
  complete 2259
  note: Contact Erion Shadewhisper in Darnassus.

step "TURN IN Erion Shadewhisper"
  label: cq2259t
  goto "Darnassus" 34.5 25.9 radius=20 optional
  turnin 2259
  note: Erion Shadewhisper in Darnassus (34.5, 25.9). Check for a follow-up.
]=]},
[2260]={id=2260,class="rogue",name="Erion's Behest",level=16,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={2298,2300},links={2281},zone="Darnassus",npc="Erion Shadewhisper",source=[=[format 2
names
  quest 2260 "Erion's Behest"
guide spf-class-2260
title: Class / Erion's Behest (#2260)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Erion's Behest"
  label: cq2260a
  goto "Darnassus" 34.6 25.6 radius=20 optional
  accept 2260
  note: Accept from Erion Shadewhisper in Darnassus (34.6, 25.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Erion's Behest"
  label: cq2260c
  complete 2260
  note: Travel to Stormwind City and seek council with Renzik 'The Shiv.'

step "TURN IN Erion's Behest"
  label: cq2260t
  goto "Stormwind City" 78.3 71.1 radius=20 optional
  turnin 2260
  note: Renzik 'The Shiv' in Stormwind City (78.3, 71.1). Check for a follow-up.
]=]},
[2281]={id=2281,class="rogue",name="Redridge Rendezvous",level=16,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={},links={2282},zone="Stormwind City",npc="Renzik \"The Shiv\"",source=[=[format 2
names
  quest 2281 "Redridge Rendezvous"
guide spf-class-2281
title: Class / Redridge Rendezvous (#2281)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Redridge Rendezvous"
  label: cq2281a
  goto "Stormwind City" 78.8 70.8 radius=20 optional
  accept 2281
  note: Accept from Renzik 'The Shiv' in Stormwind City (78.8, 70.8). Confirm the offer before accepting.

step "COMPLETE Redridge Rendezvous"
  label: cq2281c
  complete 2281
  note: Venture forth to Lakeshire in the Redridge Mountains and speak with Lucius.

step "TURN IN Redridge Rendezvous"
  label: cq2281t
  goto "Redridge Mountains" 23.0 52.0 radius=20 optional
  turnin 2281
  note: Lucius in Redridge Mountains (23.0, 52.0). Check for a follow-up.
]=]},
[2282]={id=2282,class="rogue",name="Alther's Mill",level=16,races=" dwarf gnome human nightelf skyborneA ",prev=2281,live=false,group=false,others={},links={2358},zone="Redridge Mountains",npc="Lucius",source=[=[format 2
names
  quest 2282 "Alther's Mill"
guide spf-class-2282
title: Class / Alther's Mill (#2282)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Alther's Mill"
  label: cq2282a
  goto "Redridge Mountains" 23.0 52.0 radius=20 optional
  accept 2282
  note: Accept from Lucius in Redridge Mountains (23.0, 52.0). Confirm the offer before accepting.

step "COMPLETE Alther's Mill"
  label: cq2282c
  goto "Redridge Mountains" 47.1 44.9 radius=20 optional
  collect 7871 count=1 for=2282
  complete 2282
  note: Open Lucius's Lockbox, recover the Token of Thievery and return it to Lucius in Lakeshire.  Quest item #5060.

step "TURN IN Alther's Mill"
  label: cq2282t
  goto "Redridge Mountains" 23.0 52.0 radius=20 optional
  turnin 2282
  note: Lucius in Redridge Mountains (23.0, 52.0). Check for a follow-up.
]=]},
[2298]={id=2298,class="rogue",name="Kingly Shakedown",level=16,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={2260,2300},links={2281},zone="Ironforge",npc="Hulfdan Blackbeard",source=[=[format 2
names
  quest 2298 "Kingly Shakedown"
guide spf-class-2298
title: Class / Kingly Shakedown (#2298)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Kingly Shakedown"
  label: cq2298a
  goto "Ironforge" 51.6 14.8 radius=20 optional
  accept 2298
  note: Accept from Hulfdan Blackbeard in Ironforge (51.6, 14.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Kingly Shakedown"
  label: cq2298c
  complete 2298
  note: Travel to Stormwind and seek out Renzik 'The Shiv.'

step "TURN IN Kingly Shakedown"
  label: cq2298t
  goto "Stormwind City" 78.3 71.1 radius=20 optional
  turnin 2298
  note: Renzik 'The Shiv' in Stormwind City (78.3, 71.1). Check for a follow-up.
]=]},
[2299]={id=2299,class="rogue",name="To Hulfdan!",level=16,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={2259},links={2298},zone="Dun Morogh",npc="Hogral Bakkan",source=[=[format 2
names
  quest 2299 "To Hulfdan!"
guide spf-class-2299
title: Class / To Hulfdan! (#2299)
group: Optional class quests
games: forever
version: 1

step "ACCEPT To Hulfdan!"
  label: cq2299a
  goto "Dun Morogh" 47.6 52.6 radius=20 optional
  accept 2299
  note: Accept from Hogral Bakkan in Dun Morogh (47.6, 52.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE To Hulfdan!"
  label: cq2299c
  complete 2299
  note: Travel to Ironforge and speak with Hulfdan Blackbeard.

step "TURN IN To Hulfdan!"
  label: cq2299t
  goto "Ironforge" 52.0 14.8 radius=20 optional
  turnin 2299
  note: Hulfdan Blackbeard in Ironforge (52.0, 14.8). Check for a follow-up.
]=]},
[2300]={id=2300,class="rogue",name="SI:7",level=16,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={2260,2298},links={},zone="Elwynn Forest",npc="Keryn Sylvius",source=[=[format 2
names
  quest 2300 "SI:7"
guide spf-class-2300
title: Class / SI:7 (#2300)
group: Optional class quests
games: forever
version: 1

step "ACCEPT SI:7"
  label: cq2300a
  goto "Elwynn Forest" 43.8 65.8 radius=20 optional
  accept 2300
  note: Accept from Keryn Sylvius in Elwynn Forest (43.8, 65.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE SI:7"
  label: cq2300c
  complete 2300
  note: Travel to Stormwind and seek out Renzik 'The Shiv.'

step "TURN IN SI:7"
  label: cq2300t
  goto "Stormwind City" 78.3 71.1 radius=20 optional
  turnin 2300
  note: Renzik 'The Shiv' in Stormwind City (78.3, 71.1). Check for a follow-up.
]=]},
[2358]={id=2358,class="rogue",name="Horns of Nez'ra",level=0,races="  ",prev=2282,live=true,group=false,others={},links={},zone="",npc="Arantir",source=[=[format 2
names
  quest 2358 "Horns of Nez'ra"
guide spf-class-2358
title: Class / Horns of Nez'ra (#2358)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Horns of Nez'ra"
  label: cq2358a
  accept 2358
  note: Accept from Arantir. Confirm the offer before accepting.

step "COMPLETE Horns of Nez'ra"
  label: cq2358c
  collect 7906 count=1 for=2358
  complete 2358
  note: Return the Horns of Nez'ra to Arantir's Shadow in Lakeshire.

step "TURN IN Horns of Nez'ra"
  label: cq2358t
  turnin 2358
  note: Arantir. Check for a follow-up.
]=]},
[2359]={id=2359,class="rogue",name="Klaven's Tower",level=20,races=" dwarf gnome human nightelf skyborneA ",prev=2360,live=true,group=true,others={},links={2607},zone="Westfall",npc="Agent Kearnen",source=[=[format 2
names
  quest 2359 "Klaven's Tower"
guide spf-class-2359
title: Class / Klaven's Tower (#2359)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Klaven's Tower"
  label: cq2359a
  goto "Westfall" 68.5 70.2 radius=20 optional
  accept 2359
  note: Accept from Agent Kearnen in Westfall (68.5, 70.2). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Klaven's Tower"
  label: cq2359c
  collect 7908 count=1 for=2359
  collect 7923 count=1 for=2359
  complete 2359
  note: Group, elite or instance quest. Steal the Defias Tower Key, break into the Defias Tower and uncover the contents of the Duskwood Chest. Take whatever information you find back to Mathias Shaw in Stormwind. Read Kearnen's Journal to gain insight about the tower.  Quest item #8046.

step "TURN IN Klaven's Tower"
  label: cq2359t
  goto "Stormwind City" 78.3 70.7 radius=20 optional
  turnin 2359
  note: Master Mathias Shaw in Stormwind City (78.3, 70.7). Check for a follow-up.
]=]},
[2360]={id=2360,class="rogue",name="Mathias and the Defias",level=20,races=" dwarf gnome human nightelf skyborneA ",prev=0,live=false,group=false,others={},links={2359},zone="Stormwind City",npc="Master Mathias Shaw",source=[=[format 2
names
  quest 2360 "Mathias and the Defias"
guide spf-class-2360
title: Class / Mathias and the Defias (#2360)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Mathias and the Defias"
  label: cq2360a
  goto "Stormwind City" 78.3 70.7 radius=20 optional
  accept 2360
  note: Accept from Master Mathias Shaw in Stormwind City (78.3, 70.7). Confirm the offer before accepting.

step "COMPLETE Mathias and the Defias"
  label: cq2360c
  complete 2360
  note: Travel to Westfall and find Agent Kearnen for your debriefing.

step "TURN IN Mathias and the Defias"
  label: cq2360t
  goto "Westfall" 68.5 70.1 radius=20 optional
  turnin 2360
  note: Agent Kearnen in Westfall (68.5, 70.1). Check for a follow-up.
]=]},
[2378]={id=2378,class="rogue",name="Find the Shattered Hand",level=16,races=" orc skyborneH troll undead ",prev=0,live=false,group=false,others={2380},links={2379},zone="Undercity",npc="Mennet Carkad",source=[=[format 2
names
  quest 2378 "Find the Shattered Hand"
guide spf-class-2378
title: Class / Find the Shattered Hand (#2378)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Find the Shattered Hand"
  label: cq2378a
  goto "Undercity" 83.2 69.0 radius=20 optional
  accept 2378
  note: Accept from Mennet Carkad in Undercity (83.2, 69.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Find the Shattered Hand"
  label: cq2378c
  complete 2378
  note: Journey to Orgrimmar and speak with Shenthul at the Cleft of Shadow.

step "TURN IN Find the Shattered Hand"
  label: cq2378t
  goto "Orgrimmar" 43.1 53.7 radius=20 optional
  turnin 2378
  note: Shenthul in Orgrimmar (43.1, 53.7). Check for a follow-up.
]=]},
[2379]={id=2379,class="rogue",name="Zando'zan",level=16,races=" orc skyborneH troll undead ",prev=0,live=false,group=false,others={},links={2382},zone="Orgrimmar",npc="Shenthul",source=[=[format 2
names
  quest 2379 "Zando'zan"
guide spf-class-2379
title: Class / Zando'zan (#2379)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Zando'zan"
  label: cq2379a
  goto "Orgrimmar" 43.0 53.4 radius=20 optional
  accept 2379
  note: Accept from Shenthul in Orgrimmar (43.0, 53.4). Confirm the offer before accepting.

step "COMPLETE Zando'zan"
  label: cq2379c
  complete 2379
  note: Speak with Zando'zan at the Cleft of Shadow.

step "TURN IN Zando'zan"
  label: cq2379t
  goto "Orgrimmar" 42.7 53.0 radius=20 optional
  turnin 2379
  note: Zando'zan in Orgrimmar (42.7, 53.0). Check for a follow-up.
]=]},
[2380]={id=2380,class="rogue",name="To Orgrimmar!",level=16,races=" orc skyborneH troll undead ",prev=0,live=false,group=false,others={2378},links={2379},zone="Durotar",npc="Kaplak",source=[=[format 2
names
  quest 2380 "To Orgrimmar!"
guide spf-class-2380
title: Class / To Orgrimmar! (#2380)
group: Optional class quests
games: forever
version: 1

step "ACCEPT To Orgrimmar!"
  label: cq2380a
  goto "Durotar" 52.0 43.7 radius=20 optional
  accept 2380
  note: Accept from Kaplak in Durotar (52.0, 43.7). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE To Orgrimmar!"
  label: cq2380c
  complete 2380
  note: Speak with Shenthul at the Cleft of Shadow in Orgrimmar.

step "TURN IN To Orgrimmar!"
  label: cq2380t
  goto "Orgrimmar" 43.1 53.7 radius=20 optional
  turnin 2380
  note: Shenthul in Orgrimmar (43.1, 53.7). Check for a follow-up.
]=]},
[2381]={id=2381,class="rogue",name="Plundering the Plunderers",level=16,races=" orc skyborneH troll undead ",prev=2382,live=false,group=false,others={},links={},zone="The Barrens",npc="Wrenix the Wretched",source=[=[format 2
names
  quest 2381 "Plundering the Plunderers"
guide spf-class-2381
title: Class / Plundering the Plunderers (#2381)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Plundering the Plunderers"
  label: cq2381a
  goto "The Barrens" 63.0 36.4 radius=20 optional
  accept 2381
  note: Accept from Wrenix the Wretched in The Barrens (63.0, 36.4). Confirm the offer before accepting.

step "COMPLETE Plundering the Plunderers"
  label: cq2381c
  collect 7968 count=1 for=2381
  complete 2381
  note: Bring the Southsea Treasure back to Wrenix the Wretched in Ratchet. Do not forget to get an E.C.A.C. and Thieves' Tools from Wrenix's Gizmotronic Apparatus. You will need both of these items to complete your mission. Should you be attacked by any unusually hostile parrots, use your E.C.A.C.!

step "TURN IN Plundering the Plunderers"
  label: cq2381t
  goto "The Barrens" 63.1 36.3 radius=20 optional
  turnin 2381
  note: Wrenix the Wretched in The Barrens (63.1, 36.3). Check for a follow-up.
]=]},
[2382]={id=2382,class="rogue",name="Wrenix of Ratchet",level=16,races=" orc skyborneH troll undead ",prev=2379,live=false,group=false,others={},links={2381},zone="Orgrimmar",npc="Zando'zan",source=[=[format 2
names
  quest 2382 "Wrenix of Ratchet"
guide spf-class-2382
title: Class / Wrenix of Ratchet (#2382)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Wrenix of Ratchet"
  label: cq2382a
  goto "Orgrimmar" 42.8 53.0 radius=20 optional
  accept 2382
  note: Accept from Zando'zan in Orgrimmar (42.8, 53.0). Confirm the offer before accepting.

step "COMPLETE Wrenix of Ratchet"
  label: cq2382c
  complete 2382
  note: Travel to Ratchet and speak with Wrenix the Wretched.

step "TURN IN Wrenix of Ratchet"
  label: cq2382t
  goto "The Barrens" 63.1 36.3 radius=20 optional
  turnin 2382
  note: Wrenix the Wretched in The Barrens (63.1, 36.3). Check for a follow-up.
]=]},
[2383]={id=2383,class="warrior",name="Simple Parchment",level=1,races=" orc ",prev=788,live=false,group=false,others={},links={},zone="Durotar",npc="Gornek",source=[=[format 2
names
  quest 2383 "Simple Parchment"
guide spf-class-2383
title: Class / Simple Parchment (#2383)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Simple Parchment"
  label: cq2383a
  goto "Durotar" 42.0 68.4 radius=20 optional
  accept 2383
  note: Accept from Gornek in Durotar (42.0, 68.4). Confirm the offer before accepting.

step "COMPLETE Simple Parchment"
  label: cq2383c
  complete 2383
  note: Read the Simple Parchment and speak to Frang in the Valley of Trials.  Quest item #12635.

step "TURN IN Simple Parchment"
  label: cq2383t
  goto "Durotar" 42.9 69.4 radius=20 optional
  turnin 2383
  note: Frang in Durotar (42.9, 69.4). Check for a follow-up.
]=]},
[2458]={id=2458,class="rogue",name="Deep Cover",level=20,races=" orc skyborneH troll undead ",prev=2460,live=false,group=false,others={},links={2478},zone="Orgrimmar",npc="Shenthul",source=[=[format 2
names
  quest 2458 "Deep Cover"
guide spf-class-2458
title: Class / Deep Cover (#2458)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Deep Cover"
  label: cq2458a
  goto "Orgrimmar" 43.0 53.4 radius=20 optional
  accept 2458
  note: Accept from Shenthul in Orgrimmar (43.0, 53.4). Confirm the offer before accepting.

step "COMPLETE Deep Cover"
  label: cq2458c
  complete 2458
  note: Travel to the Venture Co. Tower, north of the Sludge Fen and contact the Shattered Hand's covert operative, Taskmaster Fizzule. When the tower is in sight, use the Flare Gun to signal your arrival to Taskmaster Fizzule. Fire off TWO flares, then approach Taskmaster Fizzule and perform the Shattered /Salute. These actions must be performed in the correct order, as Fizzule will attack and terminate any person he does not recognize.  Quest item #8051.

step "TURN IN Deep Cover"
  label: cq2458t
  goto "The Barrens" 55.4 5.6 radius=20 optional
  turnin 2458
  note: Taskmaster Fizzule in The Barrens (55.4, 5.6). Check for a follow-up.
]=]},
[2460]={id=2460,class="rogue",name="The Shattered Salute",level=20,races=" orc skyborneH troll undead ",prev=0,live=false,group=false,others={},links={2458},zone="Orgrimmar",npc="Shenthul",source=[=[format 2
names
  quest 2460 "The Shattered Salute"
guide spf-class-2460
title: Class / The Shattered Salute (#2460)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Shattered Salute"
  label: cq2460a
  goto "Orgrimmar" 43.0 53.4 radius=20 optional
  accept 2460
  note: Accept from Shenthul in Orgrimmar (43.0, 53.4). Confirm the offer before accepting.

step "COMPLETE The Shattered Salute"
  label: cq2460c
  complete 2460
  note: Perform the Shattered Salute on Shenthul.

step "TURN IN The Shattered Salute"
  label: cq2460t
  goto "Orgrimmar" 43.1 53.7 radius=20 optional
  turnin 2460
  note: Shenthul in Orgrimmar (43.1, 53.7). Check for a follow-up.
]=]},
[2478]={id=2478,class="rogue",name="Mission: Possible But Not Probable",level=20,races=" orc skyborneH troll undead ",prev=2458,live=true,group=true,others={},links={2479},zone="The Barrens",npc="Taskmaster Fizzule",source=[=[format 2
names
  quest 2478 "Mission: Possible But Not Probable"
guide spf-class-2478
title: Class / Mission: Possible But Not Probable (#2478)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Mission: Possible But Not Probable"
  label: cq2478a
  goto "The Barrens" 55.4 5.6 radius=20 optional
  accept 2478
  note: Accept from Taskmaster Fizzule in The Barrens (55.4, 5.6). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Mission: Possible But Not Probable"
  label: cq2478c
  collect 8074 count=1 for=2478
  collect 8072 count=1 for=2478
  collect 8073 count=1 for=2478
  complete 2478
  note: Group, elite or instance quest. Steal Silixiz's Tower Key from Foreman Silixiz, then kill two Mutated Venture Co. Drones, two Venture Co. Patrollers, and two Venture Co. Lookouts. Assassinate Grand Foreman Gallywix and take his head, then pick the lock on Gallywix's lockbox and steal the Cache of Zanzil's Altered Mixture. Take the Cache and Gallywix's Head back to Shenthul in Orgrimmar for further instruction.

step "TURN IN Mission: Possible But Not Probable"
  label: cq2478t
  goto "Orgrimmar" 43.1 53.7 radius=20 optional
  turnin 2478
  note: Shenthul in Orgrimmar (43.1, 53.7). Check for a follow-up.
]=]},
[2479]={id=2479,class="rogue",name="Hinott's Assistance",level=20,races=" orc skyborneH troll undead ",prev=2478,live=false,group=false,others={},links={2480},zone="Orgrimmar",npc="Shenthul",source=[=[format 2
names
  quest 2479 "Hinott's Assistance"
guide spf-class-2479
title: Class / Hinott's Assistance (#2479)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hinott's Assistance"
  label: cq2479a
  goto "Orgrimmar" 43.0 53.4 radius=20 optional
  accept 2479
  note: Accept from Shenthul in Orgrimmar (43.0, 53.4). Confirm the offer before accepting.

step "COMPLETE Hinott's Assistance"
  label: cq2479c
  complete 2479
  note: Travel to Tarren Mill in Hillsbrad Foothills and deliver the Sample of Zanzil's Mixture to Serge Hinott. To get to Tarren Mill, take the Zeppelin to the Undercity and follow the road south through Silverpine and towards Hillsbrad. Follow the signs!  Quest item #8087.

step "TURN IN Hinott's Assistance"
  label: cq2479t
  goto "Hillsbrad Foothills" 61.6 19.2 radius=20 optional
  turnin 2479
  note: Serge Hinott in Hillsbrad Foothills (61.6, 19.2). Check for a follow-up.
]=]},
[2480]={id=2480,class="rogue",name="Hinott's Assistance",level=20,races=" orc skyborneH troll undead ",prev=2479,live=false,group=false,others={},links={},zone="Hillsbrad Foothills",npc="Serge Hinott",source=[=[format 2
names
  quest 2480 "Hinott's Assistance"
guide spf-class-2480
title: Class / Hinott's Assistance (#2480)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hinott's Assistance"
  label: cq2480a
  goto "Hillsbrad Foothills" 61.6 19.2 radius=20 optional
  accept 2480
  note: Accept from Serge Hinott in Hillsbrad Foothills (61.6, 19.2). Confirm the offer before accepting.

step "COMPLETE Hinott's Assistance"
  label: cq2480c
  complete 2480
  note: Wait for Serge Hinott to complete the cure.

step "TURN IN Hinott's Assistance"
  label: cq2480t
  goto "Hillsbrad Foothills" 61.6 19.2 radius=20 optional
  turnin 2480
  note: Serge Hinott in Hillsbrad Foothills (61.6, 19.2). Check for a follow-up.
]=]},
[2607]={id=2607,class="rogue",name="The Touch of Zanzil",level=20,races=" dwarf gnome human nightelf skyborneA ",prev=2359,live=false,group=false,others={},links={2608},zone="Stormwind City",npc="Master Mathias Shaw",source=[=[format 2
names
  quest 2607 "The Touch of Zanzil"
guide spf-class-2607
title: Class / The Touch of Zanzil (#2607)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Touch of Zanzil"
  label: cq2607a
  goto "Stormwind City" 78.3 70.7 radius=20 optional
  accept 2607
  note: Accept from Master Mathias Shaw in Stormwind City (78.3, 70.7). Confirm the offer before accepting.

step "COMPLETE The Touch of Zanzil"
  label: cq2607c
  complete 2607
  note: Speak with Doc Mixilpixil in the cellar of the Barracks.

step "TURN IN The Touch of Zanzil"
  label: cq2607t
  goto "Stormwind City" 80.1 69.9 radius=20 optional
  turnin 2607
  note: Doc Mixilpixil in Stormwind City (80.1, 69.9). Check for a follow-up.
]=]},
[2608]={id=2608,class="rogue",name="The Touch of Zanzil",level=20,races=" dwarf gnome human nightelf skyborneA ",prev=2607,live=false,group=false,others={},links={2609},zone="Stormwind City",npc="Doc Mixilpixil",source=[=[format 2
names
  quest 2608 "The Touch of Zanzil"
guide spf-class-2608
title: Class / The Touch of Zanzil (#2608)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Touch of Zanzil"
  label: cq2608a
  goto "Stormwind City" 80.1 69.9 radius=20 optional
  accept 2608
  note: Accept from Doc Mixilpixil in Stormwind City (80.1, 69.9). Confirm the offer before accepting.

step "COMPLETE The Touch of Zanzil"
  label: cq2608c
  goto "Stormwind City" 80.0 70.0 radius=20 optional
  complete 2608
  note: /Lay down to be examined by Doc Mixilpixil. How can he find the cure if he can't find the cause?

step "TURN IN The Touch of Zanzil"
  label: cq2608t
  goto "Stormwind City" 80.1 69.9 radius=20 optional
  turnin 2608
  note: Doc Mixilpixil in Stormwind City (80.1, 69.9). Check for a follow-up.
]=]},
[2609]={id=2609,class="rogue",name="The Touch of Zanzil",level=20,races=" dwarf gnome human nightelf skyborneA ",prev=2608,live=false,group=false,others={},links={},zone="Stormwind City",npc="Doc Mixilpixil",source=[=[format 2
names
  quest 2609 "The Touch of Zanzil"
guide spf-class-2609
title: Class / The Touch of Zanzil (#2609)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Touch of Zanzil"
  label: cq2609a
  goto "Stormwind City" 80.1 69.9 radius=20 optional
  accept 2609
  note: Accept from Doc Mixilpixil in Stormwind City (80.1, 69.9). Confirm the offer before accepting.

step "COMPLETE The Touch of Zanzil"
  label: cq2609c
  collect 3421 count=1 for=2609
  collect 3372 count=1 for=2609
  collect 4371 count=1 for=2609
  collect 8431 count=1 for=2609
  complete 2609
  note: Bring Doc Mixilpixil one bundle of Simple Wildflowers, one Leaded Vial, one Bronze Tube, and one Spool of Light Chartreuse Silk Thread. The 'itis' doesn't cure itself, young traveler.

step "TURN IN The Touch of Zanzil"
  label: cq2609t
  goto "Stormwind City" 80.1 69.9 radius=20 optional
  turnin 2609
  note: Doc Mixilpixil in Stormwind City (80.1, 69.9). Check for a follow-up.
]=]},
[2983]={id=2983,class="shaman",name="Call of Fire",level=10,races=" orc skyborneH tauren troll ",prev=0,live=false,group=false,others={1522,1523,2984},links={1524},zone="Durotar",npc="Swart",source=[=[format 2
names
  quest 2983 "Call of Fire"
guide spf-class-2983
title: Class / Call of Fire (#2983)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq2983a
  goto "Durotar" 54.4 42.6 radius=20 optional
  accept 2983
  note: Accept from Swart in Durotar (54.4, 42.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq2983c
  complete 2983
  note: Find Kranal Fiss in the Barrens.

step "TURN IN Call of Fire"
  label: cq2983t
  goto "The Barrens" 56.0 19.9 radius=20 optional
  turnin 2983
  note: Kranal Fiss in The Barrens (56.0, 19.9). Check for a follow-up.
]=]},
[2984]={id=2984,class="shaman",name="Call of Fire",level=10,races=" orc skyborneH tauren troll ",prev=0,live=false,group=false,others={1522,1523,2983},links={1524},zone="Mulgore",npc="Narm Skychaser",source=[=[format 2
names
  quest 2984 "Call of Fire"
guide spf-class-2984
title: Class / Call of Fire (#2984)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq2984a
  goto "Mulgore" 48.4 59.2 radius=20 optional
  accept 2984
  note: Accept from Narm Skychaser in Mulgore (48.4, 59.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq2984c
  complete 2984
  note: Find Kranal Fiss in the Barrens.

step "TURN IN Call of Fire"
  label: cq2984t
  goto "The Barrens" 56.0 19.9 radius=20 optional
  turnin 2984
  note: Kranal Fiss in The Barrens (56.0, 19.9). Check for a follow-up.
]=]},
[2985]={id=2985,class="shaman",name="Call of Water",level=20,races=" orc skyborneH tauren troll ",prev=0,live=false,group=false,others={1528,1529,2986},links={1530},zone="Durotar",npc="Swart",source=[=[format 2
names
  quest 2985 "Call of Water"
guide spf-class-2985
title: Class / Call of Water (#2985)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq2985a
  goto "Durotar" 54.4 42.6 radius=20 optional
  accept 2985
  note: Accept from Swart in Durotar (54.4, 42.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq2985c
  complete 2985
  note: Find Islen Waterseer in the Barrens.

step "TURN IN Call of Water"
  label: cq2985t
  goto "The Barrens" 65.8 43.8 radius=20 optional
  turnin 2985
  note: Islen Waterseer in The Barrens (65.8, 43.8). Check for a follow-up.
]=]},
[2986]={id=2986,class="shaman",name="Call of Water",level=20,races=" orc skyborneH tauren troll ",prev=0,live=false,group=false,others={1528,1529,2985},links={1530},zone="Mulgore",npc="Narm Skychaser",source=[=[format 2
names
  quest 2986 "Call of Water"
guide spf-class-2986
title: Class / Call of Water (#2986)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq2986a
  goto "Mulgore" 48.4 59.2 radius=20 optional
  accept 2986
  note: Accept from Narm Skychaser in Mulgore (48.4, 59.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq2986c
  complete 2986
  note: Find Islen Waterseer in the Barrens.

step "TURN IN Call of Water"
  label: cq2986t
  goto "The Barrens" 65.8 43.8 radius=20 optional
  turnin 2986
  note: Islen Waterseer in The Barrens (65.8, 43.8). Check for a follow-up.
]=]},
[2996]={id=2996,class="warlock",name="Seeking Strahad",level=30,races=" orc undead ",prev=0,live=false,group=false,others={3001},links={1801},zone="Orgrimmar",npc="Gan'rul Bloodeye",source=[=[format 2
names
  quest 2996 "Seeking Strahad"
guide spf-class-2996
title: Class / Seeking Strahad (#2996)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Seeking Strahad"
  label: cq2996a
  goto "Orgrimmar" 48.2 45.6 radius=20 optional
  accept 2996
  note: Accept from Gan'rul Bloodeye in Orgrimmar (48.2, 45.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Seeking Strahad"
  label: cq2996c
  complete 2996
  note: Speak to Strahad Farsan in Ratchet.

step "TURN IN Seeking Strahad"
  label: cq2996t
  goto "The Barrens" 62.6 35.5 radius=20 optional
  turnin 2996
  note: Strahad Farsan in The Barrens (62.6, 35.5). Check for a follow-up.
]=]},
[2997]={id=2997,class="paladin",name="Tome of Divinity",level=12,races=" dwarf ",prev=0,live=false,group=false,others={2999,3000},links={},zone="Dun Morogh",npc="Azar Stronghammer",source=[=[format 2
names
  quest 2997 "Tome of Divinity"
guide spf-class-2997
title: Class / Tome of Divinity (#2997)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tome of Divinity"
  label: cq2997a
  goto "Dun Morogh" 47.6 52.0 radius=20 optional
  accept 2997
  note: Accept from Azar Stronghammer in Dun Morogh (47.6, 52.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Tome of Divinity"
  label: cq2997c
  complete 2997
  note: Speak to Tiza Battleforge in Ironforge.

step "TURN IN Tome of Divinity"
  label: cq2997t
  goto "Ironforge" 27.6 12.2 radius=20 optional
  turnin 2997
  note: Tiza Battleforge in Ironforge (27.6, 12.2). Check for a follow-up.
]=]},
[2998]={id=2998,class="paladin",name="Tome of Divinity",level=12,races=" human ",prev=0,live=false,group=false,others={3681},links={},zone="Elwynn Forest",npc="Brother Wilhelm",source=[=[format 2
names
  quest 2998 "Tome of Divinity"
guide spf-class-2998
title: Class / Tome of Divinity (#2998)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tome of Divinity"
  label: cq2998a
  goto "Elwynn Forest" 41.0 66.0 radius=20 optional
  accept 2998
  note: Accept from Brother Wilhelm in Elwynn Forest (41.0, 66.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Tome of Divinity"
  label: cq2998c
  complete 2998
  note: Speak to Duthorian Rall in Stormwind.

step "TURN IN Tome of Divinity"
  label: cq2998t
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  turnin 2998
  note: Duthorian Rall in Stormwind City (50.5, 47.5). Check for a follow-up.
]=]},
[2999]={id=2999,class="paladin",name="Tome of Divinity",level=12,races=" dwarf ",prev=0,live=false,group=false,others={2997,3000},links={},zone="Ironforge",npc="Brandur Ironhammer",source=[=[format 2
names
  quest 2999 "Tome of Divinity"
guide spf-class-2999
title: Class / Tome of Divinity (#2999)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tome of Divinity"
  label: cq2999a
  goto "Ironforge" 23.4 6.2 radius=20 optional
  accept 2999
  note: Accept from Brandur Ironhammer in Ironforge (23.4, 6.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Tome of Divinity"
  label: cq2999c
  complete 2999
  note: Speak to Tiza Battleforge in Ironforge

step "TURN IN Tome of Divinity"
  label: cq2999t
  goto "Ironforge" 27.6 12.2 radius=20 optional
  turnin 2999
  note: Tiza Battleforge in Ironforge (27.6, 12.2). Check for a follow-up.
]=]},
[3000]={id=3000,class="paladin",name="Tome of Divinity",level=12,races=" dwarf ",prev=0,live=false,group=false,others={2997,2999},links={},zone="Stormwind City",npc="Lord Grayson Shadowbreaker",source=[=[format 2
names
  quest 3000 "Tome of Divinity"
guide spf-class-3000
title: Class / Tome of Divinity (#3000)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tome of Divinity"
  label: cq3000a
  goto "Stormwind City" 48.6 50.0 radius=20 optional
  accept 3000
  note: Accept from Lord Grayson Shadowbreaker in Stormwind City (48.6, 50.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Tome of Divinity"
  label: cq3000c
  complete 3000
  note: Speak to Tiza Battleforge in Ironforge.

step "TURN IN Tome of Divinity"
  label: cq3000t
  goto "Ironforge" 27.6 12.2 radius=20 optional
  turnin 3000
  note: Tiza Battleforge in Ironforge (27.6, 12.2). Check for a follow-up.
]=]},
[3001]={id=3001,class="warlock",name="Seeking Strahad",level=30,races=" orc undead ",prev=0,live=false,group=false,others={2996},links={1801},zone="Undercity",npc="Carendin Halgar",source=[=[format 2
names
  quest 3001 "Seeking Strahad"
guide spf-class-3001
title: Class / Seeking Strahad (#3001)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Seeking Strahad"
  label: cq3001a
  goto "Undercity" 85.0 25.6 radius=20 optional
  accept 3001
  note: Accept from Carendin Halgar in Undercity (85.0, 25.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Seeking Strahad"
  label: cq3001c
  complete 3001
  note: Find Strahad Farsan in Ratchet.

step "TURN IN Seeking Strahad"
  label: cq3001t
  goto "The Barrens" 62.6 35.5 radius=20 optional
  turnin 3001
  note: Strahad Farsan in The Barrens (62.6, 35.5). Check for a follow-up.
]=]},
[3065]={id=3065,class="warrior",name="Simple Tablet",level=1,races=" troll ",prev=788,live=false,group=false,others={},links={},zone="Durotar",npc="Gornek",source=[=[format 2
names
  quest 3065 "Simple Tablet"
guide spf-class-3065
title: Class / Simple Tablet (#3065)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Simple Tablet"
  label: cq3065a
  goto "Durotar" 42.0 68.4 radius=20 optional
  accept 3065
  note: Accept from Gornek in Durotar (42.0, 68.4). Confirm the offer before accepting.

step "COMPLETE Simple Tablet"
  label: cq3065c
  complete 3065
  note: Read the Simple Tablet and speak to Frang in the Valley of Trials.  Quest item #6488.

step "TURN IN Simple Tablet"
  label: cq3065t
  goto "Durotar" 42.9 69.4 radius=20 optional
  turnin 3065
  note: Frang in Durotar (42.9, 69.4). Check for a follow-up.
]=]},
[3082]={id=3082,class="hunter",name="Etched Tablet",level=1,races=" troll ",prev=788,live=false,group=false,others={},links={},zone="Durotar",npc="Gornek",source=[=[format 2
names
  quest 3082 "Etched Tablet"
guide spf-class-3082
title: Class / Etched Tablet (#3082)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Etched Tablet"
  label: cq3082a
  goto "Durotar" 42.0 68.4 radius=20 optional
  accept 3082
  note: Accept from Gornek in Durotar (42.0, 68.4). Confirm the offer before accepting.

step "COMPLETE Etched Tablet"
  label: cq3082c
  complete 3082
  note: Speak to Jen'shan in the Valley of Trials.  Quest item #9564.

step "TURN IN Etched Tablet"
  label: cq3082t
  goto "Durotar" 42.8 69.3 radius=20 optional
  turnin 3082
  note: Jen'shan in Durotar (42.8, 69.3). Check for a follow-up.
]=]},
[3083]={id=3083,class="rogue",name="Encrypted Tablet",level=1,races=" troll ",prev=788,live=false,group=false,others={},links={},zone="Durotar",npc="Gornek",source=[=[format 2
names
  quest 3083 "Encrypted Tablet"
guide spf-class-3083
title: Class / Encrypted Tablet (#3083)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Encrypted Tablet"
  label: cq3083a
  goto "Durotar" 42.0 68.4 radius=20 optional
  accept 3083
  note: Accept from Gornek in Durotar (42.0, 68.4). Confirm the offer before accepting.

step "COMPLETE Encrypted Tablet"
  label: cq3083c
  complete 3083
  note: Read the Encrypted Tablet and speak to Rwag in the Valley of Trials.  Quest item #9554.

step "TURN IN Encrypted Tablet"
  label: cq3083t
  goto "Durotar" 41.3 68.0 radius=20 optional
  turnin 3083
  note: Rwag in Durotar (41.3, 68.0). Check for a follow-up.
]=]},
[3084]={id=3084,class="shaman",name="Rune-Inscribed Tablet",level=0,races=" troll ",prev=788,live=true,group=false,others={},links={},zone="Durotar",npc="Gornek",source=[=[format 2
names
  quest 3084 "Rune-Inscribed Tablet"
guide spf-class-3084
title: Class / Rune-Inscribed Tablet (#3084)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Rune-Inscribed Tablet"
  label: cq3084a
  goto "Durotar" 42.08 68.35 radius=20 optional
  accept 3084
  note: Accept from Gornek in Durotar (42.08, 68.35). Confirm the offer before accepting.

step "COMPLETE Rune-Inscribed Tablet"
  label: cq3084c
  complete 3084
  note: Speak to Shikrik in the Valley of Trials.  Quest item #9562.

step "TURN IN Rune-Inscribed Tablet"
  label: cq3084t
  goto "Durotar" 42.4 69 radius=20 optional
  turnin 3084
  note: Shikrik in Durotar (42.4, 69). Check for a follow-up.
]=]},
[3085]={id=3085,class="priest",name="Hallowed Tablet",level=1,races=" troll ",prev=788,live=false,group=false,others={},links={},zone="Durotar",npc="Gornek",source=[=[format 2
names
  quest 3085 "Hallowed Tablet"
guide spf-class-3085
title: Class / Hallowed Tablet (#3085)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hallowed Tablet"
  label: cq3085a
  goto "Durotar" 42.0 68.4 radius=20 optional
  accept 3085
  note: Accept from Gornek in Durotar (42.0, 68.4). Confirm the offer before accepting.

step "COMPLETE Hallowed Tablet"
  label: cq3085c
  complete 3085
  note: Read the Hallowed Tablet and speak to Ken'jai outside the Den in the Valley of Trials.  Quest item #9561.

step "TURN IN Hallowed Tablet"
  label: cq3085t
  goto "Durotar" 42.4 68.8 radius=20 optional
  turnin 3085
  note: Ken'jai in Durotar (42.4, 68.8). Check for a follow-up.
]=]},
[3086]={id=3086,class="mage",name="Glyphic Tablet",level=1,races=" troll ",prev=788,live=false,group=false,others={},links={},zone="Durotar",npc="Gornek",source=[=[format 2
names
  quest 3086 "Glyphic Tablet"
guide spf-class-3086
title: Class / Glyphic Tablet (#3086)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Glyphic Tablet"
  label: cq3086a
  goto "Durotar" 42.0 68.4 radius=20 optional
  accept 3086
  note: Accept from Gornek in Durotar (42.0, 68.4). Confirm the offer before accepting.

step "COMPLETE Glyphic Tablet"
  label: cq3086c
  complete 3086
  note: Read the Glyphic Tablet and speak with Mai'ah near the entrance to the Den in the Valley of Trials.  Quest item #9575.

step "TURN IN Glyphic Tablet"
  label: cq3086t
  goto "Durotar" 42.5 69.0 radius=20 optional
  turnin 3086
  note: Mai'ah in Durotar (42.5, 69.0). Check for a follow-up.
]=]},
[3087]={id=3087,class="hunter",name="Etched Parchment",level=1,races=" orc ",prev=788,live=false,group=false,others={},links={},zone="Durotar",npc="Gornek",source=[=[format 2
names
  quest 3087 "Etched Parchment"
guide spf-class-3087
title: Class / Etched Parchment (#3087)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Etched Parchment"
  label: cq3087a
  goto "Durotar" 42.0 68.4 radius=20 optional
  accept 3087
  note: Accept from Gornek in Durotar (42.0, 68.4). Confirm the offer before accepting.

step "COMPLETE Etched Parchment"
  label: cq3087c
  complete 3087
  note: Read the Etched Parchment and speak to Jen'shan in the Valley of Trials.  Quest item #9553.

step "TURN IN Etched Parchment"
  label: cq3087t
  goto "Durotar" 42.8 69.3 radius=20 optional
  turnin 3087
  note: Jen'shan in Durotar (42.8, 69.3). Check for a follow-up.
]=]},
[3088]={id=3088,class="rogue",name="Encrypted Parchment",level=1,races=" orc ",prev=788,live=false,group=false,others={},links={},zone="Durotar",npc="Gornek",source=[=[format 2
names
  quest 3088 "Encrypted Parchment"
guide spf-class-3088
title: Class / Encrypted Parchment (#3088)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Encrypted Parchment"
  label: cq3088a
  goto "Durotar" 42.0 68.4 radius=20 optional
  accept 3088
  note: Accept from Gornek in Durotar (42.0, 68.4). Confirm the offer before accepting.

step "COMPLETE Encrypted Parchment"
  label: cq3088c
  complete 3088
  note: Read the Encrypted Parchment and speak to Rwag in the Valley of Trials.  Quest item #9560.

step "TURN IN Encrypted Parchment"
  label: cq3088t
  goto "Durotar" 41.3 68.0 radius=20 optional
  turnin 3088
  note: Rwag in Durotar (41.3, 68.0). Check for a follow-up.
]=]},
[3089]={id=3089,class="shaman",name="Rune-Inscribed Parchment",level=0,races=" orc ",prev=788,live=true,group=false,others={},links={},zone="Durotar",npc="Gornek",source=[=[format 2
names
  quest 3089 "Rune-Inscribed Parchment"
guide spf-class-3089
title: Class / Rune-Inscribed Parchment (#3089)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Rune-Inscribed Parchment"
  label: cq3089a
  goto "Durotar" 42.08 68.35 radius=20 optional
  accept 3089
  note: Accept from Gornek in Durotar (42.08, 68.35). Confirm the offer before accepting.

step "COMPLETE Rune-Inscribed Parchment"
  label: cq3089c
  complete 3089
  note: Read the Rune-Inscribed Parchment and speak to Shikrik in the Valley of Trials.  Quest item #9568.

step "TURN IN Rune-Inscribed Parchment"
  label: cq3089t
  goto "Durotar" 42.4 69 radius=20 optional
  turnin 3089
  note: Shikrik in Durotar (42.4, 69). Check for a follow-up.
]=]},
[3090]={id=3090,class="warlock",name="Tainted Parchment",level=1,races=" orc ",prev=788,live=false,group=false,others={98575},links={},zone="Durotar",npc="Gornek",source=[=[format 2
names
  quest 3090 "Tainted Parchment"
guide spf-class-3090
title: Class / Tainted Parchment (#3090)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tainted Parchment"
  label: cq3090a
  goto "Durotar" 42.0 68.4 radius=20 optional
  accept 3090
  note: Accept from Gornek in Durotar (42.0, 68.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Tainted Parchment"
  label: cq3090c
  complete 3090
  note: Read the Tainted Parchment and speak to Nartok inside the Den in the Valley of Trials.  Quest item #9579.

step "TURN IN Tainted Parchment"
  label: cq3090t
  goto "Durotar" 40.7 68.5 radius=20 optional
  turnin 3090
  note: Nartok in Durotar (40.7, 68.5). Check for a follow-up.
]=]},
[3091]={id=3091,class="warrior",name="Simple Note",level=1,races=" tauren ",prev=747,live=false,group=false,others={},links={},zone="Mulgore",npc="Grull Hawkwind",source=[=[format 2
names
  quest 3091 "Simple Note"
guide spf-class-3091
title: Class / Simple Note (#3091)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Simple Note"
  label: cq3091a
  goto "Mulgore" 44.4 77.4 radius=20 optional
  accept 3091
  note: Accept from Grull Hawkwind in Mulgore (44.4, 77.4). Confirm the offer before accepting.

step "COMPLETE Simple Note"
  label: cq3091c
  complete 3091
  note: Read the Simple Note and speak to Harutt Thunderhorn in Camp Narache.  Quest item #9547.

step "TURN IN Simple Note"
  label: cq3091t
  goto "Mulgore" 43.8 76.7 radius=20 optional
  turnin 3091
  note: Harutt Thunderhorn in Mulgore (43.8, 76.7). Check for a follow-up.
]=]},
[3092]={id=3092,class="hunter",name="Etched Note",level=1,races=" tauren ",prev=747,live=false,group=false,others={},links={},zone="Mulgore",npc="Grull Hawkwind",source=[=[format 2
names
  quest 3092 "Etched Note"
guide spf-class-3092
title: Class / Etched Note (#3092)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Etched Note"
  label: cq3092a
  goto "Mulgore" 44.9 77.1 radius=20 optional
  accept 3092
  note: Accept from Grull Hawkwind in Mulgore (44.9, 77.1). Confirm the offer before accepting.

step "COMPLETE Etched Note"
  label: cq3092c
  complete 3092
  note: Read the Etched Note and speak to Lanka Farshot in Red Cloud Mesa.  Quest item #9565.

step "TURN IN Etched Note"
  label: cq3092t
  goto "Mulgore" 44.0 76.4 radius=20 optional
  turnin 3092
  note: Lanka Farshot in Mulgore (44.0, 76.4). Check for a follow-up.
]=]},
[3093]={id=3093,class="shaman",name="Rune-Inscribed Note",level=0,races=" tauren ",prev=747,live=true,group=false,others={},links={},zone="Mulgore",npc="Grull Hawkwind",source=[=[format 2
names
  quest 3093 "Rune-Inscribed Note"
guide spf-class-3093
title: Class / Rune-Inscribed Note (#3093)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Rune-Inscribed Note"
  label: cq3093a
  goto "Mulgore" 44.5 77.5 radius=20 optional
  accept 3093
  note: Accept from Grull Hawkwind in Mulgore (44.5, 77.5). Confirm the offer before accepting.

step "COMPLETE Rune-Inscribed Note"
  label: cq3093c
  complete 3093
  note: Read the Rune-Inscribed Note and speak to Meela Dawnstrider in Camp Narache.  Quest item #9552.

step "TURN IN Rune-Inscribed Note"
  label: cq3093t
  goto "Mulgore" 44.6 76.6 radius=20 optional
  turnin 3093
  note: Meela Dawnstrider in Mulgore (44.6, 76.6). Check for a follow-up.
]=]},
[3094]={id=3094,class="druid",name="Verdant Note",level=1,races=" tauren ",prev=747,live=false,group=false,others={},links={},zone="Mulgore",npc="Grull Hawkwind",source=[=[format 2
names
  quest 3094 "Verdant Note"
guide spf-class-3094
title: Class / Verdant Note (#3094)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Verdant Note"
  label: cq3094a
  goto "Mulgore" 44.9 77.1 radius=20 optional
  accept 3094
  note: Accept from Grull Hawkwind in Mulgore (44.9, 77.1). Confirm the offer before accepting.

step "COMPLETE Verdant Note"
  label: cq3094c
  complete 3094
  note: Read the Verdant Note and speak to Gart Mistrunner in Camp Narache.  Quest item #9581.

step "TURN IN Verdant Note"
  label: cq3094t
  goto "Mulgore" 44.7 76.6 radius=20 optional
  turnin 3094
  note: Gart Mistrunner in Mulgore (44.7, 76.6). Check for a follow-up.
]=]},
[3095]={id=3095,class="warrior",name="Simple Scroll",level=1,races=" undead ",prev=364,live=false,group=false,others={},links={},zone="Tirisfal Glades",npc="Shadow Priest Sarvis",source=[=[format 2
names
  quest 3095 "Simple Scroll"
guide spf-class-3095
title: Class / Simple Scroll (#3095)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Simple Scroll"
  label: cq3095a
  goto "Tirisfal Glades" 30.8 66.2 radius=20 optional
  accept 3095
  note: Accept from Shadow Priest Sarvis in Tirisfal Glades (30.8, 66.2). Confirm the offer before accepting.

step "COMPLETE Simple Scroll"
  label: cq3095c
  complete 3095
  note: Read the Simple Scroll and speak to Dannal Stern in Deathknell.  Quest item #9546.

step "TURN IN Simple Scroll"
  label: cq3095t
  goto "Tirisfal Glades" 32.7 65.6 radius=20 optional
  turnin 3095
  note: Dannal Stern in Tirisfal Glades (32.7, 65.6). Check for a follow-up.
]=]},
[3096]={id=3096,class="rogue",name="Encrypted Scroll",level=1,races=" undead ",prev=364,live=false,group=false,others={},links={},zone="Tirisfal Glades",npc="Shadow Priest Sarvis",source=[=[format 2
names
  quest 3096 "Encrypted Scroll"
guide spf-class-3096
title: Class / Encrypted Scroll (#3096)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Encrypted Scroll"
  label: cq3096a
  goto "Tirisfal Glades" 30.8 66.2 radius=20 optional
  accept 3096
  note: Accept from Shadow Priest Sarvis in Tirisfal Glades (30.8, 66.2). Confirm the offer before accepting.

step "COMPLETE Encrypted Scroll"
  label: cq3096c
  complete 3096
  note: Read the Encrypted Scroll and speak to David Trias in Deathknell.  Quest item #9559.

step "TURN IN Encrypted Scroll"
  label: cq3096t
  goto "Tirisfal Glades" 32.5 65.7 radius=20 optional
  turnin 3096
  note: David Trias in Tirisfal Glades (32.5, 65.7). Check for a follow-up.
]=]},
[3097]={id=3097,class="priest",name="Hallowed Scroll",level=1,races=" undead ",prev=364,live=false,group=false,others={},links={},zone="Tirisfal Glades",npc="Shadow Priest Sarvis",source=[=[format 2
names
  quest 3097 "Hallowed Scroll"
guide spf-class-3097
title: Class / Hallowed Scroll (#3097)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hallowed Scroll"
  label: cq3097a
  goto "Tirisfal Glades" 30.8 66.2 radius=20 optional
  accept 3097
  note: Accept from Shadow Priest Sarvis in Tirisfal Glades (30.8, 66.2). Confirm the offer before accepting.

step "COMPLETE Hallowed Scroll"
  label: cq3097c
  complete 3097
  note: Read the Hallowed Scroll and speak to Dark Cleric Duesten in the church in Deathknell.  Quest item #9569.

step "TURN IN Hallowed Scroll"
  label: cq3097t
  goto "Tirisfal Glades" 31.1 66.0 radius=20 optional
  turnin 3097
  note: Dark Cleric Duesten in Tirisfal Glades (31.1, 66.0). Check for a follow-up.
]=]},
[3098]={id=3098,class="mage",name="Glyphic Scroll",level=1,races=" undead ",prev=364,live=false,group=false,others={},links={},zone="Tirisfal Glades",npc="Shadow Priest Sarvis",source=[=[format 2
names
  quest 3098 "Glyphic Scroll"
guide spf-class-3098
title: Class / Glyphic Scroll (#3098)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Glyphic Scroll"
  label: cq3098a
  goto "Tirisfal Glades" 30.8 66.2 radius=20 optional
  accept 3098
  note: Accept from Shadow Priest Sarvis in Tirisfal Glades (30.8, 66.2). Confirm the offer before accepting.

step "COMPLETE Glyphic Scroll"
  label: cq3098c
  complete 3098
  note: Read the Glyphic Scroll and speak to Isabella in the church in Deathknell.  Quest item #9574.

step "TURN IN Glyphic Scroll"
  label: cq3098t
  goto "Tirisfal Glades" 30.9 66.1 radius=20 optional
  turnin 3098
  note: Isabella in Tirisfal Glades (30.9, 66.1). Check for a follow-up.
]=]},
[3099]={id=3099,class="warlock",name="Tainted Scroll",level=1,races=" undead ",prev=364,live=false,group=false,others={},links={},zone="Tirisfal Glades",npc="Shadow Priest Sarvis",source=[=[format 2
names
  quest 3099 "Tainted Scroll"
guide spf-class-3099
title: Class / Tainted Scroll (#3099)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tainted Scroll"
  label: cq3099a
  goto "Tirisfal Glades" 30.8 66.2 radius=20 optional
  accept 3099
  note: Accept from Shadow Priest Sarvis in Tirisfal Glades (30.8, 66.2). Confirm the offer before accepting.

step "COMPLETE Tainted Scroll"
  label: cq3099c
  complete 3099
  note: Read the Tainted Scroll and speak to Maximillion in Deathknell.  Quest item #9578.

step "TURN IN Tainted Scroll"
  label: cq3099t
  goto "Tirisfal Glades" 30.9 66.3 radius=20 optional
  turnin 3099
  note: Maximillion in Tirisfal Glades (30.9, 66.3). Check for a follow-up.
]=]},
[3100]={id=3100,class="warrior",name="Simple Letter",level=1,races=" human ",prev=7,live=false,group=false,others={},links={},zone="Elwynn Forest",npc="Marshal McBride",source=[=[format 2
names
  quest 3100 "Simple Letter"
guide spf-class-3100
title: Class / Simple Letter (#3100)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Simple Letter"
  label: cq3100a
  goto "Elwynn Forest" 48.8 41.6 radius=20 optional
  accept 3100
  note: Accept from Marshal McBride in Elwynn Forest (48.8, 41.6). Confirm the offer before accepting.

step "COMPLETE Simple Letter"
  label: cq3100c
  goto "Elwynn Forest" 50.2 42.3 radius=20 optional
  complete 3100
  note: Read the Simple Letter and speak to Llane Beshere in Northshire Abbey.  Quest item #9542.

step "TURN IN Simple Letter"
  label: cq3100t
  goto "Elwynn Forest" 50.2 42.3 radius=20 optional
  turnin 3100
  note: Llane Beshere in Elwynn Forest (50.2, 42.3). Check for a follow-up.
]=]},
[3101]={id=3101,class="paladin",name="Consecrated Letter",level=1,races=" human ",prev=7,live=false,group=false,others={},links={},zone="Elwynn Forest",npc="Marshal McBride",source=[=[format 2
names
  quest 3101 "Consecrated Letter"
guide spf-class-3101
title: Class / Consecrated Letter (#3101)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Consecrated Letter"
  label: cq3101a
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 3101
  note: Accept from Marshal McBride in Elwynn Forest (48.9, 41.6). Confirm the offer before accepting.

step "COMPLETE Consecrated Letter"
  label: cq3101c
  complete 3101
  note: Read the Consecrated Letter and speak to Brother Sammuel in Northshire Abbey.  Quest item #9570.

step "TURN IN Consecrated Letter"
  label: cq3101t
  goto "Elwynn Forest" 50.4 42.1 radius=20 optional
  turnin 3101
  note: Brother Sammuel in Elwynn Forest (50.4, 42.1). Check for a follow-up.
]=]},
[3102]={id=3102,class="rogue",name="Encrypted Letter",level=1,races=" human ",prev=7,live=false,group=false,others={},links={},zone="Elwynn Forest",npc="Marshal McBride",source=[=[format 2
names
  quest 3102 "Encrypted Letter"
guide spf-class-3102
title: Class / Encrypted Letter (#3102)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Encrypted Letter"
  label: cq3102a
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 3102
  note: Accept from Marshal McBride in Elwynn Forest (48.9, 41.6). Confirm the offer before accepting.

step "COMPLETE Encrypted Letter"
  label: cq3102c
  complete 3102
  note: Read the Encrypted Letter and speak to Jorik Kerridan in the stable behind Northshire Abbey.  Quest item #9555.

step "TURN IN Encrypted Letter"
  label: cq3102t
  goto "Elwynn Forest" 50.3 39.9 radius=20 optional
  turnin 3102
  note: Jorik Kerridan in Elwynn Forest (50.3, 39.9). Check for a follow-up.
]=]},
[3103]={id=3103,class="priest",name="Hallowed Letter",level=1,races=" human ",prev=7,live=false,group=false,others={},links={},zone="Elwynn Forest",npc="Marshal McBride",source=[=[format 2
names
  quest 3103 "Hallowed Letter"
guide spf-class-3103
title: Class / Hallowed Letter (#3103)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hallowed Letter"
  label: cq3103a
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 3103
  note: Accept from Marshal McBride in Elwynn Forest (48.9, 41.6). Confirm the offer before accepting.

step "COMPLETE Hallowed Letter"
  label: cq3103c
  complete 3103
  note: Read the Hallowed Letter and speak to Priestess Anetta in Northshire Abbey.  Quest item #9548.

step "TURN IN Hallowed Letter"
  label: cq3103t
  goto "Elwynn Forest" 49.8 39.5 radius=20 optional
  turnin 3103
  note: Priestess Anetta in Elwynn Forest (49.8, 39.5). Check for a follow-up.
]=]},
[3104]={id=3104,class="mage",name="Glyphic Letter",level=1,races=" human ",prev=7,live=false,group=false,others={},links={},zone="Elwynn Forest",npc="Marshal McBride",source=[=[format 2
names
  quest 3104 "Glyphic Letter"
guide spf-class-3104
title: Class / Glyphic Letter (#3104)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Glyphic Letter"
  label: cq3104a
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 3104
  note: Accept from Marshal McBride in Elwynn Forest (48.9, 41.6). Confirm the offer before accepting.

step "COMPLETE Glyphic Letter"
  label: cq3104c
  complete 3104
  note: Read the Glyphic Letter and speak to Khelden Bremen inside Northshire Abbey.  Quest item #9571.

step "TURN IN Glyphic Letter"
  label: cq3104t
  goto "Elwynn Forest" 49.7 39.4 radius=20 optional
  turnin 3104
  note: Khelden Bremen in Elwynn Forest (49.7, 39.4). Check for a follow-up.
]=]},
[3105]={id=3105,class="warlock",name="Tainted Letter",level=1,races=" human ",prev=7,live=false,group=false,others={},links={},zone="Elwynn Forest",npc="Marshal McBride",source=[=[format 2
names
  quest 3105 "Tainted Letter"
guide spf-class-3105
title: Class / Tainted Letter (#3105)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tainted Letter"
  label: cq3105a
  goto "Elwynn Forest" 48.8 41.6 radius=20 optional
  accept 3105
  note: Accept from Marshal McBride in Elwynn Forest (48.8, 41.6). Confirm the offer before accepting.

step "COMPLETE Tainted Letter"
  label: cq3105c
  complete 3105
  note: Read the Tainted Letter and speak to Drusilla La Salle next to Northshire Abbey.  Quest item #9576.

step "TURN IN Tainted Letter"
  label: cq3105t
  goto "Elwynn Forest" 49.9 42.7 radius=20 optional
  turnin 3105
  note: Drusilla La Salle in Elwynn Forest (49.9, 42.7). Check for a follow-up.
]=]},
[3106]={id=3106,class="warrior",name="Simple Rune",level=1,races=" dwarf ",prev=179,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Sten Stoutarm",source=[=[format 2
names
  quest 3106 "Simple Rune"
guide spf-class-3106
title: Class / Simple Rune (#3106)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Simple Rune"
  label: cq3106a
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  accept 3106
  note: Accept from Sten Stoutarm in Dun Morogh (29.9, 71.2). Confirm the offer before accepting.

step "COMPLETE Simple Rune"
  label: cq3106c
  complete 3106
  note: Read the Simple Rune and speak to Thran Khorman in Coldridge Valley.  Quest item #9543.

step "TURN IN Simple Rune"
  label: cq3106t
  goto "Dun Morogh" 28.8 67.2 radius=20 optional
  turnin 3106
  note: Thran Khorman in Dun Morogh (28.8, 67.2). Check for a follow-up.
]=]},
[3107]={id=3107,class="paladin",name="Consecrated Rune",level=1,races=" dwarf ",prev=179,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Sten Stoutarm",source=[=[format 2
names
  quest 3107 "Consecrated Rune"
guide spf-class-3107
title: Class / Consecrated Rune (#3107)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Consecrated Rune"
  label: cq3107a
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  accept 3107
  note: Accept from Sten Stoutarm in Dun Morogh (29.9, 71.2). Confirm the offer before accepting.

step "COMPLETE Consecrated Rune"
  label: cq3107c
  complete 3107
  note: Read the Consecrated Rune and speak to Bromos Grummner in Coldridge Valley.  Quest item #9563.

step "TURN IN Consecrated Rune"
  label: cq3107t
  goto "Dun Morogh" 28.8 68.3 radius=20 optional
  turnin 3107
  note: Bromos Grummner in Dun Morogh (28.8, 68.3). Check for a follow-up.
]=]},
[3108]={id=3108,class="hunter",name="Etched Rune",level=1,races=" dwarf ",prev=179,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Sten Stoutarm",source=[=[format 2
names
  quest 3108 "Etched Rune"
guide spf-class-3108
title: Class / Etched Rune (#3108)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Etched Rune"
  label: cq3108a
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  accept 3108
  note: Accept from Sten Stoutarm in Dun Morogh (29.9, 71.2). Confirm the offer before accepting.

step "COMPLETE Etched Rune"
  label: cq3108c
  complete 3108
  note: Read the Etched Rune and speak to Thorgas Grimson in Coldridge Valley.  Quest item #9566.

step "TURN IN Etched Rune"
  label: cq3108t
  goto "Dun Morogh" 29.2 67.5 radius=20 optional
  turnin 3108
  note: Thorgas Grimson in Dun Morogh (29.2, 67.5). Check for a follow-up.
]=]},
[3109]={id=3109,class="rogue",name="Encrypted Rune",level=1,races=" dwarf ",prev=179,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Sten Stoutarm",source=[=[format 2
names
  quest 3109 "Encrypted Rune"
guide spf-class-3109
title: Class / Encrypted Rune (#3109)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Encrypted Rune"
  label: cq3109a
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  accept 3109
  note: Accept from Sten Stoutarm in Dun Morogh (29.9, 71.2). Confirm the offer before accepting.

step "COMPLETE Encrypted Rune"
  label: cq3109c
  complete 3109
  note: Read the Encrypted Rune and speak to Solm Hargrin in Coldridge Valley.  Quest item #9550.

step "TURN IN Encrypted Rune"
  label: cq3109t
  goto "Dun Morogh" 28.4 67.5 radius=20 optional
  turnin 3109
  note: Solm Hargrin in Dun Morogh (28.4, 67.5). Check for a follow-up.
]=]},
[3110]={id=3110,class="priest",name="Hallowed Rune",level=1,races=" dwarf ",prev=179,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Sten Stoutarm",source=[=[format 2
names
  quest 3110 "Hallowed Rune"
guide spf-class-3110
title: Class / Hallowed Rune (#3110)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hallowed Rune"
  label: cq3110a
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  accept 3110
  note: Accept from Sten Stoutarm in Dun Morogh (29.9, 71.2). Confirm the offer before accepting.

step "COMPLETE Hallowed Rune"
  label: cq3110c
  complete 3110
  note: Read the Hallowed Rune and speak to Branstock Khalder in Anvilmar.  Quest item #9556.

step "TURN IN Hallowed Rune"
  label: cq3110t
  goto "Dun Morogh" 28.6 66.4 radius=20 optional
  turnin 3110
  note: Branstock Khalder in Dun Morogh (28.6, 66.4). Check for a follow-up.
]=]},
[3112]={id=3112,class="warrior",name="Simple Memorandum",level=1,races=" gnome ",prev=179,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Sten Stoutarm",source=[=[format 2
names
  quest 3112 "Simple Memorandum"
guide spf-class-3112
title: Class / Simple Memorandum (#3112)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Simple Memorandum"
  label: cq3112a
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  accept 3112
  note: Accept from Sten Stoutarm in Dun Morogh (29.9, 71.2). Confirm the offer before accepting.

step "COMPLETE Simple Memorandum"
  label: cq3112c
  complete 3112
  note: Read the Simple Memorandum and speak to Thran Khorman in Coldridge Valley.  Quest item #9544.

step "TURN IN Simple Memorandum"
  label: cq3112t
  goto "Dun Morogh" 28.8 67.2 radius=20 optional
  turnin 3112
  note: Thran Khorman in Dun Morogh (28.8, 67.2). Check for a follow-up.
]=]},
[3113]={id=3113,class="rogue",name="Encrypted Memorandum",level=1,races=" gnome ",prev=179,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Sten Stoutarm",source=[=[format 2
names
  quest 3113 "Encrypted Memorandum"
guide spf-class-3113
title: Class / Encrypted Memorandum (#3113)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Encrypted Memorandum"
  label: cq3113a
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  accept 3113
  note: Accept from Sten Stoutarm in Dun Morogh (29.9, 71.2). Confirm the offer before accepting.

step "COMPLETE Encrypted Memorandum"
  label: cq3113c
  complete 3113
  note: Read the Encrypted Memorandum and speak to Solm Hargrin in Coldridge Valley.  Quest item #9558.

step "TURN IN Encrypted Memorandum"
  label: cq3113t
  goto "Dun Morogh" 28.4 67.5 radius=20 optional
  turnin 3113
  note: Solm Hargrin in Dun Morogh (28.4, 67.5). Check for a follow-up.
]=]},
[3114]={id=3114,class="mage",name="Glyphic Memorandum",level=1,races=" gnome ",prev=179,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Sten Stoutarm",source=[=[format 2
names
  quest 3114 "Glyphic Memorandum"
guide spf-class-3114
title: Class / Glyphic Memorandum (#3114)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Glyphic Memorandum"
  label: cq3114a
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  accept 3114
  note: Accept from Sten Stoutarm in Dun Morogh (29.9, 71.2). Confirm the offer before accepting.

step "COMPLETE Glyphic Memorandum"
  label: cq3114c
  complete 3114
  note: Read the Glyphic Memorandum and speak to Marryk Nurribit inside Anvilmar above Coldridge Valley.  Quest item #9573.

step "TURN IN Glyphic Memorandum"
  label: cq3114t
  goto "Dun Morogh" 28.7 66.4 radius=20 optional
  turnin 3114
  note: Marryk Nurribit in Dun Morogh (28.7, 66.4). Check for a follow-up.
]=]},
[3115]={id=3115,class="warlock",name="Tainted Memorandum",level=1,races=" gnome ",prev=179,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Sten Stoutarm",source=[=[format 2
names
  quest 3115 "Tainted Memorandum"
guide spf-class-3115
title: Class / Tainted Memorandum (#3115)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tainted Memorandum"
  label: cq3115a
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  accept 3115
  note: Accept from Sten Stoutarm in Dun Morogh (29.9, 71.2). Confirm the offer before accepting.

step "COMPLETE Tainted Memorandum"
  label: cq3115c
  complete 3115
  note: Read the Tainted Memorandum and speak to Alamar Grimm inside Anvilmar above Coldridge Valley.  Quest item #9577.

step "TURN IN Tainted Memorandum"
  label: cq3115t
  goto "Dun Morogh" 28.7 66.1 radius=20 optional
  turnin 3115
  note: Alamar Grimm in Dun Morogh (28.7, 66.1). Check for a follow-up.
]=]},
[3116]={id=3116,class="warrior",name="Simple Sigil",level=1,races=" nightelf ",prev=456,live=false,group=false,others={},links={},zone="Teldrassil",npc="Conservator Ilthalaine",source=[=[format 2
names
  quest 3116 "Simple Sigil"
guide spf-class-3116
title: Class / Simple Sigil (#3116)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Simple Sigil"
  label: cq3116a
  goto "Teldrassil" 58.6 44.2 radius=20 optional
  accept 3116
  note: Accept from Conservator Ilthalaine in Teldrassil (58.6, 44.2). Confirm the offer before accepting.

step "COMPLETE Simple Sigil"
  label: cq3116c
  complete 3116
  note: Read the Simple Sigil and speak to Alyissia in Shadowglen.  Quest item #9545.

step "TURN IN Simple Sigil"
  label: cq3116t
  goto "Teldrassil" 59.6 38.4 radius=20 optional
  turnin 3116
  note: Alyissia in Teldrassil (59.6, 38.4). Check for a follow-up.
]=]},
[3117]={id=3117,class="hunter",name="Etched Sigil",level=1,races=" nightelf ",prev=456,live=false,group=false,others={},links={},zone="Teldrassil",npc="Conservator Ilthalaine",source=[=[format 2
names
  quest 3117 "Etched Sigil"
guide spf-class-3117
title: Class / Etched Sigil (#3117)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Etched Sigil"
  label: cq3117a
  goto "Teldrassil" 58.6 44.2 radius=20 optional
  accept 3117
  note: Accept from Conservator Ilthalaine in Teldrassil (58.6, 44.2). Confirm the offer before accepting.

step "COMPLETE Etched Sigil"
  label: cq3117c
  complete 3117
  note: Read the Etched Sigil and speak to Ayanna Everstride at the top of Aldrassil in Shadowglen.  Quest item #9567.

step "TURN IN Etched Sigil"
  label: cq3117t
  goto "Teldrassil" 58.7 40.5 radius=20 optional
  turnin 3117
  note: Ayanna Everstride in Teldrassil (58.7, 40.5). Check for a follow-up.
]=]},
[3118]={id=3118,class="rogue",name="Encrypted Sigil",level=1,races=" nightelf ",prev=456,live=false,group=false,others={},links={},zone="Teldrassil",npc="Conservator Ilthalaine",source=[=[format 2
names
  quest 3118 "Encrypted Sigil"
guide spf-class-3118
title: Class / Encrypted Sigil (#3118)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Encrypted Sigil"
  label: cq3118a
  goto "Teldrassil" 58.6 44.2 radius=20 optional
  accept 3118
  note: Accept from Conservator Ilthalaine in Teldrassil (58.6, 44.2). Confirm the offer before accepting.

step "COMPLETE Encrypted Sigil"
  label: cq3118c
  complete 3118
  note: Read the Encrypted Sigil and speak to Frahun Shadewhisper in Shadowglen.  Quest item #9551.

step "TURN IN Encrypted Sigil"
  label: cq3118t
  goto "Teldrassil" 59.6 38.7 radius=20 optional
  turnin 3118
  note: Frahun Shadewhisper in Teldrassil (59.6, 38.7). Check for a follow-up.
]=]},
[3119]={id=3119,class="priest",name="Hallowed Sigil",level=1,races=" nightelf ",prev=456,live=false,group=false,others={},links={},zone="Teldrassil",npc="Conservator Ilthalaine",source=[=[format 2
names
  quest 3119 "Hallowed Sigil"
guide spf-class-3119
title: Class / Hallowed Sigil (#3119)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hallowed Sigil"
  label: cq3119a
  goto "Teldrassil" 58.6 44.2 radius=20 optional
  accept 3119
  note: Accept from Conservator Ilthalaine in Teldrassil (58.6, 44.2). Confirm the offer before accepting.

step "COMPLETE Hallowed Sigil"
  label: cq3119c
  complete 3119
  note: Read the Hallowed Sigil and speak to Shanda in Aldrassil.  Quest item #9557.

step "TURN IN Hallowed Sigil"
  label: cq3119t
  goto "Teldrassil" 59.2 40.4 radius=20 optional
  turnin 3119
  note: Shanda in Teldrassil (59.2, 40.4). Check for a follow-up.
]=]},
[3120]={id=3120,class="druid",name="Verdant Sigil",level=1,races=" nightelf ",prev=456,live=false,group=false,others={},links={},zone="Teldrassil",npc="Conservator Ilthalaine",source=[=[format 2
names
  quest 3120 "Verdant Sigil"
guide spf-class-3120
title: Class / Verdant Sigil (#3120)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Verdant Sigil"
  label: cq3120a
  goto "Teldrassil" 58.6 44.2 radius=20 optional
  accept 3120
  note: Accept from Conservator Ilthalaine in Teldrassil (58.6, 44.2). Confirm the offer before accepting.

step "COMPLETE Verdant Sigil"
  label: cq3120c
  complete 3120
  note: Read the Verdant Sigil and speak to Mardant Strongoak, in the tree Aldrassil in Shadowglen.  Quest item #9580.

step "TURN IN Verdant Sigil"
  label: cq3120t
  goto "Teldrassil" 58.6 40.3 radius=20 optional
  turnin 3120
  note: Mardant Strongoak in Teldrassil (58.6, 40.3). Check for a follow-up.
]=]},
[3631]={id=3631,class="warlock",name="Summon Felsteed",level=40,races=" orc undead ",prev=0,live=false,group=false,others={4487,4488,4489},links={4490},zone="Orgrimmar",npc="Zevrost",source=[=[format 2
names
  quest 3631 "Summon Felsteed"
guide spf-class-3631
title: Class / Summon Felsteed (#3631)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Summon Felsteed"
  label: cq3631a
  goto "Orgrimmar" 48.4 45.6 radius=20 optional
  accept 3631
  note: Accept from Zevrost in Orgrimmar (48.4, 45.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Summon Felsteed"
  label: cq3631c
  complete 3631
  note: Speak to Strahad Farsan in the Barrens.

step "TURN IN Summon Felsteed"
  label: cq3631t
  goto "The Barrens" 62.6 35.5 radius=20 optional
  turnin 3631
  note: Strahad Farsan in The Barrens (62.6, 35.5). Check for a follow-up.
]=]},
[3681]={id=3681,class="paladin",name="Tome of Divinity",level=12,races=" human ",prev=0,live=false,group=false,others={2998},links={},zone="Ironforge",npc="Brandur Ironhammer",source=[=[format 2
names
  quest 3681 "Tome of Divinity"
guide spf-class-3681
title: Class / Tome of Divinity (#3681)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tome of Divinity"
  label: cq3681a
  goto "Ironforge" 23.4 6.2 radius=20 optional
  accept 3681
  note: Accept from Brandur Ironhammer in Ironforge (23.4, 6.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Tome of Divinity"
  label: cq3681c
  complete 3681
  note: Speak with Duthorian Rall in Stormwind.

step "TURN IN Tome of Divinity"
  label: cq3681t
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  turnin 3681
  note: Duthorian Rall in Stormwind City (50.5, 47.5). Check for a follow-up.
]=]},
[4485]={id=4485,class="paladin",name="The Tome of Nobility",level=40,races=" dwarf human ",prev=0,live=false,group=false,others={4486},links={1661},zone="Stormwind City",npc="Arthur the Faithful",source=[=[format 2
names
  quest 4485 "The Tome of Nobility"
guide spf-class-4485
title: Class / The Tome of Nobility (#4485)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Nobility"
  label: cq4485a
  goto "Stormwind City" 49.6 49.9 radius=20 optional
  accept 4485
  note: Accept from Arthur the Faithful in Stormwind City (49.6, 49.9). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Tome of Nobility"
  label: cq4485c
  complete 4485
  note: Speak to Duthorian Rall in Stormwind.

step "TURN IN The Tome of Nobility"
  label: cq4485t
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  turnin 4485
  note: Duthorian Rall in Stormwind City (50.5, 47.5). Check for a follow-up.
]=]},
[4486]={id=4486,class="paladin",name="The Tome of Nobility",level=40,races=" dwarf human ",prev=0,live=false,group=false,others={4485},links={1661},zone="Ironforge",npc="Brandur Ironhammer",source=[=[format 2
names
  quest 4486 "The Tome of Nobility"
guide spf-class-4486
title: Class / The Tome of Nobility (#4486)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tome of Nobility"
  label: cq4486a
  goto "Ironforge" 23.6 6.6 radius=20 optional
  accept 4486
  note: Accept from Brandur Ironhammer in Ironforge (23.6, 6.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Tome of Nobility"
  label: cq4486c
  complete 4486
  note: Speak to Duthorian Rall in Stormwind.

step "TURN IN The Tome of Nobility"
  label: cq4486t
  goto "Stormwind City" 50.5 47.5 radius=20 optional
  turnin 4486
  note: Duthorian Rall in Stormwind City (50.5, 47.5). Check for a follow-up.
]=]},
[4487]={id=4487,class="warlock",name="Summon Felsteed",level=40,races=" gnome human ",prev=0,live=false,group=false,others={3631,4488,4489},links={4490},zone="Ironforge",npc="Briarthorn",source=[=[format 2
names
  quest 4487 "Summon Felsteed"
guide spf-class-4487
title: Class / Summon Felsteed (#4487)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Summon Felsteed"
  label: cq4487a
  goto "Ironforge" 50.2 6.0 radius=20 optional
  accept 4487
  note: Accept from Briarthorn in Ironforge (50.2, 6.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Summon Felsteed"
  label: cq4487c
  complete 4487
  note: Speak to Strahad Farsan in Ratchet.

step "TURN IN Summon Felsteed"
  label: cq4487t
  goto "The Barrens" 62.6 35.5 radius=20 optional
  turnin 4487
  note: Strahad Farsan in The Barrens (62.6, 35.5). Check for a follow-up.
]=]},
[4488]={id=4488,class="warlock",name="Summon Felsteed",level=40,races=" gnome human ",prev=0,live=false,group=false,others={3631,4487,4489},links={4490},zone="Stormwind City",npc="Demisette Cloyce",source=[=[format 2
names
  quest 4488 "Summon Felsteed"
guide spf-class-4488
title: Class / Summon Felsteed (#4488)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Summon Felsteed"
  label: cq4488a
  goto "Stormwind City" 39.6 84.6 radius=20 optional
  accept 4488
  note: Accept from Demisette Cloyce in Stormwind City (39.6, 84.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Summon Felsteed"
  label: cq4488c
  complete 4488
  note: Speak to Strahad Farsan in Ratchet.

step "TURN IN Summon Felsteed"
  label: cq4488t
  goto "The Barrens" 62.6 35.5 radius=20 optional
  turnin 4488
  note: Strahad Farsan in The Barrens (62.6, 35.5). Check for a follow-up.
]=]},
[4489]={id=4489,class="warlock",name="Summon Felsteed",level=40,races=" orc undead ",prev=0,live=false,group=false,others={3631,4487,4488},links={4490},zone="Undercity",npc="Kaal Soulreaper",source=[=[format 2
names
  quest 4489 "Summon Felsteed"
guide spf-class-4489
title: Class / Summon Felsteed (#4489)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Summon Felsteed"
  label: cq4489a
  goto "Undercity" 86.0 15.6 radius=20 optional
  accept 4489
  note: Accept from Kaal Soulreaper in Undercity (86.0, 15.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Summon Felsteed"
  label: cq4489c
  complete 4489
  note: Speak to Strahad Farsan in Ratchet.

step "TURN IN Summon Felsteed"
  label: cq4489t
  goto "The Barrens" 62.6 35.5 radius=20 optional
  turnin 4489
  note: Strahad Farsan in The Barrens (62.6, 35.5). Check for a follow-up.
]=]},
[4490]={id=4490,class="warlock",name="Summon Felsteed",level=40,races=" gnome human orc undead ",prev=0,live=false,group=false,others={},links={},zone="The Barrens",npc="Strahad Farsan",source=[=[format 2
names
  quest 4490 "Summon Felsteed"
guide spf-class-4490
title: Class / Summon Felsteed (#4490)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Summon Felsteed"
  label: cq4490a
  goto "The Barrens" 62.6 35.4 radius=20 optional
  accept 4490
  note: Accept from Strahad Farsan in The Barrens (62.6, 35.4). Confirm the offer before accepting.

step "COMPLETE Summon Felsteed"
  label: cq4490c
  complete 4490
  note: Speak to Strahad Farsan in Ratchet to learn the ability to summon a Felsteed.

step "TURN IN Summon Felsteed"
  label: cq4490t
  goto "The Barrens" 62.6 35.5 radius=20 optional
  turnin 4490
  note: Strahad Farsan in The Barrens (62.6, 35.5). Check for a follow-up.
]=]},
[4736]={id=4736,class="warlock",name="In Search of Menara Voidrender",level=31,races=" gnome human ",prev=0,live=false,group=false,others={4737,4738,4739},links={1796},zone="Ironforge",npc="Briarthorn",source=[=[format 2
names
  quest 4736 "In Search of Menara Voidrender"
guide spf-class-4736
title: Class / In Search of Menara Voidrender (#4736)
group: Optional class quests
games: forever
version: 1

step "ACCEPT In Search of Menara Voidrender"
  label: cq4736a
  goto "Ironforge" 50.2 6.0 radius=20 optional
  accept 4736
  note: Accept from Briarthorn in Ironforge (50.2, 6.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE In Search of Menara Voidrender"
  label: cq4736c
  complete 4736
  note: Speak to Menara Voidrender in the Barrens.

step "TURN IN In Search of Menara Voidrender"
  label: cq4736t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4736
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4737]={id=4737,class="warlock",name="In Search of Menara Voidrender",level=31,races=" orc undead ",prev=0,live=false,group=false,others={4736,4738,4739},links={1796},zone="Orgrimmar",npc="Zevrost",source=[=[format 2
names
  quest 4737 "In Search of Menara Voidrender"
guide spf-class-4737
title: Class / In Search of Menara Voidrender (#4737)
group: Optional class quests
games: forever
version: 1

step "ACCEPT In Search of Menara Voidrender"
  label: cq4737a
  goto "Orgrimmar" 48.4 45.6 radius=20 optional
  accept 4737
  note: Accept from Zevrost in Orgrimmar (48.4, 45.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE In Search of Menara Voidrender"
  label: cq4737c
  complete 4737
  note: Speak to Menara Voidrender in the Barrens.

step "TURN IN In Search of Menara Voidrender"
  label: cq4737t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4737
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4738]={id=4738,class="warlock",name="In Search of Menara Voidrender",level=31,races=" gnome human ",prev=0,live=false,group=false,others={4736,4737,4739},links={1796},zone="Stormwind City",npc="Demisette Cloyce",source=[=[format 2
names
  quest 4738 "In Search of Menara Voidrender"
guide spf-class-4738
title: Class / In Search of Menara Voidrender (#4738)
group: Optional class quests
games: forever
version: 1

step "ACCEPT In Search of Menara Voidrender"
  label: cq4738a
  goto "Stormwind City" 39.6 84.6 radius=20 optional
  accept 4738
  note: Accept from Demisette Cloyce in Stormwind City (39.6, 84.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE In Search of Menara Voidrender"
  label: cq4738c
  complete 4738
  note: Speak with Menara Voidrender in the Barrens.

step "TURN IN In Search of Menara Voidrender"
  label: cq4738t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4738
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4739]={id=4739,class="warlock",name="In Search of Menara Voidrender",level=31,races=" orc undead ",prev=0,live=false,group=false,others={4736,4737,4738},links={1796},zone="Undercity",npc="Kaal Soulreaper",source=[=[format 2
names
  quest 4739 "In Search of Menara Voidrender"
guide spf-class-4739
title: Class / In Search of Menara Voidrender (#4739)
group: Optional class quests
games: forever
version: 1

step "ACCEPT In Search of Menara Voidrender"
  label: cq4739a
  goto "Undercity" 86.0 15.6 radius=20 optional
  accept 4739
  note: Accept from Kaal Soulreaper in Undercity (86.0, 15.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE In Search of Menara Voidrender"
  label: cq4739c
  complete 4739
  note: Speak to Menara Voidrender in the Barrens.

step "TURN IN In Search of Menara Voidrender"
  label: cq4739t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4739
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4781]={id=4781,class="warlock",name="Components for the Enchanted Gold Bloodrobe",level=31,races=" gnome human orc undead ",prev=1796,live=false,group=false,others={},links={4782},zone="The Barrens",npc="Menara Voidrender",source=[=[format 2
names
  quest 4781 "Components for the Enchanted Gold Bloodrobe"
guide spf-class-4781
title: Class / Components for the Enchanted Gold Bloodrobe (#4781)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Components for the Enchanted Gold Bloodrobe"
  label: cq4781a
  goto "The Barrens" 62.4 35.4 radius=20 optional
  accept 4781
  note: Accept from Menara Voidrender in The Barrens (62.4, 35.4). Confirm the offer before accepting.

step "COMPLETE Components for the Enchanted Gold Bloodrobe"
  label: cq4781c
  collect 3577 count=1 for=4781
  complete 4781
  note: Bring a Gold Bar to Xizk Goodstitch in Stranglethorn Vale.

step "TURN IN Components for the Enchanted Gold Bloodrobe"
  label: cq4781t
  goto "Stranglethorn Vale" 28.7 76.9 radius=20 optional
  turnin 4781
  note: Xizk Goodstitch in Stranglethorn Vale (28.7, 76.9). Check for a follow-up.
]=]},
[4782]={id=4782,class="warlock",name="Components for the Enchanted Gold Bloodrobe",level=31,races=" gnome human orc undead ",prev=4781,live=false,group=false,others={},links={4783},zone="Stranglethorn Vale",npc="Xizk Goodstitch",source=[=[format 2
names
  quest 4782 "Components for the Enchanted Gold Bloodrobe"
guide spf-class-4782
title: Class / Components for the Enchanted Gold Bloodrobe (#4782)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Components for the Enchanted Gold Bloodrobe"
  label: cq4782a
  goto "Stranglethorn Vale" 28.6 76.8 radius=20 optional
  accept 4782
  note: Accept from Xizk Goodstitch in Stranglethorn Vale (28.6, 76.8). Confirm the offer before accepting.

step "COMPLETE Components for the Enchanted Gold Bloodrobe"
  label: cq4782c
  complete 4782
  note: Return to Menara Voidrender in the Barrens.

step "TURN IN Components for the Enchanted Gold Bloodrobe"
  label: cq4782t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4782
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4783]={id=4783,class="warlock",name="Components for the Enchanted Gold Bloodrobe",level=31,races=" gnome human orc undead ",prev=4782,live=false,group=false,others={},links={4784},zone="The Barrens",npc="Menara Voidrender",source=[=[format 2
names
  quest 4783 "Components for the Enchanted Gold Bloodrobe"
guide spf-class-4783
title: Class / Components for the Enchanted Gold Bloodrobe (#4783)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Components for the Enchanted Gold Bloodrobe"
  label: cq4783a
  goto "The Barrens" 62.4 35.4 radius=20 optional
  accept 4783
  note: Accept from Menara Voidrender in The Barrens (62.4, 35.4). Confirm the offer before accepting.

step "COMPLETE Components for the Enchanted Gold Bloodrobe"
  label: cq4783c
  collect 6989 count=10 for=4783
  collect 6990 count=1 for=4783
  complete 4783
  note: Bring 10 Vials of Hatefury Blood and 1 Lesser Infernal Stone to Menara Voidrender in the Barrens.

step "TURN IN Components for the Enchanted Gold Bloodrobe"
  label: cq4783t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4783
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4784]={id=4784,class="warlock",name="Components for the Enchanted Gold Bloodrobe",level=31,races=" gnome human orc undead ",prev=4783,live=false,group=false,others={},links={4786},zone="The Barrens",npc="Menara Voidrender",source=[=[format 2
names
  quest 4784 "Components for the Enchanted Gold Bloodrobe"
guide spf-class-4784
title: Class / Components for the Enchanted Gold Bloodrobe (#4784)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Components for the Enchanted Gold Bloodrobe"
  label: cq4784a
  goto "The Barrens" 62.4 35.4 radius=20 optional
  accept 4784
  note: Accept from Menara Voidrender in The Barrens (62.4, 35.4). Confirm the offer before accepting.

step "COMPLETE Components for the Enchanted Gold Bloodrobe"
  label: cq4784c
  collect 12293 count=1 for=4784
  collect 6991 count=2 for=4784
  collect 6265 count=1 for=4784
  complete 4784
  note: Bring some Fine Gold Thread, 2 Smoldering Coals, and a Soul Shard to Menara Voidrender in the Barrens.

step "TURN IN Components for the Enchanted Gold Bloodrobe"
  label: cq4784t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4784
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4785]={id=4785,class="warlock",name="Fine Gold Thread",level=31,races=" gnome human orc undead ",prev=-4784,live=true,group=false,others={},links={},zone="Stranglethorn Vale",npc="Xizk Goodstitch",source=[=[format 2
names
  quest 4785 "Fine Gold Thread"
guide spf-class-4785
title: Class / Fine Gold Thread (#4785)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Fine Gold Thread"
  label: cq4785a
  goto "Stranglethorn Vale" 28.6 76.8 radius=20 optional
  accept 4785
  note: Accept from Xizk Goodstitch in Stranglethorn Vale (28.6, 76.8). Confirm the offer before accepting.

step "COMPLETE Fine Gold Thread"
  label: cq4785c
  complete 4785
  note: Check the live quest text for instructions.

step "TURN IN Fine Gold Thread"
  label: cq4785t
  goto "Stranglethorn Vale" 28.7 76.9 radius=20 optional
  turnin 4785
  note: Xizk Goodstitch in Stranglethorn Vale (28.7, 76.9). Check for a follow-up.
]=]},
[4786]={id=4786,class="warlock",name="The Completed Robe",level=31,races=" gnome human orc undead ",prev=4784,live=false,group=false,others={},links={},zone="The Barrens",npc="Menara Voidrender",source=[=[format 2
names
  quest 4786 "The Completed Robe"
guide spf-class-4786
title: Class / The Completed Robe (#4786)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Completed Robe"
  label: cq4786a
  goto "The Barrens" 62.4 35.4 radius=20 optional
  accept 4786
  note: Accept from Menara Voidrender in The Barrens (62.4, 35.4). Confirm the offer before accepting.

step "COMPLETE The Completed Robe"
  label: cq4786c
  complete 4786
  note: Wait for Menara Voidrender to complete your robe and then speak to her again.

step "TURN IN The Completed Robe"
  label: cq4786t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4786
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4961]={id=4961,class="warlock",name="Cleansing of the Orb of Orahil",level=35,races=" gnome human orc undead ",prev=1799,live=true,group=true,others={},links={4976},zone="Dustwallow Marsh",npc="Tabetha",source=[=[format 2
names
  quest 4961 "Cleansing of the Orb of Orahil"
guide spf-class-4961
title: Class / Cleansing of the Orb of Orahil (#4961)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Cleansing of the Orb of Orahil"
  label: cq4961a
  goto "Dustwallow Marsh" 46.0 57.0 radius=20 optional
  accept 4961
  note: Accept from Tabetha in Dustwallow Marsh (46.0, 57.0). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Cleansing of the Orb of Orahil"
  label: cq4961c
  complete 4961
  note: Group, elite or instance quest. Kill the Demon of the Orb, then speak with Tabetha.

step "TURN IN Cleansing of the Orb of Orahil"
  label: cq4961t
  goto "Dustwallow Marsh" 46.1 57.1 radius=20 optional
  turnin 4961
  note: Tabetha in Dustwallow Marsh (46.1, 57.1). Check for a follow-up.
]=]},
[4962]={id=4962,class="warlock",name="Shard of a Felhound",level=35,races=" gnome human orc undead ",prev=-1799,live=true,group=false,others={4963},links={4964},zone="The Barrens",npc="Acolyte Wytula",source=[=[format 2
names
  quest 4962 "Shard of a Felhound"
guide spf-class-4962
title: Class / Shard of a Felhound (#4962)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Shard of a Felhound"
  label: cq4962a
  goto "The Barrens" 62.5 35.5 radius=20 optional
  accept 4962
  note: Accept from Acolyte Wytula in The Barrens (62.5, 35.5). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Shard of a Felhound"
  label: cq4962c
  collect 12648 count=1 for=4962
  complete 4962
  note: Take the Felhas Ruby and use it on one of the Felhounds found in Desolace. After successful, bring the Felhas Ruby and the Imprisoned Felhound Spirit back to Menara Voidrender in the Barrens.  Quest item #12647.

step "TURN IN Shard of a Felhound"
  label: cq4962t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4962
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4963]={id=4963,class="warlock",name="Shard of an Infernal",level=35,races=" gnome human orc undead ",prev=-1799,live=true,group=false,others={4962},links={4975},zone="The Barrens",npc="Acolyte Magaz",source=[=[format 2
names
  quest 4963 "Shard of an Infernal"
guide spf-class-4963
title: Class / Shard of an Infernal (#4963)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Shard of an Infernal"
  label: cq4963a
  goto "The Barrens" 62.6 35.2 radius=20 optional
  accept 4963
  note: Accept from Acolyte Magaz in The Barrens (62.6, 35.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Shard of an Infernal"
  label: cq4963c
  collect 12649 count=1 for=4963
  complete 4963
  note: Take the Infus Emerald and use it on one of the Infernals found in Desolace. After successful, bring the Infus Emerald and the Imprisoned Infernal Spirit back to Menara Voidrender in the Barrens.  Quest item #12646.

step "TURN IN Shard of an Infernal"
  label: cq4963t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4963
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4964]={id=4964,class="warlock",name="The Completed Orb of Dar'Orahil",level=35,races=" gnome human orc undead ",prev=4962,live=true,group=false,others={},links={},zone="The Barrens",npc="Menara Voidrender",source=[=[format 2
names
  quest 4964 "The Completed Orb of Dar'Orahil"
guide spf-class-4964
title: Class / The Completed Orb of Dar'Orahil (#4964)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Completed Orb of Dar'Orahil"
  label: cq4964a
  goto "The Barrens" 62.4 35.4 radius=20 optional
  accept 4964
  note: Accept from Menara Voidrender in The Barrens (62.4, 35.4). Confirm the offer before accepting.

step "COMPLETE The Completed Orb of Dar'Orahil"
  label: cq4964c
  complete 4964
  note: Wait for Menara Voidrender to complete the Orb of Dar'Orahil and then speak to her again.

step "TURN IN The Completed Orb of Dar'Orahil"
  label: cq4964t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4964
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4965]={id=4965,class="warlock",name="Knowledge of the Orb of Orahil",level=35,races=" gnome human ",prev=0,live=false,group=false,others={4967,4968,4969},links={1799},zone="Ironforge",npc="Briarthorn",source=[=[format 2
names
  quest 4965 "Knowledge of the Orb of Orahil"
guide spf-class-4965
title: Class / Knowledge of the Orb of Orahil (#4965)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Knowledge of the Orb of Orahil"
  label: cq4965a
  goto "Ironforge" 50.2 6.0 radius=20 optional
  accept 4965
  note: Accept from Briarthorn in Ironforge (50.2, 6.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Knowledge of the Orb of Orahil"
  label: cq4965c
  complete 4965
  note: Speak to Menara Voidrender in the Barrens.

step "TURN IN Knowledge of the Orb of Orahil"
  label: cq4965t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4965
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4967]={id=4967,class="warlock",name="Knowledge of the Orb of Orahil",level=35,races=" orc undead ",prev=0,live=false,group=false,others={4965,4968,4969},links={1799},zone="Orgrimmar",npc="Zevrost",source=[=[format 2
names
  quest 4967 "Knowledge of the Orb of Orahil"
guide spf-class-4967
title: Class / Knowledge of the Orb of Orahil (#4967)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Knowledge of the Orb of Orahil"
  label: cq4967a
  goto "Orgrimmar" 48.4 45.6 radius=20 optional
  accept 4967
  note: Accept from Zevrost in Orgrimmar (48.4, 45.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Knowledge of the Orb of Orahil"
  label: cq4967c
  complete 4967
  note: Speak to Menara Voidrender in the Barrens.

step "TURN IN Knowledge of the Orb of Orahil"
  label: cq4967t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4967
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4968]={id=4968,class="warlock",name="Knowledge of the Orb of Orahil",level=35,races=" gnome human ",prev=0,live=false,group=false,others={4965,4967,4969},links={1799},zone="Stormwind City",npc="Demisette Cloyce",source=[=[format 2
names
  quest 4968 "Knowledge of the Orb of Orahil"
guide spf-class-4968
title: Class / Knowledge of the Orb of Orahil (#4968)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Knowledge of the Orb of Orahil"
  label: cq4968a
  goto "Stormwind City" 39.6 84.6 radius=20 optional
  accept 4968
  note: Accept from Demisette Cloyce in Stormwind City (39.6, 84.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Knowledge of the Orb of Orahil"
  label: cq4968c
  complete 4968
  note: Speak to Menara Voidrender in the Barrens.

step "TURN IN Knowledge of the Orb of Orahil"
  label: cq4968t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4968
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4969]={id=4969,class="warlock",name="Knowledge of the Orb of Orahil",level=35,races=" orc undead ",prev=0,live=false,group=false,others={4965,4967,4968},links={1799},zone="Undercity",npc="Kaal Soulreaper",source=[=[format 2
names
  quest 4969 "Knowledge of the Orb of Orahil"
guide spf-class-4969
title: Class / Knowledge of the Orb of Orahil (#4969)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Knowledge of the Orb of Orahil"
  label: cq4969a
  goto "Undercity" 86.0 15.6 radius=20 optional
  accept 4969
  note: Accept from Kaal Soulreaper in Undercity (86.0, 15.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Knowledge of the Orb of Orahil"
  label: cq4969c
  complete 4969
  note: Speak to Menara Voidrender in the Barrens.

step "TURN IN Knowledge of the Orb of Orahil"
  label: cq4969t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4969
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4975]={id=4975,class="warlock",name="The Completed Orb of Noh'Orahil",level=35,races=" gnome human orc undead ",prev=4963,live=true,group=false,others={},links={},zone="The Barrens",npc="Menara Voidrender",source=[=[format 2
names
  quest 4975 "The Completed Orb of Noh'Orahil"
guide spf-class-4975
title: Class / The Completed Orb of Noh'Orahil (#4975)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Completed Orb of Noh'Orahil"
  label: cq4975a
  goto "The Barrens" 62.4 35.4 radius=20 optional
  accept 4975
  note: Accept from Menara Voidrender in The Barrens (62.4, 35.4). Confirm the offer before accepting.

step "COMPLETE The Completed Orb of Noh'Orahil"
  label: cq4975c
  complete 4975
  note: Wait for Menara Voidrender to complete the Orb of Noh'Orahil and then speak to her again.

step "TURN IN The Completed Orb of Noh'Orahil"
  label: cq4975t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4975
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[4976]={id=4976,class="warlock",name="Returning the Cleansed Orb",level=35,races=" gnome human orc undead ",prev=4961,live=false,group=false,others={},links={},zone="Dustwallow Marsh",npc="Tabetha",source=[=[format 2
names
  quest 4976 "Returning the Cleansed Orb"
guide spf-class-4976
title: Class / Returning the Cleansed Orb (#4976)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Returning the Cleansed Orb"
  label: cq4976a
  goto "Dustwallow Marsh" 46.0 57.0 radius=20 optional
  accept 4976
  note: Accept from Tabetha in Dustwallow Marsh (46.0, 57.0). Confirm the offer before accepting.

step "COMPLETE Returning the Cleansed Orb"
  label: cq4976c
  complete 4976
  note: Return the Cleansed Infernal Orb to Menara Voidrender in the Barrens.  Quest item #12642.

step "TURN IN Returning the Cleansed Orb"
  label: cq4976t
  goto "The Barrens" 62.5 35.5 radius=20 optional
  turnin 4976
  note: Menara Voidrender in The Barrens (62.5, 35.5). Check for a follow-up.
]=]},
[5061]={id=5061,class="druid",name="Aquatic Form",level=16,races=" nightelf ",prev=272,live=false,group=false,others={},links={},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 5061 "Aquatic Form"
guide spf-class-5061
title: Class / Aquatic Form (#5061)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Aquatic Form"
  label: cq5061a
  goto "Moonglade" 56.2 30.4 radius=20 optional
  accept 5061
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.4). Confirm the offer before accepting.

step "COMPLETE Aquatic Form"
  label: cq5061c
  complete 5061
  note: Return to Darnassus and show Mathrengyl Bearwalker the Pendant of the Sea Lion.  Quest item #15885.

step "TURN IN Aquatic Form"
  label: cq5061t
  goto "Darnassus" 35.4 8.4 radius=20 optional
  turnin 5061
  note: Mathrengyl Bearwalker in Darnassus (35.4, 8.4). Check for a follow-up.
]=]},
[5621]={id=5621,class="priest",name="Garments of the Moon",level=5,races=" nightelf ",prev=0,live=false,group=false,others={},links={},zone="Teldrassil",npc="Laurna Morninglight",source=[=[format 2
names
  quest 5621 "Garments of the Moon"
guide spf-class-5621
title: Class / Garments of the Moon (#5621)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Garments of the Moon"
  label: cq5621a
  goto "Teldrassil" 55.6 56.8 radius=20 optional
  accept 5621
  note: Accept from Laurna Morninglight in Teldrassil (55.6, 56.8). Confirm the offer before accepting.

step "COMPLETE Garments of the Moon"
  label: cq5621c
  complete 5621
  note: Find Sentinel Shaya and heal her wounds using Lesser Heal (Rank 2). Afterwards, grant her Power Word: Fortitude and then return to Laurna Morninglight in Dolanaar. Heal and fortify Sentinel Shaya x1.

step "TURN IN Garments of the Moon"
  label: cq5621t
  goto "Teldrassil" 55.6 56.8 radius=20 optional
  turnin 5621
  note: Laurna Morninglight in Teldrassil (55.6, 56.8). Check for a follow-up.
]=]},
[5622]={id=5622,class="priest",name="In Favor of Elune",level=5,races=" nightelf ",prev=0,live=false,group=false,others={},links={5621},zone="Teldrassil",npc="Shanda",source=[=[format 2
names
  quest 5622 "In Favor of Elune"
guide spf-class-5622
title: Class / In Favor of Elune (#5622)
group: Optional class quests
games: forever
version: 1

step "ACCEPT In Favor of Elune"
  label: cq5622a
  goto "Teldrassil" 59.2 40.4 radius=20 optional
  accept 5622
  note: Accept from Shanda in Teldrassil (59.2, 40.4). Confirm the offer before accepting.

step "COMPLETE In Favor of Elune"
  label: cq5622c
  complete 5622
  note: Speak to Laurna Morninglight in Teldrassil.

step "TURN IN In Favor of Elune"
  label: cq5622t
  goto "Teldrassil" 55.6 56.8 radius=20 optional
  turnin 5622
  note: Laurna Morninglight in Teldrassil (55.6, 56.8). Check for a follow-up.
]=]},
[5623]={id=5623,class="priest",name="In Favor of the Light",level=5,races=" human ",prev=0,live=false,group=false,others={},links={5624},zone="Elwynn Forest",npc="Priestess Anetta",source=[=[format 2
names
  quest 5623 "In Favor of the Light"
guide spf-class-5623
title: Class / In Favor of the Light (#5623)
group: Optional class quests
games: forever
version: 1

step "ACCEPT In Favor of the Light"
  label: cq5623a
  goto "Elwynn Forest" 49.8 39.6 radius=20 optional
  accept 5623
  note: Accept from Priestess Anetta in Elwynn Forest (49.8, 39.6). Confirm the offer before accepting.

step "COMPLETE In Favor of the Light"
  label: cq5623c
  complete 5623
  note: Speak to Priestess Josetta in Elwynn Forest.

step "TURN IN In Favor of the Light"
  label: cq5623t
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  turnin 5623
  note: Priestess Josetta in Elwynn Forest (43.3, 65.7). Check for a follow-up.
]=]},
[5624]={id=5624,class="priest",name="Garments of the Light",level=5,races=" human ",prev=0,live=false,group=false,others={},links={},zone="Elwynn Forest",npc="Priestess Josetta",source=[=[format 2
names
  quest 5624 "Garments of the Light"
guide spf-class-5624
title: Class / Garments of the Light (#5624)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Garments of the Light"
  label: cq5624a
  goto "Elwynn Forest" 43.4 65.6 radius=20 optional
  accept 5624
  note: Accept from Priestess Josetta in Elwynn Forest (43.4, 65.6). Confirm the offer before accepting.

step "COMPLETE Garments of the Light"
  label: cq5624c
  complete 5624
  note: Find Guard Roberts and heal his wounds using Lesser Heal (Rank 2). Afterwards, grant him Power Word: Fortitude and then return to Priestess Josetta in Goldshire. Heal and fortify Guard Roberts x1.

step "TURN IN Garments of the Light"
  label: cq5624t
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  turnin 5624
  note: Priestess Josetta in Elwynn Forest (43.3, 65.7). Check for a follow-up.
]=]},
[5625]={id=5625,class="priest",name="Garments of the Light",level=5,races=" dwarf ",prev=5626,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Maxan Anvol",source=[=[format 2
names
  quest 5625 "Garments of the Light"
guide spf-class-5625
title: Class / Garments of the Light (#5625)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Garments of the Light"
  label: cq5625a
  goto "Dun Morogh" 47.2 52.2 radius=20 optional
  accept 5625
  note: Accept from Maxan Anvol in Dun Morogh (47.2, 52.2). Confirm the offer before accepting.

step "COMPLETE Garments of the Light"
  label: cq5625c
  goto "Dun Morogh" 45.8 54.5 radius=20 optional
  complete 5625
  note: Find Mountaineer Dolf and heal his wounds using Lesser Heal (Rank 2). Afterwards, grant him Power Word: Fortitude and then return to Maxan Anvol in Kharanos. Heal and fortify Mountaineer Dolf x1.

step "TURN IN Garments of the Light"
  label: cq5625t
  goto "Dun Morogh" 47.3 52.2 radius=20 optional
  turnin 5625
  note: Maxan Anvol in Dun Morogh (47.3, 52.2). Check for a follow-up.
]=]},
[5626]={id=5626,class="priest",name="In Favor of the Light",level=5,races=" dwarf ",prev=0,live=false,group=false,others={},links={5625},zone="Dun Morogh",npc="Branstock Khalder",source=[=[format 2
names
  quest 5626 "In Favor of the Light"
guide spf-class-5626
title: Class / In Favor of the Light (#5626)
group: Optional class quests
games: forever
version: 1

step "ACCEPT In Favor of the Light"
  label: cq5626a
  goto "Dun Morogh" 28.6 66.4 radius=20 optional
  accept 5626
  note: Accept from Branstock Khalder in Dun Morogh (28.6, 66.4). Confirm the offer before accepting.

step "COMPLETE In Favor of the Light"
  label: cq5626c
  complete 5626
  note: Speak to Maxan Anvol in Dun Morogh.

step "TURN IN In Favor of the Light"
  label: cq5626t
  goto "Dun Morogh" 47.3 52.2 radius=20 optional
  turnin 5626
  note: Maxan Anvol in Dun Morogh (47.3, 52.2). Check for a follow-up.
]=]},
[5627]={id=5627,class="priest",name="Stars of Elune",level=10,races=" nightelf ",prev=0,live=false,group=false,others={5628,5629,5630,5631,5632,5633},links={},zone="Darnassus",npc="Priestess Alathea",source=[=[format 2
names
  quest 5627 "Stars of Elune"
guide spf-class-5627
title: Class / Stars of Elune (#5627)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Stars of Elune"
  label: cq5627a
  goto "Darnassus" 39.2 81.0 radius=20 optional
  accept 5627
  note: Accept from Priestess Alathea in Darnassus (39.2, 81.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Stars of Elune"
  label: cq5627c
  complete 5627
  note: Check the live quest text for instructions.

step "TURN IN Stars of Elune"
  label: cq5627t
  goto "Darnassus" 39.5 81.2 radius=20 optional
  turnin 5627
  note: Priestess Alathea in Darnassus (39.5, 81.2). Check for a follow-up.
]=]},
[5628]={id=5628,class="priest",name="Returning Home",level=10,races=" nightelf ",prev=0,live=false,group=false,others={5627,5629,5630,5631,5632,5633},links={},zone="Elwynn Forest",npc="Priestess Josetta",source=[=[format 2
names
  quest 5628 "Returning Home"
guide spf-class-5628
title: Class / Returning Home (#5628)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Returning Home"
  label: cq5628a
  goto "Elwynn Forest" 43.4 65.6 radius=20 optional
  accept 5628
  note: Accept from Priestess Josetta in Elwynn Forest (43.4, 65.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Returning Home"
  label: cq5628c
  complete 5628
  note: Speak to Priestess Alathea in Darnassus.

step "TURN IN Returning Home"
  label: cq5628t
  goto "Darnassus" 39.5 81.2 radius=20 optional
  turnin 5628
  note: Priestess Alathea in Darnassus (39.5, 81.2). Check for a follow-up.
]=]},
[5629]={id=5629,class="priest",name="Returning Home",level=10,races=" nightelf ",prev=0,live=false,group=false,others={5627,5628,5630,5631,5632,5633},links={},zone="Teldrassil",npc="Laurna Morninglight",source=[=[format 2
names
  quest 5629 "Returning Home"
guide spf-class-5629
title: Class / Returning Home (#5629)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Returning Home"
  label: cq5629a
  goto "Teldrassil" 55.6 56.8 radius=20 optional
  accept 5629
  note: Accept from Laurna Morninglight in Teldrassil (55.6, 56.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Returning Home"
  label: cq5629c
  complete 5629
  note: Speak to Priestess Alathea in Darnassus.

step "TURN IN Returning Home"
  label: cq5629t
  goto "Darnassus" 39.5 81.2 radius=20 optional
  turnin 5629
  note: Priestess Alathea in Darnassus (39.5, 81.2). Check for a follow-up.
]=]},
[5630]={id=5630,class="priest",name="Returning Home",level=10,races=" nightelf ",prev=0,live=false,group=false,others={5627,5628,5629,5631,5632,5633},links={},zone="Dun Morogh",npc="Maxan Anvol",source=[=[format 2
names
  quest 5630 "Returning Home"
guide spf-class-5630
title: Class / Returning Home (#5630)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Returning Home"
  label: cq5630a
  goto "Dun Morogh" 47.2 52.2 radius=20 optional
  accept 5630
  note: Accept from Maxan Anvol in Dun Morogh (47.2, 52.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Returning Home"
  label: cq5630c
  complete 5630
  note: Speak to Priestess Alathea in Darnassus.

step "TURN IN Returning Home"
  label: cq5630t
  goto "Darnassus" 39.5 81.2 radius=20 optional
  turnin 5630
  note: Priestess Alathea in Darnassus (39.5, 81.2). Check for a follow-up.
]=]},
[5631]={id=5631,class="priest",name="Returning Home",level=10,races=" nightelf ",prev=0,live=false,group=false,others={5627,5628,5629,5630,5632,5633},links={},zone="Stormwind City",npc="Brother Joshua",source=[=[format 2
names
  quest 5631 "Returning Home"
guide spf-class-5631
title: Class / Returning Home (#5631)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Returning Home"
  label: cq5631a
  goto "Stormwind City" 38.6 26.8 radius=20 optional
  accept 5631
  note: Accept from Brother Joshua in Stormwind City (38.6, 26.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Returning Home"
  label: cq5631c
  complete 5631
  note: Speak to Priestess Alathea in Darnassus.

step "TURN IN Returning Home"
  label: cq5631t
  goto "Darnassus" 39.5 81.2 radius=20 optional
  turnin 5631
  note: Priestess Alathea in Darnassus (39.5, 81.2). Check for a follow-up.
]=]},
[5632]={id=5632,class="priest",name="Returning Home",level=10,races=" nightelf ",prev=0,live=false,group=false,others={5627,5628,5629,5630,5631,5633},links={},zone="Stormwind City",npc="Nara Meideros",source=[=[format 2
names
  quest 5632 "Returning Home"
guide spf-class-5632
title: Class / Returning Home (#5632)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Returning Home"
  label: cq5632a
  goto "Stormwind City" 20.8 50.2 radius=20 optional
  accept 5632
  note: Accept from Nara Meideros in Stormwind City (20.8, 50.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Returning Home"
  label: cq5632c
  complete 5632
  note: Speak to Priestess Alathea in Darnassus.

step "TURN IN Returning Home"
  label: cq5632t
  goto "Darnassus" 39.5 81.2 radius=20 optional
  turnin 5632
  note: Priestess Alathea in Darnassus (39.5, 81.2). Check for a follow-up.
]=]},
[5633]={id=5633,class="priest",name="Returning Home",level=10,races=" nightelf ",prev=0,live=false,group=false,others={5627,5628,5629,5630,5631,5632},links={},zone="Ironforge",npc="Braenna Flintcrag",source=[=[format 2
names
  quest 5633 "Returning Home"
guide spf-class-5633
title: Class / Returning Home (#5633)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Returning Home"
  label: cq5633a
  goto "Ironforge" 24.6 9.2 radius=20 optional
  accept 5633
  note: Accept from Braenna Flintcrag in Ironforge (24.6, 9.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Returning Home"
  label: cq5633c
  complete 5633
  note: Speak to Priestess Alathea in Darnassus.

step "TURN IN Returning Home"
  label: cq5633t
  goto "Darnassus" 39.5 81.2 radius=20 optional
  turnin 5633
  note: Priestess Alathea in Darnassus (39.5, 81.2). Check for a follow-up.
]=]},
[5634]={id=5634,class="priest",name="Desperate Prayer",level=10,races=" dwarf human ",prev=0,live=false,group=false,others={5635,5636,5637,5638,5639,5640},links={},zone="Stormwind City",npc="High Priestess Laurena",source=[=[format 2
names
  quest 5634 "Desperate Prayer"
guide spf-class-5634
title: Class / Desperate Prayer (#5634)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Desperate Prayer"
  label: cq5634a
  goto "Stormwind City" 38.8 26.6 radius=20 optional
  accept 5634
  note: Accept from High Priestess Laurena in Stormwind City (38.8, 26.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Desperate Prayer"
  label: cq5634c
  complete 5634
  note: Speak to High Priest Rohan in Ironforge.

step "TURN IN Desperate Prayer"
  label: cq5634t
  goto "Stormwind City" 49.5 44.6 radius=20 optional
  turnin 5634
  note: High Priestess Laurena in Stormwind City (49.5, 44.6). Check for a follow-up.
]=]},
[5635]={id=5635,class="priest",name="Desperate Prayer",level=10,races=" dwarf human ",prev=0,live=false,group=false,others={5634,5636,5637,5638,5639,5640},links={},zone="Elwynn Forest",npc="Priestess Josetta",source=[=[format 2
names
  quest 5635 "Desperate Prayer"
guide spf-class-5635
title: Class / Desperate Prayer (#5635)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Desperate Prayer"
  label: cq5635a
  goto "Elwynn Forest" 43.4 65.6 radius=20 optional
  accept 5635
  note: Accept from Priestess Josetta in Elwynn Forest (43.4, 65.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Desperate Prayer"
  label: cq5635c
  complete 5635
  note: Speak to High Priest Rohan in Ironforge.

step "TURN IN Desperate Prayer"
  label: cq5635t
  goto "Stormwind City" 49.5 44.6 radius=20 optional
  turnin 5635
  note: High Priestess Laurena in Stormwind City (49.5, 44.6). Check for a follow-up.
]=]},
[5636]={id=5636,class="priest",name="Desperate Prayer",level=10,races=" dwarf human ",prev=0,live=false,group=false,others={5634,5635,5637,5638,5639,5640},links={},zone="Teldrassil",npc="Laurna Morninglight",source=[=[format 2
names
  quest 5636 "Desperate Prayer"
guide spf-class-5636
title: Class / Desperate Prayer (#5636)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Desperate Prayer"
  label: cq5636a
  goto "Teldrassil" 55.6 56.8 radius=20 optional
  accept 5636
  note: Accept from Laurna Morninglight in Teldrassil (55.6, 56.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Desperate Prayer"
  label: cq5636c
  complete 5636
  note: Speak to High Priest Rohan in Ironforge.

step "TURN IN Desperate Prayer"
  label: cq5636t
  goto "Stormwind City" 49.5 44.6 radius=20 optional
  turnin 5636
  note: High Priestess Laurena in Stormwind City (49.5, 44.6). Check for a follow-up.
]=]},
[5637]={id=5637,class="priest",name="Desperate Prayer",level=10,races=" dwarf human ",prev=0,live=false,group=false,others={5634,5635,5636,5638,5639,5640},links={},zone="Dun Morogh",npc="Maxan Anvol",source=[=[format 2
names
  quest 5637 "Desperate Prayer"
guide spf-class-5637
title: Class / Desperate Prayer (#5637)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Desperate Prayer"
  label: cq5637a
  goto "Dun Morogh" 47.2 52.2 radius=20 optional
  accept 5637
  note: Accept from Maxan Anvol in Dun Morogh (47.2, 52.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Desperate Prayer"
  label: cq5637c
  complete 5637
  note: Speak to High Priest Rohan in Ironforge.

step "TURN IN Desperate Prayer"
  label: cq5637t
  goto "Stormwind City" 49.5 44.6 radius=20 optional
  turnin 5637
  note: High Priestess Laurena in Stormwind City (49.5, 44.6). Check for a follow-up.
]=]},
[5638]={id=5638,class="priest",name="Desperate Prayer",level=10,races=" dwarf human ",prev=0,live=false,group=false,others={5634,5635,5636,5637,5639,5640},links={},zone="Stormwind City",npc="Nara Meideros",source=[=[format 2
names
  quest 5638 "Desperate Prayer"
guide spf-class-5638
title: Class / Desperate Prayer (#5638)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Desperate Prayer"
  label: cq5638a
  goto "Stormwind City" 20.8 50.2 radius=20 optional
  accept 5638
  note: Accept from Nara Meideros in Stormwind City (20.8, 50.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Desperate Prayer"
  label: cq5638c
  complete 5638
  note: Speak to High Priestess Laurena in Stormwind.

step "TURN IN Desperate Prayer"
  label: cq5638t
  goto "Stormwind City" 49.5 44.6 radius=20 optional
  turnin 5638
  note: High Priestess Laurena in Stormwind City (49.5, 44.6). Check for a follow-up.
]=]},
[5639]={id=5639,class="priest",name="Desperate Prayer",level=10,races=" dwarf human ",prev=0,live=false,group=false,others={5634,5635,5636,5637,5638,5640},links={},zone="Ironforge",npc="High Priest Rohan",source=[=[format 2
names
  quest 5639 "Desperate Prayer"
guide spf-class-5639
title: Class / Desperate Prayer (#5639)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Desperate Prayer"
  label: cq5639a
  goto "Ironforge" 26.4 7.6 radius=20 optional
  accept 5639
  note: Accept from High Priest Rohan in Ironforge (26.4, 7.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Desperate Prayer"
  label: cq5639c
  complete 5639
  note: Speak to High Priestess Laurena in Stormwind.

step "TURN IN Desperate Prayer"
  label: cq5639t
  goto "Stormwind City" 49.5 44.6 radius=20 optional
  turnin 5639
  note: High Priestess Laurena in Stormwind City (49.5, 44.6). Check for a follow-up.
]=]},
[5640]={id=5640,class="priest",name="Desperate Prayer",level=10,races=" dwarf human ",prev=0,live=false,group=false,others={5634,5635,5636,5637,5638,5639},links={},zone="Darnassus",npc="Priestess Alathea",source=[=[format 2
names
  quest 5640 "Desperate Prayer"
guide spf-class-5640
title: Class / Desperate Prayer (#5640)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Desperate Prayer"
  label: cq5640a
  goto "Darnassus" 39.6 80.8 radius=20 optional
  accept 5640
  note: Accept from Priestess Alathea in Darnassus (39.6, 80.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Desperate Prayer"
  label: cq5640c
  complete 5640
  note: Speak to High Priest Rohan in Stormwind.

step "TURN IN Desperate Prayer"
  label: cq5640t
  goto "Stormwind City" 49.5 44.6 radius=20 optional
  turnin 5640
  note: High Priestess Laurena in Stormwind City (49.5, 44.6). Check for a follow-up.
]=]},
[5641]={id=5641,class="priest",name="Chastise",level=20,races=" dwarf ",prev=0,live=false,group=false,others={5645,5647},links={},zone="Ironforge",npc="High Priest Rohan",source=[=[format 2
names
  quest 5641 "Chastise"
guide spf-class-5641
title: Class / Chastise (#5641)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Chastise"
  label: cq5641a
  goto "Ironforge" 25.0 8.2 radius=20 optional
  accept 5641
  note: Accept from High Priest Rohan in Ironforge (25.0, 8.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Chastise"
  label: cq5641c
  complete 5641
  note: Speak to High Priest Rohan in Ironforge.

step "TURN IN Chastise"
  label: cq5641t
  goto "Ironforge" 24.7 8.2 radius=20 optional
  turnin 5641
  note: High Priest Rohan in Ironforge (24.7, 8.2). Check for a follow-up.
]=]},
[5642]={id=5642,class="priest",name="Shadowguard",level=20,races="  ",prev=0,live=true,group=false,others={5643,5680},links={},zone="",npc="Miles Welsh",source=[=[format 2
names
  quest 5642 "Shadowguard"
guide spf-class-5642
title: Class / Shadowguard (#5642)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Shadowguard"
  label: cq5642a
  accept 5642
  note: Accept from Miles Welsh. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Shadowguard"
  label: cq5642c
  complete 5642
  note: Speak to Ur'kyo in Orgrimmar.

step "TURN IN Shadowguard"
  label: cq5642t
  turnin 5642
  note: Ur'kyo. Check for a follow-up.
]=]},
[5643]={id=5643,class="priest",name="Shadowguard",level=20,races="  ",prev=0,live=true,group=false,others={5642,5680},links={},zone="",npc="Aelthalyste",source=[=[format 2
names
  quest 5643 "Shadowguard"
guide spf-class-5643
title: Class / Shadowguard (#5643)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Shadowguard"
  label: cq5643a
  accept 5643
  note: Accept from Aelthalyste. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Shadowguard"
  label: cq5643c
  complete 5643
  note: Speak to Ur'kyo in Orgrimmar.

step "TURN IN Shadowguard"
  label: cq5643t
  turnin 5643
  note: Ur'kyo. Check for a follow-up.
]=]},
[5644]={id=5644,class="priest",name="Dark Sacrifice",level=20,races="  ",prev=0,live=true,group=false,others={5646,5679},links={},zone="",npc="Miles Welsh",source=[=[format 2
names
  quest 5644 "Dark Sacrifice"
guide spf-class-5644
title: Class / Dark Sacrifice (#5644)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Dark Sacrifice"
  label: cq5644a
  accept 5644
  note: Accept from Miles Welsh. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Dark Sacrifice"
  label: cq5644c
  complete 5644
  note: Speak to Aelthalyste in the Undercity.

step "TURN IN Dark Sacrifice"
  label: cq5644t
  turnin 5644
  note: Aelthalyste. Check for a follow-up.
]=]},
[5645]={id=5645,class="priest",name="Chastise",level=20,races=" dwarf ",prev=0,live=false,group=false,others={5641,5647},links={},zone="Stormwind City",npc="High Priestess Laurena",source=[=[format 2
names
  quest 5645 "Chastise"
guide spf-class-5645
title: Class / Chastise (#5645)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Chastise"
  label: cq5645a
  goto "Stormwind City" 38.8 26.4 radius=20 optional
  accept 5645
  note: Accept from High Priestess Laurena in Stormwind City (38.8, 26.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Chastise"
  label: cq5645c
  complete 5645
  note: Speak to High Priest Rohan in Ironforge.

step "TURN IN Chastise"
  label: cq5645t
  goto "Ironforge" 24.7 8.2 radius=20 optional
  turnin 5645
  note: High Priest Rohan in Ironforge (24.7, 8.2). Check for a follow-up.
]=]},
[5646]={id=5646,class="priest",name="Dark Sacrifice",level=20,races="  ",prev=0,live=true,group=false,others={5644,5679},links={},zone="",npc="Ur'kyo",source=[=[format 2
names
  quest 5646 "Dark Sacrifice"
guide spf-class-5646
title: Class / Dark Sacrifice (#5646)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Dark Sacrifice"
  label: cq5646a
  accept 5646
  note: Accept from Ur'kyo. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Dark Sacrifice"
  label: cq5646c
  complete 5646
  note: Speak to Aelthalyste in the Undercity.

step "TURN IN Dark Sacrifice"
  label: cq5646t
  turnin 5646
  note: Aelthalyste. Check for a follow-up.
]=]},
[5647]={id=5647,class="priest",name="Chastise",level=20,races=" dwarf ",prev=0,live=false,group=false,others={5641,5645},links={},zone="Darnassus",npc="Priestess Alathea",source=[=[format 2
names
  quest 5647 "Chastise"
guide spf-class-5647
title: Class / Chastise (#5647)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Chastise"
  label: cq5647a
  goto "Darnassus" 39.2 81.0 radius=20 optional
  accept 5647
  note: Accept from Priestess Alathea in Darnassus (39.2, 81.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Chastise"
  label: cq5647c
  complete 5647
  note: Speak to High Priest Rohan in Ironforge.

step "TURN IN Chastise"
  label: cq5647t
  goto "Ironforge" 24.7 8.2 radius=20 optional
  turnin 5647
  note: High Priest Rohan in Ironforge (24.7, 8.2). Check for a follow-up.
]=]},
[5648]={id=5648,class="priest",name="Garments of Spirituality",level=5,races=" troll ",prev=5649,live=false,group=false,others={},links={},zone="Durotar",npc="Tai'jin",source=[=[format 2
names
  quest 5648 "Garments of Spirituality"
guide spf-class-5648
title: Class / Garments of Spirituality (#5648)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Garments of Spirituality"
  label: cq5648a
  goto "Durotar" 54.2 42.8 radius=20 optional
  accept 5648
  note: Accept from Tai'jin in Durotar (54.2, 42.8). Confirm the offer before accepting.

step "COMPLETE Garments of Spirituality"
  label: cq5648c
  complete 5648
  note: Find Grunt Kor'ja and heal her wounds using Lesser Heal (Rank 2). Afterwards, grant her Power Word: Fortitude and then return to Tai'jin at Razor Hill. Heal and fortify Grunt Kor'ja x1.

step "TURN IN Garments of Spirituality"
  label: cq5648t
  goto "Durotar" 54.3 42.9 radius=20 optional
  turnin 5648
  note: Tai'jin in Durotar (54.3, 42.9). Check for a follow-up.
]=]},
[5649]={id=5649,class="priest",name="In Favor of Spirituality",level=5,races=" troll ",prev=0,live=false,group=false,others={},links={5648},zone="Durotar",npc="Ken'jai",source=[=[format 2
names
  quest 5649 "In Favor of Spirituality"
guide spf-class-5649
title: Class / In Favor of Spirituality (#5649)
group: Optional class quests
games: forever
version: 1

step "ACCEPT In Favor of Spirituality"
  label: cq5649a
  goto "Durotar" 42.4 68.8 radius=20 optional
  accept 5649
  note: Accept from Ken'jai in Durotar (42.4, 68.8). Confirm the offer before accepting.

step "COMPLETE In Favor of Spirituality"
  label: cq5649c
  complete 5649
  note: Speak to Tai'jin in Durotar.

step "TURN IN In Favor of Spirituality"
  label: cq5649t
  goto "Durotar" 54.3 42.9 radius=20 optional
  turnin 5649
  note: Tai'jin in Durotar (54.3, 42.9). Check for a follow-up.
]=]},
[5650]={id=5650,class="priest",name="Garments of Darkness",level=5,races=" undead ",prev=5651,live=false,group=false,others={},links={},zone="Tirisfal Glades",npc="Dark Cleric Beryl",source=[=[format 2
names
  quest 5650 "Garments of Darkness"
guide spf-class-5650
title: Class / Garments of Darkness (#5650)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Garments of Darkness"
  label: cq5650a
  goto "Tirisfal Glades" 61.6 52.2 radius=20 optional
  accept 5650
  note: Accept from Dark Cleric Beryl in Tirisfal Glades (61.6, 52.2). Confirm the offer before accepting.

step "COMPLETE Garments of Darkness"
  label: cq5650c
  complete 5650
  note: Find Deathguard Kel and heal his wounds using Lesser Heal (Rank 2). Afterwards, grant him Power Word: Fortitude and then return to Dark Cleric Beryl in Brill. Heal and fortify Deathguard Kel x1.

step "TURN IN Garments of Darkness"
  label: cq5650t
  goto "Tirisfal Glades" 61.6 52.2 radius=20 optional
  turnin 5650
  note: Dark Cleric Beryl in Tirisfal Glades (61.6, 52.2). Check for a follow-up.
]=]},
[5651]={id=5651,class="priest",name="In Favor of Darkness",level=5,races=" undead ",prev=0,live=false,group=false,others={},links={5650},zone="Tirisfal Glades",npc="Dark Cleric Duesten",source=[=[format 2
names
  quest 5651 "In Favor of Darkness"
guide spf-class-5651
title: Class / In Favor of Darkness (#5651)
group: Optional class quests
games: forever
version: 1

step "ACCEPT In Favor of Darkness"
  label: cq5651a
  goto "Tirisfal Glades" 31.0 66.0 radius=20 optional
  accept 5651
  note: Accept from Dark Cleric Duesten in Tirisfal Glades (31.0, 66.0). Confirm the offer before accepting.

step "COMPLETE In Favor of Darkness"
  label: cq5651c
  complete 5651
  note: Speak to Dark Cleric Beryl in Tirisfal Glades.

step "TURN IN In Favor of Darkness"
  label: cq5651t
  goto "Tirisfal Glades" 61.6 52.2 radius=20 optional
  turnin 5651
  note: Dark Cleric Beryl in Tirisfal Glades (61.6, 52.2). Check for a follow-up.
]=]},
[5652]={id=5652,class="priest",name="Hex of Weakness",level=10,races=" troll ",prev=0,live=false,group=false,others={5654,5655,5656,5657},links={},zone="Orgrimmar",npc="Ur'kyo",source=[=[format 2
names
  quest 5652 "Hex of Weakness"
guide spf-class-5652
title: Class / Hex of Weakness (#5652)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hex of Weakness"
  label: cq5652a
  goto "Orgrimmar" 35.6 87.6 radius=20 optional
  accept 5652
  note: Accept from Ur'kyo in Orgrimmar (35.6, 87.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Hex of Weakness"
  label: cq5652c
  complete 5652
  note: Speak to Ur'kyo in Orgrimmar.

step "TURN IN Hex of Weakness"
  label: cq5652t
  goto "Orgrimmar" 35.6 87.8 radius=20 optional
  turnin 5652
  note: Ur'kyo in Orgrimmar (35.6, 87.8). Check for a follow-up.
]=]},
[5654]={id=5654,class="priest",name="Hex of Weakness",level=10,races=" troll ",prev=0,live=false,group=false,others={5652,5655,5656,5657},links={},zone="Durotar",npc="Tai'jin",source=[=[format 2
names
  quest 5654 "Hex of Weakness"
guide spf-class-5654
title: Class / Hex of Weakness (#5654)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hex of Weakness"
  label: cq5654a
  goto "Durotar" 54.2 42.8 radius=20 optional
  accept 5654
  note: Accept from Tai'jin in Durotar (54.2, 42.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Hex of Weakness"
  label: cq5654c
  complete 5654
  note: Speak to Ur'kyo in Orgrimmar.

step "TURN IN Hex of Weakness"
  label: cq5654t
  goto "Orgrimmar" 35.6 87.8 radius=20 optional
  turnin 5654
  note: Ur'kyo in Orgrimmar (35.6, 87.8). Check for a follow-up.
]=]},
[5655]={id=5655,class="priest",name="Hex of Weakness",level=10,races=" troll ",prev=0,live=false,group=false,others={5652,5654,5656,5657},links={},zone="Mulgore",npc="Var'jun",source=[=[format 2
names
  quest 5655 "Hex of Weakness"
guide spf-class-5655
title: Class / Hex of Weakness (#5655)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hex of Weakness"
  label: cq5655a
  goto "Mulgore" 47.0 58.8 radius=20 optional
  accept 5655
  note: Accept from Var'jun in Mulgore (47.0, 58.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Hex of Weakness"
  label: cq5655c
  complete 5655
  note: Speak to Ur'kyo in Orgrimmar.

step "TURN IN Hex of Weakness"
  label: cq5655t
  goto "Orgrimmar" 35.6 87.8 radius=20 optional
  turnin 5655
  note: Ur'kyo in Orgrimmar (35.6, 87.8). Check for a follow-up.
]=]},
[5656]={id=5656,class="priest",name="Hex of Weakness",level=10,races="  ",prev=0,live=true,group=false,others={5652,5654,5655,5657},links={},zone="",npc="Miles Welsh",source=[=[format 2
names
  quest 5656 "Hex of Weakness"
guide spf-class-5656
title: Class / Hex of Weakness (#5656)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hex of Weakness"
  label: cq5656a
  accept 5656
  note: Accept from Miles Welsh. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Hex of Weakness"
  label: cq5656c
  complete 5656
  note: Speak to Ur'kyo in Orgrimmar.

step "TURN IN Hex of Weakness"
  label: cq5656t
  turnin 5656
  note: Ur'kyo. Check for a follow-up.
]=]},
[5657]={id=5657,class="priest",name="Hex of Weakness",level=10,races="  ",prev=0,live=true,group=false,others={5652,5654,5655,5656},links={},zone="",npc="Aelthalyste",source=[=[format 2
names
  quest 5657 "Hex of Weakness"
guide spf-class-5657
title: Class / Hex of Weakness (#5657)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hex of Weakness"
  label: cq5657a
  accept 5657
  note: Accept from Aelthalyste. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Hex of Weakness"
  label: cq5657c
  complete 5657
  note: Speak to Ur'kyo in Orgrimmar.

step "TURN IN Hex of Weakness"
  label: cq5657t
  turnin 5657
  note: Ur'kyo. Check for a follow-up.
]=]},
[5658]={id=5658,class="priest",name="Touch of Weakness",level=10,races=" undead ",prev=0,live=false,group=false,others={5659,5660,5661,5662,5663},links={},zone="Undercity",npc="Aelthalyste",source=[=[format 2
names
  quest 5658 "Touch of Weakness"
guide spf-class-5658
title: Class / Touch of Weakness (#5658)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Touch of Weakness"
  label: cq5658a
  goto "Undercity" 49.0 18.3 radius=20 optional
  accept 5658
  note: Accept from Aelthalyste in Undercity (49.0, 18.3). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Touch of Weakness"
  label: cq5658c
  complete 5658
  note: Speak to Aelthalyste in the Undercity.

step "TURN IN Touch of Weakness"
  label: cq5658t
  goto "Undercity" 49.3 17.1 radius=20 optional
  turnin 5658
  note: Aelthalyste in Undercity (49.3, 17.1). Check for a follow-up.
]=]},
[5659]={id=5659,class="priest",name="Touch of Weakness",level=10,races=" undead ",prev=0,live=true,group=false,others={5658,5660,5661,5662,5663},links={5658},zone="",npc="",source=[=[format 2
names
  quest 5659 "Touch of Weakness"
guide spf-class-5659
title: Class / Touch of Weakness (#5659)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Touch of Weakness"
  label: cq5659a
  accept 5659
  note: Check your quest item or the live offer.. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Touch of Weakness"
  label: cq5659c
  complete 5659
  note: Speak to Aelthalyste in the Undercity.

step "TURN IN Touch of Weakness"
  label: cq5659t
  goto "Undercity" 49.3 17.1 radius=20 optional
  turnin 5659
  note: Aelthalyste in Undercity (49.3, 17.1). Check for a follow-up.
]=]},
[5660]={id=5660,class="priest",name="Touch of Weakness",level=10,races=" undead ",prev=0,live=false,group=false,others={5658,5659,5661,5662,5663},links={},zone="Durotar",npc="Tai'jin",source=[=[format 2
names
  quest 5660 "Touch of Weakness"
guide spf-class-5660
title: Class / Touch of Weakness (#5660)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Touch of Weakness"
  label: cq5660a
  goto "Durotar" 54.2 42.8 radius=20 optional
  accept 5660
  note: Accept from Tai'jin in Durotar (54.2, 42.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Touch of Weakness"
  label: cq5660c
  complete 5660
  note: Speak to Aelthalyste in the Undercity.

step "TURN IN Touch of Weakness"
  label: cq5660t
  goto "Undercity" 49.3 17.1 radius=20 optional
  turnin 5660
  note: Aelthalyste in Undercity (49.3, 17.1). Check for a follow-up.
]=]},
[5661]={id=5661,class="priest",name="Touch of Weakness",level=10,races=" undead ",prev=0,live=false,group=false,others={5658,5659,5660,5662,5663},links={},zone="Mulgore",npc="Var'jun",source=[=[format 2
names
  quest 5661 "Touch of Weakness"
guide spf-class-5661
title: Class / Touch of Weakness (#5661)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Touch of Weakness"
  label: cq5661a
  goto "Mulgore" 47.0 58.8 radius=20 optional
  accept 5661
  note: Accept from Var'jun in Mulgore (47.0, 58.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Touch of Weakness"
  label: cq5661c
  complete 5661
  note: Speak to Aelthalyste in the Undercity.

step "TURN IN Touch of Weakness"
  label: cq5661t
  goto "Undercity" 49.3 17.1 radius=20 optional
  turnin 5661
  note: Aelthalyste in Undercity (49.3, 17.1). Check for a follow-up.
]=]},
[5662]={id=5662,class="priest",name="Touch of Weakness",level=10,races="  ",prev=0,live=true,group=false,others={5658,5659,5660,5661,5663},links={},zone="",npc="Ur'kyo",source=[=[format 2
names
  quest 5662 "Touch of Weakness"
guide spf-class-5662
title: Class / Touch of Weakness (#5662)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Touch of Weakness"
  label: cq5662a
  accept 5662
  note: Accept from Ur'kyo. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Touch of Weakness"
  label: cq5662c
  complete 5662
  note: Speak to Aelthalyste in the Undercity.

step "TURN IN Touch of Weakness"
  label: cq5662t
  turnin 5662
  note: Aelthalyste. Check for a follow-up.
]=]},
[5663]={id=5663,class="priest",name="Touch of Weakness",level=10,races="  ",prev=0,live=true,group=false,others={5658,5659,5660,5661,5662},links={},zone="",npc="Miles Welsh",source=[=[format 2
names
  quest 5663 "Touch of Weakness"
guide spf-class-5663
title: Class / Touch of Weakness (#5663)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Touch of Weakness"
  label: cq5663a
  accept 5663
  note: Accept from Miles Welsh. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Touch of Weakness"
  label: cq5663c
  complete 5663
  note: Speak to Aelthalyste in the Undercity.

step "TURN IN Touch of Weakness"
  label: cq5663t
  turnin 5663
  note: Aelthalyste. Check for a follow-up.
]=]},
[5672]={id=5672,class="priest",name="Elune's Grace",level=20,races=" nightelf ",prev=0,live=false,group=false,others={5673,5674,5675},links={},zone="Darnassus",npc="Priestess Alathea",source=[=[format 2
names
  quest 5672 "Elune's Grace"
guide spf-class-5672
title: Class / Elune's Grace (#5672)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Elune's Grace"
  label: cq5672a
  goto "Darnassus" 39.2 81.0 radius=20 optional
  accept 5672
  note: Accept from Priestess Alathea in Darnassus (39.2, 81.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Elune's Grace"
  label: cq5672c
  complete 5672
  note: Speak to Priestess Alathea in Darnassus.

step "TURN IN Elune's Grace"
  label: cq5672t
  goto "Darnassus" 39.5 81.2 radius=20 optional
  turnin 5672
  note: Priestess Alathea in Darnassus (39.5, 81.2). Check for a follow-up.
]=]},
[5673]={id=5673,class="priest",name="Elune's Grace",level=20,races=" nightelf ",prev=0,live=false,group=false,others={5672,5674,5675},links={},zone="Stormwind City",npc="High Priestess Laurena",source=[=[format 2
names
  quest 5673 "Elune's Grace"
guide spf-class-5673
title: Class / Elune's Grace (#5673)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Elune's Grace"
  label: cq5673a
  goto "Stormwind City" 38.8 26.6 radius=20 optional
  accept 5673
  note: Accept from High Priestess Laurena in Stormwind City (38.8, 26.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Elune's Grace"
  label: cq5673c
  complete 5673
  note: Speak to Priestess Alathea in Darnassus.

step "TURN IN Elune's Grace"
  label: cq5673t
  goto "Darnassus" 39.5 81.2 radius=20 optional
  turnin 5673
  note: Priestess Alathea in Darnassus (39.5, 81.2). Check for a follow-up.
]=]},
[5674]={id=5674,class="priest",name="Elune's Grace",level=20,races="  ",prev=0,live=true,group=false,others={5672,5673,5675},links={},zone="",npc="Laurna Morninglight",source=[=[format 2
names
  quest 5674 "Elune's Grace"
guide spf-class-5674
title: Class / Elune's Grace (#5674)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Elune's Grace"
  label: cq5674a
  accept 5674
  note: Accept from Laurna Morninglight. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Elune's Grace"
  label: cq5674c
  complete 5674
  note: Speak to Priestess Alathea in Darnassus.

step "TURN IN Elune's Grace"
  label: cq5674t
  turnin 5674
  note: Priestess Alathea. Check for a follow-up.
]=]},
[5675]={id=5675,class="priest",name="Elune's Grace",level=20,races=" nightelf ",prev=0,live=false,group=false,others={5672,5673,5674},links={},zone="Ironforge",npc="High Priest Rohan",source=[=[format 2
names
  quest 5675 "Elune's Grace"
guide spf-class-5675
title: Class / Elune's Grace (#5675)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Elune's Grace"
  label: cq5675a
  goto "Ironforge" 25.0 8.2 radius=20 optional
  accept 5675
  note: Accept from High Priest Rohan in Ironforge (25.0, 8.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Elune's Grace"
  label: cq5675c
  complete 5675
  note: Speak to Priestess Alathea in Darnassus.

step "TURN IN Elune's Grace"
  label: cq5675t
  goto "Darnassus" 39.5 81.2 radius=20 optional
  turnin 5675
  note: Priestess Alathea in Darnassus (39.5, 81.2). Check for a follow-up.
]=]},
[5676]={id=5676,class="priest",name="Arcane Feedback",level=20,races="  ",prev=0,live=true,group=false,others={5677,5678},links={},zone="",npc="High Priestess Laurena",source=[=[format 2
names
  quest 5676 "Arcane Feedback"
guide spf-class-5676
title: Class / Arcane Feedback (#5676)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Arcane Feedback"
  label: cq5676a
  accept 5676
  note: Accept from High Priestess Laurena. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Arcane Feedback"
  label: cq5676c
  complete 5676
  note: Speak to High Priestess Laurena in Stormwind.

step "TURN IN Arcane Feedback"
  label: cq5676t
  turnin 5676
  note: High Priestess Laurena. Check for a follow-up.
]=]},
[5677]={id=5677,class="priest",name="Arcane Feedback",level=20,races=" human ",prev=0,live=false,group=false,others={5676,5678},links={},zone="Ironforge",npc="High Priest Rohan",source=[=[format 2
names
  quest 5677 "Arcane Feedback"
guide spf-class-5677
title: Class / Arcane Feedback (#5677)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Arcane Feedback"
  label: cq5677a
  goto "Ironforge" 26.4 7.6 radius=20 optional
  accept 5677
  note: Accept from High Priest Rohan in Ironforge (26.4, 7.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Arcane Feedback"
  label: cq5677c
  complete 5677
  note: Speak to High Priestess Laurena in Stormwind.

step "TURN IN Arcane Feedback"
  label: cq5677t
  goto "Stormwind City" 49.5 44.6 radius=20 optional
  turnin 5677
  note: High Priestess Laurena in Stormwind City (49.5, 44.6). Check for a follow-up.
]=]},
[5678]={id=5678,class="priest",name="Arcane Feedback",level=20,races="  ",prev=0,live=true,group=false,others={5676,5677},links={},zone="",npc="Priestess Alathea",source=[=[format 2
names
  quest 5678 "Arcane Feedback"
guide spf-class-5678
title: Class / Arcane Feedback (#5678)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Arcane Feedback"
  label: cq5678a
  accept 5678
  note: Accept from Priestess Alathea. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Arcane Feedback"
  label: cq5678c
  complete 5678
  note: Speak to High Priestess Laurena in Stormwind.

step "TURN IN Arcane Feedback"
  label: cq5678t
  turnin 5678
  note: High Priestess Laurena. Check for a follow-up.
]=]},
[5679]={id=5679,class="priest",name="Dark Sacrifice",level=20,races=" undead ",prev=0,live=false,group=false,others={5644,5646},links={},zone="Undercity",npc="Aelthalyste",source=[=[format 2
names
  quest 5679 "Dark Sacrifice"
guide spf-class-5679
title: Class / Dark Sacrifice (#5679)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Dark Sacrifice"
  label: cq5679a
  goto "Undercity" 49.0 18.3 radius=20 optional
  accept 5679
  note: Accept from Aelthalyste in Undercity (49.0, 18.3). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Dark Sacrifice"
  label: cq5679c
  complete 5679
  note: Speak to Aelthalyste in the Undercity.

step "TURN IN Dark Sacrifice"
  label: cq5679t
  goto "Undercity" 49.3 17.1 radius=20 optional
  turnin 5679
  note: Aelthalyste in Undercity (49.3, 17.1). Check for a follow-up.
]=]},
[5680]={id=5680,class="priest",name="Shadowguard",level=20,races=" troll ",prev=0,live=false,group=false,others={5642,5643},links={},zone="Orgrimmar",npc="Ur'kyo",source=[=[format 2
names
  quest 5680 "Shadowguard"
guide spf-class-5680
title: Class / Shadowguard (#5680)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Shadowguard"
  label: cq5680a
  goto "Orgrimmar" 35.6 87.6 radius=20 optional
  accept 5680
  note: Accept from Ur'kyo in Orgrimmar (35.6, 87.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Shadowguard"
  label: cq5680c
  complete 5680
  note: Speak to Ur'kyo in Orgrimmar.

step "TURN IN Shadowguard"
  label: cq5680t
  goto "Orgrimmar" 35.6 87.8 radius=20 optional
  turnin 5680
  note: Ur'kyo in Orgrimmar (35.6, 87.8). Check for a follow-up.
]=]},
[5921]={id=5921,class="druid",name="Moonglade",level=10,races=" nightelf ",prev=0,live=false,group=false,others={},links={5929},zone="Darnassus",npc="Mathrengyl Bearwalker",source=[=[format 2
names
  quest 5921 "Moonglade"
guide spf-class-5921
title: Class / Moonglade (#5921)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Moonglade"
  label: cq5921a
  goto "Darnassus" 35.2 8.0 radius=20 optional
  accept 5921
  note: Accept from Mathrengyl Bearwalker in Darnassus (35.2, 8.0). Confirm the offer before accepting.

step "COMPLETE Moonglade"
  label: cq5921c
  complete 5921
  note: Use the spell 'Teleport: Moonglade' to travel to Moonglade. When you arrive, speak with Dendrite Starblaze in the village of Nighthaven.

step "TURN IN Moonglade"
  label: cq5921t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 5921
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[5922]={id=5922,class="druid",name="Moonglade",level=10,races=" tauren ",prev=0,live=false,group=false,others={},links={5930},zone="Thunder Bluff",npc="Turak Runetotem",source=[=[format 2
names
  quest 5922 "Moonglade"
guide spf-class-5922
title: Class / Moonglade (#5922)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Moonglade"
  label: cq5922a
  goto "Thunder Bluff" 76.4 27.6 radius=20 optional
  accept 5922
  note: Accept from Turak Runetotem in Thunder Bluff (76.4, 27.6). Confirm the offer before accepting.

step "COMPLETE Moonglade"
  label: cq5922c
  complete 5922
  note: Use the spell 'Teleport: Moonglade' to travel to Moonglade. When you arrive, speak with Dendrite Starblaze in the village of Nighthaven.

step "TURN IN Moonglade"
  label: cq5922t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 5922
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[5923]={id=5923,class="druid",name="Heeding the Call",level=10,races=" nightelf ",prev=0,live=false,group=false,others={5924,5925},links={5921},zone="Darnassus",npc="Denatharion",source=[=[format 2
names
  quest 5923 "Heeding the Call"
guide spf-class-5923
title: Class / Heeding the Call (#5923)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Heeding the Call"
  label: cq5923a
  goto "Darnassus" 34.8 7.8 radius=20 optional
  accept 5923
  note: Accept from Denatharion in Darnassus (34.8, 7.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Heeding the Call"
  label: cq5923c
  complete 5923
  note: Speak with Mathrengyl Bearwalker in the Cenarion Enclave, Darnassus.

step "TURN IN Heeding the Call"
  label: cq5923t
  goto "Darnassus" 35.4 8.4 radius=20 optional
  turnin 5923
  note: Mathrengyl Bearwalker in Darnassus (35.4, 8.4). Check for a follow-up.
]=]},
[5924]={id=5924,class="druid",name="Heeding the Call",level=10,races=" nightelf ",prev=0,live=false,group=false,others={5923,5925},links={5921},zone="Stormwind City",npc="Theridran",source=[=[format 2
names
  quest 5924 "Heeding the Call"
guide spf-class-5924
title: Class / Heeding the Call (#5924)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Heeding the Call"
  label: cq5924a
  goto "Stormwind City" 36.2 64.2 radius=20 optional
  accept 5924
  note: Accept from Theridran in Stormwind City (36.2, 64.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Heeding the Call"
  label: cq5924c
  complete 5924
  note: Speak with Mathrengyl Bearwalker in the Cenarion Enclave, Darnassus.

step "TURN IN Heeding the Call"
  label: cq5924t
  goto "Darnassus" 35.4 8.4 radius=20 optional
  turnin 5924
  note: Mathrengyl Bearwalker in Darnassus (35.4, 8.4). Check for a follow-up.
]=]},
[5925]={id=5925,class="druid",name="Heeding the Call",level=10,races=" nightelf ",prev=0,live=false,group=false,others={5923,5924},links={5921},zone="Teldrassil",npc="Kal",source=[=[format 2
names
  quest 5925 "Heeding the Call"
guide spf-class-5925
title: Class / Heeding the Call (#5925)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Heeding the Call"
  label: cq5925a
  goto "Teldrassil" 56.0 61.6 radius=20 optional
  accept 5925
  note: Accept from Kal in Teldrassil (56.0, 61.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Heeding the Call"
  label: cq5925c
  complete 5925
  note: Speak with Mathrengyl Bearwalker in the Cenarion Enclave, Darnassus.

step "TURN IN Heeding the Call"
  label: cq5925t
  goto "Darnassus" 35.4 8.4 radius=20 optional
  turnin 5925
  note: Mathrengyl Bearwalker in Darnassus (35.4, 8.4). Check for a follow-up.
]=]},
[5926]={id=5926,class="druid",name="Heeding the Call",level=10,races=" tauren ",prev=0,live=false,group=false,others={5927,5928},links={5922},zone="Thunder Bluff",npc="Innkeeper Pala",source=[=[format 2
names
  quest 5926 "Heeding the Call"
guide spf-class-5926
title: Class / Heeding the Call (#5926)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Heeding the Call"
  label: cq5926a
  goto "Thunder Bluff" 45.8 64.4 radius=20 optional
  accept 5926
  note: Accept from Innkeeper Pala in Thunder Bluff (45.8, 64.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Heeding the Call"
  label: cq5926c
  complete 5926
  note: Speak with Turak Runetotem on the Elder Rise of Thunder Bluff.

step "TURN IN Heeding the Call"
  label: cq5926t
  goto "Thunder Bluff" 76.5 27.2 radius=20 optional
  turnin 5926
  note: Turak Runetotem in Thunder Bluff (76.5, 27.2). Check for a follow-up.
]=]},
[5927]={id=5927,class="druid",name="Heeding the Call",level=10,races=" tauren ",prev=0,live=false,group=false,others={5926,5928},links={5922},zone="Orgrimmar",npc="Innkeeper Gryshka",source=[=[format 2
names
  quest 5927 "Heeding the Call"
guide spf-class-5927
title: Class / Heeding the Call (#5927)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Heeding the Call"
  label: cq5927a
  goto "Orgrimmar" 54.2 68.4 radius=20 optional
  accept 5927
  note: Accept from Innkeeper Gryshka in Orgrimmar (54.2, 68.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Heeding the Call"
  label: cq5927c
  complete 5927
  note: Speak with Turak Runetotem on the Elder Rise of Thunder Bluff.

step "TURN IN Heeding the Call"
  label: cq5927t
  goto "Thunder Bluff" 76.5 27.2 radius=20 optional
  turnin 5927
  note: Turak Runetotem in Thunder Bluff (76.5, 27.2). Check for a follow-up.
]=]},
[5928]={id=5928,class="druid",name="Heeding the Call",level=10,races=" tauren ",prev=0,live=false,group=false,others={5926,5927},links={5922},zone="Mulgore",npc="Gennia Runetotem",source=[=[format 2
names
  quest 5928 "Heeding the Call"
guide spf-class-5928
title: Class / Heeding the Call (#5928)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Heeding the Call"
  label: cq5928a
  goto "Mulgore" 48.4 59.6 radius=20 optional
  accept 5928
  note: Accept from Gennia Runetotem in Mulgore (48.4, 59.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Heeding the Call"
  label: cq5928c
  complete 5928
  note: Speak with Turak Runetotem on the Elder Rise of Thunder Bluff.

step "TURN IN Heeding the Call"
  label: cq5928t
  goto "Thunder Bluff" 76.5 27.2 radius=20 optional
  turnin 5928
  note: Turak Runetotem in Thunder Bluff (76.5, 27.2). Check for a follow-up.
]=]},
[5929]={id=5929,class="druid",name="Great Bear Spirit",level=10,races=" nightelf ",prev=5921,live=false,group=false,others={},links={5931},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 5929 "Great Bear Spirit"
guide spf-class-5929
title: Class / Great Bear Spirit (#5929)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Great Bear Spirit"
  label: cq5929a
  goto "Moonglade" 56.2 30.4 radius=20 optional
  accept 5929
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.4). Confirm the offer before accepting.

step "COMPLETE Great Bear Spirit"
  label: cq5929c
  complete 5929
  note: Seek out the Great Bear Spirit in northwestern Moonglade and learn what it has to share with you about the nature of the bear. When finished, return to Dendrite Starblaze in Nighthaven, Moonglade.

step "TURN IN Great Bear Spirit"
  label: cq5929t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 5929
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[5930]={id=5930,class="druid",name="Great Bear Spirit",level=10,races=" tauren ",prev=5922,live=false,group=false,others={},links={5932},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 5930 "Great Bear Spirit"
guide spf-class-5930
title: Class / Great Bear Spirit (#5930)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Great Bear Spirit"
  label: cq5930a
  goto "Moonglade" 56.2 30.4 radius=20 optional
  accept 5930
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.4). Confirm the offer before accepting.

step "COMPLETE Great Bear Spirit"
  label: cq5930c
  complete 5930
  note: Seek out the Great Bear Spirit in northwestern Moonglade and learn what it has to share with you about the nature of the bear. When finished, return to Dendrite Starblaze in Nighthaven, Moonglade.

step "TURN IN Great Bear Spirit"
  label: cq5930t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 5930
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[5931]={id=5931,class="druid",name="Back to Darnassus",level=10,races=" nightelf ",prev=5929,live=false,group=false,others={},links={6001},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 5931 "Back to Darnassus"
guide spf-class-5931
title: Class / Back to Darnassus (#5931)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Back to Darnassus"
  label: cq5931a
  goto "Moonglade" 56.2 30.4 radius=20 optional
  accept 5931
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.4). Confirm the offer before accepting.

step "COMPLETE Back to Darnassus"
  label: cq5931c
  complete 5931
  note: Return to Darnassus and speak with Mathrengyl Bearwalker in the Cenarion Enclave.

step "TURN IN Back to Darnassus"
  label: cq5931t
  goto "Darnassus" 35.4 8.4 radius=20 optional
  turnin 5931
  note: Mathrengyl Bearwalker in Darnassus (35.4, 8.4). Check for a follow-up.
]=]},
[5932]={id=5932,class="druid",name="Back to Thunder Bluff",level=10,races=" tauren ",prev=5930,live=false,group=false,others={},links={6002},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 5932 "Back to Thunder Bluff"
guide spf-class-5932
title: Class / Back to Thunder Bluff (#5932)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Back to Thunder Bluff"
  label: cq5932a
  goto "Moonglade" 56.2 30.4 radius=20 optional
  accept 5932
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.4). Confirm the offer before accepting.

step "COMPLETE Back to Thunder Bluff"
  label: cq5932c
  complete 5932
  note: Return to Thunder Bluff and speak with Turak Runetotem on the Elder Rise.

step "TURN IN Back to Thunder Bluff"
  label: cq5932t
  goto "Thunder Bluff" 76.5 27.2 radius=20 optional
  turnin 5932
  note: Turak Runetotem in Thunder Bluff (76.5, 27.2). Check for a follow-up.
]=]},
[6001]={id=6001,class="druid",name="Body and Heart",level=10,races=" nightelf ",prev=5931,live=false,group=false,others={},links={},zone="Darnassus",npc="Mathrengyl Bearwalker",source=[=[format 2
names
  quest 6001 "Body and Heart"
guide spf-class-6001
title: Class / Body and Heart (#6001)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Body and Heart"
  label: cq6001a
  goto "Darnassus" 35.2 8.0 radius=20 optional
  accept 6001
  note: Accept from Mathrengyl Bearwalker in Darnassus (35.2, 8.0). Confirm the offer before accepting.

step "COMPLETE Body and Heart"
  label: cq6001c
  goto "Darkshore" 43.48 45.95 radius=20 optional
  complete 6001
  note: Use the Cenarion Moondust on the Moonkin Stone of Auberdine to bring forth Lunaclaw. From there, you must face Lunaclaw and earn the strength of body and heart it possesses. Speak with Mathrengyl Bearwalker in Darnassus when you are done.  Quest item #15208.

step "TURN IN Body and Heart"
  label: cq6001t
  goto "Darnassus" 35.4 8.4 radius=20 optional
  turnin 6001
  note: Mathrengyl Bearwalker in Darnassus (35.4, 8.4). Check for a follow-up.
]=]},
[6002]={id=6002,class="druid",name="Body and Heart",level=10,races=" tauren ",prev=5932,live=false,group=false,others={},links={},zone="Thunder Bluff",npc="Turak Runetotem",source=[=[format 2
names
  quest 6002 "Body and Heart"
guide spf-class-6002
title: Class / Body and Heart (#6002)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Body and Heart"
  label: cq6002a
  goto "Thunder Bluff" 76.4 27.6 radius=20 optional
  accept 6002
  note: Accept from Turak Runetotem in Thunder Bluff (76.4, 27.6). Confirm the offer before accepting.

step "COMPLETE Body and Heart"
  label: cq6002c
  goto "The Barrens" 42.00 60.84 radius=20 optional
  complete 6002
  note: Use the Cenarion Lunardust on the Moonkin Stone between Mulgore and the Barrens to bring forth Lunaclaw. From there, you must face Lunaclaw and earn the strength of body and heart it possesses. Speak with Turak Runetotem in Thunder Bluff when you are done.  Quest item #15710.

step "TURN IN Body and Heart"
  label: cq6002t
  goto "Thunder Bluff" 76.5 27.2 radius=20 optional
  turnin 6002
  note: Turak Runetotem in Thunder Bluff (76.5, 27.2). Check for a follow-up.
]=]},
[6061]={id=6061,class="hunter",name="Taming the Beast",level=10,races=" tauren ",prev=0,live=false,group=false,others={},links={6087},zone="Mulgore",npc="Yaw Sharpmane",source=[=[format 2
names
  quest 6061 "Taming the Beast"
guide spf-class-6061
title: Class / Taming the Beast (#6061)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq6061a
  goto "Mulgore" 47.8 55.6 radius=20 optional
  accept 6061
  note: Accept from Yaw Sharpmane in Mulgore (47.8, 55.6). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq6061c
  goto "Mulgore" 45.95 44.31 radius=20 optional
  complete 6061
  note: Use the Taming Rod to tame an Adult Plainstrider. Practice your skills, then return the Taming Rod to Yaw Sharpmane in Bloodhoof Village.  Quest item #15914.

step "TURN IN Taming the Beast"
  label: cq6061t
  goto "Mulgore" 46.9 59.7 radius=20 optional
  turnin 6061
  note: Yaw Sharpmane in Mulgore (46.9, 59.7). Check for a follow-up.
]=]},
[6062]={id=6062,class="hunter",name="Taming the Beast",level=10,races=" orc troll ",prev=0,live=false,group=false,others={},links={6083},zone="Durotar",npc="Thotar",source=[=[format 2
names
  quest 6062 "Taming the Beast"
guide spf-class-6062
title: Class / Taming the Beast (#6062)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq6062a
  goto "Durotar" 51.8 43.4 radius=20 optional
  accept 6062
  note: Accept from Thotar in Durotar (51.8, 43.4). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq6062c
  goto "Durotar" 51.86 45.96 radius=20 optional
  complete 6062
  note: Use the Taming Rod to tame a Dire Mottled Boar. Practice your skills, then return the Taming Rod to Thotar in Razor Hill.  Quest item #15917.

step "TURN IN Taming the Beast"
  label: cq6062t
  goto "Durotar" 51.9 43.5 radius=20 optional
  turnin 6062
  note: Thotar in Durotar (51.9, 43.5). Check for a follow-up.
]=]},
[6063]={id=6063,class="hunter",name="Taming the Beast",level=10,races=" nightelf ",prev=0,live=false,group=false,others={94013},links={6101},zone="Teldrassil",npc="Dazalar",source=[=[format 2
names
  quest 6063 "Taming the Beast"
guide spf-class-6063
title: Class / Taming the Beast (#6063)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq6063a
  goto "Teldrassil" 56.6 59.6 radius=20 optional
  accept 6063
  note: Accept from Dazalar in Teldrassil (56.6, 59.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq6063c
  goto "Teldrassil" 59.63 60.23 radius=20 optional
  complete 6063
  note: Use the Taming Rod to tame a Webwood Lurker. Practice your skills, then return the Taming Rod to Dazalar in Dolanaar.  Quest item #15921.

step "TURN IN Taming the Beast"
  label: cq6063t
  goto "Teldrassil" 56.7 59.5 radius=20 optional
  turnin 6063
  note: Dazalar in Teldrassil (56.7, 59.5). Check for a follow-up.
]=]},
[6064]={id=6064,class="hunter",name="Taming the Beast",level=10,races=" dwarf ",prev=0,live=false,group=false,others={},links={6084},zone="Dun Morogh",npc="Grif Wildheart",source=[=[format 2
names
  quest 6064 "Taming the Beast"
guide spf-class-6064
title: Class / Taming the Beast (#6064)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq6064a
  goto "Dun Morogh" 45.8 53.0 radius=20 optional
  accept 6064
  note: Accept from Grif Wildheart in Dun Morogh (45.8, 53.0). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq6064c
  goto "Dun Morogh" 47.92 47.13 radius=20 optional
  complete 6064
  note: Use the Taming Rod to tame a Large Crag Boar. Practice your skills, then return the Taming Rod to Grif Wildheart in Kharanos.  Quest item #15911.

step "TURN IN Taming the Beast"
  label: cq6064t
  goto "Dun Morogh" 45.8 53.0 radius=20 optional
  turnin 6064
  note: Grif Wildheart in Dun Morogh (45.8, 53.0). Check for a follow-up.
]=]},
[6065]={id=6065,class="hunter",name="The Hunter's Path",level=10,races=" tauren ",prev=0,live=false,group=false,others={6066,6067},links={6061},zone="Thunder Bluff",npc="Kary Thunderhorn",source=[=[format 2
names
  quest 6065 "The Hunter's Path"
guide spf-class-6065
title: Class / The Hunter's Path (#6065)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6065a
  goto "Thunder Bluff" 58.4 88.0 radius=20 optional
  accept 6065
  note: Accept from Kary Thunderhorn in Thunder Bluff (58.4, 88.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6065c
  complete 6065
  note: Speak with Yaw Sharpmane in Bloodhoof Village.

step "TURN IN The Hunter's Path"
  label: cq6065t
  goto "Mulgore" 46.9 59.7 radius=20 optional
  turnin 6065
  note: Yaw Sharpmane in Mulgore (46.9, 59.7). Check for a follow-up.
]=]},
[6066]={id=6066,class="hunter",name="The Hunter's Path",level=10,races=" tauren ",prev=0,live=false,group=false,others={6065,6067},links={6061},zone="Mulgore",npc="Lanka Farshot",source=[=[format 2
names
  quest 6066 "The Hunter's Path"
guide spf-class-6066
title: Class / The Hunter's Path (#6066)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6066a
  goto "Mulgore" 44.3 75.7 radius=20 optional
  accept 6066
  note: Accept from Lanka Farshot in Mulgore (44.3, 75.7). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6066c
  complete 6066
  note: Speak with Yaw Sharpmane in Bloodhoof Village.

step "TURN IN The Hunter's Path"
  label: cq6066t
  goto "Mulgore" 46.9 59.7 radius=20 optional
  turnin 6066
  note: Yaw Sharpmane in Mulgore (46.9, 59.7). Check for a follow-up.
]=]},
[6067]={id=6067,class="hunter",name="The Hunter's Path",level=10,races=" tauren ",prev=0,live=false,group=false,others={6065,6066},links={6061},zone="Durotar",npc="Thotar",source=[=[format 2
names
  quest 6067 "The Hunter's Path"
guide spf-class-6067
title: Class / The Hunter's Path (#6067)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6067a
  goto "Durotar" 51.9 43.5 radius=20 optional
  accept 6067
  note: Accept from Thotar in Durotar (51.9, 43.5). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6067c
  complete 6067
  note: Speak with Yaw Sharpmane in Bloodhoof Village.

step "TURN IN The Hunter's Path"
  label: cq6067t
  goto "Mulgore" 46.9 59.7 radius=20 optional
  turnin 6067
  note: Yaw Sharpmane in Mulgore (46.9, 59.7). Check for a follow-up.
]=]},
[6068]={id=6068,class="hunter",name="The Hunter's Path",level=10,races=" orc troll ",prev=0,live=false,group=false,others={6069,6070},links={6062},zone="Orgrimmar",npc="Sian'dur",source=[=[format 2
names
  quest 6068 "The Hunter's Path"
guide spf-class-6068
title: Class / The Hunter's Path (#6068)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6068a
  goto "Orgrimmar" 67.8 17.8 radius=20 optional
  accept 6068
  note: Accept from Sian'dur in Orgrimmar (67.8, 17.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6068c
  complete 6068
  note: Speak with Thotar at Razor Hill.

step "TURN IN The Hunter's Path"
  label: cq6068t
  goto "Durotar" 51.9 43.5 radius=20 optional
  turnin 6068
  note: Thotar in Durotar (51.9, 43.5). Check for a follow-up.
]=]},
[6069]={id=6069,class="hunter",name="The Hunter's Path",level=10,races=" orc troll ",prev=0,live=false,group=false,others={6068,6070},links={6062},zone="Durotar",npc="Kali Remik",source=[=[format 2
names
  quest 6069 "The Hunter's Path"
guide spf-class-6069
title: Class / The Hunter's Path (#6069)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6069a
  goto "Durotar" 6.2 74.2 radius=20 optional
  accept 6069
  note: Accept from Kali Remik in Durotar (6.2, 74.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6069c
  complete 6069
  note: Speak with Thotar at Razor Hill.

step "TURN IN The Hunter's Path"
  label: cq6069t
  goto "Durotar" 51.9 43.5 radius=20 optional
  turnin 6069
  note: Thotar in Durotar (51.9, 43.5). Check for a follow-up.
]=]},
[6070]={id=6070,class="hunter",name="The Hunter's Path",level=10,races=" orc troll ",prev=0,live=false,group=false,others={6068,6069},links={6062},zone="Thunder Bluff",npc="Kary Thunderhorn",source=[=[format 2
names
  quest 6070 "The Hunter's Path"
guide spf-class-6070
title: Class / The Hunter's Path (#6070)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6070a
  goto "Thunder Bluff" 58.4 88.0 radius=20 optional
  accept 6070
  note: Accept from Kary Thunderhorn in Thunder Bluff (58.4, 88.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6070c
  complete 6070
  note: Speak with Thotar at Razor Hill.

step "TURN IN The Hunter's Path"
  label: cq6070t
  goto "Durotar" 51.9 43.5 radius=20 optional
  turnin 6070
  note: Thotar in Durotar (51.9, 43.5). Check for a follow-up.
]=]},
[6071]={id=6071,class="hunter",name="The Hunter's Path",level=10,races=" nightelf ",prev=0,live=false,group=false,others={6072,6073,6721,6722},links={6063},zone="Darnassus",npc="Jocaste",source=[=[format 2
names
  quest 6071 "The Hunter's Path"
guide spf-class-6071
title: Class / The Hunter's Path (#6071)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6071a
  goto "Darnassus" 40.2 8.8 radius=20 optional
  accept 6071
  note: Accept from Jocaste in Darnassus (40.2, 8.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6071c
  complete 6071
  note: Speak with Dazalar in Dolanaar.

step "TURN IN The Hunter's Path"
  label: cq6071t
  goto "Teldrassil" 56.7 59.5 radius=20 optional
  turnin 6071
  note: Dazalar in Teldrassil (56.7, 59.5). Check for a follow-up.
]=]},
[6072]={id=6072,class="hunter",name="The Hunter's Path",level=10,races=" nightelf ",prev=0,live=false,group=false,others={6071,6073,6721,6722},links={6063},zone="Teldrassil",npc="Ayanna Everstride",source=[=[format 2
names
  quest 6072 "The Hunter's Path"
guide spf-class-6072
title: Class / The Hunter's Path (#6072)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6072a
  goto "Teldrassil" 58.7 40.5 radius=20 optional
  accept 6072
  note: Accept from Ayanna Everstride in Teldrassil (58.7, 40.5). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6072c
  complete 6072
  note: Speak with Dazalar in Dolanaar.

step "TURN IN The Hunter's Path"
  label: cq6072t
  goto "Teldrassil" 56.7 59.5 radius=20 optional
  turnin 6072
  note: Dazalar in Teldrassil (56.7, 59.5). Check for a follow-up.
]=]},
[6073]={id=6073,class="hunter",name="The Hunter's Path",level=10,races="  ",prev=0,live=true,group=false,others={6071,6072,6721,6722},links={6063},zone="",npc="Einris Brightspear",source=[=[format 2
names
  quest 6073 "The Hunter's Path"
guide spf-class-6073
title: Class / The Hunter's Path (#6073)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6073a
  accept 6073
  note: Accept from Einris Brightspear. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6073c
  complete 6073
  note: Speak with Dazalar in Dolanaar.

step "TURN IN The Hunter's Path"
  label: cq6073t
  turnin 6073
  note: Dazalar. Check for a follow-up.
]=]},
[6074]={id=6074,class="hunter",name="The Hunter's Path",level=10,races=" dwarf ",prev=0,live=false,group=false,others={6075,6076},links={6064},zone="Ironforge",npc="Olmin Burningbeard",source=[=[format 2
names
  quest 6074 "The Hunter's Path"
guide spf-class-6074
title: Class / The Hunter's Path (#6074)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6074a
  goto "Ironforge" 70.0 84.6 radius=20 optional
  accept 6074
  note: Accept from Olmin Burningbeard in Ironforge (70.0, 84.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6074c
  complete 6074
  note: Speak with Grif Wildheart in Kharanos.

step "TURN IN The Hunter's Path"
  label: cq6074t
  goto "Dun Morogh" 45.8 53.0 radius=20 optional
  turnin 6074
  note: Grif Wildheart in Dun Morogh (45.8, 53.0). Check for a follow-up.
]=]},
[6075]={id=6075,class="hunter",name="The Hunter's Path",level=10,races=" dwarf ",prev=0,live=false,group=false,others={6074,6076},links={6064},zone="Dun Morogh",npc="Tristane Shadowstone",source=[=[format 2
names
  quest 6075 "The Hunter's Path"
guide spf-class-6075
title: Class / The Hunter's Path (#6075)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6075a
  goto "Dun Morogh" 30.6 45.4 radius=20 optional
  accept 6075
  note: Accept from Tristane Shadowstone in Dun Morogh (30.6, 45.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6075c
  complete 6075
  note: Speak with Grif Wildheart in Kharanos.

step "TURN IN The Hunter's Path"
  label: cq6075t
  goto "Dun Morogh" 45.8 53.0 radius=20 optional
  turnin 6075
  note: Grif Wildheart in Dun Morogh (45.8, 53.0). Check for a follow-up.
]=]},
[6076]={id=6076,class="hunter",name="The Hunter's Path",level=10,races=" dwarf ",prev=0,live=false,group=false,others={6074,6075},links={6064},zone="Stormwind City",npc="Einris Brightspear",source=[=[format 2
names
  quest 6076 "The Hunter's Path"
guide spf-class-6076
title: Class / The Hunter's Path (#6076)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6076a
  goto "Stormwind City" 67.6 36.4 radius=20 optional
  accept 6076
  note: Accept from Einris Brightspear in Stormwind City (67.6, 36.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6076c
  complete 6076
  note: Speak with Grif Wildheart in Kharanos.

step "TURN IN The Hunter's Path"
  label: cq6076t
  goto "Dun Morogh" 45.8 53.0 radius=20 optional
  turnin 6076
  note: Grif Wildheart in Dun Morogh (45.8, 53.0). Check for a follow-up.
]=]},
[6081]={id=6081,class="hunter",name="Training the Beast",level=10,races=" orc troll ",prev=6082,live=false,group=false,others={},links={},zone="Durotar",npc="Thotar",source=[=[format 2
names
  quest 6081 "Training the Beast"
guide spf-class-6081
title: Class / Training the Beast (#6081)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Training the Beast"
  label: cq6081a
  goto "Durotar" 51.8 43.4 radius=20 optional
  accept 6081
  note: Accept from Thotar in Durotar (51.8, 43.4). Confirm the offer before accepting.

step "COMPLETE Training the Beast"
  label: cq6081c
  complete 6081
  note: Speak with Ormak Grimshot in Orgrimmar.

step "TURN IN Training the Beast"
  label: cq6081t
  goto "Orgrimmar" 66.1 18.5 radius=20 optional
  turnin 6081
  note: Ormak Grimshot in Orgrimmar (66.1, 18.5). Check for a follow-up.
]=]},
[6082]={id=6082,class="hunter",name="Taming the Beast",level=10,races=" orc troll ",prev=6083,live=false,group=false,others={},links={6081},zone="Durotar",npc="Thotar",source=[=[format 2
names
  quest 6082 "Taming the Beast"
guide spf-class-6082
title: Class / Taming the Beast (#6082)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq6082a
  goto "Durotar" 51.8 43.4 radius=20 optional
  accept 6082
  note: Accept from Thotar in Durotar (51.8, 43.4). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq6082c
  goto "Durotar" 54.80 36.94 radius=20 optional
  complete 6082
  note: Use the Taming Rod to tame an Armored Scorpid. Practice your skills, then return to Thotar at Razor Hill.  Quest item #15920.

step "TURN IN Taming the Beast"
  label: cq6082t
  goto "Durotar" 51.9 43.5 radius=20 optional
  turnin 6082
  note: Thotar in Durotar (51.9, 43.5). Check for a follow-up.
]=]},
[6083]={id=6083,class="hunter",name="Taming the Beast",level=10,races=" orc troll ",prev=6062,live=false,group=false,others={},links={6082},zone="Durotar",npc="Thotar",source=[=[format 2
names
  quest 6083 "Taming the Beast"
guide spf-class-6083
title: Class / Taming the Beast (#6083)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq6083a
  goto "Durotar" 51.8 43.4 radius=20 optional
  accept 6083
  note: Accept from Thotar in Durotar (51.8, 43.4). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq6083c
  goto "Durotar" 62.01 79.27 radius=20 optional
  complete 6083
  note: Use the Taming Rod to tame a Surf Crawler. Practice your skills, then return the Taming Rod to Thotar at Razor Hill.  Quest item #15919.

step "TURN IN Taming the Beast"
  label: cq6083t
  goto "Durotar" 51.9 43.5 radius=20 optional
  turnin 6083
  note: Thotar in Durotar (51.9, 43.5). Check for a follow-up.
]=]},
[6084]={id=6084,class="hunter",name="Taming the Beast",level=10,races=" dwarf ",prev=6064,live=false,group=false,others={},links={6085},zone="Dun Morogh",npc="Grif Wildheart",source=[=[format 2
names
  quest 6084 "Taming the Beast"
guide spf-class-6084
title: Class / Taming the Beast (#6084)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq6084a
  goto "Dun Morogh" 45.8 53.0 radius=20 optional
  accept 6084
  note: Accept from Grif Wildheart in Dun Morogh (45.8, 53.0). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq6084c
  goto "Dun Morogh" 34.60 47.08 radius=20 optional
  complete 6084
  note: Use the Taming Rod to tame a Snow Leopard. Practice your skills, then return to Grif Wildheart in Kharanos.  Quest item #15913.

step "TURN IN Taming the Beast"
  label: cq6084t
  goto "Dun Morogh" 45.8 53.0 radius=20 optional
  turnin 6084
  note: Grif Wildheart in Dun Morogh (45.8, 53.0). Check for a follow-up.
]=]},
[6085]={id=6085,class="hunter",name="Taming the Beast",level=10,races=" dwarf ",prev=6084,live=false,group=false,others={},links={6086},zone="Dun Morogh",npc="Grif Wildheart",source=[=[format 2
names
  quest 6085 "Taming the Beast"
guide spf-class-6085
title: Class / Taming the Beast (#6085)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq6085a
  goto "Dun Morogh" 45.8 53.0 radius=20 optional
  accept 6085
  note: Accept from Grif Wildheart in Dun Morogh (45.8, 53.0). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq6085c
  goto "Dun Morogh" 31.70 38.78 radius=20 optional
  complete 6085
  note: Use the Taming Rod to tame an Ice Claw Bear. Practice your skills, then return the Taming Rod to Grif Wildheart in Kharanos.  Quest item #15908.

step "TURN IN Taming the Beast"
  label: cq6085t
  goto "Dun Morogh" 45.8 53.0 radius=20 optional
  turnin 6085
  note: Grif Wildheart in Dun Morogh (45.8, 53.0). Check for a follow-up.
]=]},
[6086]={id=6086,class="hunter",name="Training the Beast",level=10,races=" dwarf ",prev=6085,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Grif Wildheart",source=[=[format 2
names
  quest 6086 "Training the Beast"
guide spf-class-6086
title: Class / Training the Beast (#6086)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Training the Beast"
  label: cq6086a
  goto "Dun Morogh" 45.8 53.0 radius=20 optional
  accept 6086
  note: Accept from Grif Wildheart in Dun Morogh (45.8, 53.0). Confirm the offer before accepting.

step "COMPLETE Training the Beast"
  label: cq6086c
  complete 6086
  note: Speak with Belia Thundergranite in Ironforge.

step "TURN IN Training the Beast"
  label: cq6086t
  goto "Ironforge" 70.9 85.8 radius=20 optional
  turnin 6086
  note: Belia Thundergranite in Ironforge (70.9, 85.8). Check for a follow-up.
]=]},
[6087]={id=6087,class="hunter",name="Taming the Beast",level=10,races=" tauren ",prev=6061,live=false,group=false,others={},links={6088},zone="Mulgore",npc="Yaw Sharpmane",source=[=[format 2
names
  quest 6087 "Taming the Beast"
guide spf-class-6087
title: Class / Taming the Beast (#6087)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq6087a
  goto "Mulgore" 47.8 55.6 radius=20 optional
  accept 6087
  note: Accept from Yaw Sharpmane in Mulgore (47.8, 55.6). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq6087c
  goto "Mulgore" 44.39 53.74 radius=20 optional
  complete 6087
  note: Use the Taming Rod to tame a Prairie Stalker. Practice your skills, then return the Taming Rod to Yaw Sharpmane in Bloodhoof Village.  Quest item #15915.

step "TURN IN Taming the Beast"
  label: cq6087t
  goto "Mulgore" 46.9 59.7 radius=20 optional
  turnin 6087
  note: Yaw Sharpmane in Mulgore (46.9, 59.7). Check for a follow-up.
]=]},
[6088]={id=6088,class="hunter",name="Taming the Beast",level=10,races=" tauren ",prev=6087,live=false,group=false,others={},links={6089},zone="Mulgore",npc="Yaw Sharpmane",source=[=[format 2
names
  quest 6088 "Taming the Beast"
guide spf-class-6088
title: Class / Taming the Beast (#6088)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq6088a
  goto "Mulgore" 47.8 55.6 radius=20 optional
  accept 6088
  note: Accept from Yaw Sharpmane in Mulgore (47.8, 55.6). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq6088c
  goto "Mulgore" 43.19 52.22 radius=20 optional
  complete 6088
  note: Use the Taming Rod to tame a Swoop. Practice your skills, then return the Taming Rod to Yaw Sharpmane in Bloodhoof Village.  Quest item #15916.

step "TURN IN Taming the Beast"
  label: cq6088t
  goto "Mulgore" 46.9 59.7 radius=20 optional
  turnin 6088
  note: Yaw Sharpmane in Mulgore (46.9, 59.7). Check for a follow-up.
]=]},
[6089]={id=6089,class="hunter",name="Training the Beast",level=10,races=" tauren ",prev=6088,live=false,group=false,others={},links={},zone="Mulgore",npc="Yaw Sharpmane",source=[=[format 2
names
  quest 6089 "Training the Beast"
guide spf-class-6089
title: Class / Training the Beast (#6089)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Training the Beast"
  label: cq6089a
  goto "Mulgore" 47.8 55.6 radius=20 optional
  accept 6089
  note: Accept from Yaw Sharpmane in Mulgore (47.8, 55.6). Confirm the offer before accepting.

step "COMPLETE Training the Beast"
  label: cq6089c
  complete 6089
  note: Speak with Holt Thunderhorn on Hunter Rise in Thunder Bluff.

step "TURN IN Training the Beast"
  label: cq6089t
  goto "Thunder Bluff" 57.3 89.8 radius=20 optional
  turnin 6089
  note: Holt Thunderhorn in Thunder Bluff (57.3, 89.8). Check for a follow-up.
]=]},
[6101]={id=6101,class="hunter",name="Taming the Beast",level=10,races=" nightelf ",prev=6063,live=false,group=false,others={},links={6102},zone="Teldrassil",npc="Dazalar",source=[=[format 2
names
  quest 6101 "Taming the Beast"
guide spf-class-6101
title: Class / Taming the Beast (#6101)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq6101a
  goto "Teldrassil" 56.6 59.6 radius=20 optional
  accept 6101
  note: Accept from Dazalar in Teldrassil (56.6, 59.6). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq6101c
  goto "Teldrassil" 56.9 73.5 radius=20 optional
  complete 6101
  note: Use the Taming Rod to tame a Nightsaber Stalker. Practice your skills, then return the Taming Rod to Dazalar in Dolanaar.  Quest item #15922.

step "TURN IN Taming the Beast"
  label: cq6101t
  goto "Teldrassil" 56.7 59.5 radius=20 optional
  turnin 6101
  note: Dazalar in Teldrassil (56.7, 59.5). Check for a follow-up.
]=]},
[6102]={id=6102,class="hunter",name="Taming the Beast",level=10,races=" nightelf ",prev=6101,live=false,group=false,others={},links={6103},zone="Teldrassil",npc="Dazalar",source=[=[format 2
names
  quest 6102 "Taming the Beast"
guide spf-class-6102
title: Class / Taming the Beast (#6102)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq6102a
  goto "Teldrassil" 56.6 59.6 radius=20 optional
  accept 6102
  note: Accept from Dazalar in Teldrassil (56.6, 59.6). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq6102c
  goto "Teldrassil" 64.5 67.2 radius=20 optional
  complete 6102
  note: Use the Taming Rod to tame a Strigid Screecher. Practice your skills, then return the Taming Rod to Dazalar in Dolanaar.  Quest item #15923.

step "TURN IN Taming the Beast"
  label: cq6102t
  goto "Teldrassil" 56.7 59.5 radius=20 optional
  turnin 6102
  note: Dazalar in Teldrassil (56.7, 59.5). Check for a follow-up.
]=]},
[6103]={id=6103,class="hunter",name="Training the Beast",level=10,races=" nightelf ",prev=6102,live=false,group=false,others={},links={},zone="Teldrassil",npc="Dazalar",source=[=[format 2
names
  quest 6103 "Training the Beast"
guide spf-class-6103
title: Class / Training the Beast (#6103)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Training the Beast"
  label: cq6103a
  goto "Teldrassil" 56.6 59.6 radius=20 optional
  accept 6103
  note: Accept from Dazalar in Teldrassil (56.6, 59.6). Confirm the offer before accepting.

step "COMPLETE Training the Beast"
  label: cq6103c
  complete 6103
  note: Speak to Jocaste in the Cenarion Enclave, in Darnassus.

step "TURN IN Training the Beast"
  label: cq6103t
  goto "Darnassus" 40.4 8.6 radius=20 optional
  turnin 6103
  note: Jocaste in Darnassus (40.4, 8.6). Check for a follow-up.
]=]},
[6121]={id=6121,class="druid",name="Lessons Anew",level=14,races=" nightelf ",prev=0,live=false,group=false,others={},links={6122},zone="Darnassus",npc="Mathrengyl Bearwalker",source=[=[format 2
names
  quest 6121 "Lessons Anew"
guide spf-class-6121
title: Class / Lessons Anew (#6121)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Lessons Anew"
  label: cq6121a
  goto "Darnassus" 35.2 8.0 radius=20 optional
  accept 6121
  note: Accept from Mathrengyl Bearwalker in Darnassus (35.2, 8.0). Confirm the offer before accepting.

step "COMPLETE Lessons Anew"
  label: cq6121c
  complete 6121
  note: Travel to Moonglade and speak with Dendrite Starblaze in the village of Nighthaven.

step "TURN IN Lessons Anew"
  label: cq6121t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 6121
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[6122]={id=6122,class="druid",name="The Principal Source",level=14,races=" nightelf ",prev=6121,live=false,group=false,others={},links={6123},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 6122 "The Principal Source"
guide spf-class-6122
title: Class / The Principal Source (#6122)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Principal Source"
  label: cq6122a
  goto "Moonglade" 56.2 30.4 radius=20 optional
  accept 6122
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.4). Confirm the offer before accepting.

step "COMPLETE The Principal Source"
  label: cq6122c
  goto "Darkshore" 54.85 33.21 radius=20 optional
  collect 15845 count=1 for=6122
  complete 6122
  note: Use the Empty Cliffspring Falls Sampler to draw a sample of water from the mouth of the cave by the falls. Deliver the Filled Cliffspring Falls Sampler to Alanndarian Nightsong in Auberdine, Darkshore.  Quest item #15844.

step "TURN IN The Principal Source"
  label: cq6122t
  goto "Darkshore" 37.7 40.7 radius=20 optional
  turnin 6122
  note: Alanndarian Nightsong in Darkshore (37.7, 40.7). Check for a follow-up.
]=]},
[6123]={id=6123,class="druid",name="Gathering the Cure",level=14,races=" nightelf ",prev=6122,live=false,group=false,others={},links={6124},zone="Darkshore",npc="Alanndarian Nightsong",source=[=[format 2
names
  quest 6123 "Gathering the Cure"
guide spf-class-6123
title: Class / Gathering the Cure (#6123)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Gathering the Cure"
  label: cq6123a
  goto "Darkshore" 37.6 40.6 radius=20 optional
  accept 6123
  note: Accept from Alanndarian Nightsong in Darkshore (37.6, 40.6). Confirm the offer before accepting.

step "COMPLETE Gathering the Cure"
  label: cq6123c
  collect 2449 count=5 for=6123
  collect 15851 count=12 for=6123
  complete 6123
  note: Bring 5 Earthroot and 12 Lunar Funguses to Alanndarian Nightsong in Auberdine so she may make a curative salve.

step "TURN IN Gathering the Cure"
  label: cq6123t
  goto "Darkshore" 37.7 40.7 radius=20 optional
  turnin 6123
  note: Alanndarian Nightsong in Darkshore (37.7, 40.7). Check for a follow-up.
]=]},
[6124]={id=6124,class="druid",name="Curing the Sick",level=14,races=" nightelf ",prev=6123,live=false,group=false,others={},links={6125},zone="Darkshore",npc="Alanndarian Nightsong",source=[=[format 2
names
  quest 6124 "Curing the Sick"
guide spf-class-6124
title: Class / Curing the Sick (#6124)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Curing the Sick"
  label: cq6124a
  goto "Darkshore" 37.6 40.6 radius=20 optional
  accept 6124
  note: Accept from Alanndarian Nightsong in Darkshore (37.6, 40.6). Confirm the offer before accepting.

step "COMPLETE Curing the Sick"
  label: cq6124c
  complete 6124
  note: Use the Curative Animal Salve on 10 Sickly Deer that are located throughout Darkshore; doing so should cure them. Sickly Deer have been reported starting south of the Cliffspring River to the north of Auberdine and extending all the way into southern Darkshore where the edge of Ashenvale begins. Sickly Deer cured x10.  Quest item #15826.

step "TURN IN Curing the Sick"
  label: cq6124t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 6124
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[6125]={id=6125,class="druid",name="Power over Poison",level=14,races=" nightelf ",prev=6124,live=false,group=false,others={},links={},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 6125 "Power over Poison"
guide spf-class-6125
title: Class / Power over Poison (#6125)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Power over Poison"
  label: cq6125a
  goto "Moonglade" 56.2 30.4 radius=20 optional
  accept 6125
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.4). Confirm the offer before accepting.

step "COMPLETE Power over Poison"
  label: cq6125c
  complete 6125
  note: Return to Mathrengyl Bearwalker in the Cenarion Enclave, Darnassus.

step "TURN IN Power over Poison"
  label: cq6125t
  goto "Darnassus" 35.4 8.4 radius=20 optional
  turnin 6125
  note: Mathrengyl Bearwalker in Darnassus (35.4, 8.4). Check for a follow-up.
]=]},
[6126]={id=6126,class="druid",name="Lessons Anew",level=14,races=" tauren ",prev=0,live=false,group=false,others={},links={6127},zone="Thunder Bluff",npc="Turak Runetotem",source=[=[format 2
names
  quest 6126 "Lessons Anew"
guide spf-class-6126
title: Class / Lessons Anew (#6126)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Lessons Anew"
  label: cq6126a
  goto "Thunder Bluff" 76.4 27.6 radius=20 optional
  accept 6126
  note: Accept from Turak Runetotem in Thunder Bluff (76.4, 27.6). Confirm the offer before accepting.

step "COMPLETE Lessons Anew"
  label: cq6126c
  complete 6126
  note: Travel to Moonglade and speak with Dendrite Starblaze in the village of Nighthaven.

step "TURN IN Lessons Anew"
  label: cq6126t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 6126
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[6127]={id=6127,class="druid",name="The Principal Source",level=14,races=" tauren ",prev=6126,live=false,group=false,others={},links={6128},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 6127 "The Principal Source"
guide spf-class-6127
title: Class / The Principal Source (#6127)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Principal Source"
  label: cq6127a
  goto "Moonglade" 56.2 30.4 radius=20 optional
  accept 6127
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.4). Confirm the offer before accepting.

step "COMPLETE The Principal Source"
  label: cq6127c
  goto "The Barrens" 48.40 18.90 radius=20 optional
  collect 15843 count=1 for=6127
  complete 6127
  note: Use the Empty Dreadmist Peak Sampler to draw a sample of water from a pool at the top of the peak. Deliver the Filled Dreadmist Peak Sampler to Tonga Runetotem at the Crossroads, Barrens.  Quest item #15842.

step "TURN IN The Principal Source"
  label: cq6127t
  goto "The Barrens" 52.3 31.9 radius=20 optional
  turnin 6127
  note: Tonga Runetotem in The Barrens (52.3, 31.9). Check for a follow-up.
]=]},
[6128]={id=6128,class="druid",name="Gathering the Cure",level=14,races=" tauren ",prev=6127,live=false,group=false,others={},links={6129},zone="The Barrens",npc="Tonga Runetotem",source=[=[format 2
names
  quest 6128 "Gathering the Cure"
guide spf-class-6128
title: Class / Gathering the Cure (#6128)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Gathering the Cure"
  label: cq6128a
  goto "The Barrens" 52.2 31.8 radius=20 optional
  accept 6128
  note: Accept from Tonga Runetotem in The Barrens (52.2, 31.8). Confirm the offer before accepting.

step "COMPLETE Gathering the Cure"
  label: cq6128c
  collect 2449 count=5 for=6128
  collect 15852 count=5 for=6128
  complete 6128
  note: Bring 5 Earthroot and 5 Kodo Horns to Tonga Runetotem at the Crossroads so he may make a curative salve.

step "TURN IN Gathering the Cure"
  label: cq6128t
  goto "The Barrens" 52.3 31.9 radius=20 optional
  turnin 6128
  note: Tonga Runetotem in The Barrens (52.3, 31.9). Check for a follow-up.
]=]},
[6129]={id=6129,class="druid",name="Curing the Sick",level=14,races=" tauren ",prev=6128,live=false,group=false,others={},links={6130},zone="The Barrens",npc="Tonga Runetotem",source=[=[format 2
names
  quest 6129 "Curing the Sick"
guide spf-class-6129
title: Class / Curing the Sick (#6129)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Curing the Sick"
  label: cq6129a
  goto "The Barrens" 52.2 31.8 radius=20 optional
  accept 6129
  note: Accept from Tonga Runetotem in The Barrens (52.2, 31.8). Confirm the offer before accepting.

step "COMPLETE Curing the Sick"
  label: cq6129c
  complete 6129
  note: Use the Curative Animal Salve on 10 Sickly Gazelles that are located throughout the northern part of the Barrens; doing so should cure them. Sickly Gazelles have been reported north of the east-west road that runs through the Crossroads. Sickly Gazelle cured x10.  Quest item #15826.

step "TURN IN Curing the Sick"
  label: cq6129t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 6129
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[6130]={id=6130,class="druid",name="Power over Poison",level=14,races=" tauren ",prev=6129,live=false,group=false,others={},links={},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 6130 "Power over Poison"
guide spf-class-6130
title: Class / Power over Poison (#6130)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Power over Poison"
  label: cq6130a
  goto "Moonglade" 56.2 30.4 radius=20 optional
  accept 6130
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.4). Confirm the offer before accepting.

step "COMPLETE Power over Poison"
  label: cq6130c
  complete 6130
  note: Return to Turak Runetotem on the Elder Rise, Thunder Bluff.

step "TURN IN Power over Poison"
  label: cq6130t
  goto "Thunder Bluff" 76.5 27.2 radius=20 optional
  turnin 6130
  note: Turak Runetotem in Thunder Bluff (76.5, 27.2). Check for a follow-up.
]=]},
[6681]={id=6681,class="rogue",name="The Manor, Ravenholdt",level=24,races=" dwarf gnome human nightelf orc skyborneA skyborneH troll undead ",prev=0,live=true,group=false,others={},links={6701,96779},zone="",npc="",source=[=[format 2
names
  quest 6681 "The Manor, Ravenholdt"
guide spf-class-6681
title: Class / The Manor, Ravenholdt (#6681)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Manor, Ravenholdt"
  label: cq6681a
  accept 6681
  note: Check your quest item or the live offer.. Confirm the offer before accepting.

step "COMPLETE The Manor, Ravenholdt"
  label: cq6681c
  complete 6681
  note: Take the Seal of Ravenholdt to Fahrad at Ravenholdt Manor, hidden away in the hills of Hillsbrad. Your cunning will be tested along the way. Be prepared. Rite of Cunning x1.  Quest item #17125.

step "TURN IN The Manor, Ravenholdt"
  label: cq6681t
  goto "Alterac Mountains" 84.5 80.3 radius=20 optional
  turnin 6681
  note: Fahrad in Alterac Mountains (84.5, 80.3). Check for a follow-up.
]=]},
[6701]={id=6701,class="rogue",name="Syndicate Emblems",level=24,races=" dwarf gnome human nightelf orc skyborneA skyborneH troll undead ",prev=6681,live=true,group=false,others={},links={},zone="Alterac Mountains",npc="Ravenholdt Guard",source=[=[format 2
names
  quest 6701 "Syndicate Emblems"
guide spf-class-6701
title: Class / Syndicate Emblems (#6701)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Syndicate Emblems"
  label: cq6701a
  goto "Alterac Mountains" 85.2 79.4 radius=20 optional
  accept 6701
  note: Accept from Ravenholdt Guard in Alterac Mountains (85.2, 79.4). Confirm the offer before accepting.

step "COMPLETE Syndicate Emblems"
  label: cq6701c
  collect 17124 count=1 for=6701
  complete 6701
  note: Check the live quest text for instructions.

step "TURN IN Syndicate Emblems"
  label: cq6701t
  goto "Alterac Mountains" 81.5 76.9 radius=20 optional
  turnin 6701
  note: Ravenholdt Guard in Alterac Mountains (81.5, 76.9). Check for a follow-up.
]=]},
[6721]={id=6721,class="hunter",name="The Hunter's Path",level=10,races=" nightelf ",prev=0,live=false,group=false,others={6071,6072,6073,6722},links={6063},zone="Ironforge",npc="Regnus Thundergranite",source=[=[format 2
names
  quest 6721 "The Hunter's Path"
guide spf-class-6721
title: Class / The Hunter's Path (#6721)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6721a
  goto "Ironforge" 69.8 83.6 radius=20 optional
  accept 6721
  note: Accept from Regnus Thundergranite in Ironforge (69.8, 83.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6721c
  complete 6721
  note: Speak with Dazalar in Dolanaar.

step "TURN IN The Hunter's Path"
  label: cq6721t
  goto "Teldrassil" 56.7 59.5 radius=20 optional
  turnin 6721
  note: Dazalar in Teldrassil (56.7, 59.5). Check for a follow-up.
]=]},
[6722]={id=6722,class="hunter",name="The Hunter's Path",level=10,races=" nightelf ",prev=0,live=false,group=false,others={6071,6072,6073,6721},links={6063},zone="Dun Morogh",npc="Grif Wildheart",source=[=[format 2
names
  quest 6722 "The Hunter's Path"
guide spf-class-6722
title: Class / The Hunter's Path (#6722)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Path"
  label: cq6722a
  goto "Dun Morogh" 45.8 53.0 radius=20 optional
  accept 6722
  note: Accept from Grif Wildheart in Dun Morogh (45.8, 53.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Hunter's Path"
  label: cq6722c
  complete 6722
  note: Speak with Dazalar in Dolanaar.

step "TURN IN The Hunter's Path"
  label: cq6722t
  goto "Teldrassil" 56.7 59.5 radius=20 optional
  turnin 6722
  note: Dazalar in Teldrassil (56.7, 59.5). Check for a follow-up.
]=]},
[7463]={id=7463,class="mage",name="Arcane Refreshment",level=0,races="  ",prev=0,live=true,group=true,others={},links={},zone="",npc="Lorekeeper Lydros",source=[=[format 2
names
  quest 7463 "Arcane Refreshment"
guide spf-class-7463
title: Class / Arcane Refreshment (#7463)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Arcane Refreshment"
  label: cq7463a
  accept 7463
  note: Accept from Lorekeeper Lydros. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Arcane Refreshment"
  label: cq7463c
  collect 18299 count=1 for=7463
  complete 7463
  note: Group, elite or instance quest. Travel to the Warpwood Quarter of Dire Maul and slay the water elemental, Hydrospawn. Return to Lorekeeper Lydros in the Athenaeum with the Hydrospawn Essence.

step "TURN IN Arcane Refreshment"
  label: cq7463t
  turnin 7463
  note: Lorekeeper Lydros. Check for a follow-up.
]=]},
[7498]={id=7498,class="rogue",name="Garona: A Study on Stealth and Treachery",level=0,races="  ",prev=0,live=true,group=true,others={},links={},zone="",npc="",source=[=[format 2
names
  quest 7498 "Garona: A Study on Stealth and Treachery"
guide spf-class-7498
title: Class / Garona: A Study on Stealth and Treachery (#7498)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Garona: A Study on Stealth and Treachery"
  label: cq7498a
  accept 7498
  note: Check your quest item or the live offer.. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Garona: A Study on Stealth and Treachery"
  label: cq7498c
  complete 7498
  note: Group, elite or instance quest. Return the book to its rightful owners.  Quest item #18356.

step "TURN IN Garona: A Study on Stealth and Treachery"
  label: cq7498t
  turnin 7498
  note: Lorekeeper Kildrath. Check for a follow-up.
]=]},
[7499]={id=7499,class="warrior",name="Codex of Defense",level=0,races="  ",prev=0,live=true,group=true,others={},links={},zone="",npc="",source=[=[format 2
names
  quest 7499 "Codex of Defense"
guide spf-class-7499
title: Class / Codex of Defense (#7499)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Codex of Defense"
  label: cq7499a
  accept 7499
  note: Check your quest item or the live offer.. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Codex of Defense"
  label: cq7499c
  complete 7499
  note: Group, elite or instance quest. Return the book to its rightful owners.  Quest item #18357.

step "TURN IN Codex of Defense"
  label: cq7499t
  turnin 7499
  note: Lorekeeper Kildrath. Check for a follow-up.
]=]},
[7500]={id=7500,class="mage",name="The Arcanist's Cookbook",level=0,races="  ",prev=0,live=true,group=true,others={},links={},zone="",npc="",source=[=[format 2
names
  quest 7500 "The Arcanist's Cookbook"
guide spf-class-7500
title: Class / The Arcanist's Cookbook (#7500)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Arcanist's Cookbook"
  label: cq7500a
  accept 7500
  note: Check your quest item or the live offer.. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Arcanist's Cookbook"
  label: cq7500c
  complete 7500
  note: Group, elite or instance quest. Return the book to its rightful owners.  Quest item #18358.

step "TURN IN The Arcanist's Cookbook"
  label: cq7500t
  turnin 7500
  note: Lorekeeper Kildrath. Check for a follow-up.
]=]},
[7501]={id=7501,class="paladin",name="The Light and How To Swing It",level=0,races="  ",prev=0,live=true,group=true,others={},links={},zone="",npc="",source=[=[format 2
names
  quest 7501 "The Light and How To Swing It"
guide spf-class-7501
title: Class / The Light and How To Swing It (#7501)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Light and How To Swing It"
  label: cq7501a
  accept 7501
  note: Check your quest item or the live offer.. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Light and How To Swing It"
  label: cq7501c
  complete 7501
  note: Group, elite or instance quest. Return the book to its rightful owners.  Quest item #18359.

step "TURN IN The Light and How To Swing It"
  label: cq7501t
  turnin 7501
  note: Lorekeeper Mykos. Check for a follow-up.
]=]},
[7502]={id=7502,class="warlock",name="Harnessing Shadows",level=0,races="  ",prev=0,live=true,group=true,others={},links={},zone="",npc="",source=[=[format 2
names
  quest 7502 "Harnessing Shadows"
guide spf-class-7502
title: Class / Harnessing Shadows (#7502)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Harnessing Shadows"
  label: cq7502a
  accept 7502
  note: Check your quest item or the live offer.. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Harnessing Shadows"
  label: cq7502c
  complete 7502
  note: Group, elite or instance quest. Return the book to its rightful owners.  Quest item #18360.

step "TURN IN Harnessing Shadows"
  label: cq7502t
  turnin 7502
  note: Lorekeeper Mykos. Check for a follow-up.
]=]},
[7503]={id=7503,class="hunter",name="The Greatest Race of Hunters",level=0,races="  ",prev=0,live=true,group=true,others={},links={},zone="",npc="",source=[=[format 2
names
  quest 7503 "The Greatest Race of Hunters"
guide spf-class-7503
title: Class / The Greatest Race of Hunters (#7503)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Greatest Race of Hunters"
  label: cq7503a
  accept 7503
  note: Check your quest item or the live offer.. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Greatest Race of Hunters"
  label: cq7503c
  complete 7503
  note: Group, elite or instance quest. Return the book to its rightful owners.  Quest item #18361.

step "TURN IN The Greatest Race of Hunters"
  label: cq7503t
  turnin 7503
  note: Lorekeeper Mykos. Check for a follow-up.
]=]},
[7504]={id=7504,class="priest",name="Holy Bologna: What the Light Won't Tell You",level=0,races="  ",prev=0,live=true,group=true,others={},links={},zone="",npc="",source=[=[format 2
names
  quest 7504 "Holy Bologna: What the Light Won't Tell You"
guide spf-class-7504
title: Class / Holy Bologna: What the Light Won't Tell You (#7504)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Holy Bologna: What the Light Won't Tell You"
  label: cq7504a
  accept 7504
  note: Check your quest item or the live offer.. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Holy Bologna: What the Light Won't Tell You"
  label: cq7504c
  complete 7504
  note: Group, elite or instance quest. Return the book to its rightful owners.  Quest item #18362.

step "TURN IN Holy Bologna: What the Light Won't Tell You"
  label: cq7504t
  turnin 7504
  note: Lorekeeper Javon. Check for a follow-up.
]=]},
[7505]={id=7505,class="shaman",name="Frost Shock and You",level=0,races="  ",prev=0,live=true,group=true,others={},links={},zone="",npc="",source=[=[format 2
names
  quest 7505 "Frost Shock and You"
guide spf-class-7505
title: Class / Frost Shock and You (#7505)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Frost Shock and You"
  label: cq7505a
  accept 7505
  note: Check your quest item or the live offer.. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Frost Shock and You"
  label: cq7505c
  complete 7505
  note: Group, elite or instance quest. Return the book to its rightful owners.  Quest item #18363.

step "TURN IN Frost Shock and You"
  label: cq7505t
  turnin 7505
  note: Lorekeeper Javon. Check for a follow-up.
]=]},
[7506]={id=7506,class="druid",name="The Emerald Dream...",level=0,races="  ",prev=0,live=true,group=true,others={},links={},zone="",npc="",source=[=[format 2
names
  quest 7506 "The Emerald Dream..."
guide spf-class-7506
title: Class / The Emerald Dream... (#7506)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Emerald Dream..."
  label: cq7506a
  accept 7506
  note: Check your quest item or the live offer.. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Emerald Dream..."
  label: cq7506c
  complete 7506
  note: Group, elite or instance quest. Return the book to its rightful owners.  Quest item #18364.

step "TURN IN The Emerald Dream..."
  label: cq7506t
  turnin 7506
  note: Lorekeeper Javon. Check for a follow-up.
]=]},
[7562]={id=7562,class="warlock",alternate={faction="horde",npc="Kurgul",zone="Orgrimmar",source=[=[format 2
names
  quest 7562 "Mor'zul Bloodbringer"
guide spf-class-7562
title: Class / Mor'zul Bloodbringer (#7562)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Mor'zul Bloodbringer"
  label: cq7562a
  accept 7562
  note: Accept from Kurgul in Orgrimmar (confirm location). Confirm the offer before accepting.

step "COMPLETE Mor'zul Bloodbringer"
  label: cq7562c
  complete 7562
  note: Speak with Mor'zul Bloodbringer in the Burning Steppes.

step "TURN IN Mor'zul Bloodbringer"
  label: cq7562t
  goto "Burning Steppes" 12.7 31.6 radius=20 optional
  turnin 7562
  note: Mor'zul Bloodbringer in Burning Steppes (12.7, 31.6). Check for a follow-up.
]=]},name="Mor'zul Bloodbringer",level=60,races=" gnome human orc undead ",prev=0,live=false,group=false,others={},links={7563},zone="Ironforge",npc="Jubahl Corpseseeker",source=[=[format 2
names
  quest 7562 "Mor'zul Bloodbringer"
guide spf-class-7562
title: Class / Mor'zul Bloodbringer (#7562)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Mor'zul Bloodbringer"
  label: cq7562a
  goto "Ironforge" 52.8 6.0 radius=20 optional
  accept 7562
  note: Accept from Jubahl Corpseseeker in Ironforge (52.8, 6.0). Confirm the offer before accepting.

step "COMPLETE Mor'zul Bloodbringer"
  label: cq7562c
  complete 7562
  note: Speak with Mor'zul Bloodbringer in the Burning Steppes.

step "TURN IN Mor'zul Bloodbringer"
  label: cq7562t
  goto "Burning Steppes" 12.7 31.6 radius=20 optional
  turnin 7562
  note: Mor'zul Bloodbringer in Burning Steppes (12.7, 31.6). Check for a follow-up.
]=]},
[7563]={id=7563,class="warlock",name="Rage of Blood",level=60,races=" gnome human orc undead ",prev=7562,live=false,group=false,others={},links={7564},zone="Burning Steppes",npc="Mor'zul Bloodbringer",source=[=[format 2
names
  quest 7563 "Rage of Blood"
guide spf-class-7563
title: Class / Rage of Blood (#7563)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Rage of Blood"
  label: cq7563a
  goto "Burning Steppes" 12.6 31.6 radius=20 optional
  accept 7563
  note: Accept from Mor'zul Bloodbringer in Burning Steppes (12.6, 31.6). Confirm the offer before accepting.

step "COMPLETE Rage of Blood"
  label: cq7563c
  collect 18590 count=30 for=7563
  complete 7563
  note: Bring 30 bottles of Raging Beast's Blood to Mor'zul Bloodbringer in the Burning Steppes.

step "TURN IN Rage of Blood"
  label: cq7563t
  goto "Burning Steppes" 12.7 31.6 radius=20 optional
  turnin 7563
  note: Mor'zul Bloodbringer in Burning Steppes (12.7, 31.6). Check for a follow-up.
]=]},
[7564]={id=7564,class="warlock",name="Wildeyes",level=60,races=" gnome human orc undead ",prev=7563,live=false,group=false,others={},links={7623,7626,7627,7628},zone="Burning Steppes",npc="Mor'zul Bloodbringer",source=[=[format 2
names
  quest 7564 "Wildeyes"
guide spf-class-7564
title: Class / Wildeyes (#7564)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Wildeyes"
  label: cq7564a
  goto "Burning Steppes" 12.6 31.6 radius=20 optional
  accept 7564
  note: Accept from Mor'zul Bloodbringer in Burning Steppes (12.6, 31.6). Confirm the offer before accepting.

step "COMPLETE Wildeyes"
  label: cq7564c
  complete 7564
  note: Bring the Case of Blood to Gorzeeki Wildeyes in the Burning Steppes.  Quest item #18591.

step "TURN IN Wildeyes"
  label: cq7564t
  goto "Burning Steppes" 12.4 31.6 radius=20 optional
  turnin 7564
  note: Gorzeeki Wildeyes in Burning Steppes (12.4, 31.6). Check for a follow-up.
]=]},
[7581]={id=7581,class="warlock",name="The Prison's Bindings",level=60,races=" gnome human orc undead ",prev=0,live=true,group=true,others={},links={7583},zone="Blasted Lands",npc="Daio the Decrepit",source=[=[format 2
names
  quest 7581 "The Prison's Bindings"
guide spf-class-7581
title: Class / The Prison's Bindings (#7581)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Prison's Bindings"
  label: cq7581a
  goto "Blasted Lands" 34.0 50.2 radius=20 optional
  accept 7581
  note: Accept from Daio the Decrepit in Blasted Lands (34.0, 50.2). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Prison's Bindings"
  label: cq7581c
  collect 18603 count=15 for=7581
  complete 7581
  note: Group, elite or instance quest. Travel to Dire Maul in Feralas and recover 15 Satyr Blood from the Wildspawn Satyr that inhabit the Warpwood Quarter. Return to Daio in the Tainted Scar when this is done.

step "TURN IN The Prison's Bindings"
  label: cq7581t
  goto "Blasted Lands" 34.1 50.1 radius=20 optional
  turnin 7581
  note: Daio the Decrepit in Blasted Lands (34.1, 50.1). Check for a follow-up.
]=]},
[7582]={id=7582,class="warlock",name="The Prison's Casing",level=60,races=" gnome human orc undead ",prev=0,live=true,group=true,others={},links={7583},zone="Blasted Lands",npc="Daio the Decrepit",source=[=[format 2
names
  quest 7582 "The Prison's Casing"
guide spf-class-7582
title: Class / The Prison's Casing (#7582)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Prison's Casing"
  label: cq7582a
  goto "Blasted Lands" 34.0 50.2 radius=20 optional
  accept 7582
  note: Accept from Daio the Decrepit in Blasted Lands (34.0, 50.2). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Prison's Casing"
  label: cq7582c
  collect 18604 count=5 for=7582
  complete 7582
  note: Group, elite or instance quest. Travel to Darkwhisper Gorge in Winterspring and recover 5 Tears of the Hederine from the Hederine demons that occupy the gorge. Return to Daio in the Tainted Scar when you have completed this task.

step "TURN IN The Prison's Casing"
  label: cq7582t
  goto "Blasted Lands" 34.1 50.1 radius=20 optional
  turnin 7582
  note: Daio the Decrepit in Blasted Lands (34.1, 50.1). Check for a follow-up.
]=]},
[7583]={id=7583,class="warlock",name="Suppression",level=60,races=" gnome human orc undead ",prev=0,live=true,group=true,others={},links={},zone="Blasted Lands",npc="Daio the Decrepit",source=[=[format 2
names
  quest 7583 "Suppression"
guide spf-class-7583
title: Class / Suppression (#7583)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Suppression"
  label: cq7583a
  goto "Blasted Lands" 34.0 50.2 radius=20 optional
  accept 7583
  note: Accept from Daio the Decrepit in Blasted Lands (34.0, 50.2). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Suppression"
  label: cq7583c
  collect 18605 count=1 for=7583
  complete 7583
  note: Group, elite or instance quest. Venture forth into the Tainted Scar and locate a Doomguard Commander. Use the Glowing Crystal Prison on the Doomguard Commander. Be prepared for a ferocious onslaught of attacks, as the demon attempts to escape capture. Should you succeed, return the Imprisoned Doomguard to Daio in the Tainted Scar.  Quest item #18601.

step "TURN IN Suppression"
  label: cq7583t
  goto "Blasted Lands" 34.1 50.1 radius=20 optional
  turnin 7583
  note: Daio the Decrepit in Blasted Lands (34.1, 50.1). Check for a follow-up.
]=]},
[7601]={id=7601,class="warlock",name="What Niby Commands",level=50,races=" gnome human orc undead ",prev=0,live=false,group=false,others={},links={7602},zone="Felwood",npc="Niby the Almighty",source=[=[format 2
names
  quest 7601 "What Niby Commands"
guide spf-class-7601
title: Class / What Niby Commands (#7601)
group: Optional class quests
games: forever
version: 1

step "ACCEPT What Niby Commands"
  label: cq7601a
  goto "Felwood" 41.4 44.8 radius=20 optional
  accept 7601
  note: Accept from Niby the Almighty in Felwood (41.4, 44.8). Confirm the offer before accepting.

step "COMPLETE What Niby Commands"
  label: cq7601c
  complete 7601
  note: Speak with Impsy in Felwood.

step "TURN IN What Niby Commands"
  label: cq7601t
  goto "Felwood" 41.4 45.0 radius=20 optional
  turnin 7601
  note: Impsy in Felwood (41.4, 45.0). Check for a follow-up.
]=]},
[7602]={id=7602,class="warlock",name="Flawless Fel Essence",level=50,races=" gnome human orc undead ",prev=7601,live=false,group=false,others={},links={7603},zone="Felwood",npc="Impsy",source=[=[format 2
names
  quest 7602 "Flawless Fel Essence"
guide spf-class-7602
title: Class / Flawless Fel Essence (#7602)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Flawless Fel Essence"
  label: cq7602a
  goto "Felwood" 41.6 44.8 radius=20 optional
  accept 7602
  note: Accept from Impsy in Felwood (41.6, 44.8). Confirm the offer before accepting.

step "COMPLETE Flawless Fel Essence"
  label: cq7602c
  collect 18624 count=1 for=7602
  collect 18622 count=1 for=7602
  collect 18623 count=1 for=7602
  complete 7602
  note: Impsy in Felwood has asked that you bring him three Flawless Fel Essences originating from three distinct locations. The Legashi Satyrs of Azshara hold the Flawless Fel Essence of their region. The Jaedenar Legionnaires of Jaedenar hold the Flawless Fel Essence of their region. The Felguard Sentries of the Blasted Lands hold the Flawless Fel Essence of their region. Recover the Flawless Fel Essences and return to Impsy in Felwood.

step "TURN IN Flawless Fel Essence"
  label: cq7602t
  goto "Felwood" 41.4 45.0 radius=20 optional
  turnin 7602
  note: Impsy in Felwood (41.4, 45.0). Check for a follow-up.
]=]},
[7603]={id=7603,class="warlock",name="Kroshius' Infernal Core",level=50,races=" gnome human orc undead ",prev=7602,live=true,group=true,others={},links={},zone="Felwood",npc="Impsy",source=[=[format 2
names
  quest 7603 "Kroshius' Infernal Core"
guide spf-class-7603
title: Class / Kroshius' Infernal Core (#7603)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Kroshius' Infernal Core"
  label: cq7603a
  goto "Felwood" 41.6 45.0 radius=20 optional
  accept 7603
  note: Accept from Impsy in Felwood (41.6, 45.0). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Kroshius' Infernal Core"
  label: cq7603c
  collect 18625 count=1 for=7603
  complete 7603
  note: Group, elite or instance quest. Search Shatter Scar Vale in Felwood for the remains of Kroshius. When you locate the remains, use the Fel Fire near them and await Kroshius' return. When the infernal has awoken, slay him and take from his corpse Kroshius' Infernal Core. Return Kroshius' Infernal Core to Niby the Almighty in Felwood.  Quest item #18626.

step "TURN IN Kroshius' Infernal Core"
  label: cq7603t
  goto "Felwood" 41.4 44.9 radius=20 optional
  turnin 7603
  note: Niby the Almighty in Felwood (41.4, 44.9). Check for a follow-up.
]=]},
[7621]={id=7621,class="priest",name="A Warning",level=60,races=" dwarf gnome human nightelf troll undead ",prev=0,live=false,group=false,others={},links={7622},zone="Eastern Plaguelands",npc="Eris Havenfire",source=[=[format 2
names
  quest 7621 "A Warning"
guide spf-class-7621
title: Class / A Warning (#7621)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Warning"
  label: cq7621a
  goto "Eastern Plaguelands" 20.8 18.4 radius=20 optional
  accept 7621
  note: Accept from Eris Havenfire in Eastern Plaguelands (20.8, 18.4). Confirm the offer before accepting.

step "COMPLETE A Warning"
  label: cq7621c
  complete 7621
  note: Check the live quest text for instructions.

step "TURN IN A Warning"
  label: cq7621t
  goto "Eastern Plaguelands" 17.2 12.8 radius=20 optional
  turnin 7621
  note: Eris Havenfire in Eastern Plaguelands (17.2, 12.8). Check for a follow-up.
]=]},
[7622]={id=7622,class="priest",name="The Balance of Light and Shadow",level=60,races=" dwarf gnome human nightelf troll undead ",prev=7621,live=false,group=false,others={},links={},zone="Eastern Plaguelands",npc="Eris Havenfire",source=[=[format 2
names
  quest 7622 "The Balance of Light and Shadow"
guide spf-class-7622
title: Class / The Balance of Light and Shadow (#7622)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Balance of Light and Shadow"
  label: cq7622a
  goto "Eastern Plaguelands" 20.8 18.4 radius=20 optional
  accept 7622
  note: Accept from Eris Havenfire in Eastern Plaguelands (20.8, 18.4). Confirm the offer before accepting.

step "COMPLETE The Balance of Light and Shadow"
  label: cq7622c
  complete 7622
  note: Save 50 Peasants before 15 are slain. Speak with Eris Havenfire should you accomplish this task. You may view the Death Post to view how many Peasants have been slain.

step "TURN IN The Balance of Light and Shadow"
  label: cq7622t
  goto "Eastern Plaguelands" 17.2 12.8 radius=20 optional
  turnin 7622
  note: Eris Havenfire in Eastern Plaguelands (17.2, 12.8). Check for a follow-up.
]=]},
[7623]={id=7623,class="warlock",name="Lord Banehollow",level=60,races=" gnome human orc undead ",prev=7564,live=false,group=false,others={},links={7624},zone="Burning Steppes",npc="Gorzeeki Wildeyes",source=[=[format 2
names
  quest 7623 "Lord Banehollow"
guide spf-class-7623
title: Class / Lord Banehollow (#7623)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Lord Banehollow"
  label: cq7623a
  goto "Burning Steppes" 12.4 31.6 radius=20 optional
  accept 7623
  note: Accept from Gorzeeki Wildeyes in Burning Steppes (12.4, 31.6). Confirm the offer before accepting.

step "COMPLETE Lord Banehollow"
  label: cq7623c
  complete 7623
  note: Purchase Shadowy Potions from Gorzeeki in the Burning Steppes. Use the potions to travel through Jaedenar, and speak with Lord Banehollow.

step "TURN IN Lord Banehollow"
  label: cq7623t
  goto "Felwood" 35.9 44.4 radius=20 optional
  turnin 7623
  note: Lord Banehollow in Felwood (35.9, 44.4). Check for a follow-up.
]=]},
[7624]={id=7624,class="warlock",name="Ulathek the Traitor",level=60,races=" gnome human orc undead ",prev=7623,live=false,group=false,others={},links={7625},zone="Felwood",npc="Lord Banehollow",source=[=[format 2
names
  quest 7624 "Ulathek the Traitor"
guide spf-class-7624
title: Class / Ulathek the Traitor (#7624)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Ulathek the Traitor"
  label: cq7624a
  goto "Felwood" 36.0 44.6 radius=20 optional
  accept 7624
  note: Accept from Lord Banehollow in Felwood (36.0, 44.6). Confirm the offer before accepting.

step "COMPLETE Ulathek the Traitor"
  label: cq7624c
  collect 18719 count=1 for=7624
  complete 7624
  note: Confront Ulathek, then bring The Traitor's Heart to Lord Banehollow in Jaedenar.

step "TURN IN Ulathek the Traitor"
  label: cq7624t
  goto "Felwood" 35.9 44.4 radius=20 optional
  turnin 7624
  note: Lord Banehollow in Felwood (35.9, 44.4). Check for a follow-up.
]=]},
[7625]={id=7625,class="warlock",name="Xorothian Stardust",level=60,races=" gnome human orc undead ",prev=7624,live=false,group=false,others={},links={7629},zone="Felwood",npc="Lord Banehollow",source=[=[format 2
names
  quest 7625 "Xorothian Stardust"
guide spf-class-7625
title: Class / Xorothian Stardust (#7625)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Xorothian Stardust"
  label: cq7625a
  goto "Felwood" 36.0 44.6 radius=20 optional
  accept 7625
  note: Accept from Lord Banehollow in Felwood (36.0, 44.6). Confirm the offer before accepting.

step "COMPLETE Xorothian Stardust"
  label: cq7625c
  collect 18687 count=1 for=7625
  complete 7625
  note: Purchase Xorothian Stardust from Ur'dan. Bring it to Gorzeeki Wildeyes in the Burning Steppes.

step "TURN IN Xorothian Stardust"
  label: cq7625t
  goto "Burning Steppes" 12.4 31.6 radius=20 optional
  turnin 7625
  note: Gorzeeki Wildeyes in Burning Steppes (12.4, 31.6). Check for a follow-up.
]=]},
[7626]={id=7626,class="warlock",name="Bell of Dethmoora",level=60,races=" gnome human orc undead ",prev=7564,live=false,group=false,others={},links={},zone="Burning Steppes",npc="Mor'zul Bloodbringer",source=[=[format 2
names
  quest 7626 "Bell of Dethmoora"
guide spf-class-7626
title: Class / Bell of Dethmoora (#7626)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Bell of Dethmoora"
  label: cq7626a
  goto "Burning Steppes" 12.6 31.6 radius=20 optional
  accept 7626
  note: Accept from Mor'zul Bloodbringer in Burning Steppes (12.6, 31.6). Confirm the offer before accepting.

step "COMPLETE Bell of Dethmoora"
  label: cq7626c
  collect 9264 count=10 for=7626
  complete 7626
  note: Bring 10 Elixirs of Shadow Power to Gorzeeki Wildeyes in the Burning Steppes.

step "TURN IN Bell of Dethmoora"
  label: cq7626t
  goto "Burning Steppes" 12.4 31.6 radius=20 optional
  turnin 7626
  note: Gorzeeki Wildeyes in Burning Steppes (12.4, 31.6). Check for a follow-up.
]=]},
[7627]={id=7627,class="warlock",name="Wheel of the Black March",level=60,races=" gnome human orc undead ",prev=7564,live=false,group=false,others={},links={},zone="Burning Steppes",npc="Mor'zul Bloodbringer",source=[=[format 2
names
  quest 7627 "Wheel of the Black March"
guide spf-class-7627
title: Class / Wheel of the Black March (#7627)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Wheel of the Black March"
  label: cq7627a
  goto "Burning Steppes" 12.6 31.6 radius=20 optional
  accept 7627
  note: Accept from Mor'zul Bloodbringer in Burning Steppes (12.6, 31.6). Confirm the offer before accepting.

step "COMPLETE Wheel of the Black March"
  label: cq7627c
  collect 14344 count=6 for=7627
  collect 11370 count=25 for=7627
  complete 7627
  note: Bring 6 Large Brilliant Shards and 25 Dark Iron Ore to Gorzeeki in the Burning Steppes.

step "TURN IN Wheel of the Black March"
  label: cq7627t
  goto "Burning Steppes" 12.4 31.6 radius=20 optional
  turnin 7627
  note: Gorzeeki Wildeyes in Burning Steppes (12.4, 31.6). Check for a follow-up.
]=]},
[7628]={id=7628,class="warlock",name="Doomsday Candle",level=60,races=" gnome human orc undead ",prev=7564,live=false,group=false,others={},links={},zone="Burning Steppes",npc="Mor'zul Bloodbringer",source=[=[format 2
names
  quest 7628 "Doomsday Candle"
guide spf-class-7628
title: Class / Doomsday Candle (#7628)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Doomsday Candle"
  label: cq7628a
  goto "Burning Steppes" 12.6 31.6 radius=20 optional
  accept 7628
  note: Accept from Mor'zul Bloodbringer in Burning Steppes (12.6, 31.6). Confirm the offer before accepting.

step "COMPLETE Doomsday Candle"
  label: cq7628c
  collect 15416 count=35 for=7628
  complete 7628
  note: Bring 35 Black Dragonscales to Gorzeeki Wildeyes in the Burning Steppes.

step "TURN IN Doomsday Candle"
  label: cq7628t
  goto "Burning Steppes" 12.4 31.6 radius=20 optional
  turnin 7628
  note: Gorzeeki Wildeyes in Burning Steppes (12.4, 31.6). Check for a follow-up.
]=]},
[7629]={id=7629,class="warlock",name="Imp Delivery",level=60,races=" gnome human orc undead ",prev=0,live=true,group=true,others={},links={7631},zone="Burning Steppes",npc="Gorzeeki Wildeyes",source=[=[format 2
names
  quest 7629 "Imp Delivery"
guide spf-class-7629
title: Class / Imp Delivery (#7629)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Imp Delivery"
  label: cq7629a
  goto "Burning Steppes" 12.4 31.6 radius=20 optional
  accept 7629
  note: Accept from Gorzeeki Wildeyes in Burning Steppes (12.4, 31.6). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Imp Delivery"
  label: cq7629c
  complete 7629
  note: Group, elite or instance quest. Bring the Imp in a Jar to the alchemy lab in the Scholomance. After the parchment is created, return the jar to Gorzeeki Wildeyes. Parchment Created x1.  Quest item #18688.

step "TURN IN Imp Delivery"
  label: cq7629t
  goto "Burning Steppes" 12.4 31.6 radius=20 optional
  turnin 7629
  note: Gorzeeki Wildeyes in Burning Steppes (12.4, 31.6). Check for a follow-up.
]=]},
[7630]={id=7630,class="warlock",name="Arcanite",level=60,races=" gnome human orc undead ",prev=0,live=false,group=false,others={},links={},zone="Burning Steppes",npc="Gorzeeki Wildeyes",source=[=[format 2
names
  quest 7630 "Arcanite"
guide spf-class-7630
title: Class / Arcanite (#7630)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Arcanite"
  label: cq7630a
  goto "Burning Steppes" 12.4 31.6 radius=20 optional
  accept 7630
  note: Accept from Gorzeeki Wildeyes in Burning Steppes (12.4, 31.6). Confirm the offer before accepting.

step "COMPLETE Arcanite"
  label: cq7630c
  collect 12360 count=3 for=7630
  complete 7630
  note: Bring 3 Arcanite Bars to Gorzeeki in the Burning Steppes.

step "TURN IN Arcanite"
  label: cq7630t
  goto "Burning Steppes" 12.4 31.6 radius=20 optional
  turnin 7630
  note: Gorzeeki Wildeyes in Burning Steppes (12.4, 31.6). Check for a follow-up.
]=]},
[7631]={id=7631,class="warlock",name="Dreadsteed of Xoroth",level=0,races="  ",prev=7629,live=true,group=true,others={},links={},zone="",npc="Mor'zul Bloodbringer",source=[=[format 2
names
  quest 7631 "Dreadsteed of Xoroth"
guide spf-class-7631
title: Class / Dreadsteed of Xoroth (#7631)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Dreadsteed of Xoroth"
  label: cq7631a
  accept 7631
  note: Accept from Mor'zul Bloodbringer. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Dreadsteed of Xoroth"
  label: cq7631c
  complete 7631
  note: Group, elite or instance quest. Read Mor'zul's Instructions. Summon a Xorothian Dreadsteed, defeat it, then bind its spirit to you.  Quest item #18818.

step "TURN IN Dreadsteed of Xoroth"
  label: cq7631t
  turnin 7631
  note: Dreadsteed Spirit. Check for a follow-up.
]=]},
[7632]={id=7632,class="hunter",name="The Ancient Leaf",level=0,races="  ",prev=0,live=true,group=false,others={},links={7633},zone="",npc="",source=[=[format 2
names
  quest 7632 "The Ancient Leaf"
guide spf-class-7632
title: Class / The Ancient Leaf (#7632)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Ancient Leaf"
  label: cq7632a
  accept 7632
  note: Check your quest item or the live offer.. Confirm the offer before accepting.

step "COMPLETE The Ancient Leaf"
  label: cq7632c
  complete 7632
  note: Find the owner of the Ancient Petrified Leaf. Good luck, traveler; It's a big world.  Quest item #18703.

step "TURN IN The Ancient Leaf"
  label: cq7632t
  turnin 7632
  note: Vartrus the Ancient. Check for a follow-up.
]=]},
[7633]={id=7633,class="hunter",name="An Introduction",level=0,races="  ",prev=7632,live=true,group=false,others={},links={7634,7635,7636},zone="",npc="Vartrus the Ancient",source=[=[format 2
names
  quest 7633 "An Introduction"
guide spf-class-7633
title: Class / An Introduction (#7633)
group: Optional class quests
games: forever
version: 1

step "ACCEPT An Introduction"
  label: cq7633a
  accept 7633
  note: Accept from Vartrus the Ancient. Confirm the offer before accepting.

step "COMPLETE An Introduction"
  label: cq7633c
  complete 7633
  note: Check the live quest text for instructions.

step "TURN IN An Introduction"
  label: cq7633t
  turnin 7633
  note: Vartrus the Ancient. Check for a follow-up.
]=]},
[7634]={id=7634,class="hunter",name="Ancient Sinew Wrapped Lamina",level=60,races=" dwarf human nightelf orc skyborneA skyborneH tauren troll ",prev=7633,live=true,group=true,others={},links={},zone="Felwood",npc="Hastat the Ancient",source=[=[format 2
names
  quest 7634 "Ancient Sinew Wrapped Lamina"
guide spf-class-7634
title: Class / Ancient Sinew Wrapped Lamina (#7634)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Ancient Sinew Wrapped Lamina"
  label: cq7634a
  goto "Felwood" 47.0 24.5 radius=20 optional
  accept 7634
  note: Accept from Hastat the Ancient in Felwood (47.0, 24.5). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Ancient Sinew Wrapped Lamina"
  label: cq7634c
  collect 18704 count=1 for=7634
  complete 7634
  note: Group, elite or instance quest. Hastat the Ancient has asked that you bring him a Mature Blue Dragon Sinew. Should you find this sinew, return it to Hastat in Felwood.

step "TURN IN Ancient Sinew Wrapped Lamina"
  label: cq7634t
  goto "Felwood" 46.7 24.1 radius=20 optional
  turnin 7634
  note: Hastat the Ancient in Felwood (46.7, 24.1). Check for a follow-up.
]=]},
[7635]={id=7635,class="hunter",name="A Proper String",level=60,races=" dwarf human nightelf orc skyborneA skyborneH tauren troll ",prev=7633,live=true,group=true,others={},links={},zone="Felwood",npc="Stoma the Ancient",source=[=[format 2
names
  quest 7635 "A Proper String"
guide spf-class-7635
title: Class / A Proper String (#7635)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Proper String"
  label: cq7635a
  goto "Felwood" 47.0 24.5 radius=20 optional
  accept 7635
  note: Accept from Stoma the Ancient in Felwood (47.0, 24.5). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE A Proper String"
  label: cq7635c
  collect 18705 count=1 for=7635
  complete 7635
  note: Group, elite or instance quest. Stoma the Ancient has asked that you bring him a Mature Black Dragon Sinew. Should you find this sinew, return it to Stoma in Felwood.

step "TURN IN A Proper String"
  label: cq7635t
  goto "Felwood" 48.4 22.3 radius=20 optional
  turnin 7635
  note: Stoma the Ancient in Felwood (48.4, 22.3). Check for a follow-up.
]=]},
[7636]={id=7636,class="hunter",name="Stave of the Ancients",level=60,races=" dwarf human nightelf orc skyborneA skyborneH tauren troll ",prev=7633,live=true,group=true,others={},links={},zone="Felwood",npc="Vartrus the Ancient",source=[=[format 2
names
  quest 7636 "Stave of the Ancients"
guide spf-class-7636
title: Class / Stave of the Ancients (#7636)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Stave of the Ancients"
  label: cq7636a
  goto "Felwood" 47.0 24.5 radius=20 optional
  accept 7636
  note: Accept from Vartrus the Ancient in Felwood (47.0, 24.5). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Stave of the Ancients"
  label: cq7636c
  collect 18952 count=1 for=7636
  collect 18953 count=1 for=7636
  collect 18954 count=1 for=7636
  collect 18955 count=1 for=7636
  complete 7636
  note: Group, elite or instance quest. You must find and destroy these four demonic corrupters: Simone the Seductress. Klinfran the Crazed. Solenor the Slayer. Artorius the Doombringer. Destroy these creatures and return to Vartrus the Ancient in Felwood with their heads. Refer to the Petrified Bark in your inventory for clues as to their whereabouts. You MUST complete this task by yourself.  Quest item #18708.

step "TURN IN Stave of the Ancients"
  label: cq7636t
  goto "Felwood" 47.8 24.1 radius=20 optional
  turnin 7636
  note: Vartrus the Ancient in Felwood (47.8, 24.1). Check for a follow-up.
]=]},
[7637]={id=7637,class="paladin",name="Emphasis on Sacrifice",level=60,races=" dwarf human ",prev=7638,live=false,group=false,others={},links={7639},zone="Stormwind City",npc="Lord Grayson Shadowbreaker",source=[=[format 2
names
  quest 7637 "Emphasis on Sacrifice"
guide spf-class-7637
title: Class / Emphasis on Sacrifice (#7637)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Emphasis on Sacrifice"
  label: cq7637a
  goto "Stormwind City" 48.6 50.0 radius=20 optional
  accept 7637
  note: Accept from Lord Grayson Shadowbreaker in Stormwind City (48.6, 50.0). Confirm the offer before accepting.

step "COMPLETE Emphasis on Sacrifice"
  label: cq7637c
  complete 7637
  note: Travel to Ironforge and get High Priest Rohan's Exorcism Censer. You will need to make a donation of 150 gold in order to secure it.

step "TURN IN Emphasis on Sacrifice"
  label: cq7637t
  goto "Ironforge" 24.7 8.2 radius=20 optional
  turnin 7637
  note: High Priest Rohan in Ironforge (24.7, 8.2). Check for a follow-up.
]=]},
[7638]={id=7638,class="paladin",name="Lord Grayson Shadowbreaker",level=60,races=" dwarf human ",prev=0,live=false,group=false,others={7670},links={7637},zone="Stormwind City",npc="Duthorian Rall",source=[=[format 2
names
  quest 7638 "Lord Grayson Shadowbreaker"
guide spf-class-7638
title: Class / Lord Grayson Shadowbreaker (#7638)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Lord Grayson Shadowbreaker"
  label: cq7638a
  goto "Stormwind City" 39.4 30.6 radius=20 optional
  accept 7638
  note: Accept from Duthorian Rall in Stormwind City (39.4, 30.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Lord Grayson Shadowbreaker"
  label: cq7638c
  complete 7638
  note: Speak with Lord Grayson Shadowbreaker in Stormwind's Cathedral District.

step "TURN IN Lord Grayson Shadowbreaker"
  label: cq7638t
  goto "Stormwind City" 48.4 50.2 radius=20 optional
  turnin 7638
  note: Lord Grayson Shadowbreaker in Stormwind City (48.4, 50.2). Check for a follow-up.
]=]},
[7639]={id=7639,class="paladin",name="To Show Due Judgment",level=60,races=" dwarf human ",prev=7637,live=false,group=false,others={},links={7640},zone="Ironforge",npc="High Priest Rohan",source=[=[format 2
names
  quest 7639 "To Show Due Judgment"
guide spf-class-7639
title: Class / To Show Due Judgment (#7639)
group: Optional class quests
games: forever
version: 1

step "ACCEPT To Show Due Judgment"
  label: cq7639a
  goto "Ironforge" 25.0 8.2 radius=20 optional
  accept 7639
  note: Accept from High Priest Rohan in Ironforge (25.0, 8.2). Confirm the offer before accepting.

step "COMPLETE To Show Due Judgment"
  label: cq7639c
  complete 7639
  note: Return the Exorcism Censer to Lord Grayson Shadowbreaker in the Cathedral District of Stormwind.  Quest item #18819.

step "TURN IN To Show Due Judgment"
  label: cq7639t
  goto "Stormwind City" 48.4 50.2 radius=20 optional
  turnin 7639
  note: Lord Grayson Shadowbreaker in Stormwind City (48.4, 50.2). Check for a follow-up.
]=]},
[7640]={id=7640,class="paladin",name="Exorcising Terrordale",level=60,races=" dwarf human ",prev=7639,live=false,group=false,others={},links={7641},zone="Stormwind City",npc="Lord Grayson Shadowbreaker",source=[=[format 2
names
  quest 7640 "Exorcising Terrordale"
guide spf-class-7640
title: Class / Exorcising Terrordale (#7640)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Exorcising Terrordale"
  label: cq7640a
  goto "Stormwind City" 48.6 50.0 radius=20 optional
  accept 7640
  note: Accept from Lord Grayson Shadowbreaker in Stormwind City (48.6, 50.0). Confirm the offer before accepting.

step "COMPLETE Exorcising Terrordale"
  label: cq7640c
  complete 7640
  note: Use the Exorcism Censer to drive out the spirits that torment Terrordale. When you have slain 25 Terrordale Spirits, return to Lord Grayson Shadowbreaker in the Cathedral District of Stormwind.  Quest item #18752.

step "TURN IN Exorcising Terrordale"
  label: cq7640t
  goto "Stormwind City" 48.4 50.2 radius=20 optional
  turnin 7640
  note: Lord Grayson Shadowbreaker in Stormwind City (48.4, 50.2). Check for a follow-up.
]=]},
[7641]={id=7641,class="paladin",name="The Work of Grimand Elmore",level=60,races=" dwarf human ",prev=7640,live=false,group=false,others={},links={7642},zone="Stormwind City",npc="Lord Grayson Shadowbreaker",source=[=[format 2
names
  quest 7641 "The Work of Grimand Elmore"
guide spf-class-7641
title: Class / The Work of Grimand Elmore (#7641)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Work of Grimand Elmore"
  label: cq7641a
  goto "Stormwind City" 48.6 50.0 radius=20 optional
  accept 7641
  note: Accept from Lord Grayson Shadowbreaker in Stormwind City (48.6, 50.0). Confirm the offer before accepting.

step "COMPLETE The Work of Grimand Elmore"
  label: cq7641c
  complete 7641
  note: Speak with Grimand Elmore in Stormwind's Dwarven District.

step "TURN IN The Work of Grimand Elmore"
  label: cq7641t
  goto "Stormwind City" 59.7 33.8 radius=20 optional
  turnin 7641
  note: Grimand Elmore in Stormwind City (59.7, 33.8). Check for a follow-up.
]=]},
[7642]={id=7642,class="paladin",name="Collection of Goods",level=60,races=" dwarf human ",prev=7641,live=true,group=true,others={},links={7643,7648},zone="Stormwind City",npc="Grimand Elmore",source=[=[format 2
names
  quest 7642 "Collection of Goods"
guide spf-class-7642
title: Class / Collection of Goods (#7642)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Collection of Goods"
  label: cq7642a
  goto "Stormwind City" 59.7 33.8 radius=20 optional
  accept 7642
  note: Accept from Grimand Elmore in Stormwind City (59.7, 33.8). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Collection of Goods"
  label: cq7642c
  collect 13180 count=5 for=7642
  collect 8836 count=10 for=7642
  collect 14047 count=40 for=7642
  collect 12360 count=6 for=7642
  complete 7642
  note: Group, elite or instance quest. Bring 40 Runecloth, 6 Arcanite Bars, 10 Arthas' Tears, 5 Stratholme Holy Water vials, and 150 gold to Grimand Elmore in the Dwarven District of Stormwind.

step "TURN IN Collection of Goods"
  label: cq7642t
  goto "Stormwind City" 59.7 33.8 radius=20 optional
  turnin 7642
  note: Grimand Elmore in Stormwind City (59.7, 33.8). Check for a follow-up.
]=]},
[7643]={id=7643,class="paladin",name="Ancient Equine Spirit",level=0,races="  ",prev=7642,live=true,group=true,others={},links={7644},zone="",npc="Lord Grayson Shadowbreaker",source=[=[format 2
names
  quest 7643 "Ancient Equine Spirit"
guide spf-class-7643
title: Class / Ancient Equine Spirit (#7643)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Ancient Equine Spirit"
  label: cq7643a
  accept 7643
  note: Accept from Lord Grayson Shadowbreaker. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Ancient Equine Spirit"
  label: cq7643c
  collect 18775 count=1 for=7643
  complete 7643
  note: Group, elite or instance quest. Acquire special horse feed used for feeding a spirit horse. Merideth Carlson in Southshore apparently is the source for such food. Travel to the Dire Maul dungeon in Feralas and slay Tendris Warpwood. Doing so will free the Ancient Equine Spirit. Feed it the special horse feed, thereby soothing the spirit. Finally, give it the Arcanite Barding so it may bless it.  Quest item #18753.

step "TURN IN Ancient Equine Spirit"
  label: cq7643t
  turnin 7643
  note: Ancient Equine Spirit. Check for a follow-up.
]=]},
[7644]={id=7644,class="paladin",name="Blessed Arcanite Barding",level=60,races=" dwarf human ",prev=7643,live=false,group=false,others={},links={7646},zone="Stormwind City",npc="Ancient Equine Spirit",source=[=[format 2
names
  quest 7644 "Blessed Arcanite Barding"
guide spf-class-7644
title: Class / Blessed Arcanite Barding (#7644)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Blessed Arcanite Barding"
  label: cq7644a
  goto "Stormwind City" 48.6 50.0 radius=20 optional
  accept 7644
  note: Accept from Ancient Equine Spirit in Stormwind City (48.6, 50.0). Confirm the offer before accepting.

step "COMPLETE Blessed Arcanite Barding"
  label: cq7644c
  complete 7644
  note: Return with the Blessed Arcanite Barding to Lord Grayson Shadowbreaker in the Cathedral District of Stormwind.  Quest item #18792.

step "TURN IN Blessed Arcanite Barding"
  label: cq7644t
  goto "Stormwind City" 48.4 50.2 radius=20 optional
  turnin 7644
  note: Lord Grayson Shadowbreaker in Stormwind City (48.4, 50.2). Check for a follow-up.
]=]},
[7645]={id=7645,class="paladin",name="Manna-Enriched Horse Feed",level=60,races=" dwarf human ",prev=-7643,live=true,group=false,others={},links={},zone="Hillsbrad Foothills",npc="Merideth Carlson",source=[=[format 2
names
  quest 7645 "Manna-Enriched Horse Feed"
guide spf-class-7645
title: Class / Manna-Enriched Horse Feed (#7645)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Manna-Enriched Horse Feed"
  label: cq7645a
  goto "Hillsbrad Foothills" 52.0 55.6 radius=20 optional
  accept 7645
  note: Accept from Merideth Carlson in Hillsbrad Foothills (52.0, 55.6). Confirm the offer before accepting.

step "COMPLETE Manna-Enriched Horse Feed"
  label: cq7645c
  collect 13724 count=20 for=7645
  complete 7645
  note: Retrieve 20 Enriched Manna Biscuits - the key ingredient in making Manna-Enriched Horse Feed - for Merideth Carlson at Southshore in the Hillsbrad Foothills. The Argent Dawn is known as the sole purveyor of the biscuits. You also need to give her 50 gold to soothe her ruffled sensibilities.

step "TURN IN Manna-Enriched Horse Feed"
  label: cq7645t
  goto "Hillsbrad Foothills" 52.2 55.5 radius=20 optional
  turnin 7645
  note: Merideth Carlson in Hillsbrad Foothills (52.2, 55.5). Check for a follow-up.
]=]},
[7646]={id=7646,class="paladin",name="The Divination Scryer",level=60,races=" dwarf human ",prev=7644,live=false,group=false,others={},links={7647},zone="Stormwind City",npc="Lord Grayson Shadowbreaker",source=[=[format 2
names
  quest 7646 "The Divination Scryer"
guide spf-class-7646
title: Class / The Divination Scryer (#7646)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Divination Scryer"
  label: cq7646a
  goto "Stormwind City" 48.6 50.0 radius=20 optional
  accept 7646
  note: Accept from Lord Grayson Shadowbreaker in Stormwind City (48.6, 50.0). Confirm the offer before accepting.

step "COMPLETE The Divination Scryer"
  label: cq7646c
  collect 12800 count=1 for=7646
  collect 18335 count=1 for=7646
  complete 7646
  note: Bring an Azerothian Diamond and a Pristine Black Diamond to Lord Grayson Shadowbreaker in the Cathedral District of Stormwind.

step "TURN IN The Divination Scryer"
  label: cq7646t
  goto "Stormwind City" 48.4 50.2 radius=20 optional
  turnin 7646
  note: Lord Grayson Shadowbreaker in Stormwind City (48.4, 50.2). Check for a follow-up.
]=]},
[7647]={id=7647,class="paladin",name="Judgment and Redemption",level=0,races="  ",prev=7646,live=true,group=true,others={},links={7666},zone="",npc="Lord Grayson Shadowbreaker",source=[=[format 2
names
  quest 7647 "Judgment and Redemption"
guide spf-class-7647
title: Class / Judgment and Redemption (#7647)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Judgment and Redemption"
  label: cq7647a
  accept 7647
  note: Accept from Lord Grayson Shadowbreaker. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Judgment and Redemption"
  label: cq7647c
  collect 18799 count=1 for=7647
  collect 18792 count=1 for=7647
  complete 7647
  note: Group, elite or instance quest. Use the Divination Scryer in the heart of the Great Ossuary's basement in the Scholomance. Doing so will bring forth the spirits you must judge. Defeating these spirits will summon forth Death Knight Darkreaver. Defeat him and reclaim the lost soul of the fallen charger. Give the Charger's Redeemed Soul and the Blessed Enchanted Barding to Darkreaver's Fallen Charger.  Quest item #18804.

step "TURN IN Judgment and Redemption"
  label: cq7647t
  turnin 7647
  note: Darkreaver's Fallen Charger. Check for a follow-up.
]=]},
[7648]={id=7648,class="paladin",name="Grimand's Finest Work",level=60,races=" dwarf human ",prev=7642,live=false,group=false,others={},links={},zone="Stormwind City",npc="Grimand Elmore",source=[=[format 2
names
  quest 7648 "Grimand's Finest Work"
guide spf-class-7648
title: Class / Grimand's Finest Work (#7648)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Grimand's Finest Work"
  label: cq7648a
  goto "Stormwind City" 59.7 33.8 radius=20 optional
  accept 7648
  note: Accept from Grimand Elmore in Stormwind City (59.7, 33.8). Confirm the offer before accepting.

step "COMPLETE Grimand's Finest Work"
  label: cq7648c
  complete 7648
  note: Take the Arcanite Barding to Lord Grayson Shadowbreaker in Stormwind's Cathedral District for his inspection.  Quest item #18753.

step "TURN IN Grimand's Finest Work"
  label: cq7648t
  goto "Stormwind City" 48.4 50.2 radius=20 optional
  turnin 7648
  note: Lord Grayson Shadowbreaker in Stormwind City (48.4, 50.2). Check for a follow-up.
]=]},
[7666]={id=7666,class="paladin",name="Again Into the Great Ossuary",level=60,races=" dwarf human ",prev=7647,live=true,group=true,others={},links={},zone="Stormwind City",npc="Lord Grayson Shadowbreaker",source=[=[format 2
names
  quest 7666 "Again Into the Great Ossuary"
guide spf-class-7666
title: Class / Again Into the Great Ossuary (#7666)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Again Into the Great Ossuary"
  label: cq7666a
  goto "Stormwind City" 48.6 50.0 radius=20 optional
  accept 7666
  note: Accept from Lord Grayson Shadowbreaker in Stormwind City (48.6, 50.0). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Again Into the Great Ossuary"
  label: cq7666c
  complete 7666
  note: Group, elite or instance quest. Check the live quest text for instructions.

step "TURN IN Again Into the Great Ossuary"
  label: cq7666t
  goto "Stormwind City" 48.4 50.2 radius=20 optional
  turnin 7666
  note: Lord Grayson Shadowbreaker in Stormwind City (48.4, 50.2). Check for a follow-up.
]=]},
[7667]={id=7667,class="shaman",name="Material Assistance",level=0,races="  ",prev=0,live=true,group=false,others={},links={8258},zone="",npc="Sagorne Creststrider",source=[=[format 2
names
  quest 7667 "Material Assistance"
guide spf-class-7667
title: Class / Material Assistance (#7667)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Material Assistance"
  label: cq7667a
  accept 7667
  note: Accept from Sagorne Creststrider. Confirm the offer before accepting.

step "COMPLETE Material Assistance"
  label: cq7667c
  collect 12800 count=1 for=7667
  collect 18335 count=1 for=7667
  complete 7667
  note: If you are interested in helping Sagorne Crestrider in Orgrimmar's Valley of Wisdom, bring him an Azerothian Diamond and a Pristine Black Diamond.

step "TURN IN Material Assistance"
  label: cq7667t
  turnin 7667
  note: Sagorne Creststrider. Check for a follow-up.
]=]},
[7668]={id=7668,class="shaman",name="The Darkreaver Menace",level=0,races="  ",prev=0,live=true,group=true,others={},links={8259},zone="",npc="Sagorne Creststrider",source=[=[format 2
names
  quest 7668 "The Darkreaver Menace"
guide spf-class-7668
title: Class / The Darkreaver Menace (#7668)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Darkreaver Menace"
  label: cq7668a
  accept 7668
  note: Accept from Sagorne Creststrider. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Darkreaver Menace"
  label: cq7668c
  collect 18880 count=1 for=7668
  complete 7668
  note: Group, elite or instance quest. Use the Divination Scryer in the heart of the Great Ossuary's basement in the Scholomance. Doing so will bring forth spirits you must fight. Defeating these spirits will summon forth Death Knight Darkreaver; defeat him. Bring Darkreaver's Head to Sagorne Creststrider in the Valley of Wisdom, Orgrimmar.  Quest item #18746.

step "TURN IN The Darkreaver Menace"
  label: cq7668t
  turnin 7668
  note: Sagorne Creststrider. Check for a follow-up.
]=]},
[7669]={id=7669,class="shaman",name="Again Into the Great Ossuary",level=0,races="  ",prev=8258,live=true,group=false,others={},links={},zone="",npc="Sagorne Creststrider",source=[=[format 2
names
  quest 7669 "Again Into the Great Ossuary"
guide spf-class-7669
title: Class / Again Into the Great Ossuary (#7669)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Again Into the Great Ossuary"
  label: cq7669a
  accept 7669
  note: Accept from Sagorne Creststrider. Confirm the offer before accepting.

step "COMPLETE Again Into the Great Ossuary"
  label: cq7669c
  complete 7669
  note: Check the live quest text for instructions.

step "TURN IN Again Into the Great Ossuary"
  label: cq7669t
  turnin 7669
  note: Sagorne Creststrider. Check for a follow-up.
]=]},
[7670]={id=7670,class="paladin",name="Lord Grayson Shadowbreaker",level=60,races=" dwarf human ",prev=0,live=false,group=false,others={7638},links={},zone="Ironforge",npc="Brandur Ironhammer",source=[=[format 2
names
  quest 7670 "Lord Grayson Shadowbreaker"
guide spf-class-7670
title: Class / Lord Grayson Shadowbreaker (#7670)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Lord Grayson Shadowbreaker"
  label: cq7670a
  goto "Ironforge" 23.4 6.2 radius=20 optional
  accept 7670
  note: Accept from Brandur Ironhammer in Ironforge (23.4, 6.2). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Lord Grayson Shadowbreaker"
  label: cq7670c
  complete 7670
  note: Speak with Lord Grayson Shadowbreaker in Stormwind's Cathedral District.

step "TURN IN Lord Grayson Shadowbreaker"
  label: cq7670t
  goto "Stormwind City" 48.4 50.2 radius=20 optional
  turnin 7670
  note: Lord Grayson Shadowbreaker in Stormwind City (48.4, 50.2). Check for a follow-up.
]=]},
[8151]={id=8151,class="hunter",alternate={faction="horde",npc="Ormak Grimshot",zone="Orgrimmar",source=[=[format 2
names
  quest 8151 "The Hunter's Charm"
guide spf-class-8151
title: Class / The Hunter's Charm (#8151)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Charm"
  label: cq8151a
  accept 8151
  note: Accept from Ormak Grimshot in Orgrimmar (confirm location). Confirm the offer before accepting.

step "COMPLETE The Hunter's Charm"
  label: cq8151c
  complete 8151
  note: Speak to Ogtinc in Azshara.

step "TURN IN The Hunter's Charm"
  label: cq8151t
  goto "Azshara" 42.4 42.6 radius=20 optional
  turnin 8151
  note: Ogtinc in Azshara (42.4, 42.6). Check for a follow-up.
]=]},name="The Hunter's Charm",level=50,races=" dwarf human nightelf orc skyborneA skyborneH tauren troll ",prev=0,live=false,group=false,others={},links={8153},zone="Darnassus",npc="Dorion",source=[=[format 2
names
  quest 8151 "The Hunter's Charm"
guide spf-class-8151
title: Class / The Hunter's Charm (#8151)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Hunter's Charm"
  label: cq8151a
  goto "Darnassus" 42.2 7.6 radius=20 optional
  accept 8151
  note: Accept from Dorion in Darnassus (42.2, 7.6). Confirm the offer before accepting.

step "COMPLETE The Hunter's Charm"
  label: cq8151c
  complete 8151
  note: Speak to Ogtinc in Azshara.

step "TURN IN The Hunter's Charm"
  label: cq8151t
  goto "Azshara" 42.4 42.6 radius=20 optional
  turnin 8151
  note: Ogtinc in Azshara (42.4, 42.6). Check for a follow-up.
]=]},
[8153]={id=8153,class="hunter",name="Courser Antlers",level=50,races=" dwarf human nightelf orc skyborneA skyborneH tauren troll ",prev=8151,live=false,group=false,others={},links={8231},zone="Azshara",npc="Ogtinc",source=[=[format 2
names
  quest 8153 "Courser Antlers"
guide spf-class-8153
title: Class / Courser Antlers (#8153)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Courser Antlers"
  label: cq8153a
  goto "Azshara" 42.2 42.6 radius=20 optional
  accept 8153
  note: Accept from Ogtinc in Azshara (42.2, 42.6). Confirm the offer before accepting.

step "COMPLETE Courser Antlers"
  label: cq8153c
  collect 20017 count=2 for=8153
  complete 8153
  note: Bring a pair of Perfect Courser Antlers to Ogtinc in Azshara. Ogtinc resides atop the cliffs northeast of the Ruins of Eldarath.

step "TURN IN Courser Antlers"
  label: cq8153t
  goto "Azshara" 42.4 42.6 radius=20 optional
  turnin 8153
  note: Ogtinc in Azshara (42.4, 42.6). Check for a follow-up.
]=]},
[8231]={id=8231,class="hunter",name="Wavethrashing",level=50,races=" dwarf human nightelf orc skyborneA skyborneH tauren troll ",prev=8153,live=false,group=false,others={},links={8232},zone="Azshara",npc="Ogtinc",source=[=[format 2
names
  quest 8231 "Wavethrashing"
guide spf-class-8231
title: Class / Wavethrashing (#8231)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Wavethrashing"
  label: cq8231a
  goto "Azshara" 42.2 42.6 radius=20 optional
  accept 8231
  note: Accept from Ogtinc in Azshara (42.2, 42.6). Confirm the offer before accepting.

step "COMPLETE Wavethrashing"
  label: cq8231c
  collect 20087 count=6 for=8231
  complete 8231
  note: Bring 6 Wavethrasher Scales to Ogtinc in Azshara. Ogtinc resides atop the cliffs northeast the Ruins of Eldarath.

step "TURN IN Wavethrashing"
  label: cq8231t
  goto "Azshara" 42.4 42.6 radius=20 optional
  turnin 8231
  note: Ogtinc in Azshara (42.4, 42.6). Check for a follow-up.
]=]},
[8232]={id=8232,class="hunter",name="The Green Drake",level=50,races=" dwarf human nightelf orc skyborneA skyborneH tauren troll ",prev=8231,live=true,group=true,others={},links={},zone="Azshara",npc="Ogtinc",source=[=[format 2
names
  quest 8232 "The Green Drake"
guide spf-class-8232
title: Class / The Green Drake (#8232)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Green Drake"
  label: cq8232a
  goto "Azshara" 42.2 42.6 radius=20 optional
  accept 8232
  note: Accept from Ogtinc in Azshara (42.2, 42.6). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Green Drake"
  label: cq8232c
  collect 20019 count=1 for=8232
  complete 8232
  note: Group, elite or instance quest. Bring the Tooth of Morphaz to Ogtinc in Azshara. Ogtinc resides atop the cliffs northeast the Ruins of Eldarath.

step "TURN IN The Green Drake"
  label: cq8232t
  goto "Azshara" 42.4 42.6 radius=20 optional
  turnin 8232
  note: Ogtinc in Azshara (42.4, 42.6). Check for a follow-up.
]=]},
[8233]={id=8233,class="rogue",alternate={faction="horde",npc="Ormok",zone="Orgrimmar",source=[=[format 2
names
  quest 8233 "A Simple Request"
guide spf-class-8233
title: Class / A Simple Request (#8233)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Simple Request"
  label: cq8233a
  accept 8233
  note: Accept from Ormok in Orgrimmar (confirm location). Confirm the offer before accepting.

step "COMPLETE A Simple Request"
  label: cq8233c
  complete 8233
  note: Speak with Lord Jorach Ravenholdt in Ravenholdt Manor.

step "TURN IN A Simple Request"
  label: cq8233t
  goto "Alterac Mountains" 86.0 78.9 radius=20 optional
  turnin 8233
  note: Lord Jorach Ravenholdt in Alterac Mountains (86.0, 78.9). Check for a follow-up.
]=]},name="A Simple Request",level=50,races=" dwarf gnome human nightelf orc skyborneA skyborneH troll undead ",prev=0,live=false,group=false,others={},links={8234},zone="Darnassus",npc="Syurna",source=[=[format 2
names
  quest 8233 "A Simple Request"
guide spf-class-8233
title: Class / A Simple Request (#8233)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Simple Request"
  label: cq8233a
  goto "Darnassus" 36.8 21.8 radius=20 optional
  accept 8233
  note: Accept from Syurna in Darnassus (36.8, 21.8). Confirm the offer before accepting.

step "COMPLETE A Simple Request"
  label: cq8233c
  complete 8233
  note: Speak with Lord Jorach Ravenholdt in Ravenholdt Manor.

step "TURN IN A Simple Request"
  label: cq8233t
  goto "Alterac Mountains" 86.0 78.9 radius=20 optional
  turnin 8233
  note: Lord Jorach Ravenholdt in Alterac Mountains (86.0, 78.9). Check for a follow-up.
]=]},
[8234]={id=8234,class="rogue",name="Sealed Azure Bag",level=50,races=" dwarf gnome human nightelf orc skyborneA skyborneH troll undead ",prev=0,live=false,group=false,others={},links={8235},zone="Alterac Mountains",npc="Lord Jorach Ravenholdt",source=[=[format 2
names
  quest 8234 "Sealed Azure Bag"
guide spf-class-8234
title: Class / Sealed Azure Bag (#8234)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Sealed Azure Bag"
  label: cq8234a
  goto "Alterac Mountains" 86.0 79.0 radius=20 optional
  accept 8234
  note: Accept from Lord Jorach Ravenholdt in Alterac Mountains (86.0, 79.0). Confirm the offer before accepting.

step "COMPLETE Sealed Azure Bag"
  label: cq8234c
  collect 19775 count=1 for=8234
  complete 8234
  note: Retrieve the Sealed Azure Bag from the Timbermaw Shaman in Azshara. Then take the bag to Archmage Xylem, also found in Azshara.

step "TURN IN Sealed Azure Bag"
  label: cq8234t
  goto "Azshara" 29.3 40.2 radius=20 optional
  turnin 8234
  note: Archmage Xylem in Azshara (29.3, 40.2). Check for a follow-up.
]=]},
[8235]={id=8235,class="rogue",name="Encoded Fragments",level=50,races=" dwarf gnome human nightelf orc skyborneA skyborneH troll undead ",prev=8234,live=false,group=false,others={},links={8236},zone="Azshara",npc="Archmage Xylem",source=[=[format 2
names
  quest 8235 "Encoded Fragments"
guide spf-class-8235
title: Class / Encoded Fragments (#8235)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Encoded Fragments"
  label: cq8235a
  goto "Azshara" 29.6 40.6 radius=20 optional
  accept 8235
  note: Accept from Archmage Xylem in Azshara (29.6, 40.6). Confirm the offer before accepting.

step "COMPLETE Encoded Fragments"
  label: cq8235c
  collect 20023 count=10 for=8235
  complete 8235
  note: Bring 10 Encoded Fragments to Archmage Xylem in Azshara.

step "TURN IN Encoded Fragments"
  label: cq8235t
  goto "Azshara" 29.3 40.2 radius=20 optional
  turnin 8235
  note: Archmage Xylem in Azshara (29.3, 40.2). Check for a follow-up.
]=]},
[8236]={id=8236,class="rogue",name="The Azure Key",level=50,races=" dwarf gnome human nightelf orc skyborneA skyborneH troll undead ",prev=8235,live=true,group=true,others={},links={},zone="Azshara",npc="Archmage Xylem",source=[=[format 2
names
  quest 8236 "The Azure Key"
guide spf-class-8236
title: Class / The Azure Key (#8236)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Azure Key"
  label: cq8236a
  goto "Azshara" 29.6 40.6 radius=20 optional
  accept 8236
  note: Accept from Archmage Xylem in Azshara (29.6, 40.6). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Azure Key"
  label: cq8236c
  collect 20022 count=1 for=8236
  complete 8236
  note: Group, elite or instance quest. Return the Azure Key to Lord Jorach Ravenholdt.

step "TURN IN The Azure Key"
  label: cq8236t
  goto "Alterac Mountains" 86.0 78.9 radius=20 optional
  turnin 8236
  note: Lord Jorach Ravenholdt in Alterac Mountains (86.0, 78.9). Check for a follow-up.
]=]},
[8249]={id=8249,class="rogue",name="Junkboxes Needed",level=0,races="  ",prev=0,live=true,group=false,others={},links={},zone="",npc="Fahrad",source=[=[format 2
names
  quest 8249 "Junkboxes Needed"
guide spf-class-8249
title: Class / Junkboxes Needed (#8249)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Junkboxes Needed"
  label: cq8249a
  accept 8249
  note: Accept from Fahrad. Confirm the offer before accepting.

step "COMPLETE Junkboxes Needed"
  label: cq8249c
  collect 16885 count=5 for=8249
  complete 8249
  note: Check the live quest text for instructions.

step "TURN IN Junkboxes Needed"
  label: cq8249t
  turnin 8249
  note: Fahrad. Check for a follow-up.
]=]},
[8250]={id=8250,class="mage",alternate={faction="horde",npc="Uthel'nay",zone="Orgrimmar",source=[=[format 2
names
  quest 8250 "Magecraft"
guide spf-class-8250
title: Class / Magecraft (#8250)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Magecraft"
  label: cq8250a
  goto "Orgrimmar" 39.0 86.0 radius=20 optional
  accept 8250
  note: Accept from Uthel'nay in Orgrimmar (39.0, 86.0). Confirm the offer before accepting.

step "COMPLETE Magecraft"
  label: cq8250c
  complete 8250
  note: Seek out Sanath Lim-yo and gain passage to see Archmage Xylem.

step "TURN IN Magecraft"
  label: cq8250t
  goto "Azshara" 28.1 50.1 radius=20 optional
  turnin 8250
  note: Sanath Lim-yo in Azshara (28.1, 50.1). Check for a follow-up.
]=]},name="Magecraft",level=50,races=" gnome human orc skyborneA troll undead ",prev=0,live=false,group=false,others={},links={8251},zone="Ironforge",npc="Dink",source=[=[format 2
names
  quest 8250 "Magecraft"
guide spf-class-8250
title: Class / Magecraft (#8250)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Magecraft"
  label: cq8250a
  goto "Ironforge" 26.8 8.6 radius=20 optional
  accept 8250
  note: Accept from Dink in Ironforge (26.8, 8.6). Confirm the offer before accepting.

step "COMPLETE Magecraft"
  label: cq8250c
  complete 8250
  note: Seek out Sanath Lim-yo and gain passage to see Archmage Xylem.

step "TURN IN Magecraft"
  label: cq8250t
  goto "Azshara" 28.1 50.1 radius=20 optional
  turnin 8250
  note: Sanath Lim-yo in Azshara (28.1, 50.1). Check for a follow-up.
]=]},
[8251]={id=8251,class="mage",name="Magic Dust",level=50,races=" gnome human orc skyborneA troll undead ",prev=8250,live=false,group=false,others={},links={8252},zone="Azshara",npc="Archmage Xylem",source=[=[format 2
names
  quest 8251 "Magic Dust"
guide spf-class-8251
title: Class / Magic Dust (#8251)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Magic Dust"
  label: cq8251a
  goto "Azshara" 29.6 40.6 radius=20 optional
  accept 8251
  note: Accept from Archmage Xylem in Azshara (29.6, 40.6). Confirm the offer before accepting.

step "COMPLETE Magic Dust"
  label: cq8251c
  collect 20028 count=10 for=8251
  complete 8251
  note: Bring 10 Glittering Dust to Archmage Xylem.

step "TURN IN Magic Dust"
  label: cq8251t
  goto "Azshara" 29.3 40.2 radius=20 optional
  turnin 8251
  note: Archmage Xylem in Azshara (29.3, 40.2). Check for a follow-up.
]=]},
[8252]={id=8252,class="mage",name="The Siren's Coral",level=50,races=" gnome human orc skyborneA troll undead ",prev=8251,live=false,group=false,others={},links={8253},zone="Azshara",npc="Archmage Xylem",source=[=[format 2
names
  quest 8252 "The Siren's Coral"
guide spf-class-8252
title: Class / The Siren's Coral (#8252)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Siren's Coral"
  label: cq8252a
  goto "Azshara" 29.6 40.6 radius=20 optional
  accept 8252
  note: Accept from Archmage Xylem in Azshara (29.6, 40.6). Confirm the offer before accepting.

step "COMPLETE The Siren's Coral"
  label: cq8252c
  collect 20029 count=6 for=8252
  complete 8252
  note: Collect 6 Enchanted Coral and return them to Archmage Xylem.

step "TURN IN The Siren's Coral"
  label: cq8252t
  goto "Azshara" 29.3 40.2 radius=20 optional
  turnin 8252
  note: Archmage Xylem in Azshara (29.3, 40.2). Check for a follow-up.
]=]},
[8253]={id=8253,class="mage",name="Destroy Morphaz",level=50,races=" gnome human orc skyborneA troll undead ",prev=8252,live=true,group=true,others={},links={},zone="Azshara",npc="Archmage Xylem",source=[=[format 2
names
  quest 8253 "Destroy Morphaz"
guide spf-class-8253
title: Class / Destroy Morphaz (#8253)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Destroy Morphaz"
  label: cq8253a
  goto "Azshara" 29.6 40.6 radius=20 optional
  accept 8253
  note: Accept from Archmage Xylem in Azshara (29.6, 40.6). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Destroy Morphaz"
  label: cq8253c
  collect 20085 count=1 for=8253
  complete 8253
  note: Group, elite or instance quest. Retrieve the Arcane Shard from Morphaz and return to Archmage Xylem.

step "TURN IN Destroy Morphaz"
  label: cq8253t
  goto "Azshara" 29.3 40.2 radius=20 optional
  turnin 8253
  note: Archmage Xylem in Azshara (29.3, 40.2). Check for a follow-up.
]=]},
[8254]={id=8254,class="priest",alternate={faction="horde",npc="Ur'kyo",zone="Orgrimmar",source=[=[format 2
names
  quest 8254 "Cenarion Aid"
guide spf-class-8254
title: Class / Cenarion Aid (#8254)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Cenarion Aid"
  label: cq8254a
  goto "Orgrimmar" 35.6 87.6 radius=20 optional
  accept 8254
  note: Accept from Ur'kyo in Orgrimmar (35.6, 87.6). Confirm the offer before accepting.

step "COMPLETE Cenarion Aid"
  label: cq8254c
  complete 8254
  note: Seek out Ogtinc in Azshara.

step "TURN IN Cenarion Aid"
  label: cq8254t
  goto "Azshara" 42.4 42.6 radius=20 optional
  turnin 8254
  note: Ogtinc in Azshara (42.4, 42.6). Check for a follow-up.
]=]},name="Cenarion Aid",level=50,races=" dwarf gnome human nightelf troll undead ",prev=0,live=false,group=false,others={},links={8255},zone="Stormwind City",npc="Brother Joshua",source=[=[format 2
names
  quest 8254 "Cenarion Aid"
guide spf-class-8254
title: Class / Cenarion Aid (#8254)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Cenarion Aid"
  label: cq8254a
  goto "Stormwind City" 38.8 26.4 radius=20 optional
  accept 8254
  note: Accept from Brother Joshua in Stormwind City (38.8, 26.4). Confirm the offer before accepting.

step "COMPLETE Cenarion Aid"
  label: cq8254c
  complete 8254
  note: Seek out Ogtinc in Azshara.

step "TURN IN Cenarion Aid"
  label: cq8254t
  goto "Azshara" 42.4 42.6 radius=20 optional
  turnin 8254
  note: Ogtinc in Azshara (42.4, 42.6). Check for a follow-up.
]=]},
[8255]={id=8255,class="priest",name="Of Coursers We Know",level=50,races=" dwarf gnome human nightelf troll undead ",prev=8254,live=false,group=false,others={},links={8256},zone="Azshara",npc="Ogtinc",source=[=[format 2
names
  quest 8255 "Of Coursers We Know"
guide spf-class-8255
title: Class / Of Coursers We Know (#8255)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Of Coursers We Know"
  label: cq8255a
  goto "Azshara" 42.2 42.6 radius=20 optional
  accept 8255
  note: Accept from Ogtinc in Azshara (42.2, 42.6). Confirm the offer before accepting.

step "COMPLETE Of Coursers We Know"
  label: cq8255c
  collect 20027 count=4 for=8255
  complete 8255
  note: Acquire 4 Healthy Courser Glands and bring them to Ogtinc in Azshara. Ogtinc resides atop the cliffs northeast the Ruins of Eldarath.

step "TURN IN Of Coursers We Know"
  label: cq8255t
  goto "Azshara" 42.4 42.6 radius=20 optional
  turnin 8255
  note: Ogtinc in Azshara (42.4, 42.6). Check for a follow-up.
]=]},
[8256]={id=8256,class="priest",name="The Ichor of Undeath",level=50,races=" dwarf gnome human nightelf troll undead ",prev=8255,live=false,group=false,others={},links={8257},zone="Azshara",npc="Ogtinc",source=[=[format 2
names
  quest 8256 "The Ichor of Undeath"
guide spf-class-8256
title: Class / The Ichor of Undeath (#8256)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Ichor of Undeath"
  label: cq8256a
  goto "Azshara" 42.2 42.6 radius=20 optional
  accept 8256
  note: Accept from Ogtinc in Azshara (42.2, 42.6). Confirm the offer before accepting.

step "COMPLETE The Ichor of Undeath"
  label: cq8256c
  collect 7972 count=1 for=8256
  complete 8256
  note: Acquire an Ichor of Undeath for Ogtinc in Azshara. Ogtinc resides atop the cliffs northeast the Ruins of Eldarath.

step "TURN IN The Ichor of Undeath"
  label: cq8256t
  goto "Azshara" 42.4 42.6 radius=20 optional
  turnin 8256
  note: Ogtinc in Azshara (42.4, 42.6). Check for a follow-up.
]=]},
[8257]={id=8257,class="priest",name="Blood of Morphaz",level=50,races=" dwarf gnome human nightelf troll undead ",prev=8256,live=true,group=true,others={},links={},zone="Azshara",npc="Ogtinc",source=[=[format 2
names
  quest 8257 "Blood of Morphaz"
guide spf-class-8257
title: Class / Blood of Morphaz (#8257)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Blood of Morphaz"
  label: cq8257a
  goto "Azshara" 42.2 42.6 radius=20 optional
  accept 8257
  note: Accept from Ogtinc in Azshara (42.2, 42.6). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Blood of Morphaz"
  label: cq8257c
  collect 20025 count=1 for=8257
  complete 8257
  note: Group, elite or instance quest. Kill Morphaz in the sunken temple of Atal'Hakkar, and return his blood to Greta Mosshoof in Felwood. The entrance to the sunken temple can be found in the Swamp of Sorrows.

step "TURN IN Blood of Morphaz"
  label: cq8257t
  goto "Felwood" 51.2 82.1 radius=20 optional
  turnin 8257
  note: Greta Mosshoof in Felwood (51.2, 82.1). Check for a follow-up.
]=]},
[8258]={id=8258,class="shaman",name="The Darkreaver Menace",level=0,races="  ",prev=7667,live=true,group=true,others={},links={7669},zone="",npc="Sagorne Creststrider",source=[=[format 2
names
  quest 8258 "The Darkreaver Menace"
guide spf-class-8258
title: Class / The Darkreaver Menace (#8258)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Darkreaver Menace"
  label: cq8258a
  accept 8258
  note: Accept from Sagorne Creststrider. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Darkreaver Menace"
  label: cq8258c
  collect 18880 count=1 for=8258
  complete 8258
  note: Group, elite or instance quest. Use the Divination Scryer in the heart of the Great Ossuary's basement in the Scholomance. Doing so will bring forth spirits you must fight. Defeating these spirits will summon forth Death Knight Darkreaver; defeat him. Bring Darkreaver's Head to Sagorne Creststrider in the Valley of Wisdom, Orgrimmar.  Quest item #18746.

step "TURN IN The Darkreaver Menace"
  label: cq8258t
  turnin 8258
  note: Sagorne Creststrider. Check for a follow-up.
]=]},
[8259]={id=8259,class="shaman",name="A More Fitting Reward",level=0,races="  ",prev=7668,live=true,group=false,others={},links={},zone="",npc="Sagorne Creststrider",source=[=[format 2
names
  quest 8259 "A More Fitting Reward"
guide spf-class-8259
title: Class / A More Fitting Reward (#8259)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A More Fitting Reward"
  label: cq8259a
  accept 8259
  note: Accept from Sagorne Creststrider. Confirm the offer before accepting.

step "COMPLETE A More Fitting Reward"
  label: cq8259c
  complete 8259
  note: Check the live quest text for instructions.

step "TURN IN A More Fitting Reward"
  label: cq8259t
  turnin 8259
  note: Sagorne Creststrider. Check for a follow-up.
]=]},
[8410]={id=8410,class="shaman",name="Elemental Mastery",level=0,races="  ",prev=0,live=true,group=false,others={},links={8412},zone="",npc="Beram Skychaser / Sagorne Creststrider",source=[=[format 2
names
  quest 8410 "Elemental Mastery"
guide spf-class-8410
title: Class / Elemental Mastery (#8410)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Elemental Mastery"
  label: cq8410a
  accept 8410
  note: Accept from Beram Skychaser / Sagorne Creststrider. Confirm the offer before accepting.

step "COMPLETE Elemental Mastery"
  label: cq8410c
  collect 7069 count=1 for=8410
  collect 7068 count=1 for=8410
  collect 7067 count=1 for=8410
  collect 7070 count=1 for=8410
  complete 8410
  note: Collect a sample of air, fire, earth and water for Bath'rah the Windwatcher.

step "TURN IN Elemental Mastery"
  label: cq8410t
  turnin 8410
  note: Bath'rah the Windwatcher. Check for a follow-up.
]=]},
[8411]={id=8411,class="shaman",name="Mastering the Elements",level=0,races="  ",prev=0,live=true,group=false,others={},links={},zone="",npc="Bath'rah the Windwatcher",source=[=[format 2
names
  quest 8411 "Mastering the Elements"
guide spf-class-8411
title: Class / Mastering the Elements (#8411)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Mastering the Elements"
  label: cq8411a
  accept 8411
  note: Accept from Bath'rah the Windwatcher. Confirm the offer before accepting.

step "COMPLETE Mastering the Elements"
  label: cq8411c
  collect 7069 count=1 for=8411
  collect 7067 count=1 for=8411
  collect 7068 count=1 for=8411
  collect 7070 count=1 for=8411
  complete 8411
  note: Bring the elements earth, air, fire and water to Bath'rah the Windwatcher.

step "TURN IN Mastering the Elements"
  label: cq8411t
  turnin 8411
  note: Bath'rah the Windwatcher. Check for a follow-up.
]=]},
[8412]={id=8412,class="shaman",name="Spirit Totem",level=0,races="  ",prev=8410,live=true,group=false,others={},links={8413},zone="",npc="Bath'rah the Windwatcher",source=[=[format 2
names
  quest 8412 "Spirit Totem"
guide spf-class-8412
title: Class / Spirit Totem (#8412)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Spirit Totem"
  label: cq8412a
  accept 8412
  note: Accept from Bath'rah the Windwatcher. Confirm the offer before accepting.

step "COMPLETE Spirit Totem"
  label: cq8412c
  collect 20610 count=8 for=8412
  collect 20611 count=8 for=8412
  complete 8412
  note: Bring the pieces for the spirit totem to Bath'rah the Windwatcher.

step "TURN IN Spirit Totem"
  label: cq8412t
  turnin 8412
  note: Bath'rah the Windwatcher. Check for a follow-up.
]=]},
[8413]={id=8413,class="shaman",name="Da Voodoo",level=0,races="  ",prev=8412,live=true,group=true,others={},links={},zone="",npc="Bath'rah the Windwatcher",source=[=[format 2
names
  quest 8413 "Da Voodoo"
guide spf-class-8413
title: Class / Da Voodoo (#8413)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Da Voodoo"
  label: cq8413a
  accept 8413
  note: Accept from Bath'rah the Windwatcher. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Da Voodoo"
  label: cq8413c
  collect 20606 count=2 for=8413
  collect 20607 count=2 for=8413
  collect 20608 count=2 for=8413
  complete 8413
  note: Group, elite or instance quest. Bring the voodoo feathers to Bath'rah the Windwatcher.

step "TURN IN Da Voodoo"
  label: cq8413t
  turnin 8413
  note: Bath'rah the Windwatcher. Check for a follow-up.
]=]},
[8414]={id=8414,class="paladin",name="Dispelling Evil",level=50,races=" dwarf human ",prev=0,live=false,group=false,others={},links={8416},zone="Western Plaguelands",npc="Commander Ashlam Valorfist",source=[=[format 2
names
  quest 8414 "Dispelling Evil"
guide spf-class-8414
title: Class / Dispelling Evil (#8414)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Dispelling Evil"
  label: cq8414a
  goto "Western Plaguelands" 42.8 84.0 radius=20 optional
  accept 8414
  note: Accept from Commander Ashlam Valorfist in Western Plaguelands (42.8, 84.0). Confirm the offer before accepting.

step "COMPLETE Dispelling Evil"
  label: cq8414c
  collect 12840 count=20 for=8414
  complete 8414
  note: Collect 20 Minion's Scourgestones and bring them to High Priest Thel'danis in the Western Plaguelands.

step "TURN IN Dispelling Evil"
  label: cq8414t
  goto "Western Plaguelands" 52.1 83.3 radius=20 optional
  turnin 8414
  note: High Priest Thel'danis in Western Plaguelands (52.1, 83.3). Check for a follow-up.
]=]},
[8415]={id=8415,class="paladin",name="Chillwind Point",level=50,races=" dwarf human ",prev=0,live=false,group=false,others={},links={8414},zone="Ironforge",npc="Brandur Ironhammer",source=[=[format 2
names
  quest 8415 "Chillwind Point"
guide spf-class-8415
title: Class / Chillwind Point (#8415)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Chillwind Point"
  label: cq8415a
  goto "Ironforge" 23.6 6.6 radius=20 optional
  accept 8415
  note: Accept from Brandur Ironhammer in Ironforge (23.6, 6.6). Confirm the offer before accepting.

step "COMPLETE Chillwind Point"
  label: cq8415c
  complete 8415
  note: Speak to Commander Ashlam Valorfist at Chillwind Point.

step "TURN IN Chillwind Point"
  label: cq8415t
  goto "Western Plaguelands" 42.7 84.0 radius=20 optional
  turnin 8415
  note: Commander Ashlam Valorfist in Western Plaguelands (42.7, 84.0). Check for a follow-up.
]=]},
[8416]={id=8416,class="paladin",name="Inert Scourgestones",level=50,races=" dwarf human ",prev=8414,live=false,group=false,others={},links={8418},zone="Western Plaguelands",npc="High Priest Thel'danis",source=[=[format 2
names
  quest 8416 "Inert Scourgestones"
guide spf-class-8416
title: Class / Inert Scourgestones (#8416)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Inert Scourgestones"
  label: cq8416a
  goto "Western Plaguelands" 52.2 83.6 radius=20 optional
  accept 8416
  note: Accept from High Priest Thel'danis in Western Plaguelands (52.2, 83.6). Confirm the offer before accepting.

step "COMPLETE Inert Scourgestones"
  label: cq8416c
  complete 8416
  note: Bring the Inert Scourgestone to Commander Ashlan Valorfist in Chillwind Point.  Quest item #20612.

step "TURN IN Inert Scourgestones"
  label: cq8416t
  goto "Western Plaguelands" 42.7 84.0 radius=20 optional
  turnin 8416
  note: Commander Ashlam Valorfist in Western Plaguelands (42.7, 84.0). Check for a follow-up.
]=]},
[8417]={id=8417,class="warrior",alternate={faction="horde",npc="Sorek",zone="Orgrimmar",source=[=[format 2
names
  quest 8417 "A Troubled Spirit"
guide spf-class-8417
title: Class / A Troubled Spirit (#8417)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Troubled Spirit"
  label: cq8417a
  goto "Orgrimmar" 80.2 32.4 radius=20 optional
  accept 8417
  note: Accept from Sorek in Orgrimmar (80.2, 32.4). Confirm the offer before accepting.

step "COMPLETE A Troubled Spirit"
  label: cq8417c
  complete 8417
  note: Speak with the Fallen Hero of the Horde at the entrance to the Blasted Lands.

step "TURN IN A Troubled Spirit"
  label: cq8417t
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 8417
  note: Fallen Hero of the Horde in Swamp of Sorrows (34.3, 66.1). Check for a follow-up.
]=]},name="A Troubled Spirit",level=50,races=" dwarf gnome human nightelf orc skyborneA skyborneH tauren troll undead ",prev=0,live=false,group=false,others={},links={8423},zone="Darnassus",npc="Darnath Bladesinger",source=[=[format 2
names
  quest 8417 "A Troubled Spirit"
guide spf-class-8417
title: Class / A Troubled Spirit (#8417)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Troubled Spirit"
  label: cq8417a
  goto "Darnassus" 58.6 35.6 radius=20 optional
  accept 8417
  note: Accept from Darnath Bladesinger in Darnassus (58.6, 35.6). Confirm the offer before accepting.

step "COMPLETE A Troubled Spirit"
  label: cq8417c
  complete 8417
  note: Speak with the Fallen Hero of the Horde at the entrance to the Blasted Lands.

step "TURN IN A Troubled Spirit"
  label: cq8417t
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 8417
  note: Fallen Hero of the Horde in Swamp of Sorrows (34.3, 66.1). Check for a follow-up.
]=]},
[8418]={id=8418,class="paladin",name="Forging the Mightstone",level=50,races=" dwarf human ",prev=8416,live=true,group=true,others={},links={},zone="Western Plaguelands",npc="Commander Ashlam Valorfist",source=[=[format 2
names
  quest 8418 "Forging the Mightstone"
guide spf-class-8418
title: Class / Forging the Mightstone (#8418)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Forging the Mightstone"
  label: cq8418a
  goto "Western Plaguelands" 42.8 84.0 radius=20 optional
  accept 8418
  note: Accept from Commander Ashlam Valorfist in Western Plaguelands (42.8, 84.0). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Forging the Mightstone"
  label: cq8418c
  collect 20606 count=2 for=8418
  collect 20607 count=2 for=8418
  collect 20608 count=2 for=8418
  complete 8418
  note: Group, elite or instance quest. Bring the voodoo feathers to Ashlam Valorfist.

step "TURN IN Forging the Mightstone"
  label: cq8418t
  goto "Western Plaguelands" 42.7 84.0 radius=20 optional
  turnin 8418
  note: Commander Ashlam Valorfist in Western Plaguelands (42.7, 84.0). Check for a follow-up.
]=]},
[8419]={id=8419,class="warlock",name="An Imp's Request",level=50,races=" orc undead ",prev=0,live=false,group=false,others={8420},links={8421},zone="Orgrimmar",npc="Zevrost",source=[=[format 2
names
  quest 8419 "An Imp's Request"
guide spf-class-8419
title: Class / An Imp's Request (#8419)
group: Optional class quests
games: forever
version: 1

step "ACCEPT An Imp's Request"
  label: cq8419a
  goto "Orgrimmar" 48.4 45.6 radius=20 optional
  accept 8419
  note: Accept from Zevrost in Orgrimmar (48.4, 45.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE An Imp's Request"
  label: cq8419c
  collect 14256 count=1 for=8419
  complete 8419
  note: Bring a piece of felcloth to Impsy in Felwood.

step "TURN IN An Imp's Request"
  label: cq8419t
  goto "Felwood" 41.4 45.0 radius=20 optional
  turnin 8419
  note: Impsy in Felwood (41.4, 45.0). Check for a follow-up.
]=]},
[8420]={id=8420,class="warlock",name="Hot and Itchy",level=50,races=" gnome human orc undead ",prev=0,live=false,group=false,others={8419},links={8421},zone="Felwood",npc="Impsy",source=[=[format 2
names
  quest 8420 "Hot and Itchy"
guide spf-class-8420
title: Class / Hot and Itchy (#8420)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hot and Itchy"
  label: cq8420a
  goto "Felwood" 41.6 45.0 radius=20 optional
  accept 8420
  note: Accept from Impsy in Felwood (41.6, 45.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Hot and Itchy"
  label: cq8420c
  collect 14256 count=1 for=8420
  complete 8420
  note: Bring a piece of felcloth to Impsy in Felwood.

step "TURN IN Hot and Itchy"
  label: cq8420t
  goto "Felwood" 41.4 45.0 radius=20 optional
  turnin 8420
  note: Impsy in Felwood (41.4, 45.0). Check for a follow-up.
]=]},
[8421]={id=8421,class="warlock",name="The Wrong Stuff",level=50,races=" gnome human orc undead ",prev=0,live=false,group=false,others={},links={8422},zone="Felwood",npc="Impsy",source=[=[format 2
names
  quest 8421 "The Wrong Stuff"
guide spf-class-8421
title: Class / The Wrong Stuff (#8421)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Wrong Stuff"
  label: cq8421a
  goto "Felwood" 41.6 45.0 radius=20 optional
  accept 8421
  note: Accept from Impsy in Felwood (41.6, 45.0). Confirm the offer before accepting.

step "COMPLETE The Wrong Stuff"
  label: cq8421c
  collect 20613 count=10 for=8421
  collect 20614 count=4 for=8421
  complete 8421
  note: Bring 10 Rotting Wood and 4 Bloodvenom Essence to Impsy in Felwood.

step "TURN IN The Wrong Stuff"
  label: cq8421t
  goto "Felwood" 41.4 45.0 radius=20 optional
  turnin 8421
  note: Impsy in Felwood (41.4, 45.0). Check for a follow-up.
]=]},
[8422]={id=8422,class="warlock",name="Trolls of a Feather",level=50,races=" gnome human orc undead ",prev=8421,live=true,group=true,others={},links={},zone="Felwood",npc="Impsy",source=[=[format 2
names
  quest 8422 "Trolls of a Feather"
guide spf-class-8422
title: Class / Trolls of a Feather (#8422)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Trolls of a Feather"
  label: cq8422a
  goto "Felwood" 41.6 45.0 radius=20 optional
  accept 8422
  note: Accept from Impsy in Felwood (41.6, 45.0). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Trolls of a Feather"
  label: cq8422c
  collect 20606 count=2 for=8422
  collect 20607 count=2 for=8422
  collect 20608 count=2 for=8422
  complete 8422
  note: Group, elite or instance quest. Bring a total of 6 Voodoo Feathers from the trolls in sunken temple.

step "TURN IN Trolls of a Feather"
  label: cq8422t
  goto "Felwood" 41.4 45.0 radius=20 optional
  turnin 8422
  note: Impsy in Felwood (41.4, 45.0). Check for a follow-up.
]=]},
[8423]={id=8423,class="warrior",name="Warrior Kinship",level=50,races=" dwarf gnome human nightelf orc skyborneA skyborneH tauren troll undead ",prev=8417,live=false,group=false,others={},links={8424},zone="Swamp of Sorrows",npc="Fallen Hero of the Horde",source=[=[format 2
names
  quest 8423 "Warrior Kinship"
guide spf-class-8423
title: Class / Warrior Kinship (#8423)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Warrior Kinship"
  label: cq8423a
  goto "Swamp of Sorrows" 34.3 66.2 radius=20 optional
  accept 8423
  note: Accept from Fallen Hero of the Horde in Swamp of Sorrows (34.3, 66.2). Confirm the offer before accepting.

step "COMPLETE Warrior Kinship"
  label: cq8423c
  complete 8423
  note: Kill 7 Helboar in the Blasted Lands and return to the Fallen Hero of the Horde.

step "TURN IN Warrior Kinship"
  label: cq8423t
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 8423
  note: Fallen Hero of the Horde in Swamp of Sorrows (34.3, 66.1). Check for a follow-up.
]=]},
[8424]={id=8424,class="warrior",name="War on the Shadowsworn",level=50,races=" dwarf gnome human nightelf orc skyborneA skyborneH tauren troll undead ",prev=8423,live=false,group=false,others={},links={8425},zone="Swamp of Sorrows",npc="Fallen Hero of the Horde",source=[=[format 2
names
  quest 8424 "War on the Shadowsworn"
guide spf-class-8424
title: Class / War on the Shadowsworn (#8424)
group: Optional class quests
games: forever
version: 1

step "ACCEPT War on the Shadowsworn"
  label: cq8424a
  goto "Swamp of Sorrows" 34.3 66.2 radius=20 optional
  accept 8424
  note: Accept from Fallen Hero of the Horde in Swamp of Sorrows (34.3, 66.2). Confirm the offer before accepting.

step "COMPLETE War on the Shadowsworn"
  label: cq8424c
  complete 8424
  note: Slaughter the Shadowsworn in the Blasted Lands and return to the Fallen Hero of the Horde.

step "TURN IN War on the Shadowsworn"
  label: cq8424t
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 8424
  note: Fallen Hero of the Horde in Swamp of Sorrows (34.3, 66.1). Check for a follow-up.
]=]},
[8425]={id=8425,class="warrior",name="Voodoo Feathers",level=50,races=" dwarf gnome human nightelf orc skyborneA skyborneH tauren troll undead ",prev=8424,live=true,group=true,others={},links={},zone="Swamp of Sorrows",npc="Fallen Hero of the Horde",source=[=[format 2
names
  quest 8425 "Voodoo Feathers"
guide spf-class-8425
title: Class / Voodoo Feathers (#8425)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Voodoo Feathers"
  label: cq8425a
  goto "Swamp of Sorrows" 34.3 66.2 radius=20 optional
  accept 8425
  note: Accept from Fallen Hero of the Horde in Swamp of Sorrows (34.3, 66.2). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Voodoo Feathers"
  label: cq8425c
  collect 20606 count=2 for=8425
  collect 20607 count=2 for=8425
  collect 20608 count=2 for=8425
  complete 8425
  note: Group, elite or instance quest. Bring the Voodoo Feathers from the trolls in the Sunken Temple to the Fallen Hero of the Horde.

step "TURN IN Voodoo Feathers"
  label: cq8425t
  goto "Swamp of Sorrows" 34.3 66.1 radius=20 optional
  turnin 8425
  note: Fallen Hero of the Horde in Swamp of Sorrows (34.3, 66.1). Check for a follow-up.
]=]},
[9051]={id=9051,class="druid",name="Toxic Test",level=50,races=" nightelf tauren ",prev=9052,live=true,group=true,others={},links={9053},zone="Un'Goro Crater",npc="Torwa Pathfinder",source=[=[format 2
names
  quest 9051 "Toxic Test"
guide spf-class-9051
title: Class / Toxic Test (#9051)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Toxic Test"
  label: cq9051a
  goto "Un'Goro Crater" 71.6 76.0 radius=20 optional
  accept 9051
  note: Accept from Torwa Pathfinder in Un'Goro Crater (71.6, 76.0). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Toxic Test"
  label: cq9051c
  complete 9051
  note: Group, elite or instance quest. Stab a Devilsaur with the Devilsaur Barb. Return to Torwa Pathfinder in Un'Goro Crater when you have completed this task.  Quest item #22432.

step "TURN IN Toxic Test"
  label: cq9051t
  goto "Un'Goro Crater" 71.6 76.0 radius=20 optional
  turnin 9051
  note: Torwa Pathfinder in Un'Goro Crater (71.6, 76.0). Check for a follow-up.
]=]},
[9052]={id=9052,class="druid",name="Bloodpetal Poison",level=50,races=" nightelf tauren ",prev=9063,live=false,group=false,others={},links={9051},zone="Un'Goro Crater",npc="Torwa Pathfinder",source=[=[format 2
names
  quest 9052 "Bloodpetal Poison"
guide spf-class-9052
title: Class / Bloodpetal Poison (#9052)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Bloodpetal Poison"
  label: cq9052a
  goto "Un'Goro Crater" 71.6 76.0 radius=20 optional
  accept 9052
  note: Accept from Torwa Pathfinder in Un'Goro Crater (71.6, 76.0). Confirm the offer before accepting.

step "COMPLETE Bloodpetal Poison"
  label: cq9052c
  collect 22435 count=8 for=9052
  collect 22434 count=8 for=9052
  complete 9052
  note: Collect 8 Bloodcap and 8 Gorishi Stings, and return to Torwa Pathfinder in Un'Goro Crater.

step "TURN IN Bloodpetal Poison"
  label: cq9052t
  goto "Un'Goro Crater" 71.6 76.0 radius=20 optional
  turnin 9052
  note: Torwa Pathfinder in Un'Goro Crater (71.6, 76.0). Check for a follow-up.
]=]},
[9053]={id=9053,class="druid",name="A Better Ingredient",level=50,races=" nightelf tauren ",prev=9051,live=true,group=true,others={},links={},zone="Un'Goro Crater",npc="Torwa Pathfinder",source=[=[format 2
names
  quest 9053 "A Better Ingredient"
guide spf-class-9053
title: Class / A Better Ingredient (#9053)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Better Ingredient"
  label: cq9053a
  goto "Un'Goro Crater" 71.6 76.0 radius=20 optional
  accept 9053
  note: Accept from Torwa Pathfinder in Un'Goro Crater (71.6, 76.0). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE A Better Ingredient"
  label: cq9053c
  collect 22444 count=1 for=9053
  complete 9053
  note: Group, elite or instance quest. Retrieve a Putrid Vine from the guardian at the bottom of the Sunken Temple and return to Torwa Pathfinder.

step "TURN IN A Better Ingredient"
  label: cq9053t
  goto "Un'Goro Crater" 71.6 76.0 radius=20 optional
  turnin 9053
  note: Torwa Pathfinder in Un'Goro Crater (71.6, 76.0). Check for a follow-up.
]=]},
[9063]={id=9063,class="druid",name="Torwa Pathfinder",level=50,races="  ",prev=0,live=true,group=false,others={},links={9052},zone="",npc="Turak Runetotem / Mathrengyl Bearwalker / Theridran / Loganaar",source=[=[format 2
names
  quest 9063 "Torwa Pathfinder"
guide spf-class-9063
title: Class / Torwa Pathfinder (#9063)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Torwa Pathfinder"
  label: cq9063a
  accept 9063
  note: Accept from Turak Runetotem / Mathrengyl Bearwalker / Theridran / Loganaar. Confirm the offer before accepting.

step "COMPLETE Torwa Pathfinder"
  label: cq9063c
  complete 9063
  note: Speak with Torwa Pathfinder in Un'Goro Crater.

step "TURN IN Torwa Pathfinder"
  label: cq9063t
  turnin 9063
  note: Torwa Pathfinder. Check for a follow-up.
]=]},
[9362]={id=9362,class="mage",name="Warlord Krellian",level=60,races=" gnome human orc skyborneA troll undead ",prev=0,live=false,group=false,others={},links={9364},zone="Azshara",npc="Archmage Xylem",source=[=[format 2
names
  quest 9362 "Warlord Krellian"
guide spf-class-9362
title: Class / Warlord Krellian (#9362)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Warlord Krellian"
  label: cq9362a
  goto "Azshara" 29.6 40.6 radius=20 optional
  accept 9362
  note: Accept from Archmage Xylem in Azshara (29.6, 40.6). Confirm the offer before accepting.

step "COMPLETE Warlord Krellian"
  label: cq9362c
  collect 23250 count=1 for=9362
  complete 9362
  note: Retrieve the Prismatic Shell for Archmage Xylem. The Archmage resides in a tower atop the cliffs of Azshara.

step "TURN IN Warlord Krellian"
  label: cq9362t
  goto "Azshara" 29.3 40.2 radius=20 optional
  turnin 9362
  note: Archmage Xylem in Azshara (29.3, 40.2). Check for a follow-up.
]=]},
[9364]={id=9364,class="mage",name="Fragmented Magic",level=60,races=" gnome human orc skyborneA troll undead ",prev=9362,live=false,group=false,others={},links={},zone="Azshara",npc="Archmage Xylem",source=[=[format 2
names
  quest 9364 "Fragmented Magic"
guide spf-class-9364
title: Class / Fragmented Magic (#9364)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Fragmented Magic"
  label: cq9364a
  goto "Azshara" 29.6 40.6 radius=20 optional
  accept 9364
  note: Accept from Archmage Xylem in Azshara (29.6, 40.6). Confirm the offer before accepting.

step "COMPLETE Fragmented Magic"
  label: cq9364c
  complete 9364
  note: Polymorph the Spitelash of Azshara and kill the clones that appear several seconds later. When you have slain 50 Polymorph Clones, return to Archmage Xylem in Azshara.  Quest item #23250.

step "TURN IN Fragmented Magic"
  label: cq9364t
  goto "Azshara" 29.3 40.2 radius=20 optional
  turnin 9364
  note: Archmage Xylem in Azshara (29.3, 40.2). Check for a follow-up.
]=]},
[65593]={id=65593,class="warlock",name="Hearts of the Lovers",level=20,races="  ",prev=1472,live=true,group=false,others={},links={65597},zone="",npc="Godrick Farsan",source=[=[format 2
names
  quest 65593 "Hearts of the Lovers"
guide spf-class-65593
title: Class / Hearts of the Lovers (#65593)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hearts of the Lovers"
  label: cq65593a
  accept 65593
  note: Accept from Godrick Farsan. Confirm the offer before accepting.

step "COMPLETE Hearts of the Lovers"
  label: cq65593c
  collect 190179 count=1 for=65593
  collect 190180 count=1 for=65593
  complete 65593
  note: Bring the hearts of Avelina Lilly and Isaac Pearson to Carendin Halgar in the Temple of the Damned.

step "TURN IN Hearts of the Lovers"
  label: cq65593t
  turnin 65593
  note: Carendin Halgar. Check for a follow-up.
]=]},
[65597]={id=65597,class="warlock",name="The Binding",level=0,races=" orc undead ",prev=65593,live=true,group=false,others={},links={},zone="Undercity",npc="Carendin Halgar",source=[=[format 2
names
  quest 65597 "The Binding"
guide spf-class-65597
title: Class / The Binding (#65597)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Binding"
  label: cq65597a
  goto "Undercity" 85.0 25.6 radius=20 optional
  accept 65597
  note: Accept from Carendin Halgar in Undercity (85.0, 25.6). Confirm the offer before accepting.

step "COMPLETE The Binding"
  label: cq65597c
  complete 65597
  note: Using the Lovers' Hearts, summon and subdue an incubus, then return the Lovers' Hearts to Carendin Halgar in the Magic Quarter of the Undercity.  Quest item #190181.

step "TURN IN The Binding"
  label: cq65597t
  goto "Undercity" 85.1 26.0 radius=20 optional
  turnin 65597
  note: Carendin Halgar in Undercity (85.1, 26.0). Check for a follow-up.
]=]},
[65601]={id=65601,class="warlock",name="Love Hurts",level=20,races=" orc undead ",prev=1507,live=false,group=false,others={},links={65610},zone="Orgrimmar",npc="Cazul",source=[=[format 2
names
  quest 65601 "Love Hurts"
guide spf-class-65601
title: Class / Love Hurts (#65601)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Love Hurts"
  label: cq65601a
  goto "Orgrimmar" 47.2 46.6 radius=20 optional
  accept 65601
  note: Accept from Cazul in Orgrimmar (47.2, 46.6). Confirm the offer before accepting.

step "COMPLETE Love Hurts"
  label: cq65601c
  complete 65601
  note: Speak with Magar in Orgrimmar.

step "TURN IN Love Hurts"
  label: cq65601t
  goto "Orgrimmar" 63.7 49.9 radius=20 optional
  turnin 65601
  note: Magar in Orgrimmar (63.7, 49.9). Check for a follow-up.
]=]},
[65602]={id=65602,class="warlock",name="What Is Love?",level=20,races="  ",prev=1716,live=true,group=false,others={},links={65603},zone="",npc="Takar the Seer",source=[=[format 2
names
  quest 65602 "What Is Love?"
guide spf-class-65602
title: Class / What Is Love? (#65602)
group: Optional class quests
games: forever
version: 1

step "ACCEPT What Is Love?"
  label: cq65602a
  accept 65602
  note: Accept from Takar the Seer. Confirm the offer before accepting.

step "COMPLETE What Is Love?"
  label: cq65602c
  collect 190309 count=1 for=65602
  complete 65602
  note: Retrieve the Wooden Figurine and bring it to Gakin the Darkbinder in the Mage Quarter of Stormwind.

step "TURN IN What Is Love?"
  label: cq65602t
  turnin 65602
  note: Gakin the Darkbinder. Check for a follow-up.
]=]},
[65603]={id=65603,class="warlock",name="The Binding",level=0,races=" gnome human ",prev=65602,live=true,group=false,others={},links={},zone="Stormwind City",npc="Gakin the Darkbinder",source=[=[format 2
names
  quest 65603 "The Binding"
guide spf-class-65603
title: Class / The Binding (#65603)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Binding"
  label: cq65603a
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  accept 65603
  note: Accept from Gakin the Darkbinder in Stormwind City (39.2, 85.2). Confirm the offer before accepting.

step "COMPLETE The Binding"
  label: cq65603c
  complete 65603
  note: Using the Wooden Figurine, summon and subdue an incubus, then return the Wooden Figurine to Gakin the Darkbinder in the Slaughtered Lamb.  Quest item #190186.

step "TURN IN The Binding"
  label: cq65603t
  goto "Stormwind City" 39.2 85.2 radius=20 optional
  turnin 65603
  note: Gakin the Darkbinder in Stormwind City (39.2, 85.2). Check for a follow-up.
]=]},
[65604]={id=65604,class="warlock",name="The Binding",level=0,races=" orc undead ",prev=65610,live=true,group=false,others={},links={},zone="Orgrimmar",npc="Gan'rul Bloodeye",source=[=[format 2
names
  quest 65604 "The Binding"
guide spf-class-65604
title: Class / The Binding (#65604)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Binding"
  label: cq65604a
  goto "Orgrimmar" 48.2 45.6 radius=20 optional
  accept 65604
  note: Accept from Gan'rul Bloodeye in Orgrimmar (48.2, 45.6). Confirm the offer before accepting.

step "COMPLETE The Binding"
  label: cq65604c
  complete 65604
  note: Using the Withered Scarf, summon and subdue an incubus, then return the Withered Scarf to Gan'rul Bloodeye in Orgrimmar.  Quest item #190187.

step "TURN IN The Binding"
  label: cq65604t
  goto "Orgrimmar" 48.3 45.3 radius=20 optional
  turnin 65604
  note: Gan'rul Bloodeye in Orgrimmar (48.3, 45.3). Check for a follow-up.
]=]},
[65610]={id=65610,class="warlock",name="Wish You Were Here",level=20,races=" orc undead ",prev=65601,live=false,group=false,others={},links={65604},zone="Orgrimmar",npc="Magar",source=[=[format 2
names
  quest 65610 "Wish You Were Here"
guide spf-class-65610
title: Class / Wish You Were Here (#65610)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Wish You Were Here"
  label: cq65610a
  goto "Orgrimmar" 63.6 50.0 radius=20 optional
  accept 65610
  note: Accept from Magar in Orgrimmar (63.6, 50.0). Confirm the offer before accepting.

step "COMPLETE Wish You Were Here"
  label: cq65610c
  collect 190232 count=1 for=65610
  complete 65610
  note: Investigate Fallen Sky Lake in Ashenvale and report your findings to Gan'rul Bloodeye in Orgrimmar.

step "TURN IN Wish You Were Here"
  label: cq65610t
  goto "Orgrimmar" 48.3 45.3 radius=20 optional
  turnin 65610
  note: Gan'rul Bloodeye in Orgrimmar (48.3, 45.3). Check for a follow-up.
]=]},
[78088]={id=78088,class="paladin",name="A Strange Artifact",level=22,races="  ",prev=0,live=true,group=false,others={},links={},zone="",npc="Strange Orb",source=[=[format 2
names
  quest 78088 "A Strange Artifact"
guide spf-class-78088
title: Class / A Strange Artifact (#78088)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Strange Artifact"
  label: cq78088a
  accept 78088
  note: Accept from Strange Orb. Confirm the offer before accepting.

step "COMPLETE A Strange Artifact"
  label: cq78088c
  complete 78088
  note: Bring the Althalaxx Orb to Delgren the Purifier at Maestra's Post in Ashenvale.  Quest item #209836.

step "TURN IN A Strange Artifact"
  label: cq78088t
  turnin 78088
  note: Delgren the Purifier. Check for a follow-up.
]=]},
[78091]={id=78091,class="paladin",name="Earning Your Salt",level=22,races=" dwarf human ",prev=0,live=false,group=false,others={},links={78092},zone="Stormwind City",npc="Ursula Deline",source=[=[format 2
names
  quest 78091 "Earning Your Salt"
guide spf-class-78091
title: Class / Earning Your Salt (#78091)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Earning Your Salt"
  label: cq78091a
  goto "Stormwind City" 26.2 77.4 radius=20 optional
  accept 78091
  note: Accept from Ursula Deline in Stormwind City (26.2, 77.4). Confirm the offer before accepting.

step "COMPLETE Earning Your Salt"
  label: cq78091c
  collect 209778 count=14 for=78091
  complete 78091
  note: Collect 14 Summoner's Salt from Blackrock Summoners in Redridge Mountains, then return to Ursula Deline in Stormwind.

step "TURN IN Earning Your Salt"
  label: cq78091t
  goto "Stormwind City" 39.9 84.2 radius=20 optional
  turnin 78091
  note: Ursula Deline in Stormwind City (39.9, 84.2). Check for a follow-up.
]=]},
[78092]={id=78092,class="paladin",name="It Must Be Destroyed",level=22,races=" dwarf human ",prev=78091,live=false,group=false,others={},links={},zone="Stormwind City",npc="Ursula Deline",source=[=[format 2
names
  quest 78092 "It Must Be Destroyed"
guide spf-class-78092
title: Class / It Must Be Destroyed (#78092)
group: Optional class quests
games: forever
version: 1

step "ACCEPT It Must Be Destroyed"
  label: cq78092a
  goto "Stormwind City" 26.2 77.4 radius=20 optional
  accept 78092
  note: Accept from Ursula Deline in Stormwind City (26.2, 77.4). Confirm the offer before accepting.

step "COMPLETE It Must Be Destroyed"
  label: cq78092c
  collect 209779 count=12 for=78092
  complete 78092
  note: Gather 12 Motes of Mannoroth from demons in Ashenvale. Bring them along with the Orb of Althalaxx to the Spear of Mannoroth at Demon Fall Canyon.  Quest item #209748.

step "TURN IN It Must Be Destroyed"
  label: cq78092t
  goto "Ashenvale" 89.5 77.0 radius=20 optional
  turnin 78092
  note: Spear of Mannoroth in Ashenvale (89.5, 77.0). Check for a follow-up.
]=]},
[78261]={id=78261,class="rogue",name="The Horn of Xelthos",level=1,races="  ",prev=0,live=true,group=false,others={},links={78307},zone="",npc="Dead Drop",source=[=[format 2
names
  quest 78261 "The Horn of Xelthos"
guide spf-class-78261
title: Class / The Horn of Xelthos (#78261)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Horn of Xelthos"
  label: cq78261a
  accept 78261
  note: Accept from Dead Drop. Confirm the offer before accepting.

step "COMPLETE The Horn of Xelthos"
  label: cq78261c
  collect 210183 count=1 for=78261
  complete 78261
  note: Find The Horn of Xelthos inside of Shadowfang Keep. Then, return it to C's dead drop near Pyrewood Village. You must complete the job alone. Find Veenix x1.

step "TURN IN The Horn of Xelthos"
  label: cq78261t
  turnin 78261
  note: Dead Drop. Check for a follow-up.
]=]},
[78307]={id=78307,class="rogue",name="The Horn of Xelthos",level=1,races=" dwarf gnome human nightelf orc skyborneA skyborneH troll undead ",prev=78261,live=true,group=false,others={},links={78676},zone="",npc="",source=[=[format 2
names
  quest 78307 "The Horn of Xelthos"
guide spf-class-78307
title: Class / The Horn of Xelthos (#78307)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Horn of Xelthos"
  label: cq78307a
  accept 78307
  note: Check your quest item or the live offer.. Confirm the offer before accepting.

step "COMPLETE The Horn of Xelthos"
  label: cq78307c
  complete 78307
  note: Return to C's dead drop near Pyrewood Village to collect your payment.

step "TURN IN The Horn of Xelthos"
  label: cq78307t
  goto "Silverpine Forest" 47.1 71.0 radius=20 optional
  turnin 78307
  note: Dead Drop in Silverpine Forest (47.1, 71.0). Check for a follow-up.
]=]},
[78676]={id=78676,class="rogue",name="The Eye of Bhossca",level=25,races="  ",prev=78307,live=true,group=false,others={},links={78699},zone="",npc="Dead Drop",source=[=[format 2
names
  quest 78676 "The Eye of Bhossca"
guide spf-class-78676
title: Class / The Eye of Bhossca (#78676)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Eye of Bhossca"
  label: cq78676a
  accept 78676
  note: Accept from Dead Drop. Confirm the offer before accepting.

step "COMPLETE The Eye of Bhossca"
  label: cq78676c
  collect 210953 count=1 for=78676
  complete 78676
  note: Find The Eye of Bhossca inside of the Scarlet Monastery. Then, return it to C's dead drop near Pyrewood Village. You must complete the job alone.

step "TURN IN The Eye of Bhossca"
  label: cq78676t
  turnin 78676
  note: Dead Drop. Check for a follow-up.
]=]},
[78699]={id=78699,class="rogue",name="The Eye of Bhossca",level=25,races=" dwarf gnome human nightelf orc skyborneA skyborneH troll undead ",prev=78676,live=true,group=false,others={},links={},zone="",npc="",source=[=[format 2
names
  quest 78699 "The Eye of Bhossca"
guide spf-class-78699
title: Class / The Eye of Bhossca (#78699)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Eye of Bhossca"
  label: cq78699a
  accept 78699
  note: Check your quest item or the live offer.. Confirm the offer before accepting.

step "COMPLETE The Eye of Bhossca"
  label: cq78699c
  complete 78699
  note: Return to C's dead drop near Pyrewood Village to collect your payment.

step "TURN IN The Eye of Bhossca"
  label: cq78699t
  goto "Silverpine Forest" 47.1 71.0 radius=20 optional
  turnin 78699
  note: Dead Drop in Silverpine Forest (47.1, 71.0). Check for a follow-up.
]=]},
[78823]={id=78823,class="hunter",name="Terror of the Desert Skies",level=26,races=" dwarf human nightelf orc skyborneA skyborneH tauren troll ",prev=0,live=true,group=false,others={},links={},zone="",npc="",source=[=[format 2
names
  quest 78823 "Terror of the Desert Skies"
guide spf-class-78823
title: Class / Terror of the Desert Skies (#78823)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Terror of the Desert Skies"
  label: cq78823a
  accept 78823
  note: Check your quest item or the live offer.. Confirm the offer before accepting.

step "COMPLETE Terror of the Desert Skies"
  label: cq78823c
  collect 211269 count=1 for=78823
  complete 78823
  note: Bring the Primitive Drawing to Hemet Nesingwary in Stranglethorn Vale.

step "TURN IN Terror of the Desert Skies"
  label: cq78823t
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 78823
  note: Hemet Nesingwary in Stranglethorn Vale (35.7, 10.8). Check for a follow-up.
]=]},
[78830]={id=78830,class="hunter",name="Terror of the Desert Skies",level=26,races=" dwarf human nightelf orc skyborneA skyborneH tauren troll ",prev=0,live=true,group=false,others={},links={},zone="Stranglethorn Vale",npc="Hemet Nesingwary",source=[=[format 2
names
  quest 78830 "Terror of the Desert Skies"
guide spf-class-78830
title: Class / Terror of the Desert Skies (#78830)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Terror of the Desert Skies"
  label: cq78830a
  goto "Stranglethorn Vale" 35.6 10.8 radius=20 optional
  accept 78830
  note: Accept from Hemet Nesingwary in Stranglethorn Vale (35.6, 10.8). Confirm the offer before accepting.

step "COMPLETE Terror of the Desert Skies"
  label: cq78830c
  collect 211293 count=1 for=78830
  complete 78830
  note: Get a Crimson Trophy Quill from Gharrik in the Badlands. Then, return to Hemet Nesingwary in Stranglethorn Vale.  Quest item #211272.

step "TURN IN Terror of the Desert Skies"
  label: cq78830t
  goto "Stranglethorn Vale" 35.7 10.8 radius=20 optional
  turnin 78830
  note: Hemet Nesingwary in Stranglethorn Vale (35.7, 10.8). Check for a follow-up.
]=]},
[79358]={id=79358,class="shaman",name="Storm, Earth, and Fire",level=0,races="  ",prev=96264,live=true,group=false,others={},links={},zone="",npc="Veyric Thunderhame",source=[=[format 2
names
  quest 79358 "Storm, Earth, and Fire"
guide spf-class-79358
title: Class / Storm, Earth, and Fire (#79358)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Storm, Earth, and Fire"
  label: cq79358a
  accept 79358
  note: Accept from Veyric Thunderhame. Confirm the offer before accepting.

step "COMPLETE Storm, Earth, and Fire"
  label: cq79358c
  collect 274046 count=5 for=79358
  collect 274045 count=5 for=79358
  collect 274044 count=5 for=79358
  collect 274047 count=5 for=79358
  complete 79358
  note: Collect 5 Twisted Fire Totems, 5 Twisted Earth Totems, 5 Twisted Air Totems, and 5 Twisted Water Totems for Veyric Thunderhame in Arathi Highlands.  Quest item #274483.

step "TURN IN Storm, Earth, and Fire"
  label: cq79358t
  turnin 79358
  note: Veyric Thunderhame. Check for a follow-up.
]=]},
[79360]={id=79360,class="shaman",name="Elemental Aid",level=30,races="  ",prev=0,live=true,group=true,others={},links={79364},zone="",npc="Prate Cloudseer",source=[=[format 2
names
  quest 79360 "Elemental Aid"
guide spf-class-79360
title: Class / Elemental Aid (#79360)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Elemental Aid"
  label: cq79360a
  accept 79360
  note: Accept from Prate Cloudseer. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Elemental Aid"
  label: cq79360c
  collect 274463 count=1 for=79360
  complete 79360
  note: Group, elite or instance quest. Defeat Charlga Razorflank in Razorfen Kraul and collect information on the quilboar's plans.

step "TURN IN Elemental Aid"
  label: cq79360t
  turnin 79360
  note: Rau Cliffrunner. Check for a follow-up.
]=]},
[79361]={id=79361,class="shaman",name="Storm, Earth, and Fire",level=30,races=" orc skyborneH tauren troll ",prev=79364,live=false,group=false,others={},links={79366},zone="Thousand Needles",npc="Prate Cloudseer",source=[=[format 2
names
  quest 79361 "Storm, Earth, and Fire"
guide spf-class-79361
title: Class / Storm, Earth, and Fire (#79361)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Storm, Earth, and Fire"
  label: cq79361a
  goto "Thousand Needles" 53.6 42.8 radius=20 optional
  accept 79361
  note: Accept from Prate Cloudseer in Thousand Needles (53.6, 42.8). Confirm the offer before accepting.

step "COMPLETE Storm, Earth, and Fire"
  label: cq79361c
  collect 274046 count=5 for=79361
  collect 274045 count=5 for=79361
  collect 274044 count=5 for=79361
  collect 274047 count=5 for=79361
  complete 79361
  note: Collect 5 Twisted Fire Totems, 5 Twisted Earth Totems, 5 Twisted Air Totems, and 5 Twisted Water Totems for Prate Cloudseer in Thousand Needles.  Quest item #274483.

step "TURN IN Storm, Earth, and Fire"
  label: cq79361t
  goto "Thousand Needles" 53.5 42.7 radius=20 optional
  turnin 79361
  note: Prate Cloudseer in Thousand Needles (53.5, 42.7). Check for a follow-up.
]=]},
[79364]={id=79364,class="shaman",name="Eyes on the Sky",level=30,races=" orc skyborneH tauren troll ",prev=79360,live=false,group=false,others={},links={79361},zone="Thousand Needles",npc="Rau Cliffrunner",source=[=[format 2
names
  quest 79364 "Eyes on the Sky"
guide spf-class-79364
title: Class / Eyes on the Sky (#79364)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Eyes on the Sky"
  label: cq79364a
  goto "Thousand Needles" 46.0 51.6 radius=20 optional
  accept 79364
  note: Accept from Rau Cliffrunner in Thousand Needles (46.0, 51.6). Confirm the offer before accepting.

step "COMPLETE Eyes on the Sky"
  label: cq79364c
  complete 79364
  note: Speak with Prate Cloudseer in Thousand Needles.

step "TURN IN Eyes on the Sky"
  label: cq79364t
  goto "Thousand Needles" 53.5 42.7 radius=20 optional
  turnin 79364
  note: Prate Cloudseer in Thousand Needles (53.5, 42.7). Check for a follow-up.
]=]},
[79366]={id=79366,class="shaman",name="Heed My Call",level=30,races="  ",prev=79361,live=true,group=true,others={},links={79442},zone="",npc="Prate Cloudseer",source=[=[format 2
names
  quest 79366 "Heed My Call"
guide spf-class-79366
title: Class / Heed My Call (#79366)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Heed My Call"
  label: cq79366a
  accept 79366
  note: Accept from Prate Cloudseer. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Heed My Call"
  label: cq79366c
  collect 212792 count=1 for=79366
  complete 79366
  note: Group, elite or instance quest. Use the Twisted Totems to put an end to the quilboar ritual.  Quest item #268582.

step "TURN IN Heed My Call"
  label: cq79366t
  turnin 79366
  note: Rau Cliffrunner. Check for a follow-up.
]=]},
[79442]={id=79442,class="shaman",name="The Tempest's Weapons",level=30,races=" orc skyborneH tauren troll ",prev=79366,live=false,group=false,others={},links={},zone="Thousand Needles",npc="Rau Cliffrunner",source=[=[format 2
names
  quest 79442 "The Tempest's Weapons"
guide spf-class-79442
title: Class / The Tempest's Weapons (#79442)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tempest's Weapons"
  label: cq79442a
  goto "Thousand Needles" 46.0 51.6 radius=20 optional
  accept 79442
  note: Accept from Rau Cliffrunner in Thousand Needles (46.0, 51.6). Confirm the offer before accepting.

step "COMPLETE The Tempest's Weapons"
  label: cq79442c
  complete 79442
  note: Deliver the Eye of the Tempest to Bath'rah the Windwatcher in Alterac Mountains.  Quest item #212792.

step "TURN IN The Tempest's Weapons"
  label: cq79442t
  goto "Alterac Mountains" 80.5 66.9 radius=20 optional
  turnin 79442
  note: Bath'rah the Windwatcher in Alterac Mountains (80.5, 66.9). Check for a follow-up.
]=]},
[81924]={id=81924,class="druid",name="Wisdom of the Guardians",level=40,races=" nightelf tauren ",prev=0,live=false,group=false,others={},links={},zone="Feralas",npc="Tyrisius",source=[=[format 2
names
  quest 81924 "Wisdom of the Guardians"
guide spf-class-81924
title: Class / Wisdom of the Guardians (#81924)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Wisdom of the Guardians"
  label: cq81924a
  goto "Feralas" 57.2 69.0 radius=20 optional
  accept 81924
  note: Accept from Tyrisius in Feralas (57.2, 69.0). Confirm the offer before accepting.

step "COMPLETE Wisdom of the Guardians"
  label: cq81924c
  complete 81924
  note: Prove yourself to the guardian spirits of Feralas, Azshara, and the Hinterlands, then return to Tyrisius in Feralas. Guardian of Feralas x1. Guardian of the Hinterlands x1. Guardian of Azshara x1.

step "TURN IN Wisdom of the Guardians"
  label: cq81924t
  goto "Feralas" 57.2 68.9 radius=20 optional
  turnin 81924
  note: Tyrisius in Feralas (57.2, 68.9). Check for a follow-up.
]=]},
[90789]={id=90789,class="mage",name="Scalebeard",level=0,races="  ",prev=0,live=true,group=false,others={},links={},zone="",npc="Archmage Xylem",source=[=[format 2
names
  quest 90789 "Scalebeard"
guide spf-class-90789
title: Class / Scalebeard (#90789)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Scalebeard"
  label: cq90789a
  accept 90789
  note: Accept from Archmage Xylem. Confirm the offer before accepting.

step "COMPLETE Scalebeard"
  label: cq90789c
  collect 23250 count=1 for=90789
  complete 90789
  note: Retrieve the Prismatic Shell for Archmage Xylem. The Archmage resides in a tower atop the cliffs of Azshara.

step "TURN IN Scalebeard"
  label: cq90789t
  turnin 90789
  note: Archmage Xylem. Check for a follow-up.
]=]},
[90902]={id=90902,class="paladin",name="Rediscovering the Light",level=2,races=" undead ",prev=98601,live=false,group=false,others={},links={91208},zone="Tirisfal Glades",npc="Aramis Hammerhand",source=[=[format 2
names
  quest 90902 "Rediscovering the Light"
guide spf-class-90902
title: Class / Rediscovering the Light (#90902)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Rediscovering the Light"
  label: cq90902a
  goto "Tirisfal Glades" 31.0 66.2 radius=20 optional
  accept 90902
  note: Accept from Aramis Hammerhand in Tirisfal Glades (31.0, 66.2). Confirm the offer before accepting.

step "COMPLETE Rediscovering the Light"
  label: cq90902c
  goto "Tirisfal Glades" 32.1 61.7 radius=20 optional
  complete 90902
  note: Heal 5 Injured Deathguard with your Holy Light ability. Injured Deathguard healed x5.

step "TURN IN Rediscovering the Light"
  label: cq90902t
  goto "Tirisfal Glades" 31.0 66.2 radius=20 optional
  turnin 90902
  note: Aramis Hammerhand in Tirisfal Glades (31.0, 66.2). Check for a follow-up.
]=]},
[91208]={id=91208,class="paladin",name="Coming to Terms",level=4,races=" undead ",prev=90902,live=false,group=false,others={},links={91209},zone="Tirisfal Glades",npc="Aramis Hammerhand",source=[=[format 2
names
  quest 91208 "Coming to Terms"
guide spf-class-91208
title: Class / Coming to Terms (#91208)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Coming to Terms"
  label: cq91208a
  goto "Tirisfal Glades" 31.0 66.2 radius=20 optional
  accept 91208
  note: Accept from Aramis Hammerhand in Tirisfal Glades (31.0, 66.2). Confirm the offer before accepting.

step "COMPLETE Coming to Terms"
  label: cq91208c
  goto "Tirisfal Glades" 27.6 63.8 radius=20 optional
  complete 91208
  note: Find the Frightened Paladin in Deathknell. Offer aid to the Frightened Paladin x1.

step "TURN IN Coming to Terms"
  label: cq91208t
  goto "Tirisfal Glades" 31.0 66.2 radius=20 optional
  turnin 91208
  note: Aramis Hammerhand in Tirisfal Glades (31.0, 66.2). Check for a follow-up.
]=]},
[91209]={id=91209,class="paladin",name="Continue Your Training",level=4,races=" undead ",prev=91208,live=false,group=false,others={},links={},zone="Tirisfal Glades",npc="Aramis Hammerhand",source=[=[format 2
names
  quest 91209 "Continue Your Training"
guide spf-class-91209
title: Class / Continue Your Training (#91209)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Continue Your Training"
  label: cq91209a
  goto "Tirisfal Glades" 31.0 66.2 radius=20 optional
  accept 91209
  note: Accept from Aramis Hammerhand in Tirisfal Glades (31.0, 66.2). Confirm the offer before accepting.

step "COMPLETE Continue Your Training"
  label: cq91209c
  goto "Tirisfal Glades" 60.3 52.6 radius=20 optional
  complete 91209
  note: Follow the road east out of Deathknell to find the town of Brill. Report to Shari Stilwell to continue your training. Report to Shari Stilwell in Brill x1.

step "TURN IN Continue Your Training"
  label: cq91209t
  goto "Tirisfal Glades" 60.2 52.7 radius=20 optional
  turnin 91209
  note: Shari Stilwell in Tirisfal Glades (60.2, 52.7). Check for a follow-up.
]=]},
[91282]={id=91282,class="paladin",name="A Second Home",level=8,races=" undead ",prev=0,live=false,group=false,others={},links={91285},zone="Tirisfal Glades",npc="Shari Stilwell",source=[=[format 2
names
  quest 91282 "A Second Home"
guide spf-class-91282
title: Class / A Second Home (#91282)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Second Home"
  label: cq91282a
  goto "Tirisfal Glades" 60.3 52.6 radius=20 optional
  accept 91282
  note: Accept from Shari Stilwell in Tirisfal Glades (60.3, 52.6). Confirm the offer before accepting.

step "COMPLETE A Second Home"
  label: cq91282c
  complete 91282
  note: Find the fortress of Bandarion Keep and report to Breton Samuels there.

step "TURN IN A Second Home"
  label: cq91282t
  goto "Tirisfal Glades" 21.9 45.2 radius=20 optional
  turnin 91282
  note: Breton Samuels in Tirisfal Glades (21.9, 45.2). Check for a follow-up.
]=]},
[91285]={id=91285,class="paladin",name="Murlocs at the Gates",level=7,races=" undead ",prev=91282,live=false,group=false,others={},links={91294},zone="Tirisfal Glades",npc="Breton Samuels",source=[=[format 2
names
  quest 91285 "Murlocs at the Gates"
guide spf-class-91285
title: Class / Murlocs at the Gates (#91285)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Murlocs at the Gates"
  label: cq91285a
  goto "Tirisfal Glades" 21.9 45.3 radius=20 optional
  accept 91285
  note: Accept from Breton Samuels in Tirisfal Glades (21.9, 45.3). Confirm the offer before accepting.

step "COMPLETE Murlocs at the Gates"
  label: cq91285c
  goto "Tirisfal Glades" 17.0 59.1 radius=20 optional
  complete 91285
  note: Slay 8 Vile Fin Attackers and 8 Vile Fin Seers and report back to Breton Samuels when it is done.

step "TURN IN Murlocs at the Gates"
  label: cq91285t
  goto "Tirisfal Glades" 21.9 45.2 radius=20 optional
  turnin 91285
  note: Breton Samuels in Tirisfal Glades (21.9, 45.2). Check for a follow-up.
]=]},
[91294]={id=91294,class="paladin",name="Touring the Grounds",level=8,races=" undead ",prev=91285,live=false,group=false,others={},links={91316,91317},zone="Tirisfal Glades",npc="Breton Samuels",source=[=[format 2
names
  quest 91294 "Touring the Grounds"
guide spf-class-91294
title: Class / Touring the Grounds (#91294)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Touring the Grounds"
  label: cq91294a
  goto "Tirisfal Glades" 21.8 45.2 radius=20 optional
  accept 91294
  note: Accept from Breton Samuels in Tirisfal Glades (21.8, 45.2). Confirm the offer before accepting.

step "COMPLETE Touring the Grounds"
  label: cq91294c
  complete 91294
  note: Speak to the residents of Bandarion Keep. Speak with Hilda the Breaker x1. Speak with Jorin Croge x1. Speak with Ander Solliden x1. Speak with Danitha Morr x1.

step "TURN IN Touring the Grounds"
  label: cq91294t
  goto "Tirisfal Glades" 22.1 44.7 radius=20 optional
  turnin 91294
  note: Danitha Morr in Tirisfal Glades (22.1, 44.7). Check for a follow-up.
]=]},
[91316]={id=91316,class="paladin",name="Making Repairs",level=8,races=" undead ",prev=91294,live=false,group=false,others={},links={},zone="Tirisfal Glades",npc="Jorin Croge",source=[=[format 2
names
  quest 91316 "Making Repairs"
guide spf-class-91316
title: Class / Making Repairs (#91316)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Making Repairs"
  label: cq91316a
  goto "Tirisfal Glades" 22.6 44.8 radius=20 optional
  accept 91316
  note: Accept from Jorin Croge in Tirisfal Glades (22.6, 44.8). Confirm the offer before accepting.

step "COMPLETE Making Repairs"
  label: cq91316c
  goto "Tirisfal Glades" 9.9 66.3 radius=20 optional
  collect 246213 count=12 for=91316
  complete 91316
  note: Collect 12 pieces of Sturdy Lumber from Shadowvale in Tirisfal Glades.

step "TURN IN Making Repairs"
  label: cq91316t
  goto "Tirisfal Glades" 22.7 44.7 radius=20 optional
  turnin 91316
  note: Jorin Croge in Tirisfal Glades (22.7, 44.7). Check for a follow-up.
]=]},
[91317]={id=91317,class="paladin",name="The Tarnished",level=9,races=" undead ",prev=91294,live=false,group=false,others={},links={95803},zone="Tirisfal Glades",npc="Danitha Morr",source=[=[format 2
names
  quest 91317 "The Tarnished"
guide spf-class-91317
title: Class / The Tarnished (#91317)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Tarnished"
  label: cq91317a
  goto "Tirisfal Glades" 22.1 44.7 radius=20 optional
  accept 91317
  note: Accept from Danitha Morr in Tirisfal Glades (22.1, 44.7). Confirm the offer before accepting.

step "COMPLETE The Tarnished"
  label: cq91317c
  goto "Tirisfal Glades" 13.5 64.7 radius=20 optional
  collect 270435 count=1 for=91317
  complete 91317
  note: Slay 8 Tarnished Drudges, 6 Tarnished Zealots, and collect the head of Commander Rudolph Gelhardt in Tirisfal Glades.

step "TURN IN The Tarnished"
  label: cq91317t
  goto "Tirisfal Glades" 22.1 44.7 radius=20 optional
  turnin 91317
  note: Danitha Morr in Tirisfal Glades (22.1, 44.7). Check for a follow-up.
]=]},
[91858]={id=91858,class="paladin",name="Diplomatic Incident",level=18,races=" undead ",prev=0,live=false,group=false,others={},links={91859},zone="Tirisfal Glades",npc="Danitha Morr",source=[=[format 2
names
  quest 91858 "Diplomatic Incident"
guide spf-class-91858
title: Class / Diplomatic Incident (#91858)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Diplomatic Incident"
  label: cq91858a
  goto "Tirisfal Glades" 22.1 44.7 radius=20 optional
  accept 91858
  note: Accept from Danitha Morr in Tirisfal Glades (22.1, 44.7). Confirm the offer before accepting.

step "COMPLETE Diplomatic Incident"
  label: cq91858c
  complete 91858
  note: Travel to The Sepulcher in Silverpine Forest and speak with Trevan Rol about the missing Earthen Ring travelers.

step "TURN IN Diplomatic Incident"
  label: cq91858t
  goto "Silverpine Forest" 43.4 41.1 radius=20 optional
  turnin 91858
  note: Trevan Rol in Silverpine Forest (43.4, 41.1). Check for a follow-up.
]=]},
[91859]={id=91859,class="paladin",name="A Curious Pair",level=18,races=" undead ",prev=91858,live=false,group=false,others={},links={91860},zone="Silverpine Forest",npc="Trevan Rol",source=[=[format 2
names
  quest 91859 "A Curious Pair"
guide spf-class-91859
title: Class / A Curious Pair (#91859)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Curious Pair"
  label: cq91859a
  goto "Silverpine Forest" 43.4 41.0 radius=20 optional
  accept 91859
  note: Accept from Trevan Rol in Silverpine Forest (43.4, 41.0). Confirm the offer before accepting.

step "COMPLETE A Curious Pair"
  label: cq91859c
  complete 91859
  note: Speak with Deathguard Baldren about the mysterious Earthen Ring travelers who recently passed through The Sepulcher.

step "TURN IN A Curious Pair"
  label: cq91859t
  goto "Silverpine Forest" 45.8 41.9 radius=20 optional
  turnin 91859
  note: Deathguard Baldren in Silverpine Forest (45.8, 41.9). Check for a follow-up.
]=]},
[91860]={id=91860,class="paladin",name="A Grim Fate",level=18,races=" undead ",prev=91859,live=false,group=false,others={},links={91861},zone="Silverpine Forest",npc="Deathguard Baldren",source=[=[format 2
names
  quest 91860 "A Grim Fate"
guide spf-class-91860
title: Class / A Grim Fate (#91860)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Grim Fate"
  label: cq91860a
  goto "Silverpine Forest" 45.6 41.8 radius=20 optional
  accept 91860
  note: Accept from Deathguard Baldren in Silverpine Forest (45.6, 41.8). Confirm the offer before accepting.

step "COMPLETE A Grim Fate"
  label: cq91860c
  complete 91860
  note: Investigate Fenris Isle to the east and learn the fate of the Earthen Ring traveling party.

step "TURN IN A Grim Fate"
  label: cq91860t
  goto "Silverpine Forest" 65.0 34.1 radius=20 optional
  turnin 91860
  note: Charred Remains in Silverpine Forest (65.0, 34.1). Check for a follow-up.
]=]},
[91861]={id=91861,class="paladin",name="Into Fenris Keep",level=18,races="  ",prev=91860,live=true,group=false,others={},links={91862},zone="Silverpine Forest",npc="Charred Remains",source=[=[format 2
names
  quest 91861 "Into Fenris Keep"
guide spf-class-91861
title: Class / Into Fenris Keep (#91861)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Into Fenris Keep"
  label: cq91861a
  goto "Silverpine Forest" 65.0 34.2 radius=20 optional
  accept 91861
  note: Accept from Charred Remains in Silverpine Forest (65.0, 34.2). Confirm the offer before accepting.

step "COMPLETE Into Fenris Keep"
  label: cq91861c
  complete 91861
  note: Investigate Fenris Keep to the north and attempt to locate the missing member of the Earthen Ring party.

step "TURN IN Into Fenris Keep"
  label: cq91861t
  goto "Silverpine Forest" 65.7 27.4 radius=20 optional
  turnin 91861
  note: Lumina Windsinger in Silverpine Forest (65.7, 27.4). Check for a follow-up.
]=]},
[91862]={id=91862,class="paladin",name="Lumina Windsinger",level=18,races=" undead ",prev=91861,live=false,group=false,others={},links={96204},zone="Silverpine Forest",npc="Lumina Windsinger",source=[=[format 2
names
  quest 91862 "Lumina Windsinger"
guide spf-class-91862
title: Class / Lumina Windsinger (#91862)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Lumina Windsinger"
  label: cq91862a
  goto "Silverpine Forest" 64.0 34.0 radius=20 optional
  accept 91862
  note: Accept from Lumina Windsinger in Silverpine Forest (64.0, 34.0). Confirm the offer before accepting.

step "COMPLETE Lumina Windsinger"
  label: cq91862c
  goto "Silverpine Forest" 65.7 27.4 radius=20 optional
  collect 267412 count=1 for=91862
  complete 91862
  note: Retrieve the Fenris Isle Key from the Rot Hide Gnolls and use it to free Lumina Windsinger.

step "TURN IN Lumina Windsinger"
  label: cq91862t
  goto "Silverpine Forest" 65.6 23.3 radius=20 optional
  turnin 91862
  note: Lumina Windsinger in Silverpine Forest (65.6, 23.3). Check for a follow-up.
]=]},
[92466]={id=92466,class="shaman",name="Call of Earth",level=3,races=" skyborneH ",prev=0,live=false,group=false,others={},links={92467},zone="Zephras Isle",npc="Windshaper Boro",source=[=[format 2
names
  quest 92466 "Call of Earth"
guide spf-class-92466
title: Class / Call of Earth (#92466)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Earth"
  label: cq92466a
  goto "Zephras Isle" 42.8 23.6 radius=20 optional
  accept 92466
  note: Accept from Windshaper Boro in Zephras Isle (42.8, 23.6). Confirm the offer before accepting.

step "COMPLETE Call of Earth"
  label: cq92466c
  goto "Zephras Isle" 48.3 20.4 radius=20 optional
  collect 251924 count=1 for=92466
  complete 92466
  note: Bring a Signet of Akir to Windshaper Boro.

step "TURN IN Call of Earth"
  label: cq92466t
  goto "Zephras Isle" 42.8 23.6 radius=20 optional
  turnin 92466
  note: Windshaper Boro in Zephras Isle (42.8, 23.6). Check for a follow-up.
]=]},
[92467]={id=92467,class="shaman",name="Call of Earth",level=3,races=" skyborneH ",prev=92466,live=false,group=false,others={},links={92468},zone="Zephras Isle",npc="Windshaper Boro",source=[=[format 2
names
  quest 92467 "Call of Earth"
guide spf-class-92467
title: Class / Call of Earth (#92467)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Earth"
  label: cq92467a
  goto "Zephras Isle" 42.8 23.6 radius=20 optional
  accept 92467
  note: Accept from Windshaper Boro in Zephras Isle (42.8, 23.6). Confirm the offer before accepting.

step "COMPLETE Call of Earth"
  label: cq92467c
  complete 92467
  note: Find the Rise of Spirits and drink the Earth Sapta.  Quest item #6635.

step "TURN IN Call of Earth"
  label: cq92467t
  goto "Zephras Isle" 49.7 23.8 radius=20 optional
  turnin 92467
  note: Minor Manifestation of Earth in Zephras Isle (49.7, 23.8). Check for a follow-up.
]=]},
[92468]={id=92468,class="shaman",name="Call of Earth",level=3,races=" skyborneH ",prev=92467,live=false,group=false,others={},links={},zone="Zephras Isle",npc="Minor Manifestation of Earth",source=[=[format 2
names
  quest 92468 "Call of Earth"
guide spf-class-92468
title: Class / Call of Earth (#92468)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Earth"
  label: cq92468a
  goto "Zephras Isle" 49.6 24.0 radius=20 optional
  accept 92468
  note: Accept from Minor Manifestation of Earth in Zephras Isle (49.6, 24.0). Confirm the offer before accepting.

step "COMPLETE Call of Earth"
  label: cq92468c
  complete 92468
  note: Bring the Rough Quartz to Windshaper Boros in Thendal Grove.  Quest item #6656.

step "TURN IN Call of Earth"
  label: cq92468t
  goto "Zephras Isle" 42.8 23.6 radius=20 optional
  turnin 92468
  note: Windshaper Boro in Zephras Isle (42.8, 23.6). Check for a follow-up.
]=]},
[92479]={id=92479,class="hunter",name="A Scribbled Letter",level=1,races=" human ",prev=7,live=false,group=false,others={},links={},zone="Elwynn Forest",npc="Marshal McBride",source=[=[format 2
names
  quest 92479 "A Scribbled Letter"
guide spf-class-92479
title: Class / A Scribbled Letter (#92479)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Scribbled Letter"
  label: cq92479a
  goto "Elwynn Forest" 48.9 41.6 radius=20 optional
  accept 92479
  note: Accept from Marshal McBride in Elwynn Forest (48.9, 41.6). Confirm the offer before accepting.

step "COMPLETE A Scribbled Letter"
  label: cq92479c
  complete 92479
  note: Read the Scribbled Letter and speak to Tordrin Stemblade in Northshire Abbey.  Quest item #251941.

step "TURN IN A Scribbled Letter"
  label: cq92479t
  goto "Elwynn Forest" 51.2 40.8 radius=20 optional
  turnin 92479
  note: Tordrin Sternblade in Elwynn Forest (51.2, 40.8). Check for a follow-up.
]=]},
[92481]={id=92481,class="mage",name="A Student of the Arcane",level=2,races=" skyborneA ",prev=92461,live=false,group=false,others={},links={},zone="Zephras Isle",npc="Rorian the Dayseeker",source=[=[format 2
names
  quest 92481 "A Student of the Arcane"
guide spf-class-92481
title: Class / A Student of the Arcane (#92481)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Student of the Arcane"
  label: cq92481a
  goto "Zephras Isle" 42.1 23.5 radius=20 optional
  accept 92481
  note: Accept from Rorian the Dayseeker in Zephras Isle (42.1, 23.5). Confirm the offer before accepting.

step "COMPLETE A Student of the Arcane"
  label: cq92481c
  complete 92481
  note: Examine the Glowing Recall Crystal, then speak with Dorii Brightwhisper in Thendal Grove.  Quest item #282416.

step "TURN IN A Student of the Arcane"
  label: cq92481t
  goto "Zephras Isle" 41.6 23.7 radius=20 optional
  turnin 92481
  note: Dorii Brightwhisper in Zephras Isle (41.6, 23.7). Check for a follow-up.
]=]},
[92482]={id=92482,class="hunter",name="The Way of the Hunter",level=2,races=" skyborneA skyborneH ",prev=92461,live=false,group=false,others={},links={},zone="Zephras Isle",npc="Rorian the Dayseeker",source=[=[format 2
names
  quest 92482 "The Way of the Hunter"
guide spf-class-92482
title: Class / The Way of the Hunter (#92482)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Way of the Hunter"
  label: cq92482a
  goto "Zephras Isle" 42.1 23.5 radius=20 optional
  accept 92482
  note: Accept from Rorian the Dayseeker in Zephras Isle (42.1, 23.5). Confirm the offer before accepting.

step "COMPLETE The Way of the Hunter"
  label: cq92482c
  complete 92482
  note: Read the Scribbled Note and then speak with Tai'ree Farsight in Thendal Grove.  Quest item #282421.

step "TURN IN The Way of the Hunter"
  label: cq92482t
  goto "Zephras Isle" 42.5 23.8 radius=20 optional
  turnin 92482
  note: Tai'ree Farsight in Zephras Isle (42.5, 23.8). Check for a follow-up.
]=]},
[92483]={id=92483,class="rogue",name="At Home in the Shadows",level=2,races=" skyborneA skyborneH ",prev=92461,live=false,group=false,others={},links={},zone="Zephras Isle",npc="Rorian the Dayseeker",source=[=[format 2
names
  quest 92483 "At Home in the Shadows"
guide spf-class-92483
title: Class / At Home in the Shadows (#92483)
group: Optional class quests
games: forever
version: 1

step "ACCEPT At Home in the Shadows"
  label: cq92483a
  goto "Zephras Isle" 42.1 23.5 radius=20 optional
  accept 92483
  note: Accept from Rorian the Dayseeker in Zephras Isle (42.1, 23.5). Confirm the offer before accepting.

step "COMPLETE At Home in the Shadows"
  label: cq92483c
  complete 92483
  note: Read the Simple Note then speak with Akeri Duskblade within the watchtower in Thendal Grove.  Quest item #282422.

step "TURN IN At Home in the Shadows"
  label: cq92483t
  goto "Zephras Isle" 43.7 24.4 radius=20 optional
  turnin 92483
  note: Akeri Duskblade in Zephras Isle (43.7, 24.4). Check for a follow-up.
]=]},
[92484]={id=92484,class="shaman",name="Embracing the Elements",level=0,races=" skyborneH ",prev=92461,live=true,group=false,others={},links={},zone="Zephras Isle",npc="Rorian the Dayseeker",source=[=[format 2
names
  quest 92484 "Embracing the Elements"
guide spf-class-92484
title: Class / Embracing the Elements (#92484)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Embracing the Elements"
  label: cq92484a
  goto "Zephras Isle" 42.1 23.5 radius=20 optional
  accept 92484
  note: Accept from Rorian the Dayseeker in Zephras Isle (42.1, 23.5). Confirm the offer before accepting.

step "COMPLETE Embracing the Elements"
  label: cq92484c
  complete 92484
  note: Examine the Humming Recall Crystal then speak with Windshaper Boro in Thendal Grove.  Quest item #282418.

step "TURN IN Embracing the Elements"
  label: cq92484t
  goto "Zephras Isle" 42.8 23.6 radius=20 optional
  turnin 92484
  note: Windshaper Boro in Zephras Isle (42.8, 23.6). Check for a follow-up.
]=]},
[92485]={id=92485,class="druid",name="A Student of Nature",level=0,races=" skyborneA skyborneH ",prev=92461,live=true,group=false,others={},links={},zone="Zephras Isle",npc="Rorian the Dayseeker",source=[=[format 2
names
  quest 92485 "A Student of Nature"
guide spf-class-92485
title: Class / A Student of Nature (#92485)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Student of Nature"
  label: cq92485a
  goto "Zephras Isle" 42.1 23.5 radius=20 optional
  accept 92485
  note: Accept from Rorian the Dayseeker in Zephras Isle (42.1, 23.5). Confirm the offer before accepting.

step "COMPLETE A Student of Nature"
  label: cq92485c
  complete 92485
  note: Read the Folded Parchment then speak with Xyton Silverwind in Thendal Grove.  Quest item #282420.

step "TURN IN A Student of Nature"
  label: cq92485t
  goto "Zephras Isle" 41.7 23.3 radius=20 optional
  turnin 92485
  note: Xyton Silverwind in Zephras Isle (41.7, 23.3). Check for a follow-up.
]=]},
[92532]={id=92532,class="warrior",name="The Warrior's Path",level=2,races=" skyborneA skyborneH ",prev=92461,live=false,group=false,others={},links={},zone="Zephras Isle",npc="Rorian the Dayseeker",source=[=[format 2
names
  quest 92532 "The Warrior's Path"
guide spf-class-92532
title: Class / The Warrior's Path (#92532)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Warrior's Path"
  label: cq92532a
  goto "Zephras Isle" 42.1 23.5 radius=20 optional
  accept 92532
  note: Accept from Rorian the Dayseeker in Zephras Isle (42.1, 23.5). Confirm the offer before accepting.

step "COMPLETE The Warrior's Path"
  label: cq92532c
  complete 92532
  note: Read the Crumpled Note you've been given, then seek out Blademaster Ren inside the Thendal Village watchtower.  Quest item #282419.

step "TURN IN The Warrior's Path"
  label: cq92532t
  goto "Zephras Isle" 43.7 24.1 radius=20 optional
  turnin 92532
  note: Blademaster Ren in Zephras Isle (43.7, 24.1). Check for a follow-up.
]=]},
[93791]={id=93791,class="mage",name="Speak with Belann",level=10,races=" skyborneA ",prev=0,live=false,group=false,others={},links={93797},zone="Zephras Isle",npc="Anathamaas Aetherwind",source=[=[format 2
names
  quest 93791 "Speak with Belann"
guide spf-class-93791
title: Class / Speak with Belann (#93791)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Speak with Belann"
  label: cq93791a
  goto "Zephras Isle" 65.8 80.4 radius=20 optional
  accept 93791
  note: Accept from Anathamaas Aetherwind in Zephras Isle (65.8, 80.4). Confirm the offer before accepting.

step "COMPLETE Speak with Belann"
  label: cq93791c
  complete 93791
  note: Speak with Belann Windwood in Valanaar.

step "TURN IN Speak with Belann"
  label: cq93791t
  goto "Zephras Isle" 62.9 77.4 radius=20 optional
  turnin 93791
  note: Belann Windwood in Zephras Isle (62.9, 77.4). Check for a follow-up.
]=]},
[93797]={id=93797,class="mage",name="Boughs in the Wind",level=10,races=" skyborneA ",prev=93791,live=false,group=false,others={},links={},zone="Zephras Isle",npc="Belann Windwood",source=[=[format 2
names
  quest 93797 "Boughs in the Wind"
guide spf-class-93797
title: Class / Boughs in the Wind (#93797)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Boughs in the Wind"
  label: cq93797a
  goto "Zephras Isle" 62.8 77.4 radius=20 optional
  accept 93797
  note: Accept from Belann Windwood in Zephras Isle (62.8, 77.4). Confirm the offer before accepting.

step "COMPLETE Boughs in the Wind"
  label: cq93797c
  goto "Zephras Isle" 48.4 68.1 radius=20 optional
  collect 262668 count=1 for=93797
  complete 93797
  note: Bring a Wind-Infused Bough to Belann Windwood in Valanaar.

step "TURN IN Boughs in the Wind"
  label: cq93797t
  goto "Zephras Isle" 62.9 77.4 radius=20 optional
  turnin 93797
  note: Belann Windwood in Zephras Isle (62.9, 77.4). Check for a follow-up.
]=]},
[94003]={id=94003,class="warrior",name="The Skybreaker Bulwark",level=10,races=" skyborneA skyborneH ",prev=0,live=false,group=false,others={},links={},zone="Zephras Isle",npc="Seena Skybreaker",source=[=[format 2
names
  quest 94003 "The Skybreaker Bulwark"
guide spf-class-94003
title: Class / The Skybreaker Bulwark (#94003)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Skybreaker Bulwark"
  label: cq94003a
  goto "Zephras Isle" 59.8 72.8 radius=20 optional
  accept 94003
  note: Accept from Seena Skybreaker in Zephras Isle (59.8, 72.8). Confirm the offer before accepting.

step "COMPLETE The Skybreaker Bulwark"
  label: cq94003c
  goto "Zephras Isle" 56.5 50.4 radius=20 optional
  collect 263993 count=1 for=94003
  complete 94003
  note: Reclaim the Skybreaker Bulwark from Zaal Stormshield at the Shrine of Akir.

step "TURN IN The Skybreaker Bulwark"
  label: cq94003t
  goto "Zephras Isle" 59.9 72.9 radius=20 optional
  turnin 94003
  note: Seena Skybreaker in Zephras Isle (59.9, 72.9). Check for a follow-up.
]=]},
[94006]={id=94006,class="druid",name="The Great Ursera Spirit",level=0,races="  ",prev=0,live=true,group=false,others={},links={94638},zone="Zephras Isle",npc="Lotheluum Starbreeze",source=[=[format 2
names
  quest 94006 "The Great Ursera Spirit"
guide spf-class-94006
title: Class / The Great Ursera Spirit (#94006)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Great Ursera Spirit"
  label: cq94006a
  goto "Zephras Isle" 64.0 75.1 radius=20 optional
  accept 94006
  note: Accept from Lotheluum Starbreeze in Zephras Isle (64.0, 75.1). Confirm the offer before accepting.

step "COMPLETE The Great Ursera Spirit"
  label: cq94006c
  complete 94006
  note: Speak with Urs'endris near the falls northeast of Valanaar.

step "TURN IN The Great Ursera Spirit"
  label: cq94006t
  goto "Zephras Isle" 69.8 61.5 radius=20 optional
  turnin 94006
  note: Urs'endris in Zephras Isle (69.8, 61.5). Check for a follow-up.
]=]},
[94007]={id=94007,class="hunter",name="Taming the Beast",level=10,races=" skyborneA skyborneH ",prev=0,live=false,group=false,others={},links={94978},zone="Zephras Isle",npc="Elayaa Easewind",source=[=[format 2
names
  quest 94007 "Taming the Beast"
guide spf-class-94007
title: Class / Taming the Beast (#94007)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq94007a
  goto "Zephras Isle" 45.2 44.2 radius=20 optional
  accept 94007
  note: Accept from Elayaa Easewind in Zephras Isle (45.2, 44.2). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq94007c
  complete 94007
  note: Report to Quel'ana Quickgale in Valanaar.

step "TURN IN Taming the Beast"
  label: cq94007t
  goto "Zephras Isle" 59.6 72.6 radius=20 optional
  turnin 94007
  note: Quel'ana Quickgale in Zephras Isle (59.6, 72.6). Check for a follow-up.
]=]},
[94013]={id=94013,class="hunter",name="Taming the Beast",level=10,races=" skyborneA skyborneH ",prev=94979,live=false,group=false,others={6063},links={94050},zone="Zephras Isle",npc="Quel'ana Quickgale",source=[=[format 2
names
  quest 94013 "Taming the Beast"
guide spf-class-94013
title: Class / Taming the Beast (#94013)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq94013a
  goto "Zephras Isle" 59.6 72.6 radius=20 optional
  accept 94013
  note: Accept from Quel'ana Quickgale in Zephras Isle (59.6, 72.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq94013c
  goto "Zephras Isle" 54.4 74.3 radius=20 optional
  complete 94013
  note: Use the Taming Rod to tame a Vuldren Alpha in the Gustberry Lowlands. Practice your skills, then return the Taming Rod to Quel'ana Quickgale in Valanaar.  Quest item #264163.

step "TURN IN Taming the Beast"
  label: cq94013t
  goto "Zephras Isle" 59.6 72.6 radius=20 optional
  turnin 94013
  note: Quel'ana Quickgale in Zephras Isle (59.6, 72.6). Check for a follow-up.
]=]},
[94050]={id=94050,class="hunter",name="Training the Beast",level=10,races=" skyborneA skyborneH ",prev=94013,live=false,group=false,others={},links={},zone="Zephras Isle",npc="Quel'ana Quickgale",source=[=[format 2
names
  quest 94050 "Training the Beast"
guide spf-class-94050
title: Class / Training the Beast (#94050)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Training the Beast"
  label: cq94050a
  goto "Zephras Isle" 59.6 72.6 radius=20 optional
  accept 94050
  note: Accept from Quel'ana Quickgale in Zephras Isle (59.6, 72.6). Confirm the offer before accepting.

step "COMPLETE Training the Beast"
  label: cq94050c
  complete 94050
  note: Speak to Quel'dora Quickgale in Valanaar.

step "TURN IN Training the Beast"
  label: cq94050t
  goto "Zephras Isle" 59.7 72.8 radius=20 optional
  turnin 94050
  note: Quel'dora Quickgale in Zephras Isle (59.7, 72.8). Check for a follow-up.
]=]},
[94373]={id=94373,class="shaman",name="Call of Earth",level=4,races=" dwarf ",prev=98581,live=false,group=false,others={},links={94374},zone="Dun Morogh",npc="Teo Hammerstorm",source=[=[format 2
names
  quest 94373 "Call of Earth"
guide spf-class-94373
title: Class / Call of Earth (#94373)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Earth"
  label: cq94373a
  goto "Dun Morogh" 28.8 66.2 radius=20 optional
  accept 94373
  note: Accept from Teo Hammerstorm in Dun Morogh (28.8, 66.2). Confirm the offer before accepting.

step "COMPLETE Call of Earth"
  label: cq94373c
  goto "Dun Morogh" 25.9 79.7 radius=20 optional
  collect 264356 count=2 for=94373
  complete 94373
  note: Bring 2 Frostmane Bear Pendants to Teo Hammerstorm in Anvilmar.

step "TURN IN Call of Earth"
  label: cq94373t
  goto "Dun Morogh" 28.8 66.2 radius=20 optional
  turnin 94373
  note: Teo Hammerstorm in Dun Morogh (28.8, 66.2). Check for a follow-up.
]=]},
[94374]={id=94374,class="shaman",name="Call of Earth",level=4,races=" dwarf ",prev=94373,live=false,group=false,others={},links={94375},zone="Dun Morogh",npc="Teo Hammerstorm",source=[=[format 2
names
  quest 94374 "Call of Earth"
guide spf-class-94374
title: Class / Call of Earth (#94374)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Earth"
  label: cq94374a
  goto "Dun Morogh" 28.8 66.2 radius=20 optional
  accept 94374
  note: Accept from Teo Hammerstorm in Dun Morogh (28.8, 66.2). Confirm the offer before accepting.

step "COMPLETE Call of Earth"
  label: cq94374c
  complete 94374
  note: Find the Spirit Stone and drink the Earth Sapta.  Quest item #6635.

step "TURN IN Call of Earth"
  label: cq94374t
  goto "Dun Morogh" 24.8 61.9 radius=20 optional
  turnin 94374
  note: Minor Manifestation of Earth in Dun Morogh (24.8, 61.9). Check for a follow-up.
]=]},
[94375]={id=94375,class="shaman",name="Call of Earth",level=4,races=" dwarf ",prev=94374,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Minor Manifestation of Earth",source=[=[format 2
names
  quest 94375 "Call of Earth"
guide spf-class-94375
title: Class / Call of Earth (#94375)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Earth"
  label: cq94375a
  goto "Dun Morogh" 24.9 61.9 radius=20 optional
  accept 94375
  note: Accept from Minor Manifestation of Earth in Dun Morogh (24.9, 61.9). Confirm the offer before accepting.

step "COMPLETE Call of Earth"
  label: cq94375c
  complete 94375
  note: Bring the Rough Quartz to Teo Hammerstorm in Anvilmar.  Quest item #6656.

step "TURN IN Call of Earth"
  label: cq94375t
  goto "Dun Morogh" 28.8 66.2 radius=20 optional
  turnin 94375
  note: Teo Hammerstorm in Dun Morogh (28.8, 66.2). Check for a follow-up.
]=]},
[94427]={id=94427,class="paladin",name="A Lesson in Divinity",level=12,races=" undead ",prev=0,live=false,group=false,others={},links={94434},zone="Tirisfal Glades",npc="Danitha Morr",source=[=[format 2
names
  quest 94427 "A Lesson in Divinity"
guide spf-class-94427
title: Class / A Lesson in Divinity (#94427)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Lesson in Divinity"
  label: cq94427a
  goto "Tirisfal Glades" 22.1 44.7 radius=20 optional
  accept 94427
  note: Accept from Danitha Morr in Tirisfal Glades (22.1, 44.7). Confirm the offer before accepting.

step "COMPLETE A Lesson in Divinity"
  label: cq94427c
  complete 94427
  note: Speak to Tanis Alderwood in the Undercity.

step "TURN IN A Lesson in Divinity"
  label: cq94427t
  goto "Undercity" 65.5 37.5 radius=20 optional
  turnin 94427
  note: Tanis Alderwood in Undercity (65.5, 37.5). Check for a follow-up.
]=]},
[94434]={id=94434,class="paladin",name="A Lesson in Divinity",level=12,races=" undead ",prev=94427,live=false,group=false,others={},links={94435},zone="Undercity",npc="Tanis Alderwood",source=[=[format 2
names
  quest 94434 "A Lesson in Divinity"
guide spf-class-94434
title: Class / A Lesson in Divinity (#94434)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Lesson in Divinity"
  label: cq94434a
  goto "Undercity" 65.6 37.8 radius=20 optional
  accept 94434
  note: Accept from Tanis Alderwood in Undercity (65.6, 37.8). Confirm the offer before accepting.

step "COMPLETE A Lesson in Divinity"
  label: cq94434c
  collect 2589 count=10 for=94434
  complete 94434
  note: Bring 10 Linen Cloth to Tanis Alderwood in the Undercity.

step "TURN IN A Lesson in Divinity"
  label: cq94434t
  goto "Undercity" 65.5 37.5 radius=20 optional
  turnin 94434
  note: Tanis Alderwood in Undercity (65.5, 37.5). Check for a follow-up.
]=]},
[94435]={id=94435,class="paladin",name="A Lesson in Divinity",level=12,races=" undead ",prev=94434,live=false,group=false,others={},links={94436},zone="Undercity",npc="Tanis Alderwood",source=[=[format 2
names
  quest 94435 "A Lesson in Divinity"
guide spf-class-94435
title: Class / A Lesson in Divinity (#94435)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Lesson in Divinity"
  label: cq94435a
  goto "Undercity" 65.6 37.8 radius=20 optional
  accept 94435
  note: Accept from Tanis Alderwood in Undercity (65.6, 37.8). Confirm the offer before accepting.

step "COMPLETE A Lesson in Divinity"
  label: cq94435c
  complete 94435
  note: Return to Danitha Morr at Bandarion Keep.

step "TURN IN A Lesson in Divinity"
  label: cq94435t
  goto "Tirisfal Glades" 22.1 44.7 radius=20 optional
  turnin 94435
  note: Danitha Morr in Tirisfal Glades (22.1, 44.7). Check for a follow-up.
]=]},
[94436]={id=94436,class="paladin",name="A Lesson in Divinity",level=12,races=" undead ",prev=94435,live=false,group=false,others={},links={94438},zone="Tirisfal Glades",npc="Danitha Morr",source=[=[format 2
names
  quest 94436 "A Lesson in Divinity"
guide spf-class-94436
title: Class / A Lesson in Divinity (#94436)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Lesson in Divinity"
  label: cq94436a
  goto "Tirisfal Glades" 22.1 44.7 radius=20 optional
  accept 94436
  note: Accept from Danitha Morr in Tirisfal Glades (22.1, 44.7). Confirm the offer before accepting.

step "COMPLETE A Lesson in Divinity"
  label: cq94436c
  complete 94436
  note: Speak with Deathguard Billmuth at Bandarion Keep. Should you misplace your Symbol of Life, return to Danitha Morr for a replacement.

step "TURN IN A Lesson in Divinity"
  label: cq94436t
  goto "Tirisfal Glades" 21.9 44.5 radius=20 optional
  turnin 94436
  note: Deathguard Billmuth in Tirisfal Glades (21.9, 44.5). Check for a follow-up.
]=]},
[94438]={id=94438,class="paladin",name="A Lesson in Divinity",level=12,races=" undead ",prev=94436,live=false,group=false,others={},links={94440},zone="Tirisfal Glades",npc="Deathguard Billmuth",source=[=[format 2
names
  quest 94438 "A Lesson in Divinity"
guide spf-class-94438
title: Class / A Lesson in Divinity (#94438)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Lesson in Divinity"
  label: cq94438a
  goto "Tirisfal Glades" 22.0 44.6 radius=20 optional
  accept 94438
  note: Accept from Deathguard Billmuth in Tirisfal Glades (22.0, 44.6). Confirm the offer before accepting.

step "COMPLETE A Lesson in Divinity"
  label: cq94438c
  goto "Tirisfal Glades" 86.6 47.6 radius=20 optional
  complete 94438
  note: Take the Symbol of Life and use it to resurrect Deathguard Falgan at Venomweb Vale. Should you misplace your Symbol of Life, return to Danitha Morr for a replacement.

step "TURN IN A Lesson in Divinity"
  label: cq94438t
  goto "Tirisfal Glades" 86.7 47.7 radius=20 optional
  turnin 94438
  note: Deathguard Falgan in Tirisfal Glades (86.7, 47.7). Check for a follow-up.
]=]},
[94440]={id=94440,class="paladin",name="A Lesson in Divinity",level=12,races=" undead ",prev=94438,live=false,group=false,others={},links={94441},zone="Tirisfal Glades",npc="Deathguard Falgan",source=[=[format 2
names
  quest 94440 "A Lesson in Divinity"
guide spf-class-94440
title: Class / A Lesson in Divinity (#94440)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Lesson in Divinity"
  label: cq94440a
  goto "Tirisfal Glades" 86.6 47.6 radius=20 optional
  accept 94440
  note: Accept from Deathguard Falgan in Tirisfal Glades (86.6, 47.6). Confirm the offer before accepting.

step "COMPLETE A Lesson in Divinity"
  label: cq94440c
  goto "Tirisfal Glades" 81.0 56.6 radius=20 optional
  collect 264693 count=1 for=94440
  complete 94440
  note: Retrieve the Scarlet Crusade Attack Plans from the Scarlet Crusaders at Venomweb Vale, and return to Deathguard Billmuth at Bandarion Keep.

step "TURN IN A Lesson in Divinity"
  label: cq94440t
  goto "Tirisfal Glades" 21.9 44.5 radius=20 optional
  turnin 94440
  note: Deathguard Billmuth in Tirisfal Glades (21.9, 44.5). Check for a follow-up.
]=]},
[94441]={id=94441,class="paladin",name="A Lesson in Divinity",level=12,races=" undead ",prev=94440,live=false,group=false,others={},links={},zone="Tirisfal Glades",npc="Deathguard Billmuth",source=[=[format 2
names
  quest 94441 "A Lesson in Divinity"
guide spf-class-94441
title: Class / A Lesson in Divinity (#94441)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Lesson in Divinity"
  label: cq94441a
  goto "Tirisfal Glades" 21.9 44.5 radius=20 optional
  accept 94441
  note: Accept from Deathguard Billmuth in Tirisfal Glades (21.9, 44.5). Confirm the offer before accepting.

step "COMPLETE A Lesson in Divinity"
  label: cq94441c
  complete 94441
  note: Speak with Danitha Morr in the keep at Bandarion Keep.

step "TURN IN A Lesson in Divinity"
  label: cq94441t
  goto "Tirisfal Glades" 22.1 44.7 radius=20 optional
  turnin 94441
  note: Danitha Morr in Tirisfal Glades (22.1, 44.7). Check for a follow-up.
]=]},
[94449]={id=94449,class="shaman",name="Call of Fire",level=10,races=" dwarf ",prev=0,live=false,group=false,others={},links={94465},zone="Ironforge",npc="Eldrun Stormbreaker",source=[=[format 2
names
  quest 94449 "Call of Fire"
guide spf-class-94449
title: Class / Call of Fire (#94449)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq94449a
  goto "Ironforge" 47.1 13.5 radius=20 optional
  accept 94449
  note: Accept from Eldrun Stormbreaker in Ironforge (47.1, 13.5). Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq94449c
  complete 94449
  note: Find Bruegs Kindleborn in Dun Morogh.

step "TURN IN Call of Fire"
  label: cq94449t
  goto "Dun Morogh" 87.9 44.8 radius=20 optional
  turnin 94449
  note: Bruegs Kindleborn in Dun Morogh (87.9, 44.8). Check for a follow-up.
]=]},
[94465]={id=94465,class="shaman",name="Call of Fire",level=10,races=" dwarf ",prev=94449,live=false,group=false,others={},links={94466},zone="Dun Morogh",npc="Bruegs Kindleborn",source=[=[format 2
names
  quest 94465 "Call of Fire"
guide spf-class-94465
title: Class / Call of Fire (#94465)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq94465a
  goto "Dun Morogh" 87.9 44.8 radius=20 optional
  accept 94465
  note: Accept from Bruegs Kindleborn in Dun Morogh (87.9, 44.8). Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq94465c
  complete 94465
  note: Bring the Torch of the Dormant Flame to Braldir Ashmantle in Loch Modan.  Quest item #6653.

step "TURN IN Call of Fire"
  label: cq94465t
  goto "Loch Modan" 32.2 66.0 radius=20 optional
  turnin 94465
  note: Braldir Ashmantle in Loch Modan (32.2, 66.0). Check for a follow-up.
]=]},
[94466]={id=94466,class="shaman",name="Call of Fire",level=10,races=" dwarf ",prev=94465,live=false,group=false,others={},links={94467,94473},zone="Loch Modan",npc="Braldir Ashmantle",source=[=[format 2
names
  quest 94466 "Call of Fire"
guide spf-class-94466
title: Class / Call of Fire (#94466)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq94466a
  goto "Loch Modan" 32.2 66.0 radius=20 optional
  accept 94466
  note: Accept from Braldir Ashmantle in Loch Modan (32.2, 66.0). Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq94466c
  collect 5026 count=1 for=94466
  collect 6652 count=1 for=94466
  complete 94466
  note: Bring 1 Fire Tar and 1 Reagent Pouch to Braldir Ashmantle in Loch Modan.

step "TURN IN Call of Fire"
  label: cq94466t
  goto "Loch Modan" 32.2 66.0 radius=20 optional
  turnin 94466
  note: Braldir Ashmantle in Loch Modan (32.2, 66.0). Check for a follow-up.
]=]},
[94467]={id=94467,class="shaman",name="Call of Fire",level=10,races=" dwarf ",prev=94466,live=false,group=false,others={},links={94468},zone="Loch Modan",npc="Braldir Ashmantle",source=[=[format 2
names
  quest 94467 "Call of Fire"
guide spf-class-94467
title: Class / Call of Fire (#94467)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq94467a
  goto "Loch Modan" 32.2 66.0 radius=20 optional
  accept 94467
  note: Accept from Braldir Ashmantle in Loch Modan (32.2, 66.0). Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq94467c
  collect 6655 count=1 for=94467
  complete 94467
  note: Defeat the Minor Manifestation of Fire, and place the Glowing Ember in the brazier atop the Shrine of Eternal Flame.  Quest item #6653.

step "TURN IN Call of Fire"
  label: cq94467t
  goto "Loch Modan" 31.8 64.5 radius=20 optional
  turnin 94467
  note: Brazier of the Dormant Flame in Loch Modan (31.8, 64.5). Check for a follow-up.
]=]},
[94468]={id=94468,class="shaman",name="Call of Fire",level=10,races="  ",prev=94467,live=true,group=false,others={},links={},zone="",npc="Brazier of the Dormant Flame",source=[=[format 2
names
  quest 94468 "Call of Fire"
guide spf-class-94468
title: Class / Call of Fire (#94468)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq94468a
  accept 94468
  note: Accept from Brazier of the Dormant Flame. Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq94468c
  complete 94468
  note: Bring the Torch of Eternal Flame to Bruegs Kindleborn in Dun Morogh.  Quest item #6654.

step "TURN IN Call of Fire"
  label: cq94468t
  goto "Dun Morogh" 87.6 43.6 radius=20 optional
  turnin 94468
  note: Bruegs Kindleborn in Dun Morogh (87.6, 43.6). Check for a follow-up.
]=]},
[94472]={id=94472,class="shaman",name="Earth Sapta",level=4,races=" dwarf ",prev=0,live=true,group=false,others={},links={},zone="Dun Morogh",npc="Teo Hammerstorm",source=[=[format 2
names
  quest 94472 "Earth Sapta"
guide spf-class-94472
title: Class / Earth Sapta (#94472)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Earth Sapta"
  label: cq94472a
  goto "Dun Morogh" 28.8 66.2 radius=20 optional
  accept 94472
  note: Accept from Teo Hammerstorm in Dun Morogh (28.8, 66.2). Confirm the offer before accepting.

step "COMPLETE Earth Sapta"
  label: cq94472c
  complete 94472
  note: Speak to Teo Hammerstorm for another Earth Sapta.

step "TURN IN Earth Sapta"
  label: cq94472t
  goto "Dun Morogh" 28.8 66.2 radius=20 optional
  turnin 94472
  note: Teo Hammerstorm in Dun Morogh (28.8, 66.2). Check for a follow-up.
]=]},
[94473]={id=94473,class="shaman",name="Fire Sapta",level=10,races=" dwarf ",prev=94466,live=true,group=false,others={},links={},zone="Loch Modan",npc="Braldir Ashmantle",source=[=[format 2
names
  quest 94473 "Fire Sapta"
guide spf-class-94473
title: Class / Fire Sapta (#94473)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Fire Sapta"
  label: cq94473a
  goto "Loch Modan" 32.2 66.0 radius=20 optional
  accept 94473
  note: Accept from Braldir Ashmantle in Loch Modan (32.2, 66.0). Confirm the offer before accepting.

step "COMPLETE Fire Sapta"
  label: cq94473c
  complete 94473
  note: Speak to Braldir Ashmantle for another Fire Sapta

step "TURN IN Fire Sapta"
  label: cq94473t
  goto "Loch Modan" 32.2 66.0 radius=20 optional
  turnin 94473
  note: Braldir Ashmantle in Loch Modan (32.2, 66.0). Check for a follow-up.
]=]},
[94494]={id=94494,class="shaman",name="Call of Water",level=20,races=" dwarf ",prev=0,live=false,group=false,others={},links={1530,94495},zone="Ironforge",npc="Eldrun Stormbreaker",source=[=[format 2
names
  quest 94494 "Call of Water"
guide spf-class-94494
title: Class / Call of Water (#94494)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq94494a
  goto "Ironforge" 47.2 12.2 radius=20 optional
  accept 94494
  note: Accept from Eldrun Stormbreaker in Ironforge (47.2, 12.2). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq94494c
  complete 94494
  note: Find Norric Lochthane in Loch Modan.

step "TURN IN Call of Water"
  label: cq94494t
  goto "Loch Modan" 41.8 19.1 radius=20 optional
  turnin 94494
  note: Norric Lochthane in Loch Modan (41.8, 19.1). Check for a follow-up.
]=]},
[94495]={id=94495,class="shaman",name="Call of Water",level=20,races=" dwarf ",prev=94494,live=false,group=false,others={},links={94497},zone="Loch Modan",npc="Norric Lochthane",source=[=[format 2
names
  quest 94495 "Call of Water"
guide spf-class-94495
title: Class / Call of Water (#94495)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq94495a
  goto "Loch Modan" 41.8 18.9 radius=20 optional
  accept 94495
  note: Accept from Norric Lochthane in Loch Modan (41.8, 18.9). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq94495c
  complete 94495
  note: Find Hervdana Saegrund in the Wetlands.

step "TURN IN Call of Water"
  label: cq94495t
  goto "Wetlands" 65.8 76.5 radius=20 optional
  turnin 94495
  note: Hervdana Saegrund in Wetlands (65.8, 76.5). Check for a follow-up.
]=]},
[94497]={id=94497,class="shaman",name="Call of Water",level=20,races=" dwarf ",prev=94495,live=false,group=false,others={},links={94499},zone="Wetlands",npc="Hervdana Saegrund",source=[=[format 2
names
  quest 94497 "Call of Water"
guide spf-class-94497
title: Class / Call of Water (#94497)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq94497a
  goto "Wetlands" 65.7 76.4 radius=20 optional
  accept 94497
  note: Accept from Hervdana Saegrund in Wetlands (65.7, 76.4). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq94497c
  collect 265734 count=1 for=94497
  complete 94497
  note: Fill the Empty Brown Waterskin at the bottom of the waterfalls below Hervdana's cave and return it to her in the Wetlands.  Quest item #265732.

step "TURN IN Call of Water"
  label: cq94497t
  goto "Wetlands" 65.8 76.5 radius=20 optional
  turnin 94497
  note: Hervdana Saegrund in Wetlands (65.8, 76.5). Check for a follow-up.
]=]},
[94499]={id=94499,class="shaman",name="Call of Water",level=20,races=" dwarf ",prev=94497,live=false,group=false,others={},links={94500},zone="Wetlands",npc="Hervdana Saegrund",source=[=[format 2
names
  quest 94499 "Call of Water"
guide spf-class-94499
title: Class / Call of Water (#94499)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq94499a
  goto "Wetlands" 65.7 76.4 radius=20 optional
  accept 94499
  note: Accept from Hervdana Saegrund in Wetlands (65.7, 76.4). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq94499c
  collect 265748 count=1 for=94499
  complete 94499
  note: Fill the Empty Red Waterskin at Stonewatch Falls near the Nightcrawler Murlocs and return to Hervdana Saegrund in the Wetlands.  Quest item #265747.

step "TURN IN Call of Water"
  label: cq94499t
  goto "Wetlands" 65.8 76.5 radius=20 optional
  turnin 94499
  note: Hervdana Saegrund in Wetlands (65.8, 76.5). Check for a follow-up.
]=]},
[94500]={id=94500,class="shaman",name="Call of Water",level=20,races=" dwarf ",prev=94499,live=false,group=false,others={},links={94501},zone="Wetlands",npc="Hervdana Saegrund",source=[=[format 2
names
  quest 94500 "Call of Water"
guide spf-class-94500
title: Class / Call of Water (#94500)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq94500a
  goto "Wetlands" 65.7 76.4 radius=20 optional
  accept 94500
  note: Accept from Hervdana Saegrund in Wetlands (65.7, 76.4). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq94500c
  collect 265773 count=1 for=94500
  complete 94500
  note: Fill the Unfilled Blue Waterskin at the waters of Astranaar in Ashenvale and return to Hervdana Saegrund in the Wetlands.  Quest item #265772.

step "TURN IN Call of Water"
  label: cq94500t
  goto "Wetlands" 65.8 76.5 radius=20 optional
  turnin 94500
  note: Hervdana Saegrund in Wetlands (65.8, 76.5). Check for a follow-up.
]=]},
[94501]={id=94501,class="shaman",name="Call of Water",level=20,races=" dwarf ",prev=94500,live=false,group=false,others={},links={94502,94616},zone="Wetlands",npc="Hervdana Saegrund",source=[=[format 2
names
  quest 94501 "Call of Water"
guide spf-class-94501
title: Class / Call of Water (#94501)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq94501a
  goto "Wetlands" 65.7 76.4 radius=20 optional
  accept 94501
  note: Accept from Hervdana Saegrund in Wetlands (65.7, 76.4). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq94501c
  complete 94501
  note: Bring the Vial of Purest Water to Norric Lochthane in Loch Modan.  Quest item #7810.

step "TURN IN Call of Water"
  label: cq94501t
  goto "Loch Modan" 41.8 19.1 radius=20 optional
  turnin 94501
  note: Norric Lochthane in Loch Modan (41.8, 19.1). Check for a follow-up.
]=]},
[94502]={id=94502,class="shaman",name="Call of Water",level=20,races=" dwarf ",prev=94501,live=false,group=false,others={},links={94503},zone="Loch Modan",npc="Norric Lochthane",source=[=[format 2
names
  quest 94502 "Call of Water"
guide spf-class-94502
title: Class / Call of Water (#94502)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq94502a
  goto "Loch Modan" 41.8 18.9 radius=20 optional
  accept 94502
  note: Accept from Norric Lochthane in Loch Modan (41.8, 18.9). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq94502c
  collect 7812 count=1 for=94502
  complete 94502
  note: Drink the Water Sapta and Cleanse the corruption at Stendel's Pond in Westfall. Return to Norric in Loch Modan when finished.  Quest item #7811.

step "TURN IN Call of Water"
  label: cq94502t
  goto "Westfall" 45.6 59.9 radius=20 optional
  turnin 94502
  note: Forgotten Shrine in Westfall (45.6, 59.9). Check for a follow-up.
]=]},
[94503]={id=94503,class="shaman",name="Call of Water",level=20,races="  ",prev=94502,live=true,group=false,others={},links={94505},zone="",npc="Forgotten Shrine",source=[=[format 2
names
  quest 94503 "Call of Water"
guide spf-class-94503
title: Class / Call of Water (#94503)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq94503a
  accept 94503
  note: Accept from Forgotten Shrine. Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq94503c
  complete 94503
  note: Speak to the Minor Manifestation of Water in Westfall.

step "TURN IN Call of Water"
  label: cq94503t
  turnin 94503
  note: Minor Manifestation of Water. Check for a follow-up.
]=]},
[94505]={id=94505,class="shaman",name="Call of Water",level=20,races=" dwarf ",prev=94503,live=false,group=false,others={},links={},zone="Silverpine Forest",npc="Minor Manifestation of Water",source=[=[format 2
names
  quest 94505 "Call of Water"
guide spf-class-94505
title: Class / Call of Water (#94505)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Water"
  label: cq94505a
  goto "Silverpine Forest" 38.6 44.6 radius=20 optional
  accept 94505
  note: Accept from Minor Manifestation of Water in Silverpine Forest (38.6, 44.6). Confirm the offer before accepting.

step "COMPLETE Call of Water"
  label: cq94505c
  complete 94505
  note: Bring the Shard of Water to Norric Lochthane in Loch Modan.  Quest item #7813.

step "TURN IN Call of Water"
  label: cq94505t
  goto "Loch Modan" 41.8 19.1 radius=20 optional
  turnin 94505
  note: Norric Lochthane in Loch Modan (41.8, 19.1). Check for a follow-up.
]=]},
[94616]={id=94616,class="shaman",name="Water Sapta",level=20,races=" dwarf ",prev=94501,live=false,group=false,others={},links={},zone="Loch Modan",npc="Norric Lochthane",source=[=[format 2
names
  quest 94616 "Water Sapta"
guide spf-class-94616
title: Class / Water Sapta (#94616)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Water Sapta"
  label: cq94616a
  goto "Loch Modan" 41.8 19.0 radius=20 optional
  accept 94616
  note: Accept from Norric Lochthane in Loch Modan (41.8, 19.0). Confirm the offer before accepting.

step "COMPLETE Water Sapta"
  label: cq94616c
  complete 94616
  note: Check the live quest text for instructions.

step "TURN IN Water Sapta"
  label: cq94616t
  goto "Loch Modan" 41.8 19.1 radius=20 optional
  turnin 94616
  note: Norric Lochthane in Loch Modan (41.8, 19.1). Check for a follow-up.
]=]},
[94638]={id=94638,class="druid",name="Strength and Mercy",level=0,races="  ",prev=94006,live=true,group=false,others={},links={},zone="Zephras Isle",npc="Urs'endris",source=[=[format 2
names
  quest 94638 "Strength and Mercy"
guide spf-class-94638
title: Class / Strength and Mercy (#94638)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Strength and Mercy"
  label: cq94638a
  goto "Zephras Isle" 69.8 61.5 radius=20 optional
  accept 94638
  note: Accept from Urs'endris in Zephras Isle (69.8, 61.5). Confirm the offer before accepting.

step "COMPLETE Strength and Mercy"
  label: cq94638c
  complete 94638
  note: Find and kill Ur'endra in the Shen'dar Highlands.

step "TURN IN Strength and Mercy"
  label: cq94638t
  goto "Zephras Isle" 69.8 61.6 radius=20 optional
  turnin 94638
  note: Urs'endris in Zephras Isle (69.8, 61.6). Check for a follow-up.
]=]},
[94773]={id=94773,class="priest",name="Divine Grace",level=10,races=" human ",prev=0,live=false,group=false,others={},links={},zone="Stormwind City",npc="High Priestess Laurena",source=[=[format 2
names
  quest 94773 "Divine Grace"
guide spf-class-94773
title: Class / Divine Grace (#94773)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Divine Grace"
  label: cq94773a
  goto "Stormwind City" 38.8 26.4 radius=20 optional
  accept 94773
  note: Accept from High Priestess Laurena in Stormwind City (38.8, 26.4). Confirm the offer before accepting.

step "COMPLETE Divine Grace"
  label: cq94773c
  complete 94773
  note: Check the live quest text for instructions.

step "TURN IN Divine Grace"
  label: cq94773t
  goto "Stormwind City" 49.5 44.6 radius=20 optional
  turnin 94773
  note: High Priestess Laurena in Stormwind City (49.5, 44.6). Check for a follow-up.
]=]},
[94774]={id=94774,class="priest",name="Divine Grace",level=10,races=" human ",prev=0,live=false,group=false,others={},links={},zone="Elwynn Forest",npc="Priestess Josetta",source=[=[format 2
names
  quest 94774 "Divine Grace"
guide spf-class-94774
title: Class / Divine Grace (#94774)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Divine Grace"
  label: cq94774a
  goto "Elwynn Forest" 43.3 65.7 radius=20 optional
  accept 94774
  note: Accept from Priestess Josetta in Elwynn Forest (43.3, 65.7). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Divine Grace"
  label: cq94774c
  complete 94774
  note: Speak to High Priestess Laurena in Stormwind.

step "TURN IN Divine Grace"
  label: cq94774t
  goto "Stormwind City" 49.5 44.6 radius=20 optional
  turnin 94774
  note: High Priestess Laurena in Stormwind City (49.5, 44.6). Check for a follow-up.
]=]},
[94775]={id=94775,class="priest",name="Divine Grace",level=10,races=" human ",prev=0,live=false,group=false,others={},links={},zone="Teldrassil",npc="Laurna Morninglight",source=[=[format 2
names
  quest 94775 "Divine Grace"
guide spf-class-94775
title: Class / Divine Grace (#94775)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Divine Grace"
  label: cq94775a
  goto "Teldrassil" 55.4 56.8 radius=20 optional
  accept 94775
  note: Accept from Laurna Morninglight in Teldrassil (55.4, 56.8). Confirm the offer before accepting.

step "COMPLETE Divine Grace"
  label: cq94775c
  complete 94775
  note: Speak to High Priestess Laurena in Stormwind.

step "TURN IN Divine Grace"
  label: cq94775t
  goto "Stormwind City" 49.5 44.6 radius=20 optional
  turnin 94775
  note: High Priestess Laurena in Stormwind City (49.5, 44.6). Check for a follow-up.
]=]},
[94776]={id=94776,class="priest",name="Divine Grace",level=10,races="  ",prev=0,live=true,group=false,others={},links={},zone="",npc="Maxan Anvol",source=[=[format 2
names
  quest 94776 "Divine Grace"
guide spf-class-94776
title: Class / Divine Grace (#94776)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Divine Grace"
  label: cq94776a
  accept 94776
  note: Accept from Maxan Anvol. Confirm the offer before accepting.

step "COMPLETE Divine Grace"
  label: cq94776c
  complete 94776
  note: Speak to High Priestess Laurena in Stormwind.

step "TURN IN Divine Grace"
  label: cq94776t
  turnin 94776
  note: High Priestess Laurena. Check for a follow-up.
]=]},
[94777]={id=94777,class="priest",name="Divine Grace",level=10,races=" human ",prev=0,live=false,group=false,others={},links={},zone="Stormwind City",npc="Nara Meideros",source=[=[format 2
names
  quest 94777 "Divine Grace"
guide spf-class-94777
title: Class / Divine Grace (#94777)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Divine Grace"
  label: cq94777a
  goto "Stormwind City" 20.4 50.4 radius=20 optional
  accept 94777
  note: Accept from Nara Meideros in Stormwind City (20.4, 50.4). Confirm the offer before accepting.

step "COMPLETE Divine Grace"
  label: cq94777c
  complete 94777
  note: Speak to High Priestess Laurena in Stormwind.

step "TURN IN Divine Grace"
  label: cq94777t
  goto "Stormwind City" 49.5 44.6 radius=20 optional
  turnin 94777
  note: High Priestess Laurena in Stormwind City (49.5, 44.6). Check for a follow-up.
]=]},
[94778]={id=94778,class="priest",name="Divine Grace",level=10,races=" human ",prev=0,live=true,group=false,others={},links={},zone="Ironforge",npc="High Priest Rohan",source=[=[format 2
names
  quest 94778 "Divine Grace"
guide spf-class-94778
title: Class / Divine Grace (#94778)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Divine Grace"
  label: cq94778a
  goto "Ironforge" 23.6 7.0 radius=20 optional
  accept 94778
  note: Accept from High Priest Rohan in Ironforge (23.6, 7.0). Confirm the offer before accepting.

step "COMPLETE Divine Grace"
  label: cq94778c
  complete 94778
  note: Speak to High Priestess Laurena in Stormwind.

step "TURN IN Divine Grace"
  label: cq94778t
  turnin 94778
  note: High Priestess Laurena. Check for a follow-up.
]=]},
[94789]={id=94789,class="shaman",name="Call of Air",level=30,races=" dwarf ",prev=0,live=false,group=false,others={},links={96264},zone="Ironforge",npc="Eldrun Stormbreaker",source=[=[format 2
names
  quest 94789 "Call of Air"
guide spf-class-94789
title: Class / Call of Air (#94789)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Air"
  label: cq94789a
  goto "Ironforge" 47.2 12.2 radius=20 optional
  accept 94789
  note: Accept from Eldrun Stormbreaker in Ironforge (47.2, 12.2). Confirm the offer before accepting.

step "COMPLETE Call of Air"
  label: cq94789c
  complete 94789
  note: Find Veyric Thundervein in Arathi Highlands.

step "TURN IN Call of Air"
  label: cq94789t
  goto "Ironforge" 47.1 13.8 radius=20 optional
  turnin 94789
  note: Veyric Thunderhame in Ironforge (47.1, 13.8). Check for a follow-up.
]=]},
[94792]={id=94792,class="hunter",name="Taming the Beast",level=10,races=" human ",prev=0,live=false,group=false,others={},links={94863},zone="Elwynn Forest",npc="Josephine Carson",source=[=[format 2
names
  quest 94792 "Taming the Beast"
guide spf-class-94792
title: Class / Taming the Beast (#94792)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq94792a
  goto "Elwynn Forest" 41.1 66.3 radius=20 optional
  accept 94792
  note: Accept from Josephine Carson in Elwynn Forest (41.1, 66.3). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq94792c
  complete 94792
  note: Use the Taming Rod to tame a Rockhide Boar. Practice your skills, then return the Taming Rod to Josephine Carson.  Quest item #266158.

step "TURN IN Taming the Beast"
  label: cq94792t
  goto "Elwynn Forest" 41.2 66.2 radius=20 optional
  turnin 94792
  note: Josephine Carson in Elwynn Forest (41.2, 66.2). Check for a follow-up.
]=]},
[94793]={id=94793,class="hunter",name="Training the Beast",level=10,races=" human ",prev=94864,live=false,group=false,others={},links={},zone="Elwynn Forest",npc="Josephine Carson",source=[=[format 2
names
  quest 94793 "Training the Beast"
guide spf-class-94793
title: Class / Training the Beast (#94793)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Training the Beast"
  label: cq94793a
  goto "Elwynn Forest" 41.1 66.3 radius=20 optional
  accept 94793
  note: Accept from Josephine Carson in Elwynn Forest (41.1, 66.3). Confirm the offer before accepting.

step "COMPLETE Training the Beast"
  label: cq94793c
  complete 94793
  note: Speak to Isaac Chan in Goldshire.

step "TURN IN Training the Beast"
  label: cq94793t
  goto "Elwynn Forest" 41.8 66.4 radius=20 optional
  turnin 94793
  note: Isaac Chan in Elwynn Forest (41.8, 66.4). Check for a follow-up.
]=]},
[94817]={id=94817,class="priest",name="Confounding Flash",level=10,races=" gnome ",prev=0,live=false,group=false,others={},links={},zone="Ironforge",npc="High Priestess Mims",source=[=[format 2
names
  quest 94817 "Confounding Flash"
guide spf-class-94817
title: Class / Confounding Flash (#94817)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Confounding Flash"
  label: cq94817a
  goto "Ironforge" 24.8 9.4 radius=20 optional
  accept 94817
  note: Accept from High Priestess Mims in Ironforge (24.8, 9.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Confounding Flash"
  label: cq94817c
  complete 94817
  note: Check the live quest text for instructions.

step "TURN IN Confounding Flash"
  label: cq94817t
  goto "Ironforge" 24.6 10.0 radius=20 optional
  turnin 94817
  note: High Priestess Mims in Ironforge (24.6, 10.0). Check for a follow-up.
]=]},
[94818]={id=94818,class="priest",name="Contingency Plan",level=20,races=" gnome ",prev=0,live=false,group=false,others={94819,94820},links={},zone="Ironforge",npc="High Priestess Mims",source=[=[format 2
names
  quest 94818 "Contingency Plan"
guide spf-class-94818
title: Class / Contingency Plan (#94818)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Contingency Plan"
  label: cq94818a
  goto "Ironforge" 24.8 9.4 radius=20 optional
  accept 94818
  note: Accept from High Priestess Mims in Ironforge (24.8, 9.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Contingency Plan"
  label: cq94818c
  complete 94818
  note: Check the live quest text for instructions.

step "TURN IN Contingency Plan"
  label: cq94818t
  goto "Ironforge" 24.6 10.0 radius=20 optional
  turnin 94818
  note: High Priestess Mims in Ironforge (24.6, 10.0). Check for a follow-up.
]=]},
[94819]={id=94819,class="priest",name="Contingency Plan",level=20,races=" gnome ",prev=0,live=false,group=false,others={94818,94820},links={},zone="Stormwind City",npc="High Priestess Laurena",source=[=[format 2
names
  quest 94819 "Contingency Plan"
guide spf-class-94819
title: Class / Contingency Plan (#94819)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Contingency Plan"
  label: cq94819a
  goto "Stormwind City" 38.8 26.4 radius=20 optional
  accept 94819
  note: Accept from High Priestess Laurena in Stormwind City (38.8, 26.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Contingency Plan"
  label: cq94819c
  complete 94819
  note: Speak to High Priestess Mims in Ironforge.

step "TURN IN Contingency Plan"
  label: cq94819t
  goto "Dun Morogh" 55.1 22.4 radius=20 optional
  turnin 94819
  note: High Priestess Mims in Dun Morogh (55.1, 22.4). Check for a follow-up.
]=]},
[94820]={id=94820,class="priest",name="Contingency Plan",level=20,races="  ",prev=0,live=true,group=false,others={94818,94819},links={},zone="",npc="Priestess Alathea",source=[=[format 2
names
  quest 94820 "Contingency Plan"
guide spf-class-94820
title: Class / Contingency Plan (#94820)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Contingency Plan"
  label: cq94820a
  accept 94820
  note: Accept from Priestess Alathea. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Contingency Plan"
  label: cq94820c
  complete 94820
  note: Speak to High Priestess Mims in Ironforge.

step "TURN IN Contingency Plan"
  label: cq94820t
  turnin 94820
  note: High Priestess Mims. Check for a follow-up.
]=]},
[94821]={id=94821,class="priest",name="Confounding Flash",level=10,races=" gnome ",prev=0,live=false,group=false,others={},links={},zone="Stormwind City",npc="High Priestess Laurena",source=[=[format 2
names
  quest 94821 "Confounding Flash"
guide spf-class-94821
title: Class / Confounding Flash (#94821)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Confounding Flash"
  label: cq94821a
  goto "Stormwind City" 38.8 26.4 radius=20 optional
  accept 94821
  note: Accept from High Priestess Laurena in Stormwind City (38.8, 26.4). Confirm the offer before accepting.

step "COMPLETE Confounding Flash"
  label: cq94821c
  complete 94821
  note: Speak to High Priestess Mims in Ironforge.

step "TURN IN Confounding Flash"
  label: cq94821t
  goto "Dun Morogh" 55.1 22.4 radius=20 optional
  turnin 94821
  note: High Priestess Mims in Dun Morogh (55.1, 22.4). Check for a follow-up.
]=]},
[94822]={id=94822,class="priest",name="Confounding Flash",level=10,races=" gnome ",prev=0,live=false,group=false,others={},links={},zone="Elwynn Forest",npc="Priestess Josetta",source=[=[format 2
names
  quest 94822 "Confounding Flash"
guide spf-class-94822
title: Class / Confounding Flash (#94822)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Confounding Flash"
  label: cq94822a
  goto "Elwynn Forest" 43.4 65.6 radius=20 optional
  accept 94822
  note: Accept from Priestess Josetta in Elwynn Forest (43.4, 65.6). Confirm the offer before accepting.

step "COMPLETE Confounding Flash"
  label: cq94822c
  complete 94822
  note: Speak to High Priestess Mims in Ironforge.

step "TURN IN Confounding Flash"
  label: cq94822t
  goto "Dun Morogh" 55.1 22.4 radius=20 optional
  turnin 94822
  note: High Priestess Mims in Dun Morogh (55.1, 22.4). Check for a follow-up.
]=]},
[94823]={id=94823,class="priest",name="Confounding Flash",level=10,races=" gnome ",prev=0,live=true,group=false,others={},links={},zone="Teldrassil",npc="Laurna Morninglight",source=[=[format 2
names
  quest 94823 "Confounding Flash"
guide spf-class-94823
title: Class / Confounding Flash (#94823)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Confounding Flash"
  label: cq94823a
  goto "Teldrassil" 55.4 56.8 radius=20 optional
  accept 94823
  note: Accept from Laurna Morninglight in Teldrassil (55.4, 56.8). Confirm the offer before accepting.

step "COMPLETE Confounding Flash"
  label: cq94823c
  complete 94823
  note: Speak to High Priestess Mims in Ironforge.

step "TURN IN Confounding Flash"
  label: cq94823t
  turnin 94823
  note: High Priestess Mims. Check for a follow-up.
]=]},
[94824]={id=94824,class="priest",name="Confounding Flash",level=10,races=" gnome ",prev=0,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Maxan Anvol",source=[=[format 2
names
  quest 94824 "Confounding Flash"
guide spf-class-94824
title: Class / Confounding Flash (#94824)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Confounding Flash"
  label: cq94824a
  goto "Dun Morogh" 47.3 52.2 radius=20 optional
  accept 94824
  note: Accept from Maxan Anvol in Dun Morogh (47.3, 52.2). Confirm the offer before accepting.

step "COMPLETE Confounding Flash"
  label: cq94824c
  complete 94824
  note: Speak to High Priestess Mims in Ironforge.

step "TURN IN Confounding Flash"
  label: cq94824t
  goto "Dun Morogh" 55.1 22.4 radius=20 optional
  turnin 94824
  note: High Priestess Mims in Dun Morogh (55.1, 22.4). Check for a follow-up.
]=]},
[94863]={id=94863,class="hunter",name="Taming the Beast",level=10,races=" human ",prev=94792,live=false,group=false,others={},links={94864},zone="Elwynn Forest",npc="Josephine Carson",source=[=[format 2
names
  quest 94863 "Taming the Beast"
guide spf-class-94863
title: Class / Taming the Beast (#94863)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq94863a
  goto "Elwynn Forest" 41.1 66.3 radius=20 optional
  accept 94863
  note: Accept from Josephine Carson in Elwynn Forest (41.1, 66.3). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq94863c
  complete 94863
  note: Use the Taming Rod to tame a Gray Forest Wolf. Practice your skills, then return the Taming Rod to Josephine Carson.  Quest item #266253.

step "TURN IN Taming the Beast"
  label: cq94863t
  goto "Elwynn Forest" 41.2 66.2 radius=20 optional
  turnin 94863
  note: Josephine Carson in Elwynn Forest (41.2, 66.2). Check for a follow-up.
]=]},
[94864]={id=94864,class="hunter",name="Taming the Beast",level=10,races=" human ",prev=94863,live=false,group=false,others={},links={94793},zone="Elwynn Forest",npc="Josephine Carson",source=[=[format 2
names
  quest 94864 "Taming the Beast"
guide spf-class-94864
title: Class / Taming the Beast (#94864)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq94864a
  goto "Elwynn Forest" 41.1 66.3 radius=20 optional
  accept 94864
  note: Accept from Josephine Carson in Elwynn Forest (41.1, 66.3). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq94864c
  complete 94864
  note: Use the Taming Rod to tame a Young Forest Bear. Practice your skills, then return the Taming Rod to Josephine Carson.  Quest item #266254.

step "TURN IN Taming the Beast"
  label: cq94864t
  goto "Elwynn Forest" 41.2 66.2 radius=20 optional
  turnin 94864
  note: Josephine Carson in Elwynn Forest (41.2, 66.2). Check for a follow-up.
]=]},
[94911]={id=94911,class="druid",name="Child of Nature",level=0,races="  ",prev=0,live=true,group=false,others={},links={94913},zone="",npc="Muln Earthfury / Alaana Stormwalker",source=[=[format 2
names
  quest 94911 "Child of Nature"
guide spf-class-94911
title: Class / Child of Nature (#94911)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Child of Nature"
  label: cq94911a
  accept 94911
  note: Accept from Muln Earthfury / Alaana Stormwalker. Confirm the offer before accepting.

step "COMPLETE Child of Nature"
  label: cq94911c
  complete 94911
  note: Speak with Turak Runetotem in Thunder Bluff.

step "TURN IN Child of Nature"
  label: cq94911t
  turnin 94911
  note: Turak Runetotem. Check for a follow-up.
]=]},
[94912]={id=94912,class="druid",name="Child of Nature",level=0,races="  ",prev=0,live=true,group=false,others={},links={94914},zone="",npc="Archmage Ansirem Runeweaver / Alfina Nightgaze",source=[=[format 2
names
  quest 94912 "Child of Nature"
guide spf-class-94912
title: Class / Child of Nature (#94912)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Child of Nature"
  label: cq94912a
  accept 94912
  note: Accept from Archmage Ansirem Runeweaver / Alfina Nightgaze. Confirm the offer before accepting.

step "COMPLETE Child of Nature"
  label: cq94912c
  complete 94912
  note: Speak with Sheldras Moontree in Stormwind.

step "TURN IN Child of Nature"
  label: cq94912t
  turnin 94912
  note: Sheldras Moontree. Check for a follow-up.
]=]},
[94913]={id=94913,class="druid",name="Moonglade",level=10,races="  ",prev=94911,live=true,group=false,others={},links={},zone="",npc="Turak Runetotem",source=[=[format 2
names
  quest 94913 "Moonglade"
guide spf-class-94913
title: Class / Moonglade (#94913)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Moonglade"
  label: cq94913a
  accept 94913
  note: Accept from Turak Runetotem. Confirm the offer before accepting.

step "COMPLETE Moonglade"
  label: cq94913c
  complete 94913
  note: Use the spell 'Teleport: Moonglade' to travel to Moonglade. When you arrive, speak with Dendrite Starblaze in the village of Nighthaven.

step "TURN IN Moonglade"
  label: cq94913t
  turnin 94913
  note: Dendrite Starblaze. Check for a follow-up.
]=]},
[94914]={id=94914,class="druid",name="Moonglade",level=10,races="  ",prev=94912,live=true,group=false,others={},links={},zone="",npc="Sheldras Moontree",source=[=[format 2
names
  quest 94914 "Moonglade"
guide spf-class-94914
title: Class / Moonglade (#94914)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Moonglade"
  label: cq94914a
  accept 94914
  note: Accept from Sheldras Moontree. Confirm the offer before accepting.

step "COMPLETE Moonglade"
  label: cq94914c
  complete 94914
  note: Use the spell 'Teleport: Moonglade' to travel to Moonglade. When you arrive, speak with Dendrite Starblaze in the village of Nighthaven.

step "TURN IN Moonglade"
  label: cq94914t
  turnin 94914
  note: Dendrite Starblaze. Check for a follow-up.
]=]},
[94971]={id=94971,class="paladin",name="A Paladin's Steed",level=40,races=" undead ",prev=97022,live=false,group=false,others={},links={},zone="Tirisfal Glades",npc="Danitha Morr",source=[=[format 2
names
  quest 94971 "A Paladin's Steed"
guide spf-class-94971
title: Class / A Paladin's Steed (#94971)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Paladin's Steed"
  label: cq94971a
  goto "Tirisfal Glades" 22.0 44.6 radius=20 optional
  accept 94971
  note: Accept from Danitha Morr in Tirisfal Glades (22.0, 44.6). Confirm the offer before accepting.

step "COMPLETE A Paladin's Steed"
  label: cq94971c
  complete 94971
  note: Speak with Danitha Morr to learn to summon your Warhorse.

step "TURN IN A Paladin's Steed"
  label: cq94971t
  goto "Tirisfal Glades" 22.1 44.7 radius=20 optional
  turnin 94971
  note: Danitha Morr in Tirisfal Glades (22.1, 44.7). Check for a follow-up.
]=]},
[94978]={id=94978,class="hunter",name="Taming the Beast",level=10,races=" skyborneA skyborneH ",prev=0,live=false,group=false,others={},links={94979},zone="Zephras Isle",npc="Quel'ana Quickgale",source=[=[format 2
names
  quest 94978 "Taming the Beast"
guide spf-class-94978
title: Class / Taming the Beast (#94978)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq94978a
  goto "Zephras Isle" 59.6 72.6 radius=20 optional
  accept 94978
  note: Accept from Quel'ana Quickgale in Zephras Isle (59.6, 72.6). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq94978c
  goto "Zephras Isle" 63.7 63.0 radius=20 optional
  complete 94978
  note: Use the Taming Rod to tame a Windsong Crawler found near bodies of water. Practice your skills, then return the Taming Rod to Quel'ana Quickgale in Valanaar.  Quest item #267272.

step "TURN IN Taming the Beast"
  label: cq94978t
  goto "Zephras Isle" 59.6 72.6 radius=20 optional
  turnin 94978
  note: Quel'ana Quickgale in Zephras Isle (59.6, 72.6). Check for a follow-up.
]=]},
[94979]={id=94979,class="hunter",name="Taming the Beast",level=10,races=" skyborneA skyborneH ",prev=94978,live=false,group=false,others={},links={94013},zone="Zephras Isle",npc="Quel'ana Quickgale",source=[=[format 2
names
  quest 94979 "Taming the Beast"
guide spf-class-94979
title: Class / Taming the Beast (#94979)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Taming the Beast"
  label: cq94979a
  goto "Zephras Isle" 59.6 72.6 radius=20 optional
  accept 94979
  note: Accept from Quel'ana Quickgale in Zephras Isle (59.6, 72.6). Confirm the offer before accepting.

step "COMPLETE Taming the Beast"
  label: cq94979c
  goto "Zephras Isle" 55.4 76.2 radius=20 optional
  complete 94979
  note: Use the Taming Rod to tame an Ornery Galestrider in the Gustberry Lowlands. Practice your skills, then return the Taming Rod to Quel'ana Quickgale in Valanaar.  Quest item #267298.

step "TURN IN Taming the Beast"
  label: cq94979t
  goto "Zephras Isle" 59.6 72.6 radius=20 optional
  turnin 94979
  note: Quel'ana Quickgale in Zephras Isle (59.6, 72.6). Check for a follow-up.
]=]},
[95034]={id=95034,class="paladin",name="The Debt",level=18,races=" undead ",prev=96204,live=false,group=false,others={},links={95111},zone="Silverpine Forest",npc="Lumina Windsinger",source=[=[format 2
names
  quest 95034 "The Debt"
guide spf-class-95034
title: Class / The Debt (#95034)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Debt"
  label: cq95034a
  goto "Silverpine Forest" 43.2 41.0 radius=20 optional
  accept 95034
  note: Accept from Lumina Windsinger in Silverpine Forest (43.2, 41.0). Confirm the offer before accepting.

step "COMPLETE The Debt"
  label: cq95034c
  goto "Silverpine Forest" 43.2 41.0 radius=20 optional
  complete 95034
  note: Speak with Lumina Windsinger in the Sepulcher. Speak with Lumina Windsinger x1.

step "TURN IN The Debt"
  label: cq95034t
  goto "Silverpine Forest" 43.4 41.0 radius=20 optional
  turnin 95034
  note: Lumina Windsinger in Silverpine Forest (43.4, 41.0). Check for a follow-up.
]=]},
[95042]={id=95042,class="paladin",name="Seeking the Kor Gem",level=20,races=" undead ",prev=0,live=true,group=true,others={},links={},zone="Ashenvale",npc="Ulric Frostveil",source=[=[format 2
names
  quest 95042 "Seeking the Kor Gem"
guide spf-class-95042
title: Class / Seeking the Kor Gem (#95042)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Seeking the Kor Gem"
  label: cq95042a
  goto "Ashenvale" 11.8 34.4 radius=20 optional
  accept 95042
  note: Accept from Ulric Frostveil in Ashenvale (11.8, 34.4). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Seeking the Kor Gem"
  label: cq95042c
  collect 6995 count=1 for=95042
  complete 95042
  note: Group, elite or instance quest. Bring a Kor Gem to Ulric Frostveil in Ashenvale.

step "TURN IN Seeking the Kor Gem"
  label: cq95042t
  goto "Ashenvale" 11.8 34.5 radius=20 optional
  turnin 95042
  note: Ulric Frostveil in Ashenvale (11.8, 34.5). Check for a follow-up.
]=]},
[95111]={id=95111,class="paladin",name="An Underrated Talent",level=20,races=" undead ",prev=95034,live=false,group=false,others={},links={95125},zone="Silverpine Forest",npc="Trevan Rol",source=[=[format 2
names
  quest 95111 "An Underrated Talent"
guide spf-class-95111
title: Class / An Underrated Talent (#95111)
group: Optional class quests
games: forever
version: 1

step "ACCEPT An Underrated Talent"
  label: cq95111a
  goto "Silverpine Forest" 43.4 41.0 radius=20 optional
  accept 95111
  note: Accept from Trevan Rol in Silverpine Forest (43.4, 41.0). Confirm the offer before accepting.

step "COMPLETE An Underrated Talent"
  label: cq95111c
  complete 95111
  note: Speak with Ott and ask him to forge your blade.  Quest item #268192.

step "TURN IN An Underrated Talent"
  label: cq95111t
  goto "Hillsbrad Foothills" 60.4 26.2 radius=20 optional
  turnin 95111
  note: Ott in Hillsbrad Foothills (60.4, 26.2). Check for a follow-up.
]=]},
[95125]={id=95125,class="paladin",name="Ott's Masterwork",level=20,races=" undead ",prev=95111,live=false,group=false,others={},links={95126},zone="Hillsbrad Foothills",npc="Ott",source=[=[format 2
names
  quest 95125 "Ott's Masterwork"
guide spf-class-95125
title: Class / Ott's Masterwork (#95125)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Ott's Masterwork"
  label: cq95125a
  goto "Hillsbrad Foothills" 60.4 26.0 radius=20 optional
  accept 95125
  note: Accept from Ott in Hillsbrad Foothills (60.4, 26.0). Confirm the offer before accepting.

step "COMPLETE Ott's Masterwork"
  label: cq95125c
  complete 95125
  note: Watch as Ott forges your blade. Watch Ott craft the blade x1.

step "TURN IN Ott's Masterwork"
  label: cq95125t
  goto "Hillsbrad Foothills" 60.4 26.2 radius=20 optional
  turnin 95125
  note: Ott in Hillsbrad Foothills (60.4, 26.2). Check for a follow-up.
]=]},
[95126]={id=95126,class="paladin",name="The Moonsilver Blade",level=20,races=" undead ",prev=95125,live=false,group=false,others={},links={95140},zone="Hillsbrad Foothills",npc="Ott",source=[=[format 2
names
  quest 95126 "The Moonsilver Blade"
guide spf-class-95126
title: Class / The Moonsilver Blade (#95126)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Moonsilver Blade"
  label: cq95126a
  goto "Hillsbrad Foothills" 60.4 26.0 radius=20 optional
  accept 95126
  note: Accept from Ott in Hillsbrad Foothills (60.4, 26.0). Confirm the offer before accepting.

step "COMPLETE The Moonsilver Blade"
  label: cq95126c
  complete 95126
  note: Bring Ott's Masterwork to Trevan Rol in Silverpine Forest.  Quest item #268359.

step "TURN IN The Moonsilver Blade"
  label: cq95126t
  goto "Hillsbrad Foothills" 60.4 26.3 radius=20 optional
  turnin 95126
  note: Trevan Rol in Hillsbrad Foothills (60.4, 26.3). Check for a follow-up.
]=]},
[95140]={id=95140,class="paladin",name="Old Fire-Eye",level=20,races=" undead ",prev=95126,live=true,group=true,others={},links={},zone="Silverpine Forest",npc="Lumina Windsinger",source=[=[format 2
names
  quest 95140 "Old Fire-Eye"
guide spf-class-95140
title: Class / Old Fire-Eye (#95140)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Old Fire-Eye"
  label: cq95140a
  goto "Silverpine Forest" 43.2 41.0 radius=20 optional
  accept 95140
  note: Accept from Lumina Windsinger in Silverpine Forest (43.2, 41.0). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Old Fire-Eye"
  label: cq95140c
  collect 268484 count=1 for=95140
  complete 95140
  note: Group, elite or instance quest. Use the Moonsilver Blade to destroy Old Fire-Eye in Silverpine Forest.

step "TURN IN Old Fire-Eye"
  label: cq95140t
  goto "Silverpine Forest" 43.4 41.0 radius=20 optional
  turnin 95140
  note: Lumina Windsinger in Silverpine Forest (43.4, 41.0). Check for a follow-up.
]=]},
[95803]={id=95803,class="paladin",name="A Token of Good Faith",level=9,races=" undead ",prev=91317,live=false,group=false,others={},links={},zone="Tirisfal Glades",npc="Danitha Morr",source=[=[format 2
names
  quest 95803 "A Token of Good Faith"
guide spf-class-95803
title: Class / A Token of Good Faith (#95803)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Token of Good Faith"
  label: cq95803a
  goto "Tirisfal Glades" 22.1 44.7 radius=20 optional
  accept 95803
  note: Accept from Danitha Morr in Tirisfal Glades (22.1, 44.7). Confirm the offer before accepting.

step "COMPLETE A Token of Good Faith"
  label: cq95803c
  complete 95803
  note: Bring the head of Rudolph Gelhardt to Sylvanas Windrunner in the Undercity.  Quest item #270436.

step "TURN IN A Token of Good Faith"
  label: cq95803t
  goto "Undercity" 58.1 91.8 radius=20 optional
  turnin 95803
  note: Lady Sylvanas Windrunner in Undercity (58.1, 91.8). Check for a follow-up.
]=]},
[96204]={id=96204,class="paladin",name="The Windshaper's Wrath",level=18,races=" undead ",prev=91862,live=false,group=false,others={},links={95034},zone="Silverpine Forest",npc="Lumina Windsinger",source=[=[format 2
names
  quest 96204 "The Windshaper's Wrath"
guide spf-class-96204
title: Class / The Windshaper's Wrath (#96204)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Windshaper's Wrath"
  label: cq96204a
  goto "Silverpine Forest" 65.4 32.8 radius=20 optional
  accept 96204
  note: Accept from Lumina Windsinger in Silverpine Forest (65.4, 32.8). Confirm the offer before accepting.

step "COMPLETE The Windshaper's Wrath"
  label: cq96204c
  complete 96204
  note: Accompany Lumina Windsinger and help her escape Fenris Keep. Escort Lumina Windsinger to safety x1.

step "TURN IN The Windshaper's Wrath"
  label: cq96204t
  goto "Silverpine Forest" 43.4 41.0 radius=20 optional
  turnin 96204
  note: Lumina Windsinger in Silverpine Forest (43.4, 41.0). Check for a follow-up.
]=]},
[96243]={id=96243,class="shaman",name="Call of Earth",level=4,races=" dwarf ",prev=0,live=false,group=false,others={},links={},zone="Ironforge",npc="Eldrun Stormbreaker",source=[=[format 2
names
  quest 96243 "Call of Earth"
guide spf-class-96243
title: Class / Call of Earth (#96243)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Earth"
  label: cq96243a
  goto "Ironforge" 47.2 12.2 radius=20 optional
  accept 96243
  note: Accept from Eldrun Stormbreaker in Ironforge (47.2, 12.2). Confirm the offer before accepting.

step "COMPLETE Call of Earth"
  label: cq96243c
  complete 96243
  note: Find Teo Hammerstorm in Dun Morogh.

step "TURN IN Call of Earth"
  label: cq96243t
  goto "Dun Morogh" 28.8 66.2 radius=20 optional
  turnin 96243
  note: Teo Hammerstorm in Dun Morogh (28.8, 66.2). Check for a follow-up.
]=]},
[96264]={id=96264,class="shaman",name="Elemental Aid",level=30,races=" dwarf ",prev=94789,live=false,group=false,others={},links={79358},zone="Arathi Highlands",npc="Veyric Thunderhame",source=[=[format 2
names
  quest 96264 "Elemental Aid"
guide spf-class-96264
title: Class / Elemental Aid (#96264)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Elemental Aid"
  label: cq96264a
  goto "Arathi Highlands" 59.8 27.4 radius=20 optional
  accept 96264
  note: Accept from Veyric Thunderhame in Arathi Highlands (59.8, 27.4). Confirm the offer before accepting.

step "COMPLETE Elemental Aid"
  label: cq96264c
  collect 274463 count=1 for=96264
  complete 96264
  note: Defeat Charlga Razorflank in Razorfen Kraul and collect information on the quilboar's plans.

step "TURN IN Elemental Aid"
  label: cq96264t
  goto "Arathi Highlands" 59.8 27.6 radius=20 optional
  turnin 96264
  note: Veyric Thunderhame in Arathi Highlands (59.8, 27.6). Check for a follow-up.
]=]},
[96438]={id=96438,class="paladin",name="Battle at the Mannoroc Coven",level=35,races=" dwarf human ",prev=0,live=false,group=false,others={},links={},zone="Stormwind City",npc="Katherine the Pure",source=[=[format 2
names
  quest 96438 "Battle at the Mannoroc Coven"
guide spf-class-96438
title: Class / Battle at the Mannoroc Coven (#96438)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Battle at the Mannoroc Coven"
  label: cq96438a
  goto "Stormwind City" 37.4 32.0 radius=20 optional
  accept 96438
  note: Accept from Katherine the Pure in Stormwind City (37.4, 32.0). Confirm the offer before accepting.

step "COMPLETE Battle at the Mannoroc Coven"
  label: cq96438c
  complete 96438
  note: Investigate the battle at the Mannoroc Coven in Desolace.

step "TURN IN Battle at the Mannoroc Coven"
  label: cq96438t
  goto "Desolace" 52.7 84.8 radius=20 optional
  turnin 96438
  note: Broken Warhammer in Desolace (52.7, 84.8). Check for a follow-up.
]=]},
[96779]={id=96779,class="rogue",name="Syndicate Sabotage",level=24,races=" dwarf gnome human nightelf orc skyborneA skyborneH troll undead ",prev=6681,live=false,group=false,others={},links={},zone="Alterac Mountains",npc="Myrokos Silentform",source=[=[format 2
names
  quest 96779 "Syndicate Sabotage"
guide spf-class-96779
title: Class / Syndicate Sabotage (#96779)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Syndicate Sabotage"
  label: cq96779a
  goto "Alterac Mountains" 85.0 80.4 radius=20 optional
  accept 96779
  note: Accept from Myrokos Silentform in Alterac Mountains (85.0, 80.4). Confirm the offer before accepting.

step "COMPLETE Syndicate Sabotage"
  label: cq96779c
  complete 96779
  note: Find Lord Tomas inside Durnholde Keep, in Hillsbrad Foothills, and kill him. Then, return to Myrokos Silentform.

step "TURN IN Syndicate Sabotage"
  label: cq96779t
  goto "Alterac Mountains" 84.9 80.4 radius=20 optional
  turnin 96779
  note: Myrokos Silentform in Alterac Mountains (84.9, 80.4). Check for a follow-up.
]=]},
[96781]={id=96781,class="rogue",name="What's the Big Idea?",level=24,races=" dwarf gnome human nightelf orc skyborneA skyborneH troll undead ",prev=0,live=true,group=false,others={},links={96782},zone="Alterac Mountains",npc="Myrokos Silentform",source=[=[format 2
names
  quest 96781 "What's the Big Idea?"
guide spf-class-96781
title: Class / What's the Big Idea? (#96781)
group: Optional class quests
games: forever
version: 1

step "ACCEPT What's the Big Idea?"
  label: cq96781a
  goto "Alterac Mountains" 85.0 80.4 radius=20 optional
  accept 96781
  note: Accept from Myrokos Silentform in Alterac Mountains (85.0, 80.4). Confirm the offer before accepting.

step "COMPLETE What's the Big Idea?"
  label: cq96781c
  collect 275482 count=1 for=96781
  complete 96781
  note: Steal Barton's Scouting Report by pickpocketing it from him. Then, bring the report to Myrokos Silentform at Ravenholdt Manor.

step "TURN IN What's the Big Idea?"
  label: cq96781t
  goto "Alterac Mountains" 84.9 80.4 radius=20 optional
  turnin 96781
  note: Myrokos Silentform in Alterac Mountains (84.9, 80.4). Check for a follow-up.
]=]},
[96782]={id=96782,class="rogue",name="Covert Extraction",level=24,races=" dwarf gnome human nightelf orc skyborneA skyborneH troll undead ",prev=0,live=true,group=false,others={},links={},zone="Alterac Mountains",npc="Myrokos Silentform",source=[=[format 2
names
  quest 96782 "Covert Extraction"
guide spf-class-96782
title: Class / Covert Extraction (#96782)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Covert Extraction"
  label: cq96782a
  goto "Alterac Mountains" 85.0 80.4 radius=20 optional
  accept 96782
  note: Accept from Myrokos Silentform in Alterac Mountains (85.0, 80.4). Confirm the offer before accepting.

step "COMPLETE Covert Extraction"
  label: cq96782c
  collect 275635 count=1 for=96782
  collect 275636 count=1 for=96782
  complete 96782
  note: Find the Blade of House Perenolde and the Royal Aegis of Perenolde among the ruins of Alterac. Then, bring them to Myrokos Silentform.

step "TURN IN Covert Extraction"
  label: cq96782t
  goto "Alterac Mountains" 84.9 80.4 radius=20 optional
  turnin 96782
  note: Myrokos Silentform in Alterac Mountains (84.9, 80.4). Check for a follow-up.
]=]},
[96783]={id=96783,class="rogue",name="A Way In",level=24,races=" dwarf gnome human nightelf orc skyborneA skyborneH troll undead ",prev=0,live=true,group=false,others={},links={},zone="Alterac Mountains",npc="Myrokos Silentform",source=[=[format 2
names
  quest 96783 "A Way In"
guide spf-class-96783
title: Class / A Way In (#96783)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Way In"
  label: cq96783a
  goto "Alterac Mountains" 85.0 80.4 radius=20 optional
  accept 96783
  note: Accept from Myrokos Silentform in Alterac Mountains (85.0, 80.4). Confirm the offer before accepting.

step "COMPLETE A Way In"
  label: cq96783c
  complete 96783
  note: Steal a Syndicate uniform from Northfold Manor to infiltrate Stromgarde Keep.

step "TURN IN A Way In"
  label: cq96783t
  goto "Arathi Highlands" 32.3 26.6 radius=20 optional
  turnin 96783
  note: Syndicate Footlocker in Arathi Highlands (32.3, 26.6). Check for a follow-up.
]=]},
[96784]={id=96784,class="rogue",name="Master of Disguise",level=24,races="  ",prev=0,live=true,group=false,others={},links={},zone="",npc="Syndicate Footlocker",source=[=[format 2
names
  quest 96784 "Master of Disguise"
guide spf-class-96784
title: Class / Master of Disguise (#96784)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Master of Disguise"
  label: cq96784a
  accept 96784
  note: Accept from Syndicate Footlocker. Confirm the offer before accepting.

step "COMPLETE Master of Disguise"
  label: cq96784c
  complete 96784
  note: While disguised as a member of the Syndicate, find someone inside Stromgarde Keep who knows about the secret deal.  Quest item #275706.

step "TURN IN Master of Disguise"
  label: cq96784t
  turnin 96784
  note: Anastasia Miller. Check for a follow-up.
]=]},
[96786]={id=96786,class="rogue",name="The Syndicate Sting",level=24,races=" dwarf gnome human nightelf orc skyborneA skyborneH troll undead ",prev=0,live=true,group=false,others={},links={},zone="Arathi Highlands",npc="Anastasia Miller",source=[=[format 2
names
  quest 96786 "The Syndicate Sting"
guide spf-class-96786
title: Class / The Syndicate Sting (#96786)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Syndicate Sting"
  label: cq96786a
  goto "Arathi Highlands" 26.8 64.4 radius=20 optional
  accept 96786
  note: Accept from Anastasia Miller in Arathi Highlands (26.8, 64.4). Confirm the offer before accepting.

step "COMPLETE The Syndicate Sting"
  label: cq96786c
  collect 275882 count=1 for=96786
  complete 96786
  note: Break up the secret deal, and take the object being traded to the Syndicate. Then, return to Myrokos Silentform at Ravenholdt Manor.

step "TURN IN The Syndicate Sting"
  label: cq96786t
  goto "Alterac Mountains" 84.9 80.4 radius=20 optional
  turnin 96786
  note: Myrokos Silentform in Alterac Mountains (84.9, 80.4). Check for a follow-up.
]=]},
[97022]={id=97022,class="paladin",name="Report to Danitha",level=40,races=" undead ",prev=0,live=false,group=false,others={},links={94971},zone="Undercity",npc="Garen Largo",source=[=[format 2
names
  quest 97022 "Report to Danitha"
guide spf-class-97022
title: Class / Report to Danitha (#97022)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Report to Danitha"
  label: cq97022a
  goto "Undercity" 47.6 14.8 radius=20 optional
  accept 97022
  note: Accept from Garen Largo in Undercity (47.6, 14.8). Confirm the offer before accepting.

step "COMPLETE Report to Danitha"
  label: cq97022c
  complete 97022
  note: Speak with Danitha Morr at Bandarion Keep.

step "TURN IN Report to Danitha"
  label: cq97022t
  goto "Tirisfal Glades" 22.1 44.7 radius=20 optional
  turnin 97022
  note: Danitha Morr in Tirisfal Glades (22.1, 44.7). Check for a follow-up.
]=]},
[97179]={id=97179,class="paladin",name="Collection of Goods",level=60,races=" undead ",prev=0,live=true,group=true,others={},links={},zone="Hillsbrad Foothills",npc="Ott",source=[=[format 2
names
  quest 97179 "Collection of Goods"
guide spf-class-97179
title: Class / Collection of Goods (#97179)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Collection of Goods"
  label: cq97179a
  goto "Hillsbrad Foothills" 60.4 26.0 radius=20 optional
  accept 97179
  note: Accept from Ott in Hillsbrad Foothills (60.4, 26.0). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Collection of Goods"
  label: cq97179c
  collect 13180 count=5 for=97179
  collect 8836 count=10 for=97179
  collect 14047 count=40 for=97179
  collect 12360 count=6 for=97179
  complete 97179
  note: Group, elite or instance quest. Bring 40 Runecloth, 6 Arcanite Bars, 10 Arthas' Tears, 5 Stratholme Holy Water vials, and 150 gold to Ott in Hillsbrad Foothills.

step "TURN IN Collection of Goods"
  label: cq97179t
  goto "Hillsbrad Foothills" 60.4 26.2 radius=20 optional
  turnin 97179
  note: Ott in Hillsbrad Foothills (60.4, 26.2). Check for a follow-up.
]=]},
[97180]={id=97180,class="paladin",name="Ott's Finest Work",level=0,races="  ",prev=0,live=true,group=false,others={},links={97182},zone="",npc="Ott",source=[=[format 2
names
  quest 97180 "Ott's Finest Work"
guide spf-class-97180
title: Class / Ott's Finest Work (#97180)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Ott's Finest Work"
  label: cq97180a
  accept 97180
  note: Accept from Ott. Confirm the offer before accepting.

step "COMPLETE Ott's Finest Work"
  label: cq97180c
  complete 97180
  note: Take the Arcanite Barding to Danitha Morr at Bandarion Keep for inspection.  Quest item #18753.

step "TURN IN Ott's Finest Work"
  label: cq97180t
  turnin 97180
  note: Danitha Morr. Check for a follow-up.
]=]},
[97182]={id=97182,class="paladin",name="An Offering of Vengeance",level=0,races="  ",prev=97180,live=true,group=true,others={},links={97183},zone="",npc="Danitha Morr",source=[=[format 2
names
  quest 97182 "An Offering of Vengeance"
guide spf-class-97182
title: Class / An Offering of Vengeance (#97182)
group: Optional class quests
games: forever
version: 1

step "ACCEPT An Offering of Vengeance"
  label: cq97182a
  accept 97182
  note: Accept from Danitha Morr. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE An Offering of Vengeance"
  label: cq97182c
  collect 18775 count=1 for=97182
  complete 97182
  note: Group, elite or instance quest. Acquire special horse feed used for feeding a spirit horse. Nathanos Blightcaller in Eastern Plaguelands may be able to provide such a feed. Travel to the Dire Maul in Feralas and slay Tendris Warpwood. Doing so will free the Ancient Equine Spirit. Feed it the special horse feed to soothe it. Lastly, give it the Arcanite Barding and hope that it is willing to provide the needed blessing.  Quest item #18753.

step "TURN IN An Offering of Vengeance"
  label: cq97182t
  turnin 97182
  note: Ancient Equine Spirit. Check for a follow-up.
]=]},
[97183]={id=97183,class="paladin",name="Blessed Arcanite Barding",level=0,races="  ",prev=97182,live=true,group=false,others={},links={97184},zone="",npc="Ancient Equine Spirit",source=[=[format 2
names
  quest 97183 "Blessed Arcanite Barding"
guide spf-class-97183
title: Class / Blessed Arcanite Barding (#97183)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Blessed Arcanite Barding"
  label: cq97183a
  accept 97183
  note: Accept from Ancient Equine Spirit. Confirm the offer before accepting.

step "COMPLETE Blessed Arcanite Barding"
  label: cq97183c
  complete 97183
  note: Return with the Blessed Arcanite Barding to Danitha Morr at Bandarion Keep in Tirisfal Glades.  Quest item #18792.

step "TURN IN Blessed Arcanite Barding"
  label: cq97183t
  turnin 97183
  note: Danitha Morr. Check for a follow-up.
]=]},
[97184]={id=97184,class="paladin",name="The Divination Scryer",level=0,races="  ",prev=97183,live=true,group=false,others={},links={97185},zone="",npc="Danitha Morr",source=[=[format 2
names
  quest 97184 "The Divination Scryer"
guide spf-class-97184
title: Class / The Divination Scryer (#97184)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Divination Scryer"
  label: cq97184a
  accept 97184
  note: Accept from Danitha Morr. Confirm the offer before accepting.

step "COMPLETE The Divination Scryer"
  label: cq97184c
  collect 12800 count=1 for=97184
  collect 18335 count=1 for=97184
  complete 97184
  note: Bring an Azerothian Diamond and a Pristine Black Diamond to Danitha Morr at Bandarion Keep in Tirisfal Glades.

step "TURN IN The Divination Scryer"
  label: cq97184t
  turnin 97184
  note: Danitha Morr. Check for a follow-up.
]=]},
[97185]={id=97185,class="paladin",name="Justice and Retribution",level=0,races="  ",prev=97184,live=true,group=true,others={},links={},zone="",npc="Danitha Morr",source=[=[format 2
names
  quest 97185 "Justice and Retribution"
guide spf-class-97185
title: Class / Justice and Retribution (#97185)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Justice and Retribution"
  label: cq97185a
  accept 97185
  note: Accept from Danitha Morr. Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE Justice and Retribution"
  label: cq97185c
  collect 276783 count=1 for=97185
  collect 18792 count=1 for=97185
  complete 97185
  note: Group, elite or instance quest. Use the Divination Scryer in the heart of the Great Ossuary's basement in the Scholomance. Doing so will bring forth the spirits you must judge. Defeating these spirits will summon forth Death Knight Darkreaver. Defeat him and reclaim the lost soul of the fallen charger. Give the Spirit of Retribution and the Blessed Enchanted Barding to Darkreaver's Fallen Charger.  Quest item #276785.

step "TURN IN Justice and Retribution"
  label: cq97185t
  turnin 97185
  note: Darkreaver's Fallen Charger. Check for a follow-up.
]=]},
[97186]={id=97186,class="paladin",name="Manna-Enriched Horse Feed",level=0,races="  ",prev=-97182,live=true,group=false,others={},links={},zone="",npc="Nathanos Blightcaller",source=[=[format 2
names
  quest 97186 "Manna-Enriched Horse Feed"
guide spf-class-97186
title: Class / Manna-Enriched Horse Feed (#97186)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Manna-Enriched Horse Feed"
  label: cq97186a
  accept 97186
  note: Accept from Nathanos Blightcaller. Confirm the offer before accepting.

step "COMPLETE Manna-Enriched Horse Feed"
  label: cq97186c
  collect 13724 count=20 for=97186
  complete 97186
  note: Retrieve 20 Enriched Manna Biscuits for Nathanos Blightcaller in Eastern Plaguelands. The Argent Dawn is known as the sole purveyor of the biscuits. You'll also need to provide Blightcaller with 50 gold for his time.

step "TURN IN Manna-Enriched Horse Feed"
  label: cq97186t
  turnin 97186
  note: Nathanos Blightcaller. Check for a follow-up.
]=]},
[97243]={id=97243,class="shaman",name="Call of Fire",level=10,races=" skyborneH ",prev=0,live=false,group=false,others={1524},links={97244,97245},zone="Zephras Isle",npc="Sessaria Skystride",source=[=[format 2
names
  quest 97243 "Call of Fire"
guide spf-class-97243
title: Class / Call of Fire (#97243)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq97243a
  goto "Zephras Isle" 58.2 78.4 radius=20 optional
  accept 97243
  note: Accept from Sessaria Skystride in Zephras Isle (58.2, 78.4). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq97243c
  complete 97243
  note: Bring the Torch of Dormant Flame to Olariaan Swiftburn at the Shrine of Flames in the Gustberry Lowlands.  Quest item #6653.

step "TURN IN Call of Fire"
  label: cq97243t
  goto "Zephras Isle" 51.2 86.2 radius=20 optional
  turnin 97243
  note: Olariaan Swiftburn in Zephras Isle (51.2, 86.2). Check for a follow-up.
]=]},
[97244]={id=97244,class="shaman",name="Call of Fire",level=10,races=" skyborneH ",prev=97243,live=false,group=false,others={},links={},zone="Zephras Isle",npc="Olariaan Swiftburn",source=[=[format 2
names
  quest 97244 "Call of Fire"
guide spf-class-97244
title: Class / Call of Fire (#97244)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq97244a
  goto "Zephras Isle" 51.2 86.0 radius=20 optional
  accept 97244
  note: Accept from Olariaan Swiftburn in Zephras Isle (51.2, 86.0). Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq97244c
  goto "Zephras Isle" 64.4 64.5 radius=20 optional
  collect 277267 count=1 for=97244
  complete 97244
  note: Slay Skypriest Faladiel in the Gustberry Lowlands and collect Faladiel's Heart.

step "TURN IN Call of Fire"
  label: cq97244t
  goto "Zephras Isle" 51.2 86.2 radius=20 optional
  turnin 97244
  note: Olariaan Swiftburn in Zephras Isle (51.2, 86.2). Check for a follow-up.
]=]},
[97245]={id=97245,class="shaman",name="Call of Fire",level=10,races=" skyborneH ",prev=97243,live=false,group=false,others={},links={97257},zone="Zephras Isle",npc="Olariaan Swiftburn",source=[=[format 2
names
  quest 97245 "Call of Fire"
guide spf-class-97245
title: Class / Call of Fire (#97245)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq97245a
  goto "Zephras Isle" 51.2 86.0 radius=20 optional
  accept 97245
  note: Accept from Olariaan Swiftburn in Zephras Isle (51.2, 86.0). Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq97245c
  goto "Zephras Isle" 42.4 69.3 radius=20 optional
  collect 277269 count=1 for=97245
  complete 97245
  note: Find the home of Kuramaa in the Shen'dar Highlands, and defeat the spirit in combat. Bring Kuramaa's Mask to Olariaan Swiftburn in the Gustberry Lowlands when you are victorious.

step "TURN IN Call of Fire"
  label: cq97245t
  goto "Zephras Isle" 51.2 86.2 radius=20 optional
  turnin 97245
  note: Olariaan Swiftburn in Zephras Isle (51.2, 86.2). Check for a follow-up.
]=]},
[97257]={id=97257,class="shaman",name="Call of Fire",level=10,races=" skyborneH ",prev=97245,live=false,group=false,others={},links={},zone="Zephras Isle",npc="Olariaan Swiftburn",source=[=[format 2
names
  quest 97257 "Call of Fire"
guide spf-class-97257
title: Class / Call of Fire (#97257)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq97257a
  goto "Zephras Isle" 51.2 86.0 radius=20 optional
  accept 97257
  note: Accept from Olariaan Swiftburn in Zephras Isle (51.2, 86.0). Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq97257c
  goto "Zephras Isle" 58.3 78.8 radius=20 optional
  complete 97257
  note: Wait for Olariaan to begin the ritual at the Brazier of Offering and follow his instructions. You must deliver the Eternal Flame to Valanaar before the timer runs out. Complete the Ritual with Olariaan x1. Light the Brazier of Eternal Flame x1.  Quest item #277329.

step "TURN IN Call of Fire"
  label: cq97257t
  goto "Zephras Isle" 58.3 78.5 radius=20 optional
  turnin 97257
  note: Sessaria Skystride in Zephras Isle (58.3, 78.5). Check for a follow-up.
]=]},
[97286]={id=97286,class="mage",name="Research Access",level=0,races="  ",prev=0,live=true,group=false,others={},links={},zone="",npc="Owen Thadd / Garion Wendell",source=[=[format 2
names
  quest 97286 "Research Access"
guide spf-class-97286
title: Class / Research Access (#97286)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Research Access"
  label: cq97286a
  accept 97286
  note: Accept from Owen Thadd / Garion Wendell. Confirm the offer before accepting.

step "COMPLETE Research Access"
  label: cq97286c
  complete 97286
  note: Check the live quest text for instructions.

step "TURN IN Research Access"
  label: cq97286t
  turnin 97286
  note: Owen Thadd / Garion Wendell. Check for a follow-up.
]=]},
[98340]={id=98340,class="druid",name="The Great Cat Spirit",level=20,races=" tauren ",prev=0,live=false,group=false,others={98393},links={98341},zone="Thunder Bluff",npc="Turak Runetotem",source=[=[format 2
names
  quest 98340 "The Great Cat Spirit"
guide spf-class-98340
title: Class / The Great Cat Spirit (#98340)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Great Cat Spirit"
  label: cq98340a
  goto "Thunder Bluff" 76.4 27.6 radius=20 optional
  accept 98340
  note: Accept from Turak Runetotem in Thunder Bluff (76.4, 27.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Great Cat Spirit"
  label: cq98340c
  complete 98340
  note: Speak with Dendrite Starblaze in the village of Nighthaven, Moonglade.

step "TURN IN The Great Cat Spirit"
  label: cq98340t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 98340
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[98341]={id=98341,class="druid",name="The Great Windborne Cat Spirit",level=0,races="  ",prev=98340,live=true,group=false,others={98394,98405},links={98404},zone="",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 98341 "The Great Windborne Cat Spirit"
guide spf-class-98341
title: Class / The Great Windborne Cat Spirit (#98341)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Great Windborne Cat Spirit"
  label: cq98341a
  accept 98341
  note: Accept from Dendrite Starblaze. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Great Windborne Cat Spirit"
  label: cq98341c
  complete 98341
  note: Seek out the Avatar of Saeyleenan in the southern part Moonglade and learn what it has to share with you about the nature of the windborne cat.

step "TURN IN The Great Windborne Cat Spirit"
  label: cq98341t
  turnin 98341
  note: Avatar of Saeyleenan. Check for a follow-up.
]=]},
[98342]={id=98342,class="druid",name="The Great Cat Spirit",level=20,races=" tauren ",prev=98405,live=false,group=false,others={98396,98404},links={98739},zone="Moonglade",npc="Great Cat Spirit",source=[=[format 2
names
  quest 98342 "The Great Cat Spirit"
guide spf-class-98342
title: Class / The Great Cat Spirit (#98342)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Great Cat Spirit"
  label: cq98342a
  goto "Moonglade" 58.4 73.5 radius=20 optional
  accept 98342
  note: Accept from Great Cat Spirit in Moonglade (58.4, 73.5). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Great Cat Spirit"
  label: cq98342c
  collect 280502 count=1 for=98342
  collect 280679 count=1 for=98342
  collect 280680 count=1 for=98342
  complete 98342
  note: Recover the Relic of the Fang, Relic of the Claw, and Relic of the Silent Shadow from the Stormrage Barrow Den, and return them to the Great Cat Spirit.

step "TURN IN The Great Cat Spirit"
  label: cq98342t
  goto "Moonglade" 58.4 73.5 radius=20 optional
  turnin 98342
  note: Great Cat Spirit in Moonglade (58.4, 73.5). Check for a follow-up.
]=]},
[98362]={id=98362,class="druid",name="To Thunder Bluff",level=20,races=" tauren ",prev=0,live=true,group=false,others={98397},links={},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 98362 "To Thunder Bluff"
guide spf-class-98362
title: Class / To Thunder Bluff (#98362)
group: Optional class quests
games: forever
version: 1

step "ACCEPT To Thunder Bluff"
  label: cq98362a
  goto "Moonglade" 56.2 30.6 radius=20 optional
  accept 98362
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE To Thunder Bluff"
  label: cq98362c
  complete 98362
  note: Return to Thunder Bluff and speak with Turak Runetotem on the Elder Rise.

step "TURN IN To Thunder Bluff"
  label: cq98362t
  goto "Thunder Bluff" 76.5 27.2 radius=20 optional
  turnin 98362
  note: Turak Runetotem in Thunder Bluff (76.5, 27.2). Check for a follow-up.
]=]},
[98393]={id=98393,class="druid",name="The Great Cat Spirit",level=20,races=" nightelf ",prev=0,live=false,group=false,others={98340},links={98394},zone="Darnassus",npc="Mathrengyl Bearwalker",source=[=[format 2
names
  quest 98393 "The Great Cat Spirit"
guide spf-class-98393
title: Class / The Great Cat Spirit (#98393)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Great Cat Spirit"
  label: cq98393a
  goto "Darnassus" 35.2 8.0 radius=20 optional
  accept 98393
  note: Accept from Mathrengyl Bearwalker in Darnassus (35.2, 8.0). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Great Cat Spirit"
  label: cq98393c
  complete 98393
  note: Speak with Dendrite Starblaze in the village of Nighthaven, Moonglade.

step "TURN IN The Great Cat Spirit"
  label: cq98393t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 98393
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[98394]={id=98394,class="druid",name="The Great Cat Spirit",level=20,races=" nightelf ",prev=0,live=true,group=false,others={98341,98405},links={98396},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 98394 "The Great Cat Spirit"
guide spf-class-98394
title: Class / The Great Cat Spirit (#98394)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Great Cat Spirit"
  label: cq98394a
  goto "Moonglade" 56.2 30.6 radius=20 optional
  accept 98394
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Great Cat Spirit"
  label: cq98394c
  complete 98394
  note: Seek out the Great Cat Spirit in southern part Moonglade and learn what it has to share with you about the nature of the cat.

step "TURN IN The Great Cat Spirit"
  label: cq98394t
  goto "Moonglade" 58.4 73.5 radius=20 optional
  turnin 98394
  note: Great Cat Spirit in Moonglade (58.4, 73.5). Check for a follow-up.
]=]},
[98396]={id=98396,class="druid",name="The Great Cat Spirit",level=20,races=" nightelf ",prev=98394,live=false,group=false,others={98342,98404},links={98731},zone="Moonglade",npc="Great Cat Spirit",source=[=[format 2
names
  quest 98396 "The Great Cat Spirit"
guide spf-class-98396
title: Class / The Great Cat Spirit (#98396)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Great Cat Spirit"
  label: cq98396a
  goto "Moonglade" 58.4 73.5 radius=20 optional
  accept 98396
  note: Accept from Great Cat Spirit in Moonglade (58.4, 73.5). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Great Cat Spirit"
  label: cq98396c
  collect 280502 count=1 for=98396
  collect 280679 count=1 for=98396
  collect 280680 count=1 for=98396
  complete 98396
  note: Recover the Relic of the Fang, Relic of the Claw, and Relic of the Silent Shadow from the Stormrage Barrow Den, and return them to the Great Cat Spirit.

step "TURN IN The Great Cat Spirit"
  label: cq98396t
  goto "Moonglade" 58.4 73.5 radius=20 optional
  turnin 98396
  note: Great Cat Spirit in Moonglade (58.4, 73.5). Check for a follow-up.
]=]},
[98397]={id=98397,class="druid",name="To Darnassus",level=20,races=" nightelf ",prev=0,live=true,group=false,others={98362},links={},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 98397 "To Darnassus"
guide spf-class-98397
title: Class / To Darnassus (#98397)
group: Optional class quests
games: forever
version: 1

step "ACCEPT To Darnassus"
  label: cq98397a
  goto "Moonglade" 56.2 30.6 radius=20 optional
  accept 98397
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE To Darnassus"
  label: cq98397c
  complete 98397
  note: Return to Darnassus and speak with Mathrengyl Bearwalker in the Cenarion Enclave.

step "TURN IN To Darnassus"
  label: cq98397t
  goto "Darnassus" 35.4 8.4 radius=20 optional
  turnin 98397
  note: Mathrengyl Bearwalker in Darnassus (35.4, 8.4). Check for a follow-up.
]=]},
[98404]={id=98404,class="druid",name="The Great Windborne Cat Spirit",level=0,races="  ",prev=98341,live=true,group=false,others={98342,98396},links={98738},zone="",npc="Avatar of Saeyleenan",source=[=[format 2
names
  quest 98404 "The Great Windborne Cat Spirit"
guide spf-class-98404
title: Class / The Great Windborne Cat Spirit (#98404)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Great Windborne Cat Spirit"
  label: cq98404a
  accept 98404
  note: Accept from Avatar of Saeyleenan. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Great Windborne Cat Spirit"
  label: cq98404c
  collect 280502 count=1 for=98404
  collect 280679 count=1 for=98404
  collect 280680 count=1 for=98404
  complete 98404
  note: Recover the Relic of the Fang, Relic of the Claw, and Relic of the Silent Shadow from the Stormrage Barrow Den, and return them to the Avatar of Saeyleenan.

step "TURN IN The Great Windborne Cat Spirit"
  label: cq98404t
  turnin 98404
  note: Avatar of Saeyleenan. Check for a follow-up.
]=]},
[98405]={id=98405,class="druid",name="The Great Cat Spirit",level=20,races=" tauren ",prev=0,live=true,group=false,others={98341,98394},links={98342},zone="Moonglade",npc="Dendrite Starblaze",source=[=[format 2
names
  quest 98405 "The Great Cat Spirit"
guide spf-class-98405
title: Class / The Great Cat Spirit (#98405)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Great Cat Spirit"
  label: cq98405a
  goto "Moonglade" 56.2 30.6 radius=20 optional
  accept 98405
  note: Accept from Dendrite Starblaze in Moonglade (56.2, 30.6). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE The Great Cat Spirit"
  label: cq98405c
  complete 98405
  note: Seek out the Great Cat Spirit in southern part Moonglade and learn what it has to share with you about the nature of the cat.

step "TURN IN The Great Cat Spirit"
  label: cq98405t
  goto "Moonglade" 58.4 73.5 radius=20 optional
  turnin 98405
  note: Great Cat Spirit in Moonglade (58.4, 73.5). Check for a follow-up.
]=]},
[98517]={id=98517,class="shaman",name="Call of Fire",level=10,races=" skyborneH ",prev=0,live=false,group=false,others={},links={},zone="Thunder Bluff",npc="Beram Skychaser",source=[=[format 2
names
  quest 98517 "Call of Fire"
guide spf-class-98517
title: Class / Call of Fire (#98517)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Call of Fire"
  label: cq98517a
  goto "Thunder Bluff" 22.8 19.4 radius=20 optional
  accept 98517
  note: Accept from Beram Skychaser in Thunder Bluff (22.8, 19.4). Confirm the offer before accepting.

step "COMPLETE Call of Fire"
  label: cq98517c
  complete 98517
  note: Report to Sessaria Skystride or Aarnor Galestrike on Zephras Isle to continue your training as a Shaman. You can return to Zephras via the skycutter transport that docks in Mulgore at Skywatcher Plateau, northwest of Thunder Bluff.

step "TURN IN Call of Fire"
  label: cq98517t
  goto "Zephras Isle" 58.3 78.5 radius=20 optional
  turnin 98517
  note: Sessaria Skystride in Zephras Isle (58.3, 78.5). Check for a follow-up.
]=]},
[98574]={id=98574,class="priest",name="Hallowed Memorandum",level=1,races=" gnome ",prev=179,live=false,group=false,others={},links={},zone="Dun Morogh",npc="Sten Stoutarm",source=[=[format 2
names
  quest 98574 "Hallowed Memorandum"
guide spf-class-98574
title: Class / Hallowed Memorandum (#98574)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Hallowed Memorandum"
  label: cq98574a
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  accept 98574
  note: Accept from Sten Stoutarm in Dun Morogh (29.9, 71.2). Confirm the offer before accepting.

step "COMPLETE Hallowed Memorandum"
  label: cq98574c
  complete 98574
  note: Read the Hallowed Memorandum and speak to Branstock Khalder in Anvilmar.  Quest item #282338.

step "TURN IN Hallowed Memorandum"
  label: cq98574t
  goto "Dun Morogh" 28.6 66.4 radius=20 optional
  turnin 98574
  note: Branstock Khalder in Dun Morogh (28.6, 66.4). Check for a follow-up.
]=]},
[98575]={id=98575,class="warlock",name="Tainted Tablet",level=0,races=" troll ",prev=788,live=true,group=false,others={3090},links={},zone="",npc="Gornek",source=[=[format 2
names
  quest 98575 "Tainted Tablet"
guide spf-class-98575
title: Class / Tainted Tablet (#98575)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Tainted Tablet"
  label: cq98575a
  accept 98575
  note: Accept from Gornek. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Tainted Tablet"
  label: cq98575c
  complete 98575
  note: Read the Tainted Tablet and speak to Nartok inside the Den in the Valley of Trials.  Quest item #282346.

step "TURN IN Tainted Tablet"
  label: cq98575t
  turnin 98575
  note: Nartok. Check for a follow-up.
]=]},
[98576]={id=98576,class="mage",name="Glyphic Parchment",level=1,races=" orc ",prev=788,live=false,group=false,others={},links={},zone="Durotar",npc="Gornek",source=[=[format 2
names
  quest 98576 "Glyphic Parchment"
guide spf-class-98576
title: Class / Glyphic Parchment (#98576)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Glyphic Parchment"
  label: cq98576a
  goto "Durotar" 42.1 68.3 radius=20 optional
  accept 98576
  note: Accept from Gornek in Durotar (42.1, 68.3). Confirm the offer before accepting.

step "COMPLETE Glyphic Parchment"
  label: cq98576c
  complete 98576
  note: Read the Glyphic Parchment and speak with Mai'ah near the entrance to the Den in the Valley of Trials.  Quest item #282380.

step "TURN IN Glyphic Parchment"
  label: cq98576t
  goto "Durotar" 42.5 69.0 radius=20 optional
  turnin 98576
  note: Mai'ah in Durotar (42.5, 69.0). Check for a follow-up.
]=]},
[98581]={id=98581,class="shaman",name="Archaic Rune",level=1,races=" dwarf ",prev=179,live=false,group=false,others={},links={94373},zone="Dun Morogh",npc="Sten Stoutarm",source=[=[format 2
names
  quest 98581 "Archaic Rune"
guide spf-class-98581
title: Class / Archaic Rune (#98581)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Archaic Rune"
  label: cq98581a
  goto "Dun Morogh" 29.9 71.2 radius=20 optional
  accept 98581
  note: Accept from Sten Stoutarm in Dun Morogh (29.9, 71.2). Confirm the offer before accepting.

step "COMPLETE Archaic Rune"
  label: cq98581c
  complete 98581
  note: Read the Archaic Rune and speak to Teo Hammerstorm in Anvilmar.  Quest item #282400.

step "TURN IN Archaic Rune"
  label: cq98581t
  goto "Dun Morogh" 28.8 66.2 radius=20 optional
  turnin 98581
  note: Teo Hammerstorm in Dun Morogh (28.8, 66.2). Check for a follow-up.
]=]},
[98601]={id=98601,class="paladin",name="A Difficult Path",level=1,races=" undead ",prev=364,live=false,group=false,others={},links={90902},zone="Tirisfal Glades",npc="Shadow Priest Sarvis",source=[=[format 2
names
  quest 98601 "A Difficult Path"
guide spf-class-98601
title: Class / A Difficult Path (#98601)
group: Optional class quests
games: forever
version: 1

step "ACCEPT A Difficult Path"
  label: cq98601a
  goto "Tirisfal Glades" 30.8 66.2 radius=20 optional
  accept 98601
  note: Accept from Shadow Priest Sarvis in Tirisfal Glades (30.8, 66.2). Confirm the offer before accepting.

step "COMPLETE A Difficult Path"
  label: cq98601c
  complete 98601
  note: Read the Consecrated Scroll and speak to Aramis Hammerhand in the church in Deathknell.  Quest item #282423.

step "TURN IN A Difficult Path"
  label: cq98601t
  goto "Tirisfal Glades" 31.0 66.2 radius=20 optional
  turnin 98601
  note: Aramis Hammerhand in Tirisfal Glades (31.0, 66.2). Check for a follow-up.
]=]},
[98731]={id=98731,class="druid",name="Blessings of the Great Cat Spirit",level=20,races=" nightelf ",prev=98396,live=false,group=false,others={98738,98739},links={98397},zone="Moonglade",npc="Great Cat Spirit",source=[=[format 2
names
  quest 98731 "Blessings of the Great Cat Spirit"
guide spf-class-98731
title: Class / Blessings of the Great Cat Spirit (#98731)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Blessings of the Great Cat Spirit"
  label: cq98731a
  goto "Moonglade" 54.5 74.8 radius=20 optional
  accept 98731
  note: Accept from Great Cat Spirit in Moonglade (54.5, 74.8). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Blessings of the Great Cat Spirit"
  label: cq98731c
  complete 98731
  note: Speak to Dendrite.

step "TURN IN Blessings of the Great Cat Spirit"
  label: cq98731t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 98731
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[98738]={id=98738,class="druid",name="Blessings of the Great Windborne Cat Spirit",level=0,races="  ",prev=98404,live=true,group=false,others={98731,98739},links={},zone="",npc="Avatar of Saeyleenan",source=[=[format 2
names
  quest 98738 "Blessings of the Great Windborne Cat Spirit"
guide spf-class-98738
title: Class / Blessings of the Great Windborne Cat Spirit (#98738)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Blessings of the Great Windborne Cat Spirit"
  label: cq98738a
  accept 98738
  note: Accept from Avatar of Saeyleenan. This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Blessings of the Great Windborne Cat Spirit"
  label: cq98738c
  complete 98738
  note: Speak to Dendrite.

step "TURN IN Blessings of the Great Windborne Cat Spirit"
  label: cq98738t
  turnin 98738
  note: Dendrite Starblaze. Check for a follow-up.
]=]},
[98739]={id=98739,class="druid",name="Blessings of the Great Cat Spirit",level=20,races=" tauren ",prev=98342,live=false,group=false,others={98731,98738},links={98362},zone="Moonglade",npc="Great Cat Spirit",source=[=[format 2
names
  quest 98739 "Blessings of the Great Cat Spirit"
guide spf-class-98739
title: Class / Blessings of the Great Cat Spirit (#98739)
group: Optional class quests
games: forever
version: 1

step "ACCEPT Blessings of the Great Cat Spirit"
  label: cq98739a
  goto "Moonglade" 58.4 73.5 radius=20 optional
  accept 98739
  note: Accept from Great Cat Spirit in Moonglade (58.4, 73.5). This choice may lock other quests. Confirm the offer before accepting.

step "COMPLETE Blessings of the Great Cat Spirit"
  label: cq98739c
  complete 98739
  note: Speak to Dendrite.

step "TURN IN Blessings of the Great Cat Spirit"
  label: cq98739t
  goto "Moonglade" 56.2 30.6 radius=20 optional
  turnin 98739
  note: Dendrite Starblaze in Moonglade (56.2, 30.6). Check for a follow-up.
]=]},
[99187]={id=99187,class="paladin",name="The Reliquary of Tyr",level=50,races=" undead ",prev=0,live=true,group=true,others={},links={},zone="Tirisfal Glades",npc="Knight of Mourning",source=[=[format 2
names
  quest 99187 "The Reliquary of Tyr"
guide spf-class-99187
title: Class / The Reliquary of Tyr (#99187)
group: Optional class quests
games: forever
version: 1

step "ACCEPT The Reliquary of Tyr"
  label: cq99187a
  goto "Tirisfal Glades" 17.6 67.4 radius=20 optional
  accept 99187
  note: Accept from Knight of Mourning in Tirisfal Glades (17.6, 67.4). Group, elite or instance quest. Check requirements. Confirm the offer before accepting.

step "COMPLETE The Reliquary of Tyr"
  label: cq99187c
  collect 286415 count=1 for=99187
  complete 99187
  note: Group, elite or instance quest. Travel to Blackmaw Hold in Kalimdor, and recover the Reliquary of Tyr.

step "TURN IN The Reliquary of Tyr"
  label: cq99187t
  goto "Tirisfal Glades" 17.6 67.6 radius=20 optional
  turnin 99187
  note: Knight of Mourning in Tirisfal Glades (17.6, 67.6). Check for a follow-up.
]=]},
}
