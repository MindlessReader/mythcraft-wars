# Run as a piece of a split Slime King raid boss: remove it without drops or a visible death animation
data modify entity @s DeathLootTable set value "minecraft:empty"
tp @s ~ -200 ~
kill @s
