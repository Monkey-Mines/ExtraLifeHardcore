scoreboard players display numberformat current elhc_total blank
scoreboard players display numberformat .Spacer1 elhc_total blank
scoreboard players display numberformat .Line0 elhc_total blank
scoreboard players display numberformat .Milestone1 elhc_total blank
scoreboard players display numberformat .Milestone2 elhc_total blank
scoreboard players display numberformat .Milestone3 elhc_total blank
scoreboard players display numberformat .Spacer1 elhc_bankedrevives blank
scoreboard players display numberformat .Spacer1 elhc_deathCount blank

scoreboard players set current elhc_total 100
scoreboard players set .Spacer1 elhc_total 5
scoreboard players set .Line0 elhc_total 4
scoreboard players set .Milestone1 elhc_total 3
scoreboard players set .Milestone2 elhc_total 2
scoreboard players set .Milestone3 elhc_total 1
scoreboard players set .Spacer1 elhc_bankedrevives 10000
scoreboard players set .Spacer1 elhc_deathCount 10000
scoreboard players set #total_cents elhc_total 0

scoreboard players display name current elhc_total [{"text":"Current Total: ","color":"aqua","bold":true},{"text":"$","bold":false,"color":"red"}]
scoreboard players display name .Spacer1 elhc_total {"text":"--------------------","color":"gray"}
scoreboard players display name .Line0 elhc_total {"text":"Community Milestones","bold":true,"color":"gold"}
scoreboard players display name banked elhc_bankedrevives {"text":"Available Revives","color":"aqua"}
scoreboard players display name .Spacer1 elhc_bankedrevives {"text":"--------------------","color":"gray"}
scoreboard players display name .Spacer1 elhc_deathCount {"text":"--------------------","color":"gray"}

function elhc:donos/update_display

# Set dono/milestone scoreboard to sidebar, and death count to the tab list
scoreboard objectives setdisplay sidebar elhc_total
scoreboard objectives setdisplay list elhc_deathCount
scoreboard players set @a elhc_deathCount 0

tellraw @s {"color":"aqua","italic":true,"text":"The current total will move to the top of this list once we reach $5 or more. It's a weird limitation of how scoreboards work, nothing I can do!"}
tellraw @s {"color":"gray","text":"--------------------"}
trigger elhc_milestones set 1
scoreboard players set Initialized elhc_const 1