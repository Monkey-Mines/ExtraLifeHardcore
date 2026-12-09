# Tools
execute as @a[scores={elhc_book_i_give_books=1}] run give @s enchanted_book[stored_enchantments={"mending":1}] 1
execute as @a[scores={elhc_book_i_give_books=2}] run give @s enchanted_book[stored_enchantments={"unbreaking":3}] 1
execute as @a[scores={elhc_book_i_give_books=3}] run give @s enchanted_book[stored_enchantments={"efficiency":5}] 1
execute as @a[scores={elhc_book_i_give_books=4}] run give @s enchanted_book[stored_enchantments={"fortune":3}] 1
execute as @a[scores={elhc_book_i_give_books=5}] run give @s enchanted_book[stored_enchantments={"silk_touch":1}] 1
execute as @a[scores={elhc_book_i_give_books=6}] run give @s enchanted_book[stored_enchantments={"mending":1,"unbreaking":3,"minecraft:efficiency":5,"fortune":3}] 1
execute as @a[scores={elhc_book_i_give_books=7}] run give @s enchanted_book[stored_enchantments={"mending":1,"unbreaking":3,"minecraft:efficiency":5,"silk_touch":1}] 1

# Armor
   # General
execute as @a[scores={elhc_book_i_give_books=8}] run give @s enchanted_book[stored_enchantments={"protection":4}] 1
execute as @a[scores={elhc_book_i_give_books=9}] run give @s enchanted_book[stored_enchantments={"fire_protection":4}] 1
execute as @a[scores={elhc_book_i_give_books=10}] run give @s enchanted_book[stored_enchantments={"blast_protection":4}] 1
execute as @a[scores={elhc_book_i_give_books=11}] run give @s enchanted_book[stored_enchantments={"projectile_protection":4}] 1
execute as @a[scores={elhc_book_i_give_books=12}] run give @s enchanted_book[stored_enchantments={"thorns":3,"mending":1,"unbreaking":3}] 1
execute as @a[scores={elhc_book_i_give_books=13}] run give @s enchanted_book[stored_enchantments={"mending":1,"unbreaking":3,"protection":4}] 1
   # Helmet
execute as @a[scores={elhc_book_i_give_books=14}] run give @s enchanted_book[stored_enchantments={"aqua_affinity":1}] 1
execute as @a[scores={elhc_book_i_give_books=15}] run give @s enchanted_book[stored_enchantments={"respiration":3}] 1
execute as @a[scores={elhc_book_i_give_books=16}] run give @s enchanted_book[stored_enchantments={"mending":1,"unbreaking":3,"protection":4,"aqua_affinity":1,"respiration":3}] 1
   # Pants
execute as @a[scores={elhc_book_i_give_books=17}] run give @s enchanted_book[stored_enchantments={"swift_sneak":3}] 1
execute as @a[scores={elhc_book_i_give_books=18}] run give @s enchanted_book[stored_enchantments={"mending":1,"unbreaking":3,"fire_protection":4,"swift_sneak":3}] 1
   # Boots
execute as @a[scores={elhc_book_i_give_books=19}] run give @s enchanted_book[stored_enchantments={"feather_falling":4}] 1
execute as @a[scores={elhc_book_i_give_books=20}] run give @s enchanted_book[stored_enchantments={"depth_strider":3}] 1
execute as @a[scores={elhc_book_i_give_books=21}] run give @s enchanted_book[stored_enchantments={"frost_walker":2}] 1
execute as @a[scores={elhc_book_i_give_books=22}] run give @s enchanted_book[stored_enchantments={"mending":1,"unbreaking":3,"protection":4,"feather_falling":4,"depth_strider":3}] 1
execute as @a[scores={elhc_book_i_give_books=23}] run give @s enchanted_book[stored_enchantments={"mending":1,"unbreaking":3,"protection":4,"feather_falling":4,"frost_walker":2}] 1

# Weapons
   # Sword
execute as @a[scores={elhc_book_i_give_books=24}] run give @s enchanted_book[stored_enchantments={"sharpness":5}] 1
execute as @a[scores={elhc_book_i_give_books=25}] run give @s enchanted_book[stored_enchantments={"fire_aspect":2}] 1
execute as @a[scores={elhc_book_i_give_books=26}] run give @s enchanted_book[stored_enchantments={"knockback":2}] 1
execute as @a[scores={elhc_book_i_give_books=27}] run give @s enchanted_book[stored_enchantments={"looting":3}] 1
execute as @a[scores={elhc_book_i_give_books=28}] run give @s enchanted_book[stored_enchantments={"sweeping_edge":3}] 1
execute as @a[scores={elhc_book_i_give_books=29}] run give @s enchanted_book[stored_enchantments={"mending":1,"unbreaking":3,"looting":3,"sharpness":5,"sweeping_edge":3}] 1
   # Bows
execute as @a[scores={elhc_book_i_give_books=30}] run give @s enchanted_book[stored_enchantments={"flame":1}] 1
execute as @a[scores={elhc_book_i_give_books=31}] run give @s enchanted_book[stored_enchantments={"punch":2}] 1
execute as @a[scores={elhc_book_i_give_books=32}] run give @s enchanted_book[stored_enchantments={"infinity":1}] 1
execute as @a[scores={elhc_book_i_give_books=33}] run give @s enchanted_book[stored_enchantments={"power":5}] 1
execute as @a[scores={elhc_book_i_give_books=34}] run give @s enchanted_book[stored_enchantments={"infinity":1,"unbreaking":3,"power":5}] 1
execute as @a[scores={elhc_book_i_give_books=35}] run give @s enchanted_book[stored_enchantments={"mending":1,"unbreaking":3,"power":5}] 1

scoreboard players reset @a[scores={elhc_book_i_give_books=1..}] elhc_book_i_give_books

#https://www.google.com/search?q=what%27s+the+best+way+in+Minecraft+to+do+a+complicated+menu+with+19+options+in+3-9+categories%3F&sca_esv=06ee3cd583e87b35&rlz=1C1GCEA_enUS1222US1223&sxsrf=AKL5yDjXw6NIjZmsajJQff64oj_g1HyGdA%3A1796253856746&ei=oKgQa4OELeqKptQPuM25iAg&biw=1417&bih=1270&uact=5&oq=what%27s+the+best+way+in+Minecraft+to+do+a+complicated+menu+with+19+options+in+3-9+categories%3F&gs_lp=Egxnd3Mtd2l6LXNlcnAiXHdoYXQncyB0aGUgYmVzdCB3YXkgaW4gTWluZWNyYWZ0IHRvIGRvIGEgY29tcGxpY2F0ZWQgbWVudSB3aXRoIDE5IG9wdGlvbnMgaW4gMy05IGNhdGVnb3JpZXM_SMwgUKUPWLwacAJ4AZABAJgBUaAB0geqAQIxM7gBA8gBAPgBAZgCA6ACSMICChAAGEcY1gQYsAPCAgQQIRgKmAMAiAYBkAYDkgcBM6AH2x2yBwExuAdDwgcDMS4yyAcDgAgB&sclient=gws-wiz-serp