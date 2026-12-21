setblock 3000000 0 0 air
setblock 3000000 0 0 yellow_shulker_box

data modify block 3000000 0 0 Items set from storage better_keep:tmp drop
loot spawn ~ ~ ~ mine 3000000 0 0 stick[custom_data={drop_contents:1b}]

execute store result score #date bk.tmp run time query gametime
scoreboard players add #date bk.tmp 10000

execute if entity @a[tag=bk.player] as @e[type=item,nbt={Age:0s},distance=..1] run data modify entity @s Invulnerable set value 1b
execute if entity @a[tag=bk.player] as @e[type=item,nbt={Age:0s},distance=..1] run data modify entity @s Owner set from storage better_keep:tmp uuid
execute if entity @a[tag=bk.player] run scoreboard players operation @e[type=item,nbt={Age:0s},distance=..1] bk.date = #date bk.tmp
execute if entity @a[tag=bk.player] run tag @e[type=item,nbt={Age:0s},distance=..1] add bk.custom


setblock 3000000 0 0 air
