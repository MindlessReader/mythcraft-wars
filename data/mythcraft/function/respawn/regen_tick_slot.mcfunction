# Regen tick for one city: add one regular troop (or one boss once regulars are full)
# Params: $(c) — slot id (City1..)
scoreboard players set _didRegen mathCounter 0
$execute if score $(c) regenActive matches 1 unless score $(c) troopCount = $(c) troopCap run scoreboard players set _didRegen mathCounter 1
$execute if score _didRegen mathCounter matches 1 run scoreboard players add $(c) troopCount 1
$execute if score _didRegen mathCounter matches 1 if entity @a[tag=debugMode] run say [DEBUG] Regen tick: $(c) regular +1
$execute if score $(c) regenActive matches 1 if score _didRegen mathCounter matches 0 unless score $(c) bossCount = $(c) bossCap run scoreboard players add $(c) bossCount 1
$execute if score $(c) regenActive matches 1 if score _didRegen mathCounter matches 0 unless score $(c) bossCount = $(c) bossCap if entity @a[tag=debugMode] run say [DEBUG] Regen tick: $(c) boss +1
$execute if score $(c) regenActive matches 1 if score $(c) troopCount = $(c) troopCap if score $(c) bossCount = $(c) bossCap if entity @a[tag=debugMode] run say [DEBUG] Regen tick: $(c) fully regenerated
$execute if score $(c) regenActive matches 1 if score $(c) troopCount = $(c) troopCap if score $(c) bossCount = $(c) bossCap run scoreboard players set $(c) regenActive 2
