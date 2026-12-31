# Pick a random reward from the quest pool in mythcraft:temp questPool
# Sets mythcraft:quest rewardId to the selected reward string ID
# Uses random/pick (uniform over the whole pool)

function mythcraft:random/pick {list:"questPool",dest:"mythcraft:quest rewardId"}

# Lookup display name
function mythcraft:rewards/get_reward_text with storage mythcraft:quest
