# /trigger DoRevive set 2 runs this function
gamemode survival @s

# Play sound and announce revive in chat
execute as @a at @s run playsound minecraft:block.beacon.activate master @a ~ ~ ~ 1 1.0
tellraw @a [{"text":"<ELHC> ","color":"aqua"},{"selector":"@s","color":"white","bold":true},{"text":" has returned to us!","color":"green","bold":true}]

# Use a banked revive if the timer is still running and there is one
scoreboard players set #usedBank z_elhc_const 0
execute if score @s z_elhc_reviveTimer matches 1.. if score banked z_elhc_bankedrevives matches 1.. run scoreboard players set #usedBank z_elhc_const 1
execute if score #usedBank z_elhc_const matches 1 run scoreboard players remove banked z_elhc_bankedrevives 1
execute if score #usedBank z_elhc_const matches 0 run tellraw @a [{"text":"<ELHC> ","color":"aqua"},{"text":"No Banked Revives were used.","color":"white"}]

# Announce remaining banked (or none)
execute unless score banked z_elhc_bankedrevives matches 0 run tellraw @a [{"text":"<ELHC> ","color":"aqua"},{"text":"Banked Revives: ","color":"white"},{"score":{"name":"banked","objective":"z_elhc_bankedrevives"},"color":"green","bold":true}]
execute if score banked z_elhc_bankedrevives matches 0 run tellraw @a [{"text":"<ELHC> ","color":"aqua"},{"text":"Banked Revives Remaining: ","color":"white"},{"score":{"name":"banked","objective":"z_elhc_bankedrevives"},"color":"red","bold":true}]

# Cleanup
tag @s remove z_elhc_deadNow
scoreboard players set @s z_elhc_reviveTimer -2
scoreboard players set @s z_elhc_ghostCooldown 0