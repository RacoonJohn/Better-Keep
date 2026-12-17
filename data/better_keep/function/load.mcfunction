gamerule keep_inventory true
forceload add 3000000 0

scoreboard objectives add bk.deaths deathCount
scoreboard objectives add bk.id dummy
scoreboard objectives add bk.owner dummy
scoreboard objectives add bk.xp dummy
scoreboard objectives add bk.tmp dummy
scoreboard players set #7 bk.tmp 7
scoreboard players set #10 bk.tmp 10
scoreboard players set #4 bk.tmp 4
scoreboard players set #80 bk.tmp 80

scoreboard objectives add bk.settings dummy
execute unless score max_xp_back bk.settings matches 0.. run scoreboard players set max_xp_back bk.settings 100
execute unless score item_back_chance_percent bk.settings matches 0.. run scoreboard players set item_back_chance_percent bk.settings 100
execute unless score item_keep_chance_percent bk.settings matches 0.. run scoreboard players set item_keep_chance_percent bk.settings 0
execute unless score hotbar_back_chance_percent bk.settings matches 0.. run scoreboard players set hotbar_back_chance_percent bk.settings 100
execute unless score hotbar_keep_chance_percent bk.settings matches 0.. run scoreboard players set hotbar_keep_chance_percent bk.settings 100
execute unless score armor_back_chance_percent bk.settings matches 0.. run scoreboard players set armor_back_chance_percent bk.settings 100
execute unless score armor_keep_chance_percent bk.settings matches 0.. run scoreboard players set armor_keep_chance_percent bk.settings 100

execute unless score offhand_hotbar_or_armor bk.settings matches 0.. run scoreboard players set offhand_hotbar_or_armor bk.settings 0
execute unless score drop_head bk.settings matches 0.. run scoreboard players set drop_head bk.settings 0
