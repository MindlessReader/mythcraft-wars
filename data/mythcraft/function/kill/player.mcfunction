# character XP for player kills (worth more than troop kills); only for team players in a running game
execute unless entity @s[tag=mwTeam] run return run advancement revoke @s only mythcraft:kill/player
execute unless score QuestTracker gameRunning matches 1 run return run advancement revoke @s only mythcraft:kill/player
scoreboard players operation @s characterXP += PlayerKill characterXPReward
function mythcraft:leveling/character/checklevel
# assassin totem charge (+3 for player kills)
execute if score @s playerClass matches 2 run function mythcraft:totem/charge {amount:3}
advancement revoke @s only mythcraft:kill/player
