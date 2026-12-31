# Reads current skill location name and opens the editor
# Macro params: $(skill) e.g. "Attack"
$function mythcraft:config/skill_num {skill:$(skill)}
$data modify storage mythcraft:temp currentName set from storage mythcraft:config skillLocations.$(skill).name
$data modify storage mythcraft:temp currentTroopCap set from storage mythcraft:config skillLocations.$(skill).troopCap
$data modify storage mythcraft:temp currentBossCap set from storage mythcraft:config skillLocations.$(skill).bossCap
$data modify storage mythcraft:temp skill set value "$(skill)"
function mythcraft:config/show/skill with storage mythcraft:temp