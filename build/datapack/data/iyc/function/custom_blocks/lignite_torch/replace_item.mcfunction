
#> iyc:custom_blocks/lignite_torch/replace_item
#
# @executed	as @e[type=item,tag=iyc.drop,distance=..16]
#
# @within	iyc:custom_blocks/lignite_torch/destroy [ as @e[type=item,tag=iyc.drop,distance=..16] ]
#			iyc:custom_blocks/lignite_wall_torch/foreign_drop
#

# The item destroy found or summoned for this block
tag @s remove iyc.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage iyc:items all.lignite_torch.id
data modify entity @s Item.components set from storage iyc:items all.lignite_torch.components

