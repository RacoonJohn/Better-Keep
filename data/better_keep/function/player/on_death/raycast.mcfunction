

scoreboard players remove #count bk.tmp 1
execute if block ~ ~ ~ lava unless block ~ ~1 ~ lava positioned ~ ~0.5 ~ run return run function better_keep:player/on_death/spawn



execute positioned ~ ~1 ~ run function better_keep:player/on_death/raycast
