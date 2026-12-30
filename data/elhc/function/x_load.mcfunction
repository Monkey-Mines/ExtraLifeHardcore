# ------------ DYING AND REVIVING ------------
scoreboard objectives add z_elhc_deathTrigger deathCount
scoreboard objectives add z_elhc_reviveTimer dummy
scoreboard objectives add z_elhc_lastSeen dummy
scoreboard objectives add z_elhc_ghostCooldown dummy
scoreboard objectives add z_elhc_bankedrevives dummy
scoreboard objectives add z_elhc_deathCount dummy

# ------------ TRIGGERS ------------
   # Public
scoreboard objectives add DoRevive trigger
#scoreboard objectives add CurrentBank trigger
   #Private
scoreboard objectives add z_elhc_bank_add trigger
scoreboard objectives add z_elhc_bank_remove trigger
scoreboard objectives add z_elhc_bank_set trigger
scoreboard objectives add z_elhc_bank_show trigger
scoreboard objectives add z_elhc_death_add trigger
scoreboard objectives add z_elhc_death_remove trigger
scoreboard objectives add z_elhc_main_menu trigger
scoreboard objectives add z_elhc_config trigger
scoreboard objectives add z_elhc_set_revive trigger
scoreboard objectives add z_elhc_set_size trigger

# Incentive Triggers
scoreboard objectives add z_elhc_i_give_armor trigger
scoreboard objectives add z_elhc_i_give_bed trigger
scoreboard objectives add z_elhc_i_give_books trigger
scoreboard objectives add z_elhc_i_give_food trigger
scoreboard objectives add z_elhc_i_give_iron trigger
scoreboard objectives add z_elhc_i_give_tools trigger
scoreboard objectives add z_elhc_i_hearts trigger
scoreboard objectives add z_elhc_i_hearts_show trigger
scoreboard objectives add z_elhc_i_playersize trigger

# ------------ UTILITIES ------------
scoreboard objectives add z_elhc_exit minecraft.custom:minecraft.leave_game
scoreboard objectives add z_elhc_timer_playerSize dummy
#20 ticks=1s, 60 secs=1m, 1200 ticks=1m
scoreboard objectives add z_elhc_const dummy
scoreboard players set #0 z_elhc_const 0
scoreboard players set #10 z_elhc_const 10
scoreboard players set #20 z_elhc_const 20
scoreboard players set #60 z_elhc_const 60
scoreboard players set #1200 z_elhc_const 1200

# Settings (only set if missing, so /reload keeps your choices)
execute unless score #reviveMins z_elhc_const matches 1.. run scoreboard players set #reviveMins z_elhc_const 1
execute unless score #sizeMins z_elhc_const matches 1.. run scoreboard players set #sizeMins z_elhc_const 10
execute unless score #reviveOffline z_elhc_const matches 0..1 run scoreboard players set #reviveOffline z_elhc_const 1

tellraw @a [{"text":"<ELHC> ","color":"green"},{"text":"ELHC Datapack Loaded!","color":"white"}]

# ------------ INITIALIZATION CHECK ------------
execute unless score Initialized z_elhc_const matches 1 run tellraw @a {"text":"------------------------------"}
execute unless score Initialized z_elhc_const matches 1 run tellraw @a [{"text":"<ELHC> ","color":"green"},{"text":"Would you like to run the initialization now? ","color":"white"},{"text":"(OP Required)","color":"red"}]
execute unless score Initialized z_elhc_const matches 1 run tellraw @a [{"text":"<ELHC> ","color":"green"},{"text":"[INITIALIZE]","color":"yellow","bold":true,"click_event":{"action":"run_command","command":"function elhc:admin/initialize"}}]