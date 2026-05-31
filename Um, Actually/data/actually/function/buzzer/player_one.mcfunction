# stop buzz if someone else has
execute if entity @a[tag=buzzed] run return fail
# play sound
execute as @a run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 100
# mark player as being buzzed
execute as @a[tag=player_1] run tag @s add buzzed
# visual
setblock 56 -60 -45 minecraft:ochre_froglight replace

# visual shiny
setblock 12 -60 -81 minecraft:ochre_froglight replace