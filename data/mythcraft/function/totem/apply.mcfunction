# Set max_damage and damage on totem (macro: totemMaxDamage, totemDamage)
$item modify entity @s weapon.offhand {type:"minecraft:set_components",components:{"minecraft:max_damage":$(totemMaxDamage),"minecraft:damage":$(totemDamage)}}
