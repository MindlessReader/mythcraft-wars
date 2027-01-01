# Run as the raid boss: tether it back when it is more than 50 blocks from its own location's marker
# Params: $(markerTag)
$execute unless entity @e[type=marker,tag=spawnmarker_raidboss,tag=$(markerTag),distance=..50] run function mythcraft:raidboss/tether with storage mythcraft:raidboss
