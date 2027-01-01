# Report a tiebreak city that isn't one of the cities in the game. Params: $(tiebreakCity)
$execute unless score $(tiebreakCity) cityActive matches 1 run tellraw @a[tag=admin] {text:"[Mythcraft Wars] Config problem: the tiebreak city ($(tiebreakCity)) is not one of the cities in the game, so ties won't be broken.",color:"red"}
$execute unless score $(tiebreakCity) cityActive matches 1 run say [Mythcraft Wars] Config problem: tiebreak city $(tiebreakCity) is not in the game
$execute unless score $(tiebreakCity) cityActive matches 1 run scoreboard players add #cfgProblems mathCounter 1
