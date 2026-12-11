# an experience orb's Value is a short (max 32767), so big amounts are split into several orbs
scoreboard players set #chunk bk.tmp 32767
execute if score #rem bk.tmp matches ..32767 run scoreboard players operation #chunk bk.tmp = #rem bk.tmp
execute store result storage better_keep:tmp xp.value int 1 run scoreboard players get #chunk bk.tmp
function better_keep:drop/xp with storage better_keep:tmp xp
scoreboard players operation #rem bk.tmp -= #chunk bk.tmp
execute if score #rem bk.tmp matches 1.. run function better_keep:drop/xp_loop
