
#> iyc:custom_blocks/cobblestone_little_table/replace_item
#
# @executed	as @e[type=item,tag=iyc.drop,distance=..0.01]
#
# @within	iyc:custom_blocks/cobblestone_little_table/destroy [ as @e[type=item,tag=iyc.drop,distance=..0.01] ]
#

# The item destroy found or summoned for this block
tag @s remove iyc.drop

# Make it the custom item
loot replace entity @s contents loot iyc:i/cobblestone_little_table

