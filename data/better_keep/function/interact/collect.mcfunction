
execute on attacker run tag @s add bk.player
execute unless entity @a[tag=bk.player] on target run tag @s add bk.player

execute unless entity @a[tag=bk.player] run return fail

# runs as the interaction, at its position, when interacted

# deliver to the player who took the head (nearest player)
execute at @p[tag=bk.player] run function better_keep:interact/deliver

execute on passengers run kill @s
kill @s

tag @a remove bk.player

