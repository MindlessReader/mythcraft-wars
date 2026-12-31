# Teleport point not set: error to the player, no teleport
# Macro: $(locationName)
$tellraw @s {text:"$(locationName) has no teleport point set yet. Ask an admin to set one in the config menu.",color:"red"}
scoreboard players set @s teleportLocation 0
