# Process the joinTeam trigger (1 = Team1, 2 = Team2)
# Allowed when no game is running, or during a game for players who aren't on a team yet
execute if score QuestTracker gameRunning matches 1 if entity @s[team=Team1] run tag @s add _joinDenied
execute if score QuestTracker gameRunning matches 1 if entity @s[team=Team2] run tag @s add _joinDenied
tellraw @s[tag=_joinDenied] {text:"You can't switch teams while a game is running.",color:"red"}

execute if entity @s[tag=!_joinDenied] if score @s joinTeam matches 1 run team join Team1 @s
execute if entity @s[tag=!_joinDenied] if score @s joinTeam matches 2 run team join Team2 @s
execute if entity @s[tag=!_joinDenied] if score @s joinTeam matches 1 run tellraw @s ["",{text:"You joined "},{storage:"mythcraft:config",nbt:"teams.Team1.name",color:"gold",interpret:true}]
execute if entity @s[tag=!_joinDenied] if score @s joinTeam matches 2 run tellraw @s ["",{text:"You joined "},{storage:"mythcraft:config",nbt:"teams.Team2.name",color:"gold",interpret:true}]
# joining mid-game: activate troops and give the team kit (rekit also gives owned cities' rewards)
execute if entity @s[tag=!_joinDenied] if score QuestTracker gameRunning matches 1 run tag @s add enableTroops
execute if entity @s[tag=!_joinDenied] if score QuestTracker gameRunning matches 1 run function mythcraft:rekit

tag @s remove _joinDenied
scoreboard players set @s joinTeam 0
scoreboard players enable @s joinTeam
