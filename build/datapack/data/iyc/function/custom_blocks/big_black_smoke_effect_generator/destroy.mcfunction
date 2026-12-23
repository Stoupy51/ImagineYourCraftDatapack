
#> iyc:custom_blocks/big_black_smoke_effect_generator/destroy
#
# @executed	at @s
#
# @within	iyc:custom_blocks/no_block_below
#			iyc:custom_blocks/_groups/minecraft_cobblestone
#

# Replace the item with the custom one
function iyc:custom_blocks/_drop/find {host:"minecraft:cobblestone"}
execute as @e[type=item,tag=iyc.drop,distance=..16] run function iyc:custom_blocks/big_black_smoke_effect_generator/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks iyc.data 1
scoreboard players remove #total_vanilla_cobblestone iyc.data 1
scoreboard players remove #total_big_black_smoke_effect_generator iyc.data 1

# Kill the custom block entity
kill @s

# Decrease the number of entities with second tag
scoreboard players remove #second_entities iyc.data 1

