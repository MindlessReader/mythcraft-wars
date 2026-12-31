# Report a location whose teleport is unset (players would be sent to 0 64 0)
# or whose troop limit is above 0 with an empty troop pool (no troops can spawn)
$execute if data storage mythcraft:config $(path).teleport{x:0,y:64,z:0} run tellraw @a[tag=admin] {text:"[Mythcraft Wars] Config warning: $(label) has no teleport point set (teleporting there shows an error).",color:"gold"}
$execute if data storage mythcraft:config $(path).teleport{x:0,y:64,z:0} run say [Mythcraft Wars] Config warning: $(label) has no teleport point set
$execute if data storage mythcraft:config $(path).teleport{x:0,y:64,z:0} run scoreboard players add #cfgProblems mathCounter 1
$execute store result score #cap mathCounter run data get storage mythcraft:config $(path).troopCap
$execute if score #cap mathCounter matches 1.. unless data storage mythcraft:config $(path).regularPool[0] run say [Mythcraft Wars] Config problem: $(label) has a troop limit but no regular troop types selected
$execute if score #cap mathCounter matches 1.. unless data storage mythcraft:config $(path).regularPool[0] run tellraw @a[tag=admin] {text:"[Mythcraft Wars] Config problem: $(label) has a troop limit but no regular troop types selected, so no troops can spawn.",color:"red"}
$execute if score #cap mathCounter matches 1.. unless data storage mythcraft:config $(path).regularPool[0] run scoreboard players add #cfgProblems mathCounter 1
$execute store result score #cap mathCounter run data get storage mythcraft:config $(path).bossCap
$execute if score #cap mathCounter matches 1.. unless data storage mythcraft:config $(path).bossPool[0] run say [Mythcraft Wars] Config problem: $(label) has a boss limit but no boss types selected
$execute if score #cap mathCounter matches 1.. unless data storage mythcraft:config $(path).bossPool[0] run tellraw @a[tag=admin] {text:"[Mythcraft Wars] Config problem: $(label) has a boss limit but no boss types selected, so no bosses can spawn.",color:"red"}
$execute if score #cap mathCounter matches 1.. unless data storage mythcraft:config $(path).bossPool[0] run scoreboard players add #cfgProblems mathCounter 1
