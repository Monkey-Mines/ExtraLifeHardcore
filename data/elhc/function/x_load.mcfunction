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
scoreboard objectives add CommandMenu trigger
scoreboard objectives add DoRevive trigger
   #Private
scoreboard objectives add elhc_bank_add trigger
scoreboard objectives add elhc_bank_remove trigger
scoreboard objectives add elhc_death_add trigger
scoreboard objectives add elhc_death_remove trigger
scoreboard objectives add elhc_dono_add trigger
scoreboard objectives add elhc_dono_remove trigger
scoreboard objectives add elhc_milestones trigger
scoreboard objectives add elhc_show_bank trigger
scoreboard objectives add elhc_show_deaths trigger

# Incentive Triggers
scoreboard objectives add elhc_i_give_armor trigger
scoreboard objectives add elhc_i_give_bed trigger
scoreboard objectives add elhc_i_give_books trigger
scoreboard objectives add elhc_i_give_food trigger
scoreboard objectives add elhc_i_give_iron trigger
scoreboard objectives add elhc_i_give_tools trigger
scoreboard objectives add elhc_i_hearts trigger
scoreboard objectives add elhc_hearts_tracker dummy
scoreboard objectives add elhc_i_playersize trigger

# ------------ UTILITIES ------------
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

# ------------ MILESTONE STORAGE ------------
data modify storage elhc:milestones list set value [ \
  {amt: "$250",  desc: "Naked & Afraid"}, \
  {amt: "$500",  desc: "Village Raid"}, \
  {amt: "$750",  desc: "Trial Chamber"}, \
  {amt: "$1000", desc: "Nether Session"}, \
  {amt: "$1250", desc: "Ominous Village Raid"}, \
  {amt: "$1500", desc: "Adam Guest Stars"}, \
  {amt: "$1750", desc: "Ominous Trial Chamber"}, \
  {amt: "$2000", desc: "Ocean Monument"}, \
  {amt: "$2500", desc: "Wither Fight"}, \
  {amt: "$3000", desc: "Bastion Raid"}, \
  {amt: "$3500", desc: "Ender Dragon"}, \
  {amt: "$4500", desc: "Warden"}, \
  {amt: "$5000", desc: "Mystery Surprise"} \
]

# ------------ TEAM ------------
team add elhc ELHC
team modify elhc friendlyFire false

tellraw @a {"color":"aqua","bold":true,"text":"ELHC Datapack Loaded!"}

# ------------ INITIALIZATION CHECK ------------
execute unless score Initialized elhc_const matches 1 run tellraw @a {"text":"------------------------------"}
execute unless score Initialized elhc_const matches 1 run tellraw @a [{"color":"yellow","italic":true,"text":"Would you like to run the initialization now? "},{"color":"red","italic":true,"text":"(OP Required)"}]
execute unless score Initialized elhc_const matches 1 run tellraw @a {"bold":true,"click_event":{"action":"run_command","command":"function elhc:admin/initialize"},"color":"green","text":"[INITIALIZE]"}