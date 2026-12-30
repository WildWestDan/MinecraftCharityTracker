# Players without a color borrow the White display slot, so it only works while White is unclaimed
execute if score #slot_13 mct_slots matches 1 run return run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Someone has claimed White, so the Global Display can't be hidden just for you.","color":"white"}]

team join mct_hide @s
scoreboard objectives setdisplay sidebar.team.white mct_blank
tag @s remove mct_global_view
tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"The Global Display is now ","color":"white"},{"text":"hidden","color":"yellow"},{"text":" for you. Click ","color":"white"},{"text":"[Global Display]","color":"gold","bold":true,"click_event":{"action":"run_command","command":"trigger mct_view set 2"}},{"text":" to show it again.","color":"white"}]