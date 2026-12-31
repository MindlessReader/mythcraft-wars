# Append the display name of reward $(_crId) to cityRewardText (city buffs use cityBuffNames, without the quest duration)
$data modify storage mythcraft:temp _crName set from storage mythcraft:rewards $(_crId)
$data modify storage mythcraft:temp _crName set from storage mythcraft:rewards cityBuffNames.$(_crId)
function mythcraft:rewards/city_reward_append with storage mythcraft:temp
