# Maths
scoreboard players operation #total_cents elhc_total += @s elhc_dono_add

# Split this specific donation into dollars & cents for the title
scoreboard players operation #dono_dollars elhc_const = @s elhc_dono_add
scoreboard players operation #dono_cents elhc_const = @s elhc_dono_add
scoreboard players set #100 elhc_const 100
scoreboard players operation #dono_dollars elhc_const /= #100 elhc_const
scoreboard players operation #dono_cents elhc_const %= #100 elhc_const

execute store result storage elhc:dono add_dollars int 1 run scoreboard players get #dono_dollars elhc_const
execute store result storage elhc:dono add_cents int 1 run scoreboard players get #dono_cents elhc_const

data modify storage elhc:dono add_pad set value ""
execute if score #dono_cents elhc_const matches 0..9 run data modify storage elhc:dono add_pad set value "0"

# Announce It via macro
function elhc:donos/announce_dono with storage elhc:dono

# Update Sidebar Total
function elhc:donos/update_display

# Reset 
scoreboard players reset @a elhc_dono_add
