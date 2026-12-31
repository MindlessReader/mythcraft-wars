# Troop indicator: show nearby city troop count on XP bar
# Called as each player at their position from tick

# Default: plan to clear XP bar (removed if a city is found)
tag @s add _clearTroopBar

# Find the nearest city spawnmarker within 100 blocks (exclude skill location markers) and read its city
# (one distance-limited lookup; checking tags on @e afterwards scanned every loaded entity 8 times)
scoreboard players set #indicatorCity mathCounter 0
execute as @e[type=marker,tag=spawnmarker,tag=!Attack,tag=!Defense,tag=!Magic,tag=!Special,distance=..100,limit=1,sort=nearest] run function mythcraft:troop_indicator/marker_city

execute if score #indicatorCity mathCounter matches 1 run function mythcraft:troop_indicator/show {cityName:"City1"}
execute if score #indicatorCity mathCounter matches 2 run function mythcraft:troop_indicator/show {cityName:"City2"}
execute if score #indicatorCity mathCounter matches 3 run function mythcraft:troop_indicator/show {cityName:"City3"}
execute if score #indicatorCity mathCounter matches 4 run function mythcraft:troop_indicator/show {cityName:"City4"}
execute if score #indicatorCity mathCounter matches 5 run function mythcraft:troop_indicator/show {cityName:"City5"}
execute if score #indicatorCity mathCounter matches 6 run function mythcraft:troop_indicator/show {cityName:"City6"}
execute if score #indicatorCity mathCounter matches 7 run function mythcraft:troop_indicator/show {cityName:"City7"}

# Clear XP bar if no city marker was found nearby
execute if entity @s[tag=_clearTroopBar] run xp set @s 0 levels
execute if entity @s[tag=_clearTroopBar] run xp set @s 0 points
tag @s remove _clearTroopBar
