# Macro: p. Pops list[0], takes bottles out of it, keeps it in "out" unless emptied, then recurses.
$data modify storage xpbank:tmp it set from storage xpbank:tmp list[0]$(p)
function xpbank:use/stack
$data modify storage xpbank:tmp list[0]$(p) set from storage xpbank:tmp it
execute if score #keep xpbank.v matches 1 run data modify storage xpbank:tmp out append from storage xpbank:tmp list[0]
data remove storage xpbank:tmp list[0]
execute if data storage xpbank:tmp list[0] run function xpbank:use/step with storage xpbank:tmp ctx
