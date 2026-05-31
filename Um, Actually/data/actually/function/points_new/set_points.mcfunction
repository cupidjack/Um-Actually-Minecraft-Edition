execute if score p1 add_points_select matches 1 run function actually:points/player1/give
execute if score p2 add_points_select matches 1 run function actually:points/player2/give
execute if score p3 add_points_select matches 1 run function actually:points/player3/give

execute if score p1 remove_points_select matches 1 run function actually:points/player1/remove
execute if score p2 remove_points_select matches 1 run function actually:points/player2/remove
execute if score p3 remove_points_select matches 1 run function actually:points/player3/remove

scoreboard players set p1 add_points_select 0
scoreboard players set p2 add_points_select 0
scoreboard players set p3 add_points_select 0

scoreboard players set p1 remove_points_select 0
scoreboard players set p2 remove_points_select 0
scoreboard players set p3 remove_points_select 0

execute as @a run advancement revoke @s only actually:points_menu
tellraw @a[tag=host] {"text":""}
tellraw @a[tag=host] {"text":" "}
tellraw @a[tag=host] {"text":"  "}
tellraw @a[tag=host] {"text":"   "}
tellraw @a[tag=host] {"text":"    "}
tellraw @a[tag=host] {"text":"     "}