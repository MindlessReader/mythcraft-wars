# Params: $(cityId), $(n), $(nav)
$data modify storage mythcraft:temp cfgActions append value {label:["",{text:"City $(n): ",color:"gray"},{text:""}],width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set $(nav)"}}
$data modify storage mythcraft:temp cfgActions[-1].label[2].text set from storage mythcraft:config cities.$(cityId).name
