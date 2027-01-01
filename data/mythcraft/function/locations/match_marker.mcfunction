# Run as a spawn marker: find the library location whose tag it carries.
# Sets #matchSlot mathCounter to that location's slot number (0 = location not in a slot, -1 = no location)
# and mythcraft:temp matchedLoc to the location id.
scoreboard players set #matchSlot mathCounter -1
data remove storage mythcraft:temp matchedLoc
data modify storage mythcraft:temp mIter set from storage mythcraft:config locations
function mythcraft:locations/match_step
