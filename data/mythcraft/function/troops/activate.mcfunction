# Clear the slowness that keeps city troops idle when a player of another team is within 10 blocks
# Runs every 5 ticks from tick
scoreboard players set #activateTick mathCounter 0
execute as @a[tag=enableTroops,team=Team1] at @s run effect clear @e[tag=cityTroop,distance=..10,team=!Team1] slowness
execute as @a[tag=enableTroops,team=Team2] at @s run effect clear @e[tag=cityTroop,distance=..10,team=!Team2] slowness
