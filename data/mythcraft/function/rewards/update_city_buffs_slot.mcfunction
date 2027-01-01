# Set the CityBuff* flags of the team owning city $(c) for the buffs in its reward pool
# Params: $(c) — slot id (City1..)
$execute if score $(c) cityOwnership matches 1 if data storage mythcraft:config {cities:{$(c):{rewardPool:["buff_resistance"]}}} run scoreboard players set Team1 CityBuffResistance 1
$execute if score $(c) cityOwnership matches 2 if data storage mythcraft:config {cities:{$(c):{rewardPool:["buff_resistance"]}}} run scoreboard players set Team2 CityBuffResistance 1
$execute if score $(c) cityOwnership matches 1 if data storage mythcraft:config {cities:{$(c):{rewardPool:["buff_speed"]}}} run scoreboard players set Team1 CityBuffSpeed 1
$execute if score $(c) cityOwnership matches 2 if data storage mythcraft:config {cities:{$(c):{rewardPool:["buff_speed"]}}} run scoreboard players set Team2 CityBuffSpeed 1
$execute if score $(c) cityOwnership matches 1 if data storage mythcraft:config {cities:{$(c):{rewardPool:["buff_health_boost"]}}} run scoreboard players set Team1 CityBuffHealthBoost 1
$execute if score $(c) cityOwnership matches 2 if data storage mythcraft:config {cities:{$(c):{rewardPool:["buff_health_boost"]}}} run scoreboard players set Team2 CityBuffHealthBoost 1
$execute if score $(c) cityOwnership matches 1 if data storage mythcraft:config {cities:{$(c):{rewardPool:["buff_strength"]}}} run scoreboard players set Team1 CityBuffStrength 1
$execute if score $(c) cityOwnership matches 2 if data storage mythcraft:config {cities:{$(c):{rewardPool:["buff_strength"]}}} run scoreboard players set Team2 CityBuffStrength 1
