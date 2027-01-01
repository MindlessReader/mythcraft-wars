# adminNav 27: XP presets list: Load (900 + index) and Delete (950 + index, asks to confirm; 1600 + index deletes)
data modify storage mythcraft:temp presetActions set value []
data modify storage mythcraft:temp iter set from storage mythcraft:config xp.presets
scoreboard players set #iterNav mathCounter 0
function mythcraft:config/xp/presets_step
data modify storage mythcraft:temp presetActions append value {label:{text:"Back"},width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set 14"}}
function mythcraft:config/xp/detect_preset
function mythcraft:config/xp/presets_show with storage mythcraft:temp
