# Remove a slot's troops after its location changed (respawn_pass spawns the new location's troops)
# Params: $(slot)
$execute as @e[type=!marker,tag=cityTroop,tag=$(slot)] run tp @s ~ -100 ~
$kill @e[type=!marker,tag=cityTroop,tag=$(slot)]
$scoreboard players set $(slot) cityOwnership 0
$scoreboard players set $(slot) graceTimer 0
