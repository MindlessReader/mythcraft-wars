# Raid boss bar title: boss name and current/max health. Params: $(bossDisplayName)
# (bossbar set name only sends an update to players when the text changed)
$bossbar set mythcraft:raidboss name [{text:"$(bossDisplayName)",color:"dark_purple",bold:true},{text:"  ",bold:false},{score:{name:"RaidBoss",objective:"raidBossHP"},color:"white",bold:false},{text:" / ",color:"gray",bold:false},{score:{name:"RaidBoss",objective:"raidBossMaxHP"},color:"white",bold:false}]
