# Pick a random boss troop type from the pool in mythcraft:temp bossPool
# Called at marker position; cityName/teamName/cityDisplayName must be in mythcraft:temp
function mythcraft:random/pick {list:"bossPool",dest:"mythcraft:temp troopType"}
function mythcraft:respawn/spawn_type with storage mythcraft:temp
