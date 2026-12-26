
data modify storage better_keep:tmp drop set value []
data modify storage better_keep:tmp drop set from entity @s data.hotbar
execute unless data storage better_keep:tmp drop[0] run return fail

setblock 3000000 0 0 air
setblock 3000000 0 0 yellow_shulker_box

data modify block 3000000 0 0 Items set value []

execute store result score #test bk.tmp if data storage better_keep:tmp drop[{Slot:9b}] unless items entity @p[tag=bk.player] weapon.offhand *

execute if score #test bk.tmp matches 1 run data modify block 3000000 0 0 Items append from storage better_keep:tmp drop[{Slot:9b}]
execute if score #test bk.tmp matches 1 run item replace entity @p[tag=bk.player] weapon.offhand from block 3000000 0 0 container.9
execute if score #test bk.tmp matches 1 run data remove storage better_keep:tmp drop[{Slot:9b}]


execute store result score #count bk.tmp run data get storage better_keep:tmp drop
execute as @p[tag=bk.player] run function better_keep:interact/restitute/fill/loop

execute if data storage better_keep:tmp drop[0] run function better_keep:drop/items
