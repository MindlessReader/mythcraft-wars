# Manual conquer: city selection menu (one button per active city)
scoreboard players set @s adminAction 0
data modify storage mythcraft:temp conquerActions set value []
function mythcraft:admin/conquer/city_buttons
data modify storage mythcraft:temp conquerActions append value {label:{text:"Back"},width:150,action:{type:"minecraft:run_command",command:"trigger openMenu set 4"}}
function mythcraft:admin/conquer/show with storage mythcraft:temp
