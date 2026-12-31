# Tiebreak: owner of the configured tiebreak city gets +1 VP when scores are tied
# Sets the flag before incrementing VP so the announce function can detect it
# Params: $(tiebreakCity) — city ID from config tiebreakCity (e.g. "City3")
$execute if score Team1 victoryPoints = Team2 victoryPoints if score $(tiebreakCity) cityOwnership matches 1..2 run data modify storage mythcraft:temp tiebreakApplied set value 1
$execute if score Team1 victoryPoints = Team2 victoryPoints if score $(tiebreakCity) cityOwnership matches 1 run scoreboard players add Team1 victoryPoints 1
$execute if score Team1 victoryPoints = Team2 victoryPoints if score $(tiebreakCity) cityOwnership matches 2 run scoreboard players add Team2 victoryPoints 1
