
forceload add 3000000 0
setblock 3000000 0 0 air
setblock 3000000 0 0 yellow_shulker_box

data modify block 3000000 0 0 Items set from storage better_keep:tmp drop
loot spawn ~ ~ ~ mine 3000000 0 0 stick[custom_data={drop_contents:1b}]

execute as @e[type=item,nbt={Age:0s},distance=..1] unless predicate better_keep:chance run kill @s
execute as @e[type=item,nbt={Age:0s},distance=..1] run data modify entity @s Invulnerable set value 1b


setblock 3000000 0 0 air
