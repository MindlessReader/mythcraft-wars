# Params: $(i), $(confirm)
$execute unless data storage mythcraft:config xp.presets[$(i)] run return run function mythcraft:config/xp/presets
$data modify storage mythcraft:temp delName set from storage mythcraft:config xp.presets[$(i)].name
$data modify storage mythcraft:temp delConfirm set value $(confirm)
function mythcraft:config/xp/delete_confirm_show with storage mythcraft:temp
