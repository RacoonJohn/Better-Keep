
data modify storage better_keep:tmp drop set value []
execute if score drop_head bk.settings matches 1 on passengers run data modify storage better_keep:tmp drop append from entity @s item
execute if data storage better_keep:tmp drop[0] run function better_keep:drop/items

function better_keep:interact/restitute/armor

function better_keep:interact/restitute/hotbar

function better_keep:interact/restitute/container

