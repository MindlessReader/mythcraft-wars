# adminNav 700..799: confirm deleting library location (#nav - 700); 800..899: delete it
scoreboard players operation #delIndex mathCounter = #nav adminNav
scoreboard players remove #delIndex mathCounter 700
execute if score #delIndex mathCounter matches 100.. run scoreboard players remove #delIndex mathCounter 100
execute store result storage mythcraft:temp delArgs.i int 1 run scoreboard players get #delIndex mathCounter
scoreboard players operation #delConfirm mathCounter = #delIndex mathCounter
scoreboard players add #delConfirm mathCounter 800
execute store result storage mythcraft:temp delArgs.confirm int 1 run scoreboard players get #delConfirm mathCounter
execute if score #nav adminNav matches 700..799 run return run function mythcraft:locations/delete_confirm with storage mythcraft:temp delArgs
function mythcraft:locations/delete_do with storage mythcraft:temp delArgs
