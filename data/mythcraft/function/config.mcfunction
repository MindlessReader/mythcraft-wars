# World-level configuration for Mythcraft Wars
# Edit this file to customize city names, VP values, and other settings for your world

# City display names (shown to players in announcements, troop names, etc.)
data modify storage mythcraft:config cities.City1.name set value "Celak"
data modify storage mythcraft:config cities.City2.name set value "Kings-Port"
data modify storage mythcraft:config cities.City3.name set value "Athens"
data modify storage mythcraft:config cities.City4.name set value "Delphi"
data modify storage mythcraft:config cities.City5.name set value "Loserville"
data modify storage mythcraft:config cities.City6.name set value "Amnis"
data modify storage mythcraft:config cities.City7.name set value "Fronteria"

# Victory point values per city (awarded to the owning team at endgame)
data modify storage mythcraft:config cities.City1.vpValue set value 2
data modify storage mythcraft:config cities.City2.vpValue set value 2
data modify storage mythcraft:config cities.City3.vpValue set value 1
data modify storage mythcraft:config cities.City4.vpValue set value 1
data modify storage mythcraft:config cities.City5.vpValue set value 1
data modify storage mythcraft:config cities.City6.vpValue set value 1
data modify storage mythcraft:config cities.City7.vpValue set value 1

# Skill location display names (shown to players in announcements, troop names, etc.)
data modify storage mythcraft:config skillLocations.Attack.name set value "Colosseum"
data modify storage mythcraft:config skillLocations.Defense.name set value "Fort-Reference"
data modify storage mythcraft:config skillLocations.Magic.name set value "Thoth-University"
data modify storage mythcraft:config skillLocations.Special.name set value "Athena-Library"

# Teleport coordinates (admin should set these to actual world locations)
data modify storage mythcraft:config cities.City1.teleport set value {x:0,y:64,z:0,yaw:0,pitch:0}
data modify storage mythcraft:config cities.City2.teleport set value {x:0,y:64,z:0,yaw:0,pitch:0}
data modify storage mythcraft:config cities.City3.teleport set value {x:0,y:64,z:0,yaw:0,pitch:0}
data modify storage mythcraft:config cities.City4.teleport set value {x:0,y:64,z:0,yaw:0,pitch:0}
data modify storage mythcraft:config cities.City5.teleport set value {x:0,y:64,z:0,yaw:0,pitch:0}
data modify storage mythcraft:config cities.City6.teleport set value {x:0,y:64,z:0,yaw:0,pitch:0}
data modify storage mythcraft:config cities.City7.teleport set value {x:0,y:64,z:0,yaw:0,pitch:0}
data modify storage mythcraft:config skillLocations.Attack.teleport set value {x:0,y:64,z:0,yaw:0,pitch:0}
data modify storage mythcraft:config skillLocations.Defense.teleport set value {x:0,y:64,z:0,yaw:0,pitch:0}
data modify storage mythcraft:config skillLocations.Magic.teleport set value {x:0,y:64,z:0,yaw:0,pitch:0}
data modify storage mythcraft:config skillLocations.Special.teleport set value {x:0,y:64,z:0,yaw:0,pitch:0}

# Number of active cities
data modify storage mythcraft:config cityCount set value 7

# Tiebreak city (if VP tied at endgame, owner of this city gets +1 VP)
data modify storage mythcraft:config tiebreakCity set value "City3"

# Troop configuration per city (troopCap = regular marker count, bossCap = boss marker count)
data modify storage mythcraft:config cities.City1.troopCap set value 3
data modify storage mythcraft:config cities.City1.bossCap set value 1
data modify storage mythcraft:config cities.City1.regularPool set value ["pillager","vindicator","zombie","skeleton","witch"]
data modify storage mythcraft:config cities.City1.bossPool set value ["bosszombie","bossskeleton","bosswitch","blaze","breeze","illusioner"]
data modify storage mythcraft:config cities.City2.troopCap set value 3
data modify storage mythcraft:config cities.City2.bossCap set value 1
data modify storage mythcraft:config cities.City2.regularPool set value ["pillager","vindicator","zombie","skeleton","witch"]
data modify storage mythcraft:config cities.City2.bossPool set value ["bosszombie","bossskeleton","bosswitch","blaze","breeze","illusioner"]
data modify storage mythcraft:config cities.City3.troopCap set value 0
data modify storage mythcraft:config cities.City3.bossCap set value 1
data modify storage mythcraft:config cities.City3.regularPool set value []
data modify storage mythcraft:config cities.City3.bossPool set value ["bosszombie","bossskeleton","bosswitch","blaze","breeze","illusioner"]
data modify storage mythcraft:config cities.City4.troopCap set value 0
data modify storage mythcraft:config cities.City4.bossCap set value 1
data modify storage mythcraft:config cities.City4.regularPool set value []
data modify storage mythcraft:config cities.City4.bossPool set value ["bosszombie","bossskeleton","bosswitch","blaze","breeze","illusioner"]
data modify storage mythcraft:config cities.City5.troopCap set value 0
data modify storage mythcraft:config cities.City5.bossCap set value 1
data modify storage mythcraft:config cities.City5.regularPool set value []
data modify storage mythcraft:config cities.City5.bossPool set value ["bosszombie","bossskeleton","bosswitch","blaze","breeze","illusioner"]
data modify storage mythcraft:config cities.City6.troopCap set value 0
data modify storage mythcraft:config cities.City6.bossCap set value 1
data modify storage mythcraft:config cities.City6.regularPool set value []
data modify storage mythcraft:config cities.City6.bossPool set value ["bosszombie","bossskeleton","bosswitch","blaze","breeze","illusioner"]
data modify storage mythcraft:config cities.City7.troopCap set value 1
data modify storage mythcraft:config cities.City7.bossCap set value 0
data modify storage mythcraft:config cities.City7.regularPool set value ["pillager","vindicator","zombie","skeleton","witch"]
data modify storage mythcraft:config cities.City7.bossPool set value []

# Skill location troop configuration
data modify storage mythcraft:config skillLocations.Attack.troopCap set value 5
data modify storage mythcraft:config skillLocations.Attack.bossCap set value 0
data modify storage mythcraft:config skillLocations.Attack.regularPool set value ["pillager","vindicator","zombie","skeleton","witch"]
data modify storage mythcraft:config skillLocations.Attack.bossPool set value []
data modify storage mythcraft:config skillLocations.Defense.troopCap set value 5
data modify storage mythcraft:config skillLocations.Defense.bossCap set value 0
data modify storage mythcraft:config skillLocations.Defense.regularPool set value ["pillager","vindicator","zombie","skeleton","witch"]
data modify storage mythcraft:config skillLocations.Defense.bossPool set value []
data modify storage mythcraft:config skillLocations.Magic.troopCap set value 5
data modify storage mythcraft:config skillLocations.Magic.bossCap set value 0
data modify storage mythcraft:config skillLocations.Magic.regularPool set value ["pillager","vindicator","zombie","skeleton","witch"]
data modify storage mythcraft:config skillLocations.Magic.bossPool set value []
data modify storage mythcraft:config skillLocations.Special.troopCap set value 5
data modify storage mythcraft:config skillLocations.Special.bossCap set value 0
data modify storage mythcraft:config skillLocations.Special.regularPool set value ["pillager","vindicator","zombie","skeleton","witch"]
data modify storage mythcraft:config skillLocations.Special.bossPool set value []

# Quest reward pool (items + buffs that can appear as quest rewards)
data modify storage mythcraft:config rewards.questPool set value ["golden_apple","ender_pearls","wind_charges","strength_powder","harming_potions","trident","buff_resistance","buff_speed","buff_health_boost","buff_strength"]

# Raid boss reward pool (ALL enabled rewards granted to killing team)
data modify storage mythcraft:config rewards.raidBossPool set value ["victory_point","golden_apple","ender_pearls","buff_speed"]

# City reward pools (rewards granted by owning each city)
data modify storage mythcraft:config cities.City1.rewardPool set value ["invis_kelp","wind_arrows"]
data modify storage mythcraft:config cities.City2.rewardPool set value []
data modify storage mythcraft:config cities.City3.rewardPool set value []
data modify storage mythcraft:config cities.City4.rewardPool set value ["levitation_arrows"]
data modify storage mythcraft:config cities.City5.rewardPool set value ["poison_potions"]
data modify storage mythcraft:config cities.City6.rewardPool set value ["nourishing_bread"]
data modify storage mythcraft:config cities.City7.rewardPool set value ["regen_tear"]

# Raid boss pools per city (which boss types can spawn; empty = disabled)
data modify storage mythcraft:config cities.City1.raidBossPool set value ["giant_slime","warden","the_twins"]
data modify storage mythcraft:config cities.City2.raidBossPool set value ["giant_slime","warden","the_twins"]
data modify storage mythcraft:config cities.City3.raidBossPool set value []
data modify storage mythcraft:config cities.City4.raidBossPool set value []
data modify storage mythcraft:config cities.City5.raidBossPool set value []
data modify storage mythcraft:config cities.City6.raidBossPool set value ["giant_slime","warden","the_twins"]
data modify storage mythcraft:config cities.City7.raidBossPool set value []

# Raid boss pools per skill location (which boss types can spawn; empty = disabled)
data modify storage mythcraft:config skillLocations.Attack.raidBossPool set value []
data modify storage mythcraft:config skillLocations.Defense.raidBossPool set value []
data modify storage mythcraft:config skillLocations.Magic.raidBossPool set value []
data modify storage mythcraft:config skillLocations.Special.raidBossPool set value []

# Game timing defaults (durations in seconds)
data modify storage mythcraft:config game.questCount set value 10
data modify storage mythcraft:config game.questDuration set value 300
data modify storage mythcraft:config game.betweenQuestDelay set value 10
data modify storage mythcraft:config game.preGameDuration set value 300
data modify storage mythcraft:config game.endgameDuration set value 300
data modify storage mythcraft:config game.vpQuestCount set value 6

# Troop regen timing (durations in seconds)
data modify storage mythcraft:config game.regenCheckInterval set value 60
data modify storage mythcraft:config game.regenInterval set value 20
data modify storage mythcraft:config game.skillRegenInterval set value 20

# Grace period duration after conquest (seconds)
data modify storage mythcraft:config game.gracePeriodDuration set value 60

# XP thresholds for character leveling (per-player, levels 2-5)
data modify storage mythcraft:config xp.character.level2 set value 15
data modify storage mythcraft:config xp.character.level3 set value 30
data modify storage mythcraft:config xp.character.level4 set value 50
data modify storage mythcraft:config xp.character.level5 set value 80

# XP thresholds for skill leveling (per-team, levels 1-5)
data modify storage mythcraft:config xp.skill.level1 set value 40
data modify storage mythcraft:config xp.skill.level2 set value 100
data modify storage mythcraft:config xp.skill.level3 set value 180
data modify storage mythcraft:config xp.skill.level4 set value 310
data modify storage mythcraft:config xp.skill.level5 set value 500

# XP scaling at game start: thresholds x (game length / refMinutes), skill thresholds also x (players per team / refTeamSize); 0 = off
data modify storage mythcraft:config xp.scaling set value {refMinutes:56,refTeamSize:3}

# Unaligned (initial state for unclaimed cities)
data modify storage mythcraft:config teams.Unaligned.name set value "Unaligned"
data modify storage mythcraft:config teams.Unaligned.color set value "#FFD700"

# Team 1 configuration
data modify storage mythcraft:config teams.Team1.id set value "Team1"
data modify storage mythcraft:config teams.Team1.name set value "Druids"
data modify storage mythcraft:config teams.Team1.color set value "green"
data modify storage mythcraft:config teams.Team1.trimMaterial set value "emerald"
data modify storage mythcraft:config teams.Team1.trimPatternHead set value "silence"
data modify storage mythcraft:config teams.Team1.trimPattern set value "wild"

# Team 2 configuration
data modify storage mythcraft:config teams.Team2.id set value "Team2"
data modify storage mythcraft:config teams.Team2.name set value "Royals"
data modify storage mythcraft:config teams.Team2.color set value "blue"
data modify storage mythcraft:config teams.Team2.trimMaterial set value "lapis"
data modify storage mythcraft:config teams.Team2.trimPatternHead set value "silence"
data modify storage mythcraft:config teams.Team2.trimPattern set value "sentry"
