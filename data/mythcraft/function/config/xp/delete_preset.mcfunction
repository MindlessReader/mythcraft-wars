# Params: $(i) — delete preset i
$execute unless data storage mythcraft:config xp.presets[$(i)] run return run function mythcraft:config/xp/presets
$tellraw @s [{text:"[Mythcraft Wars] Deleted XP preset ",color:"green"},{nbt:"xp.presets[$(i)].name",storage:"mythcraft:config",color:"yellow"},{text:".",color:"green"}]
$data remove storage mythcraft:config xp.presets[$(i)]
function mythcraft:config/xp/presets
