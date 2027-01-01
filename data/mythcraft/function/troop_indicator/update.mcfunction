# Troop indicator: show nearby city troop count on XP bar
# Called as each player at their position from tick

# Default: plan to clear XP bar (removed if a city is found)
tag @s add _clearTroopBar

# Nearest spawn marker within 100 blocks whose location is in a city slot. Each marker caches its slot in
# markerSlot (troop_indicator/resolve, redone when #markerVer changes after slot or marker changes)
scoreboard players set #indicatorCity mathCounter 0
execute as @e[type=marker,tag=spawnmarker,distance=..100] unless score @s markerVer = #markerVer markerVer run function mythcraft:troop_indicator/resolve
execute as @e[type=marker,tag=spawnmarker,distance=..100,scores={markerSlot=1..99},limit=1,sort=nearest] run function mythcraft:troop_indicator/marker_city
function mythcraft:troop_indicator/show_slot

# Clear XP bar if no city marker was found nearby
execute if entity @s[tag=_clearTroopBar] run xp set @s 0 levels
execute if entity @s[tag=_clearTroopBar] run xp set @s 0 points
tag @s remove _clearTroopBar
