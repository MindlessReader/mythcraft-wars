# Location picker for the slot in mythcraft:nav pickSlot: one button per library location (adminNav 500 + index)
function mythcraft:locations/save_all
data modify storage mythcraft:temp pickActions set value []
data modify storage mythcraft:temp iter set from storage mythcraft:config locations
scoreboard players set #iterNav mathCounter 500
function mythcraft:locations/picker_step
data modify storage mythcraft:temp pickActions append value {label:{text:"Back"},width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set 22"}}
data modify storage mythcraft:temp pickLabel set from storage mythcraft:nav pickSlot.label
function mythcraft:locations/picker_show with storage mythcraft:temp
