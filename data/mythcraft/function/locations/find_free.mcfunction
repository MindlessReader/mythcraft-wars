# Recursive: set mythcraft:temp freeLoc to the id of the first library location with slotNum 0
execute unless data storage mythcraft:temp iter[0] run return 0
execute store result score #iterSlot mathCounter run data get storage mythcraft:temp iter[0].slotNum
execute if score #iterSlot mathCounter matches 0 run return run data modify storage mythcraft:temp freeLoc set from storage mythcraft:temp iter[0].id
data remove storage mythcraft:temp iter[0]
function mythcraft:locations/find_free
