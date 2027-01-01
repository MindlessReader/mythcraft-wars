# Params: $(path), $(id)
# (a filtered write that matches nothing would append a new list entry, so skip ids not in the library)
$execute unless data storage mythcraft:config locations[{id:"$(id)"}] run return fail
$data modify storage mythcraft:config locations[{id:"$(id)"}].data set from storage mythcraft:config $(path)
