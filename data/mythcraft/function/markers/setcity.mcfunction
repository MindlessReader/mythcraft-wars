# Run as a placed "Set Marker Location" egg: assign every spawn marker within 20 blocks to the location
# in the egg's slot (removes any other location tag first), then remove the egg
function mythcraft:markers/setcity_slot
execute if data storage mythcraft:temp setMarkerSlot run function mythcraft:markers/setcity_apply with storage mythcraft:temp setMarkerSlot
scoreboard players add #markerVer markerVer 1
tellraw @a[distance=..20] [{color:"blue",text:"[Mythcraft Wars Admin] All spawn markers within 20 blocks have had their location (re)assigned."}]
execute at @e[type=marker,tag=spawnmarker,distance=..20] run particle block_marker{block_state:"lime_concrete"} ~ ~1.5 ~ 0 0 0 0 1 force
kill @s
