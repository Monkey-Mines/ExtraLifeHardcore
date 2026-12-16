# Maths
scoreboard players operation banked z_elhc_bankedrevives -= @s z_elhc_bank_remove
execute if score banked z_elhc_bankedrevives < #0 z_elhc_const run scoreboard players set banked z_elhc_bankedrevives 0

# Show the bank in the sidebar for 15s
scoreboard objectives setdisplay sidebar z_elhc_bankedrevives
scoreboard players set sidebarTimer z_elhc_timers 300

# If anyone is dead, send the chat trigger to them!
execute unless score banked z_elhc_bankedrevives matches 0 as @a[tag=z_elhc_deadNow] run trigger DoRevive

# Announce It
tellraw @s {"italic":true,"color":"aqua","text":"Revive Removed"}

# Reset 
scoreboard players reset @s z_elhc_bank_remove