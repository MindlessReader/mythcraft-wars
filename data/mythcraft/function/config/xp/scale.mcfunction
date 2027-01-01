# Game start: work out this game's XP scaling, then sync the thresholds
# Length % = (pre-game + quests + gaps between quests) / refMinutes; team % = players per team (average of both teams) / refTeamSize
# A reference of 0 turns that scaling off.
scoreboard players set #lengthPct xpThresholds 100
scoreboard players set #teamPct xpThresholds 100

# Game length in seconds
execute store result score #xpLen mathCounter run data get storage mythcraft:config game.questCount
execute store result score #xpTmp mathCounter run data get storage mythcraft:config game.questDuration
scoreboard players operation #xpLen mathCounter *= #xpTmp mathCounter
execute store result score #xpTmp mathCounter run data get storage mythcraft:config game.questCount
scoreboard players remove #xpTmp mathCounter 1
execute if score #xpTmp mathCounter matches ..-1 run scoreboard players set #xpTmp mathCounter 0
execute store result score #xpGap mathCounter run data get storage mythcraft:config game.betweenQuestDelay
scoreboard players operation #xpTmp mathCounter *= #xpGap mathCounter
scoreboard players operation #xpLen mathCounter += #xpTmp mathCounter
execute store result score #xpTmp mathCounter run data get storage mythcraft:config game.preGameDuration
scoreboard players operation #xpLen mathCounter += #xpTmp mathCounter
scoreboard players operation #xpLen mathCounter *= C_100 mathCounter
execute store result score #xpRef mathCounter run data get storage mythcraft:config xp.scaling.refMinutes
scoreboard players operation #xpRef mathCounter *= C_60 mathCounter
execute if score #xpRef mathCounter matches 1.. run scoreboard players operation #xpLen mathCounter /= #xpRef mathCounter
execute if score #xpRef mathCounter matches 1.. run scoreboard players operation #lengthPct xpThresholds = #xpLen mathCounter

# Players per team x 100 = players on both teams x 100 / 2 (at least one per team)
execute store result score #xpTeam mathCounter if entity @a[team=Team1]
execute store result score #xpTmp mathCounter if entity @a[team=Team2]
scoreboard players operation #xpTeam mathCounter += #xpTmp mathCounter
execute if score #xpTeam mathCounter matches ..1 run scoreboard players set #xpTeam mathCounter 2
scoreboard players operation #xpTeam mathCounter *= C_100 mathCounter
execute store result score #xpRef mathCounter run data get storage mythcraft:config xp.scaling.refTeamSize
scoreboard players operation #xpRef mathCounter *= C_2 mathCounter
execute if score #xpRef mathCounter matches 1.. run scoreboard players operation #xpTeam mathCounter /= #xpRef mathCounter
execute if score #xpRef mathCounter matches 1.. run scoreboard players operation #teamPct xpThresholds = #xpTeam mathCounter

execute if score #lengthPct xpThresholds matches ..0 run scoreboard players set #lengthPct xpThresholds 1
execute if score #teamPct xpThresholds matches ..0 run scoreboard players set #teamPct xpThresholds 1
function mythcraft:config/sync_xp
