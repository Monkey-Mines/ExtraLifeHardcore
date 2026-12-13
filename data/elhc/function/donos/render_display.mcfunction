# Updates the sidebar fake-player name with the formatted dollar amount
$scoreboard players display name current elhc_total [{"text":"Current Total: ","color":"aqua","bold":true},{"text":"$$(dollars).$(pad)$(cents)","color":"green","bold":true}]

# Optional: Also announce formatted total in chat via tellraw
$tellraw @a [{"text":"Current Total: ","color":"aqua","bold":true},{"text":"$$(dollars).$(pad)$(cents)","color":"green","bold":true}]