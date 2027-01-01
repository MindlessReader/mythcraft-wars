# Return 1 if slot $(cityName)'s location markers ($(markerTag)) match its troop/boss caps, else 0
# (a mismatch usually means the location's chunks aren't loaded; caps of 0 skip the check)
$execute store result score _regularMarkers mathCounter if entity @e[type=marker,tag=spawnmarker_regular,tag=$(markerTag)]
$execute if score $(cityName) troopCap matches 1.. unless score _regularMarkers mathCounter = $(cityName) troopCap if entity @a[tag=debugMode] run say [DEBUG] Sync $(cityName): skipped — regular markers != troopCap
$execute if score $(cityName) troopCap matches 1.. unless score _regularMarkers mathCounter = $(cityName) troopCap run return 0
$execute store result score _bossMarkers mathCounter if entity @e[type=marker,tag=spawnmarker_boss,tag=$(markerTag)]
$execute if score $(cityName) bossCap matches 1.. unless score _bossMarkers mathCounter = $(cityName) bossCap if entity @a[tag=debugMode] run say [DEBUG] Sync $(cityName): skipped — boss markers != bossCap
$execute if score $(cityName) bossCap matches 1.. unless score _bossMarkers mathCounter = $(cityName) bossCap run return 0
return 1
