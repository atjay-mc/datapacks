# Macro: slot. Read the slot into storage box, remove bottles from it, write it back if anything changed.
scoreboard players operation #prev xpbank.v = #filled xpbank.v
data modify storage xpbank:tmp box set value {}
$item replace entity @n[type=item_display,tag=xpbank_tmp] contents from entity @s $(slot)
data modify storage xpbank:tmp box set from entity @n[type=item_display,tag=xpbank_tmp] item
execute if data storage xpbank:tmp box{id:"minecraft:glass_bottle"} run function xpbank:use/direct
$execute if items entity @s $(slot) #minecraft:shulker_boxes run function xpbank:use/list {c:"minecraft:container",p:".item"}
$execute if items entity @s $(slot) #minecraft:bundles run function xpbank:use/list {c:"minecraft:bundle_contents",p:""}
execute if score #filled xpbank.v = #prev xpbank.v run return 0
$execute if data storage xpbank:tmp box{count:0} run return run item replace entity @s $(slot) with air
data modify entity @n[type=item_display,tag=xpbank_tmp] item set from storage xpbank:tmp box
$item replace entity @s $(slot) from entity @n[type=item_display,tag=xpbank_tmp] contents
