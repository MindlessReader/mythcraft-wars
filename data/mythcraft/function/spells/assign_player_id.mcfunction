# Give @s the next unused player id (used to credit fireball damage to the caster)
scoreboard players add #nextId playerId 1
scoreboard players operation @s playerId = #nextId playerId
