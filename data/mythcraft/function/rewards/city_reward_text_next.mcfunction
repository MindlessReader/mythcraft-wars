# Append the name of _crPool[0] to cityRewardText, then repeat for the rest of the list
execute unless data storage mythcraft:temp _crPool[0] run return 0
data modify storage mythcraft:temp _crId set from storage mythcraft:temp _crPool[0]
data remove storage mythcraft:temp _crPool[0]
function mythcraft:rewards/city_reward_name with storage mythcraft:temp
function mythcraft:rewards/city_reward_text_next
