# Run as a spawn marker, positioned at the corner of its block: keep (or place) its display and punch box.
# Green = regular, red = boss, purple = raid boss, white = location not in a slot (no troops spawn there)
scoreboard players set #mvTier mathCounter 1
execute if entity @s[tag=spawnmarker_boss] run scoreboard players set #mvTier mathCounter 2
execute if entity @s[tag=spawnmarker_raidboss] run scoreboard players set #mvTier mathCounter 3
execute unless score @s markerSlot matches 1.. run scoreboard players set #mvTier mathCounter 0

execute if score #mvTier mathCounter matches 1 unless entity @e[type=block_display,tag=mvRegular,distance=..0.01] run summon block_display ~ ~ ~ {Tags:["mwMarkerView","mvRegular"],block_state:"minecraft:lime_stained_glass",Glowing:1b,glow_color_override:5635925,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.02f,0.02f,0.02f],scale:[0.96f,0.96f,0.96f]}}
execute if score #mvTier mathCounter matches 1 run tag @e[type=block_display,tag=mvRegular,distance=..0.01] remove _mvStale
execute if score #mvTier mathCounter matches 2 unless entity @e[type=block_display,tag=mvBoss,distance=..0.01] run summon block_display ~ ~ ~ {Tags:["mwMarkerView","mvBoss"],block_state:"minecraft:red_stained_glass",Glowing:1b,glow_color_override:16733525,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.02f,0.02f,0.02f],scale:[0.96f,0.96f,0.96f]}}
execute if score #mvTier mathCounter matches 2 run tag @e[type=block_display,tag=mvBoss,distance=..0.01] remove _mvStale
execute if score #mvTier mathCounter matches 3 unless entity @e[type=block_display,tag=mvRaidBoss,distance=..0.01] run summon block_display ~ ~ ~ {Tags:["mwMarkerView","mvRaidBoss"],block_state:"minecraft:purple_stained_glass",Glowing:1b,glow_color_override:11141290,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.02f,0.02f,0.02f],scale:[0.96f,0.96f,0.96f]}}
execute if score #mvTier mathCounter matches 3 run tag @e[type=block_display,tag=mvRaidBoss,distance=..0.01] remove _mvStale
execute if score #mvTier mathCounter matches 0 unless entity @e[type=block_display,tag=mvUnused,distance=..0.01] run summon block_display ~ ~ ~ {Tags:["mwMarkerView","mvUnused"],block_state:"minecraft:white_stained_glass",Glowing:1b,glow_color_override:16777215,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0.02f,0.02f,0.02f],scale:[0.96f,0.96f,0.96f]}}
execute if score #mvTier mathCounter matches 0 run tag @e[type=block_display,tag=mvUnused,distance=..0.01] remove _mvStale

# invisible 1x1 interaction on the same block registers an admin's punch (markers_view/hit: pick up / put down)
execute positioned ~0.5 ~ ~0.5 unless entity @e[type=interaction,tag=mvHit,distance=..0.01] run summon interaction ~ ~ ~ {Tags:["mwMarkerView","mvHit"],width:1.0f,height:1.0f,response:1b}
execute positioned ~0.5 ~ ~0.5 run tag @e[type=interaction,tag=mvHit,distance=..0.01] remove _mvStale
