
#> iyc:custom_blocks/nuclear_bomb/destroy
#
# @executed	at @s
#
# @within	iyc:custom_blocks/no_block_below
#			iyc:custom_blocks/_groups/minecraft_tnt
#

# Replace the item with the custom one
function iyc:custom_blocks/_drop/find {host:"minecraft:tnt"}
execute as @e[type=item,tag=iyc.drop,distance=..16] run function iyc:custom_blocks/nuclear_bomb/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks iyc.data 1
scoreboard players remove #total_vanilla_tnt iyc.data 1
scoreboard players remove #total_nuclear_bomb iyc.data 1

# Kill the custom block entity
kill @s

execute as @e[type=tnt,distance=..1,tag=!iyc.bomb] run function iyc:bomb/prime

