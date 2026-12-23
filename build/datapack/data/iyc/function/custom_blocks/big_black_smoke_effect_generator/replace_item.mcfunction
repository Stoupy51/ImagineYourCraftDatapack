
#> iyc:custom_blocks/big_black_smoke_effect_generator/replace_item
#
# @executed	as @e[type=item,tag=iyc.drop,distance=..16]
#
# @within	iyc:custom_blocks/big_black_smoke_effect_generator/destroy [ as @e[type=item,tag=iyc.drop,distance=..16] ]
#

# The item destroy found or summoned for this block
tag @s remove iyc.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage iyc:items all.big_black_smoke_effect_generator.id
data modify entity @s Item.components set from storage iyc:items all.big_black_smoke_effect_generator.components

