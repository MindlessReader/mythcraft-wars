# Params: $(i) — library index of the chosen location
function mythcraft:locations/save_all
$data modify storage mythcraft:temp pick set from storage mythcraft:config locations[$(i)]
execute unless data storage mythcraft:temp pick.id run return 0
data modify storage mythcraft:temp pick.name set from storage mythcraft:temp pick.data.name
data remove storage mythcraft:temp pick.data
data modify storage mythcraft:temp pick.tSlot set from storage mythcraft:nav pickSlot.slot
data modify storage mythcraft:temp pick.tPath set from storage mythcraft:nav pickSlot.path
data modify storage mythcraft:temp pick.tNum set from storage mythcraft:nav pickSlot.num
function mythcraft:locations/pick_old with storage mythcraft:temp pick
function mythcraft:locations/assign with storage mythcraft:temp pick
