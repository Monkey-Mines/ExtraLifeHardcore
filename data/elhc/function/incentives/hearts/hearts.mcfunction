# 20 hearts is the most allowed
execute if score @s z_elhc_i_hearts matches 21.. run scoreboard players set @s z_elhc_i_hearts 20

# Each heart is 2 health, so double it
execute store result storage elhc:temp hearts.hp int 2 run scoreboard players get @s z_elhc_i_hearts
function elhc:incentives/hearts/hearts_apply with storage elhc:temp hearts

effect give @s instant_health 1 4 true
scoreboard players reset @s z_elhc_i_hearts