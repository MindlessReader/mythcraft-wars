# Report $(label)'s name if it contains a " or \ (breaks troop/raid boss spawns and chat text)
scoreboard players set #ok mathCounter 0
$execute store result score #ok mathCounter run function mythcraft:config/validate/name_test with storage mythcraft:config $(path)
$execute if score #ok mathCounter matches 0 run say [Mythcraft Wars] Config problem: the name of $(label) contains a " or \ character, which breaks troop spawns and messages. Rename it.
$execute if score #ok mathCounter matches 0 run tellraw @a[tag=admin] {text:"[Mythcraft Wars] Config problem: the name of $(label) contains a \" or \\ character, which breaks troop spawns and messages. Rename it.",color:"red"}
execute if score #ok mathCounter matches 0 run scoreboard players add #cfgProblems mathCounter 1
