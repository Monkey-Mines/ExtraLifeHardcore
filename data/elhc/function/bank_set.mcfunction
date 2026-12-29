# Overwrite the bank with the number this player entered
scoreboard players operation banked z_elhc_bankedrevives = @s z_elhc_bank_set

# If anyone is dead, send the chat trigger to them!
execute unless score banked z_elhc_bankedrevives matches 0 as @a[tag=z_elhc_deadNow] run trigger DoRevive

# Announce It
tellraw @s [{"text":"<ELHC> ","color":"aqua"},{"text":"Banked Revives set to ","color":"white"},{"score":{"name":"banked","objective":"z_elhc_bankedrevives"},"color":"green","bold":true}]