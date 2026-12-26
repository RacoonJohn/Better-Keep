# runs as the interaction, when interacted



# deliver to the owner
execute unless score restitute_items bk.settings matches 1 at @p[tag=bk.player] run function better_keep:interact/deliver
execute if score restitute_items bk.settings matches 1 at @p[tag=bk.player] run function better_keep:interact/restitute

execute on passengers run kill @s
kill @s

