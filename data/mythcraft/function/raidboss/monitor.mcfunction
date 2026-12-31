# 1s scheduled loop while raid boss is alive
# Handles: fallback death detection, tether check

# Abort if no longer alive
execute unless score RaidBoss raidBossState matches 1 run return 0

# Track consecutive seconds where the boss's own spawn marker is loaded but the boss entity is missing
# Boss can wander into adjacent chunks (up to tether distance), so it may load later than its marker
# Require 5+ consecutive seconds missing before treating as dead (prevents chunk loading race)
function mythcraft:raidboss/check_missing with storage mythcraft:raidboss

# Fallback respawn: boss confirmed gone (5+ seconds missing with marker loaded)
# Only actual player kills (on_kill advancement) award VP/rewards — this always respawns
execute if score _raidBossMissing mathCounter matches 5.. run function mythcraft:raidboss/reset_missing
execute unless score RaidBoss raidBossState matches 1 run return 0

# Tether check: if boss is >50 blocks from its spawn marker, teleport back
execute as @e[tag=raidBoss] at @s unless entity @e[type=marker,tag=spawnmarker_raidboss,distance=..50] run function mythcraft:raidboss/tether

# Warden anti-dig: refresh dig_cooldown memory so it never digs underground (MC-252659 workaround)
execute as @e[type=warden,tag=raidBoss] run data merge entity @s {Brain:{memories:{"minecraft:dig_cooldown":{value:{},ttl:1200L}}}}

# Reschedule
schedule function mythcraft:raidboss/monitor 1s
