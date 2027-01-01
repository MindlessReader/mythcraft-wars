# Params: $(cityId), $(nav)
$data modify storage mythcraft:temp conquerActions append value {label:{text:""},width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set $(nav)"}}
$data modify storage mythcraft:temp conquerActions[-1].label.text set from storage mythcraft:config cities.$(cityId).name
