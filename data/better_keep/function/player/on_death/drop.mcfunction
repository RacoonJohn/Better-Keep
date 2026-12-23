tag @a remove bk.player

scoreboard players set #chance bk.tmp 100

data modify storage better_keep:tmp drop set from entity @s Inventory
data remove storage better_keep:tmp drop[{Slot:0b}]
data remove storage better_keep:tmp drop[{Slot:1b}]
data remove storage better_keep:tmp drop[{Slot:2b}]
data remove storage better_keep:tmp drop[{Slot:3b}]
data remove storage better_keep:tmp drop[{Slot:4b}]
data remove storage better_keep:tmp drop[{Slot:5b}]
data remove storage better_keep:tmp drop[{Slot:6b}]
data remove storage better_keep:tmp drop[{Slot:7b}]
data remove storage better_keep:tmp drop[{Slot:8b}]
execute if data storage better_keep:tmp drop[{Slot:27b}] run data modify storage better_keep:tmp drop[{Slot:27b}].Slot set value 0b
execute if data storage better_keep:tmp drop[{Slot:28b}] run data modify storage better_keep:tmp drop[{Slot:28b}].Slot set value 1b
execute if data storage better_keep:tmp drop[{Slot:29b}] run data modify storage better_keep:tmp drop[{Slot:29b}].Slot set value 2b
execute if data storage better_keep:tmp drop[{Slot:30b}] run data modify storage better_keep:tmp drop[{Slot:30b}].Slot set value 3b
execute if data storage better_keep:tmp drop[{Slot:31b}] run data modify storage better_keep:tmp drop[{Slot:31b}].Slot set value 4b
execute if data storage better_keep:tmp drop[{Slot:32b}] run data modify storage better_keep:tmp drop[{Slot:32b}].Slot set value 5b
execute if data storage better_keep:tmp drop[{Slot:33b}] run data modify storage better_keep:tmp drop[{Slot:33b}].Slot set value 6b
execute if data storage better_keep:tmp drop[{Slot:34b}] run data modify storage better_keep:tmp drop[{Slot:34b}].Slot set value 7b
execute if data storage better_keep:tmp drop[{Slot:35b}] run data modify storage better_keep:tmp drop[{Slot:35b}].Slot set value 8b
execute if data storage better_keep:tmp drop[0] run function better_keep:drop/items


data modify storage better_keep:tmp drop set value []
execute if data entity @s Inventory[{Slot:0b}] run data modify storage better_keep:tmp drop append from entity @s Inventory[{Slot:0b}]
execute if data entity @s Inventory[{Slot:1b}] run data modify storage better_keep:tmp drop append from entity @s Inventory[{Slot:1b}]
execute if data entity @s Inventory[{Slot:2b}] run data modify storage better_keep:tmp drop append from entity @s Inventory[{Slot:2b}]
execute if data entity @s Inventory[{Slot:3b}] run data modify storage better_keep:tmp drop append from entity @s Inventory[{Slot:3b}]
execute if data entity @s Inventory[{Slot:4b}] run data modify storage better_keep:tmp drop append from entity @s Inventory[{Slot:4b}]
execute if data entity @s Inventory[{Slot:5b}] run data modify storage better_keep:tmp drop append from entity @s Inventory[{Slot:5b}]
execute if data entity @s Inventory[{Slot:6b}] run data modify storage better_keep:tmp drop append from entity @s Inventory[{Slot:6b}]
execute if data entity @s Inventory[{Slot:7b}] run data modify storage better_keep:tmp drop append from entity @s Inventory[{Slot:7b}]
execute if data entity @s Inventory[{Slot:8b}] run data modify storage better_keep:tmp drop append from entity @s Inventory[{Slot:8b}]
execute if score offhand_hotbar_or_armor bk.settings matches 0 if data entity @s equipment.offhand run data modify storage better_keep:tmp drop append from entity @s equipment.offhand
execute if score offhand_hotbar_or_armor bk.settings matches 0 if data entity @s equipment.offhand run data modify storage better_keep:tmp drop[-1].Slot set value 9b
execute if data storage better_keep:tmp drop[0] run function better_keep:drop/items

data modify storage better_keep:tmp drop set value []
data modify storage better_keep:tmp drop prepend from entity @s equipment.head
data modify storage better_keep:tmp drop[0].Slot set value 0b
data modify storage better_keep:tmp drop prepend from entity @s equipment.chest
data modify storage better_keep:tmp drop[0].Slot set value 1b
data modify storage better_keep:tmp drop prepend from entity @s equipment.legs
data modify storage better_keep:tmp drop[0].Slot set value 2b
data modify storage better_keep:tmp drop prepend from entity @s equipment.feet
data modify storage better_keep:tmp drop[0].Slot set value 3b
execute if score offhand_hotbar_or_armor bk.settings matches 1 if data entity @s equipment.offhand run data modify storage better_keep:tmp drop append from entity @s equipment.offhand
execute if score offhand_hotbar_or_armor bk.settings matches 1 if data entity @s equipment.offhand run data modify storage better_keep:tmp drop[-1].Slot set value 9b
execute if data storage better_keep:tmp drop[0] run function better_keep:drop/items

execute if score drop_head bk.settings matches 1 run loot spawn ~ ~ ~ loot better_keep:player_head

clear @s

execute store result score #xp bk.tmp run xp query @s levels
scoreboard players operation #xp bk.tmp *= #7 bk.tmp
scoreboard players operation #xp bk.tmp < max_xp_back bk.settings
execute summon experience_orb run function better_keep:player/on_death/drop_xp

xp set @s 0 levels
xp set @s 0 points
