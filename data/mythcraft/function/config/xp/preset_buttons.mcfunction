# Params: $(load), $(del) (adminNav ids); the label comes from iter[0].name
$data modify storage mythcraft:temp presetActions append value {label:["",{text:"Load "},{text:""}],width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set $(load)"}}
data modify storage mythcraft:temp presetActions[-1].label[2].text set from storage mythcraft:temp iter[0].name
$data modify storage mythcraft:temp presetActions append value {label:{text:"Delete",color:"red"},width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set $(del)"}}
