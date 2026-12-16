# Subtract 1 tick from this player's timer
scoreboard players remove @s z_elhc_reviveTimer 1

# Convert ticks to total seconds (#temp = z_elhc_reviveTimer / 20)
scoreboard players operation #temp z_elhc_const = @s z_elhc_reviveTimer
scoreboard players operation #temp z_elhc_const /= #20 z_elhc_const

# Calculate minutes (#min = #temp / 60)
scoreboard players operation #min z_elhc_const = #temp z_elhc_const
scoreboard players operation #min z_elhc_const /= #60 z_elhc_const

# Calculate remaining seconds (#sec = #temp % 60)
scoreboard players operation #sec z_elhc_const = #temp z_elhc_const
scoreboard players operation #sec z_elhc_const %= #60 z_elhc_const

# Split seconds into tens and ones digits for 2-digit formatting (m:ss)
scoreboard players operation #sec_tens z_elhc_const = #sec z_elhc_const
scoreboard players operation #sec_tens z_elhc_const /= #10 z_elhc_const
scoreboard players operation #sec_ones z_elhc_const = #sec z_elhc_const
scoreboard players operation #sec_ones z_elhc_const %= #10 z_elhc_const

# Display m:ss on the player's action bar
title @s actionbar ["",{"text":"Revive in: ","color":"aqua","bold":true},{"score":{"name":"#min","objective":"z_elhc_const"},"color":"yellow"},{"text":":","color":"yellow"},{"score":{"name":"#sec_tens","objective":"z_elhc_const"},"color":"yellow"},{"score":{"name":"#sec_ones","objective":"z_elhc_const"},"color":"yellow"}]
