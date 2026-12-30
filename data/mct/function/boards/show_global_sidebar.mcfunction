function mct:boards/check_display_perm
execute if score #can_show mct_const matches 0 run return run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Only an admin or a solo fundraiser can change the Global Display for everyone.","color":"white"}]

scoreboard players set #hide_global mct_const 0
scoreboard objectives setdisplay sidebar mct_global
tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Global Display is now ","color":"white"},{"text":"visible","color":"yellow"},{"text":" to everyone on the server.","color":"white"}]