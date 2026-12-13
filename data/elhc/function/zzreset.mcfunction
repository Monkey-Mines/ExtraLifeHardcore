scoreboard players reset *
# ------------ DYING AND REVIVING ------------
scoreboard objectives remove elhc_deathTrigger
scoreboard objectives remove elhc_reviveTimer
scoreboard objectives remove elhc_ghostCooldown

# ------------ SIDEBAR ------------
scoreboard objectives remove elhc_total
scoreboard objectives remove elhc_deathCount
scoreboard objectives remove elhc_bankedrevives

# ------------ TRIGGERS ------------
   # Public
scoreboard objectives remove CommandBook
scoreboard objectives remove CommandMenu
scoreboard objectives remove CustomDonationAdd
scoreboard objectives remove CustomDonationSubtract
scoreboard objectives remove DoRevive
   #Private
scoreboard objectives remove elhc_bank_custom
scoreboard objectives remove elhc_book_bank_add
scoreboard objectives remove elhc_book_bank_remove
scoreboard objectives remove elhc_book_death_add
scoreboard objectives remove elhc_book_death_remove
scoreboard objectives remove elhc_book_dono_add
scoreboard objectives remove elhc_book_dono_remove
scoreboard objectives remove elhc_book_milestones
scoreboard objectives remove elhc_book_show_bank
scoreboard objectives remove elhc_book_show_deaths
scoreboard objectives remove elhc_custom_dono_add_suggest
scoreboard objectives remove elhc_custom_dono_remove_suggest
# Incentive Trigger
scoreboard objectives remove elhc_book_i_give_armor
scoreboard objectives remove elhc_book_i_give_bed
scoreboard objectives remove elhc_book_i_give_books
scoreboard objectives remove elhc_book_i_give_food
scoreboard objectives remove elhc_book_i_give_iron
scoreboard objectives remove elhc_book_i_give_tools
scoreboard objectives remove elhc_book_i_hearts
scoreboard objectives remove elhc_hearts_tracker
scoreboard objectives remove elhc_book_i_playersize

# ------------ UTILITIES ------------
scoreboard objectives remove elhc_timer_playerSize
scoreboard objectives remove elhc_exit
scoreboard objectives remove elhc_timers
scoreboard objectives remove elhc_const
scoreboard objectives remove elhc_book_ver 
scoreboard objectives remove elhc_zreload


# ------------ Misc ------------
tag @a remove elhc_firstJoin
tag @a remove elhc_deadNow
tag @a remove elhc_halfSize
tag @a remove elhc_doubleSize
tag @a remove elhc_possessed
team remove elhc