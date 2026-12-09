# /trigger DoRevive set 2 runs this function
gamemode survival @s
function command_book_give

# Play sound and announce revive in chat
playsound minecraft:block.beacon.activate master @a ~ ~ ~ 10000 1.0
tellraw @a [{"bold":true,"color":"yellow","selector":"@s"},{"bold":true,"color":"green","text":" has returned to us!"}]
# Remove Banked (if there are any)
execute unless score banked elhc_bankedrevives matches 0 run scoreboard players remove banked elhc_bankedrevives 1
# Announce remaining banked (or none)
execute unless score banked elhc_bankedrevives matches 0 run tellraw @a [{"color":"aqua","italic":true,"text":"Banked Revives: "},{"bold":true,"color":"green","italic":false,"score":{"name":"banked","objective":"elhc_bankedrevives"}}]
execute if score banked elhc_bankedrevives matches 0 run tellraw @a [{"color":"aqua","italic":true,"text":"Banked Revives Remaining: "},{"bold":true,"color":"red","italic":false,"score":{"name":"banked","objective":"elhc_bankedrevives"}}]
# Cleanup
tag @s remove elhc_deadNow
scoreboard players set @s elhc_reviveTimer -2
scoreboard players set @s elhc_ghostCooldown 0
#scoreboard players reset @a DoRevive