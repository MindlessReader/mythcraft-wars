# Give @s the item rewards of every city their team captured since they last received city rewards
# (they were offline or not on the team at the time). Called from tick when rewardSeq is behind.
execute if score City1 cityOwnership matches 1 if score City1 captureSeq > @s rewardSeq as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City1"}
execute if score City1 cityOwnership matches 2 if score City1 captureSeq > @s rewardSeq as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City1"}
execute if score City2 cityOwnership matches 1 if score City2 captureSeq > @s rewardSeq as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City2"}
execute if score City2 cityOwnership matches 2 if score City2 captureSeq > @s rewardSeq as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City2"}
execute if score City3 cityOwnership matches 1 if score City3 captureSeq > @s rewardSeq as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City3"}
execute if score City3 cityOwnership matches 2 if score City3 captureSeq > @s rewardSeq as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City3"}
execute if score City4 cityOwnership matches 1 if score City4 captureSeq > @s rewardSeq as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City4"}
execute if score City4 cityOwnership matches 2 if score City4 captureSeq > @s rewardSeq as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City4"}
execute if score City5 cityOwnership matches 1 if score City5 captureSeq > @s rewardSeq as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City5"}
execute if score City5 cityOwnership matches 2 if score City5 captureSeq > @s rewardSeq as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City5"}
execute if score City6 cityOwnership matches 1 if score City6 captureSeq > @s rewardSeq as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City6"}
execute if score City6 cityOwnership matches 2 if score City6 captureSeq > @s rewardSeq as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City6"}
execute if score City7 cityOwnership matches 1 if score City7 captureSeq > @s rewardSeq as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City7"}
execute if score City7 cityOwnership matches 2 if score City7 captureSeq > @s rewardSeq as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City7"}
# players with no score yet (never received city rewards) get every owned city
execute unless score @s rewardSeq matches -2147483648.. if score City1 cityOwnership matches 1 as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City1"}
execute unless score @s rewardSeq matches -2147483648.. if score City1 cityOwnership matches 2 as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City1"}
execute unless score @s rewardSeq matches -2147483648.. if score City2 cityOwnership matches 1 as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City2"}
execute unless score @s rewardSeq matches -2147483648.. if score City2 cityOwnership matches 2 as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City2"}
execute unless score @s rewardSeq matches -2147483648.. if score City3 cityOwnership matches 1 as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City3"}
execute unless score @s rewardSeq matches -2147483648.. if score City3 cityOwnership matches 2 as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City3"}
execute unless score @s rewardSeq matches -2147483648.. if score City4 cityOwnership matches 1 as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City4"}
execute unless score @s rewardSeq matches -2147483648.. if score City4 cityOwnership matches 2 as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City4"}
execute unless score @s rewardSeq matches -2147483648.. if score City5 cityOwnership matches 1 as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City5"}
execute unless score @s rewardSeq matches -2147483648.. if score City5 cityOwnership matches 2 as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City5"}
execute unless score @s rewardSeq matches -2147483648.. if score City6 cityOwnership matches 1 as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City6"}
execute unless score @s rewardSeq matches -2147483648.. if score City6 cityOwnership matches 2 as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City6"}
execute unless score @s rewardSeq matches -2147483648.. if score City7 cityOwnership matches 1 as @s[team=Team1] run function mythcraft:rewards/grant_city_rewards {cityId:"City7"}
execute unless score @s rewardSeq matches -2147483648.. if score City7 cityOwnership matches 2 as @s[team=Team2] run function mythcraft:rewards/grant_city_rewards {cityId:"City7"}
scoreboard players operation @s rewardSeq = #latest captureSeq
