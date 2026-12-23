
#> iyc:custom_blocks/redstone_lamp_always/destroy
#
# @executed	at @s
#
# @within	iyc:custom_blocks/no_block_below
#			iyc:custom_blocks/_groups/minecraft_ochre_froglight
#

# Replace the item with the custom one
function iyc:custom_blocks/_drop/find {host:"minecraft:ochre_froglight"}
execute as @e[type=item,tag=iyc.drop,distance=..16] run function iyc:custom_blocks/redstone_lamp_always/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks iyc.data 1
scoreboard players remove #total_vanilla_ochre_froglight iyc.data 1
scoreboard players remove #total_redstone_lamp_always iyc.data 1

# Kill the custom block entity
kill @s

