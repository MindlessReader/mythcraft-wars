# Recursive: remove every library location tag from spawn markers within 20 blocks
execute unless data storage mythcraft:temp mIter[0] run return 0
function mythcraft:markers/untag_one with storage mythcraft:temp mIter[0]
data remove storage mythcraft:temp mIter[0]
function mythcraft:markers/untag_step
