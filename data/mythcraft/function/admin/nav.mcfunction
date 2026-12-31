# Admin dialog navigation: buttons use `trigger adminNav set <id>` instead of running functions
# directly, so the client doesn't ask for confirmation on every click (it does for op-level commands).
# Runs as an admin from tick. Generated mapping; keep ids stable (dialogs reference them).
scoreboard players operation #nav adminNav = @s adminNav
scoreboard players set @s adminNav 0
execute if score #nav adminNav matches 1 run function mythcraft:admin/conquer/edit_city {cityId:City1,cityNum:1}
execute if score #nav adminNav matches 2 run function mythcraft:admin/conquer/edit_city {cityId:City2,cityNum:2}
execute if score #nav adminNav matches 3 run function mythcraft:admin/conquer/edit_city {cityId:City3,cityNum:3}
execute if score #nav adminNav matches 4 run function mythcraft:admin/conquer/edit_city {cityId:City4,cityNum:4}
execute if score #nav adminNav matches 5 run function mythcraft:admin/conquer/edit_city {cityId:City5,cityNum:5}
execute if score #nav adminNav matches 6 run function mythcraft:admin/conquer/edit_city {cityId:City6,cityNum:6}
execute if score #nav adminNav matches 7 run function mythcraft:admin/conquer/edit_city {cityId:City7,cityNum:7}
execute if score #nav adminNav matches 8 run function mythcraft:config/show/cities_menu
execute if score #nav adminNav matches 9 run function mythcraft:config/show/skills_menu
execute if score #nav adminNav matches 10 run function mythcraft:config/show/teams_menu
execute if score #nav adminNav matches 11 run function mythcraft:config/edit/general
execute if score #nav adminNav matches 12 run function mythcraft:config/edit/game
execute if score #nav adminNav matches 13 run function mythcraft:config/edit/quest_rewards
execute if score #nav adminNav matches 14 run function mythcraft:config/edit/xp
execute if score #nav adminNav matches 15 run function mythcraft:config/edit/raidboss_rewards
execute if score #nav adminNav matches 16 run function mythcraft:config/refresh
execute if score #nav adminNav matches 17 run function mythcraft:config/open
execute if score #nav adminNav matches 18 run function mythcraft:config/edit/team {teamId:Team1,teamNum:1}
execute if score #nav adminNav matches 19 run function mythcraft:config/edit/team {teamId:Team2,teamNum:2}
execute if score #nav adminNav matches 20 run function mythcraft:config/edit/unaligned
execute if score #nav adminNav matches 21 run function mythcraft:config/teleport_nav_back
execute if score #nav adminNav matches 101 run function mythcraft:config/edit/city {cityId:City1,cityNum:1}
execute if score #nav adminNav matches 102 run function mythcraft:config/edit/city {cityId:City2,cityNum:2}
execute if score #nav adminNav matches 103 run function mythcraft:config/edit/city {cityId:City3,cityNum:3}
execute if score #nav adminNav matches 104 run function mythcraft:config/edit/city {cityId:City4,cityNum:4}
execute if score #nav adminNav matches 105 run function mythcraft:config/edit/city {cityId:City5,cityNum:5}
execute if score #nav adminNav matches 106 run function mythcraft:config/edit/city {cityId:City6,cityNum:6}
execute if score #nav adminNav matches 107 run function mythcraft:config/edit/city {cityId:City7,cityNum:7}
execute if score #nav adminNav matches 111 run function mythcraft:config/edit/city_troops {cityId:City1,cityNum:1}
execute if score #nav adminNav matches 112 run function mythcraft:config/edit/city_troops {cityId:City2,cityNum:2}
execute if score #nav adminNav matches 113 run function mythcraft:config/edit/city_troops {cityId:City3,cityNum:3}
execute if score #nav adminNav matches 114 run function mythcraft:config/edit/city_troops {cityId:City4,cityNum:4}
execute if score #nav adminNav matches 115 run function mythcraft:config/edit/city_troops {cityId:City5,cityNum:5}
execute if score #nav adminNav matches 116 run function mythcraft:config/edit/city_troops {cityId:City6,cityNum:6}
execute if score #nav adminNav matches 117 run function mythcraft:config/edit/city_troops {cityId:City7,cityNum:7}
execute if score #nav adminNav matches 121 run function mythcraft:config/edit/city_teleport {cityId:City1,cityNum:1}
execute if score #nav adminNav matches 122 run function mythcraft:config/edit/city_teleport {cityId:City2,cityNum:2}
execute if score #nav adminNav matches 123 run function mythcraft:config/edit/city_teleport {cityId:City3,cityNum:3}
execute if score #nav adminNav matches 124 run function mythcraft:config/edit/city_teleport {cityId:City4,cityNum:4}
execute if score #nav adminNav matches 125 run function mythcraft:config/edit/city_teleport {cityId:City5,cityNum:5}
execute if score #nav adminNav matches 126 run function mythcraft:config/edit/city_teleport {cityId:City6,cityNum:6}
execute if score #nav adminNav matches 127 run function mythcraft:config/edit/city_teleport {cityId:City7,cityNum:7}
execute if score #nav adminNav matches 131 run function mythcraft:config/edit/city_rewards {cityId:City1,cityNum:1}
execute if score #nav adminNav matches 132 run function mythcraft:config/edit/city_rewards {cityId:City2,cityNum:2}
execute if score #nav adminNav matches 133 run function mythcraft:config/edit/city_rewards {cityId:City3,cityNum:3}
execute if score #nav adminNav matches 134 run function mythcraft:config/edit/city_rewards {cityId:City4,cityNum:4}
execute if score #nav adminNav matches 135 run function mythcraft:config/edit/city_rewards {cityId:City5,cityNum:5}
execute if score #nav adminNav matches 136 run function mythcraft:config/edit/city_rewards {cityId:City6,cityNum:6}
execute if score #nav adminNav matches 137 run function mythcraft:config/edit/city_rewards {cityId:City7,cityNum:7}
execute if score #nav adminNav matches 141 run function mythcraft:config/edit/city_raidboss {cityId:City1,cityNum:1}
execute if score #nav adminNav matches 142 run function mythcraft:config/edit/city_raidboss {cityId:City2,cityNum:2}
execute if score #nav adminNav matches 143 run function mythcraft:config/edit/city_raidboss {cityId:City3,cityNum:3}
execute if score #nav adminNav matches 144 run function mythcraft:config/edit/city_raidboss {cityId:City4,cityNum:4}
execute if score #nav adminNav matches 145 run function mythcraft:config/edit/city_raidboss {cityId:City5,cityNum:5}
execute if score #nav adminNav matches 146 run function mythcraft:config/edit/city_raidboss {cityId:City6,cityNum:6}
execute if score #nav adminNav matches 147 run function mythcraft:config/edit/city_raidboss {cityId:City7,cityNum:7}
execute if score #nav adminNav matches 201 run function mythcraft:config/edit/skill {skill:Attack}
execute if score #nav adminNav matches 202 run function mythcraft:config/edit/skill {skill:Defense}
execute if score #nav adminNav matches 203 run function mythcraft:config/edit/skill {skill:Magic}
execute if score #nav adminNav matches 204 run function mythcraft:config/edit/skill {skill:Special}
execute if score #nav adminNav matches 211 run function mythcraft:config/edit/skill_troops {skill:Attack}
execute if score #nav adminNav matches 212 run function mythcraft:config/edit/skill_troops {skill:Defense}
execute if score #nav adminNav matches 213 run function mythcraft:config/edit/skill_troops {skill:Magic}
execute if score #nav adminNav matches 214 run function mythcraft:config/edit/skill_troops {skill:Special}
execute if score #nav adminNav matches 221 run function mythcraft:config/edit/skill_teleport {skill:Attack}
execute if score #nav adminNav matches 222 run function mythcraft:config/edit/skill_teleport {skill:Defense}
execute if score #nav adminNav matches 223 run function mythcraft:config/edit/skill_teleport {skill:Magic}
execute if score #nav adminNav matches 224 run function mythcraft:config/edit/skill_teleport {skill:Special}
execute if score #nav adminNav matches 231 run function mythcraft:config/edit/skill_raidboss {skill:Attack}
execute if score #nav adminNav matches 232 run function mythcraft:config/edit/skill_raidboss {skill:Defense}
execute if score #nav adminNav matches 233 run function mythcraft:config/edit/skill_raidboss {skill:Magic}
execute if score #nav adminNav matches 234 run function mythcraft:config/edit/skill_raidboss {skill:Special}
execute if score #nav adminNav matches 90 run function mythcraft:config/apply/teleport_here with storage mythcraft:nav teleportHere
