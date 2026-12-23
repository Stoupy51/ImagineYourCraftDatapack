
#> iyc:custom_blocks/stonebrick_campfire/replace_item
#
# @executed	as @e[type=item,tag=iyc.drop,distance=..16]
#
# @within	iyc:custom_blocks/stonebrick_campfire/destroy [ as @e[type=item,tag=iyc.drop,distance=..16] ]
#			iyc:custom_blocks/stonebrick_campfire/foreign_drop
#

# The item destroy found or summoned for this block
tag @s remove iyc.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage iyc:items all.stonebrick_campfire.id
data modify entity @s Item.components set from storage iyc:items all.stonebrick_campfire.components

