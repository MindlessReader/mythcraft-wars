# Reads current XP threshold settings and opens the XP editor dialog
data modify storage mythcraft:temp currentCharLvl2 set from storage mythcraft:config xp.character.level2
data modify storage mythcraft:temp currentCharLvl3 set from storage mythcraft:config xp.character.level3
data modify storage mythcraft:temp currentCharLvl4 set from storage mythcraft:config xp.character.level4
data modify storage mythcraft:temp currentCharLvl5 set from storage mythcraft:config xp.character.level5
data modify storage mythcraft:temp currentSkillLvl1 set from storage mythcraft:config xp.skill.level1
data modify storage mythcraft:temp currentSkillLvl2 set from storage mythcraft:config xp.skill.level2
data modify storage mythcraft:temp currentSkillLvl3 set from storage mythcraft:config xp.skill.level3
data modify storage mythcraft:temp currentSkillLvl4 set from storage mythcraft:config xp.skill.level4
data modify storage mythcraft:temp currentSkillLvl5 set from storage mythcraft:config xp.skill.level5
data modify storage mythcraft:temp currentRefMinutes set from storage mythcraft:config xp.scaling.refMinutes
data modify storage mythcraft:temp currentRefTeamSize set from storage mythcraft:config xp.scaling.refTeamSize
function mythcraft:config/xp/detect_preset
execute store result storage mythcraft:temp lengthPct int 1 run scoreboard players get #lengthPct xpThresholds
execute store result storage mythcraft:temp teamPct int 1 run scoreboard players get #teamPct xpThresholds
function mythcraft:config/show/xp with storage mythcraft:temp
