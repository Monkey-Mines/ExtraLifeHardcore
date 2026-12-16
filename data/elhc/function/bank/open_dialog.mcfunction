data modify storage elhc:temp bank.dollar set value "$"
execute store result storage elhc:temp bank.val int 1 run scoreboard players get banked z_elhc_bankedrevives
function elhc:bank/show_dialog with storage elhc:temp bank