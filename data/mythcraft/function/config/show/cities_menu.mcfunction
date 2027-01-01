# Cities config menu: one editor button per active city (the Locations screen changes which cities are in the game)
data modify storage mythcraft:temp cfgActions set value []
function mythcraft:config/helpers/city_buttons
data modify storage mythcraft:temp cfgActions append value {label:{text:"Back"},width:150,action:{type:"minecraft:run_command",command:"trigger adminNav set 17"}}
function mythcraft:config/show/cities_menu_show with storage mythcraft:temp
