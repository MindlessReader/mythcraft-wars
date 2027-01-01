# Applies XP threshold settings from the dialog
# Parameters: $(charLvl2)..$(charLvl5), $(skillLvl1)..$(skillLvl5), $(refMinutes), $(refTeamSize)
$data modify storage mythcraft:config xp.character set value {level2:$(charLvl2),level3:$(charLvl3),level4:$(charLvl4),level5:$(charLvl5)}
$data modify storage mythcraft:config xp.skill set value {level1:$(skillLvl1),level2:$(skillLvl2),level3:$(skillLvl3),level4:$(skillLvl4),level5:$(skillLvl5)}
$data modify storage mythcraft:config xp.scaling set value {refMinutes:$(refMinutes),refTeamSize:$(refTeamSize)}
# Sync config values into scoreboards
function mythcraft:config/sync_xp
# Navigate back to main menu
function mythcraft:config/open
