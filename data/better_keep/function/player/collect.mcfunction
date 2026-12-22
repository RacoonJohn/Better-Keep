advancement revoke @s only better_keep:interact_with_grave

data modify storage better_keep:tmp uuid set from entity @s UUID

tag @a remove bk.player

tag @s add bk.player
scoreboard players operation #search bk.owner = @s bk.id
execute at @s as @e[type=interaction,tag=bk.interact,distance=..16,predicate=better_keep:owner] run function better_keep:interact/collect

tag @s remove bk.player
