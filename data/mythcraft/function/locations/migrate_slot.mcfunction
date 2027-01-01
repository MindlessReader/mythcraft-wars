# Turn one existing slot config into a library location (the location id is the slot's old marker tag,
# so markers placed before locations existed keep working without retagging)
# Params: $(id), $(path), $(slot), $(num)
$data modify storage mythcraft:config locations append value {id:"$(id)",slot:"$(slot)",slotNum:$(num)}
$data modify storage mythcraft:config locations[-1].data set from storage mythcraft:config $(path)
$data modify storage mythcraft:config $(path).location set value "$(id)"
$data modify storage mythcraft:config $(path).markerTag set value "$(id)"
$data modify storage mythcraft:config slotTags.$(slot) set value "$(id)"
