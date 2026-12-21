# runs as the dead player, at their death position

# drop stuff if the player don't have recovery compass
execute unless items entity @s container.* recovery_compass unless items entity @s weapon.offhand recovery_compass unless items entity @s player.crafting.* recovery_compass unless items entity @s player.cursor recovery_compass unless items entity @s armor.* recovery_compass run return run function better_keep:player/on_death/drop

scoreboard players operation #count bk.tmp = #max_y bk.tmp
scoreboard players operation #count bk.tmp -= #min_y bk.tmp
execute if block ~ ~ ~ lava align y run return run function better_keep:player/on_death/raycast

function better_keep:player/on_death/spawn
