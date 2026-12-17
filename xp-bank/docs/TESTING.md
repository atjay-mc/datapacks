# XP Bank test checklist

**Not fully run.** Load the pack in a creative singleplayer world on 26.4 and look for errors in the log on load.

Handy commands:
- Reset XP: `/xp set @s 0 levels` then `/xp set @s 0 points`
- Check XP: `/xp query @s levels` and `/xp query @s points`
- Defaults: `/function xpbank:config/reset`, check with `/data get storage xpbank:config`

| # | Setup | Do | Expect |
|---|---|---|---|
| 1 | `/give @s glass_bottle 64`, `/xp set @s 300 levels` | `/trigger xpbank` | 64 plain Bottles o' Enchanting (no name, no extra text), hand empty, XP down by 640 points, "Filled 64 bottles (−N levels)" |
| 2 | 13 levels (247 points), `/give @s glass_bottle 64` | `/trigger xpbank` | 24 bottles (247 ÷ 10), 40 glass bottles left in hand, 7 points left |
| 3 | `/give @s glass_bottle 10`, XP for exactly 3 bottles (`/xp add @s 30 points`) | `/trigger xpbank` | 3 bottles, 7 glass bottles left, XP is 0 |
| 4 | Bottles in offhand only (`/item replace entity @s weapon.offhand with glass_bottle 5`), enough XP | `/trigger xpbank` | Offhand emptied, 5 bottles |
| 5 | Glass bottles in both hands, XP for only part | `/trigger xpbank` | Main hand filled first, offhand gets what is left |
| 6 | `/give @s shulker_box[container=[{slot:0,item:{id:"minecraft:glass_bottle",count:64}},{slot:1,item:{id:"minecraft:stone",count:5}},{slot:2,item:{id:"minecraft:glass_bottle",count:10}}]]`, hold it, lots of XP | `/trigger xpbank` | Shulker keeps the stone (slot 1) and no bottles; 74 bottles in inventory. A colored shulker also works |
| 6b | Same shulker, XP for 20 bottles | `/trigger xpbank` | 20 bottles; 54 bottles left in the shulker, stone intact |
| 7 | `/give @s bundle[bundle_contents=[{id:"minecraft:glass_bottle",count:10},{id:"minecraft:apple",count:3}]]`, hold it | `/trigger xpbank` | Bundle keeps 3 apples, no bottles |
| 8 | 0 XP, glass bottles in hand | `/trigger xpbank` | "Not enough XP", nothing changes |
| 9 | Empty hand, or a shulker with no bottles | `/trigger xpbank` | "No empty bottles in hand" |
| 10 | Levels 16 and 17 (`/xp set @s 17 levels`) | `/trigger xpbank` | Total before = 394; points after = 394 − 10 × bottles |
| 11 | Levels 31 and 32 | `/trigger xpbank` | Total before: level 31 = 1507, level 32 = 1628 |
| 12 | `/data modify storage xpbank:config cost set value 20` | `/trigger xpbank` | Each bottle now costs 20 points |
| 13 | Full inventory | `/trigger xpbank` | Bottles drop at your feet |

Point totals to check against (vanilla): level 16 = 352, level 17 = 394, level 30 = 1395, level 31 = 1507, level 32 = 1628.
