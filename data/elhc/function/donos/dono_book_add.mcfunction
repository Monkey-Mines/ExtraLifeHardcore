# Maths
scoreboard players operation current elhc_total += @s elhc_book_dono_add

# Announce It
title @a title {"bold":true,"color":"aqua","text":"NEW DONATION"}
title @a subtitle [{"color":"gold","selector":"@s"},{"color":"white","text":" got a $"},{"color":"green","score":{"name":"@s","objective":"elhc_book_dono_add"}},{"color":"white","text":" donation"}]

# Reset 
scoreboard players reset @a elhc_book_dono_add