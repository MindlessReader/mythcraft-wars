# Recursive: Load and Delete buttons for mythcraft:temp iter[0], then the rest (at most 50 presets)
execute unless data storage mythcraft:temp iter[0] run return 0
execute if score #iterNav mathCounter matches 50.. run return 0
execute store result storage mythcraft:temp iter[0].load int 1 run scoreboard players add #iterNav mathCounter 900
execute store result storage mythcraft:temp iter[0].del int 1 run scoreboard players add #iterNav mathCounter 50
scoreboard players remove #iterNav mathCounter 950
function mythcraft:config/xp/preset_buttons with storage mythcraft:temp iter[0]
data remove storage mythcraft:temp iter[0]
scoreboard players add #iterNav mathCounter 1
function mythcraft:config/xp/presets_step
