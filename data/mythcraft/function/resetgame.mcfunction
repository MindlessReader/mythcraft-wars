# Reset all game state to "no game": city ownership, VP, team skills, player levels, quests,
# raid boss and per-game stats. Called by startgame and by the admin menu's Reset Game button.
# Config, teams and team membership are not touched.

# Stop any running game loops
schedule clear mythcraft:quests/startquest
schedule clear mythcraft:quests/endquest
schedule clear mythcraft:quests/timer
schedule clear mythcraft:quests/actionbar
schedule clear mythcraft:quests/nextquest_actionbar
schedule clear mythcraft:beginendgame
schedule clear mythcraft:endgame
schedule clear mythcraft:endgame_actionbar
schedule clear mythcraft:raidboss/try_spawn
schedule clear mythcraft:raidboss/monitor
schedule clear mythcraft:raidboss/cleanup_splits
schedule clear mythcraft:raidboss/clear_transition_flag
schedule clear mythcraft:raidboss/spawn_loop
scoreboard players set QuestTracker gameRunning 0
scoreboard players set QuestTracker questTimer 0
tag @a remove enableTroops

# Reset victory points
scoreboard players set Team1 victoryPoints 0
scoreboard players set Team2 victoryPoints 0

# Reset skill XP and levels
scoreboard players set Team1 xpAttack 0
scoreboard players set Team1 xpDefense 0
scoreboard players set Team1 xpMagic 0
scoreboard players set Team1 xpSpecial 0
scoreboard players set Team1 levelAttack 0
scoreboard players set Team1 levelDefense 0
scoreboard players set Team1 levelMagic 0
scoreboard players set Team1 levelSpecial 0
scoreboard players set Team2 xpAttack 0
scoreboard players set Team2 xpDefense 0
scoreboard players set Team2 xpMagic 0
scoreboard players set Team2 xpSpecial 0
scoreboard players set Team2 levelAttack 0
scoreboard players set Team2 levelDefense 0
scoreboard players set Team2 levelMagic 0
scoreboard players set Team2 levelSpecial 0
scoreboard players set @a levelAttack 0
scoreboard players set @a levelDefense 0
scoreboard players set @a levelMagic 0
scoreboard players set @a levelSpecial 0

# Reset character XP and levels
scoreboard players reset * characterXP
scoreboard players reset * characterLevel
scoreboard players set @a characterXP 0
scoreboard players set @a characterLevel 1

# Reset quest buff timers
scoreboard players set @a BuffResistance 0
scoreboard players set @a BuffSpeed 0
scoreboard players set @a BuffHealthBoost 0
scoreboard players set @a BuffStrength 0

# Reset magic spell cooldowns
scoreboard players set @a magicSpellCooldown 0

# Reset quest history and quest state
data remove storage mythcraft:questhistory log
data modify storage mythcraft:questhistory log set value []

scoreboard players set Team1 questKills 0
scoreboard players set Team2 questKills 0
scoreboard players set QuestTracker questWinner -1
scoreboard players set QuestTracker questType 0
scoreboard players set QuestTracker questRewardType 0
scoreboard players set QuestTracker questReward 0
scoreboard players set QuestTracker questLocation 0
scoreboard players set QuestTracker endGame 0

# Reset grace period timers and clear any lingering invulnerability
scoreboard players set City1 graceTimer 0
scoreboard players set City2 graceTimer 0
scoreboard players set City3 graceTimer 0
scoreboard players set City4 graceTimer 0
scoreboard players set City5 graceTimer 0
scoreboard players set City6 graceTimer 0
scoreboard players set City7 graceTimer 0
execute as @e[tag=_gracePeriod] run data merge entity @s {Invulnerable:0b}
tag @e[tag=_gracePeriod] remove _gracePeriod

# reset assassin totem charge
scoreboard players reset * totemCharge
scoreboard players set @a totemCharge 0

# reset bastion parry state
scoreboard players reset * parryWindow
scoreboard players reset * parryCooldown
scoreboard players reset * parryShieldProtect
scoreboard players reset * _shieldTick
scoreboard players reset * _wasBlocking
scoreboard players set @a parryWindow 0
scoreboard players set @a parryCooldown 0
scoreboard players set @a parryShieldProtect 0
scoreboard players set @a _shieldTick 0
scoreboard players set @a _wasBlocking 0

# reset bastion mortar state
function mythcraft:mortar/cleanup

# reset raid boss state
kill @e[tag=raidBoss]
scoreboard players set RaidBoss raidBossState 0
scoreboard players set RaidBoss raidBossHP 0
scoreboard players set RaidBoss raidBossMaxHP 0
scoreboard players set RaidBoss raidBossLastHit 0
data modify storage mythcraft:raidboss recentTransition set value 0b
data modify storage mythcraft:raidboss spawnPending set value 0b
data modify storage mythcraft:raidboss rewardText set value ""

# reset city ownership: every city starts unaligned; respawn/sync_city replaces troops left from
# the previous owner (including ones in unloaded chunks, once they load)
scoreboard players set City1 cityOwnership 0
scoreboard players set City2 cityOwnership 0
scoreboard players set City3 cityOwnership 0
scoreboard players set City4 cityOwnership 0
scoreboard players set City5 cityOwnership 0
scoreboard players set City6 cityOwnership 0
scoreboard players set City7 cityOwnership 0
function mythcraft:setup/sidebar_refresh

# reset city buff flags and recompute from config
function mythcraft:rewards/update_city_buffs

# Reset city capture tracking (rewards/catch_up)
scoreboard players reset * captureSeq
scoreboard players reset * rewardSeq
scoreboard players set #latest captureSeq 0

# Reset per-game stats
scoreboard players reset * totalGameDeaths
scoreboard players reset * totalGameKills
scoreboard players reset * totalGamePlayerKills
scoreboard players reset * citiesConquered

# Refresh the VP bar
data modify storage mythcraft:temp team1Name set from storage mythcraft:config teams.Team1.name
data modify storage mythcraft:temp team1Color set from storage mythcraft:config teams.Team1.color
data modify storage mythcraft:temp team2Name set from storage mythcraft:config teams.Team2.name
data modify storage mythcraft:temp team2Color set from storage mythcraft:config teams.Team2.color
function mythcraft:setup/bossbar with storage mythcraft:temp

# Replace troops left from the previous owners now (respawn_pass reschedules itself)
function mythcraft:respawn/init_counts
schedule clear mythcraft:respawn/respawn_pass
function mythcraft:respawn/respawn_pass
