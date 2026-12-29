# Half Size (clear Double first)
execute as @a[scores={z_elhc_i_playersize=2},tag=z_elhc_doubleSize] run effect clear @s jump_boost
execute as @a[scores={z_elhc_i_playersize=2}] run tag @s remove z_elhc_doubleSize
execute as @a[scores={z_elhc_i_playersize=2}] run attribute @s minecraft:scale base set 0.5
execute as @a[scores={z_elhc_i_playersize=2}] run tag @s add z_elhc_halfSize
execute as @a[scores={z_elhc_i_playersize=2}] run tellraw @s [{"text":"<ELHC> ","color":"aqua"},{"text":"Aww, you're so little!!","color":"white"}]
# Double Size (clear Half first)
execute as @a[scores={z_elhc_i_playersize=4}] run tag @s remove z_elhc_halfSize
execute as @a[scores={z_elhc_i_playersize=4}] run attribute @s minecraft:scale base set 2.0
execute as @a[scores={z_elhc_i_playersize=4}] run effect give @s jump_boost infinite 2 true
execute as @a[scores={z_elhc_i_playersize=4}] run tag @s add z_elhc_doubleSize
execute as @a[scores={z_elhc_i_playersize=4}] run tellraw @s [{"text":"<ELHC> ","color":"aqua"},{"text":"Fee Fi Fo Fum...You're a giant!","color":"white"}]

# Set Player Size Timer to 10 Minutes (12,000 ticks) - 900 ticks/45s is a good debug mode time
execute as @a[scores={z_elhc_i_playersize=2..4}] run scoreboard players set @s z_elhc_timer_playerSize 12000

# Emergency Reset
scoreboard players reset @a[scores={z_elhc_i_playersize=5}] z_elhc_timer_playerSize
execute as @a[scores={z_elhc_i_playersize=5}] run attribute @s minecraft:scale base set 1.0
execute as @a[scores={z_elhc_i_playersize=5}] run tellraw @s [{"text":"<ELHC> ","color":"aqua"},{"text":"Aaaand, back to normal!","color":"white"}]
execute as @a[scores={z_elhc_i_playersize=5},tag=z_elhc_doubleSize] run effect clear @s jump_boost
execute as @a[scores={z_elhc_i_playersize=5}] run tag @s remove z_elhc_halfSize
execute as @a[scores={z_elhc_i_playersize=5}] run tag @s remove z_elhc_doubleSize


scoreboard players reset @a[scores={z_elhc_i_playersize=1..}] z_elhc_i_playersize