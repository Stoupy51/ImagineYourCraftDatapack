
#> iyc:custom_blocks/massive_obsidian_block/replace_item
#
# @executed	as @e[type=item,tag=iyc.drop,distance=..16]
#
# @within	iyc:custom_blocks/massive_obsidian_block/destroy [ as @e[type=item,tag=iyc.drop,distance=..16] ]
#

# The item destroy found or summoned for this block
tag @s remove iyc.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage iyc:items all.massive_obsidian_block.id
data modify entity @s Item.components set from storage iyc:items all.massive_obsidian_block.components

