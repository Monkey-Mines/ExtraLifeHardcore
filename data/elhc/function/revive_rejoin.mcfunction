# Offline mode: take the time they were gone off their timer
execute if score #reviveOffline z_elhc_const matches 1 if score @s z_elhc_reviveTimer matches 1.. run scoreboard players operation @s z_elhc_lastSeen -= #clock z_elhc_const
execute if score #reviveOffline z_elhc_const matches 1 if score @s z_elhc_reviveTimer matches 1.. run scoreboard players operation @s z_elhc_reviveTimer += @s z_elhc_lastSeen

# Finished (now or before they left): set to 0 so x_tick sends the revive message
execute if score @s z_elhc_reviveTimer matches ..0 run scoreboard players set @s z_elhc_reviveTimer 0

# Still running, but there are banked revives: offer one
execute if score @s z_elhc_reviveTimer matches 1.. if score banked z_elhc_bankedrevives matches 1.. run scoreboard players set @s DoRevive 1