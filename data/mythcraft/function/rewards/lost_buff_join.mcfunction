$execute if data storage mythcraft:temp {lostBuffs:""} run return run data modify storage mythcraft:temp lostBuffs set value "$(_crName)"
$data modify storage mythcraft:temp lostBuffs set value "$(lostBuffs), $(_crName)"
