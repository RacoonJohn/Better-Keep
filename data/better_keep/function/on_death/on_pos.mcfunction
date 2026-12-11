# runs as the dead player, at their death position

# drop stuff if the player don't have recovery compass
execute unless items entity @s container.* recovery_compass unless items entity @s weapon.offhand recovery_compass unless items entity @s player.crafting.* recovery_compass unless items entity @s player.cursor recovery_compass unless items entity @s armor.* recovery_compass run return run function better_keep:on_death/drop



# clamp the spawn height into the dimension's build limits (void deaths etc.)
function better_keep:on_death/get_min_max_height
execute store result score #y bk.tmp run data get storage better_keep:tmp args.y
execute if score #y bk.tmp < #min_y bk.tmp store result storage better_keep:tmp args.y double 1 run scoreboard players get #min_y bk.tmp
execute if score #y bk.tmp > #max_y bk.tmp store result storage better_keep:tmp args.y double 1 run scoreboard players get #max_y bk.tmp
function better_keep:on_death/spawn with storage better_keep:tmp args
