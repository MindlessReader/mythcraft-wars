# Give a player back what inventory/save stored (runs from tick once no game is running, for living players only,
# so players who were offline or dead when the game ended get it when they're back). Runs as the player.
data modify storage mythcraft:temp invArgs set value {}
data modify storage mythcraft:temp invArgs.UUID set from entity @s UUID
data remove storage mythcraft:temp invEntry
function mythcraft:inventory/restore_load with storage mythcraft:temp invArgs
tag @s remove mwInvSaved
execute unless data storage mythcraft:temp invEntry run return 0

# the game's kit and class armor go
clear @s
attribute @s minecraft:armor modifier remove mythcraft:class_armor
attribute @s minecraft:armor_toughness modifier remove mythcraft:class_toughness

# items go through an item display: players' inventories can't be written with data modify
summon item_display ~ ~ ~ {Tags:["mwInvDisplay"]}
data modify storage mythcraft:temp invIter set from storage mythcraft:temp invEntry.inv
function mythcraft:inventory/restore_step
execute if data storage mythcraft:temp invEntry.equipment.head run function mythcraft:inventory/restore_slot {part:"head",slot:"armor.head"}
execute if data storage mythcraft:temp invEntry.equipment.chest run function mythcraft:inventory/restore_slot {part:"chest",slot:"armor.chest"}
execute if data storage mythcraft:temp invEntry.equipment.legs run function mythcraft:inventory/restore_slot {part:"legs",slot:"armor.legs"}
execute if data storage mythcraft:temp invEntry.equipment.feet run function mythcraft:inventory/restore_slot {part:"feet",slot:"armor.feet"}
execute if data storage mythcraft:temp invEntry.equipment.offhand run function mythcraft:inventory/restore_slot {part:"offhand",slot:"weapon.offhand"}
kill @e[type=item_display,tag=mwInvDisplay]

function mythcraft:inventory/restore_xp with storage mythcraft:temp invEntry
function mythcraft:inventory/restore_forget with storage mythcraft:temp invArgs
tellraw @s {text:"[Mythcraft Wars] Your inventory and XP are back.",color:"green"}
