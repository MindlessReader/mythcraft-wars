# Save the player's own inventory, armor, offhand and XP before their first kit of the game, and empty the
# inventory (so nothing can be kept and then also given back). inventory/restore gives it all back once no game runs.
# Runs as the player. Entries in mythcraft:inventories saved, keyed by UUID.
execute if entity @s[tag=mwInvSaved] run return 0
data modify storage mythcraft:temp invEntry set value {}
data modify storage mythcraft:temp invEntry.UUID set from entity @s UUID
data modify storage mythcraft:temp invEntry.inv set from entity @s Inventory
data modify storage mythcraft:temp invEntry.equipment set from entity @s equipment
execute store result storage mythcraft:temp invEntry.xpLevels int 1 run xp query @s levels
execute store result storage mythcraft:temp invEntry.xpPoints int 1 run xp query @s points
function mythcraft:inventory/save_do with storage mythcraft:temp invEntry
tag @s add mwInvSaved
clear @s
xp set @s 0 levels
xp set @s 0 points
tellraw @s {text:"[Mythcraft Wars] Your inventory and XP are saved. You get them back when the game ends.",color:"green"}
