# Params: $(pickActions)
$dialog show @s {type:"minecraft:multi_action",title:"Delete a Location",pause:true,body:{type:"minecraft:plain_message",contents:{text:"Only locations that aren't in a slot can be deleted. Deleting removes its settings; its markers stay in the world (they do nothing without the location).",color:"gray"}},columns:2,actions:$(pickActions)}
