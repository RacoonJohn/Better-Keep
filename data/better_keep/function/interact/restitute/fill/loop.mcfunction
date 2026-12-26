data modify block 3000000 0 0 Items append from storage better_keep:tmp drop[0]
data modify block 3000000 0 0 Items[].Slot set value 0b

execute unless function better_keep:interact/restitute/fill/slots run return fail



scoreboard players remove #count bk.tmp 1

data remove storage better_keep:tmp drop[0]

execute if score #count bk.tmp matches 1.. run function better_keep:interact/restitute/fill/loop

