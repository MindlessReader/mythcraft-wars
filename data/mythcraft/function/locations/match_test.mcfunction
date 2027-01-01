# Params: $(id), $(slotNum)
$execute if entity @s[tag=$(id)] run data modify storage mythcraft:temp matchedLoc set value "$(id)"
$execute if entity @s[tag=$(id)] run scoreboard players set #matchSlot mathCounter $(slotNum)
