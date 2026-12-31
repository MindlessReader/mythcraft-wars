# Raid boss entity gone without a player kill (despawn, void, suffocation, /kill): reset and respawn
execute if entity @a[tag=debugMode] run say [DEBUG] Raid Boss entity missing 5+ seconds — resetting and respawning
scoreboard players set _raidBossMissing mathCounter 0
scoreboard players set RaidBoss raidBossState 0
schedule function mythcraft:raidboss/cleanup_splits 2t
schedule function mythcraft:raidboss/try_spawn 5s
