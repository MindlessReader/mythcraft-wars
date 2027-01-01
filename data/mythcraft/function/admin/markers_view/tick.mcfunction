# Marker view. Every tick: admins' punches on marker boxes (pick up / put down) and carried markers following their
# admin. Once a second, a glowing block display (seen through walls) marks the block each spawn marker within
# 64 blocks of an admin with the view on spawns troops in. Displays no longer needed (view off, out of range,
# tier/location changed) are removed. Glow shows to everyone nearby; it is vanilla's outline, not per-player
execute if entity @a[tag=admin,tag=showMarkers] as @e[type=interaction,tag=mvHit] if data entity @s attack run function mythcraft:admin/markers_view/hit
execute as @a[tag=mvCarrying] at @s run function mythcraft:admin/markers_view/carry

execute store result score #markerView mathCounter run time query gametime
scoreboard players operation #markerView mathCounter %= C_20 mathCounter
execute unless score #markerView mathCounter matches 0 run return 0
execute unless entity @a[tag=admin,tag=showMarkers] unless entity @e[tag=mwMarkerView] run return 0

tag @e[tag=mwMarkerView] add _mvStale
execute as @a[tag=admin,tag=showMarkers] at @s as @e[type=marker,tag=spawnmarker,distance=..64] unless score @s markerVer = #markerVer markerVer run function mythcraft:troop_indicator/resolve
execute as @a[tag=admin,tag=showMarkers] at @s as @e[type=marker,tag=spawnmarker,tag=!mvCarried,distance=..64] at @s align xyz run function mythcraft:admin/markers_view/marker
tag @e[tag=mvCarriedShow] remove _mvStale
kill @e[tag=_mvStale]
