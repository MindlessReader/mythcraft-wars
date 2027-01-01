# Announce an HP threshold crossed before any team hit the boss. Params: $(percent), $(bossDisplayName)
$tellraw @a[tag=mwAudience] [{text:"[Raid Boss] ",color:"dark_purple",bold:true},{text:"$(bossDisplayName)",color:"dark_purple",bold:true},{text:" is down to ",color:"white",bold:false},{text:"$(percent)",color:"red",bold:true},{text:" HP!",color:"white",bold:false}]
execute as @a[tag=mwAudience] at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1.0 0.5
