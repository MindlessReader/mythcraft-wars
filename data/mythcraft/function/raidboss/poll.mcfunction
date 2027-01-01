# 5-tick loop while the raid boss is alive: reads its real health (so damage from any source counts, not only
# player hits), checks the HP thresholds and updates the raid boss bar for players near the boss.
# Started by post_spawn / post_restore; stops (and hides the bar) once the boss is no longer alive.
execute unless score RaidBoss raidBossState matches 1 run return run bossbar set mythcraft:raidboss players

# The Twins share one health pool: bring back a twin that died without a player kill, then sync the pair
execute if data storage mythcraft:raidboss {bossType:"the_twins"} run function mythcraft:raidboss/poll_twins

# Boss body = raidBoss entities except split slime children (smallest size)
# (living bodies only: DeathTime 0)
execute as @e[tag=raidBoss,predicate=!mythcraft:slime_smallest,nbt={DeathTime:0s},limit=1] run function mythcraft:raidboss/poll_read
function mythcraft:raidboss/check_thresholds

# Raid boss bar: players within 64 blocks of the boss
tag @a remove _nearRaidBoss
execute as @e[tag=raidBoss,predicate=!mythcraft:slime_smallest] at @s run tag @a[distance=..64] add _nearRaidBoss
execute store result bossbar mythcraft:raidboss max run scoreboard players get RaidBoss raidBossMaxHP
execute store result bossbar mythcraft:raidboss value run scoreboard players get RaidBoss raidBossHP
function mythcraft:raidboss/bossbar_name with storage mythcraft:raidboss
execute if entity @a[tag=_nearRaidBoss] run bossbar set mythcraft:raidboss players @a[tag=_nearRaidBoss]
execute unless entity @a[tag=_nearRaidBoss] run bossbar set mythcraft:raidboss players

schedule function mythcraft:raidboss/poll 5t
