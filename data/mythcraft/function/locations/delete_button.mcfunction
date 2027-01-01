# Params: $(nav)
$data modify storage mythcraft:temp pickActions append value {label:{text:"",color:"red"},width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set $(nav)"}}
data modify storage mythcraft:temp pickActions[-1].label.text set from storage mythcraft:temp iter[0].data.name
