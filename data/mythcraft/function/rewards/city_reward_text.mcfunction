# Build mythcraft:temp cityRewardText: the reward names of $(cityId), comma separated ("None" if empty)
data modify storage mythcraft:temp cityRewardText set value ""
$data modify storage mythcraft:temp _crPool set from storage mythcraft:config cities.$(cityId).rewardPool
function mythcraft:rewards/city_reward_text_next
execute if data storage mythcraft:temp {cityRewardText:""} run data modify storage mythcraft:temp cityRewardText set value "None"
