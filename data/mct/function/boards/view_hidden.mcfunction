# No color: hide the Global Display for just this player
execute unless entity @s[tag=mct_active] run return run function mct:boards/hide_colorless

scoreboard players operation #v_idx mct_const = @s mct_player
scoreboard players remove #v_idx mct_const 1
execute store result storage mct:temp view.idx int 1 run scoreboard players get #v_idx mct_const

function mct:boards/fetch_view_color with storage mct:temp view
function mct:boards/apply_hidden_sidebar with storage mct:temp view

tag @s remove mct_global_view

tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Your Display is now ","color":"white"},{"text":"hidden","color":"yellow"},{"text":". Click ","color":"white"},{"click_event":{"action":"run_command","command":"trigger mct_view set 1"},"color":"gold","text":"[Personal Display]","bold":true},{"text":" in the menu to show it again.","color":"white"}]