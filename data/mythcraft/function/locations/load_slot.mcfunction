# Put a library location into a slot: copy its config in and record the assignment
# Params: $(path), $(slot), $(num), $(id)
# (a filtered write that matches nothing would append a new list entry, so skip ids not in the library)
$execute unless data storage mythcraft:config locations[{id:"$(id)"}] run return fail
$data modify storage mythcraft:config $(path) set from storage mythcraft:config locations[{id:"$(id)"}].data
$data modify storage mythcraft:config $(path).location set value "$(id)"
$data modify storage mythcraft:config $(path).markerTag set value "$(id)"
$data modify storage mythcraft:config locations[{id:"$(id)"}].slot set value "$(slot)"
$data modify storage mythcraft:config locations[{id:"$(id)"}].slotNum set value $(num)
$data modify storage mythcraft:config slotTags.$(slot) set value "$(id)"
