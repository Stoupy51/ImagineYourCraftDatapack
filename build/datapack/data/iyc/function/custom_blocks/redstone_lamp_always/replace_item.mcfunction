
#> iyc:custom_blocks/redstone_lamp_always/replace_item
#
# @executed	as @e[type=item,tag=iyc.drop,distance=..16]
#
# @within	iyc:custom_blocks/redstone_lamp_always/destroy [ as @e[type=item,tag=iyc.drop,distance=..16] ]
#

# The item destroy found or summoned for this block
tag @s remove iyc.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage iyc:items all.redstone_lamp_always.id
data modify entity @s Item.components set from storage iyc:items all.redstone_lamp_always.components

