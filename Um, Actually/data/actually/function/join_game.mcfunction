execute as @a[tag=!player] run scoreboard players set @s join 1
tag @a[tag=!player] add player
execute as @a[scores={join=1}] run tp @s 49 -46 -55 -135 0
execute as @a[scores={join=1}] run gamemode adventure @s
scoreboard players set @a join 0