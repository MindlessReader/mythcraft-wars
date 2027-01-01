# Make one city Unaligned and spawn its troops (masterspawn)
# Params: $(c) slot id
$data modify storage mythcraft:temp cityId set value "$(c)"
$data modify storage mythcraft:temp cityDisplayName set from storage mythcraft:config cities.$(c).name
function mythcraft:conquer with storage mythcraft:temp
