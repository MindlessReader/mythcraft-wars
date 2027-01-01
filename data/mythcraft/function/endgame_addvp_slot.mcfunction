# Add one city's victory points to its owner. Params: $(cityId)
$data modify storage mythcraft:temp cityId set value "$(cityId)"
$data modify storage mythcraft:temp vpValue set from storage mythcraft:config cities.$(cityId).vpValue
function mythcraft:endgame_addvp with storage mythcraft:temp
