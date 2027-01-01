# Append the teleport button for city slot $(n) (owner, VP and perks in the tooltip) to mythcraft:temp menuActions
$function mythcraft:rewards/city_reward_text {cityId:City$(n)}
data modify storage mythcraft:temp btn set value {owner:"Unaligned"}
$data modify storage mythcraft:temp btn.n set value $(n)
data modify storage mythcraft:temp btn.rewards set from storage mythcraft:temp cityRewardText
$data modify storage mythcraft:temp btn.vp set from storage mythcraft:config cities.City$(n).vpValue
$data modify storage mythcraft:temp btn.name set from storage mythcraft:config cities.City$(n).name
data modify storage mythcraft:temp btn.ownerColor set from storage mythcraft:config teams.Unaligned.color
$execute if score City$(n) cityOwnership matches 1 run data modify storage mythcraft:temp btn.owner set from storage mythcraft:config teams.Team1.name
$execute if score City$(n) cityOwnership matches 1 run data modify storage mythcraft:temp btn.ownerColor set from storage mythcraft:config teams.Team1.color
$execute if score City$(n) cityOwnership matches 2 run data modify storage mythcraft:temp btn.owner set from storage mythcraft:config teams.Team2.name
$execute if score City$(n) cityOwnership matches 2 run data modify storage mythcraft:temp btn.ownerColor set from storage mythcraft:config teams.Team2.color
function mythcraft:menu/helpers/city_button_add with storage mythcraft:temp btn
