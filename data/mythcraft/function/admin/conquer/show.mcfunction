# City selection dialog for manual conquer. Params: $(conquerActions)
$dialog show @s {type:"minecraft:multi_action",title:"Manual Conquer - Select City",pause:true,body:{type:"minecraft:plain_message",contents:{text:"Select a city to conquer for a player's team.",color:"gold"}},columns:2,actions:$(conquerActions)}
