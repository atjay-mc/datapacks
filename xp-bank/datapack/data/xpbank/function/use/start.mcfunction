# As the player, at the player, when /trigger xpbank was used.
scoreboard players set @s xpbank 0
execute store result score #lvl xpbank.v run xp query @s levels
execute store result score #pts xpbank.v run xp query @s points
function xpbank:xp/total
execute store result score #cost xpbank.v run data get storage xpbank:config cost
execute unless score #cost xpbank.v matches 1.. run return run title @s actionbar "XP Bank: cost must be 1 or more (run /function xpbank:config/reset)"
scoreboard players operation #rem xpbank.v = #total xpbank.v
scoreboard players operation #rem xpbank.v /= #cost xpbank.v
scoreboard players set #filled xpbank.v 0
scoreboard players set #seen xpbank.v 0

# Scratch entity used to read/write held items as NBT.
summon item_display ~ ~ ~ {Tags:["xpbank_tmp"]}
function xpbank:use/slot {slot:"weapon.mainhand"}
function xpbank:use/slot {slot:"weapon.offhand"}
kill @e[type=item_display,tag=xpbank_tmp]

execute if score #seen xpbank.v matches 0 run return run title @s actionbar "No empty bottles in hand"
execute if score #filled xpbank.v matches 0 run return run title @s actionbar "Not enough XP"

# Plain vanilla bottles: give them first, then pay.
execute store result storage xpbank:tmp g.n int 1 run scoreboard players get #filled xpbank.v
function xpbank:use/give with storage xpbank:tmp g
scoreboard players operation #spent xpbank.v = #filled xpbank.v
scoreboard players operation #spent xpbank.v *= #cost xpbank.v
scoreboard players operation #total xpbank.v -= #spent xpbank.v
execute store result storage xpbank:tmp x.total int 1 run scoreboard players get #total xpbank.v
xp set @s 0 levels
xp set @s 0 points
function xpbank:xp/add with storage xpbank:tmp x

execute store result score #lvl2 xpbank.v run xp query @s levels
scoreboard players operation #lvl xpbank.v -= #lvl2 xpbank.v
title @s actionbar [{text:"Filled "},{score:{name:"#filled",objective:"xpbank.v"}},{text:" bottles (−"},{score:{name:"#lvl",objective:"xpbank.v"}},{text:" levels)"}]
