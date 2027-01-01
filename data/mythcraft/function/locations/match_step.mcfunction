execute unless data storage mythcraft:temp mIter[0] run return 0
function mythcraft:locations/match_test with storage mythcraft:temp mIter[0]
data remove storage mythcraft:temp mIter[0]
execute if score #matchSlot mathCounter matches -1 run function mythcraft:locations/match_step
