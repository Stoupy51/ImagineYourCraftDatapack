
#> iyc:custom_blocks/cobblestone_high_stool/destroy
#
# @executed	at @s
#
# @within	iyc:custom_blocks/no_block_below
#			iyc:custom_blocks/_groups/minecraft_barrier
#

# Decrease count scores
scoreboard players remove #total_custom_blocks iyc.data 1
scoreboard players remove #total_vanilla_barrier iyc.data 1
scoreboard players remove #total_cobblestone_high_stool iyc.data 1

# Kill the custom block entity
kill @s

# Break feedback, the item, and the interaction gone
particle minecraft:item{item:{id:"minecraft:furnace",components:{"minecraft:item_model":"iyc:cobblestone_high_stool"}}} ~ ~ ~ 0.25 0.25 0.25 0.1 30
playsound minecraft:block.stone.break block @a ~ ~ ~ 1.0
execute unless score #no_drop iyc.data matches 1 run summon item ~ ~ ~ {Item:{id:"minecraft:stone"},Tags:["iyc.drop"]}
execute as @e[type=item,tag=iyc.drop,distance=..0.01] run function iyc:custom_blocks/cobblestone_high_stool/replace_item
execute positioned ~ ~-0.5 ~ run kill @e[type=interaction,tag=iyc.interaction,distance=..0.01]
kill @e[type=item_display,tag=iyc.seat,distance=..0.6]

