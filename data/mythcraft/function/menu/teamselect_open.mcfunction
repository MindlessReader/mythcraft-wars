# Gather team names/colors and show the team selector dialog
scoreboard players set @s openMenu 0
data modify storage mythcraft:temp team1Name set from storage mythcraft:config teams.Team1.name
data modify storage mythcraft:temp team1Color set from storage mythcraft:config teams.Team1.color
data modify storage mythcraft:temp team2Name set from storage mythcraft:config teams.Team2.name
data modify storage mythcraft:temp team2Color set from storage mythcraft:config teams.Team2.color
data modify storage mythcraft:temp currentTeam set value "None"
execute if entity @s[team=Team1] run data modify storage mythcraft:temp currentTeam set from storage mythcraft:config teams.Team1.name
execute if entity @s[team=Team2] run data modify storage mythcraft:temp currentTeam set from storage mythcraft:config teams.Team2.name
function mythcraft:menu/teamselect_show with storage mythcraft:temp
