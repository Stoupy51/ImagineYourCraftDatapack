
#> iyc:custom_blocks/hops_seeds/replace_item
#
# @executed	as @e[type=item,tag=iyc.drop,distance=..16]
#
# @within	iyc:custom_blocks/hops_seeds/destroy [ as @e[type=item,tag=iyc.drop,distance=..16] ]
#

# The item destroy found or summoned for this block
tag @s remove iyc.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage iyc:items all.hops_seeds.id
data modify entity @s Item.components set from storage iyc:items all.hops_seeds.components

# Check if the seed is fully grown
function iyc:custom_blocks/hops_seeds/is_fully_grown

