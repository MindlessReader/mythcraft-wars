# mythcraft:temp presetName = the saved preset whose thresholds match the current ones, or "Custom"
data modify storage mythcraft:temp presetName set value "Custom"
data modify storage mythcraft:temp presetCmp set value {}
data modify storage mythcraft:temp presetCmp.character set from storage mythcraft:config xp.character
data modify storage mythcraft:temp presetCmp.skill set from storage mythcraft:config xp.skill
function mythcraft:config/xp/detect_preset_do with storage mythcraft:temp presetCmp
