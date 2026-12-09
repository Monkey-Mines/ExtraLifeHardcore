# Menu
execute as @a[scores={elhc_book_i_give_bed=1}] run tellraw @s {"color":"aqua","italic":true,"text":"Choose your bed color:"}
execute as @a[scores={elhc_book_i_give_bed=1}] run tellraw @s ["",{"text":"[White] ","color":"white","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 3"}},{"text":"[Light Gray] ","color":"gray","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 4"}},{"text":"[Gray] ","color":"dark_gray","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 5"}},{"text":"[Black] ","color":"black","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 6"}},{"text":"[Brown] ","color":"#835432","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 7"}},{"text":"[Red] ","color":"red","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 8"}},{"text":"[Orange] ","color":"gold","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 9"}},{"text":"[Yellow] ","color":"yellow","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 10"}},{"text":"[Lime] ","color":"green","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 11"}},{"text":"[Green] ","color":"dark_green","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 12"}},{"text":"[Cyan] ","color":"dark_aqua","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 13"}},{"text":"[Light Blue] ","color":"aqua","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 14"}},{"text":"[Blue] ","color":"blue","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 15"}},{"text":"[Purple] ","color":"dark_purple","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 16"}},{"text":"[Magenta] ","color":"light_purple","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 17"}},{"text":"[Pink]","color":"#F38BAA","bold":true,"click_event":{"action":"run_command","command":"/trigger elhc_book_i_give_bed set 18"}}]

execute as @a[scores={elhc_book_i_give_bed=3}] run give @s minecraft:white_bed
execute as @a[scores={elhc_book_i_give_bed=4}] run give @s minecraft:light_gray_bed
execute as @a[scores={elhc_book_i_give_bed=5}] run give @s minecraft:gray_bed
execute as @a[scores={elhc_book_i_give_bed=6}] run give @s minecraft:black_bed
execute as @a[scores={elhc_book_i_give_bed=7}] run give @s minecraft:brown_bed
execute as @a[scores={elhc_book_i_give_bed=8}] run give @s minecraft:red_bed
execute as @a[scores={elhc_book_i_give_bed=9}] run give @s minecraft:orange_bed
execute as @a[scores={elhc_book_i_give_bed=10}] run give @s minecraft:yellow_bed
execute as @a[scores={elhc_book_i_give_bed=11}] run give @s minecraft:lime_bed
execute as @a[scores={elhc_book_i_give_bed=12}] run give @s minecraft:green_bed
execute as @a[scores={elhc_book_i_give_bed=13}] run give @s minecraft:cyan_bed
execute as @a[scores={elhc_book_i_give_bed=14}] run give @s minecraft:light_blue_bed
execute as @a[scores={elhc_book_i_give_bed=15}] run give @s minecraft:blue_bed
execute as @a[scores={elhc_book_i_give_bed=16}] run give @s minecraft:purple_bed
execute as @a[scores={elhc_book_i_give_bed=17}] run give @s minecraft:magenta_bed
execute as @a[scores={elhc_book_i_give_bed=18}] run give @s minecraft:pink_bed

scoreboard players reset @a[scores={elhc_book_i_give_bed=1..}] elhc_book_i_give_bed