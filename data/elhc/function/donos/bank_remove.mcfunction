# Maths
scoreboard players operation banked elhc_bankedrevives -= @s elhc_book_bank_remove
execute if score banked elhc_bankedrevives < #0 elhc_const run scoreboard players set banked elhc_bankedrevives 0

# Show the bank in the sidebar for 15s
scoreboard objectives setdisplay sidebar elhc_bankedrevives
scoreboard players set sidebarTimer elhc_timers 300

# If anyone is dead, send the chat trigger to them!
execute unless score banked elhc_bankedrevives matches 0 as @a[tag=elhc_deadNow] run trigger DoRevive

# Announce It
tellraw @s {"italic":true,"color":"aqua","text":"Revive Removed"}

# Reset 
scoreboard players reset @s elhc_book_bank_remove