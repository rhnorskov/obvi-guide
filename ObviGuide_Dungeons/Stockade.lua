-- The Stockade (Alliance, 26-29), in the order of Zygor's Stockade quests guide: The Dark Iron War and The Fury Runs
-- Deep at Dun Modr in the Wetlands, What Comes Around... in Lakeshire, Crime and Punishment in Darkshire, then
-- Stormwind: The Color of Blood, The Unsent Letter (dropped by Edwin VanCleef in the Deadmines) with Bazil Thredd and
-- The Stockade Riots after it, and Quell the Uprising. Quest list from Attune (CixiDelmont) and DungeonJournal (Exehn);
-- where each boss is inside from DungeonJournal's map and Zygor; quests, their chains and NPC positions from Wowhead
-- (WoW Forever); item ids and pre-quests from QuestieDB's Forever data. See README.md.

local STORMWIND, REDRIDGE, DUSKWOOD, WETLANDS = 1453, 1433, 1431, 1437

ObviGuide.Guide(function(g)
	g.title = "The Stockade: Quests"
	g.group = "Dungeons"
	g.id    = "obvi-stockade"
	g.next  = "obvi-dalaran"
	g.only  = "Alliance"

	local motley    = g.Npc("Motley Garmason", 1074)
	local berton    = g.Npc("Guard Berton", 859)
	local millstipe = g.Npc("Councilman Millstipe", 270)
	local nikova    = g.Npc("Nikova Raskol", 1721)
	local baros     = g.Npc("Baros Alexston", 1646)
	local thelwater = g.Npc("Warden Thelwater", 1719)
	local letter    = g.Item("An Unsent Letter", 2874)

	-- Dun Modr first: The Dark Iron War opens The Fury Runs Deep
	g:Step(function(s)
		s:Goto(WETLANDS, 49.6, 18.2)
		s:Talk(motley)
		s:Accept(303, "The Dark Iron War")
	end)

	g:Step(function(s)
		s.only = "onquest 303"
		s:Goto(WETLANDS, 48.0, 16.5)
		s:Kill(g.Mob("Dark Iron Dwarf", 1051), { quest = 303, objective = 1 })
		s:Kill(g.Mob("Dark Iron Tunneler", 1053), { quest = 303, objective = 2 })
		s:Kill(g.Mob("Dark Iron Saboteur", 1052), { quest = 303, objective = 3 })
		s:Kill(g.Mob("Dark Iron Demolitionist", 1054), { quest = 303, objective = 4 })
		s:Note("A group quest. The Demolitionists are inside the buildings.")
	end)

	g:Step(function(s)
		s.only = "onquest 303 or done 303"
		s:Goto(WETLANDS, 49.6, 18.2)
		s:Talk(motley)
		s:Turnin(303, "The Dark Iron War")
		s:Accept(378, "The Fury Runs Deep")
	end)

	-- Lakeshire, Darkshire, Stormwind
	g:Step(function(s)
		s:Goto(REDRIDGE, 21.2, 46.6)
		s:Talk(berton)
		s:Accept(386, "What Comes Around...")
	end)

	g:Step(function(s)
		s:Goto(DUSKWOOD, 71.9, 47.8)
		s:Talk(millstipe)
		s:Accept(377, "Crime and Punishment")
		s:Note("He walks around the town hall.")
	end)

	g:Step(function(s)
		s:Goto(STORMWIND, 76.4, 63.7)
		s:Talk(nikova)
		s:Accept(388, "The Color of Blood")
		s:Note("She walks around Old Town.")
	end)

	-- The Unsent Letter: from Edwin VanCleef in the Deadmines (without it, Bazil Thredd shows what it needs, and
	-- Catch up)
	g:Step(function(s)
		s:Goto(STORMWIND, 57.7, 47.9)
		s:Use(letter):Only("items 2874 >= 1 and not onquest 373 and not done 373")
		s:Accept(373, "The Unsent Letter"):Only("items 2874 >= 1 or onquest 373 or done 373")
		s:Talk(baros)
		s:Turnin(373, "The Unsent Letter")
		s:Accept(389, "Bazil Thredd")
	end)

	g:Step(function(s)
		s:Goto(STORMWIND, 51.5, 69.4)
		s:Talk(thelwater)
		s:Turnin(389, "Bazil Thredd")
		s:Accept(391, "The Stockade Riots"):Only("onquest 389 or done 389")
		s:Accept(387, "Quell the Uprising")
	end)

	g:Step(function(s)
		s.skip = "ready 387 or done 387"   -- (been inside already)
		s:Goto(STORMWIND, 52.4, 70.0)
		s:Do("Enter the Stockade with your group.")
	end)

	-- inside: the prisoners and the bandanas on the way, and a step of their own after the last boss if they
	-- aren't done
	local function quell(s)
		s:Kill(g.Mob("Defias Prisoner", 1706), { quest = 387, objective = 1 })
		s:Kill(g.Mob("Defias Convict", 1711), { quest = 387, objective = 2 })
		s:Kill(g.Mob("Defias Insurgent", 1715), { quest = 387, objective = 3 })
	end

	local function bandanas(s)
		s:Collect(g.Item("Red Wool Bandana", 2909), { count = 10, quest = 388, objective = 1 })
		s:Note("The Defias inside drop them.")
	end

	g:Side("last", quell)
	g:Side("last", bandanas)

	g:Step(function(s)
		s:Kill(g.Mob("Targorr the Dread", 1696))
		s:Collect(g.Item("Head of Targorr", 3630), { quest = 386, objective = 1 })
		s:Note("In a cell where the halls meet, or in the room straight north.")
	end)

	g:Step(function(s)
		s.only = "onquest 378 or done 378"
		s:Kill(g.Mob("Kam Deepfury", 1666))
		s:Collect(g.Item("Head of Deepfury", 3640), { quest = 378, objective = 1 })
		s:Note("In the east wing, the second cell on the left.")
	end)

	g:Step(function(s)
		s.only = "onquest 391 or done 391"
		s:Kill(g.Mob("Bazil Thredd", 1716))
		s:Collect(g.Item("Head of Bazil Thredd", 2926), { quest = 391, objective = 1 })
		s:Note("At the end of the east wing, past Hamhock.")
	end)

	g:Step(function(s)
		s.label = "last"
		s:Kill(g.Mob("Dextren Ward", 1663))
		s:Collect(g.Item("Hand of Dextren Ward", 3628), { quest = 377, objective = 1 })
		s:Note("At the end of the west wing.")
	end)

	g:Step(function(s)
		quell(s)
		bandanas(s)
	end)

	-- the turn-ins: Stormwind, Darkshire, Lakeshire, Dun Modr
	g:Step(function(s)
		s:Goto(STORMWIND, 51.5, 69.4)
		s:Talk(thelwater)
		s:Turnin(387, "Quell the Uprising")
		s:Turnin(391, "The Stockade Riots")
	end)

	g:Step(function(s)
		s:Goto(STORMWIND, 76.4, 63.7)
		s:Talk(nikova)
		s:Turnin(388, "The Color of Blood")
		s:Note("She walks around Old Town.")
	end)

	g:Step(function(s)
		s:Goto(DUSKWOOD, 71.9, 47.8)
		s:Talk(millstipe)
		s:Turnin(377, "Crime and Punishment")
		s:Note("He walks around the town hall.")
	end)

	g:Step(function(s)
		s:Goto(REDRIDGE, 21.2, 46.6)
		s:Talk(berton)
		s:Turnin(386, "What Comes Around...")
	end)

	g:Step(function(s)
		s.only = "onquest 378 or done 378"
		s:Goto(WETLANDS, 49.6, 18.2)
		s:Talk(motley)
		s:Turnin(378, "The Fury Runs Deep")
		s:Note("It can wait for your next time in the Wetlands.")
	end)
end)
