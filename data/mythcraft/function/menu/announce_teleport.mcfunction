# Send teleport announcement to all players
# Macro: $(locationName), $(locationColor)
$tellraw @a[tag=mwAudience] [{selector:"@s"},{text:" has just teleported to ",color:"gray"},{text:"$(locationName)",color:"$(locationColor)"}]
