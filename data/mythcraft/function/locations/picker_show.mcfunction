# Params: $(pickActions), $(pickLabel)
$dialog show @s {type:"minecraft:multi_action",title:"Choose a location for $(pickLabel)",pause:true,body:{type:"minecraft:plain_message",contents:{text:"Green: the location in this slot now. Picking a location used by another slot swaps them.",color:"gray"}},columns:2,actions:$(pickActions)}
