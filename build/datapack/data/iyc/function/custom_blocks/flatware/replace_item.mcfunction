
#> iyc:custom_blocks/flatware/replace_item
#
# @executed	as @e[type=item,tag=iyc.drop,distance=..16]
#
# @within	iyc:custom_blocks/flatware/destroy [ as @e[type=item,tag=iyc.drop,distance=..16] ]
#			iyc:custom_blocks/flatware/foreign_drop
#

# The item destroy found or summoned for this block
tag @s remove iyc.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage iyc:items all.flatware.id
data modify entity @s Item.components set from storage iyc:items all.flatware.components

