# Menu 
execute as @a[scores={elhc_book_milestones=1}] at @s run tellraw @s {"color":"aqua","italic":true,"text":"Select the Next Milestone "}
execute as @a[scores={elhc_book_milestones=1}] at @s run tellraw @s [{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_milestones set 11"},"color":"yellow","text":"[$250] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_milestones set 12"},"color":"aqua","text":"[$500] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_milestones set 13"},"color":"yellow","text":"[$750] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_milestones set 14"},"color":"aqua","text":"[$1000] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_milestones set 15"},"color":"yellow","text":"[$1250] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_milestones set 16"},"color":"aqua","text":"[$1500] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_milestones set 17"},"color":"yellow","text":"[$1750] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_milestones set 18"},"color":"aqua","text":"[$2000] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_milestones set 19"},"color":"yellow","text":"[$2500] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_milestones set 20"},"color":"aqua","text":"[$3000] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_milestones set 21"},"color":"yellow","text":"[$3500] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_milestones set 22"},"color":"aqua","text":"[$4500] "},{"bold":true,"click_event":{"action":"run_command","command":"trigger elhc_book_milestones set 23"},"color":"red","text":"[$5000]"}]

execute as @a[scores={elhc_book_milestones=11}] run function elhc:milestones/milestone250
execute as @a[scores={elhc_book_milestones=12}] run function elhc:milestones/milestone500
execute as @a[scores={elhc_book_milestones=13}] run function elhc:milestones/milestone750
execute as @a[scores={elhc_book_milestones=14}] run function elhc:milestones/milestone1000
execute as @a[scores={elhc_book_milestones=15}] run function elhc:milestones/milestone1250
execute as @a[scores={elhc_book_milestones=16}] run function elhc:milestones/milestone1500
execute as @a[scores={elhc_book_milestones=17}] run function elhc:milestones/milestone1750
execute as @a[scores={elhc_book_milestones=18}] run function elhc:milestones/milestone2000
execute as @a[scores={elhc_book_milestones=19}] run function elhc:milestones/milestone2500
execute as @a[scores={elhc_book_milestones=20}] run function elhc:milestones/milestone3000
execute as @a[scores={elhc_book_milestones=21}] run function elhc:milestones/milestone3500
execute as @a[scores={elhc_book_milestones=22}] run function elhc:milestones/milestone4500
execute as @a[scores={elhc_book_milestones=23}] run function elhc:milestones/milestone5000

scoreboard objectives setdisplay sidebar elhc_total
scoreboard players reset @a[scores={elhc_book_milestones=1..}] elhc_book_milestones


#[{"text":"$250","bold":true,"color":"yellow"},{"text":" - Naked & Afraid","color":"aqua","bold":false}]
#[{"text":"$500","bold":true,"color":"yellow"},{"text":" - Village Raid","color":"aqua","bold":false}]
#[{"text":"$750","bold":true,"color":"yellow"},{"text":" - Trial Chamber","color":"aqua","bold":false}]
#[{"text":"$1000","bold":true,"color":"yellow"},{"text":" - Nether Session","color":"aqua","bold":false}]
#[{"text":"$1250","bold":true,"color":"yellow"},{"text":" - Ominous Village Raid","color":"aqua","bold":false}]
#[{"text":"$1500","bold":true,"color":"yellow"},{"text":" - Adam Guest Stars","color":"aqua","bold":false}]
#[{"text":"$1750","bold":true,"color":"yellow"},{"text":" - Ominous Trial Chamber","color":"aqua","bold":false}]
#[{"text":"$2000","bold":true,"color":"yellow"},{"text":" - Ocean Monument","color":"aqua","bold":false}]
#[{"text":"$2500","bold":true,"color":"yellow"},{"text":" - Wither Fight","color":"aqua","bold":false}]
#[{"text":"$3000","bold":true,"color":"yellow"},{"text":" - Bastion Raid","color":"aqua","bold":false}]
#[{"text":"$3500","bold":true,"color":"yellow"},{"text":" - Ender Dragon","color":"aqua","bold":false}]
#[{"text":"$4500","bold":true,"color":"yellow"},{"text":" - Warden","color":"aqua","bold":false}]
#[{"text":"$5000","bold":true,"color":"yellow"},{"text":" - Mystery Surprise","color":"aqua","bold":false}]