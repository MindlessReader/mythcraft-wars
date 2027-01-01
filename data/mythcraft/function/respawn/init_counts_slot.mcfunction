# Set one slot's troop counts to its configured caps
# Params: $(c) slot id, $(path) config path (cities.CityN / skillLocations.X)
$execute store result score $(c) troopCap run data get storage mythcraft:config $(path).troopCap
$execute store result score $(c) bossCap run data get storage mythcraft:config $(path).bossCap
$scoreboard players operation $(c) troopCount = $(c) troopCap
$scoreboard players operation $(c) bossCount = $(c) bossCap
$scoreboard players operation $(c) troopCountLastChecked = $(c) troopCap
$scoreboard players operation $(c) bossCountLastChecked = $(c) bossCap
$scoreboard players set $(c) regenActive 0
