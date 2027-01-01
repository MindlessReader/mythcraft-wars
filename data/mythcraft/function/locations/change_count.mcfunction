# adminNav 23/24: one city fewer / more. Params: $(delta) (-1 or 1)
execute if score QuestTracker gameRunning matches 1 run return run function mythcraft:locations/locked
function mythcraft:locations/save_all
execute store result score #newCount mathCounter run data get storage mythcraft:config game.cityCount
# (scoreboard players add rejects negative numbers, so add through a score)
$scoreboard players set #delta mathCounter $(delta)
scoreboard players operation #newCount mathCounter += #delta mathCounter
execute if score #newCount mathCounter matches ..2 run tellraw @s {text:"[Mythcraft Wars] A game needs at least 3 cities (2 capitals and at least one to conquer).",color:"red"}
execute if score #newCount mathCounter > #maxCities cityActive run tellraw @s [{text:"[Mythcraft Wars] The pack supports at most ",color:"red"},{score:{name:"#maxCities",objective:"cityActive"},color:"red"},{text:" cities (MAX_CITIES in tools/gen_slots.py).",color:"red"}]
execute if score #newCount mathCounter matches 3.. if score #newCount mathCounter <= #maxCities cityActive run function mythcraft:locations/change_count_do
function mythcraft:locations/open
