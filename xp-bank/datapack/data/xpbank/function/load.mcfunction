scoreboard objectives add xpbank trigger
scoreboard objectives add xpbank.v dummy
scoreboard players set #2 xpbank.v 2
scoreboard players set #5 xpbank.v 5
scoreboard players set #9 xpbank.v 9
execute unless data storage xpbank:config cost run function xpbank:config/reset
