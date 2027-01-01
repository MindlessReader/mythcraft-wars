# Give a "Set Marker Location" egg for one slot. Params: $(path), $(tag) (setmarker_<slot>)
$data modify storage mythcraft:temp egg set value {tag:"$(tag)"}
$data modify storage mythcraft:temp egg.name set from storage mythcraft:config $(path).name
function mythcraft:markers/give_slot_egg_do with storage mythcraft:temp egg
