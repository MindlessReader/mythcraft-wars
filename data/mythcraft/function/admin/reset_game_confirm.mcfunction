# Reset the game (after confirmation)
scoreboard players set @s adminAction 0
function mythcraft:resetgame
tellraw @a[tag=admin] {text:"[Mythcraft Wars] Game reset.",color:"gold"}
function mythcraft:admin/open
