# In: #lvl, #pts (xpbank.v). Out: #total = total XP points (vanilla formula).
# 0-16: L*(L+6)   17-31: (L*(5L-81)+720)/2   32+: (L*(9L-325)+4440)/2
scoreboard players operation #total xpbank.v = #lvl xpbank.v
execute if score #lvl xpbank.v matches ..16 run scoreboard players add #total xpbank.v 6
execute if score #lvl xpbank.v matches 17..31 run scoreboard players operation #total xpbank.v *= #5 xpbank.v
execute if score #lvl xpbank.v matches 17..31 run scoreboard players remove #total xpbank.v 81
execute if score #lvl xpbank.v matches 32.. run scoreboard players operation #total xpbank.v *= #9 xpbank.v
execute if score #lvl xpbank.v matches 32.. run scoreboard players remove #total xpbank.v 325
scoreboard players operation #total xpbank.v *= #lvl xpbank.v
execute if score #lvl xpbank.v matches 17..31 run scoreboard players add #total xpbank.v 720
execute if score #lvl xpbank.v matches 32.. run scoreboard players add #total xpbank.v 4440
execute if score #lvl xpbank.v matches 17.. run scoreboard players operation #total xpbank.v /= #2 xpbank.v
scoreboard players operation #total xpbank.v += #pts xpbank.v
