# Solo Mode copies the goal setting from the fundraiser, so leave it alone
execute if score #is_group_mode mct_const matches 0 run return 0

execute if data storage mct:global data{stretch_goal:"Not Set"} run return 0
execute if data storage mct:global data{stretch_goal:""} run return 0
execute if data storage mct:global data{stretch_goal:" "} run return 0

$data modify storage mct:temp num.raw set from storage mct:global data.milestones[$(idx)].amt
function mct:milestones/parse_dollar
scoreboard players operation #ms_val mct_const = #parsed_num mct_const

data modify storage mct:temp num.raw set from storage mct:global data.campaign_goal
function mct:milestones/parse_dollar
scoreboard players operation #cg_val mct_const = #parsed_num mct_const

# Group total in whole dollars -> #raised_dol
scoreboard players operation #raised_dol mct_const = #group_cents mct_const
scoreboard players operation #raised_dol mct_const /= #100 mct_const

# Milestone is past the goal, or the goal is already reached -> stretch; otherwise -> campaign
execute if score #ms_val mct_const > #cg_val mct_const run data modify storage mct:global data.goal_mode set value "stretch"
execute if score #cg_val mct_const matches 1.. if score #raised_dol mct_const >= #cg_val mct_const run data modify storage mct:global data.goal_mode set value "stretch"
execute if score #ms_val mct_const < #cg_val mct_const if score #raised_dol mct_const < #cg_val mct_const run data modify storage mct:global data.goal_mode set value "campaign"