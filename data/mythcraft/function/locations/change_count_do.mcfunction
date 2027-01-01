# #newCount is valid: grow (fill the new slot with the first unused location) or shrink (free the last slot)
execute store result score #oldCount mathCounter run data get storage mythcraft:config game.cityCount
execute if score #newCount mathCounter > #oldCount mathCounter run return run function mythcraft:locations/grow
function mythcraft:locations/shrink
