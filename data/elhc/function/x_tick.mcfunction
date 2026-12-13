# ------------ FIRST JOIN ------------
execute as @a[tag=!elhc_firstJoin] if score Initialized elhc_const matches 1 run function elhc:admin/first_join
execute as @a[scores={elhc_exit=1..}] if score Initialized elhc_const matches 1 run tellraw @s [{"bold":true,"color":"aqua","text":"Welcome back to ELHC!"}]
execute as @a[scores={elhc_exit=1..}] run scoreboard players reset @s elhc_exit

# ---------------------------------------
# ------------ DEATH ACTIONS ------------
# ---------------------------------------
# Detect Death
execute as @a[scores={elhc_deathTrigger=1..}] run function elhc:death_action
# Sparkles
execute at @a[gamemode=spectator,tag=elhc_deadNow] run particle dust{color:[1.000,1.000,1.000],scale:1} ~ ~1.5 ~ 0.5 0.5 0.5 0 2 force @a[distance=0.01..]
#execute at @a[gamemode=spectator,tag=elhc_deadNow] run particle dust{color:[1.000,1.000,1.000],scale:1} ~ ~3.5 ~ 0.5 0.5 0.5 0 2 force @a[tag=!elhc_deadNow]
# Ghost Near
function elhc:ghost_near
execute as @a unless score @s elhc_ghostCooldown matches 0.. run scoreboard players set @s elhc_ghostCooldown 0
# Possession
execute at @a[tag=elhc_deadNow,gamemode=spectator] run tag @a[distance=..0.5,gamemode=survival] add elhc_possessed
effect give @a[tag=elhc_possessed] minecraft:strength 1 0 true
effect give @a[tag=elhc_possessed] minecraft:speed 1 0 true
effect give @a[tag=elhc_possessed] minecraft:resistance 1 0 true
effect give @a[tag=elhc_possessed] minecraft:glowing 1 0 true
execute as @a[tag=elhc_possessed] run title @s actionbar [{"color":"aqua","text":"You are "},{"bold":true,"color":"white","text":"Possessed"},{"color":"aqua","text":"! You have Strength, Speed, and Resistance."}]
tag @a remove elhc_possessed
# Activate revive countdown for dead players
execute as @a[tag=elhc_deadNow,scores={elhc_reviveTimer=1..}] run function elhc:revive_time
# When timer hits 0: send text message with clickable trigger
execute as @a[tag=elhc_deadNow,scores={elhc_reviveTimer=0}] run trigger DoRevive set 1
execute as @a[tag=elhc_deadNow,scores={elhc_reviveTimer=0}] run scoreboard players set @s elhc_reviveTimer -1
# Spam the subtitle area when the timer is complete
execute as @a[tag=elhc_deadNow,scores={elhc_reviveTimer=-1}] run title @s actionbar {"bold":true,"color":"green","text":"TIMER COMPLETE!"}
# Fix Deaths
   # Add
execute as @a[scores={elhc_death_add=1..}] run scoreboard players operation @s elhc_deathCount += @s elhc_death_add
execute as @a[scores={elhc_death_add=1..}] run trigger elhc_show_deaths set 1
execute as @a[scores={elhc_death_add=1..}] run scoreboard players reset @s elhc_death_add
   # Remove
execute as @a[scores={elhc_death_remove=1..}] run scoreboard players operation @s elhc_deathCount -= @s elhc_death_remove
execute as @a[scores={elhc_death_remove=1..}] run trigger elhc_show_deaths set 1
execute as @a[scores={elhc_death_remove=1..}] run scoreboard players reset @a elhc_death_remove
scoreboard players enable @a elhc_death_add
scoreboard players enable @a elhc_death_remove

# ---------------------------------------
# ----------- REVIVE TRIGGER ------------
# ---------------------------------------
# If Player runs the revive trigger, execute the revive function
execute as @a[scores={DoRevive=1}] run tellraw @s [{"color":"aqua","italic":true,"text":"Get somewhere safe and: "},{"bold":true,"click_event":{"action":"run_command","command":"/trigger DoRevive set 2"},"color":"yellow","italic":false,"text":"[Click here to revive]"}]
execute as @a[scores={DoRevive=2}] run function elhc:revive_player
scoreboard players reset @a DoRevive
scoreboard players enable @a[tag=elhc_deadNow] DoRevive

# ---------------------------------------
# ---------- DONATION ACTIONS -----------
# ---------------------------------------
   # Custom Amount Add
#execute as @a[scores={elhc_custom_dono_add_suggest=1..}] run function slhc:donos/dono_custom_add_suggest
#execute as @a[scores={CustomDonationAdd=1..}] run function elhc:donos/dono_custom_add
#scoreboard players enable @a elhc_custom_dono_add_suggest
#scoreboard players enable @a CustomDonationAdd
   # Custom Amount Subtract
#execute as @a[scores={elhc_custom_dono_remove_suggest=1..}] run function slhc:donos/dono_custom_remove_suggest
#execute as @a[scores={CustomDonationSubtract=1..}] run function elhc:donos/dono_custom_remove
#scoreboard players enable @a elhc_custom_dono_remove_suggest
#scoreboard players enable @a CustomDonationSubtract
   # Book Dono Add
execute as @a[scores={elhc_dono_add=1..}] run function elhc:donos/dono_add
scoreboard players enable @a elhc_dono_add
   # Book Dono Remove
execute as @a[scores={elhc_dono_remove=1..}] run scoreboard players operation current elhc_total -= @s elhc_dono_remove
execute as @a[scores={elhc_dono_remove=1..}] run scoreboard players reset @a elhc_dono_remove
# Reset 
scoreboard players reset @a elhc_dono_remove
scoreboard players enable @a elhc_dono_remove


# ---------------------------------------
# ----------- BANKING REVIVES -----------
# ---------------------------------------
   # Add
execute as @a[scores={elhc_bank_add=1..}] run function elhc:donos/bank_add
scoreboard players enable @a elhc_bank_add
   # Remove
execute as @a[scores={elhc_bank_remove=1..}] run function elhc:donos/bank_remove
scoreboard players enable @a elhc_bank_remove

# ---------------------------------------
# ------------ INCENTIVES ---------------
# ---------------------------------------
# Armor
execute as @a[scores={elhc_i_give_armor=1..}] run function elhc:incentives/give_armor
scoreboard players enable @a elhc_i_give_armor
# Beds
execute as @a[scores={elhc_i_give_bed=1..}] run function elhc:incentives/give_bed
scoreboard players enable @a elhc_i_give_bed
# Books
execute as @a[scores={elhc_i_give_books =1..}] run function elhc:incentives/give_books
scoreboard players enable @a elhc_i_give_books 
# Food
execute as @a[scores={elhc_i_give_food=1..}] run function elhc:incentives/give_food
scoreboard players enable @a elhc_i_give_food
# Iron
execute as @a[scores={elhc_i_give_iron=1..}] run give @s raw_iron 64
scoreboard players reset @a[scores={elhc_i_give_iron=1..}] elhc_i_give_iron
scoreboard players enable @a elhc_i_give_iron
# Tools
execute as @a[scores={elhc_i_give_tools=1..}] run function elhc:incentives/give_tools
scoreboard players enable @a elhc_i_give_tools
# Hearts
execute as @a[scores={elhc_i_hearts=1..}] run function elhc:incentives/hearts
scoreboard players enable @a elhc_i_hearts
# Player Size
execute as @a[scores={elhc_i_playersize=1..}] run function elhc:incentives/playersize_set
   # Player Size Timer
execute as @a[scores={elhc_timer_playerSize=1..}] run scoreboard players remove @s elhc_timer_playerSize 1
execute as @a[scores={elhc_timer_playerSize=300}] run tellraw @s [{"color":"red","italic":false,"bold":true,"text":"WARNING - "},{"color":"aqua","italic":true,"text":"Size resets in 15 seconds!!"},{"color":"red","italic":false,"bold":true,"text":" - WARNING"}]
execute as @a[scores={elhc_timer_playerSize=0}] run function elhc:incentives/playersize_reset
scoreboard players enable @a elhc_i_playersize

# ---------------------------------------
# ------- SWAP SIDEBAR OBJECTIVE --------
# ---------------------------------------
# Show Deaths
execute as @a[scores={elhc_show_deaths=1}] run scoreboard objectives setdisplay sidebar elhc_deathCount
execute as @a[scores={elhc_show_deaths=1}] run scoreboard players set sidebarTimer elhc_timers 300
execute as @a[scores={elhc_show_deaths=1}] run scoreboard players reset @s elhc_show_deaths
execute as @a[scores={elhc_show_deaths=2}] run scoreboard players set sidebarTimer elhc_timers 0
scoreboard players reset @a[scores={elhc_show_deaths=1..}] elhc_show_deaths
scoreboard players enable @a elhc_show_deaths
# Show Bank
execute as @a[scores={elhc_show_bank=1}] run scoreboard objectives setdisplay sidebar elhc_bankedrevives
execute as @a[scores={elhc_show_bank=1}] run scoreboard players set sidebarTimer elhc_timers 300
execute as @a[scores={elhc_show_bank=1}] run scoreboard players reset @s elhc_show_bank
execute as @a[scores={elhc_show_bank=2}] run scoreboard players set sidebarTimer elhc_timers 0
scoreboard players reset @a[scores={elhc_show_bank=1..}] elhc_show_bank
scoreboard players enable @a elhc_show_bank
# Restore Normal Sidebar
execute if score sidebarTimer elhc_timers > #0 elhc_const run scoreboard players remove sidebarTimer elhc_timers 1
execute if score sidebarTimer elhc_timers matches 0 run scoreboard objectives setdisplay sidebar elhc_total
execute if score sidebarTimer elhc_timers matches 0 run scoreboard players set sidebarTimer elhc_timers -1

# ---------------------------------------
# ------------ MILESTONES ---------------
# ---------------------------------------
execute as @a[scores={elhc_milestones=1..}] at @s run function elhc:milestones/milestone_picker
scoreboard players enable @a elhc_milestones

# ---------------------------------------
# ------------ COMMAND MENU -------------
# ---------------------------------------
execute as @a[scores={CommandMenu=1..}] at @s run dialog show @s elhc:main_menu
scoreboard players reset @a CommandMenu
scoreboard players enable @a CommandMenu

execute if entity @a[tag=elhc_deadNow] run data modify storage elhc:ui revive_btn set value '{"text":"Revive Now","color":"green","bold":true}'
execute unless entity @a[tag=elhc_deadNow] run data modify storage elhc:ui revive_btn set value '{"text":"Revive Now","color":"gray","bold":false}'

# ---------------------------------------
# ------------ COMMAND BOOK -------------
# ---------------------------------------
#execute as @a[scores={CommandBook=1..2}] at @s run function elhc:admin/command_book_give
#scoreboard players enable @a CommandBook
# Book Replacer
#execute as @a if items entity @s container.* written_book[custom_data] run function elhc:admin/command_book_check
#execute as @a if items entity @s weapon.offhand written_book[custom_data] run function elhc:admin/command_book_check

# Debug
execute as @a[scores={elhc_zreload=1..}] run reload
scoreboard players reset @a elhc_zreload
scoreboard players enable @a elhc_zreload