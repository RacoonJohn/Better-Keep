# runs at the receiving position

scoreboard players set #chance bk.tmp 100
data modify storage better_keep:tmp drop set value []
execute if score drop_head bk.settings matches 1 on passengers run data modify storage better_keep:tmp drop append from entity @s item
execute if data storage better_keep:tmp drop[0] run function better_keep:drop/items

scoreboard players operation #chance bk.tmp = item_back_chance_percent bk.settings
data remove storage better_keep:tmp drop
data modify storage better_keep:tmp drop set from entity @s data.Items
execute if data storage better_keep:tmp drop[0] run function better_keep:drop/items


scoreboard players operation #chance bk.tmp = hotbar_back_chance_percent bk.settings
data remove storage better_keep:tmp drop
data modify storage better_keep:tmp drop set from entity @s data.hotbar
execute if data storage better_keep:tmp drop[0] run function better_keep:drop/items

scoreboard players operation #chance bk.tmp = armor_back_chance_percent bk.settings
data remove storage better_keep:tmp drop
data modify storage better_keep:tmp drop set from entity @s data.armor
execute if data storage better_keep:tmp drop[0] run function better_keep:drop/items

data remove storage better_keep:tmp drop


scoreboard players operation #rem bk.tmp = @s bk.xp
execute store result storage better_keep:tmp args.x int 1 run scoreboard players operation #rem bk.tmp < max_xp_back bk.settings
function better_keep:drop/xp with storage better_keep:tmp
scoreboard players reset #rem bk.tmp

