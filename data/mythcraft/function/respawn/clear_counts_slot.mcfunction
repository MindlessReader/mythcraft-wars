# Zero the troop counts of an inactive city slot so nothing spawns or regenerates there
# Params: $(c) slot id
$scoreboard players set $(c) troopCap 0
$scoreboard players set $(c) bossCap 0
$scoreboard players set $(c) troopCount 0
$scoreboard players set $(c) bossCount 0
$scoreboard players set $(c) troopCountLastChecked 0
$scoreboard players set $(c) bossCountLastChecked 0
$scoreboard players set $(c) regenActive 0
