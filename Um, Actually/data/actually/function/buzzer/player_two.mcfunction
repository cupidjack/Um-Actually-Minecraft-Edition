# stop buzz if someone else has
execute if entity @a[tag=buzzed] run return fail
# play sound
execute as @a run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 100
# mark player as being buzzed
execute as @a[tag=player_2] run tag @s add buzzed
# visual
setblock 56 -60 -43 minecraft:verdant_froglight replace

# visual shiny
setblock 36 -60 -81 minecraft:verdant_froglight replace