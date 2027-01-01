# adminNav 500..699: put library location (#nav - 500) into the slot in mythcraft:nav pickSlot
execute if score QuestTracker gameRunning matches 1 run return run function mythcraft:locations/locked
scoreboard players operation #pickIndex mathCounter = #nav adminNav
scoreboard players remove #pickIndex mathCounter 500
execute store result storage mythcraft:temp pickArgs.i int 1 run scoreboard players get #pickIndex mathCounter
function mythcraft:locations/pick with storage mythcraft:temp pickArgs
function mythcraft:locations/open
