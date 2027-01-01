# Regen check for one city: activate regen if counts are unchanged since the last check and below cap
# Params: $(c) — slot id (City1..)
$execute if score $(c) regenActive matches 0 if score $(c) troopCount = $(c) troopCountLastChecked if score $(c) bossCount = $(c) bossCountLastChecked unless score $(c) troopCount = $(c) troopCap run scoreboard players set $(c) regenActive 1
$execute if score $(c) regenActive matches 0 if score $(c) troopCount = $(c) troopCountLastChecked if score $(c) bossCount = $(c) bossCountLastChecked if score $(c) troopCount = $(c) troopCap unless score $(c) bossCount = $(c) bossCap run scoreboard players set $(c) regenActive 1
$execute if score $(c) regenActive matches 1 if entity @a[tag=debugMode] run say [DEBUG] Regen check: $(c) regen active
$execute if score $(c) regenActive matches 0 run scoreboard players operation $(c) troopCountLastChecked = $(c) troopCount
$execute if score $(c) regenActive matches 0 run scoreboard players operation $(c) bossCountLastChecked = $(c) bossCount
