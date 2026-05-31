tellraw @a[tag=host] {"text":""}
tellraw @a[tag=host] {"text":" "}
tellraw @a[tag=host] {"text":"  "}
tellraw @a[tag=host] {"text":"   "}
tellraw @a[tag=host] {"text":"    "}
tellraw @a[tag=host] {"text":"     "}
tellraw @a[tag=host] {"bold":true,"color":"white","text":"Add Points:","underlined":true}
# Player 1
execute if score p1 add_points_select matches 0 run tellraw @a[tag=host] {"bold":false,"click_event":{"action":"run_command","command":"function actually:points_new/p1/add_select"},"color":"yellow","text":"Player 1","underlined":false}
execute if score p1 add_points_select matches 1 run tellraw @a[tag=host] {"bold":true,"click_event":{"action":"run_command","command":"function actually:points_new/p1/add_deselect"},"color":"yellow","text":"Player 1","underlined":true}

# Player 2
execute if score p2 add_points_select matches 0 run tellraw @a[tag=host] {"bold":false,"click_event":{"action":"run_command","command":"function actually:points_new/p2/add_select"},"color":"blue","text":"Player 2","underlined":false}
execute if score p2 add_points_select matches 1 run tellraw @a[tag=host] {"bold":true,"click_event":{"action":"run_command","command":"function actually:points_new/p2/add_deselect"},"color":"blue","text":"Player 2","underlined":true}

# Player 3
execute if score p3 add_points_select matches 0 run tellraw @a[tag=host] {"bold":false,"click_event":{"action":"run_command","command":"function actually:points_new/p3/add_select"},"color":"red","text":"Player 3","underlined":false}
execute if score p3 add_points_select matches 1 run tellraw @a[tag=host] {"bold":true,"click_event":{"action":"run_command","command":"function actually:points_new/p3/add_deselect"},"color":"red","text":"Player 3","underlined":true}

tellraw @a[tag=host] {"bold":true,"color":"white","text":"Remove Points:","underlined":true}
# Player 1
execute if score p1 remove_points_select matches 0 run tellraw @a[tag=host] {"bold":false,"click_event":{"action":"run_command","command":"function actually:points_new/p1/remove_select"},"color":"yellow","text":"Player 1","underlined":false}
execute if score p1 remove_points_select matches 1 run tellraw @a[tag=host] {"bold":true,"click_event":{"action":"run_command","command":"function actually:points_new/p1/remove_deselect"},"color":"yellow","text":"Player 1","underlined":true}

# Player 2
execute if score p2 remove_points_select matches 0 run tellraw @a[tag=host] {"bold":false,"click_event":{"action":"run_command","command":"function actually:points_new/p2/remove_select"},"color":"blue","text":"Player 2","underlined":false}
execute if score p2 remove_points_select matches 1 run tellraw @a[tag=host] {"bold":true,"click_event":{"action":"run_command","command":"function actually:points_new/p2/remove_deselect"},"color":"blue","text":"Player 2","underlined":true}

# Player 3
execute if score p3 remove_points_select matches 0 run tellraw @a[tag=host] {"bold":false,"click_event":{"action":"run_command","command":"function actually:points_new/p3/remove_select"},"color":"red","text":"Player 3","underlined":false}
execute if score p3 remove_points_select matches 1 run tellraw @a[tag=host] {"bold":true,"click_event":{"action":"run_command","command":"function actually:points_new/p3/remove_deselect"},"color":"red","text":"Player 3","underlined":true}

# Run
tellraw @a[tag=host] {"text":"      "}
tellraw @a[tag=host] {"bold":true,"click_event":{"action":"run_command","command":"function actually:points_new/set_points"},"color":"white","text":"Set Points","underlined":True}