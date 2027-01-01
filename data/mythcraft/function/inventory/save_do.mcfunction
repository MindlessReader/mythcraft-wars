# Params: $(UUID) — replace any older entry of this player, then store mythcraft:temp invEntry
$data remove storage mythcraft:inventories saved[{UUID:$(UUID)}]
data modify storage mythcraft:inventories saved append from storage mythcraft:temp invEntry
