# Shared-server safety: the game only touches players who opted in by joining Team1/Team2 (mwTeam), plus
# admins for announcements (mwAudience); kits, the troop XP bar and orb removal only while a game runs
tag @a remove mwTeam
tag @a[team=Team1] add mwTeam
tag @a[team=Team2] add mwTeam
tag @a remove mwAudience
tag @a[tag=mwTeam] add mwAudience
tag @a[tag=admin] add mwAudience

# once no game runs, give saved inventories back (@e: living players only, so the dead get theirs on respawn)
execute unless score QuestTracker gameRunning matches 1 as @e[type=player,tag=mwInvSaved] at @s run function mythcraft:inventory/restore

# deaths outside a game (or off the teams) never rekit
execute unless score QuestTracker gameRunning matches 1 run scoreboard players reset @a[scores={needsRekit=1..}] needsRekit
scoreboard players reset @a[tag=!mwTeam,scores={needsRekit=1..}] needsRekit
execute as @e[type=player,tag=mwTeam,scores={needsRekit=1}] run function mythcraft:rekit

# victory points bar for everyone online, including players who joined since the last update
bossbar set mythcraft:victorypointsbar players @a[tag=mwAudience]

# city rewards for team members who missed a capture (offline, or not on the team yet)
execute if score QuestTracker gameRunning matches 1 as @a[team=Team1] unless score @s rewardSeq = #latest captureSeq run function mythcraft:rewards/catch_up
execute if score QuestTracker gameRunning matches 1 as @a[team=Team2] unless score @s rewardSeq = #latest captureSeq run function mythcraft:rewards/catch_up

# class selection trigger
scoreboard players enable @a selectClass
execute as @a[tag=mwTeam,scores={selectClass=1..3}] run function mythcraft:selectclass
execute as @a[tag=!mwTeam,scores={selectClass=1..3}] run function mythcraft:selectclass_denied

# unique id per player (fireball kill credit)
execute as @a unless score @s playerId matches 1.. run function mythcraft:spells/assign_player_id

# default class + enable trigger for new players
execute as @a unless score @s characterLevel matches 1.. run scoreboard players set @s characterXP 0
execute as @a unless score @s characterLevel matches 1.. run scoreboard players set @s characterLevel 1
execute as @a unless score @s playerClass matches 1..3 run scoreboard players set @s playerClass 1
execute as @a unless score @s selectClass matches 0.. run scoreboard players enable @s selectClass

#Spell Rekit/Cooldown/Function
scoreboard players remove @a[scores={magicSpellCooldown=1..}] magicSpellCooldown 1
scoreboard players remove @a[scores={totemCooldown=1..}] totemCooldown 1
execute as @a[scores={levelMagic=1..5,magicSpellCooldown=0}] run function mythcraft:leveling/refill_fireball
# LEGACY - Dragon's breath tracking (preserved; won't trigger without dragon_breath items)
# execute as @e[type=area_effect_cloud,tag=breath_spell] at @s run function mythcraft:spells/breathseek
# Fireball tracking
execute as @e[type=area_effect_cloud,tag=fireball_spell] at @s run function mythcraft:spells/fireballtrack
# Fireball burn tick (player-attributed DoT)
execute as @e[tag=_fireballBurn] at @s run function mythcraft:spells/fireburntick
#Markers
function mythcraft:admin/markers_view/tick
execute as @e[type=marker,tag=setmarker] at @s run function mythcraft:markers/setcity

# Player menu (sub-dialog navigation via triggers)
scoreboard players enable @a openMenu
execute as @a[scores={openMenu=1}] run function mythcraft:menu/open
execute as @a[scores={openMenu=2}] run function mythcraft:menu/classselect_open
execute as @a[scores={openMenu=3}] run function mythcraft:menu/questhistory_open
execute as @a[scores={openMenu=5}] run function mythcraft:menu/teamselect_open
scoreboard players enable @a joinTeam
execute as @a[scores={joinTeam=1..2}] run function mythcraft:menu/join_team

# Teleport
scoreboard players enable @a teleportLocation
execute as @a[scores={teleportLocation=1..}] run function mythcraft:menu/teleport

# Admin menu
execute as @a[tag=admin,scores={openMenu=4}] run function mythcraft:admin/open
execute as @a[tag=!admin,scores={openMenu=4}] run scoreboard players set @s openMenu 0
scoreboard players enable @a[tag=admin] adminAction
scoreboard players enable @a[tag=admin] adminNav
execute as @a[tag=admin,scores={adminNav=1..}] run function mythcraft:admin/nav
execute as @a[tag=admin,scores={adminAction=1}] run function mythcraft:config/open
execute as @a[tag=admin,scores={adminAction=1}] run scoreboard players set @s adminAction 0
execute as @a[tag=admin,scores={adminAction=2}] run function mythcraft:admin/conquer/open
execute as @a[tag=admin,scores={adminAction=3}] run function mythcraft:admin/marker/start
execute as @a[tag=admin,scores={adminAction=4}] run function mythcraft:admin/toggle_debug
execute as @a[tag=admin,scores={adminAction=5}] run function mythcraft:admin/toggle_godmode
execute as @a[tag=admin,scores={adminAction=6}] run function mythcraft:admin/start_game
execute as @a[tag=admin,scores={adminAction=7}] run function mythcraft:admin/respawn_all
execute as @a[tag=admin,scores={adminAction=8}] run function mythcraft:admin/give_markers
execute as @a[tag=admin,scores={adminAction=9}] run function mythcraft:admin/delete_markers
execute as @a[tag=admin,scores={adminAction=10}] run function mythcraft:admin/delete_markers_confirm
execute as @a[tag=admin,scores={adminAction=11}] run function mythcraft:admin/reset_game
execute as @a[tag=admin,scores={adminAction=12}] run function mythcraft:admin/reset_game_confirm
execute as @a[tag=admin,scores={adminAction=13}] run function mythcraft:admin/toggle_markers
execute as @a[tag=admin,scores={adminAction=20}] run function mythcraft:admin/marker/stop
execute as @a[tag=admin,scores={adminAction=21}] run function mythcraft:admin/marker/confirm

# Marker helper live update
execute if entity @a[tag=markerHelperActive] run function mythcraft:admin/marker/update

# assassin totem — actual death save (marker effect from death_protection)
execute as @a[scores={playerClass=2}] if predicate mythcraft:totem_death_save run function mythcraft:totem/on_death_save
# totem validation: strip death_protection from charged totems held by wrong player (offhand + mainhand)
execute as @a unless score @s playerClass matches 2 if items entity @s weapon.offhand totem_of_undying[custom_data~{mythcraft_totem:true},enchantment_glint_override=true] run item modify entity @s weapon.offhand mythcraft:totem_uncharged
execute as @a unless score @s playerClass matches 2 if items entity @s weapon.mainhand totem_of_undying[custom_data~{mythcraft_totem:true},enchantment_glint_override=true] run item modify entity @s weapon.mainhand mythcraft:totem_uncharged
execute as @a[scores={playerClass=2}] if items entity @s weapon.offhand totem_of_undying[custom_data~{mythcraft_totem:true},enchantment_glint_override=true] run function mythcraft:totem/validate
execute as @a[scores={playerClass=2}] if items entity @s weapon.mainhand totem_of_undying[custom_data~{mythcraft_totem:true},enchantment_glint_override=true] run function mythcraft:totem/validate_mainhand
# stealth timer (generic — used by totem, kelp, etc.)
execute as @a[scores={stealthTimer=1}] run function mythcraft:stealth/end
scoreboard players remove @a[scores={stealthTimer=1..}] stealthTimer 1

# bastion parry — shield cooldown group restore after perfect parry protection expires
execute as @a[scores={parryShieldProtect=1}] run item modify entity @s weapon.offhand mythcraft:shield_parry_restore
scoreboard players remove @a[scores={parryShieldProtect=1..}] parryShieldProtect 1
# bastion parry — shield tracking and cooldown
scoreboard players remove @a[scores={parryWindow=1..}] parryWindow 1
execute as @a[scores={playerClass=3,parryCooldown=1}] at @s run playsound minecraft:block.anvil.land master @s ~ ~ ~ 0.8 1.5
scoreboard players remove @a[scores={parryCooldown=1..}] parryCooldown 1
execute as @a[scores={_shieldTick=1}] run scoreboard players set @s _wasBlocking 1
execute as @a[scores={_shieldTick=0,_wasBlocking=1}] run scoreboard players set @s _wasBlocking 0
scoreboard players set @a[scores={_shieldTick=1}] _shieldTick 0

# bastion mortar shot — override detection
execute as @a[scores={playerClass=3,_crossbowLoaded=0,mortarCooldown=0,_mortarLoaded=0}] if items entity @s hotbar.1 crossbow[!charged_projectiles=[]] if predicate mythcraft:is_sneaking at @s run function mythcraft:mortar/override_load
execute as @a[scores={playerClass=3}] if items entity @s hotbar.1 crossbow[!charged_projectiles=[]] run scoreboard players set @s _crossbowLoaded 1
execute as @a[scores={playerClass=3}] unless items entity @s hotbar.1 crossbow[!charged_projectiles=[]] run scoreboard players set @s _crossbowLoaded 0
execute as @a[scores={playerClass=3,mortarCooldown=1}] at @s run playsound minecraft:entity.firework_rocket.launch master @s ~ ~ ~ 1.0 1.2
scoreboard players remove @a[scores={mortarCooldown=1..}] mortarCooldown 1
# mortar tracker teleportation and orphan detection
execute as @e[type=marker,tag=mortarTracker] at @s run function mythcraft:mortar/track_firework
# mortar field tick
execute as @e[type=marker,tag=mortarField] at @s run function mythcraft:mortar/field_tick

# troop indicator — show nearby city troop count on XP bar; kill XP orbs to prevent interference
execute if score QuestTracker gameRunning matches 1 as @a[tag=mwTeam] at @s run kill @e[type=experience_orb,distance=..12]
execute if score QuestTracker gameRunning matches 1 as @a[tag=mwTeam] at @s run function mythcraft:troop_indicator/update

# activate mobs near players (every 5 ticks is indistinguishable in play)
scoreboard players add #activateTick mathCounter 1
execute if score #activateTick mathCounter matches 5.. run function mythcraft:troops/activate

# team-tag vexes spawned by evoker troops (prevents friendly fire); only new vexes without a team,
# and they join the team of the evoker that summoned them
execute as @e[type=vex,team=] run function mythcraft:troops/vex_team

# clean up slime troop split children instantly (Size:0 children inherit tags but not DeathLootTable)
# (predicate instead of nbt={Size:0}; the predicate counts sizes from 1, so NBT Size 0 = size 1. nbt checks copy each slime's full data every tick)
execute as @e[type=slime,tag=cityTroop,predicate=mythcraft:slime_smallest] run data merge entity @s {DeathLootTable:"minecraft:empty"}
kill @e[type=slime,tag=cityTroop,predicate=mythcraft:slime_smallest]
# the Slime King raid boss splits when it dies (on 26.3 at the moment of death): remove the pieces the next tick, out of sight
execute as @e[type=slime,tag=raidBoss,predicate=mythcraft:slime_smallest] at @s run function mythcraft:raidboss/remove_split

# god mode: one-hit strength + bypass troop grace period (separate from debugMode to avoid log spam).
# Automated test runs set #godModeOff mathCounter to 1 so a god mode player joining can't change the results
execute unless score #godModeOff mathCounter matches 1 as @a[tag=godMode] run effect give @s minecraft:strength infinite 100 true
execute unless score #godModeOff mathCounter matches 1 if entity @a[tag=godMode] as @e[tag=_gracePeriod] run data merge entity @s {Invulnerable:0b}
execute unless score #godModeOff mathCounter matches 1 if entity @a[tag=godMode] run tag @e[tag=_gracePeriod] remove _gracePeriod