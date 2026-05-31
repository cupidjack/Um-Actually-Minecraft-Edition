# don't set same player twice
execute if entity @p[distance=1..,tag=player_3] run return fail 

# add player 2
tag @a remove player_3
tag @p[distance=1..] add player_3
tag @p[distance=1..] remove player_2
tag @p[distance=1..] remove player_1

# visual
tellraw @a [{"color":"white","text":"Set "},{"bold":true,"color":"gold","selector":"@p[distance=1..]"},{"color":"white","text":" as Player "},{"color":"red","text":"Three"},{"color":"white","text":"!"}]
execute as @a run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 100