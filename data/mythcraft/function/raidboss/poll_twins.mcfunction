# (only next to a living twin: DeathTime 0; a twin in its death animation doesn't count)
# A twin that died without a player kill (a player kill ends the fight for both) comes back next to the other
# twin with the pair's current health; then the pair's health is synced
execute unless entity @e[tag=raidBossTwinA] at @e[tag=raidBossTwinB,nbt={DeathTime:0s},limit=1] run function mythcraft:raidboss/restore_twin {spawn:"twin_skeleton",tag:"raidBossTwinA",other:"raidBossTwinB"}
execute unless entity @e[tag=raidBossTwinB] at @e[tag=raidBossTwinA,nbt={DeathTime:0s},limit=1] run function mythcraft:raidboss/restore_twin {spawn:"twin_zombie",tag:"raidBossTwinB",other:"raidBossTwinA"}
function mythcraft:raidboss/sync_twins
