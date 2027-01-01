# Run as the admin who punched a marker box (_mvHitNow)
execute if entity @s[tag=mvCarrying] run return run function mythcraft:admin/markers_view/drop
function mythcraft:admin/markers_view/pickup
