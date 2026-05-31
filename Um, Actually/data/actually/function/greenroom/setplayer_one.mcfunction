# don't set same player twice
execute if entity @p[distance=1..,tag=player_1] run return fail 

# add player 1
tag @a remove player_1
tag @p[distance=1..] add player_1
tag @p[distance=1..] remove player_2
tag @p[distance=1..] remove player_3

# visual
tellraw @a [{"color":"white","text":"Set "},s{"bold":true,"color":"gold","selector":"@p[distance=1..]"},{"color":"white","text":" as Player "},{"color":"gold","text":"One"},{"color":"white","text":"!"}]
execute as @a run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 100