# Put location $(id) ($(name)) into slot $(tSlot)/$(tPath)/$(tNum), which currently holds $(oldId).
# If $(id) is in another slot ($(slot), number $(slotNum)), that slot gets $(oldId) (swap);
# otherwise $(oldId) becomes unused.
$execute if data storage mythcraft:temp pick{id:"$(oldId)"} run return run tellraw @s {text:"[Mythcraft Wars] That location is already in $(tSlot).",color:"gray"}
$scoreboard players set #slotNum mathCounter $(slotNum)
function mythcraft:locations/slot_info
$execute if score #slotNum mathCounter matches 1.. run data modify storage mythcraft:temp slotInfo.id set value "$(oldId)"
execute if score #slotNum mathCounter matches 1.. run function mythcraft:locations/load_slot with storage mythcraft:temp slotInfo
execute if score #slotNum mathCounter matches 1.. run function mythcraft:locations/clear_slot_troops with storage mythcraft:temp slotInfo
$execute if score #slotNum mathCounter matches 0 run function mythcraft:locations/unassign {id:"$(oldId)"}
$function mythcraft:locations/load_slot {path:"$(tPath)",slot:"$(tSlot)",num:$(tNum),id:"$(id)"}
$function mythcraft:locations/clear_slot_troops {slot:"$(tSlot)"}
function mythcraft:locations/after_change
$tellraw @s [{text:"[Mythcraft Wars] ",color:"green"},{text:"$(name)",color:"yellow"},{text:" is now in $(tSlot).",color:"green"}]
