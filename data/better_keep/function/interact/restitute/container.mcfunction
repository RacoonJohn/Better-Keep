
data modify storage better_keep:tmp drop set value []
data modify storage better_keep:tmp drop set from entity @s data.Items
execute unless data storage better_keep:tmp drop[0] run return fail

setblock 3000000 0 0 air
setblock 3000000 0 0 yellow_shulker_box

execute store result score #count bk.tmp run data get storage better_keep:tmp drop
execute as @p[tag=bk.player] run function better_keep:interact/restitute/fill/loop

execute if data storage better_keep:tmp drop[0] run function better_keep:drop/items
