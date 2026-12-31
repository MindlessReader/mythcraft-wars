# Resolve the tiebreak city's display name for the endgame announcement
# Params: $(tiebreakCity) — city ID from config tiebreakCity
$data modify storage mythcraft:temp tiebreakCityName set from storage mythcraft:config cities.$(tiebreakCity).name
