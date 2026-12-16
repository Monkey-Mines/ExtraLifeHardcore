#1
attribute @s[scores={z_elhc_i_hearts=2}] minecraft:max_health base set 2
execute as @a[scores={z_elhc_i_hearts=2}] run scoreboard players set @s z_elhc_hearts_tracker 1
#2 
attribute @s[scores={z_elhc_i_hearts=4}] minecraft:max_health base set 4
execute as @a[scores={z_elhc_i_hearts=4}] run scoreboard players set @s z_elhc_hearts_tracker 2
#3
attribute @s[scores={z_elhc_i_hearts=6}] minecraft:max_health base set 6
execute as @a[scores={z_elhc_i_hearts=6}] run scoreboard players set @s z_elhc_hearts_tracker 3
#4
attribute @s[scores={z_elhc_i_hearts=8}] minecraft:max_health base set 8
execute as @a[scores={z_elhc_i_hearts=8}] run scoreboard players set @s z_elhc_hearts_tracker 4
#5
attribute @s[scores={z_elhc_i_hearts=10}] minecraft:max_health base set 10
execute as @a[scores={z_elhc_i_hearts=10}] run scoreboard players set @s z_elhc_hearts_tracker 5
#6
attribute @s[scores={z_elhc_i_hearts=12}] minecraft:max_health base set 12
execute as @a[scores={z_elhc_i_hearts=12}] run scoreboard players set @s z_elhc_hearts_tracker 6
#7
attribute @s[scores={z_elhc_i_hearts=14}] minecraft:max_health base set 14
execute as @a[scores={z_elhc_i_hearts=14}] run scoreboard players set @s z_elhc_hearts_tracker 7
#8
attribute @s[scores={z_elhc_i_hearts=16}] minecraft:max_health base set 16
execute as @a[scores={z_elhc_i_hearts=16}] run scoreboard players set @s z_elhc_hearts_tracker 8
#9
attribute @s[scores={z_elhc_i_hearts=18}] minecraft:max_health base set 18
execute as @a[scores={z_elhc_i_hearts=18}] run scoreboard players set @s z_elhc_hearts_tracker 9
#10
attribute @s[scores={z_elhc_i_hearts=20}] minecraft:max_health base set 20
execute as @a[scores={z_elhc_i_hearts=20}] run scoreboard players set @s z_elhc_hearts_tracker 10
#11
attribute @s[scores={z_elhc_i_hearts=22}] minecraft:max_health base set 22
execute as @a[scores={z_elhc_i_hearts=22}] run scoreboard players set @s z_elhc_hearts_tracker 11
#12
attribute @s[scores={z_elhc_i_hearts=24}] minecraft:max_health base set 24
execute as @a[scores={z_elhc_i_hearts=24}] run scoreboard players set @s z_elhc_hearts_tracker 12
#13
attribute @s[scores={z_elhc_i_hearts=26}] minecraft:max_health base set 26
execute as @a[scores={z_elhc_i_hearts=26}] run scoreboard players set @s z_elhc_hearts_tracker 13
#14
attribute @s[scores={z_elhc_i_hearts=28}] minecraft:max_health base set 28
execute as @a[scores={z_elhc_i_hearts=28}] run scoreboard players set @s z_elhc_hearts_tracker 14
#15
attribute @s[scores={z_elhc_i_hearts=30}] minecraft:max_health base set 30
execute as @a[scores={z_elhc_i_hearts=30}] run scoreboard players set @s z_elhc_hearts_tracker 15
#16
attribute @s[scores={z_elhc_i_hearts=32}] minecraft:max_health base set 32
execute as @a[scores={z_elhc_i_hearts=32}] run scoreboard players set @s z_elhc_hearts_tracker 16
#17
attribute @s[scores={z_elhc_i_hearts=34}] minecraft:max_health base set 34
execute as @a[scores={z_elhc_i_hearts=34}] run scoreboard players set @s z_elhc_hearts_tracker 17
#18
attribute @s[scores={z_elhc_i_hearts=36}] minecraft:max_health base set 36
execute as @a[scores={z_elhc_i_hearts=36}] run scoreboard players set @s z_elhc_hearts_tracker 18
#19
attribute @s[scores={z_elhc_i_hearts=38}] minecraft:max_health base set 38
execute as @a[scores={z_elhc_i_hearts=38}] run scoreboard players set @s z_elhc_hearts_tracker 19
#20
attribute @s[scores={z_elhc_i_hearts=40}] minecraft:max_health base set 40
execute as @a[scores={z_elhc_i_hearts=40}] run scoreboard players set @s z_elhc_hearts_tracker 20

execute as @a[scores={z_elhc_i_hearts=2..}] run effect give @s instant_health 1 4 true
scoreboard players reset @a[scores={z_elhc_i_hearts=1..}] z_elhc_i_hearts