# Pick a random regular troop type from the pool in mythcraft:temp regularPool
# Called at marker position; cityName/teamName/cityDisplayName must be in mythcraft:temp
function mythcraft:random/pick {list:"regularPool",dest:"mythcraft:temp troopType"}
function mythcraft:respawn/spawn_type with storage mythcraft:temp
