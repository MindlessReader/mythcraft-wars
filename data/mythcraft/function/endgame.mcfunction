# Clear endgame display loops
schedule clear mythcraft:endgame_actionbar
schedule clear mythcraft:quests/timer

# Mark game as fully over (endGame: 0=not started, 1=endgame running, 2=game over)
scoreboard players set QuestTracker endGame 2
scoreboard players set QuestTracker gameRunning 0
scoreboard players set QuestTracker questTimer 0

# Disable enableTroops
tag @a remove enableTroops

# Clean up raid boss if still alive
kill @e[tag=raidBoss]
schedule clear mythcraft:raidboss/monitor
schedule clear mythcraft:raidboss/poll
bossbar set mythcraft:raidboss players
schedule clear mythcraft:raidboss/try_spawn
schedule clear mythcraft:raidboss/clear_transition_flag
schedule clear mythcraft:raidboss/cleanup_splits
schedule clear mythcraft:raidboss/spawn_loop
execute if score RaidBoss raidBossState matches 1 run scoreboard players set RaidBoss raidBossState 2
data modify storage mythcraft:raidboss spawnPending set value 0b
data modify storage mythcraft:raidboss restoring set value 0b

# Calculate victory points from config vpValues
function mythcraft:endgame_addvp_all

# Tiebreak: set flag before incrementing VP so announce function can detect it
data modify storage mythcraft:temp tiebreakApplied set value 0
data modify storage mythcraft:temp tiebreakCity set value "City3"
data modify storage mythcraft:temp tiebreakCity set from storage mythcraft:config tiebreakCity
function mythcraft:endgame_tiebreak with storage mythcraft:temp

# resolve display names for announcements
data modify storage mythcraft:temp team1Name set from storage mythcraft:config teams.Team1.name
data modify storage mythcraft:temp team1Color set from storage mythcraft:config teams.Team1.color
data modify storage mythcraft:temp team2Name set from storage mythcraft:config teams.Team2.name
data modify storage mythcraft:temp team2Color set from storage mythcraft:config teams.Team2.color
function mythcraft:endgame_tiebreak_name with storage mythcraft:temp
function mythcraft:endgame_announce with storage mythcraft:temp
