# Toggle the glowing spawn marker view (admin/markers_view) and reopen admin menu
scoreboard players set @s adminAction 0

# Use mathCounter to capture state before toggling
scoreboard players set @s mathCounter 0
execute if entity @s[tag=showMarkers] run scoreboard players set @s mathCounter 1
execute if score @s mathCounter matches 1 run tag @s remove showMarkers
execute if score @s mathCounter matches 0 run tag @s add showMarkers
execute if score @s mathCounter matches 0 run tellraw @s [{color:"blue",text:"[Mythcraft Wars Admin] Spawn markers within 64 blocks glow through walls (everyone nearby sees the glow): "},{color:"green",text:"regular"},{color:"gray",text:", "},{color:"red",text:"boss"},{color:"gray",text:", "},{color:"dark_purple",text:"raid boss"},{color:"gray",text:", "},{color:"white",text:"white = location not in use, no troops spawn"},{color:"blue",text:". Punch a box to pick its marker up; it follows where you look. Punch again to put it down."}]

function mythcraft:admin/open
