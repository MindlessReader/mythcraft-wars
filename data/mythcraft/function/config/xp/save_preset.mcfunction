# Save as Preset: apply the dialog's values, then store the thresholds under $(newPreset) (replacing a preset with that name)
# Parameters: those of config/apply/xp, plus $(newPreset)
$data modify storage mythcraft:temp savePreset set value {name:"$(newPreset)"}
execute if data storage mythcraft:temp savePreset{name:""} run return run tellraw @s {text:"[Mythcraft Wars] Type a name in Preset name first.",color:"red"}
$data modify storage mythcraft:config xp.character set value {level2:$(charLvl2),level3:$(charLvl3),level4:$(charLvl4),level5:$(charLvl5)}
$data modify storage mythcraft:config xp.skill set value {level1:$(skillLvl1),level2:$(skillLvl2),level3:$(skillLvl3),level4:$(skillLvl4),level5:$(skillLvl5)}
$data modify storage mythcraft:config xp.scaling set value {refMinutes:$(refMinutes),refTeamSize:$(refTeamSize)}
function mythcraft:config/sync_xp
$data remove storage mythcraft:config xp.presets[{name:"$(newPreset)"}]
data modify storage mythcraft:temp savePreset.character set from storage mythcraft:config xp.character
data modify storage mythcraft:temp savePreset.skill set from storage mythcraft:config xp.skill
data modify storage mythcraft:config xp.presets append from storage mythcraft:temp savePreset
$tellraw @s [{text:"[Mythcraft Wars] Saved XP preset ",color:"green"},{text:"$(newPreset)",color:"yellow"},{text:".",color:"green"}]
function mythcraft:config/edit/xp
