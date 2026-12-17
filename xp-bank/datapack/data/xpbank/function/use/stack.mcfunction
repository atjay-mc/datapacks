# Takes up to #rem bottles out of storage item "it". Sets #keep to 0 if the stack is now empty.
scoreboard players set #keep xpbank.v 1
execute unless data storage xpbank:tmp it{id:"minecraft:glass_bottle"} run return 0
execute store result score #cnt xpbank.v run data get storage xpbank:tmp it.count
scoreboard players operation #seen xpbank.v += #cnt xpbank.v
scoreboard players operation #take xpbank.v = #cnt xpbank.v
scoreboard players operation #take xpbank.v < #rem xpbank.v
scoreboard players operation #rem xpbank.v -= #take xpbank.v
scoreboard players operation #filled xpbank.v += #take xpbank.v
scoreboard players operation #cnt xpbank.v -= #take xpbank.v
execute store result storage xpbank:tmp it.count int 1 run scoreboard players get #cnt xpbank.v
execute if score #cnt xpbank.v matches 0 run scoreboard players set #keep xpbank.v 0
