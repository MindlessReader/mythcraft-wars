# Announce raid boss victory
# Params: $(teamName), $(teamColor), $(bossDisplayName)

tellraw @a[tag=mwAudience] [{bold:true,color:"dark_purple",text:"=== RAID BOSS DEFEATED ==="}]
$tellraw @a[tag=mwAudience] [{color:"$(teamColor)",text:"$(teamName)",bold:true},{text:" have slain ",color:"white",bold:false},{text:"$(bossDisplayName)",color:"dark_purple",bold:true},{text:"!",color:"white",bold:false}]
tellraw @a[tag=mwAudience] [{text:"Rewards:",color:"gold"}]
function mythcraft:raidboss/helpers/display_rewards
tellraw @a[tag=mwAudience] [{bold:true,color:"dark_purple",text:"========================="}]

title @a[tag=mwAudience] title [{bold:true,color:"gold",text:"RAID BOSS DEFEATED"}]
$title @a[tag=mwAudience] subtitle [{color:"$(teamColor)",text:"$(teamName)",bold:true},{text:" have slain ",color:"white",bold:false},{text:"$(bossDisplayName)",color:"dark_purple",bold:true},{text:"!",color:"white",bold:false}]
execute as @a[tag=mwAudience] at @s run playsound ui.toast.challenge_complete master @s ~ ~ ~
