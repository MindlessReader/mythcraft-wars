# Copy a uniformly random element of the list at mythcraft:temp $(list) to $(dest) ("<storage> <path>").
# Works for any list size (the old if-score chains only covered a fixed number of slots).
# Fails without changing $(dest) if the list is empty.
$execute store result score #pickMax mathCounter run data get storage mythcraft:temp $(list)
execute if score #pickMax mathCounter matches ..0 run return fail
scoreboard players remove #pickMax mathCounter 1
execute store result storage mythcraft:temp _pick.max int 1 run scoreboard players get #pickMax mathCounter
data modify storage mythcraft:temp _pick.index set value 0
execute if score #pickMax mathCounter matches 1.. run function mythcraft:random/roll with storage mythcraft:temp _pick
$data modify storage mythcraft:temp _pick.list set value "$(list)"
$data modify storage mythcraft:temp _pick.dest set value "$(dest)"
function mythcraft:random/take with storage mythcraft:temp _pick
