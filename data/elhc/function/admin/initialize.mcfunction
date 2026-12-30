scoreboard objectives setdisplay list z_elhc_deathCount
scoreboard players set @a z_elhc_deathCount 0
scoreboard players set Initialized z_elhc_const 1
scoreboard players set banked z_elhc_bankedrevives 0
tag @s add z_elhc_admin

# ------------ GAMERULES ETC ------------
gamerule fire_spread_radius_around_player -1
gamerule advance_weather false
gamerule advance_time false
gamerule respawn_radius 0
gamerule pvp false
weather clear
time set noon