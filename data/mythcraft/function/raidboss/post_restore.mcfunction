# A boss brought back after dying without a player kill keeps its progress: the health it had,
# max health, last hitting team and announced thresholds (called from post_spawn)
execute as @e[tag=raidBoss,predicate=!mythcraft:slime_smallest] run data modify entity @s Health set from storage mythcraft:raidboss lastHealth
data modify storage mythcraft:raidboss restoring set value 0b
scoreboard players set RaidBoss raidBossState 1
schedule function mythcraft:raidboss/monitor 1s
schedule function mythcraft:raidboss/poll 5t
execute if entity @a[tag=debugMode] run say [DEBUG] Raid Boss restored with its previous health
