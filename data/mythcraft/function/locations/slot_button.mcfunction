# Append a Locations screen button for one slot. Params: $(path), $(label), $(nav)
$data modify storage mythcraft:temp locActions append value {label:["",{text:"$(label): ",color:"gray"},{text:""}],width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set $(nav)"}}
$data modify storage mythcraft:temp locActions[-1].label[2].text set from storage mythcraft:config $(path).name
