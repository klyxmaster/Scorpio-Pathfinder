ScorpioPathfinder.LoadBundled([[
format 2
names
  quest 145 "Messenger to Darkshire"
  quest 146 "Messenger to Darkshire"
  quest 1076 "Devils in Westfall"
  quest 99267 "An Unfortunate End"
  quest 98372 "An Unfortunate End"
  quest 181 "Look to the Stars"
  quest 96138 "Merrick's Bow"
  quest 79363 "Silvia's Sword"
  quest 79362 "Grant's Shield"
  quest 1245 "The Missing Diplomat"
  quest 1244 "The Missing Diplomat"
  quest 1243 "The Missing Diplomat"
  quest 227 "Morgan Ladimore"
  quest 67 "The Legend of Stalvan"
  quest 68 "The Legend of Stalvan"
  quest 225 "The Weathered Grave"
  quest 401 "Wait for Sirra to Finish"
  quest 252 "Translation to Ello"
  zone 1436 "Westfall"
  quest 66 "The Legend of Stalvan"
  quest 245 "Eight-Legged Menaces"
  quest 177 "Look to the Stars"
  quest 175 "Look to the Stars"
  quest 174 "Look to the Stars"
  quest 251 "Translate Abercrombie's Note"
  quest 160 "Note to the Mayor"
  quest 134 "Ogre Thieves"
  quest 337 "An Old History Book"
  quest 222 "Worgen in the Woods"
  quest 221 "Worgen in the Woods"
  quest 173 "Worgen in the Woods"
  quest 58 "The Night Watch"
  quest 57 "The Night Watch"
  quest 56 "The Night Watch"
  zone 1431 "Duskwood"
  zone 1433 "Redridge Mountains"
  quest 5 "Jitters' Growling Gut"
  quest 69 "The Legend of Stalvan"
  quest 93 "Dusky Crab Cakes"
  quest 95 "Sven's Revenge"
  quest 101 "The Totem of Infliction"
  quest 133 "Ghoulish Effigy"
  quest 148 "Supplies from Darkshire"
  quest 149 "Ghost Hair Thread"
  quest 154 "Return the Comb"
  quest 156 "Gather Rot Blossoms"
  quest 157 "Deliver the Thread"
  quest 158 "Zombie Juice"
  quest 159 "Juice Delivery"
  quest 163 "Raven Hill"
  quest 164 "Deliveries to Sven"
  quest 165 "The Hermit"
  quest 223 "Worgen in the Woods"
  quest 226 "Wolves at Our Heels"
  quest 230 "Sven's Camp"
  quest 240 "Return to Jitters"
  quest 262 "The Shadowy Figure"
  quest 265 "The Shadowy Search Continues"
  quest 266 "Inquire at the Inn"
  quest 268 "Return to Sven"
  quest 323 "Proving Your Worth"
  quest 453 "Finding the Shadowy Figure"
  quest 96139 "The Valor Family"
  item 281143 "Ira's Dagger"
  item 2794 "An Old History Book"
  quest 269 "Seeking Wisdom"
  quest 96137 "Ira's Dagger"

guide a-16-duskwood
title: Chapter 16: Duskwood (27-31)
group: Scorpio Leveling
games: classic, forever
faction: alliance
levels: 27-31
version: 13
next: a-17-stranglethorn

step "GO TO Take the south road out of Lakeshire through the pass into Duskwood (Redridge Mountains 17.0, 70.0)."
  label: book0714
  goto "Redridge Mountains" 17.0 70.0 radius=20

step "Follow the road south into Duskwood." when zone is "Redridge Mountains"
  label: cp08_duskwood_enter
  enter "Duskwood"

step "TAKE FP Felicia Maline, Darkshire (if you skipped the Chapter 7 detour) (77.5, 44.3)."
  label: book0715
  goto "Duskwood" 77.5 44.3 radius=20 optional
  taxi "Darkshire"

step "SET HEARTH Make Darkshire your home with Innkeeper Trelayne (73.9, 44.4)."
  label: book0716
  goto "Duskwood" 73.9 44.4 radius=20
  hearth set="Darkshire"

step "TURN IN [Messenger to Darkshire] to Lord Ello Ebonlocke." when quest 145 is active
  label: cp126_messenger_ello
  goto "Duskwood" 71.9 46.4 radius=20 optional
  turnin 145

step "ACCEPT [Messenger to Darkshire] from Lord Ello Ebonlocke." when level >= 18 and quest 145 is completed and quest 146 is not active and quest 146 is not completed
  label: cp126_messenger_return
  goto "Duskwood" 71.9 46.4 radius=20 optional
  accept 146
  note: Carry the report to Magistrate Solomon on the Chapter 17 Lakeshire visit.

step "TURN IN [The Missing Diplomat] to Watcher Backus." when zone is "Duskwood" and quest 1243 is active
  label: a16_d1243t
  goto "Duskwood" 74.83 44.21 radius=20 optional
  turnin 1243
  note: Watcher Backus patrols Darkshire. Look along the road near the north entrance.

step "ACCEPT [The Missing Diplomat] from Watcher Backus." when quest 1243 is completed and level >= 28 and zone is "Duskwood" and quest 1244 is not active and quest 1244 is not completed
  label: a16_d1244a
  goto "Duskwood" 74.83 44.21 radius=20 optional
  accept 1244

step "ACCEPT [The Night Watch] from Commander Althea Ebonlocke." when quest 56 is not completed and quest 56 is not active
  label: book0717
  goto "Duskwood" 73.5 46.8 radius=20 optional
  accept 56

step "ACCEPT [The Totem of Infliction] from Madame Eva." when quest 101 is not completed and quest 101 is not active
  label: book0718
  goto "Duskwood" 75.8 45.3 radius=20 optional
  accept 101

step "ACCEPT [The Legend of Stalvan] from Madame Eva." when quest 66 is not completed and quest 66 is not active
  label: cp08_stalvan_early
  goto "Duskwood" 75.8 45.3 radius=20 optional
  accept 66

step "ACCEPT [Raven Hill] from Elaine Carevin." when quest 163 is not completed and quest 163 is not active
  label: book0719
  goto "Duskwood" 75.3 48.7 radius=20 optional
  accept 163

step "ACCEPT [Deliveries to Sven] from Elaine Carevin." when quest 164 is not completed and quest 164 is not active
  label: book0720
  goto "Duskwood" 75.3 48.7 radius=20 optional
  accept 164

step "ACCEPT [The Hermit] from Elaine Carevin." when quest 165 is not completed and quest 165 is not active
  label: book0721
  goto "Duskwood" 75.3 48.7 radius=20 optional
  accept 165

step "ACCEPT [The Valor Family] from Sirra Von'Indi" when game is forever and quest 96139 is not completed and quest 96139 is not active
  label: foreverValorAccept
  optional
  goto "Duskwood" 72.6 47.6 radius=20 optional
  accept 96139

step "TURN IN [The Legend of Stalvan] to Clerk Daltry." when quest 66 is active
  label: cp08_stalvan_turn
  goto "Duskwood" 72.5 46.9 radius=20 optional
  turnin 66

step "ACCEPT [The Legend of Stalvan] from Clerk Daltry. Carry to the Old Footlocker in Moonbrook; the route detours into Westfall from Sven's Camp." when quest 66 is completed and quest 67 is not completed and quest 67 is not active
  label: cp08_stalvan_next
  goto "Duskwood" 72.5 46.9 radius=20 optional
  accept 67

step "ACCEPT [Worgen in the Woods] from Calor." when level >= 23 and quest 173 is not completed and quest 173 is not active
  label: book0722
  optional
  goto "Duskwood" 75.8 47.6 radius=20 optional
  accept 173
  note: SKIP [Look To The Stars] if you have no Bronze Tube.

step "ACCEPT [Look To The Stars] from Viktori Prism'Antras. [OPTIONAL  -  needs a Bronze Tube (engineering item: craft, buy, or Auction House)]" when (quest 174 is not completed and quest 174 is not active) and item 4371 >= 1
  label: book0723
  optional
  goto "Duskwood" 79.8 48.0 radius=20 optional
  accept 174

step "TURN IN [Look To The Stars] to Viktori Prism'Antras. [OPTIONAL]" when (quest 174 is active) and quest 174 is complete
  label: book0724
  optional
  goto "Duskwood" 79.8 48.0 radius=20 optional
  turnin 174

step "ACCEPT [Look To The Stars] from Viktori Prism'Antras. [OPTIONAL]" when (quest 175 is not completed and quest 175 is not active) and quest 174 is completed
  label: book0725
  optional
  goto "Duskwood" 79.8 48.0 radius=20 optional
  accept 175

step "TURN IN [Look To The Stars] to Blind Mary. [OPTIONAL]" when (quest 175 is active) and quest 175 is complete
  label: book0729
  optional
  goto "Duskwood" 82.0 59.1 radius=20 optional
  turnin 175

step "ACCEPT [Look To The Stars] from Blind Mary. [OPTIONAL]" when (quest 177 is not completed and quest 177 is not active) and quest 175 is completed
  label: book0730
  optional
  goto "Duskwood" 82.0 59.1 radius=20 optional
  accept 177

step "Complete The Night Watch" when (quest 56 is active)
  label: grouped_book0726
  goto "Duskwood" 79.3 70.5 radius=20 optional when quest 56 is active
  complete 56 objective=1 when quest 56 is active
  > Kill 8 Skeletal Warriors.
  complete 56 objective=2 when quest 56 is active
  > Kill 6 Skeletal Mages.
  goto "Duskwood" 79.5 71.1 radius=20 optional when quest 56 is active

step "KILL Skeletal Warrior / Skeletal Mage / Skeletal Horror around (79.3, 70.5) until you have 10 Skeleton Finger for [The Totem of Infliction]." when quest 101 is active and quest 101 is not complete
  label: book0728
  goto "Duskwood" 79.3 70.5 radius=20 optional
  complete 101 objective="Skeleton Finger"

step "KILL Insane Ghoul around (81.2, 71.5) until you have 1 Mary's Looking Glass for [Look To The Stars]. [OPTIONAL]" when quest 177 is active and quest 177 is not complete
  label: book0731
  optional
  goto "Duskwood" 81.2 71.5 radius=20 optional
  complete 177 objective=1

step "Hunt Lost Knights for [Grant's Shield]." when game is forever and level >= 18 and quest 79362 is not active and quest 79362 is not completed and item 281147 < 1
  label: a16_hunt79362
  goto "Duskwood" 77.9 68.63 radius=20 optional
  collect 281147 count=1

step "Use [Grant's Shield] to start the quest." when game is forever and level >= 18 and quest 79362 is not active and quest 79362 is not completed and item 281147 >= 1
  label: a16_use79362
  use 281147
  accept 79362

step "Finish the objectives for [Grant's Shield]." when (quest 79362 is active and quest 79362 is not complete)
  label: a16_finish79362
  goto "Duskwood" 80.69 59.79 radius=20 optional
  complete 79362 objective=1
  > Collect 1 Grant's Mace.

step "TURN IN [Look To The Stars] to Viktori Prism'Antras. [OPTIONAL]" when (quest 177 is active) and quest 177 is complete
  label: book0734
  optional
  goto "Duskwood" 79.8 48.0 radius=20 optional
  turnin 177

step "ACCEPT [Look to the Stars] from Viktori Prism'Antras." when level >= 20 and quest 177 is completed and quest 181 is not active and quest 181 is not completed
  label: a16_monocle_pick
  goto "Duskwood" 79.81 48.02 radius=20 optional
  accept 181

step "TURN IN [The Night Watch] to Commander Althea Ebonlocke." when (quest 56 is active) and quest 56 is complete
  label: book0732
  goto "Duskwood" 73.5 46.8 radius=20 optional
  turnin 56

step "ACCEPT [The Night Watch] from Commander Althea Ebonlocke." when (quest 57 is not completed and quest 57 is not active) and quest 56 is completed
  label: book0733
  goto "Duskwood" 73.5 46.8 radius=20 optional
  accept 57

step "KILL 6 Nightbane Shadow Weaver around (64.7, 70.4) for [Worgen in the Woods]." when quest 173 is active and quest 173 is not complete
  label: cp08_worgen_early
  goto "Duskwood" 64.7 70.4 radius=20 optional
  complete 173

step "Hunt the roaming Lost Stalker for Ira's Dagger." when game is forever and level >= 18 and quest 96137 is not active and quest 96137 is not completed and item 281143 < 1
  label: find96137
  goto "Duskwood" 54.0 63.0 radius=20 optional
  optional
  collect 281143 count=1
  note: Check the road from 57.7, 59.4 toward 52, 60. A night sighting is reported. If missing, skip both starter steps and retry on your next crossing.

step "Use the item to ACCEPT [Ira's Dagger]." when game is forever and level >= 18 and quest 96137 is not active and quest 96137 is not completed and item 281143 >= 1
  label: use96137
  use 281143
  accept 96137

step "Kill 7 Black Ravagers along the road." when game is forever and quest 96137 is active and quest 96137 is not complete
  label: do961372
  goto "Duskwood" 52.7 63.2 radius=20 optional
  complete 96137 objective=2
  note: Continue west toward 48.6, 61.5. Kill Young Black Ravagers too.

step "Kill 10 Young Black Ravagers." when game is forever and quest 96137 is active and quest 96137 is not complete
  label: do961371
  goto "Duskwood" 48.8 65.1 radius=20 optional
  complete 96137 objective=1

step "Hunt Lost Defenders for [Silvia's Sword]." when game is forever and level >= 18 and quest 79363 is not active and quest 79363 is not completed and item 281145 < 1
  label: a16_hunt79363
  goto "Duskwood" 49.88 77.91 radius=20 optional
  collect 281145 count=1

step "Use [Silvia's Sword] to start the quest." when game is forever and level >= 18 and quest 79363 is not active and quest 79363 is not completed and item 281145 >= 1
  label: a16_use79363
  use 281145
  accept 79363

step "Finish the objectives for [Silvia's Sword]." when (quest 79363 is active and quest 79363 is not complete)
  label: a16_finish79363
  goto "Duskwood" 49.58 76.14 radius=20 optional
  complete 79363 objective=1
  > Defeat 7 Defias Night Blade.
  goto "Duskwood" 49.45 76.89 radius=20 optional
  complete 79363 objective=2
  > Defeat 2 Defias Enchanter.

step "ACCEPT [Eight-Legged Menaces] from Watcher Dodds." when quest 245 is not completed and quest 245 is not active
  label: book0735
  goto "Duskwood" 45.1 67.0 radius=20 optional
  accept 245

step "KILL 15 Pygmy Venom Web Spider around (10.5, 56.7) for [Eight-Legged Menaces]." when quest 245 is active
  label: book0736
  goto "Duskwood" 10.5 56.7 radius=20 optional
  complete 245

step "KILL Pygmy Venom Web Spider / Green Recluse / Venom Web Spider around (10.5, 56.7) until you have 5 Vial of Spider Venom for [The Totem of Infliction]." when quest 101 is active and quest 101 is not complete
  label: book0737
  goto "Duskwood" 10.5 56.7 radius=20 optional
  note: Keep six Gooey Spider Legs from these kills for Dusky Crab Cakes; the legs are ordinary loot and can be collected before accepting the quest.
  complete 101 objective="Vial of Spider Venom"

step "TURN IN [Raven Hill] to Jitters." when quest 163 is active
  label: book0738
  goto "Duskwood" 18.4 56.4 radius=20 optional
  turnin 163

step "COMPLETE [The Valor Family] at Raven Hill" when game is forever and quest 96139 is active and quest 96139 is not complete
  label: foreverValorObjective
  goto "Duskwood" 21.1 55.6 radius=20 optional
  complete 96139
  note: Search for the Valor family relic while doing the Raven Hill quests.

step "ACCEPT [Jitters' Growling Gut] from Jitters." when quest 5 is not completed and quest 5 is not active
  label: book0739
  goto "Duskwood" 18.4 56.4 radius=20 optional
  accept 5

step "Complete The Night Watch" when (quest 57 is active)
  label: grouped_book0740
  goto "Duskwood" 19.7 44.4 radius=20 optional when quest 57 is active
  complete 57 objective=1 when quest 57 is active
  > Kill 15 Skeletal Fiends.
  complete 57 objective=2 when quest 57 is active
  > Kill 15 Skeletal Horrors.
  goto "Duskwood" 19.5 46.0 radius=20 optional when quest 57 is active

step "KILL Flesh Eater / Rotted One / Plague Spreader around (23.6, 36.7) until you have 10 Ghoul Fang for [The Totem of Infliction]." when quest 101 is active and quest 101 is not complete
  label: book0742
  goto "Duskwood" 23.6 36.7 radius=20 optional
  complete 101 objective="Ghoul Fang"
  note: Hunt the eastern cemetery edge; avoid Mor'Ladim, the roaming elite.

step "TURN IN [Deliveries to Sven] to Sven Yorgen." when quest 164 is active
  label: book0743
  goto "Duskwood" 7.8 34.1 radius=20 optional
  turnin 164

step "ACCEPT [Sven's Revenge] from Sven Yorgen." when quest 95 is not completed and quest 95 is not active
  label: book0744
  goto "Duskwood" 7.8 34.1 radius=20 optional
  accept 95

step "ACCEPT [Wolves at Our Heels] from Lars." when quest 226 is not completed and quest 226 is not active
  label: book0745
  goto "Duskwood" 7.7 33.2 radius=20 optional
  accept 226

step "Complete Wolves at Our Heels" when (quest 226 is active)
  label: grouped_book0746
  goto "Duskwood" 24.0 26.0 radius=20 optional when quest 226 is active
  complete 226 objective=1 when quest 226 is active
  > KILL 12 Starving Dire Wolf.
  goto "Duskwood" 19.9 27.2 radius=20 optional when quest 226 is active
  complete 226 objective=2 when quest 226 is active
  > KILL 8 Rabid Dire Wolf.

step "ACCEPT [The Weathered Grave] from the weathered grave east of Sven's Camp." when level >= 28 and quest 225 is not completed and quest 225 is not active
  label: cp08_grave_early
  goto "Duskwood" 17.72 29.08 radius=20 optional
  accept 225
  note: Take the inscription to Sirra in Darkshire.

step "TURN IN [Wolves at Our Heels] to Lars." when (quest 226 is active) and quest 226 is complete
  label: book0748
  goto "Duskwood" 7.7 33.2 radius=20 optional
  turnin 226

step "TURN IN [The Hermit] to Abercrombie." when quest 165 is active
  label: book0749
  goto "Duskwood" 28.1 31.5 radius=20 optional
  turnin 165

step "ACCEPT [Supplies from Darkshire] from Abercrombie." when (quest 148 is not completed and quest 148 is not active) and quest 165 is completed
  label: book0750
  goto "Duskwood" 28.1 31.5 radius=20 optional
  accept 148
  note: If you pass a fallen Night Watch Guard, inspect the body for [An Unfortunate End] and a Night Watchman’s Torch. This encounter can be absent. Continue on the road after checking.

step "Inspect a fallen Night Watch Guard if one is present near Raven Hill." when game is forever and quest 98372 is not active and quest 98372 is not completed and item 280612 < 1
  label: spf17_raven_watch
  complete-with: next
  accept 98372
  note: The body can appear at different sites. If you see it, take the torch and finish the interaction at the body. Continue if the road is clear.

step "Finish [An Unfortunate End] at the fallen Night Watch Guard." when game is forever and quest 98372 is active
  label: spf17_raven_torch
  turnin 98372

step "Finish the Night Watch Guard’s replacement torch offer if you accepted it." when game is forever and quest 99267 is active
  label: spf17_raven_replacement
  turnin 99267

step "Open the Defias Strongbox in the house at Addle's Stead." when (quest 1244 is active and quest 1244 is not complete) and zone is "Duskwood"
  label: a16_docket
  goto "Duskwood" 23.97 72 radius=20 optional
  complete 1244 objective=1
  note: Approach the farmhouse along its path and clear the doorway first.

step "TURN IN [Sven's Revenge] at Mound of loose dirt." when quest 95 is active
  label: book0751
  goto "Duskwood" 49.9 77.7 radius=20 optional
  turnin 95

step "ACCEPT [Sven's Camp] from Mound of loose dirt." when (quest 230 is not completed and quest 230 is not active) and quest 95 is completed
  label: book0752
  goto "Duskwood" 49.9 77.7 radius=20 optional
  accept 230

step "TURN IN [Eight-Legged Menaces] to Watcher Dodds." when (quest 245 is active) and quest 245 is complete
  label: book0753
  goto "Duskwood" 45.1 67.0 radius=20 optional
  turnin 245

step "TURN IN [The Night Watch] to Commander Althea Ebonlocke." when (quest 57 is active) and quest 57 is complete
  label: book0754
  goto "Duskwood" 73.5 46.8 radius=20 optional
  turnin 57

step "ACCEPT [The Night Watch] from Commander Althea Ebonlocke." when (quest 58 is not completed and quest 58 is not active) and quest 57 is completed
  label: book0755
  goto "Duskwood" 73.5 46.8 radius=20 optional
  accept 58

step "TURN IN [The Missing Diplomat] to Watcher Backus." when quest 1244 is complete and zone is "Duskwood" and quest 1244 is active
  label: a16_d1244t
  goto "Duskwood" 74.83 44.21 radius=20 optional
  turnin 1244

step "ACCEPT [The Missing Diplomat] from Watcher Backus." when quest 1244 is completed and zone is "Duskwood" and quest 1245 is not active and quest 1245 is not completed
  label: a16_d1245a
  goto "Duskwood" 74.83 44.21 radius=20 optional
  accept 1245

step "TURN IN [Ira's Dagger] to Sirra Von'Indi." when game is forever and quest 96137 is active and quest 96137 is complete
  label: give96137
  goto "Duskwood" 72.6 47.6 radius=20 optional
  turnin 96137

step "TURN IN [Silvia's Sword] to Sirra Von'Indi." when game is forever and quest 79363 is complete and quest 79363 is active
  label: a16_sirra79363
  goto "Duskwood" 72.62 47.63 radius=20 optional
  turnin 79363

step "TURN IN [Grant's Shield] to Sirra Von'Indi." when game is forever and quest 79362 is complete and quest 79362 is active
  label: a16_sirra79362
  goto "Duskwood" 72.62 47.63 radius=20 optional
  turnin 79362

step "TURN IN [The Valor Family] to Sirra Von'Indi" when game is forever and quest 96139 is active and quest 96139 is complete
  label: foreverValorTurn
  optional
  goto "Duskwood" 72.6 47.6 radius=20 optional
  turnin 96139

step "TURN IN [The Totem of Infliction] to Madame Eva." when (quest 101 is active) and quest 101 is complete
  label: book0756
  goto "Duskwood" 75.8 45.3 radius=20 optional
  turnin 101

step "TURN IN [Supplies from Darkshire] to Madame Eva." when quest 148 is active
  label: book0757
  goto "Duskwood" 75.8 45.3 radius=20 optional
  turnin 148

step "ACCEPT [Ghost Hair Thread] from Madame Eva." when (quest 149 is not completed and quest 149 is not active) and quest 148 is completed
  label: book0758
  goto "Duskwood" 75.8 45.3 radius=20 optional
  accept 149

step "TURN IN [Jitters' Growling Gut] to Chef Grual." when quest 5 is active
  label: book0759
  goto "Duskwood" 73.9 43.5 radius=20 optional
  turnin 5

step "ACCEPT [Dusky Crab Cakes] from Chef Grual." when (quest 93 is not completed and quest 93 is not active) and quest 5 is completed
  label: book0760
  goto "Duskwood" 73.9 43.5 radius=20 optional
  accept 93

step "TURN IN [Worgen in the Woods] to Calor." when (quest 173 is active) and quest 173 is complete
  label: cp08_worgen_turn
  goto "Duskwood" 75.8 47.6 radius=20 optional
  turnin 173

step "ACCEPT [Worgen in the Woods] from Calor." when (quest 221 is not completed and quest 221 is not active) and quest 173 is completed
  label: cp08_worgen_next
  goto "Duskwood" 75.8 47.6 radius=20 optional
  accept 221

step "TURN IN [Ghost Hair Thread] to Blind Mary." when quest 149 is active
  label: book0761
  goto "Duskwood" 82.0 59.1 radius=20 optional
  turnin 149

step "ACCEPT [Return the Comb] from Blind Mary." when (quest 154 is not completed and quest 154 is not active) and quest 149 is completed
  label: book0762
  goto "Duskwood" 82.0 59.1 radius=20 optional
  accept 154

step "KILL 6 Nightbane Shadow Weaver around (64.7, 70.4) for [Worgen in the Woods]." when quest 173 is active and quest 173 is not complete
  label: book0763
  goto "Duskwood" 64.7 70.4 radius=20 optional
  complete 173

step "TURN IN [Return the Comb] to Madame Eva." when quest 154 is active
  label: book0764
  goto "Duskwood" 75.8 45.3 radius=20 optional
  turnin 154

step "ACCEPT [Deliver the Thread] from Madame Eva." when (quest 157 is not completed and quest 157 is not active) and quest 154 is completed
  label: book0765
  goto "Duskwood" 75.8 45.3 radius=20 optional
  accept 157

step "ACCEPT [The Legend of Stalvan] from Madame Eva." when quest 66 is not completed and quest 66 is not active
  label: book0768
  goto "Duskwood" 75.8 45.3 radius=20 optional
  accept 66

step "TURN IN [Worgen in the Woods] to Calor." when (quest 173 is active) and quest 173 is complete
  label: book0766
  goto "Duskwood" 75.8 47.6 radius=20 optional
  turnin 173

step "ACCEPT [Worgen in the Woods] from Calor." when (quest 221 is not completed and quest 221 is not active) and quest 173 is completed
  label: book0767
  goto "Duskwood" 75.8 47.6 radius=20 optional
  accept 221

step "TURN IN [The Legend of Stalvan] to Clerk Daltry." when quest 66 is active
  label: book0769
  goto "Duskwood" 72.5 46.9 radius=20 optional
  turnin 66

step "ACCEPT [The Legend of Stalvan] from Clerk Daltry. Carry to the Old Footlocker in Moonbrook; the route detours into Westfall from Sven's Camp." when quest 66 is completed and quest 67 is not completed and quest 67 is not active
  label: book0770
  goto "Duskwood" 72.5 46.9 radius=20 optional
  accept 67

step "KILL spiders only if needed to finish 6 Gooey Spider Legs for [Dusky Crab Cakes]." when quest 93 is active and quest 93 is not complete
  label: book0771
  goto "Duskwood" 10.5 56.7 radius=20 optional
  note: If you already have six legs, continue directly to Sven; otherwise finish the legs while traveling west.
  complete 93

step "TURN IN [Sven's Camp] to Sven Yorgen." when quest 230 is active
  label: book0772
  goto "Duskwood" 7.8 34.1 radius=20 optional
  turnin 230

step "ACCEPT [The Shadowy Figure] from Sven Yorgen." when (quest 262 is not completed and quest 262 is not active) and quest 230 is completed
  label: book0773
  goto "Duskwood" 7.8 34.1 radius=20 optional
  accept 262

step "Leave Duskwood west along the road into Westfall." when quest 67 is active or (quest 1076 is active and quest 1076 is not complete)
  label: spf16_stalvan_west
  goto "Westfall" 70.41 73.93 radius=20
  note: Follow the road west from the Sven's Camp area into Westfall's Dagger Hills.

step "TURN IN [The Legend of Stalvan] at the Old Footlocker in Moonbrook." when quest 67 is active
  label: spf16_67_turnin
  goto "Westfall" 41.51 66.73 radius=20 optional
  turnin 67
  note: The footlocker is inside a Moonbrook building. Opening it spawns an attacker; be at full health.

step "ACCEPT [The Legend of Stalvan] from the Old Footlocker." when quest 67 is completed and quest 68 is not completed and quest 68 is not active
  label: spf16_68_accept
  goto "Westfall" 41.51 66.73 radius=20 optional
  accept 68

step "KILL Dust Devils for one Dust Devil Debris, searching the fields around Alexston Farmstead in western Westfall. [OPTIONAL]" when zone is "Westfall" and quest 1076 is active and quest 1076 is not complete
  label: cp08_dust_devil_recovery
  optional
  goto "Westfall" 36 53 radius=20 optional
  complete 1076

step "Return east along the road into Duskwood." when zone is "Westfall"
  label: spf16_stalvan_return
  goto "Westfall" 70.41 73.93 radius=20
  enter "Duskwood"
  note: Retrace the road east, then continue to Abercrombie's hut.

step "TURN IN [Deliver the Thread] to Abercrombie." when quest 157 is active
  label: book0774
  goto "Duskwood" 28.1 31.5 radius=20 optional
  turnin 157

step "ACCEPT [An Old History Book] from the book in your bags. Carry to Stormwind Keep in Chapter 17." when level >= 20 and item 2794 >= 1 and quest 337 is not completed and quest 337 is not active
  label: cp08_history_early
  use 2794
  accept 337

step "ACCEPT [Zombie Juice] from Abercrombie." when (quest 158 is not completed and quest 158 is not active) and quest 157 is completed
  label: book0775
  goto "Duskwood" 28.1 31.5 radius=20 optional
  accept 158

step "KILL 12 Nightbane Dark Runner around (62.6, 43.2) for [Worgen in the Woods]." when quest 221 is active
  label: book0777
  goto "Duskwood" 62.6 43.2 radius=20 optional
  note: Loot all worgen for An Old History Book. If it drops, use it immediately to accept quest 337 and carry it to Stormwind.
  complete 221

step "TURN IN [Zombie Juice] to Tavernkeep Smitts." when quest 158 is active
  label: book0779
  goto "Duskwood" 73.8 44.5 radius=20 optional
  turnin 158

step "ACCEPT [Gather Rot Blossoms] from Tavernkeep Smitts." when (quest 156 is not completed and quest 156 is not active) and quest 158 is completed
  label: book0780
  goto "Duskwood" 73.8 44.5 radius=20 optional
  accept 156

step "TURN IN [The Shadowy Figure] to Madame Eva." when quest 262 is active
  label: book0781
  goto "Duskwood" 75.8 45.3 radius=20 optional
  turnin 262

step "ACCEPT [The Shadowy Search Continues] from Madame Eva." when (quest 265 is not completed and quest 265 is not active) and quest 262 is completed
  label: book0782
  goto "Duskwood" 75.8 45.3 radius=20 optional
  accept 265

step "TURN IN [The Legend of Stalvan] to Clerk Daltry." when quest 68 is active
  label: spf16_68_turnin
  goto "Duskwood" 72.52 46.85 radius=20 optional
  turnin 68

step "ACCEPT [The Legend of Stalvan] from Clerk Daltry. Carry to Innkeeper Farley in Goldshire (Chapter 17 Stormwind trip)." when quest 68 is completed and quest 69 is not completed and quest 69 is not active
  label: spf16_69_accept
  goto "Duskwood" 72.52 46.85 radius=20 optional
  accept 69

step "TURN IN [The Shadowy Search Continues] to Clerk Daltry." when quest 265 is active
  label: book0783
  goto "Duskwood" 72.5 46.9 radius=20 optional
  turnin 265

step "ACCEPT [Inquire at the Inn] from Clerk Daltry." when (quest 266 is not completed and quest 266 is not active) and quest 265 is completed
  label: book0784
  goto "Duskwood" 72.5 46.9 radius=20 optional
  accept 266

step "TURN IN [Inquire at the Inn] to Tavernkeep Smitts." when quest 266 is active
  label: book0785
  goto "Duskwood" 73.8 44.5 radius=20 optional
  turnin 266

step "ACCEPT [Finding the Shadowy Figure] from Tavernkeep Smitts." when (quest 453 is not completed and quest 453 is not active) and quest 266 is completed
  label: book0786
  goto "Duskwood" 73.8 44.5 radius=20 optional
  accept 453

step "TURN IN [Dusky Crab Cakes] to Chef Grual." when (quest 93 is active) and quest 93 is complete
  label: book0787
  goto "Duskwood" 73.9 43.5 radius=20 optional
  turnin 93

step "ACCEPT [Return to Jitters] from Chef Grual." when (quest 240 is not completed and quest 240 is not active) and quest 93 is completed
  label: book0788
  goto "Duskwood" 73.9 43.5 radius=20 optional
  accept 240

step "TURN IN [Worgen in the Woods] to Calor." when (quest 221 is active) and quest 221 is complete
  label: book0789
  goto "Duskwood" 75.8 47.6 radius=20 optional
  turnin 221

step "ACCEPT [Worgen in the Woods] from Calor. [CAREFUL  -  level 31]" when (quest 222 is not completed and quest 222 is not active) and quest 221 is completed
  label: book0790
  goto "Duskwood" 75.8 47.6 radius=20 optional
  accept 222

step "TURN IN [Finding the Shadowy Figure] to Jitters." when quest 453 is active
  label: book0794
  goto "Duskwood" 18.4 56.4 radius=20 optional
  turnin 453

step "TURN IN [Return to Jitters] to Jitters." when quest 240 is active
  label: book0795
  goto "Duskwood" 18.4 56.4 radius=20 optional
  turnin 240

step "ACCEPT [Return to Sven] from Jitters." when (quest 268 is not completed and quest 268 is not active) and quest 453 is completed
  label: book0796
  goto "Duskwood" 18.4 56.4 radius=20 optional
  accept 268

step "TURN IN [Return to Sven] to Sven Yorgen." when quest 268 is active
  label: book0797
  goto "Duskwood" 7.8 34.1 radius=20 optional
  turnin 268

step "ACCEPT [Proving Your Worth] from Sven Yorgen." when level >= 20 and (quest 323 is not completed and quest 323 is not active) and quest 268 is completed
  label: book0798
  goto "Duskwood" 7.8 34.1 radius=20 optional
  accept 323

step "Complete Proving Your Worth" when (quest 323 is active)
  label: grouped_book0799
  goto "Duskwood" 16.5 35.7 radius=20 optional when quest 323 is active
  complete 323 objective=1 when quest 323 is active
  > KILL 15 Skeletal Raider.
  goto "Duskwood" 15.8 37.2 radius=20 optional when quest 323 is active
  complete 323 objective=2 when quest 323 is active
  > KILL 3 Skeletal Healer.
  goto "Duskwood" 16.1 34.2 radius=20 optional when quest 323 is active
  complete 323 objective=3 when quest 323 is active
  > KILL 3 Skeletal Warder.

step "TURN IN [Proving Your Worth] to Sven Yorgen." when (quest 323 is active) and quest 323 is complete
  label: book0802
  goto "Duskwood" 7.8 34.1 radius=20 optional
  turnin 323

step "ACCEPT [Seeking Wisdom] from Sven Yorgen. Carry it to Bishop Farthing in Stormwind (Chapter 17)." when quest 323 is completed and quest 269 is not completed and quest 269 is not active
  label: spf16_269_accept
  goto "Duskwood" 7.8 34.1 radius=20 optional
  accept 269

step "ACCEPT [The Weathered Grave] from the weathered grave east of Sven's Camp." when level >= 28 and quest 225 is not completed and quest 225 is not active
  label: spf16_225_accept
  goto "Duskwood" 17.72 29.08 radius=20 optional
  accept 225
  note: Take the inscription to Sirra in Darkshire.

step "KILL Skeletal Fiend / Skeletal Horror around (19.7, 44.4) until you have 8 Rot Blossom for [Gather Rot Blossoms]." when quest 156 is active
  label: book0791
  goto "Duskwood" 19.7 44.4 radius=20 optional
  note: Collect the eight blossoms from Skeletal Fiends and Horrors in Raven Hill on the same westward circuit as the Sven chain.
  complete 156

step "Return to Darkshire by road or hearth if ready."
  label: book0791a
  goto "Duskwood" 73.9 44.4 radius=20

step "TURN IN [Gather Rot Blossoms] to Tavernkeep Smitts." when (quest 156 is active) and quest 156 is complete
  label: book0792
  goto "Duskwood" 73.8 44.5 radius=20 optional
  turnin 156

step "ACCEPT [Juice Delivery] from Tavernkeep Smitts." when (quest 159 is not completed and quest 159 is not active) and quest 156 is completed
  label: book0793
  goto "Duskwood" 73.8 44.5 radius=20 optional
  accept 159

step "TURN IN [Juice Delivery] to Abercrombie." when quest 159 is active
  label: book0803
  goto "Duskwood" 28.1 31.5 radius=20 optional
  turnin 159

step "ACCEPT [Ghoulish Effigy] from Abercrombie." when (quest 133 is not completed and quest 133 is not active) and quest 159 is completed
  label: book0804
  goto "Duskwood" 28.1 31.5 radius=20 optional
  accept 133

step "The Night Watch and nearby quests" when (quest 58 is active and quest 58 is not complete) or (quest 133 is active and quest 133 is not complete)
  label: grouped_book0776
  goto "Duskwood" 22.5 32.4 radius=20 optional when quest 58 is active
  complete 58 when quest 58 is active
  > KILL 20 Plague Spreader
  note: Kill the Plague Spreaders AFTER accepting Ghoulish Effigy so that the same ghouls can provide ribs; finish the remaining ribs nearby.
  goto "Duskwood" 23.6 36.7 radius=20 optional when quest 133 is active
  complete 133 when quest 133 is active
  > KILL Flesh Eater / Rotted One / Plague Spreader until you have 7 Ghoul Rib

step "TURN IN [Ghoulish Effigy] to Abercrombie." when (quest 133 is active) and quest 133 is complete
  label: book0806
  goto "Duskwood" 28.1 31.5 radius=20 optional
  turnin 133

step "ACCEPT [Ogre Thieves] from Abercrombie. [OPTIONAL  -  Abercrombie's Crate sits in the Vul'Gol ogre mound]" when (quest 134 is not completed and quest 134 is not active) and quest 133 is completed
  label: book0807
  optional
  goto "Duskwood" 28.1 31.5 radius=20 optional
  accept 134

step "LOOT 1 Abercrombie's Crate from Abercrombie's Crate around (33.4, 76.4) for [Ogre Thieves]. [OPTIONAL]" when quest 134 is active and quest 134 is not complete
  label: book0808
  optional
  goto "Duskwood" 33.4 76.4 radius=20 optional
  complete 134 objective=1

step "Hunt Lost Watchers for [Merrick's Bow]." when game is forever and level >= 18 and quest 96138 is not active and quest 96138 is not completed and item 281142 < 1
  label: a16_hunt96138
  goto "Duskwood" 35.86 72.05 radius=20 optional
  collect 281142 count=1

step "Use [Merrick's Bow] to start the quest." when game is forever and level >= 18 and quest 96138 is not active and quest 96138 is not completed and item 281142 >= 1
  label: a16_use96138
  use 281142
  accept 96138

step "Finish the objectives for [Merrick's Bow]." when (quest 96138 is active and quest 96138 is not complete)
  label: a16_finish96138
  goto "Duskwood" 33.88 75.67 radius=20 optional
  complete 96138 objective=1
  > Defeat 8 Splinter Fist Warrior.
  goto "Duskwood" 34.25 71.61 radius=20 optional
  complete 96138 objective=2
  > Defeat 4 Splinter Fist Taskmaster.

step "Use the western approach to the cave at Vul'Gol Ogre Mound." when (quest 181 is active and quest 181 is not complete)
  label: a16_ogre_entrance
  goto "Duskwood" 33.4 76.4 radius=20
  note: Pass the crate at the camp entrance. Follow the path into the ogre cave and clear the guards one at a time.
  note: A fallen Night Watch Guard may also appear near Vul’Gol. Inspect it for [An Unfortunate End] if you still need the torch.

step "Inspect a fallen Night Watch Guard if one is present near Vul’Gol." when game is forever and quest 98372 is not active and quest 98372 is not completed and item 280612 < 1
  label: spf17_vul_watch
  complete-with: next
  accept 98372
  note: The body can appear at different sites. If you see it, take the torch and finish the interaction at the body. Continue if the road is clear.

step "Finish [An Unfortunate End] at the fallen Night Watch Guard." when game is forever and quest 98372 is active
  label: spf17_vul_torch
  turnin 98372

step "Finish the Night Watch Guard’s replacement torch offer if you accepted it." when game is forever and quest 99267 is active
  label: spf17_vul_replacement
  turnin 99267

step "Defeat Zzarc'Vul and loot the Ogre's Monocle." when (quest 181 is active and quest 181 is not complete)
  label: a16_ogre_monocle
  goto "Duskwood" 37.06 79.65 radius=20 optional
  complete 181 objective=1
  note: Watch for the two ogres beside him before pulling.

step "Retrace the cave path to the ogre camp."
  label: a16_ogre_exit
  requires: a16_ogre_entrance
  goto "Duskwood" 33.4 76.4 radius=20

step "TURN IN [Ogre Thieves] to Abercrombie. [OPTIONAL]" when (quest 134 is active) and quest 134 is complete
  label: book0809
  optional
  goto "Duskwood" 28.1 31.5 radius=20 optional
  turnin 134

step "ACCEPT [Note to the Mayor] from Abercrombie." when quest 134 is completed and quest 160 is not completed and quest 160 is not active
  label: book0809a
  goto "Duskwood" 28.1 31.5 radius=20 optional
  accept 160

step "HEARTH Hearth to Darkshire."
  label: book0810
  note: Hearth if ready, otherwise return to Darkshire by road. If you completed the ogre delivery chain, turn in the note to the mayor before departing. This step completes when you arrive, whether you hearth or travel.
  goto "Duskwood" 73.5 46.8 radius=20

step "TURN IN [The Night Watch] to Commander Althea Ebonlocke." when (quest 58 is active) and quest 58 is complete
  label: book0778
  goto "Duskwood" 73.5 46.8 radius=20 optional
  turnin 58

step "TURN IN [Note to the Mayor] to Lord Ello Ebonlocke." when quest 160 is active
  label: book0810a
  goto "Duskwood" 71.9 46.4 radius=20 optional
  turnin 160

step "ACCEPT [Translate Abercrombie's Note] from Lord Ello Ebonlocke." when quest 160 is completed and quest 251 is not completed and quest 251 is not active
  label: book0810b
  goto "Duskwood" 71.9 46.4 radius=20 optional
  accept 251

step "TURN IN [Translate Abercrombie's Note] to Sirra Von'Indi at the town hall." when quest 251 is active
  label: book0810c
  goto "Duskwood" 72.4 47.0 radius=20 optional
  note: Accept and complete Wait for Sirra to Finish, then take the translated note back to Lord Ello; do not attempt the elite Bride of the Embalmer fight solo.
  turnin 251

step "TURN IN [The Weathered Grave] to Sirra Von'Indi." when quest 225 is active
  label: spf16_225_turnin
  goto "Duskwood" 72.64 47.62 radius=20 optional
  turnin 225

step "ACCEPT [Morgan Ladimore] from Sirra Von'Indi." when quest 225 is completed and level >= 28 and quest 227 is not active and quest 227 is not completed
  label: a16_ladimore_pick
  goto "Duskwood" 72.62 47.63 radius=20 optional
  accept 227

step "TURN IN [Merrick's Bow] to Sirra Von'Indi." when game is forever and quest 96138 is complete and quest 96138 is active
  label: a16_sirra96138
  goto "Duskwood" 72.62 47.63 radius=20 optional
  turnin 96138

step "ACCEPT [Wait for Sirra to Finish] from Sirra Von'Indi." when quest 251 is completed and quest 401 is not completed and quest 401 is not active
  label: spf16_401_accept
  goto "Duskwood" 72.64 47.62 radius=20 optional
  accept 401

step "TURN IN [Wait for Sirra to Finish] to Sirra Von'Indi." when quest 401 is active
  label: spf16_401_turnin
  goto "Duskwood" 72.64 47.62 radius=20 optional
  turnin 401
  note: Wait a moment for Sirra to finish the translation.

step "ACCEPT [Translation to Ello] from Sirra Von'Indi." when quest 401 is completed and quest 252 is not completed and quest 252 is not active
  label: spf16_252_accept
  goto "Duskwood" 72.64 47.62 radius=20 optional
  accept 252

step "TURN IN [Translation to Ello] to Lord Ello Ebonlocke." when quest 252 is active
  label: spf16_252_turnin
  goto "Duskwood" 71.93 46.42 radius=20 optional
  turnin 252

step "TURN IN [Morgan Ladimore] to Commander Althea Ebonlocke." when quest 227 is active
  label: a16_ladimore_return
  goto "Duskwood" 73.53 46.82 radius=20 optional
  turnin 227
  note: SKIP [Mor'Ladim]. The target is elite.

step "Complete Worgen in the Woods" when (quest 222 is active)
  label: grouped_book0811
  goto "Duskwood" 72.5 71.2 radius=20 optional when quest 222 is active
  complete 222 objective=1 when quest 222 is active
  > KILL 8 Nightbane Vile Fang.
  goto "Duskwood" 73.8 78.0 radius=20 optional when quest 222 is active
  complete 222 objective=2 when quest 222 is active
  > KILL 8 Nightbane Tainted One.

step "GRIND Nightbane Dark Runners until An Old History Book drops, unless quest 337 is already active or completed." when quest 337 is not active and quest 337 is not completed and item 2794 < 1
  label: book0813c
  goto "Duskwood" 62.6 43.2 radius=20 optional
  note: Rare quest-starting drop; do not skip due to drop rate. It may already have dropped from the other Duskwood kills. If the book is in your bags, use it instead of grinding.
  collect 2794 count=1

step "ACCEPT [An Old History Book] from the book in your bags. Carry to Stormwind Keep in Chapter 17." when level >= 20 and item 2794 >= 1 and quest 337 is not completed and quest 337 is not active
  label: book0813d
  use 2794
  accept 337

step "TURN IN [Look to the Stars] to Viktori Prism'Antras." when quest 181 is complete and quest 181 is active
  label: a16_monocle_return
  goto "Duskwood" 79.81 48.02 radius=20 optional
  turnin 181

step "TURN IN [Worgen in the Woods] to Calor." when (quest 222 is active) and quest 222 is complete
  label: book0813
  goto "Duskwood" 75.8 47.6 radius=20 optional
  turnin 222

step "ACCEPT [Worgen in the Woods] from Calor." when (quest 223 is not completed and quest 223 is not active) and quest 222 is completed
  label: book0813a
  goto "Duskwood" 75.8 47.6 radius=20 optional
  accept 223

step "TURN IN [Worgen in the Woods] to Jonathan Carevin in the building behind Calor." when quest 223 is active
  label: book0813b
  goto "Duskwood" 75.3 48.7 radius=20 optional
  turnin 223
]])
