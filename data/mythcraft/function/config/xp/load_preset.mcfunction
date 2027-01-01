# Params: $(i) — copy preset i's thresholds into the config, then reopen the XP screen
$execute unless data storage mythcraft:config xp.presets[$(i)] run return run function mythcraft:config/xp/presets
$data modify storage mythcraft:config xp.character set from storage mythcraft:config xp.presets[$(i)].character
$data modify storage mythcraft:config xp.skill set from storage mythcraft:config xp.presets[$(i)].skill
function mythcraft:config/sync_xp
$tellraw @s [{text:"[Mythcraft Wars] Loaded XP preset ",color:"green"},{nbt:"xp.presets[$(i)].name",storage:"mythcraft:config",color:"yellow"},{text:".",color:"green"}]
function mythcraft:config/edit/xp
