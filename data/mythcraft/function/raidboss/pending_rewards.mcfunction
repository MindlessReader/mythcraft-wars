# Run as a player hitting/killing the raid boss: pay out every kept threshold reward (one per threshold)
function mythcraft:raidboss/threshold_rewards
scoreboard players remove RaidBoss raidBossPending 1
execute if score RaidBoss raidBossPending matches 1.. run function mythcraft:raidboss/pending_rewards
