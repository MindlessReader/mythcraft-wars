# Deal 1 player-attributed burn damage (called every 20 ticks from fireburntick)
# in_fire damage type has no knockback; credit goes to the caster (_fbOwner = caster's playerId),
# or the nearest teammate if the caster has left
scoreboard players set @s _fbSubTick 0
scoreboard players operation #caster playerId = @s _fbOwner
execute as @a if score @s playerId = #caster playerId run tag @s add _fbCaster
execute unless entity @a[tag=_fbCaster] if entity @s[tag=_fbTeam1] run tag @p[team=Team1] add _fbCaster
execute unless entity @a[tag=_fbCaster] if entity @s[tag=_fbTeam2] run tag @p[team=Team2] add _fbCaster
execute if entity @s[tag=_fbTeam1] run damage @s 1 minecraft:in_fire by @a[tag=_fbCaster,limit=1]
execute if entity @s[tag=_fbTeam2] run damage @s 1 minecraft:in_fire by @a[tag=_fbCaster,limit=1]
tag @a remove _fbCaster
