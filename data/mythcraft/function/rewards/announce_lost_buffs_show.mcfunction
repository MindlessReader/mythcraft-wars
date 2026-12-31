$tellraw @a[team=$(_lostTeam)] ["",{text:"Your team lost a city. ",color:"red",bold:true},{text:"Buffs lost: "},{text:"$(lostBuffs)",color:"light_purple"}]
