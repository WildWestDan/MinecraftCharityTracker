# In Solo Mode, the fundraiser turns it on for the whole server
execute if score #is_group_mode mct_const matches 0 if entity @s[tag=mct_active] run function mct:boards/show_global_sidebar

# Still hidden for everyone -> only an admin or the solo fundraiser can show it
execute if score #hide_global mct_const matches 1 run return run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"The Global Display is hidden for everyone right now. An admin or the solo fundraiser can show it again.","color":"white"}]

# Switch just this player to the Global Display
team leave @s
tag @s add mct_global_view
scoreboard objectives setdisplay sidebar mct_global
tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Switched to the ","color":"white"},{"text":"Global Display","color":"yellow"},{"text":".","color":"white"}]