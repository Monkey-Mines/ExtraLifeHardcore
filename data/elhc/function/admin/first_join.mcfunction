team join elhc @s
tag @s add elhc_firstJoin
#execute as @s run function elhc:admin/command_book_give
scoreboard players set @s elhc_hearts_tracker 10

tellraw @s [{"bold":true,"color":"aqua","text":"Welcome to ELHC!"}]
tellraw @s [{"italic":true,"color":"yellow","text":"Press G or click the Extra Life Hardcore button in your game menu to log donos and activate claimed incentives!"}]