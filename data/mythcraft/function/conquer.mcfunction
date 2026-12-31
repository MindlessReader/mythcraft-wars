# set ownership
$scoreboard players set $(cityId) cityOwnership $(teamId)
$function mythcraft:setup/sidebar_color {cityId:$(cityId), teamName:$(teamName)}

# grant city rewards from config
$execute as @a[team=$(teamName)] run function mythcraft:rewards/grant_city_rewards {cityId:$(cityId)}
# record the capture so team members who are offline now get the rewards when they're back (rewards/catch_up)
scoreboard players add #latest captureSeq 1
$scoreboard players operation $(cityId) captureSeq = #latest captureSeq
$scoreboard players operation @a[team=$(teamName)] rewardSeq = #latest captureSeq
# tell the capturing team what the city gives; tell the other team which buffs they lost
$function mythcraft:rewards/city_reward_text {cityId:$(cityId)}
$data modify storage mythcraft:temp _capTeam set value "$(teamName)"
$data modify storage mythcraft:temp _capCity set value "$(cityDisplayName)"
execute unless data storage mythcraft:temp {cityRewardText:"None"} run function mythcraft:rewards/announce_capture with storage mythcraft:temp
function mythcraft:rewards/snapshot_buffs
function mythcraft:rewards/update_city_buffs
function mythcraft:rewards/report_lost_buffs

# if current quest is to capture this city and is active, set current quest winner to this team and call quest end
$execute if score QuestTracker questWinner matches 0 if score QuestTracker questLocation = $(cityId) locationId run function mythcraft:quests/conquerquestattackreward {cityName:$(cityId), teamId:$(teamId), teamName:$(teamName)}

# respawn troops
$function mythcraft:respawn/spawnall {cityId:$(cityId), cityName:$(cityId), teamName:$(teamName), cityDisplayName:"$(cityDisplayName)"}
$execute if score QuestTracker endGame matches 0 run function mythcraft:respawn/start_grace {cityId:$(cityId)}

# reset troop counts to full caps
$scoreboard players operation $(cityId) troopCount = $(cityId) troopCap
$scoreboard players operation $(cityId) bossCount = $(cityId) bossCap
$scoreboard players operation $(cityId) troopCountLastChecked = $(cityId) troopCap
$scoreboard players operation $(cityId) bossCountLastChecked = $(cityId) bossCap
$scoreboard players set $(cityId) regenActive 0

# resolve team display name for announcements
$data modify storage mythcraft:temp teamDisplayName set from storage mythcraft:config teams.$(teamName).name
$data modify storage mythcraft:temp teamColor set from storage mythcraft:config teams.$(teamName).color
$data modify storage mythcraft:temp cityDisplayName set value "$(cityDisplayName)"
$data modify storage mythcraft:temp cityId set value "$(cityId)"
$data modify storage mythcraft:temp teamName set value "$(teamName)"
function mythcraft:conquer_announce with storage mythcraft:temp

$execute if score $(cityId) cityOwnership matches 2 as @s[team=Team1] as @a[team=Team1] at @s run playsound minecraft:entity.wither.death master @s ~ ~ ~
$execute if score $(cityId) cityOwnership matches 1 as @s[team=Team2] as @a[team=Team2] at @s run playsound minecraft:entity.wither.death master @s ~ ~ ~

$execute if score $(cityId) cityOwnership matches 1 as @s[team=Team1] as @a[team=Team1] at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 100
$execute if score $(cityId) cityOwnership matches 2 as @s[team=Team2] as @a[team=Team2] at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 100

# add to player's cities conquered statistic (for fun)
scoreboard players add @s citiesConquered 1
