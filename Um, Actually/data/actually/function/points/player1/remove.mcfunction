# Add Point
execute as @a[tag=player_1] run scoreboard players remove @s points 1

# Visual / Audio stuff
execute as @a[tag=player] run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 100
function actually:points/player1/display