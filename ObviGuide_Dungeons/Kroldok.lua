-- Krol'dok Stronghold (Alliance, 40-47): Farholde Keep's quests in the Riverglades that lead to the dungeon's. Ashe
-- Amberhall's Curious Trinkets and Scraps of Knowledge and Demar Brant's Saving Sunnyglade, A Small Favor (opening Tome of Twilight), then Demar Brant's
-- The Western Front to Sergeant Riftan at the Twilight's Shroud: A Miner Problem, No Soldier Left Behind and Carving a
-- Path, Bring Me His Head (Overlord Kilgar; Eye of Mugg is offered once he's dead), and Twilight Mementos. Inside: the
-- bangles, Tunk's Krol'dok Moulding, Zalfan Moonshadow, Nar'gurk's tome and Mugg's eye; after it Lingering Essence and
-- Curios of Curiosity, and the moulding's Key Ingredients (the key opens a shortcut to the last boss). Quest list from
-- Attune (CixiDelmont); quests, their chains, NPC and object positions and item ids from Wowhead (WoW Forever); the
-- way in and where each boss is inside from DungeonJournal (Exehn). See README.md.

local RIVERGLADES, ALTERAC = 2548, 1416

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
	local moulding = g.Item("Krol'dok Moulding", 267138)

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

	-- (the bosses without a quest of their own go in a step with one, so it ticks itself: the whole group gets the
	-- moulding)
	g:Step(function(s)
		s:Kill(g.Mob("Slavecrusher Grox", 258966))
		s:Kill(g.Mob("Twilight Commander Zarmok", 258972))
		s:Kill(g.Mob("War Handler Ashka", 259281))
		s:Kill(g.Mob("Tunk", 259256))
		s:Note("Tunk is at the forge behind Ashka's worg camp.")
		s:Use(moulding):Only("items 267138 >= 1 and not onquest 94980 and not done 94980")
		s:Accept(94980, "Krol'dok Moulding"):Only("items 267138 >= 1 or onquest 94980 or done 94980")
	end)

	g:Step(function(s)
		s.only = "onquest 96771"
		s:Kill(g.Mob("Zalfan Moonshadow", 268423), { quest = 96771, objective = 1 })
		s:Note("On the ramp up to Nar'gurk, to the right. He walks around.")
	end)

	g:Step(function(s)
		s:Kill(g.Mob("Nar'gurk", 258964))
		s:Collect(g.Item("Tome of Twilight", 267104), { quest = 94984, objective = 1 })
	end)

	g:Step(function(s)
		s.label = "last"
		s:Kill(g.Mob("Bossman Toof", 264773))
		s:Kill(g.Mob("Overlord Mugg", 258968))
		s:Collect(g.Item("Eye of Mugg", 267086), { quest = 94982, objective = 1 })
	end)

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
