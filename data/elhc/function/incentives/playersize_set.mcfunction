# Menu
execute as @a[scores={elhc_book_i_playersize=1}] run execute as @a[scores={elhc_book_i_playersize=1}] run tellraw @s [{"color":"aqua","italic":true,"text":"Choose Your Size (lasts 10 minutes DEBUG MODE - 45s): "},{"bold":true,"italic":false,"click_event":{"action":"run_command","command":"trigger elhc_book_i_playersize set 2"},"color":"yellow","text":"[Half] "},{"bold":true,"italic":false,"click_event":{"action":"run_command","command":"trigger elhc_book_i_playersize set 4"},"color":"yellow","text":"[Double] "}]

# Half Size
execute as @a[scores={elhc_book_i_playersize=2}] run attribute @s minecraft:scale base set 0.5
execute as @a[scores={elhc_book_i_playersize=2}] run tag @s add elhc_halfSize
execute as @a[scores={elhc_book_i_playersize=2}] run tellraw @s {"color":"aqua","italic":true,"text":"Aww, you're so little!!"}
# Double Size
execute as @a[scores={elhc_book_i_playersize=4}] run attribute @s minecraft:scale base set 2.0
execute as @a[scores={elhc_book_i_playersize=4}] run effect give @s jump_boost infinite 2 true
execute as @a[scores={elhc_book_i_playersize=4}] run tag @s add elhc_doubleSize
execute as @a[scores={elhc_book_i_playersize=4}] run tellraw @s {"color":"aqua","italic":true,"text":"Fee Fi Fo Fum...You're a giant!"}
# Set Player Size Timer to 10 Minutes (12,000 ticks) - 900 ticks/45s is a good debug mode time
execute as @a[scores={elhc_book_i_playersize=2..}] run scoreboard players set @s elhc_timer_playerSize 12000

# Emergency Reset
execute as @a[scores={elhc_book_i_playersize=5}] run attribute @s minecraft:scale base set 1.0
execute as @a[scores={elhc_book_i_playersize=5}] run tellraw @s {"color":"aqua","italic":true,"text":"Aaaand, back to normal!"}
execute as @a[scores={elhc_book_i_playersize=5},tag=elhc_doubleSize] run effect clear @s jump_boost
execute as @a[scores={elhc_book_i_playersize=5}] run tag @s remove elhc_halfSize
execute as @a[scores={elhc_book_i_playersize=5}] run tag @s remove elhc_doubleSize


scoreboard players reset @a[scores={elhc_book_i_playersize=1..}] elhc_book_i_playersize