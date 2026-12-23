
#> iyc:custom_blocks/light_blue_iron_fence/destroy
#
# @executed	at @s
#
# @within	iyc:custom_blocks/no_block_below
#			iyc:custom_blocks/_groups/minecraft_nether_brick_fence
#

# Replace the item with the custom one
function iyc:custom_blocks/_drop/find {host:"minecraft:nether_brick_fence"}
execute as @e[type=item,tag=iyc.drop,distance=..16] run function iyc:custom_blocks/light_blue_iron_fence/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks iyc.data 1
scoreboard players remove #total_vanilla_nether_brick_fence iyc.data 1
scoreboard players remove #total_light_blue_iron_fence iyc.data 1

# Kill the custom block entity
kill @s

