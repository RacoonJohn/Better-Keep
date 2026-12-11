# runs as the dead player, at the (clamped) spawn position
#$summon armor_stand ~ $(y) ~ {Invisible:1b,NoGravity:1b,DisabledSlots:4140847,Invulnerable:1b,Silent:1b,Tags:["bk.stand","bk.new"],equipment:{head:{id:"minecraft:player_head",count:1}},data:{Items:[]}}

$summon interaction ~ $(y) ~ {width:0.8,height:0.8,Tags:["bk.new","bk.interact"],Passengers:[{id:"item_display",transformation:{translation:[0,-0.2,0],scale:[0.8,0.8,0.8],left_rotation:[0,0,0,1],right_rotation:[0,0,0,1]},interpolation_duration:20,Tags:["bk.new","bk.display"]}]}

# put the dead player's skin on the head
loot replace entity @e[type=item_display,tag=bk.new,limit=1] container.0 loot better_keep:player_head

# link both entities with the same id; stand remembers 7 x death level
scoreboard players operation @e[tag=bk.new] bk.id = #counter bk.id
execute store result score @e[type=interaction,tag=bk.new,limit=1] bk.xp run experience query @s levels
scoreboard players operation @e[type=interaction,tag=bk.new,limit=1] bk.xp *= #7 bk.tmp

# reset the player's experience (keep_inventory would otherwise keep it)
experience set @s 0 levels
experience set @s 0 points

#remove on recovery compass to the player
clear @s recovery_compass 1

# copy inventory slots 9-35 (-> chest slots 0-26) and clear them from the player
forceload add 3000000 0
setblock 3000000 0 0 yellow_shulker_box

scoreboard players operation #chance bk.tmp = item_keep_chance_percent bk.settings
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.0 from entity @s container.9
execute if score #test bk.tmp matches 0 run item replace entity @s container.9 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.1 from entity @s container.10
execute if score #test bk.tmp matches 0 run item replace entity @s container.10 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.2 from entity @s container.11
execute if score #test bk.tmp matches 0 run item replace entity @s container.11 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.3 from entity @s container.12
execute if score #test bk.tmp matches 0 run item replace entity @s container.12 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.4 from entity @s container.13
execute if score #test bk.tmp matches 0 run item replace entity @s container.13 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.5 from entity @s container.14
execute if score #test bk.tmp matches 0 run item replace entity @s container.14 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.6 from entity @s container.15
execute if score #test bk.tmp matches 0 run item replace entity @s container.15 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.7 from entity @s container.16
execute if score #test bk.tmp matches 0 run item replace entity @s container.16 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.8 from entity @s container.17
execute if score #test bk.tmp matches 0 run item replace entity @s container.17 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.9 from entity @s container.18
execute if score #test bk.tmp matches 0 run item replace entity @s container.18 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.10 from entity @s container.19
execute if score #test bk.tmp matches 0 run item replace entity @s container.19 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.11 from entity @s container.20
execute if score #test bk.tmp matches 0 run item replace entity @s container.20 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.12 from entity @s container.21
execute if score #test bk.tmp matches 0 run item replace entity @s container.21 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.13 from entity @s container.22
execute if score #test bk.tmp matches 0 run item replace entity @s container.22 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.14 from entity @s container.23
execute if score #test bk.tmp matches 0 run item replace entity @s container.23 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.15 from entity @s container.24
execute if score #test bk.tmp matches 0 run item replace entity @s container.24 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.16 from entity @s container.25
execute if score #test bk.tmp matches 0 run item replace entity @s container.25 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.17 from entity @s container.26
execute if score #test bk.tmp matches 0 run item replace entity @s container.26 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.18 from entity @s container.27
execute if score #test bk.tmp matches 0 run item replace entity @s container.27 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.19 from entity @s container.28
execute if score #test bk.tmp matches 0 run item replace entity @s container.28 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.20 from entity @s container.29
execute if score #test bk.tmp matches 0 run item replace entity @s container.29 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.21 from entity @s container.30
execute if score #test bk.tmp matches 0 run item replace entity @s container.30 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.22 from entity @s container.31
execute if score #test bk.tmp matches 0 run item replace entity @s container.31 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.23 from entity @s container.32
execute if score #test bk.tmp matches 0 run item replace entity @s container.32 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.24 from entity @s container.33
execute if score #test bk.tmp matches 0 run item replace entity @s container.33 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.25 from entity @s container.34
execute if score #test bk.tmp matches 0 run item replace entity @s container.34 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.26 from entity @s container.35
execute if score #test bk.tmp matches 0 run item replace entity @s container.35 with air
data modify entity @e[type=interaction,tag=bk.new,limit=1] data.Items set from block 3000000 0 0 Items


data modify block 3000000 0 0 Items set value []
scoreboard players operation #chance bk.tmp = hotbar_keep_chance_percent bk.settings
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.0 from entity @s container.0
execute if score #test bk.tmp matches 0 run item replace entity @s container.0 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.1 from entity @s container.1
execute if score #test bk.tmp matches 0 run item replace entity @s container.1 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.2 from entity @s container.2
execute if score #test bk.tmp matches 0 run item replace entity @s container.2 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.3 from entity @s container.3
execute if score #test bk.tmp matches 0 run item replace entity @s container.3 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.4 from entity @s container.4
execute if score #test bk.tmp matches 0 run item replace entity @s container.4 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.5 from entity @s container.5
execute if score #test bk.tmp matches 0 run item replace entity @s container.5 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.6 from entity @s container.6
execute if score #test bk.tmp matches 0 run item replace entity @s container.6 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.7 from entity @s container.7
execute if score #test bk.tmp matches 0 run item replace entity @s container.7 with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.8 from entity @s container.8
execute if score #test bk.tmp matches 0 run item replace entity @s container.8 with air
execute if score offhand_hotbar_or_armor bk.settings matches 0 store result score #test bk.tmp if predicate better_keep:chance
execute if score offhand_hotbar_or_armor bk.settings matches 0 if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.9 from entity @s weapon.offhand
execute if score offhand_hotbar_or_armor bk.settings matches 0 if score #test bk.tmp matches 0 run item replace entity @s weapon.offhand with air
data modify entity @e[type=interaction,tag=bk.new,limit=1] data.hotbar set from block 3000000 0 0 Items


data modify block 3000000 0 0 Items set value []
scoreboard players operation #chance bk.tmp = armor_keep_chance_percent bk.settings
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.0 from entity @s armor.head
execute if score #test bk.tmp matches 0 run item replace entity @s armor.head with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.1 from entity @s armor.chest
execute if score #test bk.tmp matches 0 run item replace entity @s armor.chest with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.2 from entity @s armor.legs
execute if score #test bk.tmp matches 0 run item replace entity @s armor.legs with air
execute store result score #test bk.tmp if predicate better_keep:chance
execute if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.3 from entity @s armor.feet
execute if score #test bk.tmp matches 0 run item replace entity @s armor.feet with air
execute if score offhand_hotbar_or_armor bk.settings matches 1 store result score #test bk.tmp if predicate better_keep:chance
execute if score offhand_hotbar_or_armor bk.settings matches 1 if score #test bk.tmp matches 0 run item replace block 3000000 0 0 container.9 from entity @s weapon.offhand
execute if score offhand_hotbar_or_armor bk.settings matches 1 if score #test bk.tmp matches 0 run item replace entity @s weapon.offhand with air
data modify entity @e[type=interaction,tag=bk.new,limit=1] data.armor set from block 3000000 0 0 Items


setblock 3000000 0 0 air

tag @e[tag=bk.new] remove bk.new
