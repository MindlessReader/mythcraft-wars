# Count seconds the raid boss is missing while its own location's spawn marker is loaded
# Params: $(cityName) — the boss's location tag (e.g. "City6", "Attack"), from mythcraft:raidboss
$execute if entity @e[type=marker,tag=spawnmarker_raidboss,tag=$(cityName)] unless entity @e[tag=raidBoss] run scoreboard players add _raidBossMissing mathCounter 1
$execute unless entity @e[type=marker,tag=spawnmarker_raidboss,tag=$(cityName)] run scoreboard players set _raidBossMissing mathCounter 0
execute if entity @e[tag=raidBoss] run scoreboard players set _raidBossMissing mathCounter 0
