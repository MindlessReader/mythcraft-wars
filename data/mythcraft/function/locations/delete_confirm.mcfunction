# Params: $(i), $(confirm)
$execute store result score #iterSlot mathCounter run data get storage mythcraft:config locations[$(i)].slotNum
$execute unless data storage mythcraft:config locations[$(i)] run return run function mythcraft:locations/delete_menu
execute unless score #iterSlot mathCounter matches 0 run return run function mythcraft:locations/delete_menu
$data modify storage mythcraft:temp delName set from storage mythcraft:config locations[$(i)].data.name
$data modify storage mythcraft:temp delConfirm set value $(confirm)
function mythcraft:locations/delete_confirm_show with storage mythcraft:temp
