# runs as the interaction, at its position, when interacted

# deliver to the player who took the head (nearest player)
execute at @p[tag=bk.player] run function better_keep:interact/deliver

execute on passengers run kill @s
kill @s

