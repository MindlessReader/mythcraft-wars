# selectClass trigger from a player who isn't on Team1/Team2: choosing a class gives the class kit (clears the
# inventory), so it needs a team first
tellraw @s {text:"Join a team before choosing a class.",color:"red"}
scoreboard players set @s selectClass 0
scoreboard players enable @s selectClass
