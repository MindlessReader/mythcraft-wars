$execute if data storage mythcraft:temp {cityRewardText:""} run return run data modify storage mythcraft:temp cityRewardText set value "$(_crName)"
$data modify storage mythcraft:temp cityRewardText set value "$(cityRewardText), $(_crName)"
