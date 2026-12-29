# Increment total deaths for this player
scoreboard players add @s z_elhc_deathCount 1
tag @s add z_elhc_deadNow

# Play sound and announce death in chat
execute as @a at @s run playsound minecraft:entity.lightning_bolt.thunder master @s ~ ~ ~ 1 1.0
tellraw @a [{"text":"<ELHC> ","color":"red"},{"selector":"@s","color":"red","bold":true},{"text":" has died!","color":"red","bold":true}]
tellraw @s [{"text":"<ELHC> ","color":"red"},{"text":"Your total deaths: ","color":"white"},{"score":{"name":"@s","objective":"z_elhc_deathCount"},"color":"red","bold":true}]

# Copy the death count into the timer objective
scoreboard players operation @s z_elhc_reviveTimer = @s z_elhc_deathCount
scoreboard players operation @s z_elhc_reviveTimer *= #1200 z_elhc_const
scoreboard players operation @s z_elhc_reviveTimer *= #reviveMins z_elhc_const

# Reset Player Size (reset timer BEFORE removing tags)
attribute @s minecraft:scale base set 1.0
execute if entity @s[tag=z_elhc_halfSize] run scoreboard players reset @s z_elhc_timer_playerSize
execute if entity @s[tag=z_elhc_doubleSize] run scoreboard players reset @s z_elhc_timer_playerSize
tag @s remove z_elhc_halfSize
tag @s remove z_elhc_doubleSize

# Reset Player Hearts
attribute @s minecraft:max_health base set 20

# Offer to use a banked Revive (if available)
execute if score banked z_elhc_bankedrevives matches 1.. run tellraw @a [{"text":"<ELHC> ","color":"aqua"},{"score":{"name":"banked","objective":"z_elhc_bankedrevives"},"color":"green","bold":true},{"text":" Banked Revives Available!","color":"white"}]
execute if score banked z_elhc_bankedrevives matches 1.. run scoreboard players set @s DoRevive 1

# Reset the death trigger so this only runs once per death
scoreboard players set @s z_elhc_deathTrigger 0