# Marker Helper: detect nearest marker and identify its location
scoreboard players set @s adminAction 0

# Block if another admin is already counting
execute if entity @a[tag=markerHelperActive] run tellraw @s [{color:"red",text:"[Admin] Marker helper is already active for another player."}]
execute if entity @a[tag=markerHelperActive] run return 0

# Clean up any previous detection tag
tag @e[type=marker,tag=_nearestMarker] remove _nearestMarker

# Tag nearest spawnmarker within 100 blocks
execute at @s run tag @e[type=marker,tag=spawnmarker,sort=nearest,limit=1,distance=..100] add _nearestMarker

# Check if any marker was found
execute unless entity @e[tag=_nearestMarker] run tellraw @s [{color:"red",text:"[Admin] No spawn marker found within 100 blocks."}]
execute unless entity @e[tag=_nearestMarker] run return 0

# Detect location by checking tags on the nearest marker
data modify storage mythcraft:admin markerLocation set value ""
data modify storage mythcraft:admin locationDisplayName set value ""

execute as @e[tag=_nearestMarker,limit=1] run function mythcraft:locations/match_marker
scoreboard players operation #slotNum mathCounter = #matchSlot mathCounter
execute if score #matchSlot mathCounter matches 1.. run function mythcraft:locations/slot_info
execute if score #matchSlot mathCounter matches 1.. run function mythcraft:admin/marker/set_location with storage mythcraft:temp slotInfo
execute if score #matchSlot mathCounter matches 0 run tellraw @s {text:"[Admin] The nearest marker belongs to a location that isn't in a slot (see Config > Locations).",color:"red"}
execute if score #matchSlot mathCounter matches 0 run tag @e[tag=_nearestMarker] remove _nearestMarker
execute if score #matchSlot mathCounter matches 0 run return 0

# Detect marker tier for info display
data modify storage mythcraft:admin markerTier set value "unknown"
execute if entity @e[tag=_nearestMarker,tag=spawnmarker_regular] run data modify storage mythcraft:admin markerTier set value "Regular"
execute if entity @e[tag=_nearestMarker,tag=spawnmarker_boss] run data modify storage mythcraft:admin markerTier set value "Boss"
execute if entity @e[tag=_nearestMarker,tag=spawnmarker_raidboss] run data modify storage mythcraft:admin markerTier set value "Raid Boss"

# Error: marker has no location tag
execute if data storage mythcraft:admin {markerLocation:""} run tellraw @s [{color:"red",text:"[Admin] Nearest marker has no location tag assigned."}]
execute if data storage mythcraft:admin {markerLocation:""} run tag @e[tag=_nearestMarker] remove _nearestMarker
execute if data storage mythcraft:admin {markerLocation:""} run return 0

# Show confirmation dialog
function mythcraft:admin/marker/show_confirm with storage mythcraft:admin
