# Leather
execute as @a[scores={z_elhc_i_give_armor=2}] run give @s leather_helmet 1
execute as @a[scores={z_elhc_i_give_armor=2}] run give @s leather_chestplate 1
execute as @a[scores={z_elhc_i_give_armor=2}] run give @s leather_leggings 1
execute as @a[scores={z_elhc_i_give_armor=2}] run give @s leather_boots 1
# Iron
execute as @a[scores={z_elhc_i_give_armor=3}] run give @s iron_helmet 1
execute as @a[scores={z_elhc_i_give_armor=3}] run give @s iron_chestplate 1
execute as @a[scores={z_elhc_i_give_armor=3}] run give @s iron_leggings 1
execute as @a[scores={z_elhc_i_give_armor=3}] run give @s iron_boots 1
# Diamond
execute as @a[scores={z_elhc_i_give_armor=4}] run give @s diamond_helmet 1
execute as @a[scores={z_elhc_i_give_armor=4}] run give @s diamond_chestplate 1
execute as @a[scores={z_elhc_i_give_armor=4}] run give @s diamond_leggings 1
execute as @a[scores={z_elhc_i_give_armor=4}] run give @s diamond_boots 1
# Netherite
execute as @a[scores={z_elhc_i_give_armor=5}] run give @s netherite_helmet[enchantments={"protection":4,"aqua_affinity":1,"respiration":3,"mending":1,"unbreaking":3}] 1
execute as @a[scores={z_elhc_i_give_armor=5}] run give @s netherite_chestplate[enchantments={"protection":4,"mending":1,"unbreaking":3}] 1
execute as @a[scores={z_elhc_i_give_armor=5}] run give @s netherite_leggings[enchantments={"protection":4,"swift_sneak":3,"mending":1,"unbreaking":3}] 1
execute as @a[scores={z_elhc_i_give_armor=5}] run give @s netherite_boots[enchantments={"fire_protection":4,"depth_strider":3,"mending":1,"unbreaking":3}] 1

scoreboard players reset @a[scores={z_elhc_i_give_armor=1..}] z_elhc_i_give_armor