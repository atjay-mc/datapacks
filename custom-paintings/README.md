# Custom Paintings

Adds new paintings to Minecraft 26.3 and 26.4. No mods needed.

It has two parts, and you need both:
- `datapack/` tells the game which paintings exist.
- `resourcepack/` holds their images.

## Install

Follow [How to add a pack to your game](../README.md#how-to-add-a-pack-to-your-game), with `custom-paintings-datapack-<version>.zip` and `custom-paintings-resourcepack-<version>.zip`. Painting variants are only loaded when a world starts, so `/reload` is not enough.

Place a painting item as usual: the new ones are picked at random along with the vanilla ones, whichever fits the space.

## Add a painting

For a painting called `sunset` that is 2 blocks wide and 1 block tall:

1. Save the image as `resourcepack/assets/custom_paintings/textures/painting/sunset.png`. Use 16 pixels per block (here 32x16), or a multiple such as 64x32 or 128x64 for more detail. Names use lowercase letters, digits and `_`.
2. Create `datapack/data/custom_paintings/painting_variant/sunset.json`:

   ```json
   {
   	"asset_id": "custom_paintings:sunset",
   	"width": 2,
   	"height": 1,
   	"title": { "text": "Sunset", "color": "yellow" },
   	"author": { "text": "atjay22", "color": "gray" }
   }
   ```

   `width` and `height` are in blocks, from 1 to 16.
3. Add `"custom_paintings:sunset"` to the `values` list in `datapack/data/minecraft/tags/painting_variant/placeable.json`.
4. Give the item its own icon:
   - Draw a 16x16 pixel-art icon (a small framed version of the picture, see `temple_1.png` there) and save it as `resourcepack/assets/custom_paintings/textures/item/sunset.png`.
   - Copy `resourcepack/assets/custom_paintings/models/item/temple_1.json` to `sunset.json` next to it, and change `temple_1` to `sunset` inside.
   - Add a case for `custom_paintings:sunset` to `resourcepack/assets/minecraft/items/painting.json`, like the others.

## Item icons

A painting item that holds one of these paintings (from the creative inventory or `/give`) shows a small pixel-art version of it, in your inventory and in your hand. A plain painting looks as usual.

**With other packs that change painting icons** (for example Vanilla Tweaks' Unique Painting Items): both replace `assets/minecraft/items/painting.json`, and Minecraft only uses the one from the pack higher in the list. To have both, make a third pack above them whose `painting.json` lists the `cases` of both.
