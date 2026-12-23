
#> iyc:custom_blocks/stone_wall/destroy
#
# @executed	at @s
#
# @within	iyc:custom_blocks/no_block_below
#			iyc:custom_blocks/_groups/minecraft_cobblestone_wall
#

# Replace the item with the custom one
function iyc:custom_blocks/_drop/find {host:"minecraft:cobblestone_wall"}
execute as @e[type=item,tag=iyc.drop,distance=..16] run function iyc:custom_blocks/stone_wall/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks iyc.data 1
scoreboard players remove #total_vanilla_cobblestone_wall iyc.data 1
scoreboard players remove #total_stone_wall iyc.data 1

# Kill the custom block entity
kill @s

