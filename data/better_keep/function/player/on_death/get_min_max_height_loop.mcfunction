setblock ~ ~ ~ air
execute store success score #test bk.tmp if block ~ ~ ~ air
execute if score #test bk.tmp matches 1 unless score #min_y bk.tmp matches -2147483648..2147483647 run scoreboard players operation #min_y bk.tmp = #y bk.tmp
execute if score #test bk.tmp matches 0 if score #min_y bk.tmp matches -2147483648..2147483647 run return run scoreboard players operation #max_y bk.tmp = #y bk.tmp

execute if score #y bk.tmp matches 2048.. run return fail

scoreboard players add #y bk.tmp 32

execute positioned ~ ~32 ~ run function better_keep:player/on_death/get_min_max_height_loop


