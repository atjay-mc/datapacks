# Datapacks

Datapacks for Minecraft. Each folder is one pack, with its own install steps. Download the zips from the [Releases page](https://github.com/atjay-mc/datapacks/releases).

| Pack | What it does | Minecraft |
|---|---|---|
| [Custom Paintings](custom-paintings) | Adds new paintings. | 26.3, 26.4 |
| [Redstone Diamond Trade](redstone-diamond-trade) | Master Clerics trade 16 Blocks of Redstone for 1 Diamond. | 26.3 |
| [XP Bank](xp-bank) | Turns your XP into custom XP bottles with `/trigger xpbank`. | 26.4 |

## How to add a pack to your game

1. Download both zips of the pack from the [Releases page](https://github.com/atjay-mc/datapacks/releases): the one with `datapack` in its name and the one with `resourcepack`. Don't unzip them.
2. Close your world.
3. Put the **datapack** zip in the world's `datapacks` folder: in the game, **Singleplayer > select the world > Edit > Open World Folder**, then open `datapacks`.
4. Add the **resource pack** zip, in one of two ways:
   - **For all your worlds:** in the game, **Options > Resource Packs > Open Pack Folder**, put the zip there and turn it on.
   - **For this world only:** put it straight into the world folder and rename it to `resources.zip`. It loads by itself.
5. Open the world.

On a server, the datapack zip goes in the server world's `datapacks` folder (then restart the server), and each player adds the resource pack to their own game.
