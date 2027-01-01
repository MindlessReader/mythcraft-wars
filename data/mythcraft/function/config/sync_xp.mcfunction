# Syncs XP threshold config values into scoreboards, scaled for the running game
# Called on every load, after config editor saves and at game start (config/xp/scale sets the percentages)

# Character XP thresholds (levels 2-5)
execute store result score CharLvl2 characterXPThresholds run data get storage mythcraft:config xp.character.level2
execute store result score CharLvl3 characterXPThresholds run data get storage mythcraft:config xp.character.level3
execute store result score CharLvl4 characterXPThresholds run data get storage mythcraft:config xp.character.level4
execute store result score CharLvl5 characterXPThresholds run data get storage mythcraft:config xp.character.level5

# Skill XP thresholds (levels 1-5)
execute store result score Threshold1 xpThresholds run data get storage mythcraft:config xp.skill.level1
execute store result score Threshold2 xpThresholds run data get storage mythcraft:config xp.skill.level2
execute store result score Threshold3 xpThresholds run data get storage mythcraft:config xp.skill.level3
execute store result score Threshold4 xpThresholds run data get storage mythcraft:config xp.skill.level4
execute store result score Threshold5 xpThresholds run data get storage mythcraft:config xp.skill.level5

# Scaling: all thresholds x game length %, skill thresholds also x players per team % (100 = unscaled)
execute unless score #lengthPct xpThresholds matches 1.. run scoreboard players set #lengthPct xpThresholds 100
execute unless score #teamPct xpThresholds matches 1.. run scoreboard players set #teamPct xpThresholds 100
scoreboard players set C_100 mathCounter 100
function mythcraft:config/xp/scale_char {name:CharLvl2}
function mythcraft:config/xp/scale_char {name:CharLvl3}
function mythcraft:config/xp/scale_char {name:CharLvl4}
function mythcraft:config/xp/scale_char {name:CharLvl5}
function mythcraft:config/xp/scale_skill {name:Threshold1}
function mythcraft:config/xp/scale_skill {name:Threshold2}
function mythcraft:config/xp/scale_skill {name:Threshold3}
function mythcraft:config/xp/scale_skill {name:Threshold4}
function mythcraft:config/xp/scale_skill {name:Threshold5}
