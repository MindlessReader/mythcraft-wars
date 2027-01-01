# Sync actual troop entities to scoreboard counts for a skill location
# Params: $(locationName), $(locationId)
# Skips if chunks aren't loaded (marker count != cap)

# Marker tag of the location in this slot, and load validation (marker counts must match the caps)
$data modify storage mythcraft:temp markerArgs set value {cityName:"$(locationName)"}
$data modify storage mythcraft:temp markerArgs.markerTag set from storage mythcraft:config slotTags.$(locationName)
execute store result score _markersOk mathCounter run function mythcraft:respawn/check_markers with storage mythcraft:temp markerArgs
execute if score _markersOk mathCounter matches 0 run return 0

# Set up temp for spawning
$data modify storage mythcraft:temp cityName set value "$(locationName)"
$data modify storage mythcraft:temp cityId set value "$(locationId)"
data modify storage mythcraft:temp teamName set value "Unaligned"
$data modify storage mythcraft:temp cityDisplayName set from storage mythcraft:config skillLocations.$(locationId).name
$data modify storage mythcraft:temp markerTag set from storage mythcraft:config slotTags.$(locationName)

# --- Regular troop sync ---
$execute store result score _actualRegular mathCounter if entity @e[type=!marker,tag=cityTroop,tag=regularTroop,tag=$(locationName)]

# Calculate deficit
$scoreboard players operation _deficit mathCounter = $(locationName) troopCount
scoreboard players operation _deficit mathCounter -= _actualRegular mathCounter

# Spawn missing regulars
$execute if score _deficit mathCounter matches 1.. if entity @a[tag=debugMode] run say [DEBUG] Sync $(locationName): regular deficit — spawning troops
$execute if score _deficit mathCounter matches 1.. run data modify storage mythcraft:temp regularPool set from storage mythcraft:config skillLocations.$(locationId).regularPool
execute if score _deficit mathCounter matches 1.. run data modify storage mythcraft:temp poolType set value "regular"
execute if score _deficit mathCounter matches 1.. run scoreboard players operation _spawnRemaining mathCounter = _deficit mathCounter
execute if score _deficit mathCounter matches 1.. run function mythcraft:respawn/spawn_loop with storage mythcraft:temp

# Kill one excess per pass if needed
$execute if score _deficit mathCounter matches ..-1 if entity @a[tag=debugMode] run say [DEBUG] Sync $(locationName): regular excess — killing one
$execute if score _deficit mathCounter matches ..-1 as @e[type=!marker,tag=cityTroop,tag=regularTroop,tag=$(locationName),sort=random,limit=1] run kill @s

# --- Boss troop sync ---
$execute store result score _actualBoss mathCounter if entity @e[type=!marker,tag=cityTroop,tag=bossTroop,tag=$(locationName)]

# Calculate deficit
$scoreboard players operation _deficit mathCounter = $(locationName) bossCount
scoreboard players operation _deficit mathCounter -= _actualBoss mathCounter

# Spawn missing bosses
$execute if score _deficit mathCounter matches 1.. if entity @a[tag=debugMode] run say [DEBUG] Sync $(locationName): boss deficit — spawning troops
$execute if score _deficit mathCounter matches 1.. run data modify storage mythcraft:temp bossPool set from storage mythcraft:config skillLocations.$(locationId).bossPool
execute if score _deficit mathCounter matches 1.. run data modify storage mythcraft:temp poolType set value "boss"
execute if score _deficit mathCounter matches 1.. run scoreboard players operation _spawnRemaining mathCounter = _deficit mathCounter
execute if score _deficit mathCounter matches 1.. run function mythcraft:respawn/spawn_loop with storage mythcraft:temp

# Kill one excess per pass if needed
$execute if score _deficit mathCounter matches ..-1 if entity @a[tag=debugMode] run say [DEBUG] Sync $(locationName): boss excess — killing one
$execute if score _deficit mathCounter matches ..-1 as @e[type=!marker,tag=cityTroop,tag=bossTroop,tag=$(locationName),sort=random,limit=1] run kill @s

# Apply slowness
$effect give @e[tag=cityTroop,tag=$(locationName)] slowness infinite 9 true
