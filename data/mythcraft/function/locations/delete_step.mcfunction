# Recursive: a delete button for every unused location in mythcraft:temp iter
execute unless data storage mythcraft:temp iter[0] run return 0
execute store result storage mythcraft:temp iter[0].nav int 1 run scoreboard players get #iterNav mathCounter
execute store result score #iterSlot mathCounter run data get storage mythcraft:temp iter[0].slotNum
execute if score #iterSlot mathCounter matches 0 run function mythcraft:locations/delete_button with storage mythcraft:temp iter[0]
data remove storage mythcraft:temp iter[0]
scoreboard players add #iterNav mathCounter 1
function mythcraft:locations/delete_step
