
#> iyc:custom_blocks/light_blue_cloud/replace_item
#
# @executed	as @e[type=item,tag=iyc.drop,distance=..0.01]
#
# @within	iyc:custom_blocks/light_blue_cloud/destroy [ as @e[type=item,tag=iyc.drop,distance=..0.01] ]
#

# The item destroy found or summoned for this block
tag @s remove iyc.drop

# Make it the custom item
loot replace entity @s contents loot iyc:i/light_blue_cloud

