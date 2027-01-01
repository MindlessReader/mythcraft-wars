# Recursive: Load and Delete buttons for mythcraft:temp iter[0], then the rest (at most 50 presets)
execute unless data storage mythcraft:temp iter[0] run return 0
execute if score #iterNav mathCounter matches 50.. run return 0
execute store result storage mythcraft:temp iter[0].load int 1 run scoreboard players add #iterNav mathCounter 900
execute store result storage mythcraft:temp iter[0].del int 1 run scoreboard players add #iterNav mathCounter 50
scoreboard players remove #iterNav mathCounter 950
# flatten the thresholds for the Load button's tooltip
data modify storage mythcraft:temp iter[0].c2 set from storage mythcraft:temp iter[0].character.level2
data modify storage mythcraft:temp iter[0].c3 set from storage mythcraft:temp iter[0].character.level3
data modify storage mythcraft:temp iter[0].c4 set from storage mythcraft:temp iter[0].character.level4
data modify storage mythcraft:temp iter[0].c5 set from storage mythcraft:temp iter[0].character.level5
data modify storage mythcraft:temp iter[0].s1 set from storage mythcraft:temp iter[0].skill.level1
data modify storage mythcraft:temp iter[0].s2 set from storage mythcraft:temp iter[0].skill.level2
data modify storage mythcraft:temp iter[0].s3 set from storage mythcraft:temp iter[0].skill.level3
data modify storage mythcraft:temp iter[0].s4 set from storage mythcraft:temp iter[0].skill.level4
data modify storage mythcraft:temp iter[0].s5 set from storage mythcraft:temp iter[0].skill.level5
function mythcraft:config/xp/preset_buttons with storage mythcraft:temp iter[0]
data remove storage mythcraft:temp iter[0]
scoreboard players add #iterNav mathCounter 1
function mythcraft:config/xp/presets_step
