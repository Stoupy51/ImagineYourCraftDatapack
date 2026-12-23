
#> iyc:custom_blocks/oak_plank_wall/replace_item
#
# @executed	as @e[type=item,tag=iyc.drop,distance=..16]
#
# @within	iyc:custom_blocks/oak_plank_wall/destroy [ as @e[type=item,tag=iyc.drop,distance=..16] ]
#

# The item destroy found or summoned for this block
tag @s remove iyc.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage iyc:items all.oak_plank_wall.id
data modify entity @s Item.components set from storage iyc:items all.oak_plank_wall.components

