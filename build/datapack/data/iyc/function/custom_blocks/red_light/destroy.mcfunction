
#> iyc:custom_blocks/red_light/destroy
#
# @executed	at @s
#
# @within	iyc:custom_blocks/no_block_below
#			iyc:custom_blocks/_groups/minecraft_redstone_lamp
#

# Replace the item with the custom one
function iyc:custom_blocks/_drop/find {host:"minecraft:redstone_lamp"}
execute as @e[type=item,tag=iyc.drop,distance=..16] run function iyc:custom_blocks/red_light/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks iyc.data 1
scoreboard players remove #total_vanilla_redstone_lamp iyc.data 1
scoreboard players remove #total_red_light iyc.data 1

# Kill the custom block entity
kill @s

