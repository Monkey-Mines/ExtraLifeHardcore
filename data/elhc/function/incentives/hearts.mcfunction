# Menu
execute as @a[scores={elhc_book_i_hearts=1}] run tellraw @s {"color":"aqua","italic":true,"text":"Choose your new total number of hearts below:"}
execute as @a[scores={elhc_book_i_hearts=1}] run tellraw @s [{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 2"},"color":"yellow","text":"[1]   "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 4"},"color":"yellow","text":"[2]  "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 6"},"color":"yellow","text":"[3]   "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 8"},"color":"yellow","text":"[4]  "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 10"},"color":"yellow","text":"[5]   "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 12"},"color":"yellow","text":"[6]  "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 14"},"color":"yellow","text":"[7]  "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 16"},"color":"yellow","text":"[8]  "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 18"},"color":"yellow","text":"[9]  "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 20"},"color":"yellow","text":"[10]"}]
execute as @a[scores={elhc_book_i_hearts=1}] run tellraw @s [{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 22"},"color":"yellow","text":"[11] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 24"},"color":"yellow","text":"[12] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 26"},"color":"yellow","text":"[13] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 28"},"color":"yellow","text":"[14] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 30"},"color":"yellow","text":"[15] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 32"},"color":"yellow","text":"[16] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 34"},"color":"yellow","text":"[17] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 36"},"color":"yellow","text":"[18] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 38"},"color":"yellow","text":"[19] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_i_hearts set 40"},"color":"yellow","text":"[20]"},]

#1
attribute @s[scores={elhc_book_i_hearts=2}] minecraft:max_health base set 2
execute as @a[scores={elhc_book_i_hearts=2}] run scoreboard players set @s elhc_hearts_tracker 1
#2 
attribute @s[scores={elhc_book_i_hearts=4}] minecraft:max_health base set 4
execute as @a[scores={elhc_book_i_hearts=4}] run scoreboard players set @s elhc_hearts_tracker 2
#3
attribute @s[scores={elhc_book_i_hearts=6}] minecraft:max_health base set 6
execute as @a[scores={elhc_book_i_hearts=6}] run scoreboard players set @s elhc_hearts_tracker 3
#4
attribute @s[scores={elhc_book_i_hearts=8}] minecraft:max_health base set 8
execute as @a[scores={elhc_book_i_hearts=8}] run scoreboard players set @s elhc_hearts_tracker 4
#5
attribute @s[scores={elhc_book_i_hearts=10}] minecraft:max_health base set 10
execute as @a[scores={elhc_book_i_hearts=10}] run scoreboard players set @s elhc_hearts_tracker 5
#6
attribute @s[scores={elhc_book_i_hearts=12}] minecraft:max_health base set 12
execute as @a[scores={elhc_book_i_hearts=12}] run scoreboard players set @s elhc_hearts_tracker 6
#7
attribute @s[scores={elhc_book_i_hearts=14}] minecraft:max_health base set 14
execute as @a[scores={elhc_book_i_hearts=14}] run scoreboard players set @s elhc_hearts_tracker 7
#8
attribute @s[scores={elhc_book_i_hearts=16}] minecraft:max_health base set 16
execute as @a[scores={elhc_book_i_hearts=16}] run scoreboard players set @s elhc_hearts_tracker 8
#9
attribute @s[scores={elhc_book_i_hearts=18}] minecraft:max_health base set 18
execute as @a[scores={elhc_book_i_hearts=18}] run scoreboard players set @s elhc_hearts_tracker 9
#10
attribute @s[scores={elhc_book_i_hearts=20}] minecraft:max_health base set 20
execute as @a[scores={elhc_book_i_hearts=20}] run scoreboard players set @s elhc_hearts_tracker 10
#11
attribute @s[scores={elhc_book_i_hearts=22}] minecraft:max_health base set 22
execute as @a[scores={elhc_book_i_hearts=22}] run scoreboard players set @s elhc_hearts_tracker 11
#12
attribute @s[scores={elhc_book_i_hearts=24}] minecraft:max_health base set 24
execute as @a[scores={elhc_book_i_hearts=24}] run scoreboard players set @s elhc_hearts_tracker 12
#13
attribute @s[scores={elhc_book_i_hearts=26}] minecraft:max_health base set 26
execute as @a[scores={elhc_book_i_hearts=26}] run scoreboard players set @s elhc_hearts_tracker 13
#14
attribute @s[scores={elhc_book_i_hearts=28}] minecraft:max_health base set 28
execute as @a[scores={elhc_book_i_hearts=28}] run scoreboard players set @s elhc_hearts_tracker 14
#15
attribute @s[scores={elhc_book_i_hearts=30}] minecraft:max_health base set 30
execute as @a[scores={elhc_book_i_hearts=30}] run scoreboard players set @s elhc_hearts_tracker 15
#16
attribute @s[scores={elhc_book_i_hearts=32}] minecraft:max_health base set 32
execute as @a[scores={elhc_book_i_hearts=32}] run scoreboard players set @s elhc_hearts_tracker 16
#17
attribute @s[scores={elhc_book_i_hearts=34}] minecraft:max_health base set 34
execute as @a[scores={elhc_book_i_hearts=34}] run scoreboard players set @s elhc_hearts_tracker 17
#18
attribute @s[scores={elhc_book_i_hearts=36}] minecraft:max_health base set 36
execute as @a[scores={elhc_book_i_hearts=36}] run scoreboard players set @s elhc_hearts_tracker 18
#19
attribute @s[scores={elhc_book_i_hearts=38}] minecraft:max_health base set 38
execute as @a[scores={elhc_book_i_hearts=38}] run scoreboard players set @s elhc_hearts_tracker 19
#20
attribute @s[scores={elhc_book_i_hearts=40}] minecraft:max_health base set 40
execute as @a[scores={elhc_book_i_hearts=40}] run scoreboard players set @s elhc_hearts_tracker 20

execute as @a[scores={elhc_book_i_hearts=2..}] run effect give @s instant_health 1 4 true
scoreboard players reset @a[scores={elhc_book_i_hearts=1..}] elhc_book_i_hearts