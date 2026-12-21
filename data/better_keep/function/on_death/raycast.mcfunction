

scoreboard players remove #count bk.tmp 1
execute if score #count bk.tmp matches ..0 run return run function better_keep:on_death/spawn
execute if block ~ ~ ~ #better_keep:can_spawn_in run return run function better_keep:on_death/spawn
execute if block ~ ~ ~ lava unless block ~ ~1 ~ lava positioned ~ ~0.5 ~ run return run function better_keep:on_death/spawn



execute positioned ~ ~1 ~ run function better_keep:on_death/raycast
