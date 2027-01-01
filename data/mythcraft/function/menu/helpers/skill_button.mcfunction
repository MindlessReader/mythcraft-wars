# Append a skill location teleport button. Params: $(skill), $(color), $(id) (teleportLocation 101-104)
$data modify storage mythcraft:temp menuActions append value {label:{text:"",color:"$(color)"},tooltip:{text:"Click to teleport"},width:150,action:{type:"minecraft:run_command",command:"trigger teleportLocation set $(id)"}}
$data modify storage mythcraft:temp menuActions[-1].label.text set from storage mythcraft:config skillLocations.$(skill).name
