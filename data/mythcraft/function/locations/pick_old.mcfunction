# Params: $(tPath) — store the target slot's current location id in mythcraft:temp pick.oldId
$data modify storage mythcraft:temp pick.oldId set from storage mythcraft:config $(tPath).location
