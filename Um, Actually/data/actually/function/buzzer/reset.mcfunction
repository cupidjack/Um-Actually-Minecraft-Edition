# allow everyone to buzz
execute as @a run advancement revoke @s only actually:buzzer_player_one
execute as @a run advancement revoke @s only actually:buzzer_player_two
execute as @a run advancement revoke @s only actually:buzzer_player_three
execute as @a run advancement revoke @s only actually:buzzer_reset
execute as @a run advancement revoke @s only actually:points_give_buzz
execute as @a run advancement revoke @s only actually:points_give_one
execute as @a run advancement revoke @s only actually:points_give_two
execute as @a run advancement revoke @s only actually:points_give_three
execute as @a run advancement revoke @s only actually:points_remove_one
execute as @a run advancement revoke @s only actually:points_remove_two
execute as @a run advancement revoke @s only actually:points_remove_three
# reset buzzed player
execute as @a run tag @s remove buzzed
# visual stuff
setblock 56 -60 -45 minecraft:redstone_lamp replace
setblock 56 -60 -43 minecraft:purpur_block replace
setblock 56 -60 -41 minecraft:purpur_pillar replace
# shiny
setblock 12 -60 -81 minecraft:redstone_lamp replace
setblock 36 -60 -81 minecraft:purpur_block replace
setblock 60 -60 -81 minecraft:purpur_pillar replace