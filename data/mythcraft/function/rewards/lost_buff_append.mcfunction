# Append the name of city buff $(id) (without the "while held" part) to lostBuffs
$data modify storage mythcraft:temp _crName set from storage mythcraft:rewards $(id)
data modify storage mythcraft:temp _crName set string storage mythcraft:temp _crName 0 -7
function mythcraft:rewards/lost_buff_join with storage mythcraft:temp
