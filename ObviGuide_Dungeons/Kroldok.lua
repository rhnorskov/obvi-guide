-- Krol'dok Stronghold (40-47): the Riverglades quests that lead to the dungeon's, for each faction.
--
-- Alliance, from Farholde Keep: Ashe Amberhall's Curious Trinkets and Scraps of Knowledge and Demar Brant's Saving
-- Sunnyglade, A Small Favor (opening Tome of Twilight), then Demar Brant's The Western Front to Sergeant Riftan at the
-- Twilight's Shroud: A Miner Problem, No Soldier Left Behind and Carving a Path, Bring Me His Head (Overlord Kilgar;
-- Eye of Mugg is offered once he's dead), and Twilight Mementos. Inside: the bangles, Tunk's Krol'dok Moulding, Zalfan
-- Moonshadow, Nar'gurk's tome and Mugg's eye; after it Lingering Essence and Curios of Curiosity, and the moulding's
-- Key Ingredients (the key opens a shortcut to the last boss).
--
-- Horde, from Rog'mar: Krom'rosh's A Message in Blood and Food for the Taking (with A Gift From Our Enemies) open Show
-- Them How It's Done; then Tran'gul's Encroaching Twilight and Twilight Missives, Clubtoe's chain in the caves under
-- Sunnyglade (Digging for Answers to Twilight No More!), Spread the Word and Land of Giants to Clugfist in Bolder'ok,
-- his Might Makes Right and Unworthy Champion, Clugfist's Decree, and The Wayward Warrior to Da'grosh at the Twilight's
-- Shroud: Break Their Chains, Carving a Path, Rumblings of Discontent and Rise Up!, Bring Me His Head, and It Is Time,
-- Brother... back to Krom'rosh, which opens Eye of Mugg and Tome of Twilight. Inside: the ears for A Token of
-- Vengeance, the moulding, the tome and the eye.
--
-- Quest lists from Attune (CixiDelmont) and DungeonJournal (Exehn); quests, their chains, NPC and object positions and
-- item ids from Wowhead (WoW Forever); the way in and where each boss is inside from DungeonJournal. See README.md.

local RIVERGLADES, ALTERAC = 2548, 1416

-- inside, for both factions: the bosses in order, the moulding (an item each faction has its own of) after Ashka
local function inside(g, quests)
	-- (the bosses without a quest of their own go in a step with one, so it ticks itself: the whole group gets the
	-- moulding)
	g:Step(function(s)
		s:Kill(g.Mob("Slavecrusher Grox", 258966))
		s:Kill(g.Mob("Twilight Commander Zarmok", 258972))
		s:Kill(g.Mob("War Handler Ashka", 259281))
		s:Kill(g.Mob("Tunk", 259256))
		s:Note("Tunk is at the forge behind Ashka's worg camp.")
		local item, q = quests.mouldingItem, quests.moulding
		s:Use(g.Item("Krol'dok Moulding", item))
			:Only(("items %d >= 1 and not onquest %d and not done %d"):format(item, q, q))
		s:Accept(q, "Krol'dok Moulding"):Only(("items %d >= 1 or onquest %d or done %d"):format(item, q, q))
	end)

	if quests.zalfan then
		g:Step(function(s)
			s.only = "onquest " .. quests.zalfan
			s:Kill(g.Mob("Zalfan Moonshadow", 268423), { quest = quests.zalfan, objective = 1 })
			s:Note("On the ramp up to Nar'gurk, to the right. He walks around.")
		end)
	end

	g:Step(function(s)
		s:Kill(g.Mob("Nar'gurk", 258964))
		s:Collect(g.Item("Tome of Twilight", 267104), { quest = quests.tome, objective = 1 })
	end)

	g:Step(function(s)
		s.label = "last"
		s:Kill(g.Mob("Bossman Toof", 264773))
		s:Kill(g.Mob("Overlord Mugg", 258968))
		s:Collect(g.Item("Eye of Mugg", 267086), { quest = quests.eye, objective = 1 })
	end)
end

ObviGuide.Guide(function(g)
	g.title = "Krol'dok Stronghold: Quests"
	g.group = "Dungeons"
	g.id    = "obvi-kroldok"
	g.next  = "obvi-uldaman"
	g.only  = "Alliance"

	local ashe     = g.Npc("Ashe Amberhall", 257591)
	local demar    = g.Npc("Demar Brant", 257558)
	local riftan   = g.Npc("Sergeant Riftan", 258023)
	local alphonse = g.Npc("Alphonse Dumas", 259250)
	local melanie  = g.Npc("Melanie Sable", 259287)
	local ranath   = g.Npc("Ranath Nightstride", 268425)
	local thrall   = g.Mob("Twilight Thrall", 258652)
	local champion = g.Mob("Twilight Champion", 256799)

	-- Dalaran first: the one dungeon quest given outside the Riverglades (Ranath's place from Attune and DungeonJournal)
	g:Step(function(s)
		s:Goto(ALTERAC, 17.8, 66.0)
		s:Talk(ranath)
		s:Accept(96771, "Vengeance of the Highborne")
		s:Note("In the inn.")
	end)

	-- Farholde Keep
	g:Step(function(s)
		s:Goto(RIVERGLADES, 66.6, 81.0)
		s:Talk(ashe)
		s:Accept(94881, "Curious Trinkets")
		s:Accept(94879, "Scraps of Knowledge")
		s:Talk(demar)
		s:Accept(94877, "Saving Sunnyglade")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 46.0, 50.0)
		s:Kill(g.Mob("Twilight Raider", 256952), { quest = 94877, objective = 1 })
		s:Kill(g.Mob("Twilight Shadowmancer", 254560), { quest = 94877, objective = 2 })
		s:Kill(g.Mob("Twilight Neophyte", 256798), { quest = 94877, objective = 3 })
		s:Collect(g.Item("Twilight Charm", 266425), { count = 25, quest = 94881, objective = 1 })
		s:Collect(g.Item("Twilight Page", 266424), { count = 5, quest = 94879, objective = 1 })
		s:Note("The ", g.Object("Twilight Page"), "s are on crates in the ruined houses.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 66.6, 81.0)
		s:Talk(ashe)
		s:Turnin(94881, "Curious Trinkets")
		s:Turnin(94879, "Scraps of Knowledge")
		s:Accept(94907, "A Small Favor")
		s:Talk(demar)
		s:Turnin(94877, "Saving Sunnyglade")
		s:Accept(94886, "The Western Front")
	end)

	-- the Twilight's Shroud
	g:Step(function(s)
		s:Goto(RIVERGLADES, 30.6, 49.0)
		s:Talk(riftan)
		s:Turnin(94886, "The Western Front")
		s:Accept(96015, "A Miner Problem")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 26.5, 35.0)
		s:Kill(g.Mob("Ogre Miner", 260995), { quest = 96015, objective = 1 })
		s:Kill(g.Mob("Twilight Subjugator", 260996), { quest = 96015, objective = 2 })
		s:Note("In the cave.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 30.6, 49.0)
		s:Talk(riftan)
		s:Turnin(96015, "A Miner Problem")
		s:Accept(94888, "No Soldier Left Behind")
		s:Accept(94889, "Carving a Path")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 27.5, 42.5)
		s:Kill(g.Mob("Twilight Fanatic", 256795), { quest = 94889, objective = 1 })
		s:Kill(g.Mob("Twilight Corrupter", 256797), { quest = 94889, objective = 2 })
		s:Kill(champion, { quest = 94889, objective = 3 })
		s:Quest(94888, 1, "Free the ", g.Npc("Farholde Scout"), "s from the ", g.Object("Twilight Cage"), "s.")
		s:Note("Twilight Champions drop the keys. A cage you can't open is the Horde's.")
		s:Quest(94907, 1, "Capture a ", thrall, " with ", g.Item("Amberhall's Soulstone", 268646), ".")
			:UseOn(g.Item("Amberhall's Soulstone", 268646), thrall)
		s:Note("Click the portal at the top of the tower (26.6, 47.3), and use the stone when it's nearly dead.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 30.6, 49.0)
		s:Talk(riftan)
		s:Turnin(94888, "No Soldier Left Behind")
		s:Turnin(94889, "Carving a Path")
		s:Accept(94890, "Bring Me His Head")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 26.6, 44.8)
		s:Kill(g.Mob("Overlord Kilgar", 256881))
		s:Collect(g.Item("Kilgar's Head", 265837), { quest = 94890, objective = 1 })
		s:Note("A level 46 elite, in the building.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 30.6, 49.0)
		s:Talk(riftan)
		s:Turnin(94890, "Bring Me His Head")
		s:Accept(94891, "News to Farholde")
		s:Accept(94983, "Twilight Mementos")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 66.6, 81.0)
		s:Talk(ashe)
		s:Turnin(94891, "News to Farholde")
		s:Turnin(94907, "A Small Favor")
		s:Accept(94984, "Tome of Twilight")
		s:Talk(demar)
		s:Accept(94982, "Eye of Mugg")
	end)

	g:Step(function(s)
		s.skip = "ready 94982 or done 94982"   -- (been inside already)
		s:Goto(RIVERGLADES, 37.5, 37.3)
		s:Do("Enter Krol'dok Stronghold with your group.")
		s:Note("The small cave just west of the fortress gates.")
	end)

	-- inside: the bangles on the way
	g:Side("last", function(s)
		s:Collect(g.Item("Twilight Bangle", 267234), { count = 8, quest = 94983, objective = 1 })
		s:Note("The Twilight's Hammer cultists drop them.")
	end)

	inside(g, { moulding = 94980, mouldingItem = 267138, zalfan = 96771, tome = 94984, eye = 94982 })

	-- the turn-ins: the Twilight's Shroud, then Farholde Keep
	g:Step(function(s)
		s:Goto(RIVERGLADES, 30.6, 49.0)
		s:Talk(riftan)
		s:Turnin(94983, "Twilight Mementos")
		s:Accept(94997, "Lingering Essence")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 66.6, 81.0)
		s:Talk(ashe)
		s:Turnin(94997, "Lingering Essence")
		s:Turnin(94984, "Tome of Twilight")
		s:Accept(94998, "Curios of Curiosity")
		s:Talk(demar)
		s:Turnin(94982, "Eye of Mugg")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 66.2, 83.2)
		s:Talk(melanie)
		s:Turnin(94998, "Curios of Curiosity")
	end)

	-- the moulding: a key that opens a shortcut to Mugg
	g:Step(function(s)
		s.only = "onquest 94980 or done 94980"
		s:Goto(RIVERGLADES, 64.4, 82.0)
		s:Talk(alphonse)
		s:Turnin(94980, "Krol'dok Moulding")
		s:Accept(94981, "Key Ingredients")
		s:Collect(g.Item("Thick Leather", 4304), { count = 4, quest = 94981, objective = 1 })
		s:Collect(g.Item("Iron Bar", 3575), { count = 12, quest = 94981, objective = 2 })
		s:Turnin(94981, "Key Ingredients")
	end)

	g:Step(function(s)
		s.only = "onquest 96771"
		s:Goto(ALTERAC, 17.8, 66.0)
		s:Talk(ranath)
		s:Turnin(96771, "Vengeance of the Highborne")
		s:Note("In the inn.")
	end)
end)

ObviGuide.Guide(function(g)
	g.title = "Krol'dok Stronghold: Quests"
	g.group = "Dungeons"
	g.id    = "obvi-kroldok-horde"
	g.next  = "obvi-uldaman-horde"
	g.only  = "Horde"

	local kromrosh = g.Npc("Krom'rosh", 256418)
	local trangul  = g.Npc("Tran'gul", 256710)
	local gorg     = g.Npc("Gorg", 256655)
	local kreza    = g.Npc("Kreza Darkthorn", 256657)
	local clubtoe  = g.Npc("Clubtoe", 260931)
	local clugfist = g.Npc("Clugfist", 255829)
	local dagrosh  = g.Npc("Da'grosh", 258570)
	local cragrog  = g.Npc("Crag'rog", 260993)

	-- Rog'mar
	g:Step(function(s)
		s:Goto(RIVERGLADES, 59.4, 45.6)
		s:Talk(kromrosh)
		s:Accept(93786, "A Message in Blood")
		s:Accept(93787, "Food for the Taking")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 46.4, 81.5)
		s:Kill(g.Mob("Meadowsbrook Farmhand", 256383), { quest = 93786, objective = 1 })
		s:Collect(g.Item("Feed Satchel", 262640), { count = 6, quest = 93787, objective = 1 })
		s:Note("Click the ", g.Object("Feed Satchel"), "s on the farm.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 59.4, 45.6)
		s:Talk(kromrosh)
		s:Turnin(93786, "A Message in Blood")
		s:Turnin(93787, "Food for the Taking")
		s:Accept(94480, "A Gift From Our Enemies")
		s:Accept(94483, "Show Them How It's Done")
		s:Talk(gorg)
		s:Turnin(94480, "A Gift From Our Enemies")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 45.0, 64.2)
		s:Kill(g.Mob("Farholde Priest", 270667), { quest = 94483, objective = 1 })
		s:Kill(g.Mob("Farholde Scout", 257926), { quest = 94483, objective = 2 })
		s:Note("The priests stay at the camps.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 59.4, 45.6)
		s:Talk(kromrosh)
		s:Turnin(94483, "Show Them How It's Done")
		s:Talk(trangul)
		s:Accept(94672, "Encroaching Twilight")
		s:Accept(94680, "Twilight Missives")
	end)

	-- Sunnyglade, and the caves under it
	g:Step(function(s)
		s:Goto(RIVERGLADES, 47.9, 50.0)
		s:Kill(g.Mob("Twilight Raider", 256952), { quest = 94672, objective = 1 })
		s:Kill(g.Mob("Twilight Shadowmancer", 254560), { quest = 94672, objective = 2 })
		s:Kill(g.Mob("Twilight Neophyte", 256798), { quest = 94672, objective = 3 })
		s:Collect(g.Item("Twilight Missive", 265745), { count = 3, quest = 94680, objective = 1 })
		s:Note("The Shadowmancers drop the missives.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 59.4, 44.0)
		s:Talk(trangul)
		s:Turnin(94672, "Encroaching Twilight")
		s:Turnin(94680, "Twilight Missives")
		s:Accept(94727, "Digging for Answers")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 49.8, 47.0)
		s:Quest(94727, 1, "Beat ", g.Mob("Clubtoe", 260931), ", then talk to him.")
		s:Note("In the cellar of the ruined house by the big tree.")
		s:Talk(clubtoe)
		s:Turnin(94727, "Digging for Answers")
		s:Accept(95417, "The Purple Ones")
		s:Accept(95602, "Sickening Lights")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 49.2, 46.8)
		s:Talk(g.Npc("Twilight Brute", 261208))
		s:Turnin(95417, "The Purple Ones")
		s:Accept(95601, "The Purple Ones")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 48.5, 48.3)
		s:Kill(g.Mob("Empowered Brute", 261711), { quest = 95601, objective = 1 })
		s:Kill(g.Mob("Twilight Ritualist", 262169), { quest = 95601, objective = 2 })
		s:Quest(95602, 1, "Destroy the ", g.Object("Twilight Ritual Circle"), "s.")
		s:Note("The purple circles, not the ogres on them. Not in a shapeshift form.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 49.8, 47.0)
		s:Talk(clubtoe)
		s:Turnin(95601, "The Purple Ones")
		s:Turnin(95602, "Sickening Lights")
		s:Accept(95427, "Twilight No More!")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 44.8, 51.2)
		s:Kill(g.Mob("Chogg'Zac", 256899))
		s:Collect(g.Item("Chogg's Head", 265750), { quest = 95427, objective = 1 })
		s:Collect(g.Item("Zac's Head", 265751), { quest = 95427, objective = 2 })
		s:Note("An elite, at the end of the cave.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 49.8, 47.0)
		s:Talk(clubtoe)
		s:Turnin(95427, "Twilight No More!")
		s:Accept(95418, "Spread the Word")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 59.4, 44.0)
		s:Talk(trangul)
		s:Turnin(95418, "Spread the Word")
		s:Accept(95420, "Land of Giants")
	end)

	-- Bolder'ok
	g:Step(function(s)
		s:Goto(RIVERGLADES, 64.4, 14.8)
		s:Talk(clugfist)
		s:Turnin(95420, "Land of Giants")
		s:Accept(95424, "Might Makes Right")
		s:Accept(95425, "Unworthy Champion")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 76.7, 27.0)
		s:Kill(g.Mob("Twilight Mauler", 260968), { quest = 95424, objective = 1 })
		s:Kill(g.Mob("Twilight Firecaller", 261497), { quest = 95424, objective = 2 })
		s:Kill(g.Mob("Klunk", 260973))
		s:Collect(g.Item("Skullbasher", 269257), { quest = 95425, objective = 1 })
		s:Note("In the cave. Klunk is in a pocket on its left side.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 64.4, 14.8)
		s:Talk(clugfist)
		s:Turnin(95424, "Might Makes Right")
		s:Turnin(95425, "Unworthy Champion")
		s:Accept(95428, "Clugfist's Decree")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 59.4, 45.6)
		s:Talk(kromrosh)
		s:Turnin(95428, "Clugfist's Decree")
		s:Accept(94744, "The Wayward Warrior")
	end)

	-- the Twilight's Shroud
	g:Step(function(s)
		s:Goto(RIVERGLADES, 33.4, 38.0)
		s:Talk(dagrosh)
		s:Turnin(94744, "The Wayward Warrior")
		s:Accept(94748, "Break Their Chains")
		s:Accept(94745, "Carving a Path")
		s:Accept(95431, "Rumblings of Discontent")
		s:Note("In the hut.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 27.4, 37.0)
		s:Talk(cragrog)
		s:Turnin(95431, "Rumblings of Discontent")
		s:Accept(95432, "Rise Up!")
		s:Note("In the cave.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 26.4, 35.2)
		s:Quest(95432, 1, "Talk to the ", g.Npc("Ogre Miner", 260995), "s.")
		s:Note("Some turn on you: kill them and ask the next.")
		s:Talk(cragrog)
		s:Turnin(95432, "Rise Up!")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 27.5, 42.5)
		s:Kill(g.Mob("Twilight Fanatic", 256795), { quest = 94745, objective = 1 })
		s:Kill(g.Mob("Twilight Corrupter", 256797), { quest = 94745, objective = 2 })
		s:Kill(g.Mob("Twilight Champion", 256799), { quest = 94745, objective = 3 })
		s:Quest(94748, 1, "Free the ", g.Npc("Rog'mar Scout"), "s from the ", g.Object("Twilight Cage"), "s.")
		s:Note("Twilight Champions drop the keys. A cage you can't open is the Alliance's.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 33.4, 38.0)
		s:Talk(dagrosh)
		s:Turnin(94748, "Break Their Chains")
		s:Turnin(94745, "Carving a Path")
		s:Accept(94768, "Bring Me His Head")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 26.6, 44.8)
		s:Kill(g.Mob("Overlord Kilgar", 256881))
		s:Collect(g.Item("Kilgar's Head", 265837), { quest = 94768, objective = 1 })
		s:Note("A level 46 elite, in the big hut.")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 33.4, 38.0)
		s:Talk(dagrosh)
		s:Turnin(94768, "Bring Me His Head")
		s:Accept(94975, "A Token of Vengeance")
		s:Accept(95278, "It Is Time, Brother...")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 59.4, 45.6)
		s:Talk(kromrosh)
		s:Turnin(95278, "It Is Time, Brother...")
		s:Accept(94968, "Eye of Mugg")
		s:Talk(trangul)
		s:Accept(94972, "Tome of Twilight")
	end)

	g:Step(function(s)
		s.skip = "ready 94968 or done 94968"   -- (been inside already)
		s:Goto(RIVERGLADES, 37.5, 37.3)
		s:Do("Enter Krol'dok Stronghold with your group.")
		s:Note("The small cave just west of the fortress gates.")
	end)

	-- inside: the ears on the way
	g:Side("last", function(s)
		s:Collect(g.Item("Cultist Ear", 267091), { count = 15, quest = 94975, objective = 1 })
		s:Note("The Twilight's Hammer cultists drop them.")
	end)

	inside(g, { moulding = 94973, mouldingItem = 267137, tome = 94972, eye = 94968 })

	-- the turn-ins: Da'grosh by the entrance, then Rog'mar
	g:Step(function(s)
		s:Goto(RIVERGLADES, 33.4, 38.0)
		s:Talk(dagrosh)
		s:Turnin(94975, "A Token of Vengeance")
	end)

	g:Step(function(s)
		s:Goto(RIVERGLADES, 59.4, 45.6)
		s:Talk(kromrosh)
		s:Turnin(94968, "Eye of Mugg")
		s:Talk(trangul)
		s:Turnin(94972, "Tome of Twilight")
	end)

	-- the moulding: a key that opens a shortcut to Mugg
	g:Step(function(s)
		s.only = "onquest 94973 or done 94973"
		s:Goto(RIVERGLADES, 59.8, 46.0)
		s:Talk(kreza)
		s:Turnin(94973, "Krol'dok Moulding")
		s:Accept(94974, "Key Ingredients")
		s:Collect(g.Item("Thick Leather", 4304), { count = 4, quest = 94974, objective = 1 })
		s:Collect(g.Item("Iron Bar", 3575), { count = 12, quest = 94974, objective = 2 })
		s:Turnin(94974, "Key Ingredients")
	end)
end)
