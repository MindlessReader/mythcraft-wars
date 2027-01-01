# Run as an admin carrying a marker, at their position: move the marker (block centre, feet level, like placed markers)
# and its box to the block 3 blocks in front of their eyes. Turning the view off (or losing admin) puts it down there
execute unless entity @s[tag=admin,tag=showMarkers] run return run function mythcraft:admin/markers_view/drop
scoreboard players operation #mvId mathCounter = @s playerId
execute anchored eyes positioned ^ ^ ^3 align xyz as @e[type=marker,tag=mvCarried] if score @s mvCarrier = #mvId mathCounter run tp @s ~0.5 ~ ~0.5
execute anchored eyes positioned ^ ^ ^3 align xyz as @e[type=block_display,tag=mvCarriedShow] if score @s mvCarrier = #mvId mathCounter run tp @s ~ ~ ~
execute anchored eyes positioned ^ ^ ^3 align xyz as @e[type=interaction,tag=mvCarriedShow] if score @s mvCarrier = #mvId mathCounter run tp @s ~0.5 ~ ~0.5
