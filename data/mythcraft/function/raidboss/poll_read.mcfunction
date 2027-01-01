# Run as the boss body: copy its health into raidBossHP and the saved health (used to restore the boss)
# A body at 0 health is dying (its death animation starts next tick): keep the last known health
execute store result score _hp10 mathCounter run data get entity @s Health 10
execute if score _hp10 mathCounter matches ..0 run return 0
execute store result score RaidBoss raidBossHP run data get entity @s Health 1
data modify storage mythcraft:raidboss lastHealth set from entity @s Health
