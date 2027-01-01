# Run as a marker punch box that was hit: an admin with the view on picks its marker up, or puts down the one they carry
tag @s add _mvHitNow
execute on attacker if entity @s[type=player,tag=admin,tag=showMarkers] run function mythcraft:admin/markers_view/punch
tag @s remove _mvHitNow
data remove entity @s attack
