# Run as the player whose hit crossed an HP threshold: 5 character XP, 5 skill XP at a skill location, assassin totem charge
scoreboard players add @s characterXP 5
function mythcraft:leveling/character/checklevel
function mythcraft:raidboss/grant_skill_xp {amount:5}
execute if score @s playerClass matches 2 run function mythcraft:totem/charge {amount:5}
