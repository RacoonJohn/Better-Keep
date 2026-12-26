
data modify storage better_keep:tmp drop set value []
data modify storage better_keep:tmp drop set from entity @s data.armor
execute unless data storage better_keep:tmp drop[0] run return fail


setblock 3000000 0 0 air
setblock 3000000 0 0 yellow_shulker_box
data modify block 3000000 0 0 Items set from storage better_keep:tmp drop


execute unless items entity @p[tag=bk.player] armor.head * if items block 3000000 0 0 container.0 * run data remove storage better_keep:tmp drop[{Slot:0b}]
execute unless items entity @p[tag=bk.player] armor.head * if items block 3000000 0 0 container.0 * run item replace entity @p[tag=bk.player] armor.head from block 3000000 0 0 container.0

execute unless items entity @p[tag=bk.player] armor.chest * if items block 3000000 0 0 container.1 * run data remove storage better_keep:tmp drop[{Slot:1b}]
execute unless items entity @p[tag=bk.player] armor.chest * if items block 3000000 0 0 container.1 * run item replace entity @p[tag=bk.player] armor.chest from block 3000000 0 0 container.1

execute unless items entity @p[tag=bk.player] armor.legs * if items block 3000000 0 0 container.2 * run data remove storage better_keep:tmp drop[{Slot:2b}]
execute unless items entity @p[tag=bk.player] armor.legs * if items block 3000000 0 0 container.2 * run item replace entity @p[tag=bk.player] armor.legs from block 3000000 0 0 container.2

execute unless items entity @p[tag=bk.player] armor.feet * if items block 3000000 0 0 container.3 * run data remove storage better_keep:tmp drop[{Slot:3b}]
execute unless items entity @p[tag=bk.player] armor.feet * if items block 3000000 0 0 container.3 * run item replace entity @p[tag=bk.player] armor.feet from block 3000000 0 0 container.3

execute unless items entity @p[tag=bk.player] weapon.offhand * if items block 3000000 0 0 container.9 * run data remove storage better_keep:tmp drop[{Slot:9b}]
execute unless items entity @p[tag=bk.player] weapon.offhand * if items block 3000000 0 0 container.9 * run item replace entity @p[tag=bk.player] weapon.offhand from block 3000000 0 0 container.9

execute if data storage better_keep:tmp drop[0] run function better_keep:drop/items
