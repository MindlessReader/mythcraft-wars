# Clear any lingering schedules from a previous game
schedule clear mythcraft:quests/startquest
schedule clear mythcraft:quests/endquest
schedule clear mythcraft:quests/timer
schedule clear mythcraft:quests/actionbar
schedule clear mythcraft:quests/nextquest_actionbar
schedule clear mythcraft:beginendgame
schedule clear mythcraft:endgame
schedule clear mythcraft:endgame_actionbar
schedule clear mythcraft:respawn/respawn_pass
schedule clear mythcraft:respawn/regen_check
schedule clear mythcraft:respawn/regen_tick
schedule clear mythcraft:respawn/regen_skill_tick
schedule clear mythcraft:raidboss/try_spawn
schedule clear mythcraft:raidboss/monitor
schedule clear mythcraft:raidboss/cleanup_splits
schedule clear mythcraft:raidboss/clear_transition_flag
schedule clear mythcraft:raidboss/spawn_loop
schedule clear mythcraft:respawn/grace_tick

# Reset everything left from the previous game
function mythcraft:resetgame
# Scale the XP thresholds for this game (length, players per team)
function mythcraft:config/xp/scale
scoreboard players set QuestTracker gameRunning 1

# Read quest counts from config
execute store result score QuestTracker victoryPointQuestsRemaining run data get storage mythcraft:config game.vpQuestCount
execute store result score QuestTracker questsRemaining run data get storage mythcraft:config game.questCount

title @a[tag=mwAudience] title {bold:true,color:"yellow",text:"Game Start"}
title @a[tag=mwAudience] subtitle {color:"light_purple",text:"Mythcraft Wars"}

# Initialize pre-game countdown timer from config (BEFORE announcements so scores are available)
execute store result score QuestTracker questTimer run data get storage mythcraft:config game.preGameDuration
scoreboard players operation QuestTracker questTimerMin = QuestTracker questTimer
scoreboard players operation QuestTracker questTimerMin /= C_60 mathCounter
scoreboard players operation QuestTracker questTimerSec = QuestTracker questTimer
scoreboard players operation QuestTracker questTimerSec %= C_60 mathCounter
schedule function mythcraft:quests/timer 1s
function mythcraft:quests/nextquest_actionbar

# Announce with dynamic timer
execute if score QuestTracker questTimerSec matches 10.. run tellraw @a[tag=mwAudience] [{bold:false,color:"light_purple",text:"Mythcraft Wars Start!\nQuests begin in "},{score:{name:"QuestTracker",objective:"questTimerMin"}},{text:":"},{score:{name:"QuestTracker",objective:"questTimerSec"}},{text:"."}]
execute if score QuestTracker questTimerSec matches ..9 run tellraw @a[tag=mwAudience] [{bold:false,color:"light_purple",text:"Mythcraft Wars Start!\nQuests begin in "},{score:{name:"QuestTracker",objective:"questTimerMin"}},{text:":0"},{score:{name:"QuestTracker",objective:"questTimerSec"}},{text:"."}]
execute as @a[tag=mwAudience] at @s run playsound ui.toast.challenge_complete master @s ~ ~ ~
execute if entity @a[tag=debugMode] run say [DEBUG] Game started

# Schedule first quest start from config
data modify storage mythcraft:temp duration set from storage mythcraft:config game.preGameDuration
function mythcraft:schedule/startquest with storage mythcraft:temp

# schedule the first raid boss
function mythcraft:raidboss/schedule_spawn

tag @a[team=Team1] add enableTroops
tag @a[team=Team2] add enableTroops

# save each player's own inventory and XP (given back when the game ends), then hand out the team kit
execute as @a[team=Team1] run function mythcraft:inventory/save
execute as @a[team=Team2] run function mythcraft:inventory/save
execute as @a[team=Team1] run function mythcraft:rekit
execute as @a[team=Team2] run function mythcraft:rekit

function mythcraft:respawn/respawn_pass
function mythcraft:respawn/regen_check
function mythcraft:respawn/regen_tick
function mythcraft:respawn/regen_skill_tick
function mythcraft:quests/buffloop
