# Params: $(path), $(slot)
data modify storage mythcraft:temp shrinkId set value {}
$data modify storage mythcraft:temp shrinkId.id set from storage mythcraft:config $(path).location
function mythcraft:locations/unassign with storage mythcraft:temp shrinkId
$function mythcraft:locations/clear_slot_troops {slot:"$(slot)"}
