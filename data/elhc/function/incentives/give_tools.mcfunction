# Menu
execute as @a[scores={elhc_book_i_give_tools=1}] run tellraw @s [{"color":"aqua","italic":true,"text":"Select Tool Set: "},{"bold":true,"italic":false,"click_event":{"action":"run_command","command":"trigger elhc_book_i_give_tools set 2"},"color":"yellow","text":"[Iron] "},{"bold":true,"italic":false,"click_event":{"action":"run_command","command":"trigger elhc_book_i_give_tools set 3"},"color":"yellow","text":"[Diamond] "},{"bold":true,"italic":false,"click_event":{"action":"run_command","command":"trigger elhc_book_i_give_tools set 4"},"color":"yellow","text":"[Fortune Netherite] "},{"bold":true,"italic":false,"click_event":{"action":"run_command","command":"trigger elhc_book_i_give_tools set 5"},"color":"yellow","text":"[Silk Touch Netherite] "},{"bold":true,"italic":false,"click_event":{"action":"run_command","command":"trigger elhc_book_i_give_tools set 6"},"color":"yellow","text":"[Bow & Arrows]"}]

# Iron
execute as @a[scores={elhc_book_i_give_tools=2}] run give @s iron_pickaxe
execute as @a[scores={elhc_book_i_give_tools=2}] run give @s iron_shovel
execute as @a[scores={elhc_book_i_give_tools=2}] run give @s iron_axe
execute as @a[scores={elhc_book_i_give_tools=2}] run give @s iron_sword
execute as @a[scores={elhc_book_i_give_tools=2}] run give @s iron_hoe
# Diamond
execute as @a[scores={elhc_book_i_give_tools=3}] run give @s diamond_pickaxe
execute as @a[scores={elhc_book_i_give_tools=3}] run give @s diamond_shovel
execute as @a[scores={elhc_book_i_give_tools=3}] run give @s diamond_axe
execute as @a[scores={elhc_book_i_give_tools=3}] run give @s diamond_sword
execute as @a[scores={elhc_book_i_give_tools=3}] run give @s diamond_hoe
# Fortune Netherite
execute as @a[scores={elhc_book_i_give_tools=4}] run give @s netherite_pickaxe[enchantments={"efficiency":5,"fortune":3,"mending":1,"unbreaking":3}] 1
execute as @a[scores={elhc_book_i_give_tools=4}] run give @s netherite_shovel[enchantments={"efficiency":5,"fortune":3,"mending":1,"unbreaking":3}] 1
execute as @a[scores={elhc_book_i_give_tools=4}] run give @s netherite_axe[enchantments={"efficiency":5,"fortune":3,"mending":1,"unbreaking":3}] 1
execute as @a[scores={elhc_book_i_give_tools=4}] run give @s netherite_hoe[enchantments={"efficiency":5,"fortune":3,"mending":1,"unbreaking":3}] 1
# Silk Netherite
execute as @a[scores={elhc_book_i_give_tools=5}] run give @s netherite_pickaxe[enchantments={"efficiency":5,"silk_touch":1,"mending":1,"unbreaking":3}] 1
execute as @a[scores={elhc_book_i_give_tools=5}] run give @s netherite_shovel[enchantments={"efficiency":5,"silk_touch":1,"mending":1,"unbreaking":3}] 1
execute as @a[scores={elhc_book_i_give_tools=5}] run give @s netherite_axe[enchantments={"efficiency":5,"silk_touch":1,"mending":1,"unbreaking":3}] 1
execute as @a[scores={elhc_book_i_give_tools=5}] run give @s netherite_hoe[enchantments={"efficiency":5,"silk_touch":1,"mending":1,"unbreaking":3}] 1
# Sword for either Netherite
execute as @a[scores={elhc_book_i_give_tools=4..5}] run give @s netherite_sword[enchantments={"looting":3,"sharpness":5,"sweeping_edge":3,"mending":1,"unbreaking":3}] 1
# Bow & Arrows
execute as @a[scores={elhc_book_i_give_tools=6}] run give @s bow
execute as @a[scores={elhc_book_i_give_tools=6}] run give @s arrow 128

scoreboard players reset @a[scores={elhc_book_i_give_tools=1..}] elhc_book_i_give_tools