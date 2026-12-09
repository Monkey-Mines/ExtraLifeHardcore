# Send a chat message that pre-fills the player's chat bar when clicked
tellraw @s ["",{"text":"[Click here to enter correction amount]","color":"gold","bold":true,"click_event":{"action":"suggest_command","command":"/trigger CustomDonationRemove set "},"hover_event":{"action":"show_text","value":"Click to pre-fill chat, then type the amount to subtract from the total and press Enter"}}]

# Reset 
scoreboard players reset @a elhc_custom_dono_remove_suggest