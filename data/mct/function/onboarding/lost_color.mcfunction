tag @s remove mct_active
tag @s remove mct_global_view
scoreboard players reset @s mct_player
scoreboard players reset @s mct_last_amt
scoreboard players reset @s mct_last_grp
tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Your fundraiser color was freed while you were away. ","color":"white"},{"text":"[Choose a Color]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger MCT set 2"}}]