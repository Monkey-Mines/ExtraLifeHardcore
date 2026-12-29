data modify storage elhc:temp timers.dollar set value "$"
execute store result storage elhc:temp timers.revive int 1 run scoreboard players get #reviveMins z_elhc_const
execute store result storage elhc:temp timers.size int 1 run scoreboard players get #sizeMins z_elhc_const
function elhc:admin/timers_show with storage elhc:temp timers