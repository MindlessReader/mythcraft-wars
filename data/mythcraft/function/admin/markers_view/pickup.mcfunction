# Run as an admin: pick up the marker in the punched box's block (not one another admin carries). It and its box then
# follow 3 blocks in front of the admin's eyes (markers_view/carry), glowing yellow
scoreboard players operation #mvId mathCounter = @s playerId
execute at @e[type=interaction,tag=_mvHitNow,limit=1] positioned ~ ~0.5 ~ as @e[type=marker,tag=spawnmarker,tag=!mvCarried,distance=..0.87,sort=nearest,limit=1] run tag @s add _mvPick
execute unless entity @e[type=marker,tag=_mvPick] run return 0

execute as @e[type=marker,tag=_mvPick] at @s align xyz run tag @e[type=block_display,tag=mwMarkerView,distance=..0.01] add _mvPickShow
execute at @e[type=interaction,tag=_mvHitNow,limit=1] run tag @e[type=interaction,tag=mvHit,distance=..0.01] add _mvPickShow
scoreboard players operation @e[tag=_mvPick] mvCarrier = #mvId mathCounter
scoreboard players operation @e[tag=_mvPickShow] mvCarrier = #mvId mathCounter
data merge entity @e[type=block_display,tag=_mvPickShow,limit=1] {glow_color_override:16777045}
tag @e[tag=_mvPickShow] add mvCarriedShow
tag @e[tag=_mvPick] add mvCarried
tag @s add mvCarrying
execute as @e[type=marker,tag=_mvPick] run function mythcraft:admin/markers_view/block_pos
tellraw @s [{color:"blue",text:"[Mythcraft Wars Admin] Picked up the marker at "},{color:"yellow",score:{name:"#mvX",objective:"mathCounter"}},{color:"yellow",text:" "},{color:"yellow",score:{name:"#mvY",objective:"mathCounter"}},{color:"yellow",text:" "},{color:"yellow",score:{name:"#mvZ",objective:"mathCounter"}},{color:"blue",text:". Punch it again to put it down."}]
tag @e[tag=_mvPick] remove _mvPick
tag @e[tag=_mvPickShow] remove _mvPickShow
