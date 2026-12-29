# Reset Half Size
execute as @a[tag=z_elhc_halfSize,scores={z_elhc_timer_playerSize=0}] run attribute @s minecraft:scale base set 1.0
execute as @a[tag=z_elhc_halfSize,scores={z_elhc_timer_playerSize=0}] run tellraw @s [{"text":"<ELHC> ","color":"aqua"},{"text":"Aaaand, back to normal!","color":"white"}]
execute as @a[tag=z_elhc_halfSize,scores={z_elhc_timer_playerSize=0}] run tag @s remove z_elhc_halfSize

# Reset Double Size
execute as @a[tag=z_elhc_doubleSize,scores={z_elhc_timer_playerSize=0}] run attribute @s minecraft:scale base set 1.0
execute as @a[tag=z_elhc_doubleSize,scores={z_elhc_timer_playerSize=0}] run effect clear @s jump_boost
execute as @a[tag=z_elhc_doubleSize,scores={z_elhc_timer_playerSize=0}] run tellraw @s [{"text":"<ELHC> ","color":"aqua"},{"text":"Aaaand, back to normal!","color":"white"}]
execute as @a[tag=z_elhc_doubleSize,scores={z_elhc_timer_playerSize=0}] run tag @s remove z_elhc_doubleSize

# Clear finished timers (the size tags are already gone by now)
scoreboard players reset @a[scores={z_elhc_timer_playerSize=0}] z_elhc_timer_playerSize
