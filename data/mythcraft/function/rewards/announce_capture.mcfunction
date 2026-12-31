# Tell the capturing team what the city they just took gives them
# Params: $(_capTeam), $(_capCity), $(cityRewardText)
$tellraw @a[team=$(_capTeam)] ["",{text:"$(_capCity) captured! ",color:"gold",bold:true},{text:"Your team gets: "},{text:"$(cityRewardText)",color:"light_purple"}]
