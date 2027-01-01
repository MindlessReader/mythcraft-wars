# Params: $(i) — delete library location i if it is unused
$execute store result score #iterSlot mathCounter run data get storage mythcraft:config locations[$(i)].slotNum
$execute unless data storage mythcraft:config locations[$(i)] run return run function mythcraft:locations/delete_menu
execute unless score #iterSlot mathCounter matches 0 run return run function mythcraft:locations/delete_menu
$data modify storage mythcraft:temp delName set from storage mythcraft:config locations[$(i)].data.name
function mythcraft:locations/delete_msg with storage mythcraft:temp
$data remove storage mythcraft:config locations[$(i)]
function mythcraft:locations/delete_menu
