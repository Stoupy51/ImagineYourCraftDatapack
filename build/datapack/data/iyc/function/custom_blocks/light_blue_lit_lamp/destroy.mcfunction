
#> iyc:custom_blocks/light_blue_lit_lamp/destroy
#
# @executed	at @s
#
# @within	iyc:custom_blocks/no_block_below
#			iyc:custom_blocks/_groups/minecraft_light
#

# Check if the player has silk touch in mainhand
scoreboard players set #is_silk_touch iyc.data 0
execute as @p[distance=..10,gamemode=!spectator] if data entity @s SelectedItem.components."minecraft:enchantments"."minecraft:silk_touch" run scoreboard players set #is_silk_touch iyc.data 1

# Decrease count scores
scoreboard players remove #total_custom_blocks iyc.data 1
scoreboard players remove #total_vanilla_light iyc.data 1
scoreboard players remove #total_light_blue_lit_lamp iyc.data 1

# Kill the custom block entity
kill @s

# Break feedback, the item, and the interaction gone
particle minecraft:item{item:{id:"minecraft:furnace",components:{"minecraft:item_model":"iyc:light_blue_lit_lamp"}}} ~ ~ ~ 0.25 0.25 0.25 0.1 30
playsound minecraft:block.wood.break block @a ~ ~ ~ 1.0
execute unless score #no_drop iyc.data matches 1 run summon item ~ ~ ~ {Item:{id:"minecraft:stone"},Tags:["iyc.drop"]}
execute as @e[type=item,tag=iyc.drop,distance=..0.01] run function iyc:custom_blocks/light_blue_lit_lamp/replace_item
execute positioned ~ ~-0.5 ~ run kill @e[type=interaction,tag=iyc.interaction,distance=..0.01]

