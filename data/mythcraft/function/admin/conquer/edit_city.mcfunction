# Read city display name and open username input
# Params: $(cityId), $(cityNum)
$data modify storage mythcraft:temp cityDisplayName set from storage mythcraft:config cities.$(cityId).name
$data modify storage mythcraft:temp cityId set value "$(cityId)"
$data modify storage mythcraft:temp cityNum set value "$(cityNum)"
$data modify storage mythcraft:temp cityPad set from storage mythcraft:nav cityPads.$(cityId)
function mythcraft:admin/conquer/show_city with storage mythcraft:temp
