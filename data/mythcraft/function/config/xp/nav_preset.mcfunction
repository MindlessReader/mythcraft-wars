# adminNav 900..949: load preset (#nav - 900); 950..999: confirm deleting preset (#nav - 950); 1600..1649: delete it
scoreboard players operation #presetIndex mathCounter = #nav adminNav
execute if score #nav adminNav matches 900..949 run scoreboard players remove #presetIndex mathCounter 900
execute if score #nav adminNav matches 950..999 run scoreboard players remove #presetIndex mathCounter 950
execute if score #nav adminNav matches 1600..1649 run scoreboard players remove #presetIndex mathCounter 1600
execute store result storage mythcraft:temp presetArgs.i int 1 run scoreboard players get #presetIndex mathCounter
scoreboard players add #presetIndex mathCounter 1600
execute store result storage mythcraft:temp presetArgs.confirm int 1 run scoreboard players get #presetIndex mathCounter
execute if score #nav adminNav matches 900..949 run return run function mythcraft:config/xp/load_preset with storage mythcraft:temp presetArgs
execute if score #nav adminNav matches 950..999 run return run function mythcraft:config/xp/delete_confirm with storage mythcraft:temp presetArgs
function mythcraft:config/xp/delete_preset with storage mythcraft:temp presetArgs
