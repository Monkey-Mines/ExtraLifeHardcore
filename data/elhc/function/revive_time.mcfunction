# Subtract 1 tick from this player's timer
scoreboard players remove @s elhc_reviveTimer 1

# Convert ticks to total seconds (#temp = elhc_reviveTimer / 20)
scoreboard players operation #temp elhc_const = @s elhc_reviveTimer
scoreboard players operation #temp elhc_const /= #20 elhc_const

# Calculate minutes (#min = #temp / 60)
scoreboard players operation #min elhc_const = #temp elhc_const
scoreboard players operation #min elhc_const /= #60 elhc_const

# Calculate remaining seconds (#sec = #temp % 60)
scoreboard players operation #sec elhc_const = #temp elhc_const
scoreboard players operation #sec elhc_const %= #60 elhc_const

# Split seconds into tens and ones digits for 2-digit formatting (m:ss)
scoreboard players operation #sec_tens elhc_const = #sec elhc_const
scoreboard players operation #sec_tens elhc_const /= #10 elhc_const
scoreboard players operation #sec_ones elhc_const = #sec elhc_const
scoreboard players operation #sec_ones elhc_const %= #10 elhc_const

# Display m:ss on the player's action bar
#title @s actionbar ["",{"text":"Revive in: ","color":"aqua","bold":true},{"score":{"name":"#min","objective":"elhc_const"},"color":"yellow"},{"text":":","color":"yellow"},{"score":{"name":"#sec_tens","objective":"elhc_const"},"color":"yellow"}]
title @s actionbar ["",{"text":"Revive in: ","color":"aqua","bold":true},{"score":{"name":"#min","objective":"elhc_const"},"color":"yellow"},{"text":":","color":"yellow"},{"score":{"name":"#sec_tens","objective":"elhc_const"},"color":"yellow"},{"score":{"name":"#sec_ones","objective":"elhc_const"},"color":"yellow"}]
