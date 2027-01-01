# Run as a marker: its block coordinates in #mvX/#mvY/#mvZ mathCounter (for messages)
execute store result score #mvX mathCounter run data get entity @s Pos[0]
execute store result score #mvY mathCounter run data get entity @s Pos[1]
execute store result score #mvZ mathCounter run data get entity @s Pos[2]
