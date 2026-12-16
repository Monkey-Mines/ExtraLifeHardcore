# Reset Half Size
execute as @a[tag=z_elhc_halfSize,scores={z_elhc_timer_playerSize=0}] run attribute @s minecraft:scale base set 1.0
execute as @a[tag=z_elhc_halfSize,scores={z_elhc_timer_playerSize=0}] run tellraw @s {"color":"aqua","italic":true,"text":"Aaaand, back to normal!"}
execute as @a[tag=z_elhc_halfSize,scores={z_elhc_timer_playerSize=0}] run tag @s remove z_elhc_halfSize

# Reset Double Size
execute as @a[tag=z_elhc_doubleSize,scores={z_elhc_timer_playerSize=0}] run attribute @s minecraft:scale base set 1.0
execute as @a[tag=z_elhc_doubleSize,scores={z_elhc_timer_playerSize=0}] run effect clear @s jump_boost
execute as @a[tag=z_elhc_doubleSize,scores={z_elhc_timer_playerSize=0}] run tellraw @s {"color":"aqua","italic":true,"text":"Aaaand, back to normal!"}
execute as @a[tag=z_elhc_doubleSize,scores={z_elhc_timer_playerSize=0}] run tag @s remove z_elhc_doubleSize

execute as @a[tag=z_elhc_halfSize,scores={z_elhc_timer_playerSize=0}] run scoreboard players reset @s z_elhc_timer_playerSize
execute as @a[tag=z_elhc_doubleSize,scores={z_elhc_timer_playerSize=0}] run scoreboard players reset @s z_elhc_timer_playerSize