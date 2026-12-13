# ------------ DYING AND REVIVING ------------
scoreboard objectives add elhc_deathTrigger deathCount
scoreboard objectives add elhc_reviveTimer dummy
scoreboard objectives add elhc_ghostCooldown dummy

# ------------ SIDEBAR ------------
scoreboard objectives add elhc_total dummy {"text":"EXTRA LIFE HARDCORE","color":"yellow","bold":true}
scoreboard objectives add elhc_deathCount dummy {"text":"DEATHS","color":"yellow","bold":true}
scoreboard objectives add elhc_bankedrevives dummy {"text":"BANKED REVIVES","color":"yellow","bold":true}

# ------------ TRIGGERS ------------
   # Public
scoreboard objectives add CommandBook trigger
scoreboard objectives add CommandMenu trigger
scoreboard objectives add CustomDonationAdd trigger
scoreboard objectives add CustomDonationSubtract trigger
scoreboard objectives add DoRevive trigger
   #Private
scoreboard objectives add elhc_bank_custom trigger
scoreboard objectives add elhc_book_bank_add trigger
scoreboard objectives add elhc_book_bank_remove trigger
scoreboard objectives add elhc_book_death_add trigger
scoreboard objectives add elhc_book_death_remove trigger
scoreboard objectives add elhc_book_dono_add trigger
scoreboard objectives add elhc_book_dono_remove trigger
scoreboard objectives add elhc_book_milestones trigger
scoreboard objectives add elhc_book_show_bank trigger
scoreboard objectives add elhc_book_show_deaths trigger
scoreboard objectives add elhc_custom_dono_add_suggest trigger
scoreboard objectives add elhc_custom_dono_remove_suggest trigger

# Incentive Triggers
scoreboard objectives add elhc_book_i_give_armor trigger
scoreboard objectives add elhc_book_i_give_bed trigger
scoreboard objectives add elhc_book_i_give_books trigger
scoreboard objectives add elhc_book_i_give_food trigger
scoreboard objectives add elhc_book_i_give_iron trigger
scoreboard objectives add elhc_book_i_give_tools trigger
scoreboard objectives add elhc_book_i_hearts trigger
scoreboard objectives add elhc_hearts_tracker dummy
scoreboard objectives add elhc_book_i_playersize trigger

# ------------ UTILITIES ------------
scoreboard objectives add elhc_book_ver dummy
scoreboard objectives add elhc_exit minecraft.custom:minecraft.leave_game
scoreboard objectives add elhc_timer_playerSize dummy
scoreboard objectives add elhc_timers dummy
#20 ticks=1s, 60 secs=1m, 1200 ticks=1m
scoreboard objectives add elhc_const dummy
scoreboard players set #0 elhc_const 0
scoreboard players set #10 elhc_const 10
scoreboard players set #20 elhc_const 20
scoreboard players set #60 elhc_const 60
scoreboard players set #1200 elhc_const 1200
scoreboard objectives add elhc_zreload trigger


#scoreboard players set CurrentVersion elhc_book_ver 2
function elhc:admin/command_book_give

# ------------ TEAM ------------
team add elhc ELHC
team modify elhc friendlyFire false

tellraw @a {"color":"aqua","bold":true,"text":"ELHC Datapack Loaded!"}

# ------------ INITIALIZATION CHECK ------------
execute unless score Initialized elhc_const matches 1 run tellraw @a {"text":"------------------------------"}
execute unless score Initialized elhc_const matches 1 run tellraw @a [{"color":"yellow","italic":true,"text":"Would you like to run the initialization now? "},{"color":"red","italic":true,"text":"(OP Required)"}]
execute unless score Initialized elhc_const matches 1 run tellraw @a {"bold":true,"click_event":{"action":"run_command","command":"function elhc:admin/initialize"},"color":"green","text":"[INITIALIZE]"}
