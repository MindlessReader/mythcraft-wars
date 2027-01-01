# Re-applies all display settings from current config values
# Run this after editing config to update bossbars, sidebar, and team colors

# Re-apply team colors
function mythcraft:setup/configteam with storage mythcraft:config teams.Team1
function mythcraft:setup/configteam with storage mythcraft:config teams.Team2
team modify Unaligned color yellow

# Re-apply bossbar
data modify storage mythcraft:temp team1Name set from storage mythcraft:config teams.Team1.name
data modify storage mythcraft:temp team1Color set from storage mythcraft:config teams.Team1.color
data modify storage mythcraft:temp team2Name set from storage mythcraft:config teams.Team2.name
data modify storage mythcraft:temp team2Color set from storage mythcraft:config teams.Team2.color
function mythcraft:setup/bossbar with storage mythcraft:temp

# Reset and re-add sidebar entries (removes old names, adds current ones)
function mythcraft:setup/sidebar_rebuild

# Re-open config menu
function mythcraft:config/open

# report config values that would break the game silently
function mythcraft:config/validate/run
