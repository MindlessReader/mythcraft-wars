# Copy a slot's config back into the library entry of the location it holds. Params: $(path)
$data modify storage mythcraft:temp saveSlot set value {path:"$(path)"}
$data modify storage mythcraft:temp saveSlot.id set from storage mythcraft:config $(path).location
function mythcraft:locations/save_slot_do with storage mythcraft:temp saveSlot
