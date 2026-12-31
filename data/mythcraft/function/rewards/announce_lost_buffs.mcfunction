# Tell $(team) which city buffs they lost
$data modify storage mythcraft:temp _lostTeam set value "$(team)"
function mythcraft:rewards/announce_lost_buffs_show with storage mythcraft:temp
