# Add city slot #newCount, filled with the first unused location
data remove storage mythcraft:temp freeLoc
data modify storage mythcraft:temp iter set from storage mythcraft:config locations
function mythcraft:locations/find_free
execute unless data storage mythcraft:temp freeLoc run return run tellraw @s {text:"[Mythcraft Wars] No unused location to add: create one with New Location (or free one) first.",color:"red"}
scoreboard players operation #slotNum mathCounter = #newCount mathCounter
function mythcraft:locations/slot_info
data modify storage mythcraft:temp slotInfo.id set from storage mythcraft:temp freeLoc
function mythcraft:locations/load_slot with storage mythcraft:temp slotInfo
function mythcraft:locations/clear_slot_troops with storage mythcraft:temp slotInfo
execute store result storage mythcraft:config game.cityCount int 1 run scoreboard players get #newCount mathCounter
function mythcraft:locations/after_change
function mythcraft:locations/count_msg with storage mythcraft:temp slotInfo
