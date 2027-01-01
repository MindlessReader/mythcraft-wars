# Locations screen: which location fills each slot, number of cities, new/delete location
function mythcraft:locations/save_all
data modify storage mythcraft:temp locActions set value []
function mythcraft:locations/city_slot_buttons
# keep the skill slots on their own rows: blank spacer after an odd number of cities
execute store result score #locOdd mathCounter run data get storage mythcraft:config game.cityCount
scoreboard players operation #locOdd mathCounter %= C_2 mathCounter
execute if score #locOdd mathCounter matches 1 run data modify storage mythcraft:temp locActions append value {label:{text:" "},width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set 22"}}
function mythcraft:locations/skill_slot_buttons
data modify storage mythcraft:temp locActions append value {label:{text:"Fewer Cities",color:"yellow"},width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set 23"}}
data modify storage mythcraft:temp locActions append value {label:{text:"More Cities",color:"yellow"},width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set 24"}}
data modify storage mythcraft:temp locActions append value {label:{text:"New Location",color:"green"},width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set 25"}}
data modify storage mythcraft:temp locActions append value {label:{text:"Delete Location",color:"red"},width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set 26"}}
data modify storage mythcraft:temp locActions append value {label:{text:"Back"},width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set 17"}}
execute store result storage mythcraft:temp locCount int 1 run data get storage mythcraft:config game.cityCount
execute store result storage mythcraft:temp locTotal int 1 run data get storage mythcraft:config locations
function mythcraft:locations/show with storage mythcraft:temp
