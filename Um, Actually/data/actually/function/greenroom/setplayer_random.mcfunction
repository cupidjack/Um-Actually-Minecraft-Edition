# reset all players
tag @a remove player_1
tag @a remove player_2
tag @a remove player_3

# add players at random
tag @a[tag=!host,limit=1,sort=random] add player_1
tag @a[tag=!host,limit=1,sort=random,tag=!player_1] add player_2
tag @a[tag=!host,limit=1,sort=random,tag=!player_1,tag=!player_2] add player_3

# visual
tellraw @a [{"color":"white","text":"Set "},{"bold":true,"color":"gold","selector":"@a[tag=player_1]"},{"color":"white","text":" as Player "},{"color":"gold","text":"One"},{"color":"white","text":"!"}]
tellraw @a [{"color":"white","text":"Set "},{"bold":true,"color":"gold","selector":"@a[tag=player_2]"},{"color":"white","text":" as Player "},{"color":"blue","text":"Two"},{"color":"white","text":"!"}]
tellraw @a [{"color":"white","text":"Set "},{"bold":true,"color":"gold","selector":"@a[tag=player_3]"},{"color":"white","text":" as Player "},{"color":"red","text":"Three"},{"color":"white","text":"!"}]
execute as @a run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 100