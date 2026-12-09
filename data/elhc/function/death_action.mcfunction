# Increment total deaths for this player
scoreboard players add @s elhc_deathCount 1
tag @s add elhc_deadNow

# Play sound and announce death in chat
playsound minecraft:entity.lightning_bolt.thunder master @a ~ ~ ~ 10000 1.0
tellraw @a [{"bold":true,"color":"red","selector":"@s"},{"bold":true,"color":"red","text":" has died!"}]

# Set respawnTimer
#scoreboard players add @s elhc_reviveTimer 100
# Copy the death count into the timer objective
scoreboard players operation @s elhc_reviveTimer = @s elhc_deathCount
scoreboard players operation @s elhc_reviveTimer *= #1200 elhc_const

# Reset Player Size
execute as @a[tag=elhc_deadNow] run attribute @s minecraft:scale base set 1.0
execute as @a[tag=elhc_halfSize] run tag @s remove elhc_halfSize
execute as @a[tag=elhc_doubleSize] run tag @s remove elhc_doubleSize
execute if entity @s[tag=elhc_halfSize] run scoreboard players reset @s elhc_timer_playerSize
execute if entity @s[tag=elhc_doubleSize] run scoreboard players reset @s elhc_timer_playerSize

# Reset Player Hearts
attribute @s[tag=elhc_deadNow] minecraft:max_health base set 20

# Offer to use a banked Revive (if available)
execute as @a unless score banked elhc_bankedrevives matches 0 run tellraw @s [{"bold":true,"color":"green","text":"--------  "},{"bold":true,"color":"aqua","italic":false,"score":{"name":"banked","objective":"elhc_bankedrevives"}},{"bold":true,"color":"green","text":" Banked Revives Available! --------"}]
execute as @a[tag=elhc_deadNow] unless score banked elhc_bankedrevives matches 0 run scoreboard players set @p DoRevive 1

# Reset the death trigger so this only runs once per death
scoreboard players set @s elhc_deathTrigger 0
scoreboard players enable @a DoRevive
