# Params: $(nav), $(slot) (the slot using this location, or "")
$data modify storage mythcraft:temp pickActions append value {label:["",{text:""},{text:" (unused)",color:"gray"}],width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set $(nav)"}}
data modify storage mythcraft:temp pickActions[-1].label[1].text set from storage mythcraft:temp iter[0].data.name
execute store result score #iterSlot mathCounter run data get storage mythcraft:temp iter[0].slotNum
$execute unless score #iterSlot mathCounter matches 0 run data modify storage mythcraft:temp pickActions[-1].label[2].text set value " ($(slot))"
$execute if data storage mythcraft:nav pickSlot{slot:"$(slot)"} run data modify storage mythcraft:temp pickActions[-1].label[1].color set value "green"
