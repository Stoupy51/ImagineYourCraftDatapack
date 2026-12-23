
#> iyc:custom_blocks/transparent_light_block/destroy
#
# @executed	at @s
#
# @within	iyc:custom_blocks/no_block_below
#			iyc:custom_blocks/_groups/minecraft_light
#

# Decrease count scores
scoreboard players remove #total_custom_blocks iyc.data 1
scoreboard players remove #total_vanilla_light iyc.data 1
scoreboard players remove #total_transparent_light_block iyc.data 1

# Kill the custom block entity
kill @s

# Break feedback, the item, and the interaction gone
particle minecraft:item{item:{id:"minecraft:furnace",components:{"minecraft:item_model":"iyc:transparent_light_block"}}} ~ ~ ~ 0.25 0.25 0.25 0.1 30
playsound minecraft:block.glass.break block @a ~ ~ ~ 1.0
execute unless score #no_drop iyc.data matches 1 run summon item ~ ~ ~ {Item:{id:"minecraft:stone"},Tags:["iyc.drop"]}
execute as @e[type=item,tag=iyc.drop,distance=..0.01] run function iyc:custom_blocks/transparent_light_block/replace_item
execute positioned ~ ~-0.5 ~ run kill @e[type=interaction,tag=iyc.interaction,distance=..0.01]

