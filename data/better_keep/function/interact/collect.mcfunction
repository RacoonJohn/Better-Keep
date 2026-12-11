
execute on attacker run tag @s add bk.player
execute unless entity @a[tag=bk.player] on target run tag @s add bk.player

execute unless entity @a[tag=bk.player] run return fail

# runs as the armor stand, at its position, once the head has been taken
scoreboard players operation #rem bk.tmp = @s bk.xp

# deliver to the player who took the head (nearest player); if nobody is near, drop in place
execute if entity @p[tag=bk.player] at @p[tag=bk.player] run function better_keep:interact/deliver
execute unless entity @p[tag=bk.player] run function better_keep:interact/deliver

data remove storage better_keep:tmp drop
data remove storage better_keep:tmp xp
scoreboard players set #rem bk.tmp 0

execute on passengers run kill @s
kill @s

tag @a remove bk.player

