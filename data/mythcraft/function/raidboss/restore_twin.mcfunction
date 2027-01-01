# Summon a missing twin here with the other twin's health. Params: $(spawn) (spawn/<name>), $(tag), $(other)
$function mythcraft:raidboss/spawn/$(spawn) with storage mythcraft:raidboss
$execute as @e[tag=$(tag)] run data modify entity @s Health set from entity @e[tag=$(other),limit=1] Health
$execute if entity @a[tag=debugMode] run say [DEBUG] Raid Boss twin $(tag) restored
