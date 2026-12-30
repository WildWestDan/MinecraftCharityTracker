execute unless entity @s[tag=mct_active] run return run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"This button is for personal goals, so you need a color first. ","color":"white"},{"text":"[Choose a Color]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger MCT set 2"}},{"text":" For the group goal, use Group Config.","color":"white"}]

execute store result storage mct:temp gm.id int 1 run scoreboard players get @s mct_player
function mct:milestones/flip_goal_mode with storage mct:temp gm