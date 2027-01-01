# Mark a library location as not used by any slot. Params: $(id)
# (a filtered write that matches nothing would append a new list entry, so skip ids not in the library)
$execute unless data storage mythcraft:config locations[{id:"$(id)"}] run return fail
$data modify storage mythcraft:config locations[{id:"$(id)"}].slot set value ""
$data modify storage mythcraft:config locations[{id:"$(id)"}].slotNum set value 0
