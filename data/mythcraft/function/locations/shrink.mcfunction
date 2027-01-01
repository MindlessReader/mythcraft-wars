# Remove the last city slot (#oldCount): its location becomes unused and its troops are removed
scoreboard players operation #slotNum mathCounter = #oldCount mathCounter
function mythcraft:locations/slot_info
function mythcraft:locations/shrink_do with storage mythcraft:temp slotInfo
execute store result storage mythcraft:config game.cityCount int 1 run scoreboard players get #newCount mathCounter
function mythcraft:locations/after_change
data modify storage mythcraft:temp slotInfo.removed set value 1b
function mythcraft:locations/count_msg with storage mythcraft:temp slotInfo
