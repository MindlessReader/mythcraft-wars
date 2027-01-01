# Params: $(name) — skill threshold fake player; x game length % and x players per team %, at least 1
$scoreboard players operation $(name) xpThresholds *= #lengthPct xpThresholds
$scoreboard players operation $(name) xpThresholds /= C_100 mathCounter
$scoreboard players operation $(name) xpThresholds *= #teamPct xpThresholds
$scoreboard players operation $(name) xpThresholds /= C_100 mathCounter
$execute if score $(name) xpThresholds matches ..0 run scoreboard players set $(name) xpThresholds 1
