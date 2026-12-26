# XP to Bottles

**Turn your XP into Bottles o' Enchanting with a single command.** No mods, no resource pack, no clicking.

![Minecraft screenshot of a grassy field with a village in the distance. The text "XP to Bottles", "Turn your XP into Bottles o' Enchanting" and the command /trigger xpbank are shown over it. The player holds an enchanted bottle, and the action bar reads "Filled 64 bottles".](https://cdn.modrinth.com/data/cached_images/21dbbc1f030f618337fb90d9c835054238bcae3c.jpeg)

<!-- After uploading the GIF, paste its image URL here:
![Short clip of a player holding empty glass bottles, typing /trigger xpbank in chat, and seeing "Filled 64 bottles" as the bottles turn into Bottles o' Enchanting.](GIF_URL)
-->

---

## How it works

1. **Hold empty glass bottles** in your main hand or offhand.
2. **Run** `/trigger xpbank`.

That's it. The pack fills as many bottles as you can afford, at any level, and puts them in your inventory. If your inventory is full, they drop at your feet. The action bar tells you what happened.

> Tip: a **shulker box** (any colour) or a **bundle** that holds empty bottles works too.

---

## What you get

- **Plain vanilla bottles.** Nothing renamed, nothing retextured. Throw them like any other Bottle o' Enchanting and they give the normal 3 to 11 XP.
- **One command.** No menus, no crafting, no commands to remember beyond `/trigger xpbank`.
- **Safe for the rest of your stuff.** Only empty glass bottles are touched. Everything else in your hands, shulker boxes and bundles stays exactly as it was.
- **Nothing to install on the client.** It's a data pack, so it works in singleplayer and on servers, and players need no mods or resource pack.

---

## The cost

| | |
|---|---|
| **Cost per bottle** | 10 XP points |
| **Bottle gives back** | 3 to 11 XP points (about 7) |
| **The difference** | The "tax" for banking your XP |

You get as many bottles as you can afford and have empty bottles for. Empty bottles you can't fill stay as they were.

---

## Settings

Want a different price? Change the cost with one command:

```
/data modify storage xpbank:config cost set value 10
```

Put it back to the default at any time:

```
/function xpbank:config/reset
```

---

## Installing

1. Download the data pack zip from the **Versions** tab. Don't unzip it.
2. Close your world.
3. Put the zip in your world's `datapacks` folder (in the game: **Singleplayer**, then select the world, then **Edit**, then **Open World Folder**).
4. Open the world.

**On a server:** put the zip in the server world's `datapacks` folder and restart.

**Requires Minecraft 26.4.** Data pack only.

---

## Good to know

- Main hand is handled first, then offhand.
- Your XP is worked out from your level and progress bar, rounded down to whole points, so it can be off by 1 point.

---

## Links

- **Source and issues:** [github.com/atjay-mc/datapacks](https://github.com/atjay-mc/datapacks)
- Licensed under the **MIT License**.
