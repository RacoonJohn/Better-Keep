

forceload add 3000000 0

scoreboard players reset #min_y bk.tmp
scoreboard players reset #max_y bk.tmp

scoreboard players set #y bk.tmp -2048

execute positioned 3000000 -2048 0 run function better_keep:player/on_death/get_min_max_height_loop

scoreboard players remove #max_y bk.tmp 32
