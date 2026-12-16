execute as @a[scores={z_elhc_i_give_food=2}] run give @s golden_carrot 64
execute as @a[scores={z_elhc_i_give_food=3}] run give @s cooked_chicken 64
execute as @a[scores={z_elhc_i_give_food=4}] run give @s cooked_porkchop 64
execute as @a[scores={z_elhc_i_give_food=5}] run give @s cooked_beef 64

scoreboard players reset @a[scores={z_elhc_i_give_food=1..}] z_elhc_i_give_food