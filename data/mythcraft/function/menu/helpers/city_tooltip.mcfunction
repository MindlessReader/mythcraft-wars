# Fill mythcraft:temp city$(n)Owner/OwnerColor/Vp/Rewards (shown as "Benefits") for the city button tooltip in the main menu
$function mythcraft:rewards/city_reward_text {cityId:City$(n)}
$data modify storage mythcraft:temp city$(n)Rewards set from storage mythcraft:temp cityRewardText
$data modify storage mythcraft:temp city$(n)Vp set from storage mythcraft:config cities.City$(n).vpValue
$data modify storage mythcraft:temp city$(n)Owner set value "Unaligned"
$data modify storage mythcraft:temp city$(n)OwnerColor set from storage mythcraft:config teams.Unaligned.color
$execute if score City$(n) cityOwnership matches 1 run data modify storage mythcraft:temp city$(n)Owner set from storage mythcraft:config teams.Team1.name
$execute if score City$(n) cityOwnership matches 1 run data modify storage mythcraft:temp city$(n)OwnerColor set from storage mythcraft:config teams.Team1.color
$execute if score City$(n) cityOwnership matches 2 run data modify storage mythcraft:temp city$(n)Owner set from storage mythcraft:config teams.Team2.name
$execute if score City$(n) cityOwnership matches 2 run data modify storage mythcraft:temp city$(n)OwnerColor set from storage mythcraft:config teams.Team2.color
