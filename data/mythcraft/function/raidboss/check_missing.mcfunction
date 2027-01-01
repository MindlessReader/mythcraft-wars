# Count seconds the raid boss (its body: split slime children don't count) is missing while its own location's spawn marker is loaded
# Params: $(markerTag) — marker tag of the boss's location, from mythcraft:raidboss
$execute if entity @e[type=marker,tag=spawnmarker_raidboss,tag=$(markerTag)] unless entity @e[tag=raidBoss,predicate=!mythcraft:slime_smallest] run scoreboard players add _raidBossMissing mathCounter 1
$execute unless entity @e[type=marker,tag=spawnmarker_raidboss,tag=$(markerTag)] run scoreboard players set _raidBossMissing mathCounter 0
execute if entity @e[tag=raidBoss,predicate=!mythcraft:slime_smallest] run scoreboard players set _raidBossMissing mathCounter 0
