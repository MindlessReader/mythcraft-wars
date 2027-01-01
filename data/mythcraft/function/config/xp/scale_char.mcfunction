# Params: $(name) — character threshold fake player; x game length %, at least 1
$scoreboard players operation $(name) characterXPThresholds *= #lengthPct xpThresholds
$scoreboard players operation $(name) characterXPThresholds /= C_100 mathCounter
$execute if score $(name) characterXPThresholds matches ..0 run scoreboard players set $(name) characterXPThresholds 1
