# Custom Paintings

Adds new paintings to Minecraft 26.3 and 26.4. No mods needed.

It has two parts, and you need both:
- `datapack/` tells the game which paintings exist.
- `resourcepack/` holds their images.

## Install

Download both zips from the [Releases page](https://github.com/atjay-mc/datapacks/releases). Don't unzip them.

1. Put `custom-paintings-datapack-<version>.zip` in your world's `datapacks` folder. On a server, that is the server world's folder.
2. Put `custom-paintings-resourcepack-<version>.zip` in your `resourcepacks` folder and turn it on in **Options > Resource Packs**.
3. Restart the world. Painting variants are only loaded when a world starts, so `/reload` is not enough.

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
   	"title": { "text": "Sunset" },
   	"author": { "text": "1atharvad" }
   }
   ```

   `width` and `height` are in blocks, from 1 to 16.
3. Add `"custom_paintings:sunset"` to the `values` list in `datapack/data/minecraft/tags/painting_variant/placeable.json`.
4. Give the item its own icon:
   - Save the icon layer as `resourcepack/assets/custom_paintings/textures/item/sunset.png`: a 64x64 transparent image with a small version of the picture in the rectangle 44 wide and 32 tall, 12 from the left and 20 from the top. That is the canvas of the normal painting item, which is drawn underneath.
   - Copy `resourcepack/assets/custom_paintings/models/item/temple_1.json` to `sunset.json` next to it, and change `temple_1` to `sunset` inside.
   - Add a case for `custom_paintings:sunset` to `resourcepack/assets/minecraft/items/painting.json`, like the others.

## Item icons

A painting item that holds one of these paintings (from the creative inventory or `/give`) looks like the normal painting item with that picture on its canvas, in your inventory and in your hand. A plain painting looks as usual.
