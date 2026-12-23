
#> iyc:custom_blocks/transparent_light_block/replace_item
#
# @executed	as @e[type=item,tag=iyc.drop,distance=..0.01]
#
# @within	iyc:custom_blocks/transparent_light_block/destroy [ as @e[type=item,tag=iyc.drop,distance=..0.01] ]
#

# The item destroy found or summoned for this block
tag @s remove iyc.drop

# Make it the custom item
loot replace entity @s contents loot iyc:i/transparent_light_block

