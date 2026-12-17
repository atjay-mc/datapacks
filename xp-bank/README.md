# XP Bank

Turns your XP into vanilla Bottles o' Enchanting with one command, and no clicking. Minecraft 26.4, no mods and no resource pack needed.

## Install

Follow [How to add a pack to your game](../README.md#how-to-add-a-pack-to-your-game), but only the datapack zip (`xp-bank-datapack-<version>.zip`): there is no resource pack.

## Use

1. Hold empty glass bottles in your main hand or offhand. A shulker box (any color) or a bundle that holds empty bottles also works.
2. Run `/trigger xpbank`.

Main hand is handled first, then offhand. Only glass bottles inside a shulker box or bundle are touched; everything else stays as it was.

The bottles are plain vanilla Bottles o' Enchanting: nothing renamed, nothing retextured. Throw them as usual and they give the normal 3 to 11 XP points (about 7).

Each bottle costs **10** XP points, more than the bottle gives back. That difference is the tax. You get as many bottles as you can afford and have empty bottles for, whatever your level. Empty bottles you can't fill stay as they were. The new bottles go into your inventory (or drop at your feet if it is full). The action bar says what happened.

## Settings

The cost is in the data storage `xpbank:config`:

```
/data modify storage xpbank:config cost set value 10
```

`/function xpbank:config/reset` puts it back to 10.

## Notes

- The point count is worked out from your level and progress bar, rounded down to whole points, so it can be off by 1 point.

## If something fails

This pack has not been fully run in the game yet. Check these first:

- `/trigger xpbank` does nothing: run `/function xpbank:load`, then `/data get storage xpbank:config`. It should show `cost`.
- Shulker boxes or bundles are ignored: the item tags `#minecraft:shulker_boxes` and `#minecraft:bundles`.
- Nothing changes in your hands: the scratch `item_display` and its `contents` slot, in `use/slot.mcfunction`.

See [docs/TESTING.md](docs/TESTING.md) for the test checklist.
