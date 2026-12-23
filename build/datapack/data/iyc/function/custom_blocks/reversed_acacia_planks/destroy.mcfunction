
#> iyc:custom_blocks/reversed_acacia_planks/destroy
#
# @executed	at @s
#
# @within	iyc:custom_blocks/no_block_below
#			iyc:custom_blocks/_groups/minecraft_acacia_planks
#

# Replace the item with the custom one
function iyc:custom_blocks/_drop/find {host:"minecraft:acacia_planks"}
execute as @e[type=item,tag=iyc.drop,distance=..16] run function iyc:custom_blocks/reversed_acacia_planks/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks iyc.data 1
scoreboard players remove #total_vanilla_acacia_planks iyc.data 1
scoreboard players remove #total_reversed_acacia_planks iyc.data 1

# Kill the custom block entity
kill @s

