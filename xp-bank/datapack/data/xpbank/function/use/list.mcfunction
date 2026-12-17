# Macro: c (component id), p (path to the stack inside one list entry: ".item" for container, "" for bundle).
$execute unless data storage xpbank:tmp box.components."$(c)" run return 0
$data modify storage xpbank:tmp list set from storage xpbank:tmp box.components."$(c)"
data modify storage xpbank:tmp out set value []
$data modify storage xpbank:tmp ctx set value {p:"$(p)"}
execute if data storage xpbank:tmp list[0] run function xpbank:use/step with storage xpbank:tmp ctx
$data modify storage xpbank:tmp box.components."$(c)" set from storage xpbank:tmp out
