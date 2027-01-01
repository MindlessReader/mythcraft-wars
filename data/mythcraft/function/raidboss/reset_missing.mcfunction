# Raid boss gone without a player kill (despawn, void, suffocation, /kill, killed by a mob): bring the same boss
# back at the same marker with the health it had (post_spawn -> post_restore keeps its progress)
execute if entity @a[tag=debugMode] run say [DEBUG] Raid Boss entity missing 5+ seconds — restoring it
scoreboard players set _raidBossMissing mathCounter 0
# remove split children of a slime boss (cleanup_splits only kills the smallest slimes)
scoreboard players set RaidBoss cleanupTimer 40
schedule function mythcraft:raidboss/cleanup_splits 2t
scoreboard players set RaidBoss raidBossState 0
data modify storage mythcraft:raidboss restoring set value 1b
data modify storage mythcraft:raidboss spawnPending set value 1b
function mythcraft:raidboss/spawn_loop
