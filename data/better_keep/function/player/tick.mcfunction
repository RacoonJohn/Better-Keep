
forceload add 3000000 0
gamerule keep_inventory true


execute unless score @s bk.id matches 1.. run function better_keep:player/get_id

execute if score @s bk.deaths matches 1.. run function better_keep:player/on_death/main



data modify storage better_keep:tmp pos set from entity @s Pos
execute store result score @s bk.posX run data get storage better_keep:tmp pos[0] 1000
execute store result score @s bk.posY run data get storage better_keep:tmp pos[1] 1000
execute store result score @s bk.posZ run data get storage better_keep:tmp pos[2] 1000


