# Recursive: add a picker button for mythcraft:temp iter[0], then continue with the rest
execute unless data storage mythcraft:temp iter[0] run return 0
execute store result storage mythcraft:temp iter[0].nav int 1 run scoreboard players get #iterNav mathCounter
function mythcraft:locations/picker_button with storage mythcraft:temp iter[0]
data remove storage mythcraft:temp iter[0]
scoreboard players add #iterNav mathCounter 1
function mythcraft:locations/picker_step
