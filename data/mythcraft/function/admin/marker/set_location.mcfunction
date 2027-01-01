# Marker helper: the nearest marker's location is in slot $(path); count by its marker tag
# Params: $(path), $(label)
$data modify storage mythcraft:admin markerLocation set from storage mythcraft:config $(path).markerTag
$data modify storage mythcraft:admin locationDisplayName set from storage mythcraft:config $(path).name
