# Params: $(part) (equipment key), $(slot) (item slot name)
$data modify entity @e[type=item_display,tag=mwInvDisplay,limit=1] item set from storage mythcraft:temp invEntry.equipment.$(part)
$item replace entity @s $(slot) from entity @e[type=item_display,tag=mwInvDisplay,limit=1] contents
