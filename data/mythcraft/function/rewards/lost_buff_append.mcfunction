# Append the name of city buff $(id) to lostBuffs (quest name minus its " (5:00)" duration)
$data modify storage mythcraft:temp _crName set from storage mythcraft:rewards $(id)
data modify storage mythcraft:temp _crName set string storage mythcraft:temp _crName 0 -7
function mythcraft:rewards/lost_buff_join with storage mythcraft:temp
