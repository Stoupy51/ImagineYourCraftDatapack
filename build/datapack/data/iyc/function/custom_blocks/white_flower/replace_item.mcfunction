
#> iyc:custom_blocks/white_flower/replace_item
#
# @executed	as @e[type=item,tag=iyc.drop,distance=..16]
#
# @within	iyc:custom_blocks/white_flower/destroy [ as @e[type=item,tag=iyc.drop,distance=..16] ]
#			iyc:custom_blocks/white_flower/foreign_drop
#

# The item destroy found or summoned for this block
tag @s remove iyc.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage iyc:items all.white_flower.id
data modify entity @s Item.components set from storage iyc:items all.white_flower.components

