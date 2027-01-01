# Tell the admin a city slot was added or removed. Params: $(label), $(path)
$data modify storage mythcraft:temp countMsg set value {label:"$(label)"}
$data modify storage mythcraft:temp countMsg.name set from storage mythcraft:config $(path).name
execute if data storage mythcraft:temp slotInfo.removed run return run function mythcraft:locations/count_msg_show {verb:"Removed",tail:" from the game (the location is kept)."}
function mythcraft:locations/count_msg_show {verb:"Added",tail:" to the game."}
