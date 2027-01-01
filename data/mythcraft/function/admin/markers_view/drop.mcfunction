# Run as an admin carrying a marker: leave it where it is (carry already keeps it snapped to a block centre)
scoreboard players operation #mvId mathCounter = @s playerId
execute as @e[type=marker,tag=mvCarried] if score @s mvCarrier = #mvId mathCounter run tag @s add _mvDrop
execute as @e[tag=mvCarriedShow] if score @s mvCarrier = #mvId mathCounter run kill @s
tag @s remove mvCarrying
execute unless entity @e[type=marker,tag=_mvDrop] run return 0

tag @e[type=marker,tag=_mvDrop] remove mvCarried
scoreboard players reset @e[type=marker,tag=_mvDrop] mvCarrier
# its box, back in its tier colour, right away (the once-a-second pass removes it if the view is off)
execute as @e[type=marker,tag=_mvDrop] at @s align xyz run function mythcraft:admin/markers_view/marker
execute as @e[type=marker,tag=_mvDrop] run function mythcraft:admin/markers_view/block_pos
tellraw @s [{color:"blue",text:"[Mythcraft Wars Admin] Marker put down at "},{color:"yellow",score:{name:"#mvX",objective:"mathCounter"}},{color:"yellow",text:" "},{color:"yellow",score:{name:"#mvY",objective:"mathCounter"}},{color:"yellow",text:" "},{color:"yellow",score:{name:"#mvZ",objective:"mathCounter"}},{color:"blue",text:"."}]
tag @e[tag=_mvDrop] remove _mvDrop
