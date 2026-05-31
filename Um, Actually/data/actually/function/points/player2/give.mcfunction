# Add Point
execute as @a[tag=player_2] run scoreboard players add @s points 1

# Visual / Audio stuff
execute as @a[tag=player] run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 100
function actually:points/player2/display