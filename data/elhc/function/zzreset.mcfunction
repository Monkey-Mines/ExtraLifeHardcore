# ------------ DYING AND REVIVING ------------
scoreboard objectives remove z_elhc_deathTrigger
scoreboard objectives remove z_elhc_reviveTimer
scoreboard objectives remove z_elhc_lastSeen
scoreboard objectives remove z_elhc_ghostCooldown
scoreboard objectives remove z_elhc_bankedrevives
scoreboard objectives remove z_elhc_deathCount

# ------------ TRIGGERS ------------
   # Public
scoreboard objectives remove DoRevive
scoreboard objectives remove DoStartELHC
   #Private
scoreboard objectives remove z_elhc_bank_add
scoreboard objectives remove z_elhc_bank_remove
scoreboard objectives remove z_elhc_bank_set
scoreboard objectives remove z_elhc_bank_show
scoreboard objectives remove z_elhc_death_add
scoreboard objectives remove z_elhc_death_remove
scoreboard objectives remove z_elhc_main_menu
scoreboard objectives remove z_elhc_config
scoreboard objectives remove z_elhc_set_revive
scoreboard objectives remove z_elhc_set_size
# Incentive Triggers
scoreboard objectives remove z_elhc_i_give_armor
scoreboard objectives remove z_elhc_i_give_bed
scoreboard objectives remove z_elhc_i_give_books
scoreboard objectives remove z_elhc_i_give_food
scoreboard objectives remove z_elhc_i_give_iron
scoreboard objectives remove z_elhc_i_give_tools
scoreboard objectives remove z_elhc_i_hearts
scoreboard objectives remove z_elhc_i_hearts_show
scoreboard objectives remove z_elhc_i_playersize

# ------------ UTILITIES ------------
scoreboard objectives remove z_elhc_timer_playerSize
#scoreboard objectives remove z_elhc_exit
scoreboard objectives remove z_elhc_const


# ------------ Misc ------------
effect clear @a[tag=z_elhc_doubleSize] jump_boost
execute as @a run attribute @s minecraft:scale base set 1.0
execute as @a run attribute @s minecraft:max_health base set 20
tag @a remove z_elhc_firstJoin
tag @a remove z_elhc_deadNow
tag @a remove z_elhc_halfSize
tag @a remove z_elhc_doubleSize
tag @a remove z_elhc_possessed