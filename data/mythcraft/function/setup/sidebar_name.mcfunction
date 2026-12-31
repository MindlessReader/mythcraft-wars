# Set a city's sidebar text to its configured name in its owner's color (Unaligned color if unowned)
# Parameters: $(cityId)
$data modify storage mythcraft:temp sidebarCityId set value "$(cityId)"
$data modify storage mythcraft:temp sidebarName set from storage mythcraft:config cities.$(cityId).name
data modify storage mythcraft:temp sidebarColor set from storage mythcraft:config teams.Unaligned.color
$execute if score $(cityId) cityOwnership matches 1 run data modify storage mythcraft:temp sidebarColor set from storage mythcraft:config teams.Team1.color
$execute if score $(cityId) cityOwnership matches 2 run data modify storage mythcraft:temp sidebarColor set from storage mythcraft:config teams.Team2.color
function mythcraft:setup/sidebar_name_apply with storage mythcraft:temp
