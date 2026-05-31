# kits
clear @a
give @a[tag=host] paper[consumable={consume_seconds:1000000000},custom_data={points:menu},custom_name="Points Menu"]
give @a[tag=host] paper[consumable={consume_seconds:1000000000},custom_data={reset:true},custom_name="Reset Buzzers"]
give @a[tag=host] paper[consumable={consume_seconds:1000000000},custom_data={question:previous},custom_name="Previous Question"]
give @a[tag=host] paper[consumable={consume_seconds:1000000000},custom_data={question:display},custom_name="Display Question"]
give @a[tag=host] paper[consumable={consume_seconds:1000000000},custom_data={question:next},custom_name="Next Question"]

function actually:greenroom/give_buzzer
execute as @a run advancement revoke @s only actually:points_menu