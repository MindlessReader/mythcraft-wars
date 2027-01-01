# Run as a spawn marker: cache which slot its location is in (markerSlot), valid until #markerVer changes
function mythcraft:locations/match_marker
scoreboard players operation @s markerSlot = #matchSlot mathCounter
scoreboard players operation @s markerVer = #markerVer markerVer
