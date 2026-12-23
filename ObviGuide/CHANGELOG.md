# Obvi Guide

## Unreleased

- **Several guide windows**, each following its own guide at the same time (a leveling guide in one, a profession or
  a dungeon in another), each with its own tabs and place on screen. The title's menu has **Add guide in a new
  window...**, and **Move this guide to a new window** for a window with several guides; the gear menu closes a
  window. The waypoint, the action keys and the map pins follow the window you last used (clicked a line or a step
  arrow in, or opened a guide in); the others' titles are greyed. Auto accept and turn in, Quest Cleanup and Destroy
  cheapest item go by every window's guide. `/og` shows and hides them all.
- Closing a guide from the title's menu keeps the menu open, so several can be closed in a row.
- Targeting a mob or NPC from a step also pings it, where the game has pings. **Raid marker on targets** and
  **Ping targets** (in the settings, under Targeting) turn each off.
- Slash commands: `/og help` lists every command, and `/og options` opens the options. `/obvi` now lists your Obvi
  addons (`/obvi guide` is the same as `/og`); `/obviguide` is gone. Scribe's command is now `/ogs` (was `/scribe`).
- A mob someone else has tagged: the action key doesn't attack it, and its next press targets the next one of that
  name. The line says so ("tagged, next").
- When a step is done, the way to the next one is asked for while the step shows its "done" effect, so the arrow is
  ready when the guide moves on.
- Use, equip and cast lines show the item's or spell's own icon, and lines about a thing to click ("Click the Broken
  Warhammer") the interact cog.
- A step with two NPCs ticks the first one's "Talk to" line once you have their quests, and lets go of its action key.
- A line can use an item on someone (`:UseOn`): an action key that targets each of them, in order, then one that
  uses the item. Pressed again, a target key goes on to the next one of that name, so it gets past one just dealt
  with who's still standing there.
- A mob's action key no longer targets others whose name starts the same way: Gordunni Warlock's key skips the
  Gordunni Warlords.
- A key after a name in a line goes after that name on its own, not inside a longer one ("Injured Alliance Soldier"
  in "Badly Injured Alliance Soldier").
- The text under the arrow follows the step as it changes: a line that's gone (Use Draught of Water Breathing once
  you have its buff) or done no longer shows there.
- **Auctionator shopping list**: with Auctionator, a step whose Collect lines are still short has a link under the
  last of them. It makes an Auctionator shopping list of what's missing (the exact items, with how many), named after
  the guide and replaced each time; at the auction house Auctionator searches it right away. Quest items and things
  vendors sell are left out.
- Going back from a guide's end shows its last step meant for you, not one for another class (Aeonas the Vindicated
  at the end of Scarlet Monastery is for paladins).
- Catch up isn't offered for a quest whose chain begins outside the guides (the paladins' Aeonas quests, after
  Katherine the Pure's chain): the line says so instead.
- A quest given right after its step turns in the one before it is no longer greyed out as "Finish … first" (A Lost
  Brother, after The Broken Hammer at Katherine the Pure).
- Shortest Path Forever no longer stays on an old step's way: a journey it still guides to the stop Obvi Guide sent is
  known as Obvi Guide's, so the next step replaces it. Clicking a line always sends the way.

## v0.5.0

- WoW Forever only: retail is no longer supported.
- Waypoints (setting) has Auto, now the default: Shortest Path Forever shows the way when it's installed, else
  Obvi Guide's arrow. If you never changed the setting you get Auto; pick Obvi Guide arrow to keep the arrow.
- QuestieDB now comes with Obvi Guide in WoW Forever: the CurseForge app installs it as a required dependency, and
  `tools/install.ps1` installs and updates it.
- Auto accept and turn in work as Zygor's: only what the step you're on still has to do (no longer the next step's
  quests, nor lines hidden for you), and declining a quest leaves auto accept off for a few seconds.
- A mob two lines name shows its action key on both (Kill Kurzen Jungle Fighter [a-3] under the line it came from).
- Pressing the action key again in an NPC's quest window no longer accepts the quest shown (the game took the key as
  Accept): the key only interacts once the window is closed.
- At an open trainer, clicking a step's "Learn …" or "Train …" line trains it, and the action key that talked to the
  trainer trains the step's next one, then the next.
- A Collect line can be for a skill range (`range`): it needs only what the points left in it need. Once
  met, it stays ticked while you make things, until you run out of the item.
- A Sell line (`Sell(item, keep)`) shows items to sell: while you have more than the guide still needs, with how
  many are spare, and only if vendors buy them. At a merchant, clicking it sells the spare.
- A Collect line can say where the item is sold (`at`): clicking it shows the way to the nearest seller.
- A Collect line can be for parts still to make (`toMake`): it needs the reagents for the ones not in your bags yet.
  A Make line can make up to a count in your bags (`:CraftsUpTo`).
- A "Make …" line can name its recipe: clicking it, or its action key, opens the profession and makes what the skill
  points left in its range need. Its key shows what the next press does: "open" while the profession's window is
  closed, "make 13" once it's open.
- A step can offer several places to go (`nearest = true`, e.g. trainers in Stormwind, Ironforge and Darkshore): it
  takes you to the nearest one, picked again when you enter another zone, and shows only that one's NPC.
- The next-step arrow pulses gold while you're on an earlier step than the guide has got to (you went back); its
  tooltip says which step that is. Kept across a reload.
- The current step on the world map: its destination as a gold pin and the spots it marks ("multiple locations") as
  dots, in the minimap's colours, on the zone's map and the continent's. Hover one for the step. Show on the world map
  (setting) turns it off. With OpenMap, they show across its seamless map.
- Going back to a step the guide skipped (you had it already) shows its click-when-done lines ticked off; lines the
  game can check (an item equipped, a skill) show what's true.
- Clicking a line that uses or equips an item or casts a spell does just that, and says so when you hover it; it no
  longer sets the waypoint too.
- A line the game can check (a recipe you learn, an area you explore) no longer says "click when done".
- Guide lines can be optional (`:Optional()`): the step is done once its other lines are, and the optional one shows
  its own state, e.g. Equip Fishing Pole beside Reach Fishing 75.
- Guide lines can be ticked off by a condition (`:Done`), a Use line too: `s:Use(recipe):Done("knows 7751")` learns the
  recipe when clicked and is ticked once you know it; `s:Do("Buy ..."):Done(...)` stays in the list, ticked, once
  it holds.
- Guide conditions can test a profession's cap: `skillmax Cooking >= 225` (Expert learned).
- Guides can have exploration lines (`s:Explore(challenge, area)`), done once the game counts the area as found in that
  exploration challenge.
- Guides can list the parts of a bigger challenge still to finish (`s:Challenge(challenge, guide)`): each line goes once
  its part is finished, and clicking it opens that part's guide in a tab of its own.
- **Guide buttons in the legacy challenges window** (WoW Forever): a challenge a guide leads through gets a Guide
  button that opens it in a tab of its own. Guides say which challenge with `g.challenge = id`.
- Guides whose steps can be done in any order (`g.nearest = true`) go to the first stop on the shortest way from where
  you are through the steps left, planned again each time a step is done and when the guide is opened.
- A quest you can't take yet, because its chain began in a guide you skipped, is no longer asked for: its accept line
  is greyed out with what it needs under it ("Needs Blessed Arm"), and you go on with the arrow (The Legend of Stalvan
  in Duskwood, after doing dungeons instead). Needs QuestieDB, which knows each quest's pre-quests;
  for WoW Forever's new chains it doesn't know yet, a quest given where one of the same name is turned in follows that
  one, and the Menethil Statuette chain (A Friend of the Family, The Shamed Lieutenant) is known. Click the line
  (**Catch up**) for a catch-up guide to it. When the quest before it is still in your log, it says "Finish ... first"
  (The Night Watch). A turn-in for a quest you don't have shows the same way: "Not in your quest log". **Quests missing
  a prerequisite** in the settings can skip such steps when there's nothing else to do in them: always, or only when
  catching up isn't worth it; a quest still in your log keeps its step either way. Quests of the same name are told
  apart by their part: "The Night Watch (part 2)".
- **Skip hearthstone steps** (in the settings): leaves out the "Hearth to ..." and "Set your Hearthstone to ..." lines,
  and skips a step with nothing else to do. For when you would rather fly or walk, or keep your Hearthstone where it
  is.
- **Quest Catchup** works for any quest, from all the guides: click a greyed "needs ..." line, or type
  `/og catchup` with a quest's id, name or link. It takes the steps from the guides leading to yours first, then from
  any other guide that has them. Before, it found nothing to catch up on: it took every earlier quest for a
  breadcrumb. Next to Catch up it says whether it's worth it: its XP per minute (the quests it does, the quest and the
  rest of its chain; the way there and back counted) against the guide's own: **worth it**, **about even** or **not
  worth it**. Tick **Detailed catch-up numbers** in the settings for the numbers themselves ("5.4 bars, ~40 min, 0.8x
  this guide's XP per minute"). Behind the guide's pace (a quarter of a level or more short of where its level range
  says you should be by now), catching up is worth it: you'll need the XP anyway. Needs QuestieDB, which knows the XP.
- **Guide picker**: the gear beside the search is a menu now. The guides only for the other faction are left out;
  tick **Other faction's guides** there to list them too. **Settings** opens the settings as before.
- **Destroy cheapest item**, for full bags: finds the item in your bags worth the least at a vendor and asks before
  destroying it (Enter says yes). Grey items go first. Tools (Blacksmith Hammer, Mining Pick, fishing poles...), items
  a vendor won't buy and items the guide still needs are left alone. Bind a key
  in Key Bindings > Obvi Guide, or use the window's gear menu or `/og junk`.
- A finished side task now goes away whole: its notes and "kill these" lines no longer stay behind after it's done.
- Side tasks are set a little apart from each other, so you can tell where one ends and the next begins.
- Notes in side tasks look like the step's own notes (muted gold) rather than plain white lines.
- Clicking a line in the step sets the waypoint: to the line's own spot when it has one, else to the step's. A line
  that also targets or uses something still does that. Clicking again, or once you're there, leaves the waypoint as it
  is, so Shortest Path Forever isn't asked to plan the way anew each time.
- Buy and collect lines show how many you have of how many, also when it's just one: "Buy Soothing Spices (0/1)".

## v0.4.0

- **Guide tabs**: several guides open at once, one shown. The title's menu lists them, with close buttons and Add guide.
- **Quest Catchup**: finds the earlier quests you skipped that the rest of the guide needs, and opens their steps as a
  short guide beside it that leads back when done. In the settings menu, or `/og catchup`. Needs QuestieDB.
- **Auto accept and turn in** only take the quests of the current and the next step; other quests are left alone.
- **Guide search** also lists the steps a quest or NPC is in, under its guide: click one to open the guide there.
- **Minimap dots** are coloured by what the step is about: red to kill, green for an NPC, blue to collect, purple to
  click.
- With Shortest Path Forever showing the way, the step's objective shows under its waypoint marker.
- Trainer and vendor lines tick off when you close the window.
- Flight paths you have are recognised more reliably.
- A quest line the game doesn't track (resurrecting Henze Faulk) no longer ticks off as soon as you take the quest.
- Quest chains whose quests share a title tick off properly when the game starts you further along the chain.
- Close buttons work in combat.
- Guide writers: `ObviGuide.AddFormat` and `ObviGuide.Toolkit` let other addons add guide formats.

## v0.3.1

- **Waypoint arrow**: Obvi Guide's own arrow points the way to the current step, with the objective and the distance.
  Settings > Waypoints picks how the way is shown instead: the arrow, Shortest Path Forever, TomTom, the map pin, or
  none.
- **Guide picker**: lists every guide; the ones not for your character are greyed out.
- **Profession steps**: guides can ask for a skill level ("Reach Mining 65") or a rank to train, and show the progress.
- **Flight paths**: "get the flight path" steps also tick off in zones with a map of their own.
- **Retail**: the step divider no longer shows as a bright bar.
- Guide writers: `ObviGuide.Load`, `ObviGuide.List` and `ObviGuide.Read` for tools like Obvi Guide: Scribe.

## v0.1.0

- First release.
