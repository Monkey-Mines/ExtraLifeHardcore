# Maths
scoreboard players operation banked elhc_bankedrevives += @s elhc_book_bank_add

# Show the bank in the sidebar for 15s
scoreboard objectives setdisplay sidebar elhc_bankedrevives
scoreboard players set sidebarTimer elhc_timers 300

# If anyone is dead, send the chat trigger to them!
execute unless score banked elhc_bankedrevives matches 0 as @a[tag=elhc_deadNow] run trigger DoRevive

# Announce It
title @a title {"bold":true,"color":"aqua","text":"REVIVE FOR THE BANK"}
title @a subtitle [{"color":"gold","selector":"@s"},{"color":"white","text":" got "},{"color":"green","score":{"name":"@s","objective":"elhc_book_bank_add"}},{"color":"white","text":" revive(s)"}]

# Reset 
scoreboard players reset @s elhc_book_bank_add