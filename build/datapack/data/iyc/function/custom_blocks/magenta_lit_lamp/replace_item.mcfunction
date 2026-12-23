
#> iyc:custom_blocks/magenta_lit_lamp/replace_item
#
# @executed	as @e[type=item,tag=iyc.drop,distance=..0.01]
#
# @within	iyc:custom_blocks/magenta_lit_lamp/destroy [ as @e[type=item,tag=iyc.drop,distance=..0.01] ]
#

# The item destroy found or summoned for this block
tag @s remove iyc.drop

# If silk touch applied
execute if score #is_silk_touch iyc.data matches 1 run data modify entity @s Item.id set from storage iyc:items all.magenta_lit_lamp.id
execute if score #is_silk_touch iyc.data matches 1 run data modify entity @s Item.components set from storage iyc:items all.magenta_lit_lamp.components

# Else, no silk touch
execute if score #is_silk_touch iyc.data matches 0 run data modify entity @s Item.id set from storage iyc:items all.magenta_lamp.id
execute if score #is_silk_touch iyc.data matches 0 run data modify entity @s Item.components set from storage iyc:items all.magenta_lamp.components

