# Marker view: once a second, a glowing block display (seen through walls) marks the block each spawn marker within
# 64 blocks of an admin with the view on spawns troops in. Displays no longer needed (view off, out of range,
# tier/location changed) are removed. Glow shows to everyone nearby; it is vanilla's outline, not per-player
execute store result score #markerView mathCounter run time query gametime
scoreboard players operation #markerView mathCounter %= C_20 mathCounter
execute unless score #markerView mathCounter matches 0 run return 0
execute unless entity @a[tag=admin,tag=showMarkers] unless entity @e[type=block_display,tag=mwMarkerView] run return 0

tag @e[type=block_display,tag=mwMarkerView] add _mvStale
execute as @a[tag=admin,tag=showMarkers] at @s as @e[type=marker,tag=spawnmarker,distance=..64] unless score @s markerVer = #markerVer markerVer run function mythcraft:troop_indicator/resolve
execute as @a[tag=admin,tag=showMarkers] at @s as @e[type=marker,tag=spawnmarker,distance=..64] at @s align xyz run function mythcraft:admin/markers_view/marker
kill @e[type=block_display,tag=_mvStale]
