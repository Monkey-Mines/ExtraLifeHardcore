# Copy total cents into temporary math scores
scoreboard players operation #dollars elhc_const = #total_cents elhc_total
scoreboard players operation #cents elhc_const = #total_cents elhc_total

# Divide by 100 for dollars, modulo 100 for cents
scoreboard players set #100 elhc_const 100
scoreboard players operation #dollars elhc_const /= #100 elhc_const
scoreboard players operation #cents elhc_const %= #100 elhc_const

# Store values into NBT storage for the macro
execute store result storage elhc:dono dollars int 1 run scoreboard players get #dollars elhc_const
execute store result storage elhc:dono cents int 1 run scoreboard players get #cents elhc_const

# Handle leading zero for single-digit cents (e.g. 5 -> "05")
data modify storage elhc:dono pad set value ""
execute if score #cents elhc_const matches 0..9 run data modify storage elhc:dono pad set value "0"

# Run the macro display function
function elhc:donos/render_display with storage elhc:dono