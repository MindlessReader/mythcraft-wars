# Giant slime raid boss spawn template
# Params: $(cityDisplayName)
# Spawns a size-1 slime scaled up to 6x with 300 HP, Glowing, Unaligned team
# Size 1 (not 0) so the slime deals damage; the smaller slimes it splits into when it dies are removed by tick.mcfunction

$summon slime ~ ~ ~ {Size:1,Glowing:1b,CustomNameVisible:1b,DeathLootTable:"minecraft:empty",Team:"Unaligned",PersistenceRequired:1b,Tags:["raidBoss"],CustomName:[{text:"$(cityDisplayName) ",color:"white"},{text:"Ancient Slime King",color:"dark_purple",bold:true}],attributes:[{id:"minecraft:max_health",base:300},{id:"minecraft:movement_speed",base:0.4},{id:"minecraft:knockback_resistance",base:0.8},{id:"minecraft:scale",base:6.0},{id:"minecraft:attack_damage",base:10.0},{id:"minecraft:jump_strength",base:1.0},{id:"minecraft:safe_fall_distance",base:100.0}]}

# Heal to full HP (max_health override requires healing to apply)
# Full health (set directly: an instant_health effect would only apply next tick, after a restore set the saved health)
execute as @e[type=slime,tag=raidBoss,limit=1,sort=nearest] run data modify entity @s Health set value 300.0f

# Continue with post-spawn setup
function mythcraft:raidboss/post_spawn
