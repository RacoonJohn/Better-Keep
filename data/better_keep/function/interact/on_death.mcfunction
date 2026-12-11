say on_death

# runs as the dead player, at their death position
scoreboard players set @s bk.deaths 0
scoreboard players add #counter bk.id 1
execute store result score #y bk.tmp run data get entity @s Pos[1]


data modify storage better_keep:tmp args set from entity @s LastDeathLocation
data modify storage better_keep:tmp args.x set from storage better_keep:tmp args.pos[0]
data modify storage better_keep:tmp args.y set from storage better_keep:tmp args.pos[1]
data modify storage better_keep:tmp args.z set from storage better_keep:tmp args.pos[2]
function better_keep:on_death/get_pos with storage better_keep:tmp args

