# Maths
scoreboard players operation current elhc_total += @s CustomDonationAdd

# Announce It
title @a title {"bold":true,"color":"aqua","text":"NEW DONATION"}
title @a subtitle [{"color":"gold","selector":"@s"},{"color":"white","text":" got a $"},{"color":"green","score":{"name":"@s","objective":"CustomDonationAdd"}},{"color":"white","text":" donation"}]

# Reset 
scoreboard players reset @a CustomDonationAdd