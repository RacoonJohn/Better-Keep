
scoreboard players reset @s bk.deaths

data modify storage better_keep:tmp args set from entity @s LastDeathLocation
execute store result storage better_keep:tmp args.x double 0.001 run scoreboard players get @s bk.posX
execute store result storage better_keep:tmp args.y double 0.001 run scoreboard players get @s bk.posY
execute store result storage better_keep:tmp args.z double 0.001 run scoreboard players get @s bk.posZ

# clamp the spawn height into the dimension's build limits (void deaths etc.)
function better_keep:player/on_death/get_min_max_height
execute store result score #y bk.tmp run data get storage better_keep:tmp args.y
execute if score #y bk.tmp < #min_y bk.tmp store result storage better_keep:tmp args.y double 1 run scoreboard players get #min_y bk.tmp
execute if score #y bk.tmp > #max_y bk.tmp store result storage better_keep:tmp args.y double 1 run scoreboard players get #max_y bk.tmp

function better_keep:player/on_death/get_pos with storage better_keep:tmp args

