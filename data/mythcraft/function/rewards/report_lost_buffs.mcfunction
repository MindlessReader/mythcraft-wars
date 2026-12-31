# Tell each team which city buffs they no longer have since snapshot_buffs (a buff another of their
# cities still gives is not lost)
data modify storage mythcraft:temp lostBuffs set value ""
execute if score #prevT1Resistance mathCounter matches 1 if score Team1 CityBuffResistance matches 0 run function mythcraft:rewards/lost_buff_append {id:"buff_resistance"}
execute if score #prevT1Speed mathCounter matches 1 if score Team1 CityBuffSpeed matches 0 run function mythcraft:rewards/lost_buff_append {id:"buff_speed"}
execute if score #prevT1HealthBoost mathCounter matches 1 if score Team1 CityBuffHealthBoost matches 0 run function mythcraft:rewards/lost_buff_append {id:"buff_health_boost"}
execute if score #prevT1Strength mathCounter matches 1 if score Team1 CityBuffStrength matches 0 run function mythcraft:rewards/lost_buff_append {id:"buff_strength"}
execute unless data storage mythcraft:temp {lostBuffs:""} run function mythcraft:rewards/announce_lost_buffs {team:"Team1"}
data modify storage mythcraft:temp lostBuffs set value ""
execute if score #prevT2Resistance mathCounter matches 1 if score Team2 CityBuffResistance matches 0 run function mythcraft:rewards/lost_buff_append {id:"buff_resistance"}
execute if score #prevT2Speed mathCounter matches 1 if score Team2 CityBuffSpeed matches 0 run function mythcraft:rewards/lost_buff_append {id:"buff_speed"}
execute if score #prevT2HealthBoost mathCounter matches 1 if score Team2 CityBuffHealthBoost matches 0 run function mythcraft:rewards/lost_buff_append {id:"buff_health_boost"}
execute if score #prevT2Strength mathCounter matches 1 if score Team2 CityBuffStrength matches 0 run function mythcraft:rewards/lost_buff_append {id:"buff_strength"}
execute unless data storage mythcraft:temp {lostBuffs:""} run function mythcraft:rewards/announce_lost_buffs {team:"Team2"}
