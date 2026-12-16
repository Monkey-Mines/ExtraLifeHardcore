# ------------ FIRST JOIN ------------
execute as @a[tag=!z_elhc_firstJoin] if score Initialized z_elhc_const matches 1 run function elhc:admin/first_join
execute as @a[scores={z_elhc_exit=1..}] if score Initialized z_elhc_const matches 1 run tellraw @s [{"bold":true,"color":"aqua","text":"Welcome back to"},{"bold":true,"color":"yellow","text":" ELHC!"}]
execute as @a[scores={z_elhc_exit=1..}] run scoreboard players reset @s z_elhc_exit

# ---------------------------------------
# ------------ DEATH ACTIONS ------------
# ---------------------------------------
# Detect Death
execute as @a[scores={z_elhc_deathTrigger=1..}] run function elhc:death_action
# Sparkles
execute at @a[gamemode=spectator,tag=z_elhc_deadNow] run particle dust{color:[1.000,1.000,1.000],scale:1} ~ ~1.5 ~ 0.5 0.5 0.5 0 2 force @a[distance=0.01..]
# Ghost Near
function elhc:ghost_near
execute as @a unless score @s z_elhc_ghostCooldown matches 0.. run scoreboard players set @s z_elhc_ghostCooldown 0
# Possession
execute at @a[tag=z_elhc_deadNow,gamemode=spectator] run tag @a[distance=..1.5,gamemode=!spectator] add z_elhc_possessed
effect give @a[tag=z_elhc_possessed] minecraft:strength 2 0 true
effect give @a[tag=z_elhc_possessed] minecraft:speed 2 0 true
effect give @a[tag=z_elhc_possessed] minecraft:resistance 2 0 true
effect give @a[tag=z_elhc_possessed] minecraft:glowing 2 0 true
execute as @a[tag=z_elhc_possessed] run title @s actionbar [{"color":"aqua","text":"You are "},{"bold":true,"color":"yellow","text":"Possessed"},{"color":"aqua","text":"! You have Strength, Speed, and Resistance."}]
tag @a remove z_elhc_possessed
# Activate revive countdown for dead players
execute as @a[tag=z_elhc_deadNow,scores={z_elhc_reviveTimer=1..}] run function elhc:revive_time
# When timer hits 0: send text message with clickable trigger
execute as @a[tag=z_elhc_deadNow,scores={z_elhc_reviveTimer=0}] run trigger DoRevive set 1
execute as @a[tag=z_elhc_deadNow,scores={z_elhc_reviveTimer=0}] run scoreboard players set @s z_elhc_reviveTimer -1
# Spam the subtitle area when the timer is complete
execute as @a[tag=z_elhc_deadNow,scores={z_elhc_reviveTimer=-1}] run title @s actionbar {"bold":true,"color":"green","text":"TIMER COMPLETE!"}
# Fix Deaths
   # Add
execute as @a[scores={z_elhc_death_add=1..}] run scoreboard players operation @s z_elhc_deathCount += @s z_elhc_death_add
############# INSERT TELLRAW HERE!
execute as @a[scores={z_elhc_death_add=1..}] run scoreboard players reset @s z_elhc_death_add
   # Remove
execute as @a[scores={z_elhc_death_remove=1..}] run scoreboard players operation @s z_elhc_deathCount -= @s z_elhc_death_remove
############# INSERT TELLRAW HERE!
execute as @a[scores={z_elhc_death_remove=1..}] run scoreboard players reset @s z_elhc_death_remove
scoreboard players enable @a z_elhc_death_add
scoreboard players enable @a z_elhc_death_remove

# ---------------------------------------
# ----------- REVIVE TRIGGER ------------
# ---------------------------------------
# If Player runs the revive trigger, execute the revive function
execute as @a[scores={DoRevive=1}] run tellraw @s [{"color":"aqua","italic":true,"text":"Get somewhere safe and: "},{"bold":true,"click_event":{"action":"run_command","command":"/trigger DoRevive set 2"},"color":"yellow","italic":false,"text":"[Click here to revive]"}]
execute as @a[scores={DoRevive=2}] run function elhc:revive_player
scoreboard players reset @a DoRevive
scoreboard players enable @a[tag=z_elhc_deadNow] DoRevive

# ---------------------------------------
# ----------- BANKING REVIVES -----------
# ---------------------------------------
   # Add
execute as @a[scores={z_elhc_bank_add=1..}] run function elhc:bank_add
scoreboard players enable @a z_elhc_bank_add
   # Remove
execute as @a[scores={z_elhc_bank_remove=1..}] run function elhc:bank_remove
scoreboard players enable @a z_elhc_bank_remove
   # Show
execute as @a[scores={z_elhc_bank_show=1..}] run function elhc:bank/open_dialog
scoreboard players reset @a[scores={z_elhc_bank_show=1..}] z_elhc_bank_show
scoreboard players enable @a z_elhc_bank_show

# ---------------------------------------
# ------------ INCENTIVES ---------------
# ---------------------------------------
# Armor
execute as @a[scores={z_elhc_i_give_armor=1..}] run function elhc:incentives/give_armor
scoreboard players enable @a z_elhc_i_give_armor
# Beds
execute as @a[scores={z_elhc_i_give_bed=1..}] run function elhc:incentives/give_bed
scoreboard players enable @a z_elhc_i_give_bed
# Books
execute as @a[scores={z_elhc_i_give_books =1..}] run function elhc:incentives/give_books
scoreboard players enable @a z_elhc_i_give_books 
# Food
execute as @a[scores={z_elhc_i_give_food=1..}] run function elhc:incentives/give_food
scoreboard players enable @a z_elhc_i_give_food
# Iron
execute as @a[scores={z_elhc_i_give_iron=1..}] run give @s raw_iron 64
scoreboard players reset @a[scores={z_elhc_i_give_iron=1..}] z_elhc_i_give_iron
scoreboard players enable @a z_elhc_i_give_iron
# Tools
execute as @a[scores={z_elhc_i_give_tools=1..}] run function elhc:incentives/give_tools
scoreboard players enable @a z_elhc_i_give_tools
# Hearts
execute as @a[scores={z_elhc_i_hearts=1..}] run function elhc:incentives/hearts
scoreboard players enable @a z_elhc_i_hearts
# Player Size
execute as @a[scores={z_elhc_i_playersize=1..}] run function elhc:incentives/playersize_set
   # Player Size Timer
execute as @a[scores={z_elhc_timer_playerSize=1..}] run scoreboard players remove @s z_elhc_timer_playerSize 1
execute as @a[scores={z_elhc_timer_playerSize=300}] run tellraw @s [{"color":"red","italic":false,"bold":true,"text":"WARNING - "},{"color":"aqua","italic":true,"text":"Size resets in 15 seconds!!"},{"color":"red","italic":false,"bold":true,"text":" - WARNING"}]
execute as @a[scores={z_elhc_timer_playerSize=0}] run function elhc:incentives/playersize_reset
scoreboard players enable @a z_elhc_i_playersize

# ---------------------------------------
# ------------ COMMAND MENU -------------
# ---------------------------------------
execute as @a[scores={z_elhc_main_menu=1..}] at @s run dialog show @s elhc:main_menu
scoreboard players reset @a z_elhc_main_menu
scoreboard players enable @a z_elhc_main_menu

execute if entity @a[tag=z_elhc_deadNow] run data modify storage elhc:ui revive_btn set value '{"text":"Revive Now","color":"green","bold":true}'
execute unless entity @a[tag=z_elhc_deadNow] run data modify storage elhc:ui revive_btn set value '{"text":"Revive Now","color":"gray","bold":false}'

# Debug
execute as @a[scores={z_elhc_zreload=1..}] run reload
scoreboard players reset @a z_elhc_zreload
scoreboard players enable @a z_elhc_zreload