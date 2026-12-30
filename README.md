# Foundation Extended Storage (FES)

**A bigger Warehouse and a bigger Granary for [Foundation](https://store.steampowered.com/app/690830/Foundation/), built piece by piece.**

Two new storage buildings made of optional parts: start with one part and add the others when you need more room. Both live in their own tab of the build menu, **Foundation Extended Storage**, at the end of the bottom bar, so nothing is added to the game's own tabs. All names start with `FES |`.

![Logo](logo.png)

## What it adds

| Picture | Building | Stores | Parts (slots) | Workers per part |
|---|---|---|---|---|
| <a href="images/warehouse.jpg"><img src="images/thumbs/warehouse.jpg" width="200" alt="Extended Warehouse, three parts"></a> | **FES \| Extended Warehouse** | Resources, materials, goods and luxury goods: what the game's own warehouse accepts | A 8 slots · B 4 slots · C 2 slots | A 4 · B 4 · C 2 |
| <a href="images/extended_granary.jpg"><img src="images/thumbs/extended_granary.jpg" width="200" alt="Extended Granary, three parts"></a> | **FES \| Extended Granary** | The same food and tavern drinks as the game's granary | A 4 slots · B 2 slots · C 1 slot | A 4 · B 2 · C 1 |

Click a picture to see it full size. Every slot holds 100 units. Part A is the core of each building; B and C are optional and can be built alone or together with the others, even at 45 degrees. There is no limit per building: you can place as many copies of each part as you need. Each part brings its own transporters, so workers and slots add up as you build more parts.

## How it works

- **Unlock:** buy the game's *Storage Improvement* advance. Both buildings appear by themselves, in the "New Buildings Available!" panel and the "Will unlock:" list of that advance. They are not in the progress tree.
- **Cost:** the same as the game's own buildings, charged per part: the Warehouse parts cost what the vanilla Warehouse costs (10 stone, 15 planks, 10 coins upfront, 2 coins upkeep) and the Granary parts what the vanilla Granary costs (5 stone, 15 wood, 10 coins upfront, 1 coin upkeep). Each part adds 2 tools.
- **No new resource categories:** the buildings accept exactly what the game's own Warehouse and Granary accept. Nothing in the game's resources is changed.
- **Edit menu:** every building accepts the game's decorations plus the Labour fences, walls, gates and doors.
- **Languages:** English and Spanish.

## Updating from 0.1.1

The entrance of the big Warehouse (part A) is now at its open gate, on the opposite side: if you already built it, rotate it so the open gate faces your road, and keep that side free. Nothing to demolish. All the changes are in the [version history](#version-history).

## Install

1. Copy the `FoundationExtendedStorage` folder into your Foundation `mods` folder (`%LocalAppData%\Polymorph Games\Foundation\mods`).
2. Enable it in the game's mod list, then load or start a game.

## Good to know

- This is a **BETA**. Feedback is welcome.
- A save that bought *Storage Improvement* **before** the mod was installed does not receive the buildings from that advance.
- The game's Wall Lantern shows in the edit menu of both buildings but cannot be placed yet: the models have no light nodes.
- Before removing the mod, demolish its buildings and save. A save that still has them can crash the game once the mod is gone.

## Version history

### 0.1.2

- **Fixed: slots that never filled and workers getting stuck.** In 0.1.1 the parts had no walkable floor inside and their path stopped outside the building, so villagers delivered from the outside and could not reach some slots. Which slots failed changed from one building to another, and could change after loading a save. Now every part has a floor the villagers walk on and an entrance that leads inside, and they reach every slot.
- **Changed: the entrance of the big Warehouse (part A) is now at its open gate.** It was on the opposite side, where the gate is closed. If you already built it, rotate it so the open gate faces your road, and keep that side free. It also works without rotating it, but workers walk around the building.
- **Changed: Warehouse part C is entered through its open front**, instead of through a closed door.
- **Fixed: villagers use the stairs of Granary part C.** They climb to the raised floor and walk on it, instead of delivering from the ground.
- **Your save:** nothing to demolish. Load your save and the buildings you already have take the fixes.

### 0.1.1

- First public **BETA**.

## Credits

- Mod: nfarji.

Collaborators:

- **ChatGPT** (with Codex): 3D modeling.
- **Claude** (Claude Code): code and extra help.
