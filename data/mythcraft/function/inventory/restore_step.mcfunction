# Recursive: put mythcraft:temp invIter[0] back in its inventory slot (0-8 hotbar, 9-35 main inventory)
execute unless data storage mythcraft:temp invIter[0] run return 0
execute store result storage mythcraft:temp invSlot.s int 1 run data get storage mythcraft:temp invIter[0].Slot
data remove storage mythcraft:temp invIter[0].Slot
data modify entity @e[type=item_display,tag=mwInvDisplay,limit=1] item set from storage mythcraft:temp invIter[0]
function mythcraft:inventory/restore_item with storage mythcraft:temp invSlot
data remove storage mythcraft:temp invIter[0]
function mythcraft:inventory/restore_step
