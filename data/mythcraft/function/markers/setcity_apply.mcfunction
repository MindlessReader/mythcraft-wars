# Params: $(path) — the slot whose location the nearby markers get
data modify storage mythcraft:temp setMarkerTag set value {}
$data modify storage mythcraft:temp setMarkerTag.t set from storage mythcraft:config $(path).markerTag
data modify storage mythcraft:temp mIter set from storage mythcraft:config locations
function mythcraft:markers/untag_step
function mythcraft:markers/setcity_tag with storage mythcraft:temp setMarkerTag
