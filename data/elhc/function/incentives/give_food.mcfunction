# Menu
execute as @a[scores={elhc_book_i_give_food=1}] run tellraw @s {"color":"aqua","italic":true,"text":"What'll ya have?"}
execute as @a[scores={elhc_book_i_give_food=1},name=!WildWest_Dan] run tellraw @s [{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_give_food set 2"},"color":"yellow","italic":false,"text":"[Golden Carrots] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_give_food set 3"},"color":"yellow","italic":false,"text":"[Chicken] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_give_food set 4"},"color":"yellow","italic":false,"text":"[Porkchops] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_give_food set 5"},"color":"yellow","text":"[Steak]"}]
execute as @a[scores={elhc_book_i_give_food=1},name=WildWest_Dan] run tellraw @s [{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_give_food set 2"},"color":"yellow","italic":false,"text":"[Golden Carrots] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_give_food set 3"},"color":"yellow","italic":false,"text":"[Chicken] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_give_food set 4"},"color":"yellow","italic":false,"text":"[Bacon] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_give_food set 5"},"color":"yellow","text":"[Steak]"}]

execute as @a[scores={elhc_book_i_give_food=2}] run give @s golden_carrot 64
execute as @a[scores={elhc_book_i_give_food=3}] run give @s cooked_chicken 64
execute as @a[scores={elhc_book_i_give_food=4}] run give @s cooked_porkchop 64
execute as @a[scores={elhc_book_i_give_food=5}] run give @s cooked_beef 64

scoreboard players reset @a[scores={elhc_book_i_give_food=1..}] elhc_book_i_give_food