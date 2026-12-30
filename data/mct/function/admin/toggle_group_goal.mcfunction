# No stretch goal to swap to
execute if data storage mct:global data{goal_mode:"campaign",stretch_goal:"Not Set"} run return run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"There's no Group Stretch Goal yet. Add one on line 2 of page 1 in the Group Milestone Book.","color":"white"}]

execute if data storage mct:global data{goal_mode:"stretch"} run scoreboard players set #was_stretch mct_const 1
execute unless data storage mct:global data{goal_mode:"stretch"} run scoreboard players set #was_stretch mct_const 0

execute if score #was_stretch mct_const matches 0 run data modify storage mct:global data.goal_mode set value "stretch"
execute if score #was_stretch mct_const matches 1 run data modify storage mct:global data.goal_mode set value "campaign"

function mct:admin/update_group_goal