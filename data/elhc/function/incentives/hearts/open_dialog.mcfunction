data modify storage elhc:temp hearts.dollar set value "$"
execute store result storage elhc:temp hearts.val int 0.5 run attribute @s minecraft:max_health base get
function elhc:incentives/hearts/show_dialog with storage elhc:temp hearts