scoreboard players remove question question_number 1
tellraw @a[tag=host] [{"bold":true,"text":"\nLoaded question "},{"bold":true,"score":{"name":"question","objective":"question_number"}}]

execute as @a run advancement revoke @s only actually:question_display