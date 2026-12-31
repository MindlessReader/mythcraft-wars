# Check the config for values that would break the game without any error message, and report them
# to admins in chat and to the server log (say). Run by Apply & Refresh and after every config save.
scoreboard players set #cfgProblems mathCounter 0
function mythcraft:config/validate/check_name {path:"cities.City1",label:"City1"}
function mythcraft:config/validate/check_name {path:"cities.City2",label:"City2"}
function mythcraft:config/validate/check_name {path:"cities.City3",label:"City3"}
function mythcraft:config/validate/check_name {path:"cities.City4",label:"City4"}
function mythcraft:config/validate/check_name {path:"cities.City5",label:"City5"}
function mythcraft:config/validate/check_name {path:"cities.City6",label:"City6"}
function mythcraft:config/validate/check_name {path:"cities.City7",label:"City7"}
function mythcraft:config/validate/check_name {path:"skillLocations.Attack",label:"Attack"}
function mythcraft:config/validate/check_name {path:"skillLocations.Defense",label:"Defense"}
function mythcraft:config/validate/check_name {path:"skillLocations.Magic",label:"Magic"}
function mythcraft:config/validate/check_name {path:"skillLocations.Special",label:"Special"}
function mythcraft:config/validate/check_name {path:"teams.Team1",label:"Team1"}
function mythcraft:config/validate/check_name {path:"teams.Team2",label:"Team2"}
function mythcraft:config/validate/check_location {path:"cities.City1",label:"City1"}
function mythcraft:config/validate/check_location {path:"cities.City2",label:"City2"}
function mythcraft:config/validate/check_location {path:"cities.City3",label:"City3"}
function mythcraft:config/validate/check_location {path:"cities.City4",label:"City4"}
function mythcraft:config/validate/check_location {path:"cities.City5",label:"City5"}
function mythcraft:config/validate/check_location {path:"cities.City6",label:"City6"}
function mythcraft:config/validate/check_location {path:"cities.City7",label:"City7"}
function mythcraft:config/validate/check_location {path:"skillLocations.Attack",label:"Attack"}
function mythcraft:config/validate/check_location {path:"skillLocations.Defense",label:"Defense"}
function mythcraft:config/validate/check_location {path:"skillLocations.Magic",label:"Magic"}
function mythcraft:config/validate/check_location {path:"skillLocations.Special",label:"Special"}
execute if score #cfgProblems mathCounter matches 0 run tellraw @a[tag=admin] {text:"[Mythcraft Wars] Config check: no problems found.",color:"green"}
execute if score #cfgProblems mathCounter matches 1.. run say [Mythcraft Wars] Config check found problems (see messages above)
