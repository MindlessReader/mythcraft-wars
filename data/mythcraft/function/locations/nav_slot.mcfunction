# adminNav 301.. : open the location picker for slot (#nav - 300)
execute if score QuestTracker gameRunning matches 1 run return run function mythcraft:locations/locked
scoreboard players operation #slotNum mathCounter = #nav adminNav
scoreboard players remove #slotNum mathCounter 300
function mythcraft:locations/slot_info
execute unless data storage mythcraft:temp slotInfo run return run function mythcraft:locations/open
data modify storage mythcraft:nav pickSlot set from storage mythcraft:temp slotInfo
function mythcraft:locations/picker
