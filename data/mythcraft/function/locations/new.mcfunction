# adminNav 25: create an unused location with default settings (id loc_<n>, markers get that tag)
execute store result storage mythcraft:temp newLoc.n int 1 run data get storage mythcraft:config nextLocationNum
function mythcraft:locations/new_do with storage mythcraft:temp newLoc
execute store result score #nextLoc mathCounter run data get storage mythcraft:config nextLocationNum
scoreboard players add #nextLoc mathCounter 1
execute store result storage mythcraft:config nextLocationNum int 1 run scoreboard players get #nextLoc mathCounter
function mythcraft:locations/open
