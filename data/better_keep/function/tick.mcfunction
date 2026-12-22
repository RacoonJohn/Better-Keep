execute store result score #gametime bk.tmp run time query gametime

execute as @a at @s run function better_keep:player/tick

execute store result score #time bk.tmp run time query gametime
scoreboard players operation #time bk.tmp %= #80 bk.tmp
execute if score #time bk.tmp matches 0 as @e[type=item_display,tag=bk.display] run data modify entity @s transformation merge value {left_rotation:[0,0,0,1]}
execute if score #time bk.tmp matches 20 as @e[type=item_display,tag=bk.display] run data modify entity @s transformation merge value {left_rotation:[0,0.7071,0,0.7071]}
execute if score #time bk.tmp matches 40 as @e[type=item_display,tag=bk.display] run data modify entity @s transformation merge value {left_rotation:[0,1,0,0]}
execute if score #time bk.tmp matches 60 as @e[type=item_display,tag=bk.display] run data modify entity @s transformation merge value {left_rotation:[0,-0.7071,0,0.7071]}

kill @e[type=interaction,tag=bk.interact,predicate=!better_keep:have_passenger]
kill @e[type=item_display,tag=bk.display,predicate=!better_keep:have_vehicle]


scoreboard players remove @e[type=item,tag=bk.custom] bk.date 1
kill @e[type=item,tag=bk.custom,scores={bk.date=..0}]
