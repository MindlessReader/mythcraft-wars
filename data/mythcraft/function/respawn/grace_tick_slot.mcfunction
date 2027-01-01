# Grace tick for one city: count down and end the grace period at 0
# Params: $(c) — slot id (City1..)
$execute if score $(c) graceTimer matches 1.. run scoreboard players remove $(c) graceTimer 1
$execute if score $(c) graceTimer matches 1.. run scoreboard players set _anyGrace mathCounter 1
$execute if score $(c) graceTimer matches 0 if entity @e[tag=_gracePeriod,tag=$(c),limit=1] run function mythcraft:respawn/end_grace {cityId:$(c)}
