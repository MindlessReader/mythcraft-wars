# adminNav 26: list unused locations; clicking one asks for confirmation (700 + index), confirming deletes (800 + index)
function mythcraft:locations/save_all
data modify storage mythcraft:temp pickActions set value []
data modify storage mythcraft:temp iter set from storage mythcraft:config locations
scoreboard players set #iterNav mathCounter 700
function mythcraft:locations/delete_step
data modify storage mythcraft:temp pickActions append value {label:{text:"Back"},width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set 22"}}
function mythcraft:locations/delete_show with storage mythcraft:temp
