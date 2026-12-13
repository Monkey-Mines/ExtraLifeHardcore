# In dono_add.mcfunction, call it like this:
# execute as @s run function elhc:donos/announce_dono with storage elhc:dono

title @a title {"bold":true,"color":"aqua","text":"NEW DONATION"}
$title @a subtitle [{"color":"gold","selector":"@s"},{"color":"white","text":" got a "},{"color":"green","text":"$$(add_dollars).$(add_pad)$(add_cents)"},{"color":"white","text":" donation"}]