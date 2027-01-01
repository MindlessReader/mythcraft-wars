# Spawn one random regular troop at each regular marker and one boss at each boss marker of the
# location in slot $(cityName) (marker tag $(markerTag)); pools/team/names are already in mythcraft:temp
$execute as @e[type=marker,tag=spawnmarker_regular,tag=$(markerTag)] at @s run function mythcraft:respawn/pick_regular
$execute if data storage mythcraft:config cities.$(cityName).bossPool[0] as @e[type=marker,tag=spawnmarker_boss,tag=$(markerTag)] at @s run function mythcraft:respawn/pick_boss
