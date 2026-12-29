# Maths
scoreboard players operation banked z_elhc_bankedrevives += @s z_elhc_bank_add

# If anyone is dead, send the chat trigger to them!
execute unless score banked z_elhc_bankedrevives matches 0 as @a[tag=z_elhc_deadNow] run trigger DoRevive

# Announce It
title @a title {"bold":true,"color":"aqua","text":"REVIVE FOR THE BANK"}
title @a subtitle [{"color":"gold","selector":"@s"},{"color":"white","text":" got "},{"color":"green","score":{"name":"@s","objective":"z_elhc_bank_add"}},{"color":"white","text":" revive(s)"}]

# Reset 
scoreboard players reset @s z_elhc_bank_add