# /trigger DoRevive set 2 runs this function
gamemode survival @s

# Play sound and announce revive in chat
playsound minecraft:block.beacon.activate master @a ~ ~ ~ 10000 1.0
tellraw @a [{"bold":true,"color":"yellow","selector":"@s"},{"bold":true,"color":"green","text":" has returned to us!"}]

# Remove Banked (if there are any)
execute if score @s z_elhc_reviveTimer matches 1.. if score banked z_elhc_bankedrevives matches 1.. run scoreboard players remove banked z_elhc_bankedrevives 1
execute unless score @s z_elhc_reviveTimer matches 1.. unless score banked z_elhc_bankedrevives matches 1.. run say No Banked Revives were used.

# Announce remaining banked (or none)
execute unless score banked z_elhc_bankedrevives matches 0 run tellraw @a [{"color":"aqua","italic":true,"text":"Banked Revives: "},{"bold":true,"color":"green","italic":false,"score":{"name":"banked","objective":"z_elhc_bankedrevives"}}]
execute if score banked z_elhc_bankedrevives matches 0 run tellraw @a [{"color":"aqua","italic":true,"text":"Banked Revives Remaining: "},{"bold":true,"color":"red","italic":false,"score":{"name":"banked","objective":"z_elhc_bankedrevives"}}]

# Cleanup
tag @s remove z_elhc_deadNow
scoreboard players set @s z_elhc_reviveTimer -2
scoreboard players set @s z_elhc_ghostCooldown 0