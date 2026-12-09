# When a ghost is within 20 blocks and cooldown is 0, send actionbar and set cooldown to 600 ticks
execute as @a[tag=!elhc_deadNow] at @s if entity @a[distance=..20,tag=elhc_deadNow,gamemode=spectator] if score @s elhc_ghostCooldown matches 0 run title @s actionbar [{"selector":"@a[distance=..20,tag=!elhc_deadNow,limit=1,sort=nearest]","color":"white"},{"text":" is nearby!","color":"red"}]
execute as @a[tag=!elhc_deadNow] at @s if entity @a[distance=..20,tag=elhc_deadNow,gamemode=spectator] if score @s elhc_ghostCooldown matches 0 run scoreboard players set @s elhc_ghostCooldown 600

# Only tick down the cooldown when the ghost is NOT within 20 blocks
execute as @a[scores={elhc_ghostCooldown=1..}] at @s unless entity @a[distance=..20,tag=elhc_deadNow,gamemode=spectator] run scoreboard players remove @s elhc_ghostCooldown 1