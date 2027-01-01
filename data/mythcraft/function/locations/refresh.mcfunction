# Apply game.cityCount: sets score <slot> cityActive for every slot (run on load and after slot changes)
execute unless data storage mythcraft:config game.cityCount run data modify storage mythcraft:config game.cityCount set value 7
execute store result score #cityCount cityActive run data get storage mythcraft:config game.cityCount
function mythcraft:locations/apply_count
